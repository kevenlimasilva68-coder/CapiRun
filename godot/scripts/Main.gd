extends Node3D

# ============================================================
# PRELOADED BLENDER 3D ASSETS
# ============================================================
const SCENE_CAPIVARA = preload("res://assets/capivara.glb")
const SCENE_TUCANO = preload("res://assets/tucano.glb")
const SCENE_TATU = preload("res://assets/tatu.glb")
const SCENE_MICO = preload("res://assets/mico.glb")

const SCENE_MOEDA = preload("res://assets/moeda.glb")
const SCENE_FOLHA = preload("res://assets/folha.glb")
const SCENE_CONFETE = preload("res://assets/confete.glb")
const SCENE_CONFETE_LOSANGO = preload("res://assets/confete_losango.glb")
const SCENE_NUVEM = preload("res://assets/nuvem_macia.glb")
const SCENE_NUVEM_B = preload("res://assets/nuvem_macia_b.glb")
const SCENE_ARARA_CEU = preload("res://assets/arara_ceu.glb")
const SCENE_PERIQUITO_CEU = preload("res://assets/periquito_ceu.glb")

# Obstacles (7 total)
const SCENE_BARREIRA = preload("res://assets/barreira.glb")
const SCENE_PEDRA = preload("res://assets/pedra.glb")
const SCENE_TRONCO = preload("res://assets/tronco.glb")
const SCENE_GALHO = preload("res://assets/galho_baixo.glb")
const SCENE_CARRINHO = preload("res://assets/carrinho.glb")
const SCENE_LAMA = preload("res://assets/poca_lama.glb")
const SCENE_COCO = preload("res://assets/coco_rolante.glb")

# Themed Ground Tiles (4 Fases)
const SCENE_PISTA_PARQUE = preload("res://assets/pista_parque.glb")
const SCENE_PISTA_OUTONO = preload("res://assets/pista_outono.glb")
const SCENE_PISTA_PRAIA = preload("res://assets/pista_praia.glb")
const SCENE_PISTA_CIDADE = preload("res://assets/pista_cidade.glb")

# Themed Decor
const SCENE_ARVORE = preload("res://assets/arvore.glb")
const SCENE_ARBUSTO = preload("res://assets/arbusto.glb")
const SCENE_ARVORE_OUTONO = preload("res://assets/arvore_outono.glb")
const SCENE_ARBUSTO_OUTONO = preload("res://assets/arbusto_outono.glb")
const SCENE_PALMEIRA = preload("res://assets/palmeira.glb")
const SCENE_GUARDA_SOL = preload("res://assets/guarda_sol.glb")
const SCENE_PREDIO = preload("res://assets/predio.glb")
const SCENE_POSTE = preload("res://assets/poste.glb")
const SCENE_PISTA_BEIRAMAR = preload("res://assets/pista_beiramar.glb")
const SCENE_FAROL = preload("res://assets/farol.glb")
const SCENE_BARCO = preload("res://assets/barco.glb")
const SCENE_GAIVOTA = preload("res://assets/gaivota.glb")
const SCENE_CARANGUEJO = preload("res://assets/caranguejo.glb")
const SCENE_ONDA = preload("res://assets/onda.glb")

# v4 Brazilian Animals
const SCENE_ONCA = preload("res://assets/onca.glb")
const SCENE_ARARA = preload("res://assets/arara.glb")
const SCENE_PREGUICA = preload("res://assets/preguica.glb")
const SCENE_TAMANDUA = preload("res://assets/tamandua.glb")
const SCENE_LOBO = preload("res://assets/lobo_guara.glb")

# v4 Brazilian Fases, Decor & Obstacles
const SCENE_PISTA_AMAZONIA = preload("res://assets/pista_amazonia.glb")
const SCENE_PISTA_PANTANAL = preload("res://assets/pista_pantanal.glb")
const SCENE_PISTA_CATARATAS = preload("res://assets/pista_cataratas.glb")
const SCENE_PISTA_LENCOIS = preload("res://assets/pista_lencois.glb")
const SCENE_PISTA_CARNAVAL = preload("res://assets/pista_carnaval.glb")

const SCENE_ARVORE_AMAZONIA = preload("res://assets/arvore_amazonia.glb")
const SCENE_SAMAMBAIA = preload("res://assets/samambaia.glb")
const SCENE_TUIUIU = preload("res://assets/tuiuiu.glb")
const SCENE_IPE = preload("res://assets/ipe_amarelo.glb")
const SCENE_CACHOEIRA = preload("res://assets/cachoeira.glb")
const SCENE_ARCO_IRIS = preload("res://assets/arco_iris.glb")
const SCENE_DUNA = preload("res://assets/duna.glb")
const SCENE_CRISTO = preload("res://assets/cristo.glb")
const SCENE_PAO_ACUCAR = preload("res://assets/pao_acucar.glb")

const SCENE_CIPO = preload("res://assets/cipo.glb")
const SCENE_RAIZ = preload("res://assets/raiz.glb")
const SCENE_JACARE = preload("res://assets/jacare.glb")
const SCENE_CARRO_CARNAVAL = preload("res://assets/carro_carnaval.glb")

# v5 new animals, fases, decor & obstacles
const SCENE_ARARA_JUBA = preload("res://assets/arara_juba.glb")
const SCENE_QUATI = preload("res://assets/quati.glb")
const SCENE_EMA = preload("res://assets/ema.glb")
const SCENE_QUERO_QUERO = preload("res://assets/quero_quero.glb")
const SCENE_SUCURI = preload("res://assets/sucuri.glb")
const SCENE_PISTA_CERRADO = preload("res://assets/pista_cerrado.glb")
const SCENE_PISTA_CHAPADA = preload("res://assets/pista_chapada.glb")
const SCENE_PISTA_JALAPAO = preload("res://assets/pista_jalapao.glb")
const SCENE_ARVORE_CERRADO = preload("res://assets/arvore_cerrado.glb")
const SCENE_CUPINZEIRO = preload("res://assets/cupinzeiro.glb")
const SCENE_CAPIM = preload("res://assets/capim_dourado.glb")
const SCENE_MORRO_CHAPADA = preload("res://assets/morro_chapada.glb")
const SCENE_BURITI = preload("res://assets/buriti.glb")
const SCENE_FERVEDOURO = preload("res://assets/fervedouro.glb")
const SCENE_IPE_ROXO = preload("res://assets/ipe_roxo.glb")
const SCENE_CACHOEIRA_CHAPADA = preload("res://assets/cachoeira_chapada.glb")
const SCENE_PEDRA_ROLANTE = preload("res://assets/pedra_rolante.glb")
const SCENE_DUNA_JALA = preload("res://assets/duna_jalapao.glb")
const SCENE_TRONCO_PONTE = preload("res://assets/tronco_ponte.glb")
const SCENE_FLOR_IPE = preload("res://assets/flor_ipe.glb")

# Custom v3 Shaders (WebGL2 / GL Compatibility)
const SHADER_TOON_ANIMAL = preload("res://shaders/toon_animal.gdshader")
const SHADER_FOLIAGE_WIND = preload("res://shaders/foliage_wind.gdshader")
const SHADER_COIN_SHIMMER = preload("res://shaders/coin_shimmer.gdshader")
const SHADER_WET_ROAD = preload("res://shaders/wet_road.gdshader")
const SHADER_OCEAN = preload("res://shaders/ocean_realistic.gdshader")
const SHADER_POST_GRADE = preload("res://shaders/post_grade.gdshader")
const SHADER_WATERFALL = preload("res://shaders/waterfall.gdshader")
const SHADER_POOL = preload("res://shaders/pool_water.gdshader")
const SHADER_SKY = preload("res://shaders/sky_stylized.gdshader")
const SHADER_CLOUD = preload("res://shaders/cloud_soft.gdshader")
const SHADER_GROUND = preload("res://shaders/ground_detail.gdshader")
const SHADER_PROP = preload("res://shaders/stylized_prop.gdshader")
const SHADER_RIVER = preload("res://shaders/river_water.gdshader")
const SHADER_MIST = preload("res://shaders/mist_soft.gdshader")
const SHADER_CONFETTI = preload("res://shaders/confetti.gdshader")

# Procedural Audio
const SFX_COIN = preload("res://audio/coin.wav")
const SFX_JUMP = preload("res://audio/jump.wav")
const SFX_SLIDE = preload("res://audio/slide.wav")
const SFX_SPLASH = preload("res://audio/splash.wav")
const SFX_HIT = preload("res://audio/hit.wav")
const SFX_WIN = preload("res://audio/win.wav")
const SFX_BUTTON = preload("res://audio/button.wav")
const BGM_STREAM = preload("res://audio/bgm.wav")

# ============================================================
# CONSTANTS & CONFIG
# ============================================================
const LANE_X := [-2.2, 0.0, 2.2]
const TILE_LENGTH := 10.0
const NUM_TILES := 11
const BASE_SPEED := 13.0
const MAX_SPEED := 26.5
const SPEED_ACCEL := 0.20
const JUMP_VELOCITY := 12.6
const GRAVITY := 34.0
const FAST_DROP_SPEED := -24.0
const SLIDE_DURATION := 0.68
const SAVE_PATH := "user://capirun_v2_save.cfg"

enum GameState { MENU, PLAYING, LEVEL_COMPLETE, GAME_OVER }

var ANIMALS: Array[Dictionary] = [
	{
		"id": "capivara",
		"name": "Capivara",
		"desc": "Clássica com mexerica!",
		"cost": 0,
		"scene": SCENE_CAPIVARA,
		"color": Color(0.68, 0.44, 0.24),
	},
	{
		"id": "tucano",
		"name": "Tucano",
		"desc": "Asas rápidas e bico estiloso",
		"cost": 30,
		"scene": SCENE_TUCANO,
		"color": Color(0.95, 0.48, 0.08),
	},
	{
		"id": "tatu",
		"name": "Tatu-Bola",
		"desc": "Casco blindado e veloz",
		"cost": 60,
		"scene": SCENE_TATU,
		"color": Color(0.62, 0.48, 0.34),
	},
	{
		"id": "mico",
		"name": "Mico-Leão",
		"desc": "Ágil, dourado e saltitante",
		"cost": 100,
		"scene": SCENE_MICO,
		"color": Color(0.98, 0.68, 0.12),
	},
	{
		"id": "onca",
		"name": "Onça-Pintada",
		"desc": "Rainha veloz da Amazônia",
		"cost": 140,
		"scene": SCENE_ONCA,
		"color": Color(0.90, 0.58, 0.14),
	},
	{
		"id": "arara",
		"name": "Arara-Azul",
		"desc": "Azul vibrante do Pantanal",
		"cost": 180,
		"scene": SCENE_ARARA,
		"color": Color(0.10, 0.36, 0.92),
	},
	{
		"id": "preguica",
		"name": "Bicho-Preguiça",
		"desc": "Fofo, tranquilo e imparável",
		"cost": 220,
		"scene": SCENE_PREGUICA,
		"color": Color(0.52, 0.46, 0.40),
	},
	{
		"id": "tamandua",
		"name": "Tamanduá-Bandeira",
		"desc": "Cauda gigante e estilo único",
		"cost": 260,
		"scene": SCENE_TAMANDUA,
		"color": Color(0.42, 0.32, 0.25),
	},
	{
		"id": "lobo_guara",
		"name": "Lobo-Guará",
		"desc": "Pernas longas do Cerrado",
		"cost": 300,
		"scene": SCENE_LOBO,
		"color": Color(0.86, 0.34, 0.08),
	},
	{
		"id": "arara_juba",
		"name": "Arara-Juba",
		"desc": "Amarela com pontas verdes nas asas",
		"cost": 340,
		"scene": SCENE_ARARA_JUBA,
		"color": Color(0.98, 0.82, 0.10),
	},
	{
		"id": "quati",
		"name": "Quati",
		"desc": "Focinho comprido e cauda listrada",
		"cost": 380,
		"scene": SCENE_QUATI,
		"color": Color(0.62, 0.38, 0.18),
	},
	{
		"id": "ema",
		"name": "Ema",
		"desc": "Pernas longas do Cerrado",
		"cost": 420,
		"scene": SCENE_EMA,
		"color": Color(0.50, 0.44, 0.36),
	},
]

var LEVELS: Array[Dictionary] = [
	{
		"id": "parque",
		"name": "Parque Ensolarado",
		"goal": 350.0,
		"tile": SCENE_PISTA_PARQUE,
		"decor": [SCENE_ARVORE, SCENE_ARBUSTO],
		"sway": true,
		"sky_top": Color(0.20, 0.56, 0.94),
		"sky_hor": Color(0.66, 0.88, 0.99),
		"gnd_bot": Color(0.20, 0.54, 0.22),
		"fog": Color(0.64, 0.86, 0.98),
		"sun_col": Color(1.0, 0.96, 0.86),
		"sun_eng": 0.78,
		"amb_col": Color(0.76, 0.86, 0.96),
		"amb_eng": 0.25,
		"exposure": 0.66,
		"leaf_colors": [Color(0.24, 0.76, 0.24), Color(0.45, 0.84, 0.28), Color(0.86, 0.88, 0.25)],
		"leaf_count": 22,
		"obstacles": ["barreira", "pedra", "tronco", "galho", "lama", "carrinho"],
		"badge_col": Color(0.18, 0.68, 0.32),
	},
	{
		"id": "outono",
		"name": "Floresta de Outono",
		"goal": 500.0,
		"tile": SCENE_PISTA_OUTONO,
		"decor": [SCENE_ARVORE_OUTONO, SCENE_ARBUSTO_OUTONO],
		"sway": true,
		"sky_top": Color(0.46, 0.34, 0.58),
		"sky_hor": Color(0.98, 0.66, 0.40),
		"gnd_bot": Color(0.50, 0.24, 0.10),
		"fog": Color(0.95, 0.68, 0.46),
		"sun_col": Color(1.0, 0.78, 0.48),
		"sun_eng": 0.85,
		"amb_col": Color(0.96, 0.74, 0.56),
		"amb_eng": 0.28,
		"exposure": 0.68,
		"leaf_colors": [Color(0.96, 0.40, 0.08), Color(0.98, 0.68, 0.10), Color(0.84, 0.18, 0.10)],
		"leaf_count": 38,
		"obstacles": ["tronco", "galho", "pedra", "lama", "barreira", "coco"],
		"badge_col": Color(0.86, 0.40, 0.12),
	},
	{
		"id": "praia",
		"name": "Praia Tropical",
		"goal": 650.0,
		"tile": SCENE_PISTA_PRAIA,
		"decor": [SCENE_PALMEIRA, SCENE_GUARDA_SOL],
		"sway": true,
		"sky_top": Color(0.10, 0.64, 0.96),
		"sky_hor": Color(0.64, 0.94, 1.0),
		"gnd_bot": Color(0.12, 0.62, 0.80),
		"fog": Color(0.62, 0.92, 0.98),
		"sun_col": Color(1.0, 0.98, 0.88),
		"sun_eng": 0.66,
		"amb_col": Color(0.72, 0.88, 0.96),
		"amb_eng": 0.22,
		"exposure": 0.52,
		"leaf_colors": [Color(0.20, 0.78, 0.34), Color(1.0, 0.44, 0.58), Color(1.0, 0.84, 0.20)],
		"leaf_count": 20,
		"obstacles": ["coco", "barreira", "galho", "lama", "carrinho", "pedra"],
		"badge_col": Color(0.08, 0.62, 0.82),
	},
	{
		"id": "cidade",
		"name": "Cidade à Noite",
		"goal": 800.0,
		"tile": SCENE_PISTA_CIDADE,
		"decor": [SCENE_PREDIO, SCENE_POSTE],
		"sway": false,
		"sky_top": Color(0.06, 0.10, 0.24),
		"sky_hor": Color(0.20, 0.26, 0.48),
		"gnd_bot": Color(0.08, 0.10, 0.18),
		"fog": Color(0.16, 0.22, 0.40),
		"sun_col": Color(0.82, 0.88, 1.0),
		"sun_eng": 0.90,
		"amb_col": Color(0.45, 0.54, 0.80),
		"amb_eng": 0.52,
		"exposure": 0.92,
		"leaf_colors": [Color(1.0, 0.90, 0.30), Color(0.32, 0.92, 1.0), Color(1.0, 0.48, 0.86)],
		"leaf_count": 24,
		"obstacles": ["carrinho", "barreira", "galho", "lama", "pedra", "coco"],
		"badge_col": Color(0.34, 0.28, 0.78),
		"wet_road": 0.55,
	},
	{
		"id": "beiramar",
		"name": "Beira-Mar",
		"goal": 950.0,
		"tile": SCENE_PISTA_BEIRAMAR,
		"decor": [SCENE_FAROL, SCENE_BARCO],
		"sway": false,
		"sky_top": Color(0.12, 0.52, 0.94),
		"sky_hor": Color(0.68, 0.91, 1.0),
		"gnd_bot": Color(0.02, 0.24, 0.52),
		"fog": Color(0.62, 0.88, 0.98),
		"sun_col": Color(1.0, 0.97, 0.86),
		"sun_eng": 0.85,
		"amb_col": Color(0.72, 0.88, 1.0),
		"amb_eng": 0.28,
		"exposure": 0.64,
		"leaf_colors": [Color(0.95, 0.98, 1.0), Color(0.55, 0.92, 1.0), Color(1.0, 0.92, 0.55)],
		"leaf_count": 18,
		"obstacles": ["onda", "caranguejo", "barreira", "galho", "lama", "coco"],
		"badge_col": Color(0.05, 0.56, 0.78),
		"wet_road": 0.82,
		"ocean": true,
	},
	{
		"id": "amazonia",
		"name": "Floresta Amazônica",
		"goal": 1100.0,
		"tile": SCENE_PISTA_AMAZONIA,
		"decor": [SCENE_ARVORE_AMAZONIA, SCENE_SAMAMBAIA],
		"sway": true,
		"sky_top": Color(0.12, 0.46, 0.56),
		"sky_hor": Color(0.54, 0.84, 0.72),
		"gnd_bot": Color(0.06, 0.28, 0.14),
		"fog": Color(0.50, 0.80, 0.68),
		"sun_col": Color(0.98, 0.96, 0.78),
		"sun_eng": 0.76,
		"amb_col": Color(0.54, 0.78, 0.64),
		"amb_eng": 0.30,
		"exposure": 0.66,
		"leaf_colors": [Color(0.14, 0.74, 0.24), Color(0.32, 0.84, 0.30), Color(0.96, 0.84, 0.24)],
		"leaf_count": 32,
		"obstacles": ["cipo", "raiz", "jacare", "lama", "tronco"],
		"badge_col": Color(0.10, 0.54, 0.24),
	},
	{
		"id": "pantanal",
		"name": "Pantanal",
		"goal": 1250.0,
		"tile": SCENE_PISTA_PANTANAL,
		"decor": [SCENE_IPE, SCENE_TUIUIU],
		"sway": true,
		"sky_top": Color(0.24, 0.56, 0.90),
		"sky_hor": Color(0.88, 0.88, 0.74),
		"gnd_bot": Color(0.12, 0.34, 0.26),
		"fog": Color(0.76, 0.86, 0.78),
		"sun_col": Color(1.0, 0.92, 0.72),
		"sun_eng": 0.82,
		"amb_col": Color(0.78, 0.86, 0.76),
		"amb_eng": 0.28,
		"exposure": 0.66,
		"leaf_colors": [Color(1.0, 0.84, 0.10), Color(0.98, 0.92, 0.36), Color(0.26, 0.72, 0.28)],
		"leaf_count": 26,
		"obstacles": ["jacare", "tronco", "cipo", "lama", "pedra"],
		"badge_col": Color(0.78, 0.62, 0.08),
		"ocean": true,
		"water_shallow": Color(0.14, 0.48, 0.42),
		"water_deep": Color(0.05, 0.22, 0.24),
	},
	{
		"id": "cataratas",
		"name": "Cataratas do Iguaçu",
		"goal": 1400.0,
		"tile": SCENE_PISTA_CATARATAS,
		"decor": [SCENE_CACHOEIRA, SCENE_ARVORE],
		"sway": false,
		"sky_top": Color(0.16, 0.58, 0.96),
		"sky_hor": Color(0.76, 0.94, 1.0),
		"gnd_bot": Color(0.08, 0.38, 0.56),
		"fog": Color(0.72, 0.92, 0.98),
		"sun_col": Color(1.0, 0.98, 0.90),
		"sun_eng": 0.86,
		"amb_col": Color(0.74, 0.90, 0.98),
		"amb_eng": 0.32,
		"exposure": 0.64,
		"leaf_colors": [Color(0.96, 0.99, 1.0), Color(0.68, 0.94, 1.0), Color(0.32, 0.84, 0.42)],
		"leaf_count": 30,
		"obstacles": ["onda", "pedra", "cipo", "lama", "jacare"],
		"badge_col": Color(0.08, 0.64, 0.78),
		"wet_road": 0.85,
		"ocean": true,
		"rainbow": true,
	},
	{
		"id": "lencois",
		"name": "Lençóis Maranhenses",
		"goal": 1550.0,
		"tile": SCENE_PISTA_LENCOIS,
		"decor": [SCENE_DUNA, SCENE_PALMEIRA],
		"sway": false,
		"sky_top": Color(0.10, 0.56, 0.96),
		"sky_hor": Color(0.70, 0.92, 1.0),
		"gnd_bot": Color(0.06, 0.46, 0.66),
		"fog": Color(0.68, 0.90, 0.98),
		"sun_col": Color(1.0, 0.98, 0.90),
		"sun_eng": 0.66,
		"amb_col": Color(0.76, 0.90, 0.98),
		"amb_eng": 0.22,
		"exposure": 0.52,
		"leaf_colors": [Color(1.0, 0.96, 0.82), Color(0.36, 0.92, 0.98), Color(1.0, 0.84, 0.24)],
		"leaf_count": 20,
		"obstacles": ["coco", "caranguejo", "barreira", "onda", "lama"],
		"badge_col": Color(0.12, 0.70, 0.82),
		"ocean": true,
		"water_shallow": Color(0.06, 0.80, 0.80),
		"water_deep": Color(0.02, 0.42, 0.68),
	},
	{
		"id": "carnaval",
		"name": "Rio no Carnaval",
		"goal": 1600.0,
		"tile": SCENE_PISTA_CARNAVAL,
		"decor": [SCENE_CRISTO, SCENE_PAO_ACUCAR],
		"sway": false,
		"sky_top": Color(0.18, 0.36, 0.82),
		"sky_hor": Color(1.0, 0.66, 0.46),
		"gnd_bot": Color(0.12, 0.28, 0.50),
		"fog": Color(0.92, 0.70, 0.58),
		"sun_col": Color(1.0, 0.90, 0.72),
		"sun_eng": 0.84,
		"amb_col": Color(0.86, 0.78, 0.82),
		"amb_eng": 0.32,
		"exposure": 0.66,
		"leaf_colors": [Color(1.0, 0.20, 0.58), Color(1.0, 0.86, 0.10), Color(0.16, 0.88, 0.46), Color(0.18, 0.78, 1.0)],
		"leaf_count": 42,
		"obstacles": ["carro_carnaval", "barreira", "galho", "coco"],
		"badge_col": Color(0.76, 0.18, 0.72),
		"wet_road": 0.45,
		"start_speed": 16.6,
		"max_speed": 21.4,
		"speed_accel": 0.13,
		"spawn_gap_base": 24.5,
		"spawn_gap_min": 17.8,
		"spawn_gap_factor": 0.20,
		"two_obs_chance": 0.30,
		"safe_start": 120.0,
		"mover_speed": 1.05,
		"coco_roll": 2.8,
		"hit_scale": 0.90,
	},
	{
		"id": "cerrado",
		"name": "Cerrado Dourado",
		"goal": 1750.0,
		"tile": SCENE_PISTA_CERRADO,
		"decor": [SCENE_ARVORE_CERRADO, SCENE_CUPINZEIRO, SCENE_IPE, SCENE_CAPIM, SCENE_IPE_ROXO],
		"sway": true,
		"sky_top": Color(0.18, 0.46, 0.86),
		"sky_hor": Color(0.98, 0.72, 0.32),
		"gnd_bot": Color(0.46, 0.32, 0.10),
		"fog": Color(0.86, 0.62, 0.28),
		"sun_col": Color(1.0, 0.82, 0.48),
		"sun_eng": 1.05,
		"amb_col": Color(0.78, 0.62, 0.38),
		"amb_eng": 0.34,
		"exposure": 0.72,
		"leaf_colors": [Color(0.98, 0.82, 0.16), Color(0.74, 0.30, 0.82), Color(0.98, 0.94, 0.72), Color(0.36, 0.72, 0.28)],
		"leaf_count": 34,
		"obstacles": ["quero_quero", "cupinzeiro", "tronco", "galho", "pedra"],
		"badge_col": Color(0.82, 0.52, 0.08),
		"birds": true,
		"fog_begin": 52.0,
		"fog_end": 118.0,
		"night_bloom": true,
		"powerup": true,
	},
	{
		"id": "chapada",
		"name": "Chapada Diamantina",
		"goal": 1900.0,
		"tile": SCENE_PISTA_CHAPADA,
		"decor": [SCENE_MORRO_CHAPADA, SCENE_CACHOEIRA_CHAPADA, SCENE_ARVORE, SCENE_SAMAMBAIA],
		"sway": false,
		"sky_top": Color(0.12, 0.42, 0.86),
		"sky_hor": Color(0.96, 0.62, 0.38),
		"gnd_bot": Color(0.42, 0.16, 0.08),
		"fog": Color(0.78, 0.48, 0.32),
		"sun_col": Color(1.0, 0.78, 0.52),
		"sun_eng": 1.0,
		"amb_col": Color(0.72, 0.48, 0.34),
		"amb_eng": 0.30,
		"exposure": 0.70,
		"leaf_colors": [Color(0.86, 0.38, 0.16), Color(0.98, 0.74, 0.28), Color(0.96, 0.90, 0.72), Color(0.62, 0.22, 0.12)],
		"leaf_count": 30,
		"obstacles": ["pedra_rolante", "spray", "sucuri", "pedra", "cipo"],
		"badge_col": Color(0.72, 0.26, 0.10),
		"fog_begin": 48.0,
		"fog_end": 112.0,
		"powerup": true,
	},
	{
		"id": "jalapao",
		"name": "Jalapão",
		"goal": 2050.0,
		"tile": SCENE_PISTA_JALAPAO,
		"decor": [SCENE_BURITI, SCENE_DUNA_JALA, SCENE_FERVEDOURO, SCENE_CAPIM],
		"sway": true,
		"sky_top": Color(0.10, 0.42, 0.88),
		"sky_hor": Color(0.55, 0.78, 0.92),
		"gnd_bot": Color(0.72, 0.46, 0.16),
		"fog": Color(0.62, 0.76, 0.78),
		"sun_col": Color(1.0, 0.92, 0.72),
		"sun_eng": 0.96,
		"amb_col": Color(0.62, 0.78, 0.80),
		"amb_eng": 0.28,
		"exposure": 0.56,
		"leaf_colors": [Color(0.96, 0.78, 0.28), Color(0.18, 0.78, 0.74), Color(0.98, 0.94, 0.78), Color(0.98, 0.52, 0.22)],
		"leaf_count": 32,
		"obstacles": ["fervedouro", "tronco_ponte", "sucuri", "pedra", "coco"],
		"badge_col": Color(0.08, 0.62, 0.64),
		"fog_begin": 50.0,
		"fog_end": 120.0,
		"powerup": true,
	},
]

# ============================================================
# GAME STATE & PERSISTENCE
# ============================================================
var state: GameState = GameState.MENU
var current_level_idx: int = 0
var unlocked_level: int = 0
var completed_levels: Array[bool] = []
var current_animal_idx: int = 0
var unlocked_animals: Array[bool] = []
var total_coins: int = 0
var best_score: int = 0
var audio_enabled: bool = true

# Run state
var current_lane: int = 1
var speed: float = BASE_SPEED
var distance: float = 0.0
var run_coins: int = 0
var score: int = 0
var is_new_record: bool = false
var endless_after_goal: bool = false

# Player physics & animation
var player_root: Node3D
var player_visual: Node3D
var player_anim: AnimationPlayer
var current_anim_name: String = ""
var player_y: float = 0.0
var player_vy: float = 0.0
var is_grounded: bool = true
var is_sliding: bool = false
var slide_timer: float = 0.0
var queued_slide: bool = false
var slow_timer: float = 0.0
var squash_scale: Vector3 = Vector3.ONE
var step_leaf_timer: float = 0.0

# Scene nodes
var world_env: WorldEnvironment
var sun_light: DirectionalLight3D
var camera: Camera3D
var cam_base_pos := Vector3(0.0, 4.15, 6.2)
var cam_shake: float = 0.0

# World containers & pools
var world_holder: Node3D
var tiles: Array[Node3D] = []
var scenery: Array[Dictionary] = [] # {node, base_rot_y, phase, sway}
var clouds: Array[Node3D] = []
var seagulls: Array[Dictionary] = []
var sky_flocks: Array[Dictionary] = []
var mist_puffs: Array[Dictionary] = []
var fireflies: Array[Dictionary] = []
var dust_motes: Array[Dictionary] = []
var sky_mat: ShaderMaterial
var ocean_mesh: MeshInstance3D
var post_grade_mat: ShaderMaterial
var coin_shader_mat: ShaderMaterial
var ambient_leaves: Array[Dictionary] = [] # {node, phase, drift_x, fall_spd, rot_spd}
var obstacles: Array[Dictionary] = [] # {node, type, lane, half_w, height, half_d, move_phase, hit_mud, passed_slide}
var active_coins: Array[Dictionary] = []
var burst_particles: Array[Dictionary] = []

var next_spawn_dist: float = 18.0
var rng := RandomNumberGenerator.new()

# Audio players
var bgm_player: AudioStreamPlayer
var sfx_players: Array[AudioStreamPlayer] = []
var sfx_idx: int = 0

# Touch / Swipe
var touch_active: bool = false
var touch_start: Vector2 = Vector2.ZERO
var swipe_consumed: bool = false
const SWIPE_THRESHOLD := 32.0

# Particle resources
var coin_burst_mesh: BoxMesh
var coin_burst_mat: StandardMaterial3D
var mud_burst_mat: StandardMaterial3D

# UI Nodes
var ui_layer: CanvasLayer
var hud_panel: Control
var lbl_score: Label
var lbl_coins: Label
var lbl_hud_best: Label
var lbl_fase_prog: Label
var prog_bar: ProgressBar
var lbl_banner: Label
var banner_timer: float = 0.0

var menu_overlay: Control
var lbl_menu_info: Label
var lbl_menu_coins: Label
var btn_sound: Button

var levels_overlay: Control
var levels_list_vbox: VBoxContainer

var animals_overlay: Control
var animals_list_vbox: VBoxContainer
var lbl_animals_coins: Label

var win_overlay: Control
var lbl_win_title: Label
var lbl_win_stats: Label
var btn_next_level: Button

var gameover_overlay: Control
var lbl_go_score: Label
var lbl_go_coins: Label
var lbl_go_best: Label
var lbl_new_record: Label

var preview_autostart: bool = false
var screenshot_path: String = ""
var screenshot_frames: int = 0
var screenshot_menu_animals: bool = false
var screenshot_closeup: bool = false
var magnet_timer: float = 0.0
var night_bloom_on: bool = false
var powerups: Array[Dictionary] = []
var force_night_preview: bool = false


func _ready() -> void:
	rng.randomize()
	_ensure_progress_arrays()
	_load_save()
	_check_web_preview_params()
	_check_cli_preview_params()
	_setup_audio()
	_setup_environment()
	_setup_camera()
	world_holder = Node3D.new()
	add_child(world_holder)
	_setup_particle_resources()
	_build_level_world(current_level_idx)
	_setup_player()
	_setup_ui()
	_enter_menu()
	if screenshot_menu_animals:
		_open_animals_modal()
	elif screenshot_closeup:
		menu_overlay.visible = false
		hud_panel.visible = false
		_play_anim("Celebrate", true, 1.0)
	elif preview_autostart:
		_start_game()


func _ensure_progress_arrays() -> void:
	while completed_levels.size() < LEVELS.size():
		completed_levels.append(false)
	if completed_levels.size() > LEVELS.size():
		completed_levels.resize(LEVELS.size())
	while unlocked_animals.size() < ANIMALS.size():
		unlocked_animals.append(unlocked_animals.size() == 0)
	if unlocked_animals.size() > ANIMALS.size():
		unlocked_animals.resize(ANIMALS.size())
	if unlocked_animals.size() > 0:
		unlocked_animals[0] = true


func _apply_preview_selection(fase_val: String, animal_val: String) -> void:
	if fase_val.is_valid_int():
		var idx := clampi(int(fase_val), 0, LEVELS.size() - 1)
		current_level_idx = idx
		unlocked_level = maxi(unlocked_level, idx)
	if animal_val.is_valid_int():
		var aidx := clampi(int(animal_val), 0, ANIMALS.size() - 1)
		current_animal_idx = aidx
		unlocked_animals[aidx] = true


func _check_web_preview_params() -> void:
	if OS.has_feature("web"):
		var q_fase = JavaScriptBridge.eval("new URLSearchParams(window.location.search).get('fase')")
		var q_animal = JavaScriptBridge.eval("new URLSearchParams(window.location.search).get('animal')")
		_apply_preview_selection(str(q_fase) if q_fase != null else "", str(q_animal) if q_animal != null else "")


func _check_cli_preview_params() -> void:
	var fase_val := ""
	var animal_val := ""
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--fase="):
			fase_val = arg.substr(7)
		elif arg.begins_with("--animal="):
			animal_val = arg.substr(9)
		elif arg.begins_with("--screenshot="):
			screenshot_path = arg.substr(13)
			preview_autostart = true
		elif arg == "--autostart":
			preview_autostart = true
		elif arg == "--animals-menu":
			screenshot_menu_animals = true
		elif arg == "--closeup":
			screenshot_closeup = true
		elif arg == "--night":
			force_night_preview = true
			preview_autostart = true
	if screenshot_closeup:
		preview_autostart = false
	_apply_preview_selection(fase_val, animal_val)


func _load_save() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) == OK:
		best_score = int(cfg.get_value("stats", "best_score", 0))
		total_coins = int(cfg.get_value("stats", "total_coins", 0))
		unlocked_level = clampi(int(cfg.get_value("progress", "unlocked_level", 0)), 0, LEVELS.size() - 1)
		current_level_idx = clampi(int(cfg.get_value("progress", "current_level", 0)), 0, unlocked_level)
		current_animal_idx = clampi(int(cfg.get_value("progress", "current_animal", 0)), 0, ANIMALS.size() - 1)
		audio_enabled = bool(cfg.get_value("settings", "audio_enabled", true))
		_ensure_progress_arrays()
		for i in range(LEVELS.size()):
			completed_levels[i] = bool(cfg.get_value("progress", "completed_%d" % i, false))
		for i in range(ANIMALS.size()):
			unlocked_animals[i] = bool(cfg.get_value("animals", "unlocked_%d" % i, i == 0))
		unlocked_animals[0] = true
		if not unlocked_animals[current_animal_idx]:
			current_animal_idx = 0


func _save_data() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("stats", "best_score", best_score)
	cfg.set_value("stats", "total_coins", total_coins)
	cfg.set_value("progress", "unlocked_level", unlocked_level)
	cfg.set_value("progress", "current_level", current_level_idx)
	cfg.set_value("progress", "current_animal", current_animal_idx)
	cfg.set_value("settings", "audio_enabled", audio_enabled)
	for i in range(LEVELS.size()):
		cfg.set_value("progress", "completed_%d" % i, completed_levels[i])
	for i in range(ANIMALS.size()):
		cfg.set_value("animals", "unlocked_%d" % i, unlocked_animals[i])
	cfg.save(SAVE_PATH)


func _setup_audio() -> void:
	bgm_player = AudioStreamPlayer.new()
	var bgm_copy := BGM_STREAM.duplicate()
	if bgm_copy is AudioStreamWAV:
		bgm_copy.loop_mode = AudioStreamWAV.LOOP_FORWARD
		bgm_copy.loop_begin = 0
		bgm_copy.loop_end = int(bgm_copy.get_length() * bgm_copy.mix_rate)
	bgm_player.stream = bgm_copy
	bgm_player.volume_db = -14.0
	add_child(bgm_player)

	for _i in range(5):
		var sp := AudioStreamPlayer.new()
		sp.volume_db = -4.0
		add_child(sp)
		sfx_players.append(sp)


func _play_sfx(stream: AudioStream, pitch: float = 1.0) -> void:
	if not audio_enabled:
		return
	var p := sfx_players[sfx_idx]
	sfx_idx = (sfx_idx + 1) % sfx_players.size()
	p.stream = stream
	p.pitch_scale = pitch
	p.play()


func _ensure_bgm() -> void:
	if audio_enabled:
		if not bgm_player.playing:
			bgm_player.play()
	else:
		if bgm_player.playing:
			bgm_player.stop()


func _setup_environment() -> void:
	world_env = WorldEnvironment.new()
	var env := Environment.new()
	var sky := Sky.new()
	sky_mat = ShaderMaterial.new()
	sky_mat.shader = SHADER_SKY
	sky.sky_material = sky_mat
	env.background_mode = Environment.BG_SKY
	env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.fog_enabled = true
	env.fog_mode = Environment.FOG_MODE_DEPTH
	env.fog_depth_begin = 42.0
	env.fog_depth_end = 118.0
	env.fog_sky_affect = 0.05
	env.glow_enabled = true
	env.glow_intensity = 0.42
	env.glow_bloom = 0.12
	env.glow_hdr_threshold = 0.82
	world_env.environment = env
	add_child(world_env)

	sun_light = DirectionalLight3D.new()
	sun_light.shadow_enabled = true
	sun_light.shadow_bias = 0.05
	sun_light.shadow_blur = 1.4
	sun_light.rotation_degrees = Vector3(-42.0, 28.0, 0.0)
	add_child(sun_light)


func _setup_camera() -> void:
	camera = Camera3D.new()
	camera.fov = 58.0
	camera.near = 0.2
	camera.far = 190.0
	camera.position = cam_base_pos
	add_child(camera)
	camera.look_at(Vector3(0.0, 1.0, -7.5), Vector3.UP)


func _setup_particle_resources() -> void:
	coin_burst_mesh = BoxMesh.new()
	coin_burst_mesh.size = Vector3(0.18, 0.18, 0.18)
	coin_burst_mat = StandardMaterial3D.new()
	coin_burst_mat.albedo_color = Color(1.0, 0.86, 0.18)
	coin_burst_mat.emission_enabled = true
	coin_burst_mat.emission = Color(1.0, 0.78, 0.10)
	coin_burst_mat.emission_energy_multiplier = 1.4

	mud_burst_mat = StandardMaterial3D.new()
	mud_burst_mat.albedo_color = Color(0.38, 0.24, 0.12)
	coin_shader_mat = ShaderMaterial.new()
	coin_shader_mat.shader = SHADER_COIN_SHIMMER


func _build_level_world(level_idx: int) -> void:
	# Clear existing world props
	for child in world_holder.get_children():
		child.queue_free()
	tiles.clear()
	scenery.clear()
	clouds.clear()
	seagulls.clear()
	sky_flocks.clear()
	mist_puffs.clear()
	fireflies.clear()
	dust_motes.clear()
	ambient_leaves.clear()
	ocean_mesh = null

	var lv: Dictionary = LEVELS[level_idx]

	# Apply theme sky, fog, lighting
	night_bloom_on = false
	_apply_level_look(lv, false)

	# 11 seamless road tiles
	var tile_scene: PackedScene = lv.tile
	var wet_val: float = float(lv.get("wet_road", 0.0))
	for i in range(NUM_TILES):
		var tile: Node3D = tile_scene.instantiate()
		tile.position = Vector3(0.0, 0.0, 15.0 - i * TILE_LENGTH)
		_apply_ground_detail(tile, lv)
		if wet_val > 0.0:
			_apply_wet_road_shader(tile, lv.sky_hor, lv.sun_col, wet_val)
		world_holder.add_child(tile)
		tiles.append(tile)

	# Realistic Gerstner-wave Ocean plane for Fase 5: Beira-Mar!
	if bool(lv.get("ocean", false)):
		var pm := PlaneMesh.new()
		pm.size = Vector2(140.0, 140.0)
		pm.subdivide_width = 64
		pm.subdivide_depth = 64
		var omat := ShaderMaterial.new()
		omat.shader = SHADER_OCEAN
		if lv.has("water_shallow"):
			omat.set_shader_parameter("shallow_color", lv.water_shallow)
		if lv.has("water_deep"):
			omat.set_shader_parameter("deep_color", lv.water_deep)
		ocean_mesh = MeshInstance3D.new()
		ocean_mesh.mesh = pm
		omat.set_shader_parameter("sky_zenith", lv.sky_top)
		omat.set_shader_parameter("sky_horizon", lv.sky_hor)
		omat.set_shader_parameter("sun_color", lv.sun_col)
		ocean_mesh.material_override = omat
		ocean_mesh.position = Vector3(0.0, -0.78, -42.0)
		world_holder.add_child(ocean_mesh)

		# Rainbow arches over Iguazu Falls!
		if bool(lv.get("rainbow", false)):
			for rz in [-26.0, -64.0]:
				var rb: Node3D = SCENE_ARCO_IRIS.instantiate()
				rb.position = Vector3(0.0, 1.2, rz)
				world_holder.add_child(rb)

		# Gliding coastal seagulls!
		_spawn_flying_birds(SCENE_GAIVOTA, 7)

	if bool(lv.get("birds", false)):
		_spawn_flying_birds(SCENE_QUERO_QUERO, 6)

	# Side decor
	var decor_scenes: Array = lv.decor
	var do_sway: bool = lv.sway
	for i in range(28):
		var z_pos := 12.0 - i * 3.6
		for side in [-1.0, 1.0]:
			var pick_first := rng.randf() < 0.62
			var sc_scene: PackedScene = decor_scenes[rng.randi_range(0, decor_scenes.size() - 1)] if decor_scenes.size() > 2 else (decor_scenes[0] if pick_first else decor_scenes[1])
			var prop: Node3D = sc_scene.instantiate()
			var x_off: float
			var y_pos := 0.0
			var is_boat := false
			if lv.id == "cidade":
				x_off = rng.randf_range(6.6, 11.0) if pick_first else 4.35
				prop.rotation.y = (0.0 if side < 0.0 else PI) if not pick_first else (PI * 0.5 * rng.randi_range(0, 3))
			elif lv.id == "beiramar":
				if i % 3 != 0:
					prop.queue_free()
					continue
				if pick_first and i % 6 == 0:
					x_off = rng.randf_range(8.5, 14.5)
					y_pos = -0.35
					prop.rotation.y = rng.randf_range(0.0, TAU)
				else:
					prop.queue_free()
					prop = SCENE_BARCO.instantiate()
					x_off = rng.randf_range(8.2, 18.0)
					y_pos = -0.82
					prop.rotation.y = rng.randf_range(0.0, TAU)
					is_boat = true
			elif lv.id == "pantanal":
				if i % 2 != 0:
					prop.queue_free()
					continue
				x_off = rng.randf_range(5.8, 12.0) if pick_first else rng.randf_range(4.8, 9.0)
				y_pos = -0.55 if not pick_first else -0.35
				prop.rotation.y = rng.randf_range(0.0, TAU)
			elif lv.id == "cataratas":
				if i % 3 != 0:
					prop.queue_free()
					continue
				x_off = rng.randf_range(9.0, 12.5) if pick_first else rng.randf_range(5.5, 8.5)
				y_pos = -0.45
				prop.rotation.y = 0.0 if pick_first else rng.randf_range(0.0, TAU)
			elif lv.id == "lencois":
				if i % 2 != 0:
					prop.queue_free()
					continue
				x_off = rng.randf_range(8.5, 15.0) if pick_first else rng.randf_range(5.5, 9.5)
				y_pos = -0.4
				prop.rotation.y = rng.randf_range(0.0, TAU)
			elif lv.id == "carnaval":
				if i % 4 != 0:
					prop.queue_free()
					continue
				x_off = rng.randf_range(10.5, 16.5)
				y_pos = -0.3
				prop.rotation.y = 0.0 if side < 0.0 else PI
			elif lv.id == "cerrado":
				x_off = rng.randf_range(5.4, 12.2)
				prop.rotation.y = rng.randf_range(0.0, TAU)
			elif lv.id == "chapada":
				x_off = rng.randf_range(7.4, 14.0)
				y_pos = -0.15
				prop.rotation.y = rng.randf_range(-0.3, 0.3) if sc_scene == SCENE_CACHOEIRA_CHAPADA else rng.randf_range(0.0, TAU)
				if sc_scene == SCENE_CACHOEIRA_CHAPADA:
					_apply_named_shader(prop, SHADER_WATERFALL, "Water")
			elif lv.id == "jalapao":
				x_off = rng.randf_range(5.8, 12.5)
				y_pos = -0.08
				prop.rotation.y = rng.randf_range(0.0, TAU)
				if sc_scene == SCENE_FERVEDOURO:
					_apply_named_shader(prop, SHADER_POOL, "Pool")
			else:
				x_off = rng.randf_range(5.2, 11.2) if pick_first else rng.randf_range(4.4, 7.2)
				prop.rotation.y = rng.randf_range(0.0, TAU)
			prop.position = Vector3(side * x_off, y_pos, z_pos + rng.randf_range(-0.9, 0.9))
			var sc := rng.randf_range(0.88, 1.28)
			if lv.id == "cidade" and pick_first:
				prop.scale = Vector3(sc, rng.randf_range(0.75, 1.45), sc)
			else:
				prop.scale = Vector3.ONE * sc
			if do_sway or _prop_sways(sc_scene):
				_apply_foliage_wind_shader(prop, lv.sky_hor)
			else:
				_apply_stylized_prop(prop, lv.sun_col, 0.0)
			world_holder.add_child(prop)
			scenery.append({
				"node": prop,
				"base_y": y_pos,
				"phase": rng.randf_range(0.0, TAU),
				"sway": do_sway,
				"boat": is_boat,
			})

	_spawn_level_landmarks(lv)
	_spawn_sky_life(lv)
	_spawn_river_water(lv)

	# Soft drifting clouds, kept high so they read as sky rather than blobs
	for _i in range(8):
		var cl: Node3D = (SCENE_NUVEM if _i % 2 == 0 else SCENE_NUVEM_B).instantiate()
		cl.position = Vector3(
			rng.randf_range(-22.0, 22.0),
			rng.randf_range(8.2, 12.4),
			rng.randf_range(-78.0, -22.0)
		)
		cl.scale = Vector3.ONE * rng.randf_range(1.8, 3.4)
		_apply_cloud_shader(cl, lv, false)
		world_holder.add_child(cl)
		clouds.append(cl)

	# Confete ambiente: pecas chatas que giram e flutuam na paleta da fase
	var leaf_cols: Array = lv.leaf_colors
	var leaf_n: int = lv.leaf_count
	for _i in range(leaf_n):
		var lf: Node3D = (SCENE_CONFETE if _i % 3 != 0 else SCENE_CONFETE_LOSANGO).instantiate()
		var col: Color = leaf_cols[rng.randi_range(0, leaf_cols.size() - 1)]
		_tint_confetti(lf, col, lv.id == "cidade" or night_bloom_on)
		lf.position = Vector3(
			rng.randf_range(-7.5, 7.5),
			rng.randf_range(0.8, 6.8),
			rng.randf_range(-42.0, 5.0)
		)
		lf.scale = Vector3.ONE * rng.randf_range(0.85, 1.45)
		lf.rotation = Vector3(rng.randf_range(0.0, TAU), rng.randf_range(0.0, TAU), rng.randf_range(0.0, TAU))
		world_holder.add_child(lf)
		ambient_leaves.append({
			"node": lf,
			"phase": rng.randf_range(0.0, TAU),
			"drift_x": rng.randf_range(-1.6, 1.6),
			"fall_spd": rng.randf_range(0.35, 1.15),
			"rot_spd": Vector3(rng.randf_range(-5.5, 5.5), rng.randf_range(-6.5, 6.5), rng.randf_range(-4.5, 4.5)),
			"base_scale": lf.scale.x,
		})


func _spawn_level_landmarks(lv: Dictionary) -> void:
	if lv.id == "chapada":
		for i in range(6):
			var z := 8.0 - i * 16.0
			for side in [-1.0, 1.0]:
				var mesa: Node3D = SCENE_MORRO_CHAPADA.instantiate()
				mesa.position = Vector3(side * 13.5, -0.2, z)
				mesa.scale = Vector3.ONE * 1.35
				mesa.rotation.y = 0.0 if side < 0.0 else PI
				_apply_stylized_prop(mesa, lv.sun_col, 0.0)
				world_holder.add_child(mesa)
				scenery.append({"node": mesa, "base_y": -0.2, "phase": 0.0, "sway": false, "boat": false})
				if i % 2 == 0:
					var fall: Node3D = SCENE_CACHOEIRA_CHAPADA.instantiate()
					fall.position = Vector3(side * 8.6, -0.1, z - 4.0)
					fall.rotation.y = PI * 0.5 if side < 0.0 else -PI * 0.5
					_apply_named_shader(fall, SHADER_WATERFALL, "Water")
					world_holder.add_child(fall)
					scenery.append({"node": fall, "base_y": -0.1, "phase": 0.0, "sway": false, "boat": false})
	elif lv.id == "jalapao":
		for i in range(7):
			var z := 10.0 - i * 14.0
			for side in [-1.0, 1.0]:
				var dune: Node3D = SCENE_DUNA_JALA.instantiate()
				dune.position = Vector3(side * 12.5, -0.15, z)
				dune.scale = Vector3.ONE * rng.randf_range(1.1, 1.5)
				_apply_stylized_prop(dune, lv.sun_col, 0.0)
				world_holder.add_child(dune)
				scenery.append({"node": dune, "base_y": -0.15, "phase": 0.0, "sway": false, "boat": false})
				var pool: Node3D = SCENE_FERVEDOURO.instantiate()
				pool.position = Vector3(side * 7.4, -0.05, z - 5.0)
				_apply_named_shader(pool, SHADER_POOL, "Pool")
				world_holder.add_child(pool)
				scenery.append({"node": pool, "base_y": -0.05, "phase": 0.0, "sway": false, "boat": false})
	elif lv.id == "cerrado":
		for i in range(8):
			var z := 9.0 - i * 12.0
			for side in [-1.0, 1.0]:
				var tree: Node3D = (SCENE_IPE if i % 2 == 0 else SCENE_IPE_ROXO).instantiate()
				tree.position = Vector3(side * rng.randf_range(6.2, 9.5), 0.0, z)
				tree.scale = Vector3.ONE * rng.randf_range(1.05, 1.35)
				_apply_foliage_wind_shader(tree, lv.sky_hor)
				world_holder.add_child(tree)
				scenery.append({"node": tree, "base_y": 0.0, "phase": rng.randf_range(0.0, TAU), "sway": true, "boat": false})
				var mound: Node3D = SCENE_CUPINZEIRO.instantiate()
				mound.position = Vector3(side * rng.randf_range(4.8, 6.4), 0.0, z - 4.0)
				world_holder.add_child(mound)
				scenery.append({"node": mound, "base_y": 0.0, "phase": 0.0, "sway": false, "boat": false})


func _spawn_flying_birds(scene: PackedScene, count: int) -> void:
	for _g in range(count):
		var bird: Node3D = scene.instantiate()
		bird.position = Vector3(rng.randf_range(-16.0, 16.0), rng.randf_range(5.0, 11.5), rng.randf_range(-75.0, -5.0))
		bird.scale = Vector3.ONE * rng.randf_range(0.9, 1.35)
		world_holder.add_child(bird)
		seagulls.append({
			"node": bird,
			"base_y": bird.position.y,
			"phase": rng.randf_range(0.0, TAU),
			"vx": rng.randf_range(1.6, 3.2) * (-1.0 if rng.randf() < 0.5 else 1.0),
		})


func _tint_confetti(node: Node, col: Color, glow: bool) -> void:
	if node is MeshInstance3D:
		var sm := ShaderMaterial.new()
		sm.shader = SHADER_CONFETTI
		sm.set_shader_parameter("piece_color", col)
		sm.set_shader_parameter("glow_strength", 0.85 if glow else 0.42)
		(node as MeshInstance3D).material_override = sm
	for child in node.get_children():
		_tint_confetti(child, col, glow)


func _tint_leaf(node: Node, col: Color, glow: bool) -> void:
	if node is MeshInstance3D:
		var mat := StandardMaterial3D.new()
		mat.albedo_color = col
		mat.roughness = 0.72
		if glow:
			mat.emission_enabled = true
			mat.emission = col
			mat.emission_energy_multiplier = 1.6
		node.material_override = mat
	for child in node.get_children():
		_tint_leaf(child, col, glow)


func _setup_player() -> void:
	if not is_instance_valid(player_root):
		player_root = Node3D.new()
		add_child(player_root)
	_swap_player_animal(current_animal_idx)


func _swap_player_animal(animal_idx: int) -> void:
	if is_instance_valid(player_visual):
		player_visual.queue_free()
	var a_scene: PackedScene = ANIMALS[animal_idx].scene
	player_visual = a_scene.instantiate()
	player_visual.scale = Vector3.ONE * 1.05
	_apply_toon_shader(player_visual, LEVELS[current_level_idx].sun_col)
	player_root.add_child(player_visual)
	player_anim = _find_animation_player(player_visual)
	current_anim_name = ""
	_play_anim("Idle", true, 1.0)


func _find_animation_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node
	for child in node.get_children():
		var found := _find_animation_player(child)
		if found:
			return found
	return null


func _play_anim(anim_name: String, loop: bool = true, speed_sc: float = 1.0) -> void:
	if not is_instance_valid(player_anim):
		return
	var target := anim_name
	if not player_anim.has_animation(target):
		# Fallback to first matching substring or first animation
		for a in player_anim.get_animation_list():
			if anim_name.to_lower() in a.to_lower():
				target = a
				break
		if not player_anim.has_animation(target):
			var all_a := player_anim.get_animation_list()
			if all_a.size() == 0:
				return
			target = all_a[0]
	var anim_res := player_anim.get_animation(target)
	if anim_res:
		anim_res.loop_mode = Animation.LOOP_LINEAR if loop else Animation.LOOP_NONE
	if current_anim_name != target:
		current_anim_name = target
		player_anim.play(target, 0.12)
	player_anim.speed_scale = speed_sc


# ============================================================
# UI CONSTRUCTION (PORTUGUESE, MOBILE-FIRST PORTRAIT)
# ============================================================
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


func _make_button(text: String, bg: Color, hover_bg: Color, min_size := Vector2(220, 60), font_size := 24) -> Button:
	var btn := Button.new()
	btn.text = text
	btn.custom_minimum_size = min_size
	btn.add_theme_font_size_override("font_size", font_size)
	btn.add_theme_color_override("font_color", Color.WHITE)
	btn.add_theme_color_override("font_hover_color", Color.WHITE)
	btn.add_theme_color_override("font_pressed_color", Color(0.95, 0.95, 0.95))
	btn.add_theme_stylebox_override("normal", _make_panel_style(bg, 28, Color(1, 1, 1, 0.45), 3))
	btn.add_theme_stylebox_override("hover", _make_panel_style(hover_bg, 28, Color(1, 1, 1, 0.7), 3))
	btn.add_theme_stylebox_override("pressed", _make_panel_style(bg.darkened(0.15), 28, Color(1, 1, 1, 0.5), 3))
	btn.focus_mode = Control.FOCUS_NONE
	return btn


func _setup_ui() -> void:
	# Lightweight 1-pass mobile vignette / color grade overlay
	var post_layer := CanvasLayer.new()
	post_layer.layer = 0
	add_child(post_layer)
	var post_rect := ColorRect.new()
	post_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	post_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	post_grade_mat = ShaderMaterial.new()
	post_grade_mat.shader = SHADER_POST_GRADE
	post_rect.material = post_grade_mat
	post_layer.add_child(post_rect)

	ui_layer = CanvasLayer.new()
	ui_layer.layer = 1
	add_child(ui_layer)

	# --- HUD ---
	hud_panel = Control.new()
	hud_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	hud_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(hud_panel)

	var hud_vbox := VBoxContainer.new()
	hud_vbox.set_anchors_preset(Control.PRESET_TOP_WIDE)
	hud_vbox.offset_left = 16
	hud_vbox.offset_right = -16
	hud_vbox.offset_top = 16
	hud_vbox.offset_bottom = 148
	hud_vbox.add_theme_constant_override("separation", 8)
	hud_vbox.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_panel.add_child(hud_vbox)

	var top_bar := HBoxContainer.new()
	top_bar.add_theme_constant_override("separation", 10)
	top_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_vbox.add_child(top_bar)

	# Score pill
	var score_box := _make_stat_pill("PONTOS", "0", Color(0.08, 0.14, 0.22, 0.80), Color(0.75, 0.90, 1.0), Color.WHITE)
	score_box.box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lbl_score = score_box.val
	top_bar.add_child(score_box.box)

	# Coins pill
	var coin_box := _make_stat_pill("MOEDAS", "0", Color(0.28, 0.19, 0.04, 0.84), Color(1.0, 0.88, 0.45), Color(1.0, 0.92, 0.35), Color(1.0, 0.82, 0.2, 0.65))
	lbl_coins = coin_box.val
	top_bar.add_child(coin_box.box)

	# Best pill
	var best_box := _make_stat_pill("RECORDE", str(best_score), Color(0.08, 0.14, 0.22, 0.76), Color(0.75, 0.95, 0.78), Color(0.85, 1.0, 0.85))
	lbl_hud_best = best_box.val
	top_bar.add_child(best_box.box)

	# Phase progress pill
	var prog_panel := PanelContainer.new()
	prog_panel.add_theme_stylebox_override("panel", _make_panel_style(Color(0.07, 0.12, 0.20, 0.74), 14, Color(1, 1, 1, 0.22), 1))
	hud_vbox.add_child(prog_panel)
	var pm := MarginContainer.new()
	pm.add_theme_constant_override("margin_left", 12)
	pm.add_theme_constant_override("margin_right", 12)
	pm.add_theme_constant_override("margin_top", 6)
	pm.add_theme_constant_override("margin_bottom", 6)
	prog_panel.add_child(pm)
	var pv := VBoxContainer.new()
	pv.add_theme_constant_override("separation", 4)
	pm.add_child(pv)

	lbl_fase_prog = Label.new()
	lbl_fase_prog.text = "Fase 1: Parque Ensolarado — 0m / 350m"
	lbl_fase_prog.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_fase_prog.add_theme_font_size_override("font_size", 15)
	lbl_fase_prog.add_theme_color_override("font_color", Color(0.95, 0.98, 1.0))
	pv.add_child(lbl_fase_prog)

	prog_bar = ProgressBar.new()
	prog_bar.custom_minimum_size = Vector2(0, 12)
	prog_bar.show_percentage = false
	var pb_bg := StyleBoxFlat.new()
	pb_bg.bg_color = Color(0.15, 0.20, 0.28, 0.9)
	pb_bg.corner_radius_top_left = 6
	pb_bg.corner_radius_top_right = 6
	pb_bg.corner_radius_bottom_left = 6
	pb_bg.corner_radius_bottom_right = 6
	var pb_fill := StyleBoxFlat.new()
	pb_fill.bg_color = Color(0.24, 0.84, 0.44)
	pb_fill.corner_radius_top_left = 6
	pb_fill.corner_radius_top_right = 6
	pb_fill.corner_radius_bottom_left = 6
	pb_fill.corner_radius_bottom_right = 6
	prog_bar.add_theme_stylebox_override("background", pb_bg)
	prog_bar.add_theme_stylebox_override("fill", pb_fill)
	pv.add_child(prog_bar)

	# Floating feedback banner (Mud / Slide bonus)
	lbl_banner = Label.new()
	lbl_banner.set_anchors_preset(Control.PRESET_CENTER_TOP)
	lbl_banner.offset_top = 170
	lbl_banner.offset_left = -200
	lbl_banner.offset_right = 200
	lbl_banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_banner.add_theme_font_size_override("font_size", 28)
	lbl_banner.add_theme_color_override("font_color", Color(1.0, 0.90, 0.22))
	lbl_banner.add_theme_color_override("font_outline_color", Color(0.12, 0.08, 0.04))
	lbl_banner.add_theme_constant_override("outline_size", 6)
	lbl_banner.visible = false
	hud_panel.add_child(lbl_banner)

	# --- START MENU ---
	menu_overlay = Control.new()
	menu_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	ui_layer.add_child(menu_overlay)

	var mv := VBoxContainer.new()
	mv.set_anchors_preset(Control.PRESET_FULL_RECT)
	mv.offset_left = 24
	mv.offset_right = -24
	mv.offset_top = 34
	mv.offset_bottom = -28
	mv.alignment = BoxContainer.ALIGNMENT_BEGIN
	mv.add_theme_constant_override("separation", 14)
	menu_overlay.add_child(mv)

	# Title card
	var title_card := PanelContainer.new()
	title_card.add_theme_stylebox_override("panel", _make_panel_style(Color(0.08, 0.15, 0.26, 0.86), 26, Color(1.0, 0.80, 0.24, 0.88), 3))
	mv.add_child(title_card)
	var tm := MarginContainer.new()
	tm.add_theme_constant_override("margin_left", 20)
	tm.add_theme_constant_override("margin_right", 20)
	tm.add_theme_constant_override("margin_top", 18)
	tm.add_theme_constant_override("margin_bottom", 18)
	title_card.add_child(tm)
	var tv := VBoxContainer.new()
	tv.alignment = BoxContainer.ALIGNMENT_CENTER
	tv.add_theme_constant_override("separation", 4)
	tm.add_child(tv)

	var lbl_title := Label.new()
	lbl_title.text = "CapiRun"
	lbl_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_title.add_theme_font_size_override("font_size", 58)
	lbl_title.add_theme_color_override("font_color", Color(1.0, 0.84, 0.24))
	lbl_title.add_theme_color_override("font_outline_color", Color(0.26, 0.12, 0.04))
	lbl_title.add_theme_constant_override("outline_size", 8)
	tv.add_child(lbl_title)

	var lbl_sub := Label.new()
	lbl_sub.text = "Corrida da Capivara • Expedição Brasil 2"
	lbl_sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_sub.add_theme_font_size_override("font_size", 20)
	lbl_sub.add_theme_color_override("font_color", Color(0.92, 0.97, 1.0))
	tv.add_child(lbl_sub)

	lbl_menu_info = Label.new()
	lbl_menu_info.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_menu_info.add_theme_font_size_override("font_size", 17)
	lbl_menu_info.add_theme_color_override("font_color", Color(0.66, 1.0, 0.74))
	tv.add_child(lbl_menu_info)

	lbl_menu_coins = Label.new()
	lbl_menu_coins.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_menu_coins.add_theme_font_size_override("font_size", 17)
	lbl_menu_coins.add_theme_color_override("font_color", Color(1.0, 0.88, 0.34))
	tv.add_child(lbl_menu_coins)

	# Play button
	var play_c := CenterContainer.new()
	mv.add_child(play_c)
	var btn_play := _make_button("TOQUE PARA JOGAR", Color(0.16, 0.72, 0.34), Color(0.20, 0.82, 0.40), Vector2(340, 68), 25)
	btn_play.pressed.connect(func():
		_play_sfx(SFX_BUTTON)
		_start_game()
	)
	play_c.add_child(btn_play)

	# Fases + Animais + Sound row
	var sub_row := HBoxContainer.new()
	sub_row.alignment = BoxContainer.ALIGNMENT_CENTER
	sub_row.add_theme_constant_override("separation", 10)
	mv.add_child(sub_row)

	var btn_fases := _make_button("FASES", Color(0.16, 0.50, 0.86), Color(0.22, 0.60, 0.96), Vector2(150, 54), 20)
	btn_fases.pressed.connect(func():
		_play_sfx(SFX_BUTTON)
		_open_levels_modal()
	)
	sub_row.add_child(btn_fases)

	var btn_animais := _make_button("ANIMAIS", Color(0.88, 0.46, 0.12), Color(0.98, 0.56, 0.18), Vector2(150, 54), 20)
	btn_animais.pressed.connect(func():
		_play_sfx(SFX_BUTTON)
		_open_animals_modal()
	)
	sub_row.add_child(btn_animais)

	btn_sound = _make_button("SOM: ON", Color(0.24, 0.30, 0.42), Color(0.32, 0.38, 0.52), Vector2(118, 54), 17)
	btn_sound.pressed.connect(func():
		audio_enabled = not audio_enabled
		_save_data()
		_update_menu_labels()
		_ensure_bgm()
		if audio_enabled:
			_play_sfx(SFX_BUTTON)
	)
	sub_row.add_child(btn_sound)

	# Controls hint
	var hint_p := PanelContainer.new()
	hint_p.add_theme_stylebox_override("panel", _make_panel_style(Color(0.06, 0.10, 0.16, 0.66), 14, Color(1, 1, 1, 0.18), 1))
	mv.add_child(hint_p)
	var hm := MarginContainer.new()
	hm.add_theme_constant_override("margin_left", 12)
	hm.add_theme_constant_override("margin_right", 12)
	hm.add_theme_constant_override("margin_top", 8)
	hm.add_theme_constant_override("margin_bottom", 8)
	hint_p.add_child(hm)
	var lbl_hint := Label.new()
	lbl_hint.text = "Deslize: Lados (faixa) • Cima (pular) • Baixo (deslizar)
Teclado: Setas / WASD / Espaço"
	lbl_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_hint.add_theme_font_size_override("font_size", 14)
	lbl_hint.add_theme_color_override("font_color", Color(0.92, 0.96, 1.0))
	hm.add_child(lbl_hint)

	# --- LEVEL SELECT MODAL ---
	levels_overlay = _build_modal_shell("ESCOLHER FASE", func(): levels_overlay.visible = false)
	levels_list_vbox = levels_overlay.get_meta("content_vbox")
	ui_layer.add_child(levels_overlay)

	# --- ANIMAL SELECT MODAL ---
	animals_overlay = _build_modal_shell("ESCOLHER ANIMAL", func(): animals_overlay.visible = false)
	animals_list_vbox = animals_overlay.get_meta("content_vbox")
	lbl_animals_coins = Label.new()
	lbl_animals_coins.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_animals_coins.add_theme_font_size_override("font_size", 20)
	lbl_animals_coins.add_theme_color_override("font_color", Color(1.0, 0.88, 0.30))
	var a_outer := animals_list_vbox.get_parent().get_parent()
	a_outer.add_child(lbl_animals_coins)
	a_outer.move_child(lbl_animals_coins, 1)
	ui_layer.add_child(animals_overlay)

	# --- LEVEL COMPLETE OVERLAY ---
	win_overlay = Control.new()
	win_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	win_overlay.visible = false
	ui_layer.add_child(win_overlay)
	var w_dim := ColorRect.new()
	w_dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	w_dim.color = Color(0.04, 0.12, 0.08, 0.48)
	win_overlay.add_child(w_dim)
	var w_center := CenterContainer.new()
	w_center.set_anchors_preset(Control.PRESET_FULL_RECT)
	win_overlay.add_child(w_center)
	var w_card := PanelContainer.new()
	w_card.custom_minimum_size = Vector2(410, 0)
	w_card.add_theme_stylebox_override("panel", _make_panel_style(Color(0.08, 0.18, 0.16, 0.94), 28, Color(0.32, 0.95, 0.56, 0.9), 3))
	w_center.add_child(w_card)
	var wm := MarginContainer.new()
	wm.add_theme_constant_override("margin_left", 24)
	wm.add_theme_constant_override("margin_right", 24)
	wm.add_theme_constant_override("margin_top", 26)
	wm.add_theme_constant_override("margin_bottom", 26)
	w_card.add_child(wm)
	var wv := VBoxContainer.new()
	wv.alignment = BoxContainer.ALIGNMENT_CENTER
	wv.add_theme_constant_override("separation", 14)
	wm.add_child(wv)

	lbl_win_title = Label.new()
	lbl_win_title.text = "FASE CONCLUÍDA!"
	lbl_win_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_win_title.add_theme_font_size_override("font_size", 36)
	lbl_win_title.add_theme_color_override("font_color", Color(1.0, 0.88, 0.24))
	wv.add_child(lbl_win_title)

	lbl_win_stats = Label.new()
	lbl_win_stats.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_win_stats.add_theme_font_size_override("font_size", 22)
	lbl_win_stats.add_theme_color_override("font_color", Color.WHITE)
	wv.add_child(lbl_win_stats)

	btn_next_level = _make_button("PRÓXIMA FASE", Color(0.16, 0.74, 0.36), Color(0.22, 0.84, 0.44), Vector2(310, 64), 24)
	btn_next_level.pressed.connect(_on_next_level_pressed)
	var wn_c := CenterContainer.new()
	wn_c.add_child(btn_next_level)
	wv.add_child(wn_c)

	var btn_win_menu := _make_button("MENU PRINCIPAL", Color(0.24, 0.34, 0.48), Color(0.32, 0.44, 0.58), Vector2(260, 52), 20)
	btn_win_menu.pressed.connect(func():
		_play_sfx(SFX_BUTTON)
		_enter_menu()
	)
	var wm_c := CenterContainer.new()
	wm_c.add_child(btn_win_menu)
	wv.add_child(wm_c)

	# --- GAME OVER OVERLAY ---
	gameover_overlay = Control.new()
	gameover_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	gameover_overlay.visible = false
	ui_layer.add_child(gameover_overlay)
	var dim := ColorRect.new()
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.04, 0.08, 0.14, 0.54)
	gameover_overlay.add_child(dim)
	var go_center := CenterContainer.new()
	go_center.set_anchors_preset(Control.PRESET_FULL_RECT)
	gameover_overlay.add_child(go_center)
	var go_card := PanelContainer.new()
	go_card.custom_minimum_size = Vector2(400, 0)
	go_card.add_theme_stylebox_override("panel", _make_panel_style(Color(0.09, 0.15, 0.24, 0.94), 28, Color(1.0, 0.42, 0.36, 0.85), 3))
	go_center.add_child(go_card)
	var gm := MarginContainer.new()
	gm.add_theme_constant_override("margin_left", 26)
	gm.add_theme_constant_override("margin_right", 26)
	gm.add_theme_constant_override("margin_top", 26)
	gm.add_theme_constant_override("margin_bottom", 26)
	go_card.add_child(gm)
	var gv := VBoxContainer.new()
	gv.alignment = BoxContainer.ALIGNMENT_CENTER
	gv.add_theme_constant_override("separation", 12)
	gm.add_child(gv)

	var lbl_go := Label.new()
	lbl_go.text = "Fim de jogo!"
	lbl_go.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_go.add_theme_font_size_override("font_size", 44)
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
	lbl_go_score.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_go_score.add_theme_font_size_override("font_size", 28)
	lbl_go_score.add_theme_color_override("font_color", Color.WHITE)
	gv.add_child(lbl_go_score)

	lbl_go_coins = Label.new()
	lbl_go_coins.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_go_coins.add_theme_font_size_override("font_size", 22)
	lbl_go_coins.add_theme_color_override("font_color", Color(1.0, 0.88, 0.32))
	gv.add_child(lbl_go_coins)

	lbl_go_best = Label.new()
	lbl_go_best.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_go_best.add_theme_font_size_override("font_size", 22)
	lbl_go_best.add_theme_color_override("font_color", Color(0.68, 1.0, 0.74))
	gv.add_child(lbl_go_best)

	var btn_restart := _make_button("JOGAR DE NOVO", Color(0.95, 0.48, 0.12), Color(1.0, 0.58, 0.18), Vector2(300, 62), 24)
	btn_restart.pressed.connect(func():
		_play_sfx(SFX_BUTTON)
		_start_game()
	)
	var gr_c := CenterContainer.new()
	gr_c.add_child(btn_restart)
	gv.add_child(gr_c)

	var btn_go_menu := _make_button("MENU PRINCIPAL", Color(0.24, 0.34, 0.48), Color(0.32, 0.44, 0.58), Vector2(250, 50), 19)
	btn_go_menu.pressed.connect(func():
		_play_sfx(SFX_BUTTON)
		_enter_menu()
	)
	var gm_c := CenterContainer.new()
	gm_c.add_child(btn_go_menu)
	gv.add_child(gm_c)


func _make_stat_pill(title: String, initial: String, bg: Color, title_col: Color, val_col: Color, border_col := Color(1, 1, 1, 0.25)) -> Dictionary:
	var box := PanelContainer.new()
	box.add_theme_stylebox_override("panel", _make_panel_style(bg, 16, border_col, 2))
	var m := MarginContainer.new()
	m.add_theme_constant_override("margin_left", 12)
	m.add_theme_constant_override("margin_right", 12)
	m.add_theme_constant_override("margin_top", 5)
	m.add_theme_constant_override("margin_bottom", 5)
	box.add_child(m)
	var v := VBoxContainer.new()
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	m.add_child(v)
	var lt := Label.new()
	lt.text = title
	lt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lt.add_theme_font_size_override("font_size", 13)
	lt.add_theme_color_override("font_color", title_col)
	v.add_child(lt)
	var lv := Label.new()
	lv.text = initial
	lv.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lv.add_theme_font_size_override("font_size", 28)
	lv.add_theme_color_override("font_color", val_col)
	v.add_child(lv)
	return {"box": box, "val": lv}


func _build_modal_shell(title_text: String, on_close: Callable) -> Control:
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.visible = false

	var dim := ColorRect.new()
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.03, 0.06, 0.12, 0.65)
	root.add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(center)

	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(460, 0)
	card.add_theme_stylebox_override("panel", _make_panel_style(Color(0.08, 0.14, 0.24, 0.96), 26, Color(1.0, 0.84, 0.30, 0.75), 3))
	center.add_child(card)

	var m := MarginContainer.new()
	m.add_theme_constant_override("margin_left", 20)
	m.add_theme_constant_override("margin_right", 20)
	m.add_theme_constant_override("margin_top", 20)
	m.add_theme_constant_override("margin_bottom", 20)
	card.add_child(m)

	var outer := VBoxContainer.new()
	outer.add_theme_constant_override("separation", 12)
	m.add_child(outer)

	var lbl := Label.new()
	lbl.text = title_text
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl.add_theme_font_size_override("font_size", 30)
	lbl.add_theme_color_override("font_color", Color(1.0, 0.86, 0.28))
	outer.add_child(lbl)

	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(430, 460)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	outer.add_child(scroll)

	var content := VBoxContainer.new()
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 9)
	scroll.add_child(content)

	var btn_close := _make_button("VOLTAR", Color(0.28, 0.34, 0.46), Color(0.36, 0.44, 0.58), Vector2(200, 48), 20)
	btn_close.pressed.connect(func():
		_play_sfx(SFX_BUTTON)
		on_close.call()
	)
	var bc := CenterContainer.new()
	bc.add_child(btn_close)
	outer.add_child(bc)

	root.set_meta("content_vbox", content)
	return root


func _open_levels_modal() -> void:
	for c in levels_list_vbox.get_children():
		c.queue_free()
	for i in range(LEVELS.size()):
		var lv: Dictionary = LEVELS[i]
		var is_unlocked := i <= unlocked_level
		var is_done: bool = completed_levels[i]
		var is_selected := i == current_level_idx

		var row := PanelContainer.new()
		var bg: Color = lv.badge_col.darkened(0.35) if is_unlocked else Color(0.14, 0.16, 0.20, 0.90)
		var border := Color(1.0, 0.88, 0.28) if is_selected else Color(1, 1, 1, 0.22)
		row.add_theme_stylebox_override("panel", _make_panel_style(bg, 16, border, 3 if is_selected else 1))
		levels_list_vbox.add_child(row)

		var rm := MarginContainer.new()
		rm.add_theme_constant_override("margin_left", 14)
		rm.add_theme_constant_override("margin_right", 14)
		rm.add_theme_constant_override("margin_top", 7)
		rm.add_theme_constant_override("margin_bottom", 7)
		row.add_child(rm)

		var hb := HBoxContainer.new()
		hb.add_theme_constant_override("separation", 10)
		rm.add_child(hb)

		var info := VBoxContainer.new()
		info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		hb.add_child(info)

		var t := Label.new()
		t.text = "Fase %d: %s" % [i + 1, lv.name]
		t.add_theme_font_size_override("font_size", 19)
		t.add_theme_color_override("font_color", Color.WHITE if is_unlocked else Color(0.6, 0.65, 0.72))
		info.add_child(t)

		var sub := Label.new()
		var status_str := "Concluída!" if is_done else ("Meta: %dm" % int(lv.goal) if is_unlocked else "Complete a Fase %d" % i)
		sub.text = status_str
		sub.add_theme_font_size_override("font_size", 14)
		sub.add_theme_color_override("font_color", Color(0.75, 1.0, 0.78) if is_done else Color(0.85, 0.90, 0.96))
		info.add_child(sub)

		var btn_txt := "SELECIONADA" if is_selected else ("ESCOLHER" if is_unlocked else "BLOQUEADA")
		var btn_col: Color = Color(0.16, 0.72, 0.34) if is_selected else (lv.badge_col if is_unlocked else Color(0.28, 0.30, 0.35))
		var b: Button = _make_button(btn_txt, btn_col, btn_col.lightened(0.12), Vector2(140, 44), 15)
		b.disabled = not is_unlocked
		var idx_cap := i
		b.pressed.connect(func():
			_play_sfx(SFX_BUTTON)
			current_level_idx = idx_cap
			_save_data()
			_build_level_world(current_level_idx)
			_update_menu_labels()
			levels_overlay.visible = false
		)
		hb.add_child(b)

	levels_overlay.visible = true


func _open_animals_modal() -> void:
	lbl_animals_coins.text = "Suas moedas: %d" % total_coins
	for c in animals_list_vbox.get_children():
		c.queue_free()
	for i in range(ANIMALS.size()):
		var an: Dictionary = ANIMALS[i]
		var is_unlocked: bool = unlocked_animals[i]
		var is_selected := i == current_animal_idx
		var can_buy := (not is_unlocked) and (total_coins >= int(an.cost))

		var row := PanelContainer.new()
		var bg: Color = an.color.darkened(0.45) if is_unlocked else Color(0.14, 0.16, 0.22, 0.92)
		var border := Color(1.0, 0.88, 0.28) if is_selected else Color(1, 1, 1, 0.22)
		row.add_theme_stylebox_override("panel", _make_panel_style(bg, 16, border, 3 if is_selected else 1))
		animals_list_vbox.add_child(row)

		var rm := MarginContainer.new()
		rm.add_theme_constant_override("margin_left", 14)
		rm.add_theme_constant_override("margin_right", 14)
		rm.add_theme_constant_override("margin_top", 10)
		rm.add_theme_constant_override("margin_bottom", 10)
		row.add_child(rm)

		var hb := HBoxContainer.new()
		hb.add_theme_constant_override("separation", 10)
		rm.add_child(hb)

		var info := VBoxContainer.new()
		info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		hb.add_child(info)

		var t := Label.new()
		t.text = an.name
		t.add_theme_font_size_override("font_size", 20)
		t.add_theme_color_override("font_color", Color.WHITE)
		info.add_child(t)

		var sub := Label.new()
		sub.text = an.desc if is_unlocked else "%s • %d moedas" % [an.desc, int(an.cost)]
		sub.add_theme_font_size_override("font_size", 13)
		sub.add_theme_color_override("font_color", Color(0.88, 0.92, 0.98))
		info.add_child(sub)

		var btn_txt: String
		var btn_col: Color
		if is_selected:
			btn_txt = "USANDO"
			btn_col = Color(0.16, 0.72, 0.34)
		elif is_unlocked:
			btn_txt = "USAR"
			btn_col = Color(0.18, 0.56, 0.88)
		elif can_buy:
			btn_txt = "LIBERAR (%d)" % int(an.cost)
			btn_col = Color(0.92, 0.62, 0.10)
		else:
			btn_txt = "%d MOEDAS" % int(an.cost)
			btn_col = Color(0.28, 0.30, 0.35)

		var b := _make_button(btn_txt, btn_col, btn_col.lightened(0.12), Vector2(142, 44), 15)
		b.disabled = (not is_unlocked) and (not can_buy)
		var idx_cap := i
		b.pressed.connect(func():
			if not unlocked_animals[idx_cap]:
				if total_coins >= int(ANIMALS[idx_cap].cost):
					total_coins -= int(ANIMALS[idx_cap].cost)
					unlocked_animals[idx_cap] = true
					_play_sfx(SFX_WIN)
				else:
					return
			else:
				_play_sfx(SFX_BUTTON)
			current_animal_idx = idx_cap
			_save_data()
			_swap_player_animal(current_animal_idx)
			_play_anim("Celebrate", true, 1.0)
			_update_menu_labels()
			_open_animals_modal()
		)
		hb.add_child(b)

	animals_overlay.visible = true


func _update_menu_labels() -> void:
	var lv: Dictionary = LEVELS[current_level_idx]
	var an: Dictionary = ANIMALS[current_animal_idx]
	lbl_menu_info.text = "Fase %d: %s • %s" % [current_level_idx + 1, lv.name, an.name]
	lbl_menu_coins.text = "Moedas: %d   •   Recorde: %d" % [total_coins, best_score]
	btn_sound.text = "SOM: ON" if audio_enabled else "SOM: OFF"


# ============================================================
# STATE TRANSITIONS
# ============================================================
func _enter_menu() -> void:
	state = GameState.MENU
	hud_panel.visible = false
	menu_overlay.visible = true
	levels_overlay.visible = false
	animals_overlay.visible = false
	win_overlay.visible = false
	gameover_overlay.visible = false
	_clear_run_objects()
	current_lane = 1
	player_y = 0.0
	player_vy = 0.0
	is_grounded = true
	is_sliding = false
	slide_timer = 0.0
	slow_timer = 0.0
	player_root.position = Vector3.ZERO
	player_visual.rotation = Vector3.ZERO
	player_visual.scale = Vector3.ONE * 1.05
	_play_anim("Idle", true, 1.0)
	_update_menu_labels()


func _start_game(keep_endless: bool = false) -> void:
	_clear_run_objects()
	magnet_timer = 0.0
	night_bloom_on = false
	_ensure_bgm()
	state = GameState.PLAYING
	endless_after_goal = keep_endless
	current_lane = 1
	speed = _level_start_speed()
	distance = float(LEVELS[current_level_idx].goal) * 0.48 if force_night_preview else 0.0
	run_coins = 0
	score = 0
	is_new_record = false
	player_y = 0.0
	player_vy = 0.0
	is_grounded = true
	is_sliding = false
	slide_timer = 0.0
	queued_slide = false
	slow_timer = 0.0
	squash_scale = Vector3.ONE
	cam_shake = 0.0
	next_spawn_dist = 16.0
	player_root.position = Vector3.ZERO
	player_visual.rotation = Vector3.ZERO
	_play_anim("Run", true, 1.1)

	hud_panel.visible = true
	menu_overlay.visible = false
	levels_overlay.visible = false
	animals_overlay.visible = false
	win_overlay.visible = false
	gameover_overlay.visible = false
	lbl_banner.visible = false
	_update_hud()

	# Welcoming coins & initial waves
	_spawn_coin_line(1, -18.0, 4, false)
	_spawn_wave(-36.0)
	_spawn_wave(-56.0)
	_spawn_wave(-76.0)


func _trigger_level_complete() -> void:
	state = GameState.LEVEL_COMPLETE
	_play_sfx(SFX_WIN)
	_play_anim("Celebrate", true, 1.15)
	_spawn_burst(player_root.position + Vector3(0, 1.2, 0), 18, coin_burst_mat)

	completed_levels[current_level_idx] = true
	if current_level_idx + 1 < LEVELS.size() and unlocked_level < current_level_idx + 1:
		unlocked_level = current_level_idx + 1
	total_coins += run_coins
	if score > best_score:
		best_score = score
	_save_data()

	var lv: Dictionary = LEVELS[current_level_idx]
	lbl_win_title.text = "FASE %d CONCLUÍDA!" % (current_level_idx + 1)
	var extra := "
Nova fase desbloqueada!" if current_level_idx + 1 < LEVELS.size() else "
Você zerou todas as fases!"
	lbl_win_stats.text = "%s
Pontos: %d  •  Moedas: +%d%s" % [lv.name, score, run_coins, extra]
	btn_next_level.text = "PRÓXIMA FASE" if current_level_idx + 1 < LEVELS.size() else "JOGAR INFINITO"
	win_overlay.visible = true


func _on_next_level_pressed() -> void:
	_play_sfx(SFX_BUTTON)
	if current_level_idx + 1 < LEVELS.size():
		current_level_idx += 1
		_save_data()
		_build_level_world(current_level_idx)
		_start_game(false)
	else:
		_start_game(true)


func _trigger_game_over() -> void:
	state = GameState.GAME_OVER
	cam_shake = 0.50
	_play_sfx(SFX_HIT)
	_play_anim("Fall", false, 1.2)
	total_coins += run_coins
	if score > best_score:
		best_score = score
		is_new_record = true
	_save_data()

	lbl_go_score.text = "Pontos: %d" % score
	lbl_go_coins.text = "Moedas: +%d (Total: %d)" % [run_coins, total_coins]
	lbl_go_best.text = "Recorde: %d" % best_score
	lbl_new_record.visible = is_new_record
	lbl_hud_best.text = str(best_score)
	gameover_overlay.visible = true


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
	for p in powerups:
		if is_instance_valid(p.node):
			p.node.queue_free()
	powerups.clear()


func _update_hud() -> void:
	lbl_score.text = str(score)
	lbl_coins.text = str(run_coins)
	lbl_hud_best.text = str(maxi(best_score, score))
	var lv: Dictionary = LEVELS[current_level_idx]
	var goal: float = lv.goal
	if endless_after_goal:
		lbl_fase_prog.text = "Fase %d: %s — %dm (Infinito)" % [current_level_idx + 1, lv.name, int(distance)]
		prog_bar.max_value = 100.0
		prog_bar.value = 100.0
	else:
		lbl_fase_prog.text = "Fase %d: %s — %dm / %dm" % [current_level_idx + 1, lv.name, mini(int(distance), int(goal)), int(goal)]
		prog_bar.max_value = goal
		prog_bar.value = minf(distance, goal)


func _show_banner(text: String, col: Color) -> void:
	lbl_banner.text = text
	lbl_banner.add_theme_color_override("font_color", col)
	lbl_banner.visible = true
	banner_timer = 0.95


# ============================================================
# INPUT (SWIPE + KEYBOARD)
# ============================================================
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if state == GameState.MENU and not levels_overlay.visible and not animals_overlay.visible:
			if event.keycode in [KEY_SPACE, KEY_ENTER]:
				_play_sfx(SFX_BUTTON)
				_start_game()
			return
		elif state == GameState.GAME_OVER:
			if event.keycode in [KEY_SPACE, KEY_ENTER]:
				_play_sfx(SFX_BUTTON)
				_start_game()
			return
		elif state == GameState.LEVEL_COMPLETE:
			if event.keycode in [KEY_SPACE, KEY_ENTER]:
				_on_next_level_pressed()
			return
		elif state == GameState.PLAYING:
			if event.keycode in [KEY_LEFT, KEY_A]:
				_move_lane(-1)
			elif event.keycode in [KEY_RIGHT, KEY_D]:
				_move_lane(1)
			elif event.keycode in [KEY_UP, KEY_W, KEY_SPACE]:
				_jump()
			elif event.keycode in [KEY_DOWN, KEY_S]:
				_slide_or_drop()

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
					_slide_or_drop()


func _move_lane(dir: int) -> void:
	var target := clampi(current_lane + dir, 0, 2)
	if target != current_lane:
		current_lane = target
		squash_scale = Vector3(0.88, 1.08, 1.05)


func _jump() -> void:
	if is_grounded:
		is_sliding = false
		slide_timer = 0.0
		queued_slide = false
		player_vy = JUMP_VELOCITY
		is_grounded = false
		squash_scale = Vector3(0.82, 1.24, 0.90)
		_play_sfx(SFX_JUMP)
		_play_anim("Jump", false, 1.15)
		_spawn_leaf_kick(player_root.position, 4)


func _slide_or_drop() -> void:
	if is_grounded:
		_begin_slide()
	else:
		queued_slide = true
		if player_vy > FAST_DROP_SPEED:
			player_vy = FAST_DROP_SPEED


func _begin_slide() -> void:
	is_sliding = true
	slide_timer = SLIDE_DURATION
	queued_slide = false
	squash_scale = Vector3(1.16, 0.82, 1.10)
	_play_sfx(SFX_SLIDE)
	_play_anim("Slide", true, 1.1)
	_spawn_leaf_kick(player_root.position, 6)


# ============================================================
# MAIN LOOP
# ============================================================
func _process(delta: float) -> void:
	var dt := minf(delta, 0.05)
	var t_sec := Time.get_ticks_msec() * 0.001
	_maybe_capture_screenshot()

	# Clouds & ambient swirling leaves in all states
	var scroll_ref := 5.0 if state != GameState.PLAYING else speed
	for cl in clouds:
		cl.position.z += scroll_ref * 0.12 * dt
		cl.position.x += sin(t_sec * 0.15 + cl.position.z * 0.02) * 0.35 * dt
		if cl.position.z > 16.0:
			cl.position.z = rng.randf_range(-120.0, -90.0)
			cl.position.x = rng.randf_range(-28.0, 28.0)

	_update_sky_life(scroll_ref, dt, t_sec)

	for lf in ambient_leaves:
		var n: Node3D = lf.node
		var flutter := 0.55 + 0.45 * absf(sin(t_sec * 6.4 + float(lf.phase)))
		n.position.y -= float(lf.fall_spd) * dt * (0.65 + 0.35 * flutter)
		n.position.y += sin(t_sec * 3.1 + float(lf.phase)) * 0.35 * dt
		n.position.x += (sin(t_sec * 2.4 + float(lf.phase)) * 1.3 + float(lf.drift_x) * 0.45) * dt
		n.position.z += scroll_ref * 0.42 * dt
		n.rotation += lf.rot_spd * dt
		var base_sc := float(lf.get("base_scale", 1.0))
		n.scale = Vector3(base_sc * flutter, base_sc, base_sc)
		if n.position.y < 0.15 or n.position.z > 8.0:
			n.position = Vector3(rng.randf_range(-7.5, 7.5), rng.randf_range(5.2, 8.4), rng.randf_range(-48.0, -8.0))

	# Gentle secondary sway for organic decor & wave bobbing for boats
	for sc in scenery:
		var n: Node3D = sc.node
		if sc.get("boat", false):
			n.position.y = float(sc.base_y) + sin(t_sec * 2.2 + sc.phase) * 0.16
			n.rotation.z = sin(t_sec * 1.8 + sc.phase) * 0.09
			n.rotation.x = cos(t_sec * 1.5 + sc.phase) * 0.06
		elif sc.sway:
			n.rotation.z = sin(t_sec * 1.9 + sc.phase) * 0.025

	# Gliding coastal seagulls
	for g in seagulls:
		var gn: Node3D = g.node
		gn.position.x += float(g.vx) * dt
		gn.position.y = float(g.base_y) + sin(t_sec * 2.4 + float(g.phase)) * 0.45
		gn.position.z += scroll_ref * 0.35 * dt
		gn.rotation.z = sin(t_sec * 3.0 + float(g.phase)) * 0.15
		if gn.position.x > 22.0:
			gn.position.x = -22.0
		elif gn.position.x < -22.0:
			gn.position.x = 22.0
		if gn.position.z > 12.0:
			gn.position.z = rng.randf_range(-80.0, -55.0)

	if banner_timer > 0.0:
		banner_timer -= dt
		if banner_timer <= 0.0:
			lbl_banner.visible = false

	if state == GameState.MENU:
		_scroll_environment(4.5, dt)
		_update_camera(dt)
		return

	if state == GameState.LEVEL_COMPLETE:
		_update_particles(dt)
		player_visual.rotation.y += dt * 1.4
		_update_camera(dt)
		return

	if state == GameState.GAME_OVER:
		_update_particles(dt)
		_update_camera(dt)
		return

	# --- PLAYING STATE ---
	speed = minf(_level_max_speed(), speed + _level_speed_accel() * dt)
	var eff_speed := speed
	if slow_timer > 0.0:
		slow_timer -= dt
		eff_speed *= 0.62

	var step := eff_speed * dt
	distance += step
	score = int(distance) + run_coins * 15
	_update_hud()

	# Check fase goal completion
	var goal_dist: float = LEVELS[current_level_idx].goal
	if (not endless_after_goal) and distance >= goal_dist:
		_trigger_level_complete()
		return

	_scroll_environment(eff_speed, dt)
	_update_player(dt, eff_speed)
	_update_obstacles(step, dt, t_sec)
	_update_coins(step, dt)
	_update_powerups(step, dt)
	_update_particles(dt)
	_update_level_mood(dt)
	_update_camera(dt)

	if distance >= next_spawn_dist:
		var lv_gap: Dictionary = LEVELS[current_level_idx]
		var gap_base := float(lv_gap.get("spawn_gap_base", 21.5))
		var gap_min := float(lv_gap.get("spawn_gap_min", 13.5))
		var gap_factor := float(lv_gap.get("spawn_gap_factor", 0.34))
		var gap := clampf(gap_base - (speed - BASE_SPEED) * gap_factor, gap_min, gap_base)
		next_spawn_dist = distance + gap
		_spawn_wave(-84.0)


func _scroll_environment(scroll_speed: float, dt: float) -> void:
	var dz := scroll_speed * dt
	for tile in tiles:
		tile.position.z += dz
		if tile.position.z > 20.0:
			tile.position.z -= NUM_TILES * TILE_LENGTH
	for sc in scenery:
		var prop: Node3D = sc.node
		prop.position.z += dz
		if prop.position.z > 16.0:
			prop.position.z -= 100.8


func _update_player(dt: float, eff_speed: float) -> void:
	# Lane interpolation & banking
	var target_x: float = LANE_X[current_lane]
	var prev_x := player_root.position.x
	player_root.position.x = lerpf(prev_x, target_x, minf(1.0, dt * 14.0))
	var vx := (player_root.position.x - prev_x) / maxf(dt, 0.001)
	var target_roll := clampf(-vx * 0.032, -0.26, 0.26)
	player_visual.rotation.z = lerpf(player_visual.rotation.z, target_roll, minf(1.0, dt * 12.0))
	player_visual.rotation.y = lerpf(player_visual.rotation.y, 0.0, minf(1.0, dt * 10.0))

	# Jump / gravity
	if not is_grounded:
		player_vy -= GRAVITY * dt
		player_y += player_vy * dt
		if player_y <= 0.0:
			player_y = 0.0
			player_vy = 0.0
			is_grounded = true
			squash_scale = Vector3(1.18, 0.80, 1.12)
			_spawn_leaf_kick(player_root.position, 5)
			if queued_slide:
				_begin_slide()
			else:
				_play_anim("Run", true, 1.05 + (eff_speed - BASE_SPEED) * 0.04)
	player_root.position.y = player_y

	# Slide timer
	if is_sliding:
		slide_timer -= dt
		if slide_timer <= 0.0:
			is_sliding = false
			if is_grounded:
				_play_anim("Run", true, 1.05 + (eff_speed - BASE_SPEED) * 0.04)
	elif is_grounded:
		_play_anim("Run", true, 1.05 + (eff_speed - BASE_SPEED) * 0.04)
		# Periodic running leaf kicks!
		step_leaf_timer -= dt
		if step_leaf_timer <= 0.0:
			step_leaf_timer = 0.24
			_spawn_leaf_kick(player_root.position + Vector3(rng.randf_range(-0.25, 0.25), 0.05, 0.45), 1)

	var target_pitch := clampf(player_vy * 0.022, -0.22, 0.24) if not is_grounded else 0.0
	player_visual.rotation.x = lerpf(player_visual.rotation.x, target_pitch, minf(1.0, dt * 10.0))

	squash_scale = squash_scale.lerp(Vector3.ONE, minf(1.0, dt * 11.0))
	player_visual.scale = squash_scale * 1.05


func _update_camera(dt: float) -> void:
	var target_pos := Vector3(
		player_root.position.x * 0.42,
		cam_base_pos.y + player_y * 0.26,
		cam_base_pos.z
	)
	if screenshot_closeup:
		target_pos = Vector3(player_root.position.x + 1.45, 1.05, -2.35)
	elif state == GameState.LEVEL_COMPLETE:
		target_pos = Vector3(player_root.position.x + 1.8, 2.5, 4.2)
	if cam_shake > 0.0:
		cam_shake = maxf(0.0, cam_shake - dt * 1.8)
		target_pos.x += rng.randf_range(-cam_shake, cam_shake) * 0.45
		target_pos.y += rng.randf_range(-cam_shake, cam_shake) * 0.35

	camera.position = camera.position.lerp(target_pos, minf(1.0, dt * 9.0))
	var look_target := Vector3(player_root.position.x * 0.32, 1.0 + player_y * 0.14, -8.0 if state != GameState.LEVEL_COMPLETE else 0.0)
	if screenshot_closeup:
		look_target = Vector3(player_root.position.x, 0.72, 0.05)
	camera.look_at(look_target, Vector3.UP)


# ============================================================
# OBSTACLE & COIN SPAWNING
# ============================================================
func _level_start_speed() -> float:
	var lv: Dictionary = LEVELS[current_level_idx]
	if lv.has("start_speed"):
		return float(lv.start_speed)
	return BASE_SPEED + current_level_idx * 1.2


func _level_max_speed() -> float:
	var lv: Dictionary = LEVELS[current_level_idx]
	if lv.has("max_speed"):
		return float(lv.max_speed)
	return MAX_SPEED


func _level_speed_accel() -> float:
	var lv: Dictionary = LEVELS[current_level_idx]
	if lv.has("speed_accel"):
		return float(lv.speed_accel)
	return SPEED_ACCEL


func _maybe_capture_screenshot() -> void:
	if screenshot_path.is_empty():
		return
	screenshot_frames += 1
	if screenshot_frames < 80:
		return
	var img := get_viewport().get_texture().get_image()
	if img:
		img.save_png(screenshot_path)
	screenshot_path = ""
	get_tree().quit()


func _spawn_wave(z_pos: float) -> void:
	var open_lane := rng.randi_range(0, 2)
	var lv_spawn: Dictionary = LEVELS[current_level_idx]
	var safe_start := float(lv_spawn.get("safe_start", 70.0))
	var two_chance := float(lv_spawn.get("two_obs_chance", 0.60))
	var num_obs := 1 if (distance < safe_start or rng.randf() > two_chance) else 2
	var used_lanes := [open_lane]
	var allowed: Array = LEVELS[current_level_idx].obstacles

	for _i in range(num_obs):
		var lane := rng.randi_range(0, 2)
		while lane in used_lanes:
			lane = rng.randi_range(0, 2)
		used_lanes.append(lane)
		var otype: String = allowed[rng.randi_range(0, allowed.size() - 1)]
		_spawn_obstacle(otype, lane, z_pos + rng.randf_range(-1.0, 1.0))

	if rng.randf() < 0.58:
		_spawn_coin_line(open_lane, z_pos - 2.0, rng.randi_range(3, 5), false)
	else:
		var arc_lane: int = used_lanes[1] if used_lanes.size() > 1 else open_lane
		_spawn_coin_line(arc_lane, z_pos, 5, true)
	if bool(LEVELS[current_level_idx].get("powerup", false)) and rng.randf() < 0.16:
		_spawn_powerup(open_lane, z_pos - 6.0)


func _spawn_obstacle(otype: String, lane: int, z_pos: float) -> void:
	var node: Node3D
	var half_w := 0.72
	var height := 0.92
	var half_d := 0.42

	match otype:
		"barreira":
			node = SCENE_BARREIRA.instantiate()
			half_w = 0.76; height = 0.96; half_d = 0.32
		"pedra":
			node = SCENE_PEDRA.instantiate()
			half_w = 0.68; height = 0.92; half_d = 0.55
		"tronco":
			node = SCENE_TRONCO.instantiate()
			half_w = 0.78; height = 0.78; half_d = 0.42
		"galho":
			node = SCENE_GALHO.instantiate()
			half_w = 0.92; height = 2.2; half_d = 0.40
		"carrinho":
			node = SCENE_CARRINHO.instantiate()
			half_w = 0.72; height = 1.65; half_d = 0.46
		"lama":
			node = SCENE_LAMA.instantiate()
			half_w = 0.85; height = 0.30; half_d = 0.80
		"coco":
			node = SCENE_COCO.instantiate()
			half_w = 0.58; height = 1.05; half_d = 0.55
		"caranguejo":
			node = SCENE_CARANGUEJO.instantiate()
			half_w = 0.68; height = 0.78; half_d = 0.48
		"onda":
			node = SCENE_ONDA.instantiate()
			half_w = 0.86; height = 0.88; half_d = 0.44
		"cipo":
			node = SCENE_CIPO.instantiate()
			half_w = 0.92; height = 2.2; half_d = 0.40
		"raiz":
			node = SCENE_RAIZ.instantiate()
			half_w = 0.78; height = 0.82; half_d = 0.44
		"jacare":
			node = SCENE_JACARE.instantiate()
			half_w = 0.85; height = 0.65; half_d = 0.45
		"carro_carnaval":
			node = SCENE_CARRO_CARNAVAL.instantiate()
			half_w = 0.78; height = 1.65; half_d = 0.50
		"quero_quero":
			node = SCENE_QUERO_QUERO.instantiate()
			half_w = 0.62; height = 0.88; half_d = 0.40
		"sucuri":
			node = SCENE_SUCURI.instantiate()
			half_w = 0.92; height = 0.46; half_d = 0.38
		"cupinzeiro":
			node = SCENE_CUPINZEIRO.instantiate()
			half_w = 0.55; height = 1.15; half_d = 0.42
		"pedra_rolante":
			node = SCENE_PEDRA_ROLANTE.instantiate()
			half_w = 0.58; height = 0.86; half_d = 0.50
		"spray":
			node = SCENE_CACHOEIRA_CHAPADA.instantiate()
			node.scale = Vector3(0.42, 0.42, 0.42)
			_apply_named_shader(node, SHADER_WATERFALL, "Water")
			half_w = 0.70; height = 0.35; half_d = 0.70
		"fervedouro":
			node = SCENE_FERVEDOURO.instantiate()
			node.scale = Vector3(0.55, 0.55, 0.55)
			_apply_named_shader(node, SHADER_POOL, "Pool")
			half_w = 0.78; height = 0.28; half_d = 0.72
		"tronco_ponte":
			node = SCENE_TRONCO_PONTE.instantiate()
			half_w = 0.70; height = 0.48; half_d = 0.36
		_:
			node = SCENE_BARREIRA.instantiate()

	var hit_scale := float(LEVELS[current_level_idx].get("hit_scale", 1.0))
	half_w *= hit_scale
	half_d *= hit_scale
	node.position = Vector3(LANE_X[lane], 0.0, z_pos)
	add_child(node)
	obstacles.append({
		"node": node,
		"type": otype,
		"lane": lane,
		"half_w": half_w,
		"height": height,
		"half_d": half_d,
		"move_phase": rng.randf_range(0.0, TAU),
		"hit_mud": false,
		"passed_slide": false,
	})


func _spawn_coin_line(lane: int, center_z: float, count: int, arc: bool) -> void:
	var spacing := 2.0
	var start_z := center_z - (count - 1) * spacing * 0.5
	for i in range(count):
		var c: Node3D = SCENE_MOEDA.instantiate()
		_apply_coin_shimmer(c)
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


func _update_obstacles(step: float, dt: float, t_sec: float) -> void:
	var px := player_root.position.x
	var py := player_root.position.y
	var i := obstacles.size() - 1
	while i >= 0:
		var o := obstacles[i]
		var n: Node3D = o.node
		var otype: String = o.type

		n.position.z += step
		if otype == "carrinho":
			# Smoothly crosses lanes horizontally!
			n.position.x = sin(t_sec * 1.85 + o.move_phase) * 2.45
		elif otype == "caranguejo":
			# Scuttles rapidly across lanes!
			n.position.x = sin(t_sec * 2.55 + o.move_phase) * 2.35
			n.rotation.z = sin(t_sec * 14.0 + o.move_phase) * 0.12
		elif otype == "onda":
			n.scale.y = 1.0 + sin(t_sec * 6.0 + o.move_phase) * 0.10
		elif otype == "jacare":
			n.position.x = sin(t_sec * 1.9 + o.move_phase) * 2.35
		elif otype == "carro_carnaval":
			var mover := float(LEVELS[current_level_idx].get("mover_speed", 1.65))
			n.position.x = sin(t_sec * mover + o.move_phase) * 2.40
		elif otype == "quero_quero":
			n.position.x = sin(t_sec * 1.7 + o.move_phase) * 2.15
			n.position.y = 0.18 + absf(sin(t_sec * 6.0 + o.move_phase)) * 0.22
			n.rotation.z = sin(t_sec * 8.0 + o.move_phase) * 0.10
		elif otype == "sucuri":
			n.position.x = sin(t_sec * 1.35 + o.move_phase) * 2.20
		elif otype == "coco":
			# Rolls toward the player while spinning!
			var roll := float(LEVELS[current_level_idx].get("coco_roll", 5.8))
			n.position.z += roll * dt
			n.rotation.x += 7.2 * dt
		elif otype == "pedra_rolante":
			n.position.z += 4.6 * dt
			n.rotation.x += 6.4 * dt

		var dz := absf(n.position.z)
		if dz < (o.half_d + 0.40):
			var dx := absf(n.position.x - px)
			if dx < (o.half_w + 0.26):
				if otype == "lama" or otype == "spray" or otype == "fervedouro":
					var need_jump := otype != "lama"
					if py < (0.55 if need_jump else 0.25) and not o.hit_mud:
						o.hit_mud = true
						slow_timer = 1.45 if need_jump else 1.65
						_play_sfx(SFX_SPLASH)
						_spawn_burst(player_root.position + Vector3(0, 0.25, 0), 8, mud_burst_mat)
						var msg := "LAMA! -VELOCIDADE"
						if otype == "spray":
							msg = "CACHOEIRA! PULE!"
						elif otype == "fervedouro":
							msg = "FERVEDOURO! PULE!"
						_show_banner(msg, Color(0.45, 0.86, 0.92) if need_jump else Color(0.95, 0.68, 0.35))
				elif otype == "galho" or otype == "cipo":
					if is_sliding and py < 0.25:
						if not o.passed_slide:
							o.passed_slide = true
							_show_banner("BOA DESLIZADA!", Color(0.45, 1.0, 0.62))
					elif py < 2.1 and screenshot_path.is_empty():
						_trigger_game_over()
						return
				else:
					if py < (o.height - 0.14) and screenshot_path.is_empty():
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

		if magnet_timer > 0.0 and n.position.z < 8.0 and n.position.z > -6.0:
			n.position.x = lerpf(n.position.x, px, minf(1.0, dt * 6.0))
			n.position.y = lerpf(n.position.y, py, minf(1.0, dt * 4.0))
		var d := Vector3(n.position.x - px, (n.position.y - py) * 0.8, n.position.z).length()
		if d < 1.15:
			run_coins += 1
			_play_sfx(SFX_COIN, rng.randf_range(0.95, 1.12))
			_spawn_burst(n.position, 7, coin_burst_mat)
			n.queue_free()
			active_coins.remove_at(i)
			i -= 1
			continue

		if n.position.z > 10.0:
			n.queue_free()
			active_coins.remove_at(i)
		i -= 1


func _spawn_burst(pos: Vector3, count: int, mat: StandardMaterial3D) -> void:
	for _k in range(count):
		var mi := MeshInstance3D.new()
		mi.mesh = coin_burst_mesh
		mi.material_override = mat
		mi.position = pos
		add_child(mi)
		burst_particles.append({
			"node": mi,
			"vel": Vector3(rng.randf_range(-3.4, 3.4), rng.randf_range(2.2, 5.4), rng.randf_range(-2.6, 2.6)),
			"life": 0.44,
			"max_life": 0.44,
			"spin": Vector3(rng.randf_range(-5, 5), rng.randf_range(-5, 5), rng.randf_range(-5, 5)),
		})


func _spawn_leaf_kick(pos: Vector3, count: int) -> void:
	var lv: Dictionary = LEVELS[current_level_idx]
	var cols: Array = lv.leaf_colors
	for _k in range(count):
		var lf: Node3D = SCENE_CONFETE.instantiate()
		_tint_confetti(lf, cols[rng.randi_range(0, cols.size() - 1)], lv.id == "cidade" or night_bloom_on)
		lf.position = pos + Vector3(rng.randf_range(-0.3, 0.3), 0.15, rng.randf_range(0.1, 0.4))
		lf.scale = Vector3.ONE * rng.randf_range(0.7, 1.15)
		add_child(lf)
		burst_particles.append({
			"node": lf,
			"vel": Vector3(rng.randf_range(-2.0, 2.0), rng.randf_range(1.6, 3.4), rng.randf_range(1.5, 4.0)),
			"life": 0.55,
			"max_life": 0.55,
			"spin": Vector3(rng.randf_range(-6, 6), rng.randf_range(-6, 6), rng.randf_range(-6, 6)),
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
			p.vel.y -= 11.5 * dt
			p.node.position += p.vel * dt
			p.node.rotation += p.spin * dt
			var sc := clampf(p.life / p.max_life, 0.05, 1.0)
			p.node.scale = Vector3.ONE * sc
		i -= 1


# ============================================================
# V3 SHADER APPLICATION HELPERS (WEBGL2 / COMPATIBILITY SAFE)
# ============================================================
func _apply_toon_shader(node: Node, rim_col: Color) -> void:
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		if mi.mesh:
			for s in range(mi.mesh.get_surface_count()):
				var orig: Material = mi.mesh.surface_get_material(s)
				var sm := ShaderMaterial.new()
				sm.shader = SHADER_TOON_ANIMAL
				if orig is BaseMaterial3D:
					var bm := orig as BaseMaterial3D
					sm.set_shader_parameter("albedo_color", bm.albedo_color)
					sm.set_shader_parameter("roughness_val", bm.roughness)
					if bm.emission_enabled:
						sm.set_shader_parameter("emission_color", bm.emission)
						sm.set_shader_parameter("emission_strength", bm.emission_energy_multiplier)
				sm.set_shader_parameter("rim_color", rim_col)
				sm.set_shader_parameter("rim_strength", 0.52)
				mi.set_surface_override_material(s, sm)
	for child in node.get_children():
		_apply_toon_shader(child, rim_col)


func _apply_foliage_wind_shader(node: Node, rim_col: Color) -> void:
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		if mi.mesh:
			for s in range(mi.mesh.get_surface_count()):
				var orig: Material = mi.mesh.surface_get_material(s)
				var sm := ShaderMaterial.new()
				sm.shader = SHADER_FOLIAGE_WIND
				if orig is BaseMaterial3D:
					sm.set_shader_parameter("albedo_color", (orig as BaseMaterial3D).albedo_color)
				sm.set_shader_parameter("rim_color", rim_col)
				sm.set_shader_parameter("wind_strength", 0.11)
				mi.set_surface_override_material(s, sm)
	for child in node.get_children():
		_apply_foliage_wind_shader(child, rim_col)


func _apply_named_shader(node: Node, shader: Shader, name_part: String) -> void:
	if node is MeshInstance3D and name_part in (node as MeshInstance3D).name:
		var sm := ShaderMaterial.new()
		sm.shader = shader
		(node as MeshInstance3D).material_override = sm
	for child in node.get_children():
		_apply_named_shader(child, shader, name_part)


func _spawn_powerup(lane: int, z_pos: float) -> void:
	var node: Node3D = SCENE_FLOR_IPE.instantiate()
	node.position = Vector3(LANE_X[lane], 0.7, z_pos)
	add_child(node)
	powerups.append({"node": node})


func _update_powerups(step: float, dt: float) -> void:
	if magnet_timer > 0.0:
		magnet_timer -= dt
	var px := player_root.position.x
	var i := powerups.size() - 1
	while i >= 0:
		var p := powerups[i]
		var n: Node3D = p.node
		n.position.z += step
		n.rotation.y += dt * 2.4
		n.position.y = 0.7 + sin(Time.get_ticks_msec() * 0.004) * 0.08
		if absf(n.position.z) < 0.8 and absf(n.position.x - px) < 0.9:
			magnet_timer = 4.2
			_show_banner("FLOR DO IPÊ! ÍMÃ", Color(1.0, 0.86, 0.22))
			_play_sfx(SFX_COIN, 1.15)
			n.queue_free()
			powerups.remove_at(i)
		elif n.position.z > 10.0:
			n.queue_free()
			powerups.remove_at(i)
		i -= 1


func _update_level_mood(_dt: float) -> void:
	var lv: Dictionary = LEVELS[current_level_idx]
	if not bool(lv.get("night_bloom", false)):
		return
	var goal: float = lv.goal
	var should_night := state == GameState.PLAYING and distance > goal * 0.42
	if should_night == night_bloom_on:
		return
	night_bloom_on = should_night
	var env := world_env.environment
	if night_bloom_on:
		_apply_level_look(lv, true)
		_set_night_atmosphere(true)
		_show_banner("FLORADA DO IPÊ", Color(0.92, 0.62, 1.0))
	else:
		_apply_level_look(lv, false)
		_set_night_atmosphere(false)


func _apply_coin_shimmer(node: Node) -> void:
	if node is MeshInstance3D:
		(node as MeshInstance3D).material_override = coin_shader_mat
	for child in node.get_children():
		_apply_coin_shimmer(child)


func _apply_wet_road_shader(node: Node, sky_col: Color, sun_col: Color, wet_val: float) -> void:
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		if mi.mesh and ("Road" in mi.name or "Deck" in mi.name):
			for s in range(mi.mesh.get_surface_count()):
				var orig: Material = mi.mesh.surface_get_material(s)
				var sm := ShaderMaterial.new()
				sm.shader = SHADER_WET_ROAD
				if orig is BaseMaterial3D:
					sm.set_shader_parameter("albedo_color", (orig as BaseMaterial3D).albedo_color)
				sm.set_shader_parameter("sky_reflect_color", sky_col)
				sm.set_shader_parameter("sun_reflect_color", sun_col)
				sm.set_shader_parameter("wetness", wet_val)
				mi.set_surface_override_material(s, sm)
	for child in node.get_children():
		_apply_wet_road_shader(child, sky_col, sun_col, wet_val)


func _apply_level_look(lv: Dictionary, night: bool) -> void:
	var env := world_env.environment
	var top: Color = Color(0.05, 0.07, 0.20) if night else lv.sky_top
	var hor: Color = Color(0.46, 0.24, 0.52) if night else lv.sky_hor
	var fog: Color = Color(0.30, 0.18, 0.38) if night else lv.fog
	var sunset := 0.15
	if lv.id in ["outono", "carnaval", "cerrado", "chapada", "pantanal"]:
		sunset = 0.55
	if night or lv.id == "cidade":
		sunset = 0.2
	sky_mat.set_shader_parameter("zenith_color", top)
	sky_mat.set_shader_parameter("horizon_color", hor)
	sky_mat.set_shader_parameter("ground_color", lv.gnd_bot)
	sky_mat.set_shader_parameter("sun_color", lv.sun_col)
	sky_mat.set_shader_parameter("sunset_color", hor.lerp(Color(1.0, 0.48, 0.22), 0.45))
	sky_mat.set_shader_parameter("sunset_amount", sunset)
	sky_mat.set_shader_parameter("night_amount", 1.0 if night or lv.id == "cidade" else 0.0)
	sky_mat.set_shader_parameter("star_amount", 1.0 if night or lv.id == "cidade" else 0.0)
	sky_mat.set_shader_parameter("haze_amount", 0.28 if lv.id in ["jalapao", "chapada", "amazonia"] else 0.18)
	var sun_dir := Vector3(-0.22, 0.20, -0.95)
	if lv.id in ["outono", "carnaval", "cerrado", "chapada"]:
		sun_dir = Vector3(-0.38, 0.14, -0.91)
	if night or lv.id == "cidade":
		sun_dir = Vector3(0.15, 0.18, -0.97)
	sky_mat.set_shader_parameter("sun_direction", sun_dir)
	sky_mat.set_shader_parameter("sun_size", 0.028)
	var glow := 0.85
	if lv.id in ["jalapao", "praia", "lencois", "parque", "beiramar", "pantanal", "cataratas", "amazonia"]:
		glow = 0.42
	sky_mat.set_shader_parameter("sun_glow", glow if not night else 0.2)
	env.fog_light_color = fog.lerp(hor, 0.45)
	env.fog_depth_begin = float(lv.get("fog_begin", 46.0))
	env.fog_depth_end = float(lv.get("fog_end", 124.0))
	env.ambient_light_color = Color(0.46, 0.36, 0.62) if night else lv.amb_col.lerp(hor, 0.25)
	env.ambient_light_energy = 0.48 if night else maxf(float(lv.amb_eng), 0.34)
	env.tonemap_exposure = float(lv.exposure) * (0.92 if night else 1.0)
	sun_light.light_color = Color(0.74, 0.66, 0.96) if night else lv.sun_col
	sun_light.light_energy = 0.58 if night else float(lv.sun_eng)
	if is_instance_valid(post_grade_mat):
		post_grade_mat.set_shader_parameter("tint_color", lv.gnd_bot.darkened(0.35))
		post_grade_mat.set_shader_parameter("vignette_strength", 0.30 if lv.id == "cidade" or night else 0.18)
		post_grade_mat.set_shader_parameter("grade_tint", Color(0.92, 0.88, 1.0) if night or lv.id == "cidade" else Color(1.02, 0.99, 0.94))
		post_grade_mat.set_shader_parameter("saturation", 1.04 if night else 1.08)
		post_grade_mat.set_shader_parameter("contrast", 1.06)
		post_grade_mat.set_shader_parameter("heat_amount", 0.85 if lv.id == "jalapao" else (0.35 if lv.id == "lencois" else 0.0))
		post_grade_mat.set_shader_parameter("bloom_amount", 0.34 if night or lv.id == "cidade" else 0.20)


func _apply_ground_detail(node: Node, lv: Dictionary) -> void:
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		if mi.mesh:
			for s in range(mi.mesh.get_surface_count()):
				var orig: Material = mi.get_active_material(s)
				if orig == null:
					orig = mi.mesh.surface_get_material(s)
				var sm := ShaderMaterial.new()
				sm.shader = SHADER_GROUND
				if orig is BaseMaterial3D:
					sm.set_shader_parameter("albedo_color", (orig as BaseMaterial3D).albedo_color)
				sm.set_shader_parameter("tint_color", Color(1, 1, 1))
				sm.set_shader_parameter("noise_strength", 0.26 if lv.id in ["chapada", "jalapao", "cerrado"] else 0.20)
				mi.set_surface_override_material(s, sm)
	for child in node.get_children():
		_apply_ground_detail(child, lv)


func _apply_stylized_prop(node: Node, rim_col: Color, wind: float) -> void:
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		if mi.mesh and mi.material_override == null:
			for s in range(mi.mesh.get_surface_count()):
				var orig: Material = mi.mesh.surface_get_material(s)
				var sm := ShaderMaterial.new()
				sm.shader = SHADER_PROP
				if orig is BaseMaterial3D:
					sm.set_shader_parameter("albedo_color", (orig as BaseMaterial3D).albedo_color)
					sm.set_shader_parameter("roughness_val", (orig as BaseMaterial3D).roughness)
				sm.set_shader_parameter("rim_color", rim_col)
				sm.set_shader_parameter("wind_strength", wind)
				mi.set_surface_override_material(s, sm)
	for child in node.get_children():
		_apply_stylized_prop(child, rim_col, wind)


func _apply_cloud_shader(node: Node, lv: Dictionary, night: bool) -> void:
	if node is MeshInstance3D:
		var sm := ShaderMaterial.new()
		sm.shader = SHADER_CLOUD
		sm.set_shader_parameter("sun_tint", lv.sun_col)
		sm.set_shader_parameter("night_amount", 1.0 if night or lv.id == "cidade" else 0.0)
		(node as MeshInstance3D).material_override = sm
	for child in node.get_children():
		_apply_cloud_shader(child, lv, night)


func _prop_sways(scene: PackedScene) -> bool:
	return scene in [
		SCENE_ARVORE, SCENE_ARBUSTO, SCENE_ARVORE_OUTONO, SCENE_ARBUSTO_OUTONO,
		SCENE_PALMEIRA, SCENE_ARVORE_AMAZONIA, SCENE_SAMAMBAIA, SCENE_IPE,
		SCENE_ARVORE_CERRADO, SCENE_CAPIM, SCENE_IPE_ROXO, SCENE_BURITI,
	]


func _spawn_sky_life(lv: Dictionary) -> void:
	var flock_n := 2 if lv.id != "cidade" else 1
	for f in range(flock_n):
		var scene: PackedScene = SCENE_ARARA_CEU if f == 0 else SCENE_PERIQUITO_CEU
		if lv.id in ["praia", "beiramar", "lencois"]:
			scene = SCENE_GAIVOTA
		var count := 5
		var base := Vector3(rng.randf_range(-8.0, 8.0), rng.randf_range(8.4, 11.2), rng.randf_range(-62.0, -34.0))
		var vx := rng.randf_range(2.2, 3.6) * (-1.0 if rng.randf() < 0.5 else 1.0)
		for i in range(count):
			var bird: Node3D = scene.instantiate()
			bird.position = base + Vector3(float(i) * 1.15 * signf(vx), sin(float(i)) * 0.35, float(i) * -0.8)
			bird.scale = Vector3.ONE * rng.randf_range(1.15, 1.65)
			bird.rotation.y = PI * 0.5 if vx > 0.0 else -PI * 0.5
			world_holder.add_child(bird)
			var ap := _find_animation_player(bird)
			if ap and ap.has_animation("Fly"):
				ap.play("Fly")
			sky_flocks.append({
				"node": bird,
				"base_y": bird.position.y,
				"phase": float(i) * 0.7 + float(f),
				"vx": vx,
			})

	if lv.id in ["chapada", "cataratas"]:
		for i in range(7):
			var puff := MeshInstance3D.new()
			var sph := SphereMesh.new()
			sph.radius = 0.7
			sph.height = 1.2
			puff.mesh = sph
			var sm := ShaderMaterial.new()
			sm.shader = SHADER_MIST
			puff.material_override = sm
			var side := -1.0 if i % 2 == 0 else 1.0
			puff.position = Vector3(side * rng.randf_range(6.5, 9.5), rng.randf_range(0.4, 1.6), rng.randf_range(-60.0, -8.0))
			world_holder.add_child(puff)
			mist_puffs.append({"node": puff, "phase": rng.randf_range(0.0, TAU), "base_y": puff.position.y})

	if lv.id in ["jalapao", "lencois", "chapada"]:
		for i in range(10):
			var mote := MeshInstance3D.new()
			var box := BoxMesh.new()
			box.size = Vector3(0.06, 0.06, 0.06)
			mote.mesh = box
			var mat := StandardMaterial3D.new()
			mat.albedo_color = Color(0.92, 0.74, 0.42, 0.55)
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			mote.material_override = mat
			mote.position = Vector3(rng.randf_range(-8.0, 8.0), rng.randf_range(0.4, 3.2), rng.randf_range(-40.0, 2.0))
			world_holder.add_child(mote)
			dust_motes.append({"node": mote, "phase": rng.randf_range(0.0, TAU)})

	if lv.id in ["cidade", "cerrado"]:
		for i in range(14):
			var fly := MeshInstance3D.new()
			var sph := SphereMesh.new()
			sph.radius = 0.08
			sph.height = 0.16
			fly.mesh = sph
			var mat := StandardMaterial3D.new()
			mat.albedo_color = Color(0.85, 1.0, 0.35)
			mat.emission_enabled = true
			mat.emission = Color(0.75, 1.0, 0.28)
			mat.emission_energy_multiplier = 2.4
			mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			fly.material_override = mat
			fly.position = Vector3(rng.randf_range(-7.0, 7.0), rng.randf_range(0.5, 2.8), rng.randf_range(-36.0, 2.0))
			fly.visible = lv.id == "cidade"
			world_holder.add_child(fly)
			fireflies.append({"node": fly, "phase": rng.randf_range(0.0, TAU)})


func _spawn_river_water(lv: Dictionary) -> void:
	if lv.id != "carnaval" and lv.id != "pantanal":
		return
	for side in [-1.0, 1.0]:
		var pm := PlaneMesh.new()
		pm.size = Vector2(7.5, 130.0)
		pm.subdivide_width = 8
		pm.subdivide_depth = 24
		var water := MeshInstance3D.new()
		water.mesh = pm
		var sm := ShaderMaterial.new()
		sm.shader = SHADER_RIVER
		sm.set_shader_parameter("sky_color", lv.sky_hor)
		if lv.id == "pantanal":
			sm.set_shader_parameter("shallow_color", Color(0.16, 0.52, 0.42, 0.84))
			sm.set_shader_parameter("deep_color", Color(0.05, 0.22, 0.22, 0.92))
		water.material_override = sm
		water.position = Vector3(side * 8.4, -0.22, -48.0)
		world_holder.add_child(water)


func _set_night_atmosphere(night: bool) -> void:
	for fly in fireflies:
		(fly.node as Node3D).visible = night or LEVELS[current_level_idx].id == "cidade"
	for cl in clouds:
		_apply_cloud_shader(cl, LEVELS[current_level_idx], night)


func _update_sky_life(scroll_ref: float, dt: float, t_sec: float) -> void:
	for bird in sky_flocks:
		var n: Node3D = bird.node
		n.position.x += float(bird.vx) * dt
		n.position.y = float(bird.base_y) + sin(t_sec * 2.1 + float(bird.phase)) * 0.28
		n.position.z += scroll_ref * 0.18 * dt
		if n.position.x > 26.0:
			n.position.x = -26.0
		elif n.position.x < -26.0:
			n.position.x = 26.0
		if n.position.z > 10.0:
			n.position.z = rng.randf_range(-78.0, -50.0)

	for puff in mist_puffs:
		var m: Node3D = puff.node
		m.position.y = float(puff.base_y) + fmod(t_sec * 0.55 + float(puff.phase), 2.4)
		m.position.z += scroll_ref * 0.22 * dt
		var fade := 1.0 - clampf((m.position.y - float(puff.base_y)) / 2.4, 0.0, 1.0)
		m.scale = Vector3.ONE * (0.7 + (1.0 - fade) * 0.8)
		if m.position.z > 8.0:
			m.position.z = rng.randf_range(-64.0, -40.0)

	for mote in dust_motes:
		var d: Node3D = mote.node
		d.position.x += sin(t_sec * 1.3 + float(mote.phase)) * 0.4 * dt
		d.position.y += 0.15 * dt
		d.position.z += scroll_ref * 0.3 * dt
		if d.position.y > 3.6 or d.position.z > 6.0:
			d.position = Vector3(rng.randf_range(-8.0, 8.0), rng.randf_range(0.3, 1.2), rng.randf_range(-42.0, -10.0))

	for fly in fireflies:
		var f: Node3D = fly.node
		if not f.visible:
			continue
		f.position.x += sin(t_sec * 1.7 + float(fly.phase)) * 0.35 * dt
		f.position.y += cos(t_sec * 2.2 + float(fly.phase)) * 0.25 * dt
		f.position.z += scroll_ref * 0.25 * dt
		if f.position.z > 6.0:
			f.position.z = rng.randf_range(-40.0, -12.0)
