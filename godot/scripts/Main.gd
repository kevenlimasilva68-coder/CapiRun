extends Node3D

# Preloaded Blender glTF assets
const SCENE_CAPIVARA = preload("res://assets/capivara.glb")
const SCENE_MOEDA = preload("res://assets/moeda.glb")
const SCENE_BARREIRA = preload("res://assets/barreira.glb")
const SCENE_PEDRA = preload("res://assets/pedra.glb")
const SCENE_TRONCO = preload("res://assets/tronco.glb")
const SCENE_PISTA = preload("res://assets/pista.glb")
const SCENE_ARVORE = preload("res://assets/arvore.glb")
const SCENE_ARBUSTO = preload("res://assets/arbusto.glb")
const SCENE_NUVEM = preload("res://assets/nuvem.glb")

# Constants
const LANE_X := [-2.2, 0.0, 2.2]
const TILE_LENGTH := 10.0
const NUM_TILES := 11
const BASE_SPEED := 13.0
const MAX_SPEED := 26.0
const SPEED_ACCEL := 0.22
const JUMP_VELOCITY := 12.2
const GRAVITY := 33.0
const FAST_DROP_SPEED := -22.0
const SAVE_PATH := "user://capirun_save.cfg"

enum GameState { MENU, PLAYING, GAME_OVER }

var state: GameState = GameState.MENU
var current_lane: int = 1
var speed: float = BASE_SPEED
var distance: float = 0.0
var coins: int = 0
var score: int = 0
var best_score: int = 0
var is_new_record: bool = false

# Player physics
var player_root: Node3D
var player_visual: Node3D
var player_anim: AnimationPlayer
var player_y: float = 0.0
var player_vy: float = 0.0
var is_grounded: bool = true
var squash_scale: Vector3 = Vector3.ONE
var hit_flash_time: float = 0.0

# Camera
var camera: Camera3D
var cam_base_pos := Vector3(0.0, 4.15, 6.2)
var cam_shake: float = 0.0

# World pools
var tiles: Array[Node3D] = []
var scenery: Array[Node3D] = []
var clouds: Array[Node3D] = []
var obstacles: Array[Dictionary] = [] # {node, lane, half_w, height, half_d}
var active_coins: Array[Dictionary] = [] # {node, base_y, phase}
var burst_particles: Array[Dictionary] = [] # {node, vel, life, max_life}

var spawn_timer: float = 0.0
var next_spawn_dist: float = 20.0
var rng := RandomNumberGenerator.new()

# Touch / Swipe tracking
var touch_active: bool = false
var touch_start: Vector2 = Vector2.ZERO
var swipe_consumed: bool = false
const SWIPE_THRESHOLD := 34.0

# UI Nodes
var ui_layer: CanvasLayer
var hud_panel: Control
var lbl_score: Label
var lbl_coins: Label
var lbl_hud_best: Label
var menu_overlay: Control
var lbl_menu_best: Label
var btn_start: Button
var gameover_overlay: Control
var lbl_go_score: Label
var lbl_go_coins: Label
var lbl_go_best: Label
var lbl_new_record: Label
var btn_restart: Button

# Particle mesh/material cache
var coin_burst_mesh: BoxMesh
var coin_burst_mat: StandardMaterial3D


func _ready() -> void:
	rng.randomize()
	_load_best_score()
	_setup_environment()
	_setup_camera()
	_setup_world()
	_setup_player()
	_setup_particle_resources()
	_setup_ui()
	_enter_menu()


func _load_best_score() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) == OK:
		best_score = int(cfg.get_value("stats", "best_score", 0))


func _save_best_score() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("stats", "best_score", best_score)
	cfg.save(SAVE_PATH)


func _setup_environment() -> void:
	var env := Environment.new()
	var sky := Sky.new()
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color(0.22, 0.58, 0.95)
	sky_mat.sky_horizon_color = Color(0.68, 0.88, 0.99)
	sky_mat.ground_bottom_color = Color(0.22, 0.55, 0.22)
	sky_mat.ground_horizon_color = Color(0.55, 0.82, 0.65)
	sky.sky_material = sky_mat
	env.background_mode = Environment.BG_SKY
	env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.76, 0.86, 0.96)
	env.ambient_light_energy = 0.24
	env.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.tonemap_exposure = 0.62
	env.fog_enabled = true
	env.fog_mode = Environment.FOG_MODE_DEPTH
	env.fog_depth_begin = 42.0
	env.fog_depth_end = 96.0
	env.fog_light_color = Color(0.64, 0.86, 0.98)

	var we := WorldEnvironment.new()
	we.environment = env
	add_child(we)

	var sun := DirectionalLight3D.new()
	sun.light_color = Color(1.0, 0.96, 0.86)
	sun.light_energy = 0.78
	sun.shadow_enabled = true
	sun.shadow_bias = 0.04
	sun.rotation_degrees = Vector3(-48.0, 32.0, 0.0)
	add_child(sun)


func _setup_camera() -> void:
	camera = Camera3D.new()
	camera.fov = 58.0
	camera.near = 0.2
	camera.far = 140.0
	camera.position = cam_base_pos
	add_child(camera)
	camera.look_at(Vector3(0.0, 1.0, -7.5), Vector3.UP)


func _setup_world() -> void:
	# 11 seamless road tiles from Z = +15 to Z = -85
	for i in range(NUM_TILES):
		var tile: Node3D = SCENE_PISTA.instantiate()
		tile.position = Vector3(0.0, 0.0, 15.0 - i * TILE_LENGTH)
		_warm_road_materials(tile)
		add_child(tile)
		tiles.append(tile)

	# Side trees and bushes
	for i in range(28):
		var z_pos := 12.0 - i * 3.6
		for side in [-1.0, 1.0]:
			var is_tree := rng.randf() < 0.65
			var prop: Node3D = (SCENE_ARVORE if is_tree else SCENE_ARBUSTO).instantiate()
			var x_off := rng.randf_range(5.2, 11.5) if is_tree else rng.randf_range(4.3, 7.0)
			prop.position = Vector3(side * x_off, 0.0, z_pos + rng.randf_range(-1.0, 1.0))
			prop.rotation.y = rng.randf_range(0.0, TAU)
			var sc := rng.randf_range(0.85, 1.3)
			prop.scale = Vector3.ONE * sc
			add_child(prop)
			scenery.append(prop)

	# Fluffy clouds in the sky
	for i in range(10):
		var cl: Node3D = SCENE_NUVEM.instantiate()
		cl.position = Vector3(
			rng.randf_range(-20.0, 20.0),
			rng.randf_range(9.5, 16.0),
			rng.randf_range(-85.0, 0.0)
		)
		var sc := rng.randf_range(1.2, 2.4)
		cl.scale = Vector3.ONE * sc
		add_child(cl)
		clouds.append(cl)


func _setup_player() -> void:
	player_root = Node3D.new()
	player_root.position = Vector3(0.0, 0.0, 0.0)
	add_child(player_root)

	player_visual = SCENE_CAPIVARA.instantiate()
	player_visual.scale = Vector3.ONE * 1.05
	player_root.add_child(player_visual)

	player_anim = _find_animation_player(player_visual)
	if player_anim:
		var anim_list := player_anim.get_animation_list()
		if anim_list.size() > 0:
			var anim_name := anim_list[0]
			var anim := player_anim.get_animation(anim_name)
			if anim:
				anim.loop_mode = Animation.LOOP_LINEAR
			player_anim.play(anim_name)


func _find_animation_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node
	for child in node.get_children():
		var found := _find_animation_player(child)
		if found:
			return found
	return null


func _setup_particle_resources() -> void:
	coin_burst_mesh = BoxMesh.new()
	coin_burst_mesh.size = Vector3(0.18, 0.18, 0.18)
	coin_burst_mat = StandardMaterial3D.new()
	coin_burst_mat.albedo_color = Color(1.0, 0.86, 0.18)
	coin_burst_mat.emission_enabled = true
	coin_burst_mat.emission = Color(1.0, 0.78, 0.1)
	coin_burst_mat.emission_energy_multiplier = 1.4


func _make_panel_style(bg: Color, radius: int = 20, border: Color = Color(1, 1, 1, 0.25), border_w: int = 2) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.corner_radius_top_left = radius
	sb.corner_radius_top_right = radius
	sb.corner_radius_bottom_left = radius
	sb.corner_radius_bottom_right = radius
	sb.border_color = border
	sb.border_width_left = border_w
	sb.border_width_right = border_w
	sb.border_width_top = border_w
	sb.border_width_bottom = border_w
	sb.shadow_color = Color(0, 0, 0, 0.28)
	sb.shadow_size = 10
	sb.shadow_offset = Vector2(0, 4)
	return sb


func _make_button(text: String, bg: Color, hover_bg: Color, min_size := Vector2(280, 68), font_size := 28) -> Button:
	var btn := Button.new()
	btn.text = text
	btn.custom_minimum_size = min_size
	btn.add_theme_font_size_override("font_size", font_size)
	btn.add_theme_color_override("font_color", Color.WHITE)
	btn.add_theme_color_override("font_hover_color", Color.WHITE)
	btn.add_theme_color_override("font_pressed_color", Color(0.95, 0.95, 0.95))
	btn.add_theme_stylebox_override("normal", _make_panel_style(bg, 34, Color(1, 1, 1, 0.45), 3))
	btn.add_theme_stylebox_override("hover", _make_panel_style(hover_bg, 34, Color(1, 1, 1, 0.7), 3))
	btn.add_theme_stylebox_override("pressed", _make_panel_style(bg.darkened(0.15), 34, Color(1, 1, 1, 0.5), 3))
	btn.focus_mode = Control.FOCUS_NONE
	return btn


func _setup_ui() -> void:
	ui_layer = CanvasLayer.new()
	add_child(ui_layer)

	# --- HUD (Playing) ---
	hud_panel = Control.new()
	hud_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	hud_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(hud_panel)

	var top_bar := HBoxContainer.new()
	top_bar.set_anchors_preset(Control.PRESET_TOP_WIDE)
	top_bar.offset_left = 18
	top_bar.offset_right = -18
	top_bar.offset_top = 20
	top_bar.offset_bottom = 104
	top_bar.add_theme_constant_override("separation", 12)
	top_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_panel.add_child(top_bar)

	# Score pill
	var score_box := PanelContainer.new()
	score_box.add_theme_stylebox_override("panel", _make_panel_style(Color(0.08, 0.14, 0.22, 0.78), 18))
	score_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top_bar.add_child(score_box)
	var sv := VBoxContainer.new()
	sv.alignment = BoxContainer.ALIGNMENT_CENTER
	var s_margin := MarginContainer.new()
	s_margin.add_theme_constant_override("margin_left", 14)
	s_margin.add_theme_constant_override("margin_right", 14)
	s_margin.add_theme_constant_override("margin_top", 6)
	s_margin.add_theme_constant_override("margin_bottom", 6)
	score_box.add_child(s_margin)
	s_margin.add_child(sv)

	var lbl_s_title := Label.new()
	lbl_s_title.text = "PONTOS"
	lbl_s_title.add_theme_font_size_override("font_size", 14)
	lbl_s_title.add_theme_color_override("font_color", Color(0.75, 0.90, 1.0))
	sv.add_child(lbl_s_title)

	lbl_score = Label.new()
	lbl_score.text = "0"
	lbl_score.add_theme_font_size_override("font_size", 32)
	lbl_score.add_theme_color_override("font_color", Color.WHITE)
	sv.add_child(lbl_score)

	# Coins pill
	var coin_box := PanelContainer.new()
	coin_box.add_theme_stylebox_override("panel", _make_panel_style(Color(0.28, 0.19, 0.04, 0.82), 18, Color(1.0, 0.82, 0.2, 0.65), 2))
	top_bar.add_child(coin_box)
	var c_margin := MarginContainer.new()
	c_margin.add_theme_constant_override("margin_left", 16)
	c_margin.add_theme_constant_override("margin_right", 16)
	c_margin.add_theme_constant_override("margin_top", 6)
	c_margin.add_theme_constant_override("margin_bottom", 6)
	coin_box.add_child(c_margin)
	var cv := VBoxContainer.new()
	cv.alignment = BoxContainer.ALIGNMENT_CENTER
	c_margin.add_child(cv)

	var lbl_c_title := Label.new()
	lbl_c_title.text = "MOEDAS"
	lbl_c_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_c_title.add_theme_font_size_override("font_size", 14)
	lbl_c_title.add_theme_color_override("font_color", Color(1.0, 0.88, 0.45))
	cv.add_child(lbl_c_title)

	lbl_coins = Label.new()
	lbl_coins.text = "0"
	lbl_coins.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_coins.add_theme_font_size_override("font_size", 32)
	lbl_coins.add_theme_color_override("font_color", Color(1.0, 0.92, 0.35))
	cv.add_child(lbl_coins)

	# Best pill
	var best_box := PanelContainer.new()
	best_box.add_theme_stylebox_override("panel", _make_panel_style(Color(0.08, 0.14, 0.22, 0.72), 18))
	top_bar.add_child(best_box)
	var b_margin := MarginContainer.new()
	b_margin.add_theme_constant_override("margin_left", 14)
	b_margin.add_theme_constant_override("margin_right", 14)
	b_margin.add_theme_constant_override("margin_top", 6)
	b_margin.add_theme_constant_override("margin_bottom", 6)
	best_box.add_child(b_margin)
	var bv := VBoxContainer.new()
	bv.alignment = BoxContainer.ALIGNMENT_CENTER
	b_margin.add_child(bv)

	var lbl_b_title := Label.new()
	lbl_b_title.text = "RECORDE"
	lbl_b_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	lbl_b_title.add_theme_font_size_override("font_size", 14)
	lbl_b_title.add_theme_color_override("font_color", Color(0.75, 0.95, 0.78))
	bv.add_child(lbl_b_title)

	lbl_hud_best = Label.new()
	lbl_hud_best.text = str(best_score)
	lbl_hud_best.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	lbl_hud_best.add_theme_font_size_override("font_size", 28)
	lbl_hud_best.add_theme_color_override("font_color", Color(0.85, 1.0, 0.85))
	bv.add_child(lbl_hud_best)

	# --- START MENU OVERLAY ---
	menu_overlay = Control.new()
	menu_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	ui_layer.add_child(menu_overlay)

	var menu_vbox := VBoxContainer.new()
	menu_vbox.set_anchors_preset(Control.PRESET_FULL_RECT)
	menu_vbox.offset_left = 30
	menu_vbox.offset_right = -30
	menu_vbox.offset_top = 48
	menu_vbox.offset_bottom = -42
	menu_vbox.alignment = BoxContainer.ALIGNMENT_BEGIN
	menu_vbox.add_theme_constant_override("separation", 18)
	menu_overlay.add_child(menu_vbox)

	# Title Banner Card
	var title_card := PanelContainer.new()
	title_card.add_theme_stylebox_override("panel", _make_panel_style(Color(0.09, 0.16, 0.26, 0.82), 28, Color(1.0, 0.78, 0.22, 0.85), 3))
	menu_vbox.add_child(title_card)
	var tm := MarginContainer.new()
	tm.add_theme_constant_override("margin_left", 24)
	tm.add_theme_constant_override("margin_right", 24)
	tm.add_theme_constant_override("margin_top", 24)
	tm.add_theme_constant_override("margin_bottom", 24)
	title_card.add_child(tm)
	var tv := VBoxContainer.new()
	tv.alignment = BoxContainer.ALIGNMENT_CENTER
	tv.add_theme_constant_override("separation", 6)
	tm.add_child(tv)

	var lbl_title := Label.new()
	lbl_title.text = "CapiRun"
	lbl_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_title.add_theme_font_size_override("font_size", 62)
	lbl_title.add_theme_color_override("font_color", Color(1.0, 0.84, 0.24))
	lbl_title.add_theme_color_override("font_outline_color", Color(0.28, 0.14, 0.04))
	lbl_title.add_theme_constant_override("outline_size", 8)
	tv.add_child(lbl_title)

	var lbl_sub := Label.new()
	lbl_sub.text = "Corrida da Capivara"
	lbl_sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_sub.add_theme_font_size_override("font_size", 24)
	lbl_sub.add_theme_color_override("font_color", Color(0.92, 0.97, 1.0))
	tv.add_child(lbl_sub)

	lbl_menu_best = Label.new()
	lbl_menu_best.text = ""
	lbl_menu_best.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_menu_best.add_theme_font_size_override("font_size", 20)
	lbl_menu_best.add_theme_color_override("font_color", Color(0.65, 1.0, 0.72))
	tv.add_child(lbl_menu_best)

	var spacer := Control.new()
	spacer.custom_minimum_size = Vector2(0, 36)
	menu_vbox.add_child(spacer)

	var btn_center := CenterContainer.new()
	menu_vbox.add_child(btn_center)
	btn_start = _make_button("TOQUE PARA JOGAR", Color(0.16, 0.72, 0.34), Color(0.20, 0.82, 0.40), Vector2(340, 74), 26)
	btn_start.pressed.connect(_start_game)
	btn_center.add_child(btn_start)

	var hint_panel := PanelContainer.new()
	hint_panel.add_theme_stylebox_override("panel", _make_panel_style(Color(0.06, 0.10, 0.16, 0.68), 16, Color(1, 1, 1, 0.18), 1))
	menu_vbox.add_child(hint_panel)
	var hm := MarginContainer.new()
	hm.add_theme_constant_override("margin_left", 14)
	hm.add_theme_constant_override("margin_right", 14)
	hm.add_theme_constant_override("margin_top", 10)
	hm.add_theme_constant_override("margin_bottom", 10)
	hint_panel.add_child(hm)
	var lbl_hint := Label.new()
	lbl_hint.text = "Deslize para mudar de faixa ou pular
Teclado: Setas / WASD / Espaço"
	lbl_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_hint.add_theme_font_size_override("font_size", 16)
	lbl_hint.add_theme_color_override("font_color", Color(0.92, 0.96, 1.0))
	hm.add_child(lbl_hint)

	# --- GAME OVER OVERLAY ---
	gameover_overlay = Control.new()
	gameover_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	gameover_overlay.visible = false
	ui_layer.add_child(gameover_overlay)

	var dim := ColorRect.new()
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.04, 0.08, 0.14, 0.52)
	gameover_overlay.add_child(dim)

	var go_center := CenterContainer.new()
	go_center.set_anchors_preset(Control.PRESET_FULL_RECT)
	gameover_overlay.add_child(go_center)

	var go_card := PanelContainer.new()
	go_card.custom_minimum_size = Vector2(400, 0)
	go_card.add_theme_stylebox_override("panel", _make_panel_style(Color(0.09, 0.15, 0.24, 0.94), 28, Color(1.0, 0.42, 0.36, 0.85), 3))
	go_center.add_child(go_card)

	var gm := MarginContainer.new()
	gm.add_theme_constant_override("margin_left", 28)
	gm.add_theme_constant_override("margin_right", 28)
	gm.add_theme_constant_override("margin_top", 28)
	gm.add_theme_constant_override("margin_bottom", 28)
	go_card.add_child(gm)

	var gv := VBoxContainer.new()
	gv.alignment = BoxContainer.ALIGNMENT_CENTER
	gv.add_theme_constant_override("separation", 14)
	gm.add_child(gv)

	var lbl_go := Label.new()
	lbl_go.text = "Fim de jogo!"
	lbl_go.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_go.add_theme_font_size_override("font_size", 46)
	lbl_go.add_theme_color_override("font_color", Color(1.0, 0.44, 0.38))
	gv.add_child(lbl_go)

	lbl_new_record = Label.new()
	lbl_new_record.text = "NOVO RECORDE!"
	lbl_new_record.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_new_record.add_theme_font_size_override("font_size", 22)
	lbl_new_record.add_theme_color_override("font_color", Color(1.0, 0.88, 0.22))
	lbl_new_record.visible = false
	gv.add_child(lbl_new_record)

	lbl_go_score = Label.new()
	lbl_go_score.text = "Pontos: 0"
	lbl_go_score.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_go_score.add_theme_font_size_override("font_size", 30)
	lbl_go_score.add_theme_color_override("font_color", Color.WHITE)
	gv.add_child(lbl_go_score)

	lbl_go_coins = Label.new()
	lbl_go_coins.text = "Moedas: 0"
	lbl_go_coins.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_go_coins.add_theme_font_size_override("font_size", 24)
	lbl_go_coins.add_theme_color_override("font_color", Color(1.0, 0.88, 0.32))
	gv.add_child(lbl_go_coins)

	lbl_go_best = Label.new()
	lbl_go_best.text = "Recorde: 0"
	lbl_go_best.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_go_best.add_theme_font_size_override("font_size", 24)
	lbl_go_best.add_theme_color_override("font_color", Color(0.68, 1.0, 0.74))
	gv.add_child(lbl_go_best)

	var go_sp := Control.new()
	go_sp.custom_minimum_size = Vector2(0, 8)
	gv.add_child(go_sp)

	var go_btn_c := CenterContainer.new()
	gv.add_child(go_btn_c)
	btn_restart = _make_button("JOGAR DE NOVO", Color(0.95, 0.48, 0.12), Color(1.0, 0.58, 0.18), Vector2(310, 68), 26)
	btn_restart.pressed.connect(_start_game)
	go_btn_c.add_child(btn_restart)


func _enter_menu() -> void:
	state = GameState.MENU
	hud_panel.visible = false
	menu_overlay.visible = true
	gameover_overlay.visible = false
	lbl_menu_best.text = ("Recorde: %d" % best_score) if best_score > 0 else "Desvie dos obstáculos e colete moedas!"
	_clear_run_objects()
	current_lane = 1
	player_y = 0.0
	player_vy = 0.0
	is_grounded = true
	player_root.position = Vector3(0.0, 0.0, 0.0)
	player_visual.rotation = Vector3.ZERO
	if player_anim:
		player_anim.speed_scale = 0.85


func _start_game() -> void:
	_clear_run_objects()
	state = GameState.PLAYING
	current_lane = 1
	speed = BASE_SPEED
	distance = 0.0
	coins = 0
	score = 0
	is_new_record = false
	player_y = 0.0
	player_vy = 0.0
	is_grounded = true
	squash_scale = Vector3.ONE
	cam_shake = 0.0
	next_spawn_dist = 16.0
	player_root.position = Vector3(0.0, 0.0, 0.0)
	player_visual.rotation = Vector3.ZERO

	hud_panel.visible = true
	menu_overlay.visible = false
	gameover_overlay.visible = false
	_update_hud()

	# Pre-populate a few welcoming coins ahead
	_spawn_coin_line(1, -18.0, 4, false)
	_spawn_wave(-36.0)
	_spawn_wave(-56.0)
	_spawn_wave(-76.0)


func _trigger_game_over() -> void:
	state = GameState.GAME_OVER
	cam_shake = 0.45
	if score > best_score:
		best_score = score
		is_new_record = true
		_save_best_score()

	lbl_go_score.text = "Pontos: %d" % score
	lbl_go_coins.text = "Moedas: %d" % coins
	lbl_go_best.text = "Recorde: %d" % best_score
	lbl_new_record.visible = is_new_record
	lbl_hud_best.text = str(best_score)
	gameover_overlay.visible = true
	if player_anim:
		player_anim.speed_scale = 0.0


func _clear_run_objects() -> void:
	for o in obstacles:
		if is_instance_valid(o.node):
			o.node.queue_free()
	obstacles.clear()
	for c in active_coins:
		if is_instance_valid(c.node):
			c.node.queue_free()
	active_coins.clear()
	for p in burst_particles:
		if is_instance_valid(p.node):
			p.node.queue_free()
	burst_particles.clear()


func _update_hud() -> void:
	lbl_score.text = str(score)
	lbl_coins.text = str(coins)
	lbl_hud_best.text = str(maxi(best_score, score))


func _unhandled_input(event: InputEvent) -> void:
	# Keyboard controls
	if event is InputEventKey and event.pressed and not event.echo:
		if state == GameState.MENU:
			if event.keycode in [KEY_SPACE, KEY_ENTER, KEY_UP, KEY_W]:
				_start_game()
			return
		elif state == GameState.GAME_OVER:
			if event.keycode in [KEY_SPACE, KEY_ENTER]:
				_start_game()
			return
		elif state == GameState.PLAYING:
			if event.keycode in [KEY_LEFT, KEY_A]:
				_move_lane(-1)
			elif event.keycode in [KEY_RIGHT, KEY_D]:
				_move_lane(1)
			elif event.keycode in [KEY_UP, KEY_W, KEY_SPACE]:
				_jump()
			elif event.keycode in [KEY_DOWN, KEY_S]:
				_fast_drop()

	# Touch / Mouse swipe controls
	if event is InputEventScreenTouch:
		if event.pressed:
			touch_active = true
			touch_start = event.position
			swipe_consumed = false
		else:
			touch_active = false
			swipe_consumed = false
	elif event is InputEventScreenDrag and touch_active and not swipe_consumed:
		if state != GameState.PLAYING:
			return
		var delta_v: Vector2 = event.position - touch_start
		if delta_v.length() >= SWIPE_THRESHOLD:
			swipe_consumed = true
			if absf(delta_v.x) > absf(delta_v.y):
				_move_lane(1 if delta_v.x > 0.0 else -1)
			else:
				if delta_v.y < 0.0:
					_jump()
				else:
					_fast_drop()


func _move_lane(dir: int) -> void:
	var target := clampi(current_lane + dir, 0, 2)
	if target != current_lane:
		current_lane = target
		squash_scale = Vector3(0.88, 1.08, 1.05)


func _jump() -> void:
	if is_grounded:
		player_vy = JUMP_VELOCITY
		is_grounded = false
		squash_scale = Vector3(0.82, 1.24, 0.90)


func _fast_drop() -> void:
	if not is_grounded and player_vy > FAST_DROP_SPEED:
		player_vy = FAST_DROP_SPEED


func _process(delta: float) -> void:
	var dt := minf(delta, 0.05)

	# Scroll clouds gently in all states
	for cl in clouds:
		cl.position.z += (2.5 if state != GameState.PLAYING else speed * 0.28) * dt
		if cl.position.z > 14.0:
			cl.position.z = rng.randf_range(-95.0, -78.0)
			cl.position.x = rng.randf_range(-20.0, 20.0)

	if state == GameState.MENU:
		_scroll_environment(5.5, dt)
		player_root.position.y = absf(sin(Time.get_ticks_msec() * 0.005)) * 0.08
		_update_camera(dt)
		return

	if state == GameState.GAME_OVER:
		_update_particles(dt)
		_update_camera(dt)
		return

	# --- PLAYING STATE ---
	speed = minf(MAX_SPEED, speed + SPEED_ACCEL * dt)
	var step := speed * dt
	distance += step
	score = int(distance) + coins * 15
	_update_hud()

	if player_anim:
		player_anim.speed_scale = 1.05 + (speed - BASE_SPEED) * 0.05

	_scroll_environment(speed, dt)
	_update_player(dt)
	_update_obstacles(step)
	_update_coins(step, dt)
	_update_particles(dt)
	_update_camera(dt)

	# Spawn new waves ahead
	if distance >= next_spawn_dist:
		var gap := clampf(21.0 - (speed - BASE_SPEED) * 0.35, 13.5, 21.0)
		next_spawn_dist = distance + gap
		_spawn_wave(-84.0)


func _scroll_environment(scroll_speed: float, dt: float) -> void:
	var dz := scroll_speed * dt
	for tile in tiles:
		tile.position.z += dz
		if tile.position.z > 20.0:
			tile.position.z -= NUM_TILES * TILE_LENGTH

	for prop in scenery:
		prop.position.z += dz
		if prop.position.z > 16.0:
			prop.position.z -= 100.8


func _update_player(dt: float) -> void:
	# Smooth X lane tracking + tilt
	var target_x: float = LANE_X[current_lane]
	var prev_x := player_root.position.x
	player_root.position.x = lerpf(prev_x, target_x, minf(1.0, dt * 14.0))
	var vx := (player_root.position.x - prev_x) / maxf(dt, 0.001)
	var target_roll := clampf(-vx * 0.035, -0.28, 0.28)
	player_visual.rotation.z = lerpf(player_visual.rotation.z, target_roll, minf(1.0, dt * 12.0))

	# Jump physics
	if not is_grounded:
		player_vy -= GRAVITY * dt
		player_y += player_vy * dt
		if player_y <= 0.0:
			player_y = 0.0
			player_vy = 0.0
			is_grounded = true
			squash_scale = Vector3(1.18, 0.80, 1.12)
	player_root.position.y = player_y

	# Pitch slightly during jump
	var target_pitch := clampf(player_vy * 0.025, -0.25, 0.28) if not is_grounded else 0.0
	player_visual.rotation.x = lerpf(player_visual.rotation.x, target_pitch, minf(1.0, dt * 10.0))

	# Squash & stretch recovery
	squash_scale = squash_scale.lerp(Vector3.ONE, minf(1.0, dt * 11.0))
	player_visual.scale = squash_scale * 1.05


func _update_camera(dt: float) -> void:
	var target_pos := Vector3(
		player_root.position.x * 0.42,
		cam_base_pos.y + player_y * 0.28,
		cam_base_pos.z
	)
	if cam_shake > 0.0:
		cam_shake = maxf(0.0, cam_shake - dt * 1.8)
		target_pos.x += rng.randf_range(-cam_shake, cam_shake) * 0.45
		target_pos.y += rng.randf_range(-cam_shake, cam_shake) * 0.35

	camera.position = camera.position.lerp(target_pos, minf(1.0, dt * 9.0))
	var look_target := Vector3(player_root.position.x * 0.32, 1.05 + player_y * 0.15, -8.0)
	camera.look_at(look_target, Vector3.UP)


func _spawn_wave(z_pos: float) -> void:
	# Choose 1 or 2 lanes for obstacles; always leave at least 1 lane completely open
	var open_lane := rng.randi_range(0, 2)
	var num_obs := 1 if (distance < 90.0 or rng.randf() < 0.42) else 2
	var used_lanes := [open_lane]

	for _i in range(num_obs):
		var lane := rng.randi_range(0, 2)
		while lane in used_lanes:
			lane = rng.randi_range(0, 2)
		used_lanes.append(lane)
		_spawn_obstacle(lane, z_pos + rng.randf_range(-1.2, 1.2))

	# Spawn coins either in open lane OR arcing over one of the jumpable obstacles
	if rng.randf() < 0.55:
		_spawn_coin_line(open_lane, z_pos - 2.0, rng.randi_range(3, 5), false)
	else:
		var arc_lane: int = used_lanes[1] if used_lanes.size() > 1 else open_lane
		_spawn_coin_line(arc_lane, z_pos, 5, true)


func _spawn_obstacle(lane: int, z_pos: float) -> void:
	var pick := rng.randi_range(0, 2)
	var node: Node3D
	var half_w := 0.72
	var height := 0.95
	var half_d := 0.45

	if pick == 0:
		node = SCENE_BARREIRA.instantiate()
		half_w = 0.76
		height = 0.96
		half_d = 0.32
	elif pick == 1:
		node = SCENE_PEDRA.instantiate()
		half_w = 0.68
		height = 0.92
		half_d = 0.55
	else:
		node = SCENE_TRONCO.instantiate()
		half_w = 0.78
		height = 0.78
		half_d = 0.42

	node.position = Vector3(LANE_X[lane], 0.0, z_pos)
	add_child(node)
	obstacles.append({
		"node": node,
		"lane": lane,
		"half_w": half_w,
		"height": height,
		"half_d": half_d,
	})


func _spawn_coin_line(lane: int, center_z: float, count: int, arc: bool) -> void:
	var spacing := 2.0
	var start_z := center_z - (count - 1) * spacing * 0.5
	for i in range(count):
		var c: Node3D = SCENE_MOEDA.instantiate()
		var y_off := 0.55
		if arc and count > 1:
			var t := float(i) / float(count - 1)
			y_off = 0.55 + sin(t * PI) * 1.45
		c.position = Vector3(LANE_X[lane], y_off, start_z + i * spacing)
		add_child(c)
		active_coins.append({
			"node": c,
			"base_y": y_off,
			"phase": float(i) * 0.5,
		})


func _update_obstacles(step: float) -> void:
	var px := player_root.position.x
	var py := player_root.position.y
	var i := obstacles.size() - 1
	while i >= 0:
		var o := obstacles[i]
		var n: Node3D = o.node
		n.position.z += step

		# Collision check (generous player hitbox so it feels fair)
		var dz := absf(n.position.z)
		if dz < (o.half_d + 0.42):
			var dx := absf(n.position.x - px)
			if dx < (o.half_w + 0.28) and py < (o.height - 0.12):
				_trigger_game_over()
				return

		if n.position.z > 10.0:
			n.queue_free()
			obstacles.remove_at(i)
		i -= 1


func _update_coins(step: float, dt: float) -> void:
	var px := player_root.position.x
	var py := player_root.position.y + 0.55
	var t_now := Time.get_ticks_msec() * 0.004
	var i := active_coins.size() - 1
	while i >= 0:
		var c := active_coins[i]
		var n: Node3D = c.node
		n.position.z += step
		n.rotation.y += dt * 3.4
		n.position.y = c.base_y + sin(t_now + c.phase) * 0.12

		# Pickup check
		var d := Vector3(n.position.x - px, (n.position.y - py) * 0.8, n.position.z).length()
		if d < 1.15:
			coins += 1
			_spawn_coin_burst(n.position)
			n.queue_free()
			active_coins.remove_at(i)
			i -= 1
			continue

		if n.position.z > 10.0:
			n.queue_free()
			active_coins.remove_at(i)
		i -= 1


func _spawn_coin_burst(pos: Vector3) -> void:
	for _k in range(7):
		var mi := MeshInstance3D.new()
		mi.mesh = coin_burst_mesh
		mi.material_override = coin_burst_mat
		mi.position = pos
		add_child(mi)
		var vel := Vector3(
			rng.randf_range(-3.2, 3.2),
			rng.randf_range(2.0, 5.2),
			rng.randf_range(-2.5, 2.5)
		)
		burst_particles.append({
			"node": mi,
			"vel": vel,
			"life": 0.42,
			"max_life": 0.42,
		})


func _update_particles(dt: float) -> void:
	var i := burst_particles.size() - 1
	while i >= 0:
		var p := burst_particles[i]
		p.life -= dt
		if p.life <= 0.0:
			p.node.queue_free()
			burst_particles.remove_at(i)
		else:
			p.vel.y -= 14.0 * dt
			p.node.position += p.vel * dt
			var sc := clampf(p.life / p.max_life, 0.05, 1.0)
			p.node.scale = Vector3.ONE * sc
		i -= 1

func _warm_road_materials(node: Node) -> void:
	if node is MeshInstance3D and node.mesh:
		for s in range(node.mesh.get_surface_count()):
			var mat: Material = (node as MeshInstance3D).mesh.surface_get_material(s)
			if mat is BaseMaterial3D:
				if mat.resource_name == "PathSand":
					mat.albedo_color = Color(0.70, 0.54, 0.34)
				elif mat.resource_name == "GrassBright":
					mat.albedo_color = Color(0.24, 0.62, 0.22)
				elif mat.resource_name == "GrassMid":
					mat.albedo_color = Color(0.18, 0.50, 0.18)
	for child in node.get_children():
		_warm_road_materials(child)
