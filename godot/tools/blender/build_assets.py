#!/usr/bin/env python3
"""Refaz os assets 3D das fases e animais novos do CapiRun.

Uso:
  blender --background --python godot/tools/blender/build_assets.py
"""
from __future__ import annotations

import math
import os
import sys

import bpy
from mathutils import Euler, Vector

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
ASSET_DIR = os.path.join(ROOT, "assets")
BLEND_DIR = os.path.join(os.path.dirname(__file__), "blend")


def reset_scene() -> None:
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    sc.render.fps = 30
    sc.frame_start = 1
    sc.frame_end = 48


def mat(name, color, roughness=0.55, emission=None, emission_strength=0.0):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    bsdf = next(n for n in m.node_tree.nodes if n.type == "BSDF_PRINCIPLED")
    bsdf.inputs["Base Color"].default_value = (*color[:3], 1.0)
    bsdf.inputs["Roughness"].default_value = roughness
    if emission is not None:
        bsdf.inputs["Emission Color"].default_value = (*emission[:3], 1.0)
        bsdf.inputs["Emission Strength"].default_value = emission_strength
    m.diffuse_color = (*color[:3], 1.0)
    return m


def link(obj):
    bpy.context.collection.objects.link(obj)
    return obj


def apply_trs(obj):
    bpy.context.view_layer.objects.active = obj
    obj.select_set(True)
    bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
    obj.select_set(False)


def mesh_op(name, op, material, loc=(0, 0, 0), scale=(1, 1, 1), rot=(0, 0, 0)):
    op()
    obj = bpy.context.active_object
    obj.name = name
    obj.location = loc
    obj.scale = scale
    obj.rotation_euler = rot
    if material is not None:
        obj.data.materials.append(material)
    apply_trs(obj)
    return obj


def uv(name, material, loc, scale, seg=16, rings=10):
    return mesh_op(name, lambda: bpy.ops.mesh.primitive_uv_sphere_add(segments=seg, ring_count=rings, radius=1.0), material, loc, scale)


def ico(name, material, loc, scale, subdiv=2):
    return mesh_op(name, lambda: bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=subdiv, radius=1.0), material, loc, scale)


def cube(name, material, loc, scale, rot=(0, 0, 0)):
    return mesh_op(name, lambda: bpy.ops.mesh.primitive_cube_add(size=1.0), material, loc, scale, rot)


def cyl(name, material, loc, scale, rot=(0, 0, 0), verts=12):
    return mesh_op(name, lambda: bpy.ops.mesh.primitive_cylinder_add(vertices=verts, radius=1.0, depth=1.0), material, loc, scale, rot)


def cone(name, material, loc, scale, rot=(0, 0, 0), verts=10):
    return mesh_op(name, lambda: bpy.ops.mesh.primitive_cone_add(vertices=verts, radius1=1.0, radius2=0.02, depth=1.0), material, loc, scale, rot)


def smooth(obj):
    for p in obj.data.polygons:
        p.use_smooth = True


def make_armature(name, bones):
    data = bpy.data.armatures.new(name)
    arm = bpy.data.objects.new(name, data)
    link(arm)
    bpy.context.view_layer.objects.active = arm
    bpy.ops.object.mode_set(mode="EDIT")
    created = {}
    for bname, head, tail, parent in bones:
        eb = data.edit_bones.new(bname)
        eb.head = Vector(head)
        eb.tail = Vector(tail)
        created[bname] = eb
        if parent:
            eb.parent = created[parent]
    bpy.ops.object.mode_set(mode="OBJECT")
    return arm


def parent_bone(obj, arm, bone):
    mw = obj.matrix_world.copy()
    obj.parent = arm
    obj.parent_type = "BONE"
    obj.parent_bone = bone
    obj.matrix_world = mw


def ensure_action(arm, name):
    if arm.animation_data is None:
        arm.animation_data_create()
    act = bpy.data.actions.new(name)
    arm.animation_data.action = act
    return act


def key_bone(arm, bone, frame, loc=None, rot=None, scale=None):
    pb = arm.pose.bones[bone]
    pb.rotation_mode = "XYZ"
    bpy.context.scene.frame_set(frame)
    if loc is not None:
        pb.location = loc
        pb.keyframe_insert("location", frame=frame)
    if rot is not None:
        pb.rotation_euler = Euler(rot)
        pb.keyframe_insert("rotation_euler", frame=frame)
    if scale is not None:
        pb.scale = scale
        pb.keyframe_insert("scale", frame=frame)


def stash(arm, name):
    act = bpy.data.actions[name]
    track = arm.animation_data.nla_tracks.new()
    track.name = name
    track.strips.new(name, int(act.frame_range[0]), act)
    arm.animation_data.action = None


def animate_runner(arm, bird=False):
    bones = {b.name for b in arm.pose.bones}
    has = lambda n: n in bones

    ensure_action(arm, "Idle")
    for f, bob, nod in ((1, 0.0, 0.0), (16, 0.025, 0.06), (32, 0.0, 0.0)):
        key_bone(arm, "Body", f, loc=(0, 0, bob))
        if has("Head"):
            key_bone(arm, "Head", f, rot=(nod, 0, 0.03 * math.sin(f)))
        if has("WingL"):
            key_bone(arm, "WingL", f, rot=(0.05, 0, 0.18))
            key_bone(arm, "WingR", f, rot=(0.05, 0, -0.18))
        if has("Tail"):
            key_bone(arm, "Tail", f, rot=(0.08 * math.sin(f * 0.2), 0, 0.1 * math.sin(f * 0.15)))
    stash(arm, "Idle")

    ensure_action(arm, "Run")
    for i, f in enumerate((1, 5, 9, 13, 17)):
        swing = 0.62 if i % 2 == 0 else -0.62
        bob = 0.045 if i % 2 == 0 else 0.0
        key_bone(arm, "Body", f, loc=(0, 0, bob), rot=(0.10, 0, 0.05 * swing))
        if has("Head"):
            key_bone(arm, "Head", f, rot=(-0.08, 0, 0))
        if has("LegFL"):
            key_bone(arm, "LegFL", f, rot=(swing, 0, 0))
            key_bone(arm, "LegFR", f, rot=(-swing, 0, 0))
            key_bone(arm, "LegBL", f, rot=(-swing * 0.9, 0, 0))
            key_bone(arm, "LegBR", f, rot=(swing * 0.9, 0, 0))
        if has("LegL"):
            key_bone(arm, "LegL", f, rot=(swing * 0.85, 0, 0))
            key_bone(arm, "LegR", f, rot=(-swing * 0.85, 0, 0))
        if has("WingL"):
            flap = 0.55 if i % 2 == 0 else 0.12
            key_bone(arm, "WingL", f, rot=(0.08, 0, flap))
            key_bone(arm, "WingR", f, rot=(0.08, 0, -flap))
        if has("Tail"):
            key_bone(arm, "Tail", f, rot=(0.12, 0, 0.22 * swing))
    stash(arm, "Run")

    ensure_action(arm, "Jump")
    key_bone(arm, "Body", 1, loc=(0, 0, 0), rot=(0.18, 0, 0), scale=(1.06, 1.06, 0.90))
    key_bone(arm, "Body", 8, loc=(0, 0, 0.10), rot=(-0.16, 0, 0), scale=(0.94, 0.94, 1.12))
    key_bone(arm, "Body", 16, loc=(0, 0, 0.02), rot=(0.04, 0, 0), scale=(1, 1, 1))
    if has("LegL"):
        for f, r in ((1, 0.4), (8, -0.7), (16, 0.1)):
            key_bone(arm, "LegL", f, rot=(r, 0, 0))
            key_bone(arm, "LegR", f, rot=(r, 0, 0))
    if has("LegFL"):
        for f, r in ((1, 0.45), (8, -0.55), (16, 0.08)):
            key_bone(arm, "LegFL", f, rot=(r, 0, 0))
            key_bone(arm, "LegFR", f, rot=(r, 0, 0))
            key_bone(arm, "LegBL", f, rot=(-r, 0, 0))
            key_bone(arm, "LegBR", f, rot=(-r, 0, 0))
    if has("WingL"):
        key_bone(arm, "WingL", 8, rot=(0, 0, 0.85))
        key_bone(arm, "WingR", 8, rot=(0, 0, -0.85))
        key_bone(arm, "WingL", 16, rot=(0, 0, 0.2))
        key_bone(arm, "WingR", 16, rot=(0, 0, -0.2))
    stash(arm, "Jump")

    ensure_action(arm, "Slide")
    key_bone(arm, "Body", 1, loc=(0, 0.05, -0.10), rot=(0.58, 0, 0), scale=(1.10, 1.16, 0.74))
    key_bone(arm, "Body", 18, loc=(0, 0.05, -0.12), rot=(0.64, 0, 0), scale=(1.12, 1.18, 0.70))
    if has("Head"):
        key_bone(arm, "Head", 1, rot=(-0.32, 0, 0))
        key_bone(arm, "Head", 18, rot=(-0.32, 0, 0))
    if has("WingL"):
        key_bone(arm, "WingL", 1, rot=(0.15, 0, 0.7))
        key_bone(arm, "WingR", 1, rot=(0.15, 0, -0.7))
    stash(arm, "Slide")

    ensure_action(arm, "Celebrate")
    for i, f in enumerate((1, 8, 16, 24, 32)):
        hop = 0.11 if i % 2 else 0.0
        yaw = 0.22 if i % 2 else -0.22
        key_bone(arm, "Body", f, loc=(0, 0, hop), rot=(-0.08, 0, yaw))
        if has("Head"):
            key_bone(arm, "Head", f, rot=(-0.22, 0, -yaw))
        if has("WingL"):
            key_bone(arm, "WingL", f, rot=(0, 0, 1.05 if i % 2 else 0.25))
            key_bone(arm, "WingR", f, rot=(0, 0, -1.05 if i % 2 else -0.25))
        if has("Tail"):
            key_bone(arm, "Tail", f, rot=(0.18, 0, yaw))
    stash(arm, "Celebrate")

    ensure_action(arm, "Fall")
    key_bone(arm, "Body", 1, rot=(0, 0, 0))
    key_bone(arm, "Body", 12, loc=(0, 0.04, -0.06), rot=(0.7, 0.15, 0.35))
    key_bone(arm, "Body", 22, loc=(0, 0.08, -0.16), rot=(1.25, 0.1, 0.6))
    if has("Head"):
        key_bone(arm, "Head", 22, rot=(0.35, 0, 0.25))
    if has("WingL"):
        key_bone(arm, "WingL", 22, rot=(0.3, 0, 1.15))
        key_bone(arm, "WingR", 22, rot=(-0.15, 0, -0.35))
    stash(arm, "Fall")


def export_glb(path, animated=False):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    kw = dict(filepath=path, export_format="GLB", export_apply=False, export_yup=True, export_materials="EXPORT")
    if animated:
        kw.update(export_animations=True, export_animation_mode="ACTIONS", export_nla_strips=True, export_force_sampling=True)
    else:
        kw.update(export_animations=False)
    bpy.ops.export_scene.gltf(**kw)
    print("exported", path)


def save_blend(name):
    os.makedirs(BLEND_DIR, exist_ok=True)
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(BLEND_DIR, name + ".blend"))


def finish_parts(parts):
    for obj, arm, bone in parts:
        smooth(obj)
        parent_bone(obj, arm, bone)


# ---------------------------------------------------------------------------
# Animals — facing +Y so the game camera sees their backs
# ---------------------------------------------------------------------------

def build_arara_juba():
    reset_scene()
    yel = mat("JubaBody", (1.0, 0.82, 0.06), 0.46)
    yel2 = mat("JubaShade", (0.96, 0.62, 0.05), 0.5)
    grn = mat("JubaGreen", (0.10, 0.58, 0.18), 0.48)
    grn2 = mat("JubaGreenDk", (0.06, 0.38, 0.12), 0.5)
    beak = mat("JubaBeak", (0.18, 0.14, 0.10), 0.38)
    beak2 = mat("JubaBeakLo", (0.32, 0.24, 0.16), 0.4)
    eye = mat("JubaEye", (0.05, 0.04, 0.04), 0.28)
    iris = mat("JubaIris", (0.72, 0.28, 0.06), 0.3)
    hl = mat("JubaHL", (1, 1, 1), 0.18)
    ring = mat("JubaRing", (0.98, 0.94, 0.86), 0.42)
    feet = mat("JubaFeet", (0.28, 0.22, 0.16), 0.48)

    arm = make_armature("JubaArmature", [
        ("Body", (0, 0.02, 0.46), (0, 0.02, 0.72), None),
        ("Head", (0, 0.22, 0.78), (0, 0.22, 1.04), "Body"),
        ("WingL", (-0.22, 0.02, 0.56), (-0.58, 0.02, 0.48), "Body"),
        ("WingR", (0.22, 0.02, 0.56), (0.58, 0.02, 0.48), "Body"),
        ("LegL", (-0.10, 0.02, 0.28), (-0.10, 0.02, 0.0), "Body"),
        ("LegR", (0.10, 0.02, 0.28), (0.10, 0.02, 0.0), "Body"),
        ("Tail", (0, -0.18, 0.40), (0, -0.78, 0.22), "Body"),
    ])

    parts = []
    def add(obj, bone):
        parts.append((obj, arm, bone))

    add(uv("BodyMesh", yel, (0, 0.02, 0.50), (0.26, 0.38, 0.24), 18, 12), "Body")
    add(uv("Breast", yel2, (0, 0.16, 0.42), (0.18, 0.16, 0.14), 14, 10), "Body")
    add(uv("HeadMesh", yel, (0, 0.28, 0.84), (0.20, 0.22, 0.20), 18, 12), "Head")
    add(uv("CheekL", yel2, (-0.12, 0.34, 0.78), (0.08, 0.07, 0.07), 12, 8), "Head")
    add(uv("CheekR", yel2, (0.12, 0.34, 0.78), (0.08, 0.07, 0.07), 12, 8), "Head")
    add(uv("RingL", ring, (-0.13, 0.40, 0.86), (0.07, 0.035, 0.07), 12, 8), "Head")
    add(uv("RingR", ring, (0.13, 0.40, 0.86), (0.07, 0.035, 0.07), 12, 8), "Head")
    add(uv("IrisL", iris, (-0.145, 0.43, 0.865), (0.038, 0.02, 0.038), 10, 8), "Head")
    add(uv("IrisR", iris, (0.145, 0.43, 0.865), (0.038, 0.02, 0.038), 10, 8), "Head")
    add(uv("EyeL", eye, (-0.15, 0.445, 0.865), (0.022, 0.016, 0.022), 8, 6), "Head")
    add(uv("EyeR", eye, (0.15, 0.445, 0.865), (0.022, 0.016, 0.022), 8, 6), "Head")
    add(uv("HLL", hl, (-0.158, 0.455, 0.878), (0.01, 0.008, 0.01), 8, 6), "Head")
    add(uv("HLR", hl, (0.142, 0.455, 0.878), (0.01, 0.008, 0.01), 8, 6), "Head")
    add(cone("BeakUpper", beak, (0, 0.52, 0.82), (0.07, 0.07, 0.18), (math.radians(78), 0, 0), 10), "Head")
    add(cone("BeakHook", beak, (0, 0.58, 0.74), (0.045, 0.045, 0.10), (math.radians(150), 0, 0), 8), "Head")
    add(uv("BeakLower", beak2, (0, 0.46, 0.76), (0.05, 0.07, 0.035), 10, 8), "Head")
    add(uv("Cere", yel2, (0, 0.40, 0.84), (0.08, 0.05, 0.05), 10, 8), "Head")

    for side, bone, sx in (("L", "WingL", -1), ("R", "WingR", 1)):
        add(uv(f"Wing{side}", yel, (sx * 0.30, -0.02, 0.52), (0.07, 0.30, 0.14), 12, 8), bone)
        add(uv(f"Covert{side}", yel2, (sx * 0.34, -0.10, 0.48), (0.055, 0.20, 0.09), 10, 8), bone)
        for i, yy in enumerate((-0.16, -0.26, -0.36)):
            add(uv(f"Primary{side}{i}", grn if i < 2 else grn2, (sx * (0.36 + i * 0.015), yy, 0.44), (0.03, 0.14, 0.045), 8, 6), bone)

    add(uv("Rump", yel2, (0, -0.28, 0.40), (0.16, 0.14, 0.12), 12, 8), "Tail")
    for i, x in enumerate((-0.09, -0.03, 0.03, 0.09)):
        add(uv(f"TailFeather{i}", yel, (x, -0.58, 0.32), (0.035, 0.34, 0.028), 8, 6), "Tail")
        add(uv(f"TailTip{i}", grn, (x, -0.90, 0.26), (0.03, 0.12, 0.024), 8, 6), "Tail")

    for side, bone, sx in (("L", "LegL", -1), ("R", "LegR", 1)):
        add(cyl(f"Leg{side}", feet, (sx * 0.10, 0.02, 0.14), (0.028, 0.028, 0.24), verts=8), bone)
        add(uv(f"Foot{side}", feet, (sx * 0.10, 0.08, 0.025), (0.05, 0.09, 0.02), 8, 6), bone)
        add(cube(f"Toe{side}", feet, (sx * 0.10, 0.14, 0.02), (0.018, 0.06, 0.012)), bone)

    finish_parts(parts)
    animate_runner(arm, bird=True)
    save_blend("arara_juba")
    export_glb(os.path.join(ASSET_DIR, "arara_juba.glb"), True)


def build_quati():
    reset_scene()
    fur = mat("QuatiFur", (0.58, 0.34, 0.16), 0.58)
    dark = mat("QuatiDark", (0.28, 0.16, 0.08), 0.6)
    belly = mat("QuatiBelly", (0.80, 0.62, 0.38), 0.55)
    nose = mat("QuatiNose", (0.08, 0.05, 0.04), 0.32)
    eye = mat("QuatiEye", (0.04, 0.04, 0.05), 0.28)
    hl = mat("QuatiHL", (1, 1, 1), 0.18)
    ring_a = mat("QuatiRingA", (0.22, 0.12, 0.06), 0.55)
    ring_b = mat("QuatiRingB", (0.78, 0.58, 0.32), 0.55)

    arm = make_armature("QuatiArmature", [
        ("Body", (0, 0.02, 0.38), (0, 0.02, 0.62), None),
        ("Head", (0, 0.30, 0.52), (0, 0.30, 0.78), "Body"),
        ("LegFL", (-0.14, 0.18, 0.26), (-0.14, 0.18, 0.0), "Body"),
        ("LegFR", (0.14, 0.18, 0.26), (0.14, 0.18, 0.0), "Body"),
        ("LegBL", (-0.14, -0.20, 0.26), (-0.14, -0.20, 0.0), "Body"),
        ("LegBR", (0.14, -0.20, 0.26), (0.14, -0.20, 0.0), "Body"),
        ("Tail", (0, -0.34, 0.46), (0, -0.70, 0.92), "Body"),
    ])
    parts = []
    def add(o, b):
        parts.append((o, arm, b))

    add(uv("BodyMesh", fur, (0, -0.02, 0.40), (0.22, 0.46, 0.20), 16, 12), "Body")
    add(uv("Belly", belly, (0, 0.04, 0.30), (0.16, 0.28, 0.12), 12, 8), "Body")
    add(uv("HeadMesh", fur, (0, 0.36, 0.58), (0.18, 0.18, 0.16), 16, 10), "Head")
    add(uv("Snout", dark, (0, 0.58, 0.50), (0.07, 0.20, 0.065), 12, 8), "Head")
    add(uv("Nose", nose, (0, 0.76, 0.50), (0.04, 0.035, 0.032), 10, 8), "Head")
    add(uv("EarL", dark, (-0.12, 0.30, 0.74), (0.055, 0.04, 0.07), 10, 8), "Head")
    add(uv("EarR", dark, (0.12, 0.30, 0.74), (0.055, 0.04, 0.07), 10, 8), "Head")
    add(uv("MaskL", dark, (-0.09, 0.48, 0.60), (0.06, 0.05, 0.045), 10, 8), "Head")
    add(uv("MaskR", dark, (0.09, 0.48, 0.60), (0.06, 0.05, 0.045), 10, 8), "Head")
    add(uv("EyeL", eye, (-0.09, 0.50, 0.62), (0.028, 0.02, 0.028), 8, 6), "Head")
    add(uv("EyeR", eye, (0.09, 0.50, 0.62), (0.028, 0.02, 0.028), 8, 6), "Head")
    add(uv("HLL", hl, (-0.098, 0.512, 0.632), (0.01, 0.008, 0.01), 6, 4), "Head")
    add(uv("HLR", hl, (0.082, 0.512, 0.632), (0.01, 0.008, 0.01), 6, 4), "Head")
    for name, loc, bone in (
        ("LegFL", (-0.14, 0.18, 0.14), "LegFL"),
        ("LegFR", (0.14, 0.18, 0.14), "LegFR"),
        ("LegBL", (-0.14, -0.20, 0.14), "LegBL"),
        ("LegBR", (0.14, -0.20, 0.14), "LegBR"),
    ):
        add(cyl(name, dark, loc, (0.05, 0.05, 0.26), verts=8), bone)
        add(uv(name + "Paw", dark, (loc[0], loc[1] + 0.03, 0.03), (0.055, 0.07, 0.025), 8, 6), bone)
    for i in range(7):
        t = i / 6
        y = -0.40 - t * 0.42
        z = 0.50 + t * 0.42
        add(uv(f"Tail{i}", ring_a if i % 2 == 0 else ring_b, (0, y, z), (0.07 - t * 0.02, 0.08, 0.07 - t * 0.015), 10, 8), "Tail")
    finish_parts(parts)
    animate_runner(arm, bird=False)
    save_blend("quati")
    export_glb(os.path.join(ASSET_DIR, "quati.glb"), True)


def build_ema():
    reset_scene()
    body = mat("EmaBody", (0.34, 0.28, 0.22), 0.62)
    dark = mat("EmaDark", (0.16, 0.13, 0.11), 0.6)
    neck = mat("EmaNeck", (0.48, 0.42, 0.34), 0.55)
    beak = mat("EmaBeak", (0.70, 0.56, 0.26), 0.4)
    eye = mat("EmaEye", (0.04, 0.04, 0.05), 0.28)
    hl = mat("EmaHL", (1, 1, 1), 0.18)
    leg = mat("EmaLeg", (0.52, 0.44, 0.28), 0.5)
    wing = mat("EmaWing", (0.32, 0.28, 0.24), 0.6)

    arm = make_armature("EmaArmature", [
        ("Body", (0, 0.02, 0.78), (0, 0.02, 1.05), None),
        ("Head", (0, 0.08, 1.32), (0, 0.08, 1.58), "Body"),
        ("WingL", (-0.26, 0.00, 0.86), (-0.50, 0.00, 0.76), "Body"),
        ("WingR", (0.26, 0.00, 0.86), (0.50, 0.00, 0.76), "Body"),
        ("LegL", (-0.11, 0.02, 0.62), (-0.11, 0.02, 0.0), "Body"),
        ("LegR", (0.11, 0.02, 0.62), (0.11, 0.02, 0.0), "Body"),
        ("Tail", (0, -0.28, 0.82), (0, -0.52, 0.74), "Body"),
    ])
    parts = []
    def add(o, b):
        parts.append((o, arm, b))

    add(uv("BodyMesh", body, (0, -0.02, 0.84), (0.26, 0.40, 0.26), 16, 12), "Body")
    add(uv("FluffA", dark, (0, -0.12, 0.74), (0.22, 0.24, 0.16), 12, 8), "Body")
    add(uv("FluffB", body, (-0.18, 0.00, 0.78), (0.11, 0.18, 0.13), 10, 8), "Body")
    add(uv("FluffC", body, (0.18, 0.00, 0.78), (0.11, 0.18, 0.13), 10, 8), "Body")
    add(uv("FluffD", dark, (0, 0.10, 0.92), (0.16, 0.14, 0.12), 10, 8), "Body")
    add(cyl("NeckLo", neck, (0, 0.08, 1.16), (0.065, 0.065, 0.34), verts=10), "Head")
    add(cyl("NeckHi", neck, (0, 0.12, 1.42), (0.05, 0.05, 0.26), verts=10), "Head")
    add(uv("HeadMesh", neck, (0, 0.16, 1.50), (0.10, 0.12, 0.10), 14, 10), "Head")
    add(cone("Beak", beak, (0, 0.30, 1.48), (0.035, 0.035, 0.12), (math.radians(80), 0, 0), 8), "Head")
    add(uv("EyeL", eye, (-0.07, 0.24, 1.52), (0.022, 0.016, 0.022), 8, 6), "Head")
    add(uv("EyeR", eye, (0.07, 0.24, 1.52), (0.022, 0.016, 0.022), 8, 6), "Head")
    add(uv("HLL", hl, (-0.076, 0.25, 1.53), (0.008, 0.006, 0.008), 6, 4), "Head")
    add(uv("HLR", hl, (0.064, 0.25, 1.53), (0.008, 0.006, 0.008), 6, 4), "Head")
    for side, bone, sx in (("L", "WingL", -1), ("R", "WingR", 1)):
        add(uv(f"Wing{side}", wing, (sx * 0.32, -0.02, 0.84), (0.08, 0.24, 0.16), 12, 8), bone)
        add(uv(f"WingTip{side}", dark, (sx * 0.36, -0.16, 0.76), (0.06, 0.12, 0.08), 10, 6), bone)
    add(uv("Tail", dark, (0, -0.38, 0.82), (0.14, 0.16, 0.12), 12, 8), "Tail")
    for side, bone, sx in (("L", "LegL", -1), ("R", "LegR", 1)):
        add(cyl(f"Thigh{side}", leg, (sx * 0.11, 0.02, 0.48), (0.045, 0.045, 0.28), verts=8), bone)
        add(cyl(f"Shin{side}", leg, (sx * 0.11, 0.04, 0.20), (0.032, 0.032, 0.32), verts=8), bone)
        add(uv(f"Foot{side}", leg, (sx * 0.11, 0.10, 0.025), (0.05, 0.11, 0.02), 8, 6), bone)
        add(cube(f"Toe{side}", leg, (sx * 0.11, 0.18, 0.02), (0.02, 0.07, 0.012)), bone)
    finish_parts(parts)
    animate_runner(arm, bird=True)
    save_blend("ema")
    export_glb(os.path.join(ASSET_DIR, "ema.glb"), True)


def build_quero_quero():
    reset_scene()
    white = mat("QQWhite", (0.95, 0.95, 0.93), 0.5)
    black = mat("QQBlack", (0.07, 0.07, 0.09), 0.45)
    gray = mat("QQGray", (0.52, 0.54, 0.56), 0.5)
    red = mat("QQRed", (0.86, 0.14, 0.10), 0.4)
    eye = mat("QQEye", (0.04, 0.04, 0.05), 0.3)
    uv("Body", white, (0, 0, 0.26), (0.14, 0.20, 0.13))
    uv("Back", gray, (0, -0.02, 0.32), (0.12, 0.16, 0.07))
    uv("Chest", black, (0, 0.10, 0.22), (0.11, 0.09, 0.09))
    uv("Head", gray, (0, 0.18, 0.40), (0.10, 0.11, 0.10))
    cone("Crest", black, (0, 0.12, 0.54), (0.025, 0.025, 0.12), (math.radians(18), 0, 0))
    cone("Beak", red, (0, 0.32, 0.38), (0.025, 0.025, 0.10), (math.radians(80), 0, 0))
    uv("WingL", gray, (-0.16, -0.02, 0.28), (0.05, 0.16, 0.07))
    uv("WingR", gray, (0.16, -0.02, 0.28), (0.05, 0.16, 0.07))
    uv("EyeL", eye, (-0.06, 0.26, 0.42), (0.022, 0.016, 0.022), 8, 6)
    uv("EyeR", eye, (0.06, 0.26, 0.42), (0.022, 0.016, 0.022), 8, 6)
    for o in bpy.data.objects:
        if o.type == "MESH":
            smooth(o)
    save_blend("quero_quero")
    export_glb(os.path.join(ASSET_DIR, "quero_quero.glb"))


def build_sucuri():
    reset_scene()
    green = mat("SucuriGreen", (0.16, 0.40, 0.14), 0.48)
    dark = mat("SucuriDark", (0.08, 0.22, 0.08), 0.5)
    belly = mat("SucuriBelly", (0.70, 0.68, 0.36), 0.5)
    eye = mat("SucuriEye", (0.08, 0.08, 0.05), 0.3)
    for i, x in enumerate((-0.9, -0.55, -0.2, 0.15, 0.5, 0.82)):
        uv(f"Seg{i}", green if i % 2 == 0 else dark, (x, 0.05 * math.sin(i), 0.14 + 0.03 * math.sin(i)), (0.20, 0.15, 0.12))
    uv("Head", green, (1.02, 0.0, 0.18), (0.16, 0.18, 0.11))
    uv("Belly", belly, (0.05, 0.0, 0.06), (0.72, 0.09, 0.04))
    uv("EyeL", eye, (1.10, 0.08, 0.24), (0.025, 0.02, 0.025), 8, 6)
    uv("EyeR", eye, (1.10, -0.08, 0.24), (0.025, 0.02, 0.025), 8, 6)
    for o in bpy.data.objects:
        if o.type == "MESH":
            smooth(o)
    save_blend("sucuri")
    export_glb(os.path.join(ASSET_DIR, "sucuri.glb"))


# ---------------------------------------------------------------------------
# Scenery
# ---------------------------------------------------------------------------

def build_arvore_cerrado():
    reset_scene()
    trunk = mat("CerTrunk", (0.38, 0.24, 0.12), 0.72)
    leaf = mat("CerLeaf", (0.40, 0.50, 0.16), 0.64)
    leaf2 = mat("CerLeaf2", (0.52, 0.56, 0.18), 0.64)
    cyl("Trunk", trunk, (0.04, 0.0, 1.05), (0.14, 0.16, 2.1), (0.08, 0.12, 0.05), 8)
    cyl("BranchA", trunk, (-0.42, 0.08, 1.85), (0.06, 0.06, 0.95), (0.2, 0.9, 0.1), 7)
    cyl("BranchB", trunk, (0.38, -0.10, 2.05), (0.055, 0.055, 0.85), (-0.15, -0.85, 0.0), 7)
    cyl("BranchC", trunk, (0.05, 0.28, 2.25), (0.045, 0.045, 0.6), (0.7, 0.1, 0.0), 6)
    ico("CanopyA", leaf, (-0.55, 0.12, 2.35), (0.72, 0.62, 0.42), 1)
    ico("CanopyB", leaf2, (0.50, -0.16, 2.50), (0.68, 0.58, 0.40), 1)
    ico("CanopyC", leaf, (0.02, 0.22, 2.72), (0.55, 0.50, 0.36), 1)
    ico("CanopyD", leaf2, (-0.10, -0.28, 2.20), (0.48, 0.42, 0.30), 1)
    save_blend("arvore_cerrado")
    export_glb(os.path.join(ASSET_DIR, "arvore_cerrado.glb"))


def build_ipe(name, blossom, blossom2):
    reset_scene()
    trunk = mat(name + "Trunk", (0.36, 0.22, 0.12), 0.7)
    fl = mat(name + "Fl", blossom, 0.5)
    fl2 = mat(name + "Fl2", blossom2, 0.5)
    cyl("Trunk", trunk, (0, 0, 1.35), (0.13, 0.13, 2.7), verts=8)
    cyl("BrL", trunk, (-0.35, 0.05, 2.3), (0.05, 0.05, 0.8), (0.1, 0.8, 0), 6)
    cyl("BrR", trunk, (0.32, -0.08, 2.45), (0.05, 0.05, 0.75), (-0.1, -0.75, 0), 6)
    ico("BloomA", fl, (0, 0, 3.15), (1.15, 1.05, 0.72), 1)
    ico("BloomB", fl2, (-0.55, 0.15, 2.85), (0.62, 0.55, 0.42), 1)
    ico("BloomC", fl, (0.52, -0.12, 2.95), (0.60, 0.52, 0.40), 1)
    ico("BloomD", fl2, (0.05, 0.35, 3.35), (0.48, 0.42, 0.32), 1)
    save_blend(name)
    export_glb(os.path.join(ASSET_DIR, name + ".glb"))


def build_cupinzeiro():
    reset_scene()
    mud = mat("Cupim", (0.58, 0.34, 0.16), 0.78)
    mud2 = mat("Cupim2", (0.46, 0.26, 0.12), 0.78)
    cone("Mound", mud, (0, 0, 0.72), (0.48, 0.52, 1.45), verts=9)
    ico("Shoulder", mud2, (0.12, -0.06, 0.85), (0.28, 0.26, 0.22), 1)
    ico("Cap", mud, (-0.04, 0.05, 1.28), (0.26, 0.24, 0.18), 1)
    save_blend("cupinzeiro")
    export_glb(os.path.join(ASSET_DIR, "cupinzeiro.glb"))


def build_capim():
    reset_scene()
    g1 = mat("Capim1", (0.76, 0.60, 0.18), 0.7)
    g2 = mat("Capim2", (0.58, 0.46, 0.14), 0.7)
    for i, (x, y, h) in enumerate(((0, 0, 1.15), (0.16, 0.1, 0.92), (-0.14, 0.08, 1.02), (0.08, -0.14, 0.86), (-0.08, -0.1, 0.98))):
        cyl(f"Blade{i}", g1 if i % 2 == 0 else g2, (x, y, h * 0.5), (0.028, 0.028, h), (0.1 * (i - 2), 0.06 * i, 0), 6)
        cone(f"Seed{i}", g1, (x, y, h + 0.08), (0.04, 0.04, 0.14), verts=6)
    save_blend("capim_dourado")
    export_glb(os.path.join(ASSET_DIR, "capim_dourado.glb"))


def build_morro_chapada():
    reset_scene()
    rock = mat("ChaRock", (0.68, 0.28, 0.14), 0.72)
    rock2 = mat("ChaRock2", (0.52, 0.20, 0.10), 0.74)
    rock3 = mat("ChaRock3", (0.78, 0.38, 0.18), 0.7)
    top = mat("ChaTop", (0.32, 0.46, 0.18), 0.66)
    cube("Base", rock, (0, 0, 1.5), (4.2, 3.0, 3.0))
    cube("Layer", rock2, (0.15, -0.1, 3.15), (3.5, 2.5, 0.45))
    cube("Cliff", rock3, (-0.2, 0.2, 2.2), (3.6, 2.6, 0.35))
    cube("Topo", top, (0.05, 0.0, 3.48), (3.2, 2.2, 0.18))
    cube("Butte", rock2, (1.6, 0.4, 0.7), (1.1, 0.9, 1.4))
    save_blend("morro_chapada")
    export_glb(os.path.join(ASSET_DIR, "morro_chapada.glb"))


def build_cachoeira_chapada():
    reset_scene()
    rock = mat("FallRock", (0.55, 0.24, 0.12), 0.7)
    water = mat("FallWater", (0.35, 0.72, 0.88), 0.18, emission=(0.25, 0.62, 0.82), emission_strength=0.25)
    foam = mat("FallFoam", (0.90, 0.96, 0.98), 0.3)
    cube("Cliff", rock, (0, 0.2, 2.4), (2.4, 1.2, 4.8))
    cube("Water", water, (0, -0.45, 2.2), (1.3, 0.12, 4.2))
    cube("Pool", water, (0, -1.1, 0.12), (2.0, 1.4, 0.16))
    ico("Foam", foam, (0, -0.9, 0.28), (0.7, 0.4, 0.16), 1)
    save_blend("cachoeira_chapada")
    export_glb(os.path.join(ASSET_DIR, "cachoeira_chapada.glb"))


def build_pedra_rolante():
    reset_scene()
    rock = mat("RollRock", (0.50, 0.28, 0.18), 0.7)
    rock2 = mat("RollRock2", (0.38, 0.20, 0.12), 0.72)
    ico("Rock", rock, (0, 0, 0.42), (0.48, 0.42, 0.40), 1)
    ico("Chip", rock2, (0.18, 0.1, 0.38), (0.22, 0.18, 0.16), 1)
    save_blend("pedra_rolante")
    export_glb(os.path.join(ASSET_DIR, "pedra_rolante.glb"))


def build_buriti():
    reset_scene()
    trunk = mat("BurTrunk", (0.46, 0.30, 0.14), 0.7)
    leaf = mat("BurLeaf", (0.16, 0.52, 0.20), 0.58)
    leaf2 = mat("BurLeaf2", (0.26, 0.64, 0.22), 0.58)
    cyl("Trunk", trunk, (0, 0, 2.0), (0.13, 0.13, 4.0), verts=8)
    for i in range(9):
        ang = i * (math.tau / 9)
        x = math.cos(ang) * 0.85
        y = math.sin(ang) * 0.85
        cube(f"Frond{i}", leaf if i % 2 == 0 else leaf2, (x, y, 4.05), (1.55, 0.16, 0.045), (0.55, 0, ang))
        cube(f"FrondB{i}", leaf2, (x * 0.7, y * 0.7, 4.25), (1.1, 0.12, 0.035), (0.25, 0, ang + 0.2))
    ico("Crown", leaf, (0, 0, 4.15), (0.32, 0.32, 0.20), 1)
    save_blend("buriti")
    export_glb(os.path.join(ASSET_DIR, "buriti.glb"))


def build_duna_jala():
    reset_scene()
    sand = mat("JalaSand", (0.90, 0.62, 0.28), 0.74)
    sand2 = mat("JalaSand2", (0.82, 0.50, 0.20), 0.76)
    ico("DuneA", sand, (0, 0, 0.55), (2.4, 1.6, 0.7), 2)
    ico("DuneB", sand2, (1.1, 0.4, 0.35), (1.3, 1.0, 0.42), 1)
    ico("DuneC", sand, (-1.0, -0.3, 0.28), (1.1, 0.9, 0.34), 1)
    save_blend("duna_jalapao")
    export_glb(os.path.join(ASSET_DIR, "duna_jalapao.glb"))


def build_fervedouro():
    reset_scene()
    sand = mat("FervSand", (0.88, 0.70, 0.36), 0.72)
    water = mat("FervWater", (0.08, 0.70, 0.74), 0.12, emission=(0.06, 0.48, 0.55), emission_strength=0.4)
    rim = mat("FervRim", (0.78, 0.62, 0.30), 0.66)
    deep = mat("FervDeep", (0.04, 0.42, 0.52), 0.16)
    cyl("Pool", water, (0, 0, 0.08), (1.45, 1.45, 0.10), verts=18)
    cyl("Deep", deep, (0, 0, 0.04), (0.85, 0.85, 0.08), verts=14)
    cyl("Rim", rim, (0, 0, 0.03), (1.75, 1.75, 0.08), verts=18)
    ico("BankA", sand, (1.6, 0.5, 0.22), (0.7, 0.55, 0.22), 1)
    ico("BankB", sand, (-1.4, -0.4, 0.18), (0.6, 0.5, 0.18), 1)
    save_blend("fervedouro")
    export_glb(os.path.join(ASSET_DIR, "fervedouro.glb"))


def build_tronco_ponte():
    reset_scene()
    wood = mat("LogWood", (0.42, 0.26, 0.12), 0.68)
    bark = mat("LogBark", (0.30, 0.18, 0.08), 0.72)
    cyl("Log", wood, (0, 0, 0.22), (0.22, 0.22, 1.8), (0, math.radians(90), 0), 10)
    cyl("Bark", bark, (0, 0, 0.22), (0.24, 0.24, 0.18), (0, math.radians(90), 0), 10)
    save_blend("tronco_ponte")
    export_glb(os.path.join(ASSET_DIR, "tronco_ponte.glb"))


def build_flor_ipe():
    reset_scene()
    petal = mat("FlorPetal", (1.0, 0.82, 0.12), 0.4, emission=(1.0, 0.75, 0.1), emission_strength=0.35)
    heart = mat("FlorHeart", (0.95, 0.55, 0.08), 0.4)
    for i in range(5):
        ang = i * math.tau / 5
        uv(f"Petal{i}", petal, (math.cos(ang) * 0.12, math.sin(ang) * 0.12, 0.04), (0.10, 0.06, 0.025), 8, 6)
    uv("Heart", heart, (0, 0, 0.05), (0.05, 0.05, 0.03), 8, 6)
    save_blend("flor_ipe")
    export_glb(os.path.join(ASSET_DIR, "flor_ipe.glb"))


def build_pista(name, road, curb, dash, near, far, extra=None):
    reset_scene()
    m_road = mat(f"Path_{name}", road, 0.72)
    m_curb = mat(f"Curb_{name}", curb, 0.66)
    m_dash = mat(f"Dash_{name}", dash, 0.55)
    m_near = mat(f"Near_{name}", near, 0.76)
    m_far = mat(f"Far_{name}", far, 0.8)
    cube("Road", m_road, (0, 0, -0.20), (7.1, 10.0, 0.40))
    cube("Curb_-3.55", m_curb, (-3.55, 0, -0.12), (0.32, 10.0, 0.42))
    cube("Curb_3.55", m_curb, (3.55, 0, -0.12), (0.32, 10.0, 0.42))
    for x in (-1.1, 1.1):
        for y in (-3.3, 0.0, 3.3):
            cube(f"Dash_{x}_{y}", m_dash, (x, y, 0.015), (0.12, 1.35, 0.02))
    cube("Near_L", m_near, (-10.7, 0, -0.18), (14.0, 10.0, 0.36))
    cube("Near_R", m_near, (10.7, 0, -0.18), (14.0, 10.0, 0.36))
    cube("Far_L", m_far, (-26.0, 0, -0.05), (18.0, 10.0, 0.28))
    cube("Far_R", m_far, (26.0, 0, -0.05), (18.0, 10.0, 0.28))
    if extra:
        extra()
    save_blend(name)
    export_glb(os.path.join(ASSET_DIR, f"{name}.glb"))


def cerrado_extra():
    grass = mat("CerMound", (0.62, 0.50, 0.16), 0.74)
    dirt = mat("CerDirt", (0.48, 0.32, 0.14), 0.76)
    ico("MoundL", grass, (-7.2, -1.5, 0.15), (1.6, 1.2, 0.28), 1)
    ico("MoundR", grass, (7.4, 1.8, 0.12), (1.4, 1.1, 0.24), 1)
    cube("ShoulderL", dirt, (-4.6, 0, -0.05), (1.6, 10.0, 0.12))
    cube("ShoulderR", dirt, (4.6, 0, -0.05), (1.6, 10.0, 0.12))


def chapada_extra():
    rock = mat("ChaShoulder", (0.58, 0.26, 0.14), 0.74)
    cube("ShelfL", rock, (-6.2, 0, 0.15), (3.2, 10.0, 0.45))
    cube("ShelfR", rock, (6.4, 0, 0.22), (3.4, 10.0, 0.55))
    cube("StepL", rock, (-8.4, 1.2, 0.55), (1.6, 3.2, 0.4))


def jalapao_extra():
    water = mat("JalaPool", (0.08, 0.68, 0.72), 0.16, emission=(0.05, 0.42, 0.48), emission_strength=0.3)
    sand = mat("JalaBank", (0.92, 0.68, 0.32), 0.74)
    cube("PoolL", water, (-7.6, -1.2, -0.02), (2.6, 3.6, 0.08))
    cube("PoolR", water, (8.0, 1.6, -0.02), (2.2, 3.0, 0.08))
    ico("BankL", sand, (-6.0, 2.4, 0.18), (1.3, 1.0, 0.26), 1)
    ico("BankR", sand, (6.2, -2.2, 0.16), (1.2, 0.9, 0.22), 1)


def build_all():
    os.makedirs(ASSET_DIR, exist_ok=True)
    os.makedirs(BLEND_DIR, exist_ok=True)
    build_arara_juba()
    build_quati()
    build_ema()
    build_quero_quero()
    build_sucuri()
    build_arvore_cerrado()
    build_ipe("ipe_roxo", (0.62, 0.22, 0.72), (0.78, 0.38, 0.86))
    build_cupinzeiro()
    build_capim()
    build_morro_chapada()
    build_cachoeira_chapada()
    build_pedra_rolante()
    build_buriti()
    build_duna_jala()
    build_fervedouro()
    build_tronco_ponte()
    build_flor_ipe()
    build_pista("pista_cerrado", (0.50, 0.32, 0.16), (0.42, 0.28, 0.12), (0.86, 0.74, 0.38), (0.66, 0.52, 0.18), (0.48, 0.40, 0.14), cerrado_extra)
    build_pista("pista_chapada", (0.52, 0.28, 0.16), (0.62, 0.26, 0.12), (0.90, 0.70, 0.42), (0.60, 0.30, 0.16), (0.42, 0.20, 0.12), chapada_extra)
    build_pista("pista_jalapao", (0.88, 0.68, 0.34), (0.78, 0.54, 0.22), (0.98, 0.90, 0.62), (0.90, 0.70, 0.34), (0.10, 0.55, 0.58), jalapao_extra)
    print("ALL ASSETS BUILT")


if __name__ == "__main__":
    build_all()
