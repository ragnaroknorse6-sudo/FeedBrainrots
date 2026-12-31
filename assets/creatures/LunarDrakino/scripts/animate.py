"""Take UniRig's weights, build every clip, export FBX files, render a pose sheet.
blender -b <Stage>.blend --python animate.py -- egg|baby|grown|apex"""

import math
import os
import random
import sys

import bpy
import numpy as np
from mathutils import Euler, Matrix, Quaternion, Vector
from mathutils.kdtree import KDTree

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib

STAGE = sys.argv[sys.argv.index("--") + 1]
FOLDER = os.path.dirname(bpy.data.filepath)
NAME = "LunarDrakino_" + STAGE.title()
scene = bpy.context.scene
scene.render.fps = 30
rig = next(o for o in scene.objects if o.type == "ARMATURE")
H = {"egg": 3.0, "baby": 3.0, "grown": 4.5, "apex": 6.0}[STAGE]
TAU = 2 * math.pi


# ---------------------------------------------------------------- UniRig weights
def take_weights():
    mesh = next(o for o in scene.objects if o.type == "MESH" and o.parent == rig and not o.name.startswith(("Head", "Orbit")))
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=os.path.join(lib.ROOT, "raw", f"{STAGE}_skin.fbx"))
    new = [o for o in bpy.data.objects if o not in before]
    src = next(o for o in new if o.type == "MESH")
    bpy.context.view_layer.update()
    a = np.array([src.matrix_world @ v.co for v in src.data.vertices])
    b = np.array([mesh.matrix_world @ v.co for v in mesh.data.vertices])
    scale = (b.max(0) - b.min(0)) / (a.max(0) - a.min(0))
    a = (a - (a.max(0) + a.min(0)) / 2) * scale + (b.max(0) + b.min(0)) / 2
    tree = KDTree(len(a))
    for i, p in enumerate(a):
        tree.insert(p, i)
    tree.balance()
    names = [g.name for g in src.vertex_groups]
    mesh.vertex_groups.clear()
    groups = {b.name: mesh.vertex_groups.new(name=b.name) for b in rig.data.bones}
    miss = 0
    for v, p in zip(mesh.data.vertices, b):
        _, i, dist = tree.find(p)
        miss = max(miss, dist)
        ws = sorted(((g.weight, names[g.group]) for g in src.data.vertices[i].groups
                     if names[g.group] in groups and g.weight > 0.01), reverse=True)[:4]
        total = sum(w for w, _ in ws)
        if not total:
            ws, total = [(1.0, "SpineBone")], 1.0
        for w, n in ws:
            groups[n].add([v.index], w / total, "REPLACE")
    for o in new:
        bpy.data.objects.remove(o)
    tail = groups["TailBone"]
    strong = sum(1 for v in mesh.data.vertices for x in v.groups if x.group == tail.index and x.weight > 0.5)
    if strong < 0.03 * len(mesh.data.vertices):  # short tails: blend the tail in by distance behind its base
        base, hip = rig.data.bones["TailBone"].head_local, rig.data.bones["HipBone"].head_local
        for v in mesh.data.vertices:
            t = min(max((v.co.y - base.y - 0.06 * H) / (0.16 * H), 0), 1)
            if t > 0 and v.co.z < hip.z * 1.25:
                for x in list(v.groups):
                    mesh.vertex_groups[x.group].add([v.index], x.weight * (1 - t), "REPLACE")
                tail.add([v.index], t, "ADD")
    # everything far out and above the legs is wing: hanging tip blades must not stay with the body
    start = {"baby": 0.75, "grown": 1.15, "apex": 1.55}[STAGE]
    for v in mesh.data.vertices:
        t = min(max((abs(v.co.x) - start) / (0.06 * H), 0), 1)
        if t == 0 or v.co.z < 0.25 * H:
            continue
        label = "Left" if v.co.x > 0 else "Right"
        elbow = abs(rig.data.bones[label + "Wing2"].head_local.x)
        outer = min(max((abs(v.co.x) - elbow) / (0.1 * H) + 0.5, 0), 1)
        for x in list(v.groups):
            mesh.vertex_groups[x.group].add([v.index], x.weight * (1 - t), "REPLACE")
        groups[label + "Wing1"].add([v.index], t * (1 - outer), "ADD")
        groups[label + "Wing2"].add([v.index], t * outer, "ADD")
    used = {g.name for v in mesh.data.vertices for x in v.groups for g in [mesh.vertex_groups[x.group]] if x.weight > 0.3}
    print("weights: max match distance", round(miss, 3), "| bones driving vertices", len(used), "| unused", sorted(set(rig.data.bones.keys()) - used))
    return mesh


# ---------------------------------------------------------------- apex floating parts
def floating_parts():
    gold = bpy.data.materials.new("LD_FloatingGold")
    gold.use_nodes = True
    bsdf = gold.node_tree.nodes["Principled BSDF"]
    bsdf.inputs["Base Color"].default_value = (0.75, 0.45, 0.09, 1)
    bsdf.inputs["Metallic"].default_value = 0.5
    bsdf.inputs["Roughness"].default_value = 0.35

    def obj(name, verts, faces, origin):
        me = bpy.data.meshes.new(name)
        me.from_pydata([tuple(Vector(v) - Vector(origin)) for v in verts], [], faces)
        me.materials.append(gold)
        o = bpy.data.objects.new(name, me)
        scene.collection.objects.link(o)
        o.location = origin
        o.parent = rig
        return o

    def diamond(verts, faces, c, u, w, n):
        k = len(verts)
        verts += [c + u, c + w, c - u, c - w, c + n, c - n]
        for i in range(4):
            j = (i + 1) % 4
            faces += [(k + i, k + j, k + 4), (k + j, k + i, k + 5)]

    # seven sharp shards in an open circle behind the horns
    centre = Vector((0, -1.55, 5.15))
    v, f = [], []
    for deg in (-35, 5, 45, 135, 175, 215, 90):
        if deg == 90:
            continue
        a = math.radians(deg)
        out = Vector((math.cos(a), 0, math.sin(a)))
        side = Vector((-out.z, 0, out.x))
        diamond(v, f, centre + out * 1.15, out * 0.30, side * 0.11, Vector((0, 0.07, 0)))
        diamond(v, f, centre + out * 1.02 + side * 0.24, out * 0.10, side * 0.05, Vector((0, 0.04, 0)))
    halo = obj("HeadHalo", v, f, centre)

    # broken tilted band of curved bars and chips round the mid-torso
    centre = Vector((0, -0.55, 2.55))
    tilt = Matrix.Rotation(math.radians(24), 3, "Y") @ Matrix.Rotation(math.radians(-14), 3, "X")
    v, f = [], []
    rnd = random.Random(5)
    for start, sweep in ((10, 55), (85, 40), (150, 60), (235, 35), (290, 50)):
        k = len(v)
        steps = 7
        for s in range(steps + 1):
            a = math.radians(start + sweep * s / steps)
            for r, z in ((1.85, -0.05), (2.02, -0.05), (2.02, 0.05), (1.85, 0.05)):
                v.append(centre + tilt @ Vector((math.cos(a) * r, math.sin(a) * r, z)))
        for s in range(steps):
            for e in range(4):
                a0, a1 = k + s * 4 + e, k + s * 4 + (e + 1) % 4
                f.append((a0, a1, a1 + 4, a0 + 4))
        f += [(k + 3, k + 2, k + 1, k), tuple(k + steps * 4 + i for i in range(4))]
        for _ in range(3):
            a = math.radians(start + sweep + rnd.uniform(6, 22))
            c = centre + tilt @ Vector((math.cos(a) * rnd.uniform(1.8, 2.1), math.sin(a) * rnd.uniform(1.8, 2.1), rnd.uniform(-0.12, 0.12)))
            diamond(v, f, c, tilt @ Vector((0.08, 0.03, 0)), tilt @ Vector((-0.02, 0.05, 0)), tilt @ Vector((0, 0, 0.03)))
    ring = obj("OrbitRing", v, f, centre)
    return [halo, ring]


# ---------------------------------------------------------------- posing
REST = {b.name: b.matrix_local.to_quaternion() for b in rig.data.bones}


def pose(frame, rot, root=(0, 0, 0)):
    """rot: bone -> (pitch, yaw, roll) degrees about the world axes. +pitch = nose down. root: studs."""
    for pb in rig.pose.bones:
        pitch, yaw, roll = rot.get(pb.name, (0, 0, 0))
        world = Euler((math.radians(pitch), math.radians(roll), math.radians(yaw)), "XYZ").to_quaternion()
        q = REST[pb.name].inverted() @ world @ REST[pb.name]
        pb.rotation_mode = "XYZ"
        prev = pb.rotation_euler.copy()
        pb.rotation_euler = q.to_euler("XYZ", prev)
        pb.keyframe_insert("rotation_euler", frame=frame)
        if pb.name == "RootBone":
            pb.location = REST[pb.name].inverted() @ Vector(root)
            pb.keyframe_insert("location", frame=frame)


def clip(name, length, fn, markers=()):
    action = bpy.data.actions.new(f"{NAME}_{name}")
    action.use_fake_user = True
    rig.animation_data_create()
    rig.animation_data.action = action
    for pb in rig.pose.bones:
        pb.rotation_euler = (0, 0, 0)
    for frame in range(1, length + 1):
        rot, root = fn(frame)
        pose(frame, rot, root)
    for label, frame in markers:
        action.pose_markers.new(label).frame = frame
    return action, length


def keys(table, frame):
    """Smooth interpolation through (frame, value) pairs."""
    if frame <= table[0][0]:
        return table[0][1]
    for (f0, v0), (f1, v1) in zip(table, table[1:]):
        if frame <= f1:
            t = (frame - f0) / (f1 - f0)
            return v0 + (v1 - v0) * t * t * (3 - 2 * t)
    return table[-1][1]


def add(rot, bone, pitch=0, yaw=0, roll=0):
    p, y, r = rot.get(bone, (0, 0, 0))
    rot[bone] = (p + pitch, y + yaw, r + roll)


def wings(rot, raise_=0, fold=0, tip=0):
    """raise: up; fold: swept back; tip: outer joint lifts further."""
    for label, s in (("Left", 1), ("Right", -1)):
        add(rot, label + "Wing1", 0, s * fold, -s * raise_)
        add(rot, label + "Wing2", 0, s * fold * 0.5, -s * tip)


def legs(rot, which, swing, knee):
    for label in ("Left", "Right"):
        add(rot, label + which + "Leg", swing)
        add(rot, label + which + "Foot", knee)


def planted(rot, pitch):
    """Tip the hips by pitch while the hind feet stay under the body."""
    add(rot, "HipBone", pitch)
    legs(rot, "Back", -pitch, 0)


# stage personality: size of motion, extra bounce, wing strength
K = {"baby": (1.25, 1.4, 0.8), "grown": (1.0, 1.0, 1.0), "apex": (0.8, 0.6, 1.15)}.get(STAGE, (1, 1, 1))
AMP, BOUNCE, WING = K


def idle(f):
    t = (f - 1) / 60 * TAU
    lag = lambda n: math.sin(t - n / 60 * TAU)
    r = {}
    add(r, "SpineBone", 2.0 * AMP * math.sin(t))
    add(r, "HeadBone", 3.0 * AMP * lag(2))
    wings(r, 6 * WING * lag(4), 0, 4 * WING * lag(6))
    add(r, "TailBone", 3 * lag(6), 10 * AMP * lag(8))
    if STAGE == "baby":  # turns to look at its own tail and wobbles
        look = keys([(1, 0), (14, 0), (24, 1), (40, 1), (52, 0), (61, 0)], f)
        add(r, "HeadBone", 6 * look, -35 * look, 10 * look)
        add(r, "HipBone", 0, 0, 4 * math.sin(t * 2))
    elif STAGE == "grown":  # stretches one wing and scans
        s = keys([(1, 0), (12, 0), (24, 1), (38, 1), (52, 0), (61, 0)], f)
        add(r, "LeftWing1", 0, 0, -28 * s)
        add(r, "LeftWing2", 0, 0, -16 * s)
        add(r, "HeadBone", 0, 18 * math.sin(t))
    else:  # slow chest rise, wings settle like a cloak
        add(r, "SpineBone", -2.5 * math.sin(t))
        wings(r, -4, 6 * (1 - math.cos(t)) / 2)
    return r, (0, 0, 0)


def gait(f, length, swing, knee, bob, flap, pairs, lean=0):
    t = (f - 1) / length * TAU
    r = {}
    for bone, leg, phase in pairs:
        s = math.sin(t + phase)
        lift = max(0, math.cos(t + phase))
        add(r, bone + "Leg", -swing * s - 8 * lift)
        add(r, bone + "Foot", knee * lift)
    add(r, "SpineBone", lean + 2 * math.sin(t * 2))
    add(r, "HeadBone", -lean * 0.6 + 4 * AMP * math.sin(t * 2 - 0.6))
    wings(r, flap * WING * math.sin(t - 0.7), 0, flap * 0.6 * WING * math.sin(t - 1.2))
    add(r, "TailBone", 4 * math.sin(t * 2 - 1), 12 * math.sin(t - 1.3))
    if STAGE == "baby":
        add(r, "HipBone", 0, 0, 7 * math.sin(t))
    return r, (0, 0, bob * BOUNCE * H * abs(math.sin(t)))


WALK = (("LeftFront", "", 0), ("RightBack", "", 0.4), ("RightFront", "", math.pi), ("LeftBack", "", math.pi + 0.4))
RUN = (("LeftFront", "", 0), ("RightFront", "", 0.5), ("LeftBack", "", math.pi), ("RightBack", "", math.pi + 0.5))
walk = lambda f: gait(f, 30, 20 * AMP, 28 * AMP, 0.012, 8, [(n, p, ph) for n, p, ph in WALK], 3)


def run(f):
    r, root = gait(f, 20, 34 * AMP, 42 * AMP, 0.05, 22, RUN, 6)
    t = (f - 1) / 20 * TAU
    add(r, "SpineBone", 8 * math.sin(t + 1.0))
    add(r, "HipBone", 6 * math.sin(t))
    wings(r, 0, 16)
    return r, root


def happy(f):
    r = {}
    jump = keys([(1, 0), (8, -0.03), (18, 0.20), (28, 0), (33, 0.05), (39, 0), (45, 0)], f) * H * (0.6 if STAGE == "apex" else 1)
    up = keys([(1, 0), (8, 0), (18, 1), (28, 0), (45, 0)], f)
    wings(r, 45 * up * WING - 8 * keys([(1, 0), (8, 1), (14, 0)], f), 0, 20 * up)
    add(r, "HeadBone", -18 * up)
    add(r, "TailBone", 20 * math.sin(f / 45 * TAU * 3), 24 * math.sin(f / 45 * TAU * 4))
    if STAGE == "baby":  # spins and tips over, then pops back up
        add(r, "RootBone", 0, keys([(1, 0), (8, 0), (28, 360), (45, 360)], f))
        add(r, "HipBone", 0, 0, keys([(1, 0), (28, 0), (33, 38), (38, 38), (45, 0)], f))
    elif STAGE == "grown":  # leap and flip
        spin = keys([(1, 0), (9, 0), (28, -360), (45, -360)], f)
        add(r, "RootBone", spin)
        hub = rig.data.bones["HipBone"].head_local
        rotated = Matrix.Rotation(math.radians(spin), 3, "X") @ hub
        legs(r, "Front", -30 * up, 40 * up)
        return r, tuple(hub - rotated + Vector((0, 0, jump * 1.6)))
    else:  # rears, wings wide
        rear = keys([(1, 0), (14, 1), (32, 1), (45, 0)], f)
        planted(r, -24 * rear)
        legs(r, "Front", -20 * rear, 45 * rear)
        wings(r, 20 * rear, -10 * rear)
    legs(r, "Front", -14 * up, 22 * up)
    legs(r, "Back", 10 * up, -12 * up)
    return r, (0, 0, max(jump, -0.03 * H))


def eat(f):
    r = {}
    dip = keys([(1, 0), (12, 1), (38, 1), (50, 0)], f)
    add(r, "SpineBone", 16 * dip * AMP)
    add(r, "HeadBone", (14 if STAGE == "baby" else 30) * dip)
    chew = math.sin((f - 13) / 26 * 3 * math.pi) ** 2 if 13 <= f <= 38 else 0
    add(r, "JawBone", 24 * chew + keys([(1, 0), (7, 0), (11, 26), (13, 0), (50, 0)], f))
    add(r, "HeadBone", -5 * chew)
    add(r, "HeadBone", keys([(1, 0), (38, 0), (43, -38), (50, 0)], f))  # swallow
    legs(r, "Front", -6 * dip, 12 * dip)
    add(r, "TailBone", 10 * dip, 14 * math.sin(f / 50 * TAU * 2))
    wings(r, -6 * dip)
    return r, (0, 0, -0.02 * H * dip)


def free(f):  # jab / headbutt
    r = {}
    pull = keys([(1, 0), (6, 1), (8, 0), (24, 0)], f)
    hit = keys([(1, 0), (6, 0), (9, 1), (11, 0.9), (18, 0), (24, 0)], f)
    add(r, "SpineBone", -10 * pull + 14 * hit)
    add(r, "HeadBone", -18 * pull + 34 * hit, 9 * math.sin((f - 12) * 1.6) * keys([(12, 0), (15, 1), (24, 0)], f))
    add(r, "JawBone", 26 * keys([(1, 0), (6, 0), (8, 1), (11, 0), (24, 0)], f))
    wings(r, 14 * pull - 8 * hit)
    return r, (0, (0.04 * pull - 0.09 * hit) * H, 0)


def melee(f):  # lunge with a claw sweep
    r = {}
    wind = keys([(1, 0), (7, 1), (9, 0), (24, 0)], f)
    hit = keys([(1, 0), (7, 0), (10, 1), (13, 0.8), (24, 0)], f)
    planted(r, -10 * wind + 8 * hit)
    add(r, "RightFrontLeg", -55 * wind - 20 * hit, 30 * wind - 35 * hit)
    add(r, "RightFrontFoot", 45 * wind - 20 * hit)
    add(r, "SpineBone", 6 * hit, -14 * wind + 18 * hit)
    add(r, "HeadBone", 8 * hit, 10 * wind - 14 * hit)
    add(r, "JawBone", 24 * hit)
    wings(r, 22 * wind, 24 * hit)
    add(r, "TailBone", 14 * wind, -20 * hit)
    return r, (0, (0.05 * wind - 0.16 * hit) * H, 0.05 * H * hit)


def ranged(f):  # charge, blast, recoil
    r = {}
    charge = keys([(1, 0), (9, 1), (10, 0.9), (12, 0), (24, 0)], f)
    blast = keys([(1, 0), (9, 0), (11, 1), (15, 0.6), (24, 0)], f)
    add(r, "SpineBone", -12 * charge + 5 * blast)
    add(r, "HeadBone", -20 * charge + 10 * blast)
    add(r, "JawBone", 8 * charge + 36 * blast)
    wings(r, 30 * charge * WING + 10 * blast, -8 * charge, 14 * charge)
    add(r, "TailBone", 22 * charge)
    shake = 0.006 * H * math.sin(f * 2.4) * charge
    planted(r, -5 * charge)
    return r, (shake, 0.09 * blast * H, 0)


def aoe(f):  # rise and slam
    r = {}
    rise = keys([(1, 0), (10, 1), (11, 1), (14, 0), (24, 0)], f)
    slam = keys([(1, 0), (11, 0), (14, 1), (17, 0.85), (24, 0)], f)
    planted(r, -26 * rise + 5 * slam)
    legs(r, "Front", -30 * rise + 8 * slam, 50 * rise)
    add(r, "SpineBone", -6 * rise + 10 * slam)
    add(r, "HeadBone", -16 * rise + 22 * slam)
    add(r, "JawBone", 20 * rise + 14 * slam)
    wings(r, 48 * rise * WING - 20 * slam, -10 * rise, 22 * rise - 8 * slam)
    add(r, "TailBone", 16 * rise - 14 * slam)
    return r, (0, 0, (0.08 * rise - 0.035 * slam) * H)


def ultimate(f):  # leap, halo opens, wings snap forward, beam
    r = {}
    air = keys([(1, 0), (5, -0.15), (14, 1), (28, 1), (36, 0)], f)
    open_ = keys([(1, 0), (8, 0), (16, 1), (19, 1), (22, 0), (36, 0)], f)
    snap = keys([(1, 0), (19, 0), (22, 1), (28, 1), (36, 0)], f)
    planted(r, -16 * max(air, 0) + 10 * snap)
    wings(r, 55 * open_ * WING + 8 * snap, -36 * snap, 24 * open_)
    add(r, "HeadBone", -22 * open_ + 14 * snap)
    add(r, "JawBone", 38 * snap)
    add(r, "SpineBone", -8 * open_ + 6 * snap)
    legs(r, "Front", -28 * max(air, 0), 40 * max(air, 0))
    legs(r, "Back", 16 * max(air, 0), -14 * max(air, 0))
    add(r, "TailBone", 18 * open_ - 10 * snap)
    return r, (0, 0.05 * H * snap, 0.18 * H * air)


def egg_idle(f):
    t = (f - 1) / 40 * TAU
    return {"ShellBone": (2.5 * math.sin(t), 0, 2.5 * math.cos(t) - 2.5)}, (0, 0, 0)


def egg_wobble(f):
    k = keys([(1, 0), (3, 1), (18, 0.6), (24, 0)], f)
    hop = keys([(1, 0), (5, 0.07), (9, 0), (13, 0.04), (17, 0), (24, 0)], f)
    return {"ShellBone": (0, 0, 16 * k * math.sin(f / 24 * TAU * 3))}, (0, 0, hop * H)


def egg_hatch(f):
    k = keys([(1, 0), (14, 1), (18, 0), (22, 0.5), (30, 0)], f)
    hop = keys([(1, 0), (10, 0), (14, -0.02), (18, 0.14), (24, 0), (30, 0)], f)
    return {"ShellBone": (7 * k * math.sin(f * 2.9), 25 * k * math.sin(f * 1.3), 13 * k * math.sin(f * 2.2))}, (0, 0, hop * H)


if STAGE == "egg":
    mesh = None
    extra = []
    CLIPS = [("Egg_Idle", 40, egg_idle, ()), ("Egg_Wobble", 24, egg_wobble, ()), ("Egg_Hatch", 30, egg_hatch, (("TriggerVFX", 18),))]
else:
    mesh = take_weights()
    extra = floating_parts() if STAGE == "apex" else []
    mark = lambda c, t: (("Charge", c), ("TriggerVFX", t))
    CLIPS = [("Idle", 60, idle, ()), ("Walk", 30, walk, ()), ("Run", 20, run, ()), ("Happy", 45, happy, ()), ("Eat", 50, eat, ()),
             ("Ability_Free", 24, free, mark(1, 7)), ("Ability_Melee", 24, melee, mark(1, 8)),
             ("Ability_Ranged", 24, ranged, mark(1, 10)), ("Ability_AoE", 24, aoe, mark(1, 11)),
             ("Ability_Ultimate", 36, ultimate, mark(5, 22))]

atts = []
if STAGE != "egg":
    head = rig.data.bones["HeadBone"]
    jaw = rig.data.bones["JawBone"]
    places = [("GroundAttachment", Vector((0, 0, 0)), "RootBone"),
              ("ChestAttachment", rig.data.bones["SpineBone"].head_local.lerp(rig.data.bones["SpineBone"].tail_local, 0.4) + Vector((0, -0.12 * H, 0)), "SpineBone"),
              ("MouthAttachment", jaw.tail_local + Vector((0, -0.02 * H, 0.02 * H)), "HeadBone"),
              ("LeftHandAttachment", rig.data.bones["LeftFrontFoot"].tail_local, "LeftFrontFoot"),
              ("RightHandAttachment", rig.data.bones["RightFrontFoot"].tail_local, "RightFrontFoot")]
    atts = [lib.empty(n, p, rig, b) for n, p, b in places]

actions = [clip(*c) for c in CLIPS]

# ---------------------------------------------------------------- export
anim_dir = os.path.join(FOLDER, "animations")
os.makedirs(anim_dir, exist_ok=True)
meshes = [o for o in scene.objects if o.type == "MESH"]


def select(objs):
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = rig


for action, length in actions:
    rig.animation_data.action = action
    scene.frame_start, scene.frame_end = 1, length
    select([rig])
    bpy.ops.export_scene.fbx(filepath=os.path.join(anim_dir, action.name + ".fbx"), use_selection=True, global_scale=0.01,
                             apply_unit_scale=True, add_leaf_bones=False, bake_anim=True, bake_anim_use_all_actions=False,
                             bake_anim_use_nla_strips=False, bake_anim_simplify_factor=0.0)


def rest():
    rig.animation_data.action = None
    for pb in rig.pose.bones:
        pb.rotation_euler = (0, 0, 0)
        pb.location = (0, 0, 0)
    bpy.context.view_layer.update()


rest()
if STAGE != "egg":
    lib.export_fbx(os.path.join(FOLDER, NAME + ".fbx"), [rig] + meshes + atts)
    print("total tris", lib.tris(meshes), {o.name: lib.tris([o]) for o in meshes})

# pose sheet: one row of telling frames
SHOTS = {"egg": [("Egg_Wobble", 4), ("Egg_Hatch", 12)],
         "baby": [("Idle", 30), ("Walk", 8), ("Eat", 24), ("Ability_AoE", 10), ("Happy", 34)]}.get(
    STAGE, [("Walk", 8), ("Run", 6), ("Eat", 24), ("Ability_AoE", 10), ("Ability_Melee", 10)])
tiles = []
for clip_name, frame in SHOTS:
    rig.animation_data.action = bpy.data.actions[f"{NAME}_{clip_name}"]
    scene.frame_set(frame)
    path = os.path.join(lib.ROOT, "raw", f"shot_{STAGE}_{clip_name}")
    lib.preview(path, (0, 0, H * 0.55), H * 1.5, views=("iso", "right"), res=360)
    img = bpy.data.images.load(path + ".png")
    px = np.empty(img.size[0] * img.size[1] * 4, np.float32)
    img.pixels.foreach_get(px)
    tiles.append(px.reshape(img.size[1], img.size[0], 4))
sheet = np.concatenate(tiles[::-1], axis=0)
out = bpy.data.images.new("poses", sheet.shape[1], sheet.shape[0], alpha=True)
out.pixels.foreach_set(sheet.ravel())
out.filepath_raw = os.path.join(FOLDER, "poses.png")
out.file_format = "PNG"
out.save()
rest()
bpy.ops.wm.save_mainfile()
print("clips", len(actions))
