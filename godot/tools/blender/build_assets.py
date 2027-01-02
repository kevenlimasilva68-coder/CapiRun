#!/usr/bin/env python3
"""Gera os assets 3D novos do CapiRun no estilo low-poly dos GLBs existentes.

Uso:
  blender --background --python godot/tools/blender/build_assets.py
"""
from __future__ import annotations

import math
import os
from mathutils import Euler, Vector

import bpy

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
ASSET_DIR = os.path.join(ROOT, "assets")
BLEND_DIR = os.path.join(os.path.dirname(__file__), "blend")


def reset_scene() -> None:
    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene
    scene.render.fps = 30
    scene.frame_start = 1
    scene.frame_end = 40


def mat(name: str, color, roughness: float = 0.55, emission=None, emission_strength: float = 0.0):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    bsdf = next(n for n in m.node_tree.nodes if n.type == "BSDF_PRINCIPLED")
    bsdf.inputs["Base Color"].default_value = (color[0], color[1], color[2], 1.0)
    bsdf.inputs["Roughness"].default_value = roughness
    if emission is not None:
        bsdf.inputs["Emission Color"].default_value = (emission[0], emission[1], emission[2], 1.0)
        bsdf.inputs["Emission Strength"].default_value = emission_strength
    m.diffuse_color = (color[0], color[1], color[2], 1.0)
    return m


def _link(obj):
    bpy.context.collection.objects.link(obj)
    return obj


def mesh_from_op(name: str, op, material, location=(0, 0, 0), scale=(1, 1, 1), rotation=(0, 0, 0)):
    op()
    obj = bpy.context.active_object
    obj.name = name
    obj.location = location
    obj.scale = scale
    obj.rotation_euler = rotation
    if material is not None:
        obj.data.materials.append(material)
    bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
    return obj


def uv_sphere(name, material, loc, scale, segments=16, rings=10):
    return mesh_from_op(
        name,
        lambda: bpy.ops.mesh.primitive_uv_sphere_add(segments=segments, ring_count=rings, radius=1.0),
        material,
        loc,
        scale,
    )


def ico(name, material, loc, scale, subdiv=1):
    return mesh_from_op(
        name,
        lambda: bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=subdiv, radius=1.0),
        material,
        loc,
        scale,
    )


def cube(name, material, loc, scale, rotation=(0, 0, 0)):
    return mesh_from_op(
        name,
        lambda: bpy.ops.mesh.primitive_cube_add(size=1.0),
        material,
        loc,
        scale,
        rotation,
    )


def cylinder(name, material, loc, scale, rotation=(0, 0, 0), verts=12):
    return mesh_from_op(
        name,
        lambda: bpy.ops.mesh.primitive_cylinder_add(vertices=verts, radius=1.0, depth=1.0),
        material,
        loc,
        scale,
        rotation,
    )


def cone(name, material, loc, scale, rotation=(0, 0, 0), verts=10):
    return mesh_from_op(
        name,
        lambda: bpy.ops.mesh.primitive_cone_add(vertices=verts, radius1=1.0, radius2=0.0, depth=1.0),
        material,
        loc,
        scale,
        rotation,
    )


def shade_smooth(obj):
    mesh = obj.data
    for p in mesh.polygons:
        p.use_smooth = True


def make_armature(name: str, bones: list[tuple]):
    """bones: (name, head, tail, parent_name or None)"""
    arm_data = bpy.data.armatures.new(name)
    arm = bpy.data.objects.new(name, arm_data)
    _link(arm)
    bpy.context.view_layer.objects.active = arm
    bpy.ops.object.mode_set(mode="EDIT")
    created = {}
    for bname, head, tail, parent in bones:
        eb = arm_data.edit_bones.new(bname)
        eb.head = Vector(head)
        eb.tail = Vector(tail)
        created[bname] = eb
        if parent:
            eb.parent = created[parent]
    bpy.ops.object.mode_set(mode="OBJECT")
    return arm


def parent_to_bone(obj, arm, bone_name: str) -> None:
    mw = obj.matrix_world.copy()
    obj.parent = arm
    obj.parent_type = "BONE"
    obj.parent_bone = bone_name
    obj.matrix_world = mw


def ensure_action(arm, name: str):
    if arm.animation_data is None:
        arm.animation_data_create()
    act = bpy.data.actions.new(name)
    arm.animation_data.action = act
    return act


def key_bone(arm, bone: str, frame: int, loc=None, rot=None, scale=None):
    pb = arm.pose.bones[bone]
    pb.rotation_mode = "XYZ"
    bpy.context.scene.frame_set(frame)
    if loc is not None:
        pb.location = loc
        pb.keyframe_insert(data_path="location", frame=frame)
    if rot is not None:
        pb.rotation_euler = Euler(rot)
        pb.keyframe_insert(data_path="rotation_euler", frame=frame)
    if scale is not None:
        pb.scale = scale
        pb.keyframe_insert(data_path="scale", frame=frame)


def push_to_nla(arm, action_name: str):
    act = bpy.data.actions[action_name]
    track = arm.animation_data.nla_tracks.new()
    track.name = action_name
    start = int(act.frame_range[0])
    track.strips.new(action_name, start, act)
    arm.animation_data.action = None


def face_existing_forward(arm) -> None:
    """Os animais originais olham para +Y no Blender (costas para a câmera do jogo)."""
    arm.rotation_euler[2] = math.pi


def add_quadruped_anims(arm, kind: str = "quad"):
    """Animações Idle/Run/Jump/Slide/Celebrate/Fall no estilo dos animais atuais."""
    bones = [b.name for b in arm.pose.bones]
    has = lambda n: n in bones

    # Idle
    ensure_action(arm, "Idle")
    for f, bob, nod in ((1, 0.0, 0.0), (15, 0.03, 0.08), (30, 0.0, 0.0)):
        key_bone(arm, "Body", f, loc=(0, 0, bob), rot=(0.02 * math.sin(f), 0, 0))
        if has("Head"):
            key_bone(arm, "Head", f, rot=(nod, 0, 0.04 * math.sin(f * 0.4)))
        if has("WingL"):
            key_bone(arm, "WingL", f, rot=(0, 0, 0.12 + 0.08 * math.sin(f * 0.4)))
            key_bone(arm, "WingR", f, rot=(0, 0, -0.12 - 0.08 * math.sin(f * 0.4)))
        if has("Tail"):
            key_bone(arm, "Tail", f, rot=(0.1 * math.sin(f * 0.3), 0, 0.12 * math.sin(f * 0.25)))
    push_to_nla(arm, "Idle")

    # Run
    ensure_action(arm, "Run")
    for i, f in enumerate((1, 6, 11, 16, 21)):
        swing = 0.55 if i % 2 == 0 else -0.55
        bob = 0.05 if i % 2 == 0 else 0.0
        key_bone(arm, "Body", f, loc=(0, 0, bob), rot=(0.08, 0, 0.04 * swing))
        if has("Head"):
            key_bone(arm, "Head", f, rot=(-0.06, 0, 0))
        if has("LegFL"):
            key_bone(arm, "LegFL", f, rot=(swing, 0, 0))
            key_bone(arm, "LegFR", f, rot=(-swing, 0, 0))
            key_bone(arm, "LegBL", f, rot=(-swing, 0, 0))
            key_bone(arm, "LegBR", f, rot=(swing, 0, 0))
        if has("LegL"):
            key_bone(arm, "LegL", f, rot=(swing, 0, 0))
            key_bone(arm, "LegR", f, rot=(-swing, 0, 0))
        if has("WingL"):
            flap = 0.7 if i % 2 == 0 else -0.15
            key_bone(arm, "WingL", f, rot=(0.1, 0, flap))
            key_bone(arm, "WingR", f, rot=(0.1, 0, -flap))
        if has("Tail"):
            key_bone(arm, "Tail", f, rot=(0.15, 0, 0.25 * swing))
    push_to_nla(arm, "Run")

    # Jump
    ensure_action(arm, "Jump")
    key_bone(arm, "Body", 1, loc=(0, 0, 0), rot=(0.15, 0, 0), scale=(1.08, 1.08, 0.88))
    key_bone(arm, "Body", 8, loc=(0, 0, 0.12), rot=(-0.18, 0, 0), scale=(0.92, 0.92, 1.16))
    key_bone(arm, "Body", 16, loc=(0, 0, 0.04), rot=(0.05, 0, 0), scale=(1, 1, 1))
    if has("LegFL"):
        for f, r in ((1, 0.4), (8, -0.5), (16, 0.1)):
            key_bone(arm, "LegFL", f, rot=(r, 0, 0))
            key_bone(arm, "LegFR", f, rot=(r, 0, 0))
            key_bone(arm, "LegBL", f, rot=(-r, 0, 0))
            key_bone(arm, "LegBR", f, rot=(-r, 0, 0))
    if has("LegL"):
        for f, r in ((1, 0.35), (8, -0.55), (16, 0.1)):
            key_bone(arm, "LegL", f, rot=(r, 0, 0))
            key_bone(arm, "LegR", f, rot=(r, 0, 0))
    if has("WingL"):
        key_bone(arm, "WingL", 1, rot=(0, 0, 0.2))
        key_bone(arm, "WingR", 1, rot=(0, 0, -0.2))
        key_bone(arm, "WingL", 8, rot=(0, 0, 1.1))
        key_bone(arm, "WingR", 8, rot=(0, 0, -1.1))
        key_bone(arm, "WingL", 16, rot=(0, 0, 0.3))
        key_bone(arm, "WingR", 16, rot=(0, 0, -0.3))
    if has("Head"):
        key_bone(arm, "Head", 1, rot=(0.2, 0, 0))
        key_bone(arm, "Head", 8, rot=(-0.15, 0, 0))
        key_bone(arm, "Head", 16, rot=(0, 0, 0))
    push_to_nla(arm, "Jump")

    # Slide
    ensure_action(arm, "Slide")
    key_bone(arm, "Body", 1, loc=(0, 0.04, -0.12), rot=(0.55, 0, 0), scale=(1.12, 1.18, 0.72))
    key_bone(arm, "Body", 10, loc=(0, 0.05, -0.14), rot=(0.62, 0, 0), scale=(1.14, 1.2, 0.68))
    key_bone(arm, "Body", 20, loc=(0, 0.04, -0.12), rot=(0.55, 0, 0), scale=(1.12, 1.18, 0.72))
    if has("Head"):
        key_bone(arm, "Head", 1, rot=(-0.35, 0, 0))
        key_bone(arm, "Head", 20, rot=(-0.35, 0, 0))
    if has("WingL"):
        key_bone(arm, "WingL", 1, rot=(0.2, 0, 0.9))
        key_bone(arm, "WingR", 1, rot=(0.2, 0, -0.9))
        key_bone(arm, "WingL", 20, rot=(0.2, 0, 0.9))
        key_bone(arm, "WingR", 20, rot=(0.2, 0, -0.9))
    if has("LegL"):
        key_bone(arm, "LegL", 1, rot=(-0.8, 0, 0))
        key_bone(arm, "LegR", 1, rot=(-0.8, 0, 0))
        key_bone(arm, "LegL", 20, rot=(-0.8, 0, 0))
        key_bone(arm, "LegR", 20, rot=(-0.8, 0, 0))
    if has("LegFL"):
        key_bone(arm, "LegFL", 1, rot=(-0.7, 0, 0))
        key_bone(arm, "LegFR", 1, rot=(-0.7, 0, 0))
        key_bone(arm, "LegBL", 1, rot=(0.5, 0, 0))
        key_bone(arm, "LegBR", 1, rot=(0.5, 0, 0))
        key_bone(arm, "LegFL", 20, rot=(-0.7, 0, 0))
        key_bone(arm, "LegFR", 20, rot=(-0.7, 0, 0))
        key_bone(arm, "LegBL", 20, rot=(0.5, 0, 0))
        key_bone(arm, "LegBR", 20, rot=(0.5, 0, 0))
    push_to_nla(arm, "Slide")

    # Celebrate
    ensure_action(arm, "Celebrate")
    for i, f in enumerate((1, 8, 16, 24, 32)):
        hop = 0.12 if i % 2 else 0.0
        yaw = 0.25 if i % 2 else -0.25
        key_bone(arm, "Body", f, loc=(0, 0, hop), rot=(-0.1, 0, yaw))
        if has("Head"):
            key_bone(arm, "Head", f, rot=(-0.25, 0, -yaw))
        if has("WingL"):
            key_bone(arm, "WingL", f, rot=(0, 0, 1.2 if i % 2 else 0.3))
            key_bone(arm, "WingR", f, rot=(0, 0, -1.2 if i % 2 else -0.3))
        if has("LegL"):
            key_bone(arm, "LegL", f, rot=(0.3 if i % 2 else -0.2, 0, 0))
            key_bone(arm, "LegR", f, rot=(-0.2 if i % 2 else 0.3, 0, 0))
        if has("LegFL"):
            key_bone(arm, "LegFL", f, rot=(0.4 if i % 2 else -0.2, 0, 0))
            key_bone(arm, "LegFR", f, rot=(-0.2 if i % 2 else 0.4, 0, 0))
            key_bone(arm, "LegBL", f, rot=(-0.2, 0, 0))
            key_bone(arm, "LegBR", f, rot=(-0.2, 0, 0))
        if has("Tail"):
            key_bone(arm, "Tail", f, rot=(0.2, 0, yaw))
    push_to_nla(arm, "Celebrate")

    # Fall
    ensure_action(arm, "Fall")
    key_bone(arm, "Body", 1, loc=(0, 0, 0), rot=(0, 0, 0))
    key_bone(arm, "Body", 10, loc=(0, 0.05, -0.08), rot=(0.8, 0.2, 0.4))
    key_bone(arm, "Body", 20, loc=(0, 0.1, -0.18), rot=(1.35, 0.1, 0.7))
    if has("Head"):
        key_bone(arm, "Head", 1, rot=(0, 0, 0))
        key_bone(arm, "Head", 20, rot=(0.4, 0, 0.3))
    if has("WingL"):
        key_bone(arm, "WingL", 20, rot=(0.4, 0, 1.3))
        key_bone(arm, "WingR", 20, rot=(-0.2, 0, -0.4))
    if has("LegL"):
        key_bone(arm, "LegL", 20, rot=(0.8, 0, 0.3))
        key_bone(arm, "LegR", 20, rot=(-0.5, 0, -0.2))
    if has("LegFL"):
        key_bone(arm, "LegFL", 20, rot=(0.9, 0, 0))
        key_bone(arm, "LegFR", 20, rot=(-0.4, 0, 0))
        key_bone(arm, "LegBL", 20, rot=(0.6, 0, 0))
        key_bone(arm, "LegBR", 20, rot=(-0.3, 0, 0))
    push_to_nla(arm, "Fall")


def export_glb(path: str, animated: bool = False) -> None:
    os.makedirs(os.path.dirname(path), exist_ok=True)
    kwargs = dict(
        filepath=path,
        export_format="GLB",
        export_apply=False,
        export_texcoords=True,
        export_normals=True,
        export_materials="EXPORT",
        export_yup=True,
    )
    if animated:
        kwargs.update(
            export_animations=True,
            export_animation_mode="ACTIONS",
            export_nla_strips=True,
            export_force_sampling=True,
            export_anim_single_armature=True,
        )
    else:
        kwargs.update(export_animations=False)
    bpy.ops.export_scene.gltf(**kwargs)
    print("exported", path)


def save_blend(name: str) -> None:
    os.makedirs(BLEND_DIR, exist_ok=True)
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(BLEND_DIR, name + ".blend"))


def eyes(prefix, mat_eye, mat_hl, left, right, hl_off=(-0.02, -0.03, 0.02)):
    uv_sphere(prefix + "_L", mat_eye, left, (0.055, 0.055, 0.055), 10, 8)
    uv_sphere(prefix + "_R", mat_eye, right, (0.055, 0.055, 0.055), 10, 8)
    uv_sphere("HL_L", mat_hl, (left[0] + hl_off[0], left[1] + hl_off[1], left[2] + hl_off[2]), (0.022, 0.022, 0.022), 8, 6)
    uv_sphere("HL_R", mat_hl, (right[0] - hl_off[0], right[1] + hl_off[1], right[2] + hl_off[2]), (0.022, 0.022, 0.022), 8, 6)


# ---------------------------------------------------------------------------
# Playable animals
# ---------------------------------------------------------------------------

def build_arara_juba():
    """Arara-juba: corpo amarelo vivo e pontas das asas verdes."""
    reset_scene()
    yel = mat("JubaYellow", (1.0, 0.84, 0.08), 0.48)
    yel_dk = mat("JubaYellowDk", (0.96, 0.68, 0.06), 0.5)
    green = mat("JubaGreen", (0.12, 0.62, 0.22), 0.5)
    green_dk = mat("JubaGreenDk", (0.08, 0.42, 0.16), 0.52)
    beak = mat("JubaBeak", (0.28, 0.22, 0.16), 0.4)
    eye = mat("JubaEye", (0.04, 0.04, 0.05), 0.3)
    hl = mat("JubaHL", (1, 1, 1), 0.2)
    ring = mat("JubaRing", (0.98, 0.92, 0.78), 0.45)
    feet = mat("JubaFeet", (0.22, 0.18, 0.14), 0.5)

    arm = make_armature(
        "JubaArmature",
        [
            ("Body", (0, 0.0, 0.48), (0, 0.0, 0.74), None),
            ("Head", (0, -0.18, 0.82), (0, -0.18, 1.08), "Body"),
            ("WingL", (-0.28, 0.0, 0.58), (-0.62, 0.0, 0.50), "Body"),
            ("WingR", (0.28, 0.0, 0.58), (0.62, 0.0, 0.50), "Body"),
            ("LegL", (-0.12, 0.0, 0.26), (-0.12, 0.0, 0.0), "Body"),
            ("LegR", (0.12, 0.0, 0.26), (0.12, 0.0, 0.0), "Body"),
            ("Tail", (0, 0.22, 0.42), (0, 0.72, 0.28), "Body"),
        ],
    )

    parts = []
    body = uv_sphere("BodyMesh", yel, (0, 0.02, 0.52), (0.34, 0.40, 0.32))
    belly = uv_sphere("Belly", yel_dk, (0, -0.08, 0.42), (0.24, 0.22, 0.18))
    head = uv_sphere("HeadMesh", yel, (0, -0.22, 0.86), (0.26, 0.26, 0.25))
    cheek_l = uv_sphere("CheekL", yel_dk, (-0.16, -0.28, 0.80), (0.10, 0.08, 0.09))
    cheek_r = uv_sphere("CheekR", yel_dk, (0.16, -0.28, 0.80), (0.10, 0.08, 0.09))
    beak_u = cone("BeakUpper", beak, (0, -0.48, 0.82), (0.08, 0.08, 0.16), (math.radians(90), 0, 0))
    beak_p = uv_sphere("BeakPatch", yel, (0, -0.34, 0.80), (0.10, 0.06, 0.08))
    ring_l = uv_sphere("Ring_L", ring, (-0.18, -0.30, 0.88), (0.08, 0.04, 0.08))
    ring_r = uv_sphere("Ring_R", ring, (0.18, -0.30, 0.88), (0.08, 0.04, 0.08))
    wing_l = uv_sphere("WingL", yel, (-0.38, 0.02, 0.54), (0.12, 0.34, 0.18), 12, 8)
    wing_r = uv_sphere("WingR", yel, (0.38, 0.02, 0.54), (0.12, 0.34, 0.18), 12, 8)
    tip_l = uv_sphere("WingTipL", green, (-0.46, 0.18, 0.46), (0.10, 0.18, 0.10), 12, 8)
    tip_r = uv_sphere("WingTipR", green, (0.46, 0.18, 0.46), (0.10, 0.18, 0.10), 12, 8)
    tip2_l = uv_sphere("WingTipL2", green_dk, (-0.50, 0.30, 0.42), (0.07, 0.12, 0.07), 10, 6)
    tip2_r = uv_sphere("WingTipR2", green_dk, (0.50, 0.30, 0.42), (0.07, 0.12, 0.07), 10, 6)
    tail = uv_sphere("LongTail", yel, (0, 0.52, 0.36), (0.10, 0.42, 0.08), 12, 8)
    tail_tip = uv_sphere("TailTip", green, (0, 0.88, 0.30), (0.08, 0.16, 0.06), 10, 6)
    leg_ls = cylinder("LegL_S", feet, (-0.12, 0.0, 0.14), (0.035, 0.035, 0.22))
    leg_rs = cylinder("LegR_S", feet, (0.12, 0.0, 0.14), (0.035, 0.035, 0.22))
    leg_lf = uv_sphere("LegL_F", feet, (-0.12, -0.04, 0.03), (0.07, 0.10, 0.03))
    leg_rf = uv_sphere("LegR_F", feet, (0.12, -0.04, 0.03), (0.07, 0.10, 0.03))
    parts = [
        (body, "Body"), (belly, "Body"), (wing_l, "WingL"), (wing_r, "WingR"),
        (tip_l, "WingL"), (tip_r, "WingR"), (tip2_l, "WingL"), (tip2_r, "WingR"),
        (tail, "Tail"), (tail_tip, "Tail"),
        (head, "Head"), (cheek_l, "Head"), (cheek_r, "Head"),
        (beak_u, "Head"), (beak_p, "Head"), (ring_l, "Head"), (ring_r, "Head"),
        (leg_ls, "LegL"), (leg_lf, "LegL"), (leg_rs, "LegR"), (leg_rf, "LegR"),
    ]
    eyes("Eye", eye, hl, (-0.14, -0.40, 0.90), (0.14, -0.40, 0.90))
    for n in ("Eye_L", "Eye_R", "HL_L", "HL_R"):
        parts.append((bpy.data.objects[n], "Head"))
    for obj, bone in parts:
        shade_smooth(obj)
        parent_to_bone(obj, arm, bone)
    face_existing_forward(arm)
    add_quadruped_anims(arm, "bird")
    save_blend("arara_juba")
    export_glb(os.path.join(ASSET_DIR, "arara_juba.glb"), animated=True)


def build_quati():
    reset_scene()
    fur = mat("QuatiFur", (0.62, 0.38, 0.18), 0.58)
    fur_dk = mat("QuatiFurDk", (0.38, 0.22, 0.10), 0.6)
    belly_c = mat("QuatiBelly", (0.82, 0.64, 0.40), 0.55)
    nose_c = mat("QuatiNose", (0.12, 0.08, 0.06), 0.35)
    eye = mat("QuatiEye", (0.04, 0.04, 0.05), 0.3)
    hl = mat("QuatiHL", (1, 1, 1), 0.2)
    ring = mat("QuatiRing", (0.28, 0.16, 0.08), 0.55)
    ring2 = mat("QuatiRing2", (0.78, 0.58, 0.32), 0.55)

    arm = make_armature(
        "QuatiArmature",
        [
            ("Body", (0, 0.05, 0.42), (0, 0.05, 0.68), None),
            ("Head", (0, -0.28, 0.58), (0, -0.28, 0.84), "Body"),
            ("LegFL", (-0.16, -0.18, 0.28), (-0.16, -0.18, 0.0), "Body"),
            ("LegFR", (0.16, -0.18, 0.28), (0.16, -0.18, 0.0), "Body"),
            ("LegBL", (-0.16, 0.22, 0.28), (-0.16, 0.22, 0.0), "Body"),
            ("LegBR", (0.16, 0.22, 0.28), (0.16, 0.22, 0.0), "Body"),
            ("Tail", (0, 0.38, 0.48), (0, 0.95, 0.72), "Body"),
        ],
    )
    body = uv_sphere("BodyMesh", fur, (0, 0.04, 0.46), (0.30, 0.42, 0.26))
    belly = uv_sphere("Belly", belly_c, (0, -0.02, 0.34), (0.22, 0.30, 0.14))
    head = uv_sphere("HeadMesh", fur, (0, -0.34, 0.62), (0.22, 0.22, 0.20))
    snout = uv_sphere("Snout", fur_dk, (0, -0.58, 0.54), (0.10, 0.20, 0.09))
    nose = uv_sphere("Nose", nose_c, (0, -0.74, 0.54), (0.05, 0.05, 0.045))
    ear_l = uv_sphere("Ear_L", fur_dk, (-0.14, -0.30, 0.80), (0.07, 0.05, 0.08))
    ear_r = uv_sphere("Ear_R", fur_dk, (0.14, -0.30, 0.80), (0.07, 0.05, 0.08))
    mask_l = uv_sphere("Mask_L", fur_dk, (-0.10, -0.48, 0.64), (0.07, 0.06, 0.05))
    mask_r = uv_sphere("Mask_R", fur_dk, (0.10, -0.48, 0.64), (0.07, 0.06, 0.05))
    legs = []
    for name, loc, bone in (
        ("LegFL", (-0.16, -0.18, 0.16), "LegFL"),
        ("LegFR", (0.16, -0.18, 0.16), "LegFR"),
        ("LegBL", (-0.16, 0.22, 0.16), "LegBL"),
        ("LegBR", (0.16, 0.22, 0.16), "LegBR"),
    ):
        legs.append((cylinder(name, fur_dk, loc, (0.06, 0.06, 0.28)), bone))
    tail_parts = []
    for i, y in enumerate((0.48, 0.62, 0.76, 0.90)):
        c = ring if i % 2 == 0 else ring2
        z = 0.50 + i * 0.06
        tail_parts.append(uv_sphere(f"Tail{i}", c, (0, y, z), (0.08 - i * 0.008, 0.10, 0.08 - i * 0.008)))
    parent_map = [
        (body, "Body"), (belly, "Body"),
        (head, "Head"), (snout, "Head"), (nose, "Head"),
        (ear_l, "Head"), (ear_r, "Head"), (mask_l, "Head"), (mask_r, "Head"),
    ] + legs + [(t, "Tail") for t in tail_parts]
    eyes("Eye", eye, hl, (-0.10, -0.50, 0.66), (0.10, -0.50, 0.66))
    parent_map += [(bpy.data.objects["Eye_L"], "Head"), (bpy.data.objects["Eye_R"], "Head"),
                   (bpy.data.objects["HL_L"], "Head"), (bpy.data.objects["HL_R"], "Head")]
    for obj, bone in parent_map:
        shade_smooth(obj)
        parent_to_bone(obj, arm, bone)
    face_existing_forward(arm)
    add_quadruped_anims(arm, "quad")
    save_blend("quati")
    export_glb(os.path.join(ASSET_DIR, "quati.glb"), animated=True)


def build_ema():
    reset_scene()
    body_c = mat("EmaBody", (0.46, 0.40, 0.34), 0.6)
    body_dk = mat("EmaDark", (0.22, 0.20, 0.18), 0.58)
    neck_c = mat("EmaNeck", (0.62, 0.56, 0.48), 0.55)
    beak_c = mat("EmaBeak", (0.72, 0.58, 0.28), 0.4)
    eye = mat("EmaEye", (0.04, 0.04, 0.05), 0.3)
    hl = mat("EmaHL", (1, 1, 1), 0.2)
    leg_c = mat("EmaLeg", (0.55, 0.48, 0.32), 0.5)
    wing_c = mat("EmaWing", (0.34, 0.30, 0.26), 0.58)

    arm = make_armature(
        "EmaArmature",
        [
            ("Body", (0, 0.04, 0.78), (0, 0.04, 1.05), None),
            ("Head", (0, -0.10, 1.28), (0, -0.10, 1.55), "Body"),
            ("WingL", (-0.28, 0.02, 0.86), (-0.52, 0.02, 0.78), "Body"),
            ("WingR", (0.28, 0.02, 0.86), (0.52, 0.02, 0.78), "Body"),
            ("LegL", (-0.12, 0.02, 0.62), (-0.12, 0.02, 0.0), "Body"),
            ("LegR", (0.12, 0.02, 0.62), (0.12, 0.02, 0.0), "Body"),
            ("Tail", (0, 0.28, 0.82), (0, 0.55, 0.78), "Body"),
        ],
    )
    body = uv_sphere("BodyMesh", body_c, (0, 0.04, 0.86), (0.32, 0.40, 0.30))
    fluff = uv_sphere("Fluff", body_dk, (0, 0.10, 0.78), (0.28, 0.30, 0.22))
    neck = cylinder("Neck", neck_c, (0, -0.08, 1.18), (0.08, 0.08, 0.42))
    head = uv_sphere("HeadMesh", neck_c, (0, -0.16, 1.46), (0.13, 0.16, 0.12))
    beak = cone("Beak", beak_c, (0, -0.34, 1.44), (0.05, 0.05, 0.12), (math.radians(90), 0, 0))
    wing_l = uv_sphere("WingL", wing_c, (-0.34, 0.04, 0.84), (0.10, 0.28, 0.18))
    wing_r = uv_sphere("WingR", wing_c, (0.34, 0.04, 0.84), (0.10, 0.28, 0.18))
    tail = uv_sphere("Tail", body_dk, (0, 0.40, 0.84), (0.16, 0.18, 0.14))
    leg_ls = cylinder("LegL_S", leg_c, (-0.12, 0.02, 0.32), (0.045, 0.045, 0.58))
    leg_rs = cylinder("LegR_S", leg_c, (0.12, 0.02, 0.32), (0.045, 0.045, 0.58))
    foot_l = uv_sphere("FootL", leg_c, (-0.12, -0.06, 0.03), (0.07, 0.12, 0.03))
    foot_r = uv_sphere("FootR", leg_c, (0.12, -0.06, 0.03), (0.07, 0.12, 0.03))
    parent_map = [
        (body, "Body"), (fluff, "Body"), (neck, "Head"), (tail, "Tail"),
        (head, "Head"), (beak, "Head"),
        (wing_l, "WingL"), (wing_r, "WingR"),
        (leg_ls, "LegL"), (foot_l, "LegL"), (leg_rs, "LegR"), (foot_r, "LegR"),
    ]
    eyes("Eye", eye, hl, (-0.08, -0.28, 1.48), (0.08, -0.28, 1.48), hl_off=(-0.015, -0.02, 0.015))
    parent_map += [(bpy.data.objects[n], "Head") for n in ("Eye_L", "Eye_R", "HL_L", "HL_R")]
    for obj, bone in parent_map:
        shade_smooth(obj)
        parent_to_bone(obj, arm, bone)
    face_existing_forward(arm)
    add_quadruped_anims(arm, "bird")
    save_blend("ema")
    export_glb(os.path.join(ASSET_DIR, "ema.glb"), animated=True)


# ---------------------------------------------------------------------------
# NPC / obstacles / decor
# ---------------------------------------------------------------------------

def build_quero_quero():
    reset_scene()
    white = mat("QQWhite", (0.95, 0.95, 0.93), 0.5)
    black = mat("QQBlack", (0.08, 0.08, 0.10), 0.45)
    gray = mat("QQGray", (0.55, 0.56, 0.58), 0.5)
    red = mat("QQRed", (0.86, 0.16, 0.12), 0.4)
    eye = mat("QQEye", (0.04, 0.04, 0.05), 0.3)
    body = uv_sphere("Body", white, (0, 0, 0.28), (0.16, 0.22, 0.14))
    back = uv_sphere("Back", gray, (0, 0.04, 0.34), (0.14, 0.18, 0.08))
    chest = uv_sphere("Chest", black, (0, -0.10, 0.24), (0.12, 0.10, 0.10))
    head = uv_sphere("Head", gray, (0, -0.18, 0.42), (0.11, 0.12, 0.11))
    crest = cone("Crest", black, (0, -0.12, 0.56), (0.03, 0.03, 0.12), (math.radians(-20), 0, 0))
    beak = cone("Beak", red, (0, -0.32, 0.40), (0.03, 0.03, 0.10), (math.radians(90), 0, 0))
    wing_l = uv_sphere("WingL", gray, (-0.18, 0.02, 0.30), (0.06, 0.18, 0.08))
    wing_r = uv_sphere("WingR", gray, (0.18, 0.02, 0.30), (0.06, 0.18, 0.08))
    uv_sphere("Eye_L", eye, (-0.07, -0.26, 0.44), (0.03, 0.03, 0.03), 8, 6)
    uv_sphere("Eye_R", eye, (0.07, -0.26, 0.44), (0.03, 0.03, 0.03), 8, 6)
    for o in bpy.data.objects:
        if o.type == "MESH":
            shade_smooth(o)
    save_blend("quero_quero")
    export_glb(os.path.join(ASSET_DIR, "quero_quero.glb"))


def build_sucuri():
    reset_scene()
    green = mat("SucuriGreen", (0.18, 0.42, 0.16), 0.5)
    dark = mat("SucuriDark", (0.10, 0.24, 0.10), 0.52)
    belly = mat("SucuriBelly", (0.72, 0.70, 0.38), 0.5)
    eye = mat("SucuriEye", (0.08, 0.08, 0.06), 0.3)
    # corpo alongado atravessando a faixa
    segs = []
    for i, x in enumerate((-0.85, -0.50, -0.15, 0.20, 0.55, 0.85)):
        z = 0.16 + 0.04 * math.sin(i * 0.9)
        y = 0.06 * math.sin(i * 1.1)
        sc = (0.22, 0.16, 0.13) if i not in (0, 5) else (0.18, 0.14, 0.11)
        segs.append(uv_sphere(f"Seg{i}", green if i % 2 == 0 else dark, (x, y, z), sc))
    head = uv_sphere("Head", green, (0.98, -0.02, 0.20), (0.16, 0.18, 0.12))
    belly_m = uv_sphere("Belly", belly, (0.1, -0.02, 0.08), (0.70, 0.10, 0.05))
    uv_sphere("Eye_L", eye, (1.05, -0.10, 0.26), (0.03, 0.03, 0.03), 8, 6)
    uv_sphere("Eye_R", eye, (1.05, 0.08, 0.26), (0.03, 0.03, 0.03), 8, 6)
    for o in bpy.data.objects:
        if o.type == "MESH":
            shade_smooth(o)
    save_blend("sucuri")
    export_glb(os.path.join(ASSET_DIR, "sucuri.glb"))


def build_arvore_cerrado():
    reset_scene()
    trunk = mat("CerTrunk", (0.42, 0.28, 0.14), 0.7)
    leaf1 = mat("CerLeaf1", (0.42, 0.52, 0.18), 0.65)
    leaf2 = mat("CerLeaf2", (0.55, 0.58, 0.20), 0.65)
    cylinder("Trunk", trunk, (0, 0, 1.15), (0.16, 0.16, 2.3), verts=8)
    cylinder("BranchL", trunk, (-0.45, 0.1, 2.0), (0.07, 0.07, 0.9), (0, math.radians(55), 0), verts=7)
    cylinder("BranchR", trunk, (0.40, -0.12, 2.15), (0.07, 0.07, 0.85), (0, math.radians(-50), 0), verts=7)
    ico("Canopy1", leaf1, (0.0, 0.0, 2.7), (1.15, 1.05, 0.7), 1)
    ico("Canopy2", leaf2, (-0.7, 0.2, 2.45), (0.7, 0.65, 0.5), 1)
    ico("Canopy3", leaf2, (0.65, -0.15, 2.55), (0.72, 0.62, 0.48), 1)
    save_blend("arvore_cerrado")
    export_glb(os.path.join(ASSET_DIR, "arvore_cerrado.glb"))


def build_cupinzeiro():
    reset_scene()
    mud = mat("CupimMud", (0.62, 0.38, 0.18), 0.75)
    mud2 = mat("CupimMud2", (0.50, 0.30, 0.14), 0.75)
    cone("Mound", mud, (0, 0, 0.7), (0.55, 0.55, 1.4), verts=8)
    ico("Cap", mud2, (0.08, -0.05, 1.25), (0.32, 0.30, 0.22), 1)
    save_blend("cupinzeiro")
    export_glb(os.path.join(ASSET_DIR, "cupinzeiro.glb"))


def build_capim():
    reset_scene()
    g1 = mat("Capim1", (0.78, 0.64, 0.22), 0.7)
    g2 = mat("Capim2", (0.62, 0.52, 0.16), 0.7)
    for i, (x, y, h, c) in enumerate((
        (0.0, 0.0, 1.1, g1), (0.18, 0.1, 0.9, g2), (-0.16, 0.08, 1.0, g1),
        (0.08, -0.16, 0.85, g2), (-0.1, -0.12, 0.95, g1),
    )):
        cylinder(f"Blade{i}", c, (x, y, h * 0.5), (0.035, 0.035, h), (0.12 * (i - 2), 0.08 * i, 0), verts=6)
        cone(f"Seed{i}", g1, (x, y, h + 0.08), (0.05, 0.05, 0.16), verts=6)
    save_blend("capim_dourado")
    export_glb(os.path.join(ASSET_DIR, "capim_dourado.glb"))


def build_morro_chapada():
    reset_scene()
    rock = mat("ChaRock", (0.72, 0.32, 0.18), 0.7)
    rock2 = mat("ChaRock2", (0.58, 0.24, 0.14), 0.72)
    top = mat("ChaTop", (0.38, 0.50, 0.22), 0.65)
    cube("Base", rock, (0, 0, 1.3), (3.4, 2.6, 2.6))
    cube("Mid", rock2, (0.2, -0.1, 2.7), (2.6, 2.0, 0.7))
    cube("Topo", top, (0.1, 0.0, 3.15), (2.4, 1.8, 0.22))
    save_blend("morro_chapada")
    export_glb(os.path.join(ASSET_DIR, "morro_chapada.glb"))


def build_buriti():
    reset_scene()
    trunk = mat("BurTrunk", (0.48, 0.32, 0.16), 0.7)
    leaf = mat("BurLeaf", (0.18, 0.55, 0.22), 0.6)
    leaf2 = mat("BurLeaf2", (0.28, 0.66, 0.24), 0.6)
    cylinder("Trunk", trunk, (0, 0, 1.8), (0.14, 0.14, 3.6), verts=8)
    for i in range(7):
        ang = i * (math.tau / 7)
        x = math.cos(ang) * 0.7
        y = math.sin(ang) * 0.7
        frond = cube(f"Frond{i}", leaf if i % 2 == 0 else leaf2, (x, y, 3.7), (1.3, 0.18, 0.06), (0.4, 0, ang))
    ico("Crown", leaf, (0, 0, 3.75), (0.35, 0.35, 0.22), 1)
    save_blend("buriti")
    export_glb(os.path.join(ASSET_DIR, "buriti.glb"))


def build_fervedouro():
    reset_scene()
    sand = mat("FervSand", (0.90, 0.78, 0.42), 0.7)
    water = mat("FervWater", (0.12, 0.72, 0.78), 0.15, emission=(0.10, 0.55, 0.62), emission_strength=0.35)
    rim = mat("FervRim", (0.82, 0.70, 0.38), 0.65)
    cylinder("Pool", water, (0, 0, 0.08), (1.3, 1.3, 0.12), verts=16)
    cylinder("Rim", rim, (0, 0, 0.04), (1.55, 1.55, 0.10), verts=16)
    ico("DuneA", sand, (1.4, 0.6, 0.25), (0.8, 0.7, 0.28), 1)
    ico("DuneB", sand, (-1.2, -0.5, 0.22), (0.7, 0.6, 0.24), 1)
    save_blend("fervedouro")
    export_glb(os.path.join(ASSET_DIR, "fervedouro.glb"))


def build_pista(name: str, road, curb, dash, near, far, extra=None):
    reset_scene()
    m_road = mat(f"Path_{name}", road, 0.7)
    m_curb = mat(f"Curb_{name}", curb, 0.65)
    m_dash = mat(f"Dash_{name}", dash, 0.55)
    m_near = mat(f"Near_{name}", near, 0.75)
    m_far = mat(f"Far_{name}", far, 0.8)
    cube("Road", m_road, (0, 0, -0.20), (7.1, 10.0, 0.40))
    cube("Curb_-3.55", m_curb, (-3.55, 0, -0.18), (0.28, 10.0, 0.36))
    cube("Curb_3.55", m_curb, (3.55, 0, -0.18), (0.28, 10.0, 0.36))
    for x in (-1.1, 1.1):
        for y in (-3.3, 0.0, 3.3):
            cube(f"Dash_{x}_{y}", m_dash, (x, y, 0.01), (0.12, 1.4, 0.02))
    cube("Near_L", m_near, (-10.7, 0, -0.22), (14.0, 10.0, 0.30))
    cube("Near_R", m_near, (10.7, 0, -0.22), (14.0, 10.0, 0.30))
    cube("Far_L", m_far, (-25.0, 0, -0.15), (16.0, 10.0, 0.20))
    cube("Far_R", m_far, (25.0, 0, -0.15), (16.0, 10.0, 0.20))
    if extra:
        extra()
    save_blend(name)
    export_glb(os.path.join(ASSET_DIR, f"{name}.glb"))


def build_all(animals_only: bool = False):
    os.makedirs(ASSET_DIR, exist_ok=True)
    os.makedirs(BLEND_DIR, exist_ok=True)
    build_arara_juba()
    build_quati()
    build_ema()
    if animals_only:
        print("ANIMALS REBUILT")
        return
    build_quero_quero()
    build_sucuri()
    build_arvore_cerrado()
    build_cupinzeiro()
    build_capim()
    build_morro_chapada()
    build_buriti()
    build_fervedouro()
    build_pista(
        "pista_cerrado",
        road=(0.62, 0.46, 0.24),
        curb=(0.50, 0.38, 0.16),
        dash=(0.90, 0.82, 0.48),
        near=(0.70, 0.58, 0.22),
        far=(0.52, 0.46, 0.18),
    )
    build_pista(
        "pista_chapada",
        road=(0.58, 0.34, 0.22),
        curb=(0.62, 0.28, 0.16),
        dash=(0.92, 0.78, 0.55),
        near=(0.66, 0.36, 0.20),
        far=(0.48, 0.26, 0.16),
    )
    def jalapao_extra():
        water = mat("JalaWater", (0.10, 0.70, 0.74), 0.2)
        cube("Spring_L", water, (-8.4, 0, -0.08), (2.2, 3.4, 0.06))
        cube("Spring_R", water, (8.6, 1.2, -0.08), (1.8, 2.8, 0.06))
    build_pista(
        "pista_jalapao",
        road=(0.86, 0.70, 0.36),
        curb=(0.78, 0.58, 0.24),
        dash=(0.98, 0.92, 0.70),
        near=(0.90, 0.76, 0.40),
        far=(0.18, 0.62, 0.66),
        extra=jalapao_extra,
    )
    print("ALL ASSETS BUILT")


if __name__ == "__main__":
    import sys
    build_all(animals_only="--animals-only" in sys.argv)
