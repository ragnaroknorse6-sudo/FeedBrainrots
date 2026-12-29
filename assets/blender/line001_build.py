"""Line 001 (Astral Warden): egg + 3 stages, rig, 4 clips, FBX export, keyframe sheet.
Run: blender --background --factory-startup --python line001_build.py -- <project root>"""

import math
import os
import sys

import bmesh
import bpy
import numpy as np
from mathutils import Euler, Matrix, Vector

ROOT = sys.argv[sys.argv.index("--") + 1]
OUT = os.path.join(ROOT, "docs", "creatures", "001_LUNAR_DRAKINO", "models")
SHEET = os.path.join(ROOT, "docs", "keyframes", "001_keyframes.png")
os.makedirs(OUT, exist_ok=True)
os.makedirs(os.path.dirname(SHEET), exist_ok=True)

COLOURS = {
    "Violet": "#6B4FB8", "Deep": "#3B2A78", "Cream": "#F3E6D8", "White": "#F4F1FA",
    "Gold": "#E8B84B", "Glow": "#8FD8FF", "Wing": "#8C6BE0", "Eye": "#2C6BFF", "Dark": "#140F30",
}
NEON = {"Glow"}

bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene


def material(name):
    mat = bpy.data.materials.get(name)
    if mat is None:
        mat = bpy.data.materials.new(name)
        h = COLOURS[name].lstrip("#")
        srgb = [int(h[i : i + 2], 16) / 255 for i in (0, 2, 4)]
        linear = [c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4 for c in srgb]
        mat.diffuse_color = (*linear, 1)
        mat.use_nodes = True
        bsdf = mat.node_tree.nodes["Principled BSDF"]
        bsdf.inputs["Base Color"].default_value = (*linear, 1)
        if name in NEON:
            bsdf.inputs["Emission Color"].default_value = (*linear, 1)
            bsdf.inputs["Emission Strength"].default_value = 2
    return mat


class Model:
    """Collects rigid parts, each bound to one bone."""

    def __init__(self):
        self.parts = []

    def add(self, bm, slot, bone):
        mesh = bpy.data.meshes.new("p")
        bm.to_mesh(mesh)
        bm.free()
        mesh.materials.append(material(slot))
        obj = bpy.data.objects.new("p", mesh)
        scene.collection.objects.link(obj)
        obj.vertex_groups.new(name=bone).add(range(len(mesh.vertices)), 1.0, "REPLACE")
        self.parts.append(obj)

    def ball(self, c, r, slot, bone, rot=(0, 0, 0), sub=2):
        bm = bmesh.new()
        bmesh.ops.create_icosphere(bm, subdivisions=sub, radius=1)
        m = Matrix.LocRotScale(Vector(c), Euler([math.radians(a) for a in rot]), Vector(r))
        bm.transform(m)
        self.add(bm, slot, bone)

    def cone(self, a, b, r1, r2, slot, bone, seg=6, caps=True):
        a, b = Vector(a), Vector(b)
        d = b - a
        bm = bmesh.new()
        bmesh.ops.create_cone(bm, cap_ends=caps, segments=seg, radius1=r1, radius2=r2, depth=d.length)
        bm.transform(Matrix.LocRotScale((a + b) / 2, d.to_track_quat("Z", "Y"), None))
        self.add(bm, slot, bone)

    def chain(self, points, radii, slot, bone):
        for i in range(len(points) - 1):
            self.cone(points[i], points[i + 1], radii[i], radii[i + 1], slot, bone)
        for p, r in zip(points[1:-1], radii[1:-1]):
            self.ball(p, (r, r, r), slot, bone, sub=1)

    def plate(self, points, thick, slot, bone):
        bm = bmesh.new()
        verts = [bm.verts.new(p) for p in points]
        face = bm.faces.new(verts)
        bm.normal_update()
        n = face.normal.copy()
        ext = bmesh.ops.extrude_face_region(bm, geom=[face])
        moved = [e for e in ext["geom"] if isinstance(e, bmesh.types.BMVert)]
        bmesh.ops.translate(bm, verts=moved, vec=n * thick)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        self.add(bm, slot, bone)

    def ring(self, c, radius, thick, slot, bone, rot=(0, 0, 0), seg=18):
        m = Matrix.LocRotScale(Vector(c), Euler([math.radians(a) for a in rot]), None)
        pts = [m @ Vector((math.cos(t) * radius, math.sin(t) * radius, 0)) for t in (i * math.tau / seg for i in range(seg + 1))]
        for i in range(seg):
            self.cone(pts[i], pts[i + 1], thick, thick, slot, bone, seg=4, caps=False)

    def star(self, c, r, slot, bone, thick=0.05):
        x, y, z = c
        pts = []
        for i in range(8):
            a = i * math.pi / 4
            d = r if i % 2 == 0 else r * 0.32
            pts.append((x + math.sin(a) * d, y, z + math.cos(a) * d))
        self.plate(pts, thick, slot, bone)


def eyes(m, c, size, gap, bone="HeadBone"):
    x, y, z = c
    for s in (1, -1):
        m.ball((s * gap, y, z), (size, size * 0.6, size * 1.15), "White", bone, sub=1)
        m.ball((s * gap, y - size * 0.45, z), (size * 0.68, size * 0.35, size * 0.8), "Eye", bone, sub=1)
        m.ball((s * gap, y - size * 0.72, z), (size * 0.34, size * 0.2, size * 0.45), "Dark", bone, sub=1)
        m.ball((s * gap - size * 0.2, y - size * 0.88, z + size * 0.3), (size * 0.17,) * 3, "White", bone, sub=1)


LEGS = {"LeftFront": (1, -1), "RightFront": (-1, -1), "LeftBack": (1, 1), "RightBack": (-1, 1)}


def build_dragon(stage):
    """stage 1 baby, 2 adult, 3 apex. Faces -Y, ground at z=0."""
    m = Model()
    head_skin = "White" if stage == 3 else "Violet"
    # proportions per stage
    body_z, body = {1: (0.95, (0.62, 0.72, 0.6)), 2: (1.5, (0.55, 1.0, 0.55)), 3: (1.8, (0.75, 1.2, 0.72))}[stage]
    head_c = Vector({1: (0, -0.62, 2.0), 2: (0, -1.45, 2.9), 3: (0, -1.7, 3.85)}[stage])
    head_r = {1: 0.72, 2: 0.42, 3: 0.48}[stage]
    bx, by, bz = body
    m.ball((0, 0.1, body_z), body, "Violet", "SpineBone")
    for i in range(5):  # cream belly plates
        t = i / 4
        m.ball((0, -by * 0.72 + t * by * 1.1, body_z - bz * (0.62 + 0.16 * math.sin(t * math.pi))),
               (bx * 0.62, by * 0.2, bz * 0.34), "Cream", "SpineBone")
    # neck
    n0 = Vector((0, -by * 0.6, body_z + bz * 0.35))
    n1 = head_c + Vector((0, head_r * 0.5, -head_r * 0.6))
    mid = (n0 + n1) / 2 + Vector((0, -0.12 * stage, 0))
    m.chain([n0, mid, n1], [bx * 0.62, head_r * 0.62, head_r * 0.55], "Violet", "SpineBone")
    for i in range(1, 6):
        p = n0.lerp(mid, i / 3) if i <= 3 else mid.lerp(n1, (i - 3) / 3)
        m.ball(p + Vector((0, -head_r * 0.48, 0)), (head_r * 0.36, head_r * 0.2, head_r * 0.22), "Cream", "SpineBone", sub=1)
    # head, muzzle, jaw
    hx, hy, hz = head_c
    m.ball(head_c, (head_r, head_r * 0.95, head_r * 0.9), head_skin, "HeadBone")
    snout = head_r * {1: 0.55, 2: 1.0, 3: 1.15}[stage]
    m.ball((0, hy - snout, hz - head_r * 0.22), (head_r * 0.5, head_r * 0.6, head_r * 0.32), head_skin, "HeadBone")
    m.ball((0, hy - snout * 0.85, hz - head_r * 0.52), (head_r * 0.42, head_r * 0.55, head_r * 0.18), "Cream", "JawBone")
    for s in (1, -1):
        m.ball((s * head_r * 0.18, hy - snout - head_r * 0.52, hz - head_r * 0.14), (head_r * 0.06,) * 3, "Dark", "HeadBone", sub=1)
        # horns
        base = Vector((s * head_r * 0.48, hy + head_r * 0.1, hz + head_r * 0.6))
        length = head_r * {1: 0.6, 2: 1.9, 3: 2.3}[stage]
        m.chain([base, base + Vector((s * length * 0.15, length * 0.35, length * 0.55)),
                 base + Vector((s * length * 0.3, length * 0.95, length * 0.75))],
                [head_r * 0.2, head_r * 0.13, 0.01], "Gold", "HeadBone")
        if stage >= 2:  # cheek frills
            for k in range(3):
                a = Vector((s * head_r * 0.82, hy + head_r * 0.2, hz - head_r * 0.1 - k * head_r * 0.25))
                m.cone(a, a + Vector((s * head_r * 0.45, head_r * 0.55, -0.02)), head_r * 0.12, 0.005, "Wing", "HeadBone", seg=5)
    eyes(m, (0, hy - head_r * {1: 0.78, 2: 0.82, 3: 0.84}[stage], hz + head_r * 0.08),
         head_r * {1: 0.27, 2: 0.2, 3: 0.18}[stage], head_r * 0.42)
    # legs
    for name, (sx, sy) in LEGS.items():
        top = Vector((sx * bx * 0.72, sy * by * 0.55, body_z - bz * 0.15))
        foot = Vector((sx * bx * 0.95, sy * by * 0.62 - 0.05, 0.14))
        knee = (top + foot) / 2 + Vector((sx * 0.04, sy * 0.12, 0))
        r = bx * (0.4 if stage == 1 else 0.34)
        m.ball(top, (r * 1.15, r * 1.35, r * 1.5), "Violet", name + "Leg")
        m.chain([top, knee, foot], [r, r * 0.62, r * 0.55], "Violet", name + "Leg")
        m.ball((foot.x, foot.y - 0.12, 0.13), (r * 0.72, r * 0.95, 0.13), "Violet", name + "Foot")
        for k in (-1, 0, 1):
            c0 = Vector((foot.x + k * r * 0.38, foot.y - 0.12 - r * 0.78, 0.1))
            m.cone(c0, c0 + Vector((0, -0.17, -0.06)), 0.06, 0.005, "Gold", name + "Foot", seg=5)
        if stage == 3:  # gold leg cuffs
            m.ring((knee + foot) / 2, r * 0.72, 0.055, "Gold", name + "Leg")
    # tail
    reach = {1: 0.75, 2: 1.0, 3: 1.25}[stage]
    tail = [Vector((0, by * 0.75, body_z)), Vector((0.1, by + 0.55 * reach, body_z - 0.45)),
            Vector((0.5, by + 1.15 * reach, body_z - 0.55)), Vector((1.0, by + 1.45 * reach, body_z - 0.15)),
            Vector((1.25, by + 1.55 * reach, body_z + 0.35))]
    m.chain(tail, [bx * 0.55, bx * 0.34, bx * 0.22, bx * 0.14, bx * 0.07], "Violet", "TailBone")
    if stage >= 2:
        tip = tail[-1] + Vector((0.05, 0, 0.22))
        m.star(tip, 0.3 if stage == 2 else 0.5, "Gold", "TailBone")
        m.star(tip + Vector((0, -0.06, 0)), 0.18 if stage == 2 else 0.3, "Glow", "TailBone")
        for i in range(6):  # back crystals
            p = Vector((0, -by * 0.5 + i * by * 0.25, body_z + bz * (0.92 - abs(i - 2.5) * 0.06)))
            m.cone(p, p + Vector((0, 0.2, 0.32 if stage == 2 else 0.45)), 0.11, 0.005, "Glow", "SpineBone", seg=4)
    # wings
    span = {1: 0.85, 2: 2.0, 3: 3.1}[stage]
    for side, s in (("Left", 1), ("Right", -1)):
        root = Vector((s * bx * 0.6, -by * 0.15, body_z + bz * 0.7))
        elbow = root + Vector((s * span * 0.42, 0.15, span * 0.48))
        tip = root + Vector((s * span, 0.3, span * 0.62))
        fingers = [root + Vector((s * span * 0.92, 0.42, span * 0.08)),
                   root + Vector((s * span * 0.62, 0.48, -span * 0.12)),
                   root + Vector((s * span * 0.3, 0.42, -span * 0.1))]
        m.chain([root, elbow], [0.09 + 0.02 * stage, 0.07], "Gold" if stage == 3 else "Violet", side + "Wing1")
        m.chain([elbow, tip], [0.07, 0.02], "Gold" if stage == 3 else "Violet", side + "Wing2")
        dip = Vector((0, 0, span * 0.14))
        m.plate([root, elbow, fingers[1].lerp(fingers[2], 0.5) + dip, fingers[2], root + Vector((0, 0.3, -0.1))], 0.04, "Wing", side + "Wing1")
        m.plate([elbow, tip, fingers[0], fingers[0].lerp(fingers[1], 0.5) + dip, fingers[1],
                 fingers[1].lerp(fingers[2], 0.5) + dip], 0.035, "Wing", side + "Wing2")
        for f in fingers[:2]:
            m.cone(elbow, f, 0.04, 0.012, "Gold" if stage == 3 else "Deep", side + "Wing2", seg=5)
        if stage >= 2:
            m.cone(tip, tip + Vector((s * 0.22, 0, 0.28)), 0.09, 0.005, "Glow", side + "Wing2", seg=4)
            for k in range(3):
                p = elbow.lerp(fingers[1], 0.3 + 0.18 * k) + Vector((s * 0.12 * k, -0.05, 0))
                m.star(p, 0.09, "Glow", side + "Wing2", thick=0.03)
    # chest
    chest = (0, -by * (1.02 if stage == 1 else 0.98), body_z + bz * 0.12)
    if stage == 3:
        m.ball((0, -by * 0.78, body_z + 0.05), (bx * 0.86, by * 0.3, bz * 0.86), "White", "SpineBone")
        for s in (1, -1):
            m.ball((s * bx * 0.82, -by * 0.6, body_z + bz * 0.38), (0.3, 0.42, 0.4), "White", "SpineBone", rot=(0, s * 25, 0))
            m.ring((s * bx * 0.92, -by * 0.6, body_z + bz * 0.38), 0.3, 0.05, "Gold", "SpineBone", rot=(0, 90, 0))
        chest = (0, -by * 1.12, body_z + 0.08)
        m.star(chest, 0.55, "Gold", "SpineBone")
        halo = (0, hy + head_r * 0.9, hz + head_r * 0.45)
        m.ring(halo, head_r * 1.7, 0.05, "Gold", "HeadBone", rot=(90, 0, 0))
        m.ring(halo, head_r * 1.35, 0.025, "Gold", "HeadBone", rot=(90, 0, 0))
        for i in range(8):
            a = i * math.tau / 8
            p = Vector((halo[0] + math.cos(a) * head_r * 1.9, halo[1], halo[2] + math.sin(a) * head_r * 1.9))
            m.star(p, 0.14, "Gold", "HeadBone", thick=0.03)
        m.ring((0, 0.1, body_z - 0.2), 2.0, 0.035, "Gold", "RootBone", rot=(12, -10, 0), seg=24)
        m.star((0, hy - head_r * 0.92, hz + head_r * 0.62), 0.16, "Glow", "HeadBone")
    m.star((chest[0], chest[1] - 0.07, chest[2]), 0.2 if stage < 3 else 0.32, "Glow", "SpineBone")

    pivots = {
        "RootBone": (0, 0, 0), "HipBone": (0, by * 0.4, body_z), "SpineBone": (0, 0, body_z),
        "HeadBone": tuple(head_c + Vector((0, head_r * 0.5, -head_r * 0.6))),
        "JawBone": (0, hy - head_r * 0.2, hz - head_r * 0.45), "TailBone": tuple(tail[0]),
    }
    for name, (sx, sy) in LEGS.items():
        pivots[name + "Leg"] = (sx * bx * 0.72, sy * by * 0.55, body_z - bz * 0.15)
        pivots[name + "Foot"] = (sx * bx * 0.95, sy * by * 0.62 - 0.05, 0.3)
    for side, s in (("Left", 1), ("Right", -1)):
        root = Vector((s * bx * 0.6, -by * 0.15, body_z + bz * 0.7))
        pivots[side + "Wing1"] = tuple(root)
        pivots[side + "Wing2"] = tuple(root + Vector((s * span * 0.42, 0.15, span * 0.48)))
    attach = {
        "GroundAttachment": (0, 0, 0), "ChestAttachment": chest,
        "MouthAttachment": (0, hy - snout - head_r * 0.6, hz - head_r * 0.35),
        "LeftHandAttachment": (bx * 0.95, -by * 0.62 - 0.17, 0.12),
        "RightHandAttachment": (-bx * 0.95, -by * 0.62 - 0.17, 0.12),
    }
    return m, pivots, attach


def build_egg():
    m = Model()
    m.ball((0, 0, 1.6), (0.92, 0.92, 1.25), "Deep", "ShellBone", sub=3)
    m.cone((0, 0, 0), (0, 0, 0.45), 0.78, 0.55, "Gold", "RootBone", seg=12)
    m.ring((0, 0, 0.45), 0.62, 0.09, "Gold", "RootBone")
    m.ring((0, 0, 1.6), 1.28, 0.055, "Gold", "ShellBone", rot=(14, -16, 0))
    m.star((0, -0.94, 1.65), 0.5, "Gold", "ShellBone")
    m.star((0, -1.0, 1.65), 0.3, "Glow", "ShellBone")

    def on_shell(a, h, lift=1.015):
        k = math.sqrt(max(0, 1 - ((h - 1.6) / 1.25) ** 2))
        return Vector((math.sin(a) * 0.92 * k * lift, -math.cos(a) * 0.92 * k * lift, h))

    for a0 in (0.9, -0.9, 2.3, -2.3):  # blue cracks
        pts = [on_shell(a0 + 0.18 * (i % 2) - 0.09, 2.5 - i * 0.34) for i in range(5)]
        for i in range(4):
            m.cone(pts[i], pts[i + 1], 0.028, 0.02, "Glow", "ShellBone", seg=4)
    pivots = {"RootBone": (0, 0, 0), "ShellBone": (0, 0, 0.45)}
    return m, pivots, {"GroundAttachment": (0, 0, 0), "ChestAttachment": (0, -0.95, 1.65)}


PARENT = {
    "ShellBone": "RootBone", "HipBone": "RootBone", "SpineBone": "HipBone", "HeadBone": "SpineBone",
    "JawBone": "HeadBone", "TailBone": "HipBone",
}
for _n in LEGS:
    PARENT[_n + "Leg"] = "HipBone" if "Back" in _n else "SpineBone"
    PARENT[_n + "Foot"] = _n + "Leg"
for _s in ("Left", "Right"):
    PARENT[_s + "Wing1"] = "SpineBone"
    PARENT[_s + "Wing2"] = _s + "Wing1"


def finish(asset, data, height):
    model, pivots, attach = data
    bpy.ops.object.select_all(action="DESELECT")
    for o in model.parts:
        o.select_set(True)
    bpy.context.view_layer.objects.active = model.parts[0]
    bpy.ops.object.join()
    mesh_obj = bpy.context.view_layer.objects.active
    mesh_obj.name = asset
    verts = mesh_obj.data.vertices
    low = min(v.co.z for v in verts)
    scale = height / (max(v.co.z for v in verts) - low)
    mesh_obj.data.transform(Matrix.Scale(scale, 4) @ Matrix.Translation((0, 0, -low)))

    def place(p):
        return (Vector(p) - Vector((0, 0, low))) * scale

    arm = bpy.data.armatures.new(asset + "_Rig")
    rig = bpy.data.objects.new(asset + "_Rig", arm)
    scene.collection.objects.link(rig)
    bpy.context.view_layer.objects.active = rig
    bpy.ops.object.mode_set(mode="EDIT")
    for name, p in pivots.items():
        bone = arm.edit_bones.new(name)
        bone.head = Vector((0, 0, 0)) if name == "RootBone" else place(p)
        bone.tail = bone.head + Vector((0, 0, 0.3))
    for name in pivots:
        if name in PARENT:
            arm.edit_bones[name].parent = arm.edit_bones[PARENT[name]]
    bpy.ops.object.mode_set(mode="OBJECT")
    mesh_obj.data.calc_loop_triangles()
    over = len(mesh_obj.data.loop_triangles)
    if over > 4400:
        dec = mesh_obj.modifiers.new("Decimate", "DECIMATE")
        dec.ratio = 4400 / over
        bpy.context.view_layer.objects.active = mesh_obj
        bpy.ops.object.modifier_apply(modifier=dec.name)
    mesh_obj.parent = rig
    mesh_obj.modifiers.new("Armature", "ARMATURE").object = rig
    empties = []
    for name, p in attach.items():
        e = bpy.data.objects.new(name, None)
        e.empty_display_size = 0.15
        e.location = (0, 0, 0) if name == "GroundAttachment" else place(p)
        scene.collection.objects.link(e)
        e.parent = rig
        empties.append(e)

    bpy.ops.object.select_all(action="DESELECT")
    for o in [rig, mesh_obj, *empties]:
        o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, asset + "_Base.fbx"), use_selection=True, global_scale=0.01,
                             apply_unit_scale=True, bake_anim=False, add_leaf_bones=False)
    # attachment names repeat between assets, so free them after the export
    for e in empties:
        e.name = asset + "_" + e.name
    mesh_obj.data.calc_loop_triangles()
    tris = len(mesh_obj.data.loop_triangles)
    print(f"TRIS {asset} {tris}")
    return rig, mesh_obj


# ---------------- clips: {bone: {frame: (rx, ry, rz)}}, root lift {frame: z} ----------------
def mirror(bones, keys):
    out = {}
    for side, s in (("Left", 1), ("Right", -1)):
        for b, k in keys.items():
            out[side + b] = {f: (r[0], r[1] * s, r[2] * s) for f, r in k.items()}
    return out


def legs(frames, diag):
    out = {}
    for name in LEGS:
        sign = 1 if name in diag else -1
        out[name + "Leg"] = {f: (sign * a, 0, 0) for f, a in frames.items()}
    return out


CLIPS = {
    "Idle": ([1, 30, 60], {
        "SpineBone": {1: (0, 0, 0), 30: (-3, 0, 0), 60: (0, 0, 0)},
        "HeadBone": {1: (0, 0, 0), 30: (-8, 0, 7), 60: (0, 0, 0)},
        "TailBone": {1: (0, 0, -8), 30: (0, 0, 12), 60: (0, 0, -8)},
        **mirror(None, {"Wing1": {1: (0, 0, 0), 30: (0, -12, 0), 60: (0, 0, 0)}}),
    }, {}),
    "Walk": ([1, 8, 16, 23, 30], {
        **legs({1: 24, 8: 0, 16: -24, 23: 0, 30: 24}, ("LeftFront", "RightBack")),
        "TailBone": {1: (0, 0, -10), 16: (0, 0, 10), 30: (0, 0, -10)},
        "HeadBone": {1: (0, 0, 0), 8: (5, 0, 0), 16: (0, 0, 0), 23: (5, 0, 0), 30: (0, 0, 0)},
    }, {1: 0, 8: 0.1, 16: 0, 23: 0.1, 30: 0}),
    "Run": ([1, 6, 11, 16, 20], {
        **legs({1: 10, 6: -35, 11: 40, 16: 0, 20: 10}, ("LeftFront", "RightFront")),
        "SpineBone": {1: (10, 0, 0), 6: (-5, 0, 0), 11: (-10, 0, 0), 16: (6, 0, 0), 20: (10, 0, 0)},
        **mirror(None, {"Wing1": {1: (0, 8, 0), 11: (0, -25, 30), 20: (0, 8, 0)}}),
        "TailBone": {1: (10, 0, 0), 11: (-18, 0, 0), 20: (10, 0, 0)},
    }, {1: 0, 6: 0.15, 11: 0.75, 16: 0.05, 20: 0}),
    "Eat": ([1, 12, 20, 28, 50], {
        "HeadBone": {1: (0, 0, 0), 12: (38, 0, 0), 38: (34, 0, 0), 50: (-6, 0, 0)},
        "SpineBone": {1: (0, 0, 0), 12: (12, 0, 0), 38: (12, 0, 0), 50: (0, 0, 0)},
        "JawBone": {1: (0, 0, 0), 12: (5, 0, 0), 16: (32, 0, 0), 20: (32, 0, 0), 24: (0, 0, 0),
                    28: (28, 0, 0), 32: (0, 0, 0), 36: (25, 0, 0), 39: (0, 0, 0)},
        "TailBone": {1: (0, 0, 0), 20: (-12, 0, 10), 28: (-12, 0, -10), 50: (0, 0, 0)},
    }, {}),
}


def make_action(rig, clip):
    _, bones, lift = CLIPS[clip]
    rig.animation_data_create()
    action = bpy.data.actions.new(f"{rig.name}_{clip}")
    action.use_fake_user = True
    rig.animation_data.action = action
    for pb in rig.pose.bones:
        pb.rotation_mode = "XYZ"
        pb.rotation_euler = (0, 0, 0)
        pb.location = (0, 0, 0)
    for name, keys in bones.items():
        pb = rig.pose.bones[name]
        for f, r in keys.items():
            pb.rotation_euler = [math.radians(a) for a in r]
            pb.keyframe_insert("rotation_euler", frame=f)
    root = rig.pose.bones["RootBone"]
    for f, z in lift.items():
        root.location = (0, z, 0)  # bone local Y is world up
        root.keyframe_insert("location", frame=f)
    return action


egg = finish("001_Egg", build_egg(), 3.0)
stages = [finish(f"001_Stage{i}", build_dragon(i), h) for i, h in ((1, 3.0), (2, 4.5), (3, 6.0))]
assets = [egg, *stages]

# ---------------- render ----------------
scene.render.engine = "BLENDER_WORKBENCH"
shading = scene.display.shading
shading.light = "STUDIO"
shading.color_type = "MATERIAL"
shading.show_cavity = True
shading.show_object_outline = True
scene.render.film_transparent = True
scene.view_settings.view_transform = "Standard"
cam = bpy.data.cameras.new("cam")
cam.type = "ORTHO"
cam_obj = bpy.data.objects.new("cam", cam)
scene.collection.objects.link(cam_obj)
scene.camera = cam_obj
view = Vector((0.55, -1.0, 0.32)).normalized()
TILE = 440
TMP = os.path.join(OUT, "_tile.png")


def shot(asset, centre_z, span):
    for a in assets:
        a[1].hide_render = a is not asset
    target = Vector((0, 0.2, centre_z))
    cam_obj.location = target + view * 40
    cam_obj.rotation_euler = (-view).to_track_quat("-Z", "Y").to_euler()
    cam.ortho_scale = span
    scene.render.resolution_x = scene.render.resolution_y = TILE
    scene.render.filepath = TMP
    bpy.ops.render.render(write_still=True)
    img = bpy.data.images.load(TMP)
    px = np.array(img.pixels[:], dtype=np.float32).reshape(TILE, TILE, 4)
    bpy.data.images.remove(img)
    bg = np.array([0.80, 0.81, 0.85], dtype=np.float32)
    px[..., :3] = px[..., :3] * px[..., 3:] + bg * (1 - px[..., 3:])
    px[..., 3] = 1
    px[:2, :, :3] = px[:, :2, :3] = 0.55
    return px


rows = [[shot(egg, 1.6, 4.2), shot(stages[0], 1.5, 5.2), shot(stages[1], 2.2, 7.2), shot(stages[2], 3.0, 10.0), None]]
apex = stages[2]
for clip, (frames, _, _) in CLIPS.items():
    make_action(apex[0], clip)
    row = []
    for f in frames:
        scene.frame_set(f)
        row.append(shot(apex, 3.0, 10.5))
    rows.append(row + [None] * (5 - len(row)))

blank = np.full((TILE, TILE, 4), 1, dtype=np.float32)
blank[..., :3] = (0.80, 0.81, 0.85)
# image rows are stored bottom-up
sheet = np.concatenate([np.concatenate([t if t is not None else blank for t in r], axis=1) for r in reversed(rows)], axis=0)
h, w = sheet.shape[:2]
out = bpy.data.images.new("sheet", w, h, alpha=True)
out.pixels = sheet.ravel()
out.filepath_raw = SHEET
out.file_format = "PNG"
out.save()
os.remove(TMP)

# each clip as its own FBX from the apex rig (same bone names on every stage)
bpy.ops.object.select_all(action="DESELECT")
apex[0].select_set(True)
bpy.context.view_layer.objects.active = apex[0]
for clip, (frames, _, _) in CLIPS.items():
    make_action(apex[0], clip)
    scene.frame_start, scene.frame_end = 1, frames[-1]
    bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, f"001_Anim_{clip}.fbx"), use_selection=True, global_scale=0.01,
                             apply_unit_scale=True, bake_anim=True, bake_anim_use_all_actions=False,
                             bake_anim_use_nla_strips=False, add_leaf_bones=False, object_types={"ARMATURE"})
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(OUT, "001_Line.blend"))
print("DONE")
