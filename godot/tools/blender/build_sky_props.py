#!/usr/bin/env python3
"""Nuvens e aves de céu do CapiRun, feitas no Blender.

Uso:
  blender --background --python godot/tools/blender/build_sky_props.py
"""
from __future__ import annotations

import math
import os

import bpy

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
ASSET_DIR = os.path.join(ROOT, "assets")
BLEND_DIR = os.path.join(os.path.dirname(__file__), "blend")


def reset_scene() -> None:
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    sc.render.fps = 24
    sc.frame_start = 1
    sc.frame_end = 24


def mat(name, color, roughness=0.7):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    bsdf = next(n for n in m.node_tree.nodes if n.type == "BSDF_PRINCIPLED")
    bsdf.inputs["Base Color"].default_value = (*color[:3], 1.0)
    bsdf.inputs["Roughness"].default_value = roughness
    m.diffuse_color = (*color[:3], 1.0)
    return m


def uv(name, material, loc, scale, seg=16, rings=10):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=seg, ring_count=rings, radius=1.0, location=loc)
    obj = bpy.context.active_object
    obj.name = name
    obj.scale = scale
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    obj.data.materials.append(material)
    bpy.ops.object.shade_smooth()
    return obj


def cone(name, material, loc, scale, rot):
    bpy.ops.mesh.primitive_cone_add(vertices=8, radius1=1.0, depth=1.0, location=loc, rotation=rot)
    obj = bpy.context.active_object
    obj.name = name
    obj.scale = scale
    bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
    obj.data.materials.append(material)
    return obj


def join_named(name):
    objs = [o for o in bpy.context.scene.objects if o.type == "MESH"]
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.join()
    joined = bpy.context.active_object
    joined.name = name
    return joined


def export_glb(path, animated=False):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    kw = dict(filepath=path, export_format="GLB", export_apply=False, export_yup=True, export_materials="EXPORT")
    if animated:
        kw.update(export_animations=True, export_animation_mode="ACTIONS", export_force_sampling=True)
    else:
        kw.update(export_animations=False)
    bpy.ops.export_scene.gltf(**kw)
    print("exported", path)


def save_blend(name):
    os.makedirs(BLEND_DIR, exist_ok=True)
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(BLEND_DIR, name + ".blend"))


def build_cloud(name, puffs):
    reset_scene()
    white = mat("CloudWhite", (0.98, 0.98, 0.96), 0.92)
    shade = mat("CloudShade", (0.86, 0.90, 0.96), 0.95)
    for i, (loc, scale) in enumerate(puffs):
        uv(f"Puff{i}", white if i % 3 else shade, loc, scale, 14, 8)
    join_named(name)
    save_blend(name)
    export_glb(os.path.join(ASSET_DIR, name + ".glb"))


def make_armature(name, bones):
    arm_data = bpy.data.armatures.new(name)
    arm = bpy.data.objects.new(name, arm_data)
    bpy.context.collection.objects.link(arm)
    bpy.context.view_layer.objects.active = arm
    bpy.ops.object.mode_set(mode="EDIT")
    created = {}
    for bone_name, head, tail, parent in bones:
        bone = arm_data.edit_bones.new(bone_name)
        bone.head = head
        bone.tail = tail
        if parent:
            bone.parent = created[parent]
        created[bone_name] = bone
    bpy.ops.object.mode_set(mode="OBJECT")
    return arm


def parent_bone(obj, arm, bone_name):
    obj.parent = arm
    obj.parent_type = "BONE"
    obj.parent_bone = bone_name


def flap_wings(arm):
    arm.animation_data_create()
    action = bpy.data.actions.new("Fly")
    arm.animation_data.action = action
    bpy.context.view_layer.objects.active = arm
    bpy.ops.object.mode_set(mode="POSE")
    for frame, ang in ((1, 0.55), (7, -0.7), (13, 0.55), (19, -0.7), (25, 0.55)):
        bpy.context.scene.frame_set(frame)
        for bone_name, sign in (("WingL", 1.0), ("WingR", -1.0)):
            pb = arm.pose.bones[bone_name]
            pb.rotation_mode = "XYZ"
            pb.rotation_euler = (0.0, 0.0, ang * sign)
            pb.keyframe_insert("rotation_euler", frame=frame)
    bpy.ops.object.mode_set(mode="OBJECT")
    track = arm.animation_data.nla_tracks.new()
    track.name = "Fly"
    track.strips.new("Fly", 1, action)


def build_bird(name, body_col, wing_col, belly_col, beak_col, scale=1.0):
    reset_scene()
    body_m = mat(name + "Body", body_col, 0.5)
    wing_m = mat(name + "Wing", wing_col, 0.48)
    belly_m = mat(name + "Belly", belly_col, 0.52)
    beak_m = mat(name + "Beak", beak_col, 0.4)
    eye_m = mat(name + "Eye", (0.05, 0.04, 0.04), 0.3)

    arm = make_armature(name + "Armature", [
        ("Body", (0, 0, 0.1), (0, 0.25, 0.1), None),
        ("WingL", (-0.08, 0.05, 0.12), (-0.55, 0.02, 0.10), "Body"),
        ("WingR", (0.08, 0.05, 0.12), (0.55, 0.02, 0.10), "Body"),
        ("Tail", (0, -0.12, 0.08), (0, -0.55, 0.02), "Body"),
    ])

    parts = []
    def add(obj, bone):
        parts.append((obj, bone))

    s = scale
    add(uv("Body", body_m, (0, 0.02, 0.12), (0.10 * s, 0.22 * s, 0.09 * s), 12, 8), "Body")
    add(uv("Belly", belly_m, (0, 0.04, 0.06), (0.07 * s, 0.14 * s, 0.06 * s), 10, 6), "Body")
    add(uv("Head", body_m, (0, 0.22, 0.16), (0.08 * s, 0.08 * s, 0.075 * s), 12, 8), "Body")
    add(cone("Beak", beak_m, (0, 0.32, 0.15), (0.025 * s, 0.025 * s, 0.07 * s), (math.radians(90), 0, 0)), "Body")
    add(uv("EyeL", eye_m, (-0.045 * s, 0.25, 0.18), (0.015 * s, 0.012 * s, 0.015 * s), 8, 6), "Body")
    add(uv("EyeR", eye_m, (0.045 * s, 0.25, 0.18), (0.015 * s, 0.012 * s, 0.015 * s), 8, 6), "Body")
    add(uv("WingL", wing_m, (-0.28 * s, 0.02, 0.12), (0.26 * s, 0.10 * s, 0.025 * s), 10, 6), "WingL")
    add(uv("WingR", wing_m, (0.28 * s, 0.02, 0.12), (0.26 * s, 0.10 * s, 0.025 * s), 10, 6), "WingR")
    add(uv("Tail", wing_m, (0, -0.32 * s, 0.08), (0.05 * s, 0.22 * s, 0.02 * s), 8, 6), "Tail")

    for obj, bone in parts:
        parent_bone(obj, arm, bone)
    flap_wings(arm)
    save_blend(name)
    export_glb(os.path.join(ASSET_DIR, name + ".glb"), True)


def build_confetti():
    reset_scene()
    paper = mat("ConfettiPaper", (1.0, 1.0, 1.0), 0.38)
    bpy.ops.mesh.primitive_plane_add(size=1.0, location=(0.0, 0.0, 0.0))
    piece = bpy.context.active_object
    piece.name = "Confetti"
    piece.scale = (0.16, 0.26, 1.0)
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    piece.data.materials.append(paper)
    # Slight curl so the piece catches light while it spins.
    bpy.ops.object.mode_set(mode="EDIT")
    bpy.ops.mesh.subdivide(number_cuts=2)
    bpy.ops.object.mode_set(mode="OBJECT")
    for v in piece.data.vertices:
        v.co.z += 0.018 * math.sin(v.co.y * 10.0)
    save_blend("confete")
    export_glb(os.path.join(ASSET_DIR, "confete.glb"))

    reset_scene()
    paper = mat("ConfettiPaperB", (1.0, 1.0, 1.0), 0.38)
    bpy.ops.mesh.primitive_circle_add(vertices=4, radius=0.14, fill_type="NGON", location=(0.0, 0.0, 0.0))
    diamond = bpy.context.active_object
    diamond.name = "ConfettiLosango"
    diamond.rotation_euler = (0.0, 0.0, math.radians(45.0))
    bpy.ops.object.transform_apply(location=False, rotation=True, scale=False)
    diamond.data.materials.append(paper)
    save_blend("confete_losango")
    export_glb(os.path.join(ASSET_DIR, "confete_losango.glb"))


def build_all():
    os.makedirs(ASSET_DIR, exist_ok=True)
    build_confetti()
    build_cloud("nuvem_macia", [
        ((0.0, 0.0, 0.15), (1.15, 0.72, 0.48)),
        ((0.85, 0.12, 0.05), (0.78, 0.55, 0.38)),
        ((-0.8, -0.08, 0.02), (0.72, 0.50, 0.34)),
        ((0.25, -0.35, 0.22), (0.62, 0.42, 0.32)),
        ((-0.2, 0.38, 0.18), (0.58, 0.40, 0.30)),
        ((0.15, 0.05, 0.38), (0.70, 0.46, 0.28)),
    ])
    build_cloud("nuvem_macia_b", [
        ((0.0, 0.0, 0.1), (0.95, 0.62, 0.40)),
        ((0.7, -0.15, 0.0), (0.62, 0.46, 0.30)),
        ((-0.65, 0.18, 0.04), (0.58, 0.42, 0.28)),
        ((0.1, 0.28, 0.22), (0.50, 0.36, 0.26)),
        ((-0.15, -0.3, 0.16), (0.48, 0.34, 0.24)),
    ])
    # Arara vermelha e periquito, aves de fundo que cruzam o céu.
    build_bird("arara_ceu", (0.82, 0.12, 0.10), (0.12, 0.38, 0.78), (0.95, 0.78, 0.18), (0.12, 0.10, 0.08), 1.0)
    build_bird("periquito_ceu", (0.22, 0.68, 0.28), (0.12, 0.48, 0.22), (0.92, 0.86, 0.28), (0.85, 0.55, 0.16), 0.72)
    print("SKY PROPS BUILT")


if __name__ == "__main__":
    build_all()
