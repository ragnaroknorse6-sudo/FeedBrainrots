"""Build every clip on the finished model and export one FBX per clip.
blender -b <Stage>.blend --python animate.py -- egg|baby|grown|apex

Feet and hands are placed by target (two-bone solve), so soles stay on the floor and tools go where they are aimed."""

import math
import os
import sys

import bpy
import numpy as np
from mathutils import Euler, Matrix, Vector

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib

STAGE = sys.argv[sys.argv.index("--") + 1]
FOLDER = os.path.dirname(bpy.data.filepath)
NAME = "OrreryForgemaster_" + STAGE.title()
scene = bpy.context.scene
scene.render.fps = 30
rig = next(o for o in scene.objects if o.type == "ARMATURE")
H = {"egg": 3.0, "baby": 2.5, "grown": 4.0, "apex": 6.0}[STAGE]
TAU = 2 * math.pi
pick = lambda **k: k[STAGE]
sin, cos = math.sin, math.cos

BONE = rig.data.bones
HEAD = {b.name: b.head_local.copy() for b in BONE}
QUAT = {b.name: b.matrix_local.to_quaternion() for b in BONE}
ORDER = [b.name for b in BONE]
PARENT = {b.name: b.parent.name if b.parent else None for b in BONE}
Tr = Matrix.Translation


def turn(pyr):
    """(pitch, yaw, roll) degrees about the world axes: +pitch nose down, +yaw to its left, +roll tips to its left."""
    return Euler((math.radians(pyr[0]), math.radians(pyr[2]), math.radians(pyr[1])), "XYZ").to_matrix().to_4x4()


# ---------------------------------------------------------------- keys and ticks
def K(f, *table):
    """(frame, value[, ease]) pairs; the ease belongs to the move that arrives at that key: smooth, in, out, lin."""
    vec = isinstance(table[0][1], tuple)
    if f <= table[0][0]:
        return table[0][1]
    for a, b in zip(table, table[1:]):
        if f <= b[0]:
            t = (f - a[0]) / (b[0] - a[0])
            e = b[2] if len(b) > 2 else "smooth"
            t = {"smooth": t * t * (3 - 2 * t), "in": t * t, "out": 1 - (1 - t) ** 2, "lin": t}[e]
            return tuple(x + (y - x) * t for x, y in zip(a[1], b[1])) if vec else a[1] + (b[1] - a[1]) * t
    return table[-1][1]


def tick(f, step, hold=2):
    """Clockwork time: moves for step - hold frames, then stands still for hold frames. Counts from 0."""
    n, r = divmod(f - 1, step)
    t = min(r / (step - hold), 1)
    return (n + t * t * (3 - 2 * t)) * step


def rattle(f, *stops):
    """Loose parts shake on for three frames after each hard stop."""
    return sum(sin((f - s) * 2.3 + 0.6) * (1 - (f - s) / 4) for s in stops if 0 <= f - s < 4)


# ---------------------------------------------------------------- pose solver
class Pose:
    def __init__(self):
        self.rot, self.move, self.foot, self.hand, self.angle = {}, {}, {}, {}, None

    def add(self, bone, pitch=0, yaw=0, roll=0):
        p, y, r = self.rot.get(bone, (0, 0, 0))
        self.rot[bone] = (p + pitch, y + yaw, r + roll)
        return self

    def shift(self, bone, x=0, y=0, z=0):
        self.move[bone] = Vector(self.move.get(bone, (0, 0, 0))) + Vector((x, y, z))
        return self

    def step(self, side, x=0, y=0, z=0, pitch=0, yaw=0):
        """Foot target: offset in studs from its place on the floor, and the angle of the sole."""
        self.foot[side] = (Vector((x, y, z)), (pitch, yaw, 0))
        return self

    def reach(self, side, at, hand=(0, 0, 0), space="SpineBone", swivel=0):
        """Wrist target from the shoulder in arm lengths (out, y, up); hand: angle of the hand in that space."""
        self.hand[side] = (at, hand, space, swivel)
        return self

    def tool(self, at, a, yaw=0, roll=0, space="RootBone", swivel=0):
        """Right hand with the tool head pointing a degrees above straight ahead (90 up, -90 down, 180 back)."""
        self.angle = (at, a, yaw, roll, space, swivel)
        return self


REST_A = {"egg": 0, "baby": 90, "grown": 0, "apex": -90}[STAGE]


def two_bone(D, parent, a, b, c, target, flex):
    """Rotations of bones a and b so that joint c lands on target. flex: direction the middle joint folds, about X."""
    h, m, e = HEAD[a], HEAD[b], HEAD[c]
    want = D[parent].inverted() @ target - h
    ends = [(k * 2, m + Matrix.Rotation(math.radians(k * 2 * flex), 3, "X") @ (e - m) - h) for k in range(-45, 76)]
    top = max(range(len(ends)), key=lambda i: ends[i][1].length)
    k = ends[top][0]
    for (k0, p0), (k1, p1) in zip(ends[top:], ends[top + 1:]):
        if p1.length <= want.length <= p0.length:
            k = k0 + (k1 - k0) * (p0.length - want.length) / max(p0.length - p1.length, 1e-6)
            break
        if want.length < p1.length:
            k = k1
    fold = Matrix.Rotation(math.radians(k * flex), 4, "X")
    end = m + fold.to_3x3() @ (e - m) - h
    return end.rotation_difference(want).to_matrix().to_4x4(), fold


def corners(bone):
    """Lowest points of a foot: used to keep soles out of the floor."""
    pts = [v.co for v in main.data.vertices if v.groups and main.vertex_groups[v.groups[0].group].name == bone]
    low = min(p.z for p in pts)
    pts = [p for p in pts if p.z < low + 0.12 * H]
    return [max(pts, key=lambda p, a=a: p.x * cos(a) + p.y * sin(a) - p.z * 0.6).copy() for a in np.linspace(0, TAU, 12, endpoint=False)]


def solve(p):
    """Pose -> rotation and move of every bone in rest axes."""
    d, D = {}, {}

    def put(n, rot):
        parent = D[PARENT[n]] if PARENT[n] else Matrix.Identity(4)
        d[n] = (rot, Vector(p.move.get(n, (0, 0, 0))))
        D[n] = parent @ Tr(HEAD[n] + d[n][1]) @ rot @ Tr(-HEAD[n])

    def limb(side, bones, parent, target, end, space, flex, swivel=0, twist=0):
        up, low, tip = (side + b for b in bones)
        r1, r2 = two_bone(D, parent, up, low, tip, target, flex)
        if swivel:
            axis = (D[parent].inverted() @ target - HEAD[up]).normalized()
            r1 = Matrix.Rotation(math.radians(swivel if side == "Left" else -swivel), 4, axis) @ r1
        put(up, r1)
        if twist:
            ax = (HEAD[tip] - HEAD[low]).normalized()
            r2 = r2 @ Matrix.Rotation(math.radians(twist), 4, ax)
        put(low, r2)
        put(tip, D[low].to_3x3().inverted().to_4x4() @ (D[space].to_3x3() @ end.to_3x3()).to_4x4())

    def right(a):
        at, _, yaw, roll, space, swivel = p.angle
        twist = 90 if yaw == 180 else 0
        A = REACH["Right"]
        t = D[space] @ (HEAD["RightArm"] + Vector((-at[0], at[1], at[2])) * A)
        limb("Right", ("Arm", "Forearm", "Hand"), "SpineBone", t, turn((REST_A - a, yaw, roll)), space, -1, swivel, twist)
        return min((D["RightHand"] @ q).z for q in TOOL_PTS)

    for n in ORDER:
        side = "Left" if n.startswith("Left") else "Right"
        part = n.replace(side, "", 1)
        if n in D:
            continue
        if part == "Leg":
            off, ang = p.foot.get(side, (Vector(), (0, 0, 0)))
            r = turn(ang)
            ankle = HEAD[side + "Foot"] + off
            low = min((ankle + r.to_3x3() @ (c - HEAD[side + "Foot"])).z for c in SOLE[side])
            if low < 0:
                ankle.z -= low
            limb(side, ("Leg", "Shin", "Foot"), "HipBone", D["RootBone"] @ ankle, r, "RootBone", 1)
        elif part == "Arm" and side == "Right" and p.angle:
            a = p.angle[1]
            if right(a) < 0:  # the tool stops on the floor
                for k in range(1, 240):
                    if right(a + k * 0.5) >= 0 or right(a - k * 0.5) >= 0:
                        break
        elif part == "Arm" and side in p.hand:
            at, hand, space, swivel = p.hand[side]
            t = D[space] @ (HEAD[n] + Vector((at[0], at[1], at[2])) * REACH[side])
            limb(side, ("Arm", "Forearm", "Hand"), "SpineBone", t, turn(hand), space, -1, swivel)
        else:
            put(n, turn(p.rot.get(n, (0, 0, 0))))
    return d


def clip(name, length, fn, markers=()):
    action = bpy.data.actions.new(f"{NAME}_{name}")
    action.use_fake_user = True
    rig.animation_data_create()
    rig.animation_data.action = action
    prev = {}
    for frame in range(1, length + 1):
        d = solve(fn(frame))
        for pb in rig.pose.bones:
            n, q = pb.name, QUAT[pb.name]
            pb.rotation_mode = "XYZ"
            e = (q.inverted() @ d[n][0].to_quaternion() @ q).to_euler("XYZ", prev[n]) if n in prev else (q.inverted() @ d[n][0].to_quaternion() @ q).to_euler("XYZ")
            prev[n] = e.copy()
            pb.rotation_euler = e
            pb.keyframe_insert("rotation_euler", frame=frame)
            if n in ("RootBone", "HipBone"):
                pb.location = q.inverted() @ d[n][1]
                pb.keyframe_insert("location", frame=frame)
    for label, frame in markers:
        action.pose_markers.new(label).frame = frame
    return action, length


# ---------------------------------------------------------------- shared shapes
if STAGE != "egg":
    main = bpy.data.objects[NAME]
    SOLE = {s: corners(s + "Foot") for s in ("Left", "Right")}
    REACH = {s: (HEAD[s + "Forearm"] - HEAD[s + "Arm"]).length + (HEAD[s + "Hand"] - HEAD[s + "Forearm"]).length for s in ("Left", "Right")}
    TOOL = bpy.data.objects[pick(baby="Wrench", grown="ForgeHammer", apex="ForgeHammer")]
    TOOL_PTS = [TOOL.matrix_world @ v.co for v in TOOL.data.vertices]
    LEG = HEAD["LeftLeg"].z - HEAD["LeftFoot"].z
    home = lambda s: tuple((HEAD[s + "Hand"] - HEAD[s + "Arm"])[i] / REACH[s] * (-1 if s == "Right" and i == 0 else 1) for i in range(3))
    REST_L, REST_R = home("Left"), home("Right")
    print("REACH", REACH, "REST", [round(x, 2) for x in REST_L], [round(x, 2) for x in REST_R], "LEG", round(LEG, 2))


def loose(p, f, amount=1.0, *stops):
    """Key, pendulum and jaw rattle after a stop."""
    r = rattle(f, *stops) * amount
    p.add("TailBone", 0, 0, (9 if STAGE == "baby" else 5) * r).add("JawBone", 3 * abs(r))
    return r


def swing(f, length, beats=1):
    return sin((f - 1) / length * TAU * beats)


# ---------------------------------------------------------------- everyday clips
def idle(f):
    p = Pose()
    breath = (1 - cos((f - 1) / 60 * TAU)) / 2
    p.shift("HipBone", z=-0.012 * H * breath)
    if STAGE == "baby":  # tightens a bolt on its left arm, the arm drops limp, it looks away
        w = K(f, (1, 0), (10, 1), (34, 1), (44, 0), (61, 0))
        turns = K(f, (12, 0), (16, 1), (18, 1), (22, 2), (24, 2), (28, 3), (61, 3))
        limp = K(f, (30, 0), (33, 1, "in"), (52, 1), (60, 0))
        away = K(f, (36, 0), (40, 1), (54, 1), (60, 0))
        out = tuple(a + (b - a) * w for a, b in zip(REST_L, (0.05, -0.80, -0.25)))
        out = tuple(a + (b - a) * limp for a, b in zip(out, (0.12, 0.02, -0.96)))
        p.reach("Left", out, (-55 * w * (1 - limp) + 7 * sin(f * 1.1) * K(f, (32, 0), (34, 1), (42, 0)), 0, 0))
        p.tool(tuple(a + (b - a) * w for a, b in zip(REST_R, (-0.15, -0.85, -0.15))), 90 - (28 + 9 * (turns % 1)) * w, 30 * w, 38 * w, space="SpineBone")
        p.add("SpineBone", 5 * w, 14 * w)
        p.add("HeadBone", 14 * w - 6 * away, 16 * w - 42 * away, 5 * away)
        p.add("TailBone", 0, 0, tick(f, 10) / 60 * 360)
        loose(p, f, 0.5, 34, 41)
    elif STAGE == "grown":  # lifts the hammer, wipes the head with its thumb, checks the edge
        w = K(f, (1, 0), (12, 1), (46, 1), (58, 0), (61, 0))
        rub = K(f, (14, 0), (18, 1), (20, 1), (24, 0), (26, 0), (30, 1), (32, 1), (36, 0))
        check = K(f, (36, 0), (40, 1), (48, 1), (56, 0))
        p.tool(tuple(a + (b - a) * w for a, b in zip(REST_R, (0.02, -0.52, -0.52))), 38 * w + 12 * check, 34 * w, -10 * check, space="SpineBone")
        lhand = tuple(a + (b - a) * w * (1 - check) for a, b in zip(REST_L, (-0.42 - 0.16 * rub, -0.72, -0.18 + 0.10 * rub)))
        p.reach("Left", lhand, (-75 * w * (1 - check), -30 * w * (1 - check), 0))
        p.add("SpineBone", 4 * w, -5 * w)
        p.add("HeadBone", 13 * w - 5 * check, -9 * w - 7 * check, 9 * check)
        p.add("TailBone", 0, 0, 9 * swing(f, 60, 2))
        loose(p, f, 0.4, 12, 40)
    else:  # stands still; the head and one hand count the ticks
        n = tick(f, 15, 9) / 15
        look = K(n, (0, 0), (1, 9), (2, 0), (3, -9), (4, 0))
        beat = rattle(f, 6, 21, 36, 51)
        p.reach("Left", (REST_L[0], REST_L[1], REST_L[2] + 0.02 * breath), (5 * beat, 0, 0))
        p.tool(REST_R, -90)
        p.add("SpineBone", -1.6 * breath)
        p.add("HeadBone", 1.5 * breath, look)
        p.add("TailBone", 0, 0, 7 * sin(tick(f, 15, 4) / 30 * TAU))
        loose(p, f, 0.35, 6, 21, 36, 51)
    return p


def gait(p, f, length, step, stride, lift, stance, toe):
    """Both feet on clockwork time. Returns the phase (0..1) of the left foot."""
    u = tick(f, step) / length
    for side, ph in (("Left", 0.0), ("Right", 0.5)):
        c = (u + ph) % 1
        if c < stance:
            y, z, pitch = -stride + 2 * stride * c / stance, 0, K(c / stance, (0, -toe * 0.5), (0.15, 0.0), (0.7, 0.0), (1, toe))
        else:
            s = (c - stance) / (1 - stance)
            y = stride - 2 * stride * s * s * (3 - 2 * s)
            z, pitch = lift * sin(math.pi * s), toe * (1 - s) - toe * 0.5 * s
        p.step(side, 0, y, z, pitch)
    return u


def walk(f):
    p = Pose()
    st = pick(baby=0.62, grown=0.40, apex=0.27) * LEG
    u = gait(p, f, 30, 5, st, 0.22 * LEG, 0.6, pick(baby=18, grown=16, apex=14))
    s, c = sin(u * TAU), cos(u * TAU)
    p.shift("HipBone", x=0.02 * H * s * pick(baby=1.2, grown=1, apex=0.8), z=-pick(baby=0.035, grown=0.05, apex=0.09) * LEG * (1 + cos(u * 2 * TAU)))
    stops = (-1, 4, 9, 14, 19, 24, 29)
    if STAGE == "baby":  # waddles like a wind-up toy
        p.add("HipBone", 0, 9 * c, 9 * s).add("SpineBone", 3, -14 * c, -2 * s).add("HeadBone", 0, 6 * c, -9 * s)
        p.add("LeftArm", 0, 0, -26 - 6 * s).add("LeftForearm", -25 + 14 * c)
        p.tool((REST_R[0] + 0.1, REST_R[1] - 0.05, REST_R[2] + 0.18), 90 + 8 * c, 0, 10 * s, space="SpineBone")
        p.add("TailBone", 0, 0, u * 360)
    elif STAGE == "grown":  # heavy boots, hammer on the shoulder
        p.add("HipBone", 0, 7 * c, 2.5 * s).add("SpineBone", 4, -12 * c, -4 * s).add("HeadBone", -2, 6 * c, 1.5 * s)
        p.add("LeftArm", 22 * c, 0, -7).add("LeftForearm", -22 + 10 * c)
        p.tool((0.46, -0.42, -0.14), 134 + 3 * rattle(f, *stops), 0, 12, space="SpineBone")
        p.add("TailBone", 0, 0, 16 * s)
    else:  # one heavy step after the other, the hammer walks along as a staff
        p.add("HipBone", 0, 5 * c, 1.5 * s).add("SpineBone", 4, -7 * c, -3 * s).add("HeadBone", -3, 3 * c, 1.5 * s)
        v = (u + 0.06) % 1
        y = K(v, (0, -0.13), (0.6, 0.13, "lin"), (1, -0.13))
        z = 0.10 * sin(math.pi * max(0, (v - 0.6) / 0.4))
        p.tool((REST_R[0] + 0.04, REST_R[1] + y, REST_R[2] + z), -90 + 26 * y, space="RootBone")
        p.reach("Left", (REST_L[0], REST_L[1] + 0.03 * s, REST_L[2] + 0.03 * c), space="RootBone")
        p.add("TailBone", 0, 0, 10 * s)
    loose(p, f, 0.45, *stops)
    return p


def run(f):
    p = Pose()
    st = pick(baby=0.8, grown=0.5, apex=0.42) * LEG
    u = gait(p, f, 20, 5, st, pick(baby=0.42, grown=0.28, apex=0.34) * LEG, 0.45, pick(baby=38, grown=34, apex=28))
    s, c = sin(u * TAU), cos(u * TAU)
    p.shift("RootBone", z=pick(baby=0.10, grown=0.05, apex=0.035) * LEG * (1 - cos(u * 2 * TAU + 0.6)))
    p.shift("HipBone", z=-pick(baby=0.05, grown=0.11, apex=0.11) * LEG)
    if STAGE == "baby":  # legs like wheels, the body lags behind, arms out
        p.add("HipBone", -7, 10 * c, 7 * s).add("SpineBone", -11, -16 * c, 0).add("HeadBone", 13, 6 * c, -11 * s)
        p.reach("Left", (0.80, 0.10, 0.12 + 0.24 * s), (0, 0, -70))
        p.tool((0.70, -0.45, 0.10 - 0.22 * s), 78 + 14 * s, 0, 24, space="SpineBone")
        p.add("TailBone", 0, 0, u * 720)
    elif STAGE == "grown":  # leans in and drags the hammer head behind it
        p.add("HipBone", 17, 9 * c, 0).add("SpineBone", 27, -6 * c, -15).add("HeadBone", -37, -3 * c, 12)
        p.add("LeftArm", 44 * c - 8, 0, -8).add("LeftForearm", -62 + 16 * c)
        p.tool((0.34, -0.12, -1.30), -46, 180, 0)
        p.add("TailBone", 20, 0, 18 * s)
    else:  # shoulders down like a train
        p.add("HipBone", 10, 6 * c, 0).add("SpineBone", 15, -10 * c, -2 * s).add("HeadBone", -21, 4 * c, 0)
        p.reach("Left", (0.20, -0.36 - 0.26 * c, -0.62 + 0.10 * c), (-12 * c, 0, 0), space="RootBone")
        p.tool((0.28, -0.40, -0.46 + 0.03 * s), 18 + 4 * s, 0, 0)
        p.add("TailBone", 18, 0, 12 * s)
    loose(p, f, 0.5, -1, 4, 9, 14, 19)
    return p


def happy(f):
    p = Pose()
    if STAGE == "baby":  # hops, the head spins three and a half times and stops facing backwards, then snaps round
        crouch = K(f, (1, 0), (5, 1), (8, 0), (15, 0), (17, 0.9, "out"), (22, 0), (46, 0))
        p.shift("RootBone", z=0.34 * H * max(0, K(f, (6, 0), (11, 1, "out"), (16, 0, "in"))))
        p.shift("HipBone", z=-0.045 * H * crouch)
        spin = K(f, (5, 0), (26, 1260, "out"), (37, 1260), (42, 1440, "in"))
        p.add("HeadBone", 0, spin, 4 * rattle(f, 26, 42))
        up = K(f, (3, 0), (9, 1), (24, 1), (32, 0.55), (40, 0.55), (46, 0))
        air = K(f, (6, 0), (9, 1), (13, 1), (16, 0))
        for s, q in (("Left", 1), ("Right", -1)):
            p.step(s, 0.03 * H * air * q, 0, -0.03 * H * air, 20 * air)
        wave = 0.16 * sin(f * 0.9) * K(f, (14, 0), (18, 1), (26, 1), (30, 0))
        mix = lambda a, b: tuple(x + (y - x) * up for x, y in zip(a, b))
        p.reach("Left", mix(REST_L, (0.75, -0.15, 0.62 + wave)), (0, 0, -140 * up))
        p.tool(mix(REST_R, (0.75, -0.25, 0.62 - wave)), 90, 0, 26 * up, space="SpineBone")
        p.add("SpineBone", -6 * up, 0, 4 * sin(f / 45 * TAU * 2) * up)
        p.add("TailBone", 0, 0, K(f, (1, 0), (46, 720, "lin")))
        loose(p, f, 0.8, 16, 26, 42)
    elif STAGE == "grown":  # beats its chest like a bell
        w = K(f, (1, 0), (6, 1), (36, 1), (45, 0))
        hits = (10, 18, 26)
        fist = K(f, (6, 1), (10, 0, "in"), (14, 1, "out"), (18, 0, "in"), (22, 1, "out"), (26, 0, "in"), (36, 0.6))
        at = (-0.30 + 0.62 * fist, -0.66 - 0.05 * fist, -0.26 + 0.18 * fist)
        p.reach("Left", tuple(a + (b - a) * w for a, b in zip(REST_L, at)), (-80 * w, -58 * w, 0), swivel=-24 * w)
        ring = rattle(f, *hits)
        p.tool(tuple(a + (b - a) * w for a, b in zip(REST_R, (0.86, -0.30, -0.05))), 80 * w, 0, -24 * w, space="SpineBone")
        p.shift("HipBone", z=-0.02 * H * w * (0.6 + 0.4 * fist))
        p.step("Left", 0.05 * H * w).step("Right", -0.05 * H * w)
        p.add("SpineBone", -9 * w - 4 * ring, 7 * w * (0.5 - fist)).add("HeadBone", -14 * w + 6 * ring, 5 * ring).add("JawBone", 16 * w * K(f, (8, 0), (11, 1), (30, 1), (38, 0)))
        p.add("TailBone", 0, 0, 24 * swing(f, 45, 3) * w)
        loose(p, f, 1.0, *hits)
    else:  # opens its arms wide, holds while the rings line up, one single ring
        w = K(f, (1, 0), (14, 1), (34, 1), (45, 0))
        ring = rattle(f, 22) + 0.6 * rattle(f, 25)
        p.reach("Left", tuple(a + (b - a) * w for a, b in zip(REST_L, (0.72, -0.38, 0.22))), (0, 30 * w, -12 * w))
        p.tool(tuple(a + (b - a) * w for a, b in zip(REST_R, (0.68, -0.42, 0.10))), -90, 0, 0, space="RootBone")
        p.shift("HipBone", z=-0.015 * H * K(f, (1, 0), (7, 1), (14, 0), (34, 0), (40, 0.7), (45, 0)))
        p.add("SpineBone", -9 * w + 1.5 * ring).add("HeadBone", -12 * w + 2.5 * ring).add("JawBone", 9 * K(f, (16, 0), (22, 1), (32, 0)))
        p.add("TailBone", 0, 0, 12 * swing(f, 45, 1.0))
        loose(p, f, 0.9, 22)
    return p


def eat(f):
    p = Pose()
    chew = sin((f - 13) / 26 * 3 * math.pi) ** 2 if 13 <= f <= 38 else 0
    gulp = K(f, (38, 0), (42, 1), (50, 0))
    up = K(f, (12, 0), (13, 1), (38, 1), (48, 0))
    if STAGE == "baby":  # first into the chest door, puzzled, then the mouth
        at = K(f, (1, REST_L), (5, (-0.42, -0.86, -0.28)), (8, (-0.42, -0.80, -0.28)), (13, (-0.30, -0.86, 0.30)), (38, (-0.30, -0.86, 0.30)), (47, REST_L))
        p.reach("Left", at, K(f, (1, (0, 0, 0)), (5, (-85, -45, 0)), (8, (-85, -45, 0)), (13, (-140, -40, 0)), (38, (-140, -40, 0)), (47, (0, 0, 0))))
        d = K(f, (1, 0), (5, 1), (9, 1), (13, 0))
        p.add("SpineBone", 9 * d + 5 * up, -20 * (d + up) * 0.8).add("HeadBone", 22 * d + 9 * up, 10 * d + 12 * up, 9 * K(f, (6, 0), (9, 1), (12, 0)))
        p.tool(REST_R, 90, space="SpineBone")
        p.add("TailBone", 0, 0, tick(f, 5) / 50 * 360)
    elif STAGE == "grown":  # flattens it on its knee, then eats the plate
        lay = K(f, (1, 0), (4, 1), (8, 1), (12, 0))
        p.step("Left", 0, -0.11 * H * lay, 0.075 * H * lay)
        p.shift("HipBone", z=-0.01 * H * lay, x=-0.03 * H * lay)
        p.reach("Left", K(f, (1, REST_L), (4, (-0.10, -0.62, -0.72)), (8, (-0.10, -0.62, -0.72)), (13, (-0.36, -0.64, 0.06)), (38, (-0.36, -0.64, 0.06)), (48, REST_L)),
                K(f, (1, (0, 0, 0)), (4, (-70, -20, 0)), (8, (-70, -20, 0)), (13, (-128, -48, 0)), (38, (-128, -48, 0)), (48, (0, 0, 0))))
        p.tool(K(f, (1, REST_R), (5, (0.05, -0.62, 0.12)), (8, (-0.05, -0.76, -0.22), "in"), (10, (0.0, -0.70, -0.15)), (17, REST_R)),
               K(f, (1, 0), (5, 80), (8, -6, "in"), (10, 8), (17, 0)), K(f, (1, 0), (5, 34), (10, 34), (17, 0)), space="SpineBone")
        p.add("SpineBone", 17 * lay + 4 * up, 6 * lay - 7 * up).add("HeadBone", 14 * lay + 6 * up, 5 * up)
        p.add("TailBone", 0, 0, 10 * swing(f, 50, 2))
        loose(p, f, 1.0, 8)
    else:  # toasts it over the star furnace, then eats it with two fingers
        shake = 0.012 * sin(f * 1.5) * K(f, (5, 0), (6, 1), (9, 1), (10, 0))
        at = K(f, (1, REST_L), (5, (-0.16, -0.76, -0.34)), (9, (-0.16, -0.76, -0.34)), (13, (-0.20, -0.62, 0.04)), (38, (-0.20, -0.62, 0.04)), (49, REST_L))
        p.reach("Left", (at[0], at[1] + shake, at[2]), K(f, (1, (0, 0, 0)), (5, (0, -48, 0)), (9, (0, -48, 0)), (13, (-18, -62, 0)), (38, (-18, -62, 0)), (49, (0, 0, 0))), swivel=0)
        p.tool(REST_R, -90)
        look = K(f, (1, 0), (5, 1), (9, 1), (13, 0))
        p.add("SpineBone", 3 * look + 2 * up, -5 * up).add("HeadBone", 12 * look + 7 * up, 8 * up)
        p.add("TailBone", 0, 0, 7 * swing(f, 50, 1))
    p.add("JawBone", pick(baby=26, grown=20, apex=13) * max(chew, K(f, (8, 0), (11, 0.9), (13, 0)))).add("HeadBone", -4 * chew - pick(baby=26, grown=20, apex=14) * gulp)
    p.add("SpineBone", -4 * gulp)
    return p


# ---------------------------------------------------------------- combat clips
def free(f):  # winds back in three ticks, short knock, looks whether it broke
    p = Pose()
    w = K(f, (1, 0), (2, 0.4), (3, 0.4), (4, 0.75), (5, 1), (7, 0, "lin"), (24, 0))
    h = K(f, (5, 0), (7, 1, "lin"), (11, 0.92), (17, 0.3), (24, 0))
    look = K(f, (12, 0), (15, 1), (20, 1), (24, 0))
    a0 = REST_A
    back, front = pick(baby=((0.45, 0.10, 0.45), (0.10, -0.95, 0.02)), grown=((0.45, 0.10, 0.42), (-0.05, -0.96, -0.10)), apex=((0.35, -0.30, 0.10), (0.05, -0.92, -0.12)))
    at = tuple(r + (b - r) * w + (g - r) * h for r, b, g in zip(REST_R, back, front))
    p.tool(at, a0 + (pick(baby=125, grown=118, apex=48) - a0) * w + (pick(baby=8, grown=-14, apex=0) - a0) * h, 10 * h, space="SpineBone")
    p.add("SpineBone", -6 * w + 8 * h + 5 * look, -24 * w + 30 * h).add("HipBone", 0, -8 * w + 10 * h).add("HeadBone", 3 * w - 2 * h + 10 * look, 20 * w - 28 * h - 8 * look, 8 * look)
    p.shift("HipBone", y=(0.02 * w - 0.045 * h) * H, z=-0.02 * H * (w + h))
    p.step("Right", 0, -0.07 * H * h, 0.05 * H * K(f, (5, 0), (7, 1), (8, 0)))
    p.reach("Left", tuple(r + (b - r) * max(w, h) for r, b in zip(REST_L, (0.45, -0.55, -0.42))), (-35 * max(w, h) if STAGE != "apex" else 0, 0, 0))
    p.add("JawBone", 14 * h)
    loose(p, f, 1.0, 2, 7)
    return p


def melee(f):  # winds up like a spring, lets go, wobbles to a stop
    p = Pose()
    w = K(f, (1, 0), (2, 0.35), (3, 0.35), (4, 0.7), (5, 0.8), (6, 1), (8, 0, "lin"), (24, 0))
    h = K(f, (6, 0), (8, 1, "lin"), (12, 1.12, "out"), (24, 0))
    wob = sin((f - 13) * 1.25) * K(f, (12, 0), (13, 1), (24, 0))
    big = max(w, min(h, 1))
    at = tuple(r + (b - r) * big for r, b in zip(REST_R, pick(baby=(0.55, -0.80, 0.02), grown=(0.35, -0.86, -0.22), apex=(0.35, -0.80, -0.22))))
    p.tool(at, REST_A + (pick(baby=12, grown=6, apex=-4) - REST_A) * big, -12 * w + 10 * h, 0, space="SpineBone")
    turnw, turnh = pick(baby=(105, 62), grown=(84, 54), apex=(76, 50))
    p.add("HipBone", 0, -30 * w + 24 * h + 3 * wob).add("SpineBone", 4 * big, -turnw * w + turnh * h + 9 * wob, 5 * wob)
    p.add("HeadBone", 0, 62 * w - 46 * h - 6 * wob, -6 * wob).add("JawBone", 18 * h)
    p.shift("HipBone", y=(0.03 * w - 0.05 * h) * H, z=-pick(baby=0.016, grown=0.035, apex=0.035) * H * big)
    hop = K(f, (6, 0), (7, 1), (8, 0))
    p.step("Right", 0, -0.11 * H * min(h, 1), 0.06 * H * hop, 0, 14 * h)
    p.step("Left", 0.02 * H * big, 0.03 * H * h, 0, 0, 0)
    p.reach("Left", tuple(r + (b - r) * big for r, b in zip(REST_L, (0.72, -0.25, -0.30))), (0, 0, -40 * big if STAGE != "apex" else 0))
    p.add("TailBone", 12 * h, 0, 22 * w - 26 * h)
    loose(p, f, 1.2, 2, 4, 12)
    return p


def ranged(f):  # heat gathers in the chest, the open left hand throws it out
    p = Pose()
    c = K(f, (1, 0), (4, 0.6), (5, 0.6), (8, 1), (10, 0, "lin"), (24, 0))
    b = K(f, (8, 0), (10, 1, "lin"), (14, 1), (18, 0.45), (24, 0))
    hum = 0.010 * sin(f * 2.4) * c
    chest = pick(baby=(-0.38, -0.72, -0.40), grown=(-0.24, -0.58, -0.32), apex=(-0.12, -0.60, -0.36))
    out = pick(baby=(0.05, -0.97, 0.12), grown=(0.0, -0.98, 0.05), apex=(0.02, -0.98, 0.02))
    at = tuple(r + (q - r) * c + (o - r) * b + hum for r, q, o in zip(REST_L, chest, out))
    base = (-86, -100) if STAGE != "apex" else (0, -72)
    p.reach("Left", at, (base[0] * c + base[1] * min(b, 1) * (1 if STAGE != "apex" else 1), -52 * c, 0))
    p.tool(tuple(r + (q - r) * max(c, b) * 0.5 for r, q in zip(REST_R, (0.62, 0.10 if STAGE != "apex" else REST_R[1], -0.55))), REST_A + pick(baby=10, grown=12, apex=0) * c, space="RootBone" if STAGE == "apex" else "SpineBone")
    slam = K(f, (15, 0), (17, 1, "in"), (19, 0.2), (24, 0))
    p.add("SpineBone", 7 * c - 9 * b + 7 * slam, 16 * c - 26 * b).add("HipBone", 0, 6 * c - 8 * b).add("HeadBone", 9 * c + 5 * b, -8 * c + 30 * b)
    p.add("JawBone", 6 * c + 18 * b)
    p.shift("HipBone", y=(-0.015 * c + 0.05 * b) * H, z=-pick(baby=0.015, grown=0.03, apex=0.03) * H * max(c, b))
    p.step("Right", 0, 0.08 * H * b, 0.03 * H * K(f, (8, 0), (9, 1), (10, 0)))
    p.add("TailBone", -8 * b, 0, 10 * sin(f * 1.2) * c)
    loose(p, f, 1.1, 10, 17)
    return p


def aoe(f):  # lifts the tool overhead, hits the floor
    p = Pose()
    r = K(f, (1, 0), (3, 0.35), (4, 0.35), (6, 0.75), (7, 0.75), (8, 1), (9, 1), (11, 0, "lin"), (24, 0))
    s = K(f, (9, 0), (11, 1, "lin"), (16, 1), (24, 0))
    high = pick(baby=(0.35, -0.35, 0.82), grown=(0.30, -0.42, 0.78), apex=(0.32, -0.62, 0.55))
    low = pick(baby=(0.10, -0.90, -0.60), grown=(0.10, -0.75, -1.40), apex=(0.10, -0.80, -0.95))
    at = tuple(q + (h - q) * r + (l - q) * s for q, h, l in zip(REST_R, high, low))
    p.tool(at, REST_A + (pick(baby=108, grown=122, apex=112) - REST_A) * r + (pick(baby=-60, grown=-48, apex=-65) - REST_A) * s, 6 * s)
    p.reach("Left", tuple(q + (h - q) * r + (l - q) * s for q, h, l in zip(REST_L, (0.50, -0.35, 0.70), (0.60, 0.10, -0.62))),
            (0, 0, 0) if STAGE == "apex" else (-150 * r, 0, -30 * s))
    p.add("SpineBone", -13 * r + pick(baby=27, grown=40, apex=27) * s, 0, pick(baby=0, grown=-13, apex=0) * s).add("HipBone", -3 * r + pick(baby=11, grown=20, apex=11) * s).add("HeadBone", -9 * r - pick(baby=14, grown=24, apex=14) * s).add("JawBone", 8 * r + 22 * s)
    jump = K(f, (5, 0), (8, 1), (9, 1), (11, 0, "in"))
    p.shift("RootBone", z=pick(baby=0.12, grown=0.05, apex=0.0) * H * jump)
    p.shift("HipBone", y=(0.01 * r + 0.02 * s) * H, z=(-0.01 * r - pick(baby=0.022, grown=0.076, apex=0.10) * s + 0.02 * rattle(f, 12)) * H)
    p.step("Left", 0.03 * H * s, -0.05 * H * s).step("Right", -0.03 * H * s, 0.06 * H * s, 0, 12 * s)
    p.add("TailBone", 20 * s - 8 * r)
    loose(p, f, 1.4, 3, 6, 11, 14)
    return p


def ultimate(f):  # points up, stops the sky with one finger, brings the hammer down, blows on its thumb
    p = Pose()
    point = K(f, (1, 0), (4, 0.6), (5, 0.6), (9, 1), (18, 1), (21, 0, "in"))
    r = K(f, (12, 0), (18, 1), (19, 1), (22, 0, "lin"))
    s = K(f, (19, 0), (22, 1, "lin"), (26, 1), (33, 0))
    blow = K(f, (25, 0), (29, 1), (33, 1), (36, 0.0))
    stir = K(f, (8, 0), (9, 1), (12, 1), (13, 0))
    sky = (0.12 + 0.12 * sin(f * 1.5) * stir, -0.30 + 0.12 * cos(f * 1.5) * stir, 0.93)
    mouth = pick(baby=(-0.30, -0.86, 0.22), grown=(-0.36, -0.66, 0.02), apex=(-0.20, -0.66, -0.06))
    at = tuple(q + (a - q) * point + (b - q) * blow + (c - q) * max(0, s - blow) for q, a, b, c in zip(REST_L, sky, mouth, (0.6, 0.1, -0.62)))
    hand = (-90 * point - 18 * blow, -55 * blow, 0) if STAGE == "apex" else (-175 * point - 125 * blow, -46 * blow, 0)
    p.reach("Left", at, hand)
    high = pick(baby=(0.35, -0.35, 0.82), grown=(0.30, -0.42, 0.78), apex=(0.32, -0.62, 0.55))
    low = pick(baby=(0.10, -0.90, -0.60), grown=(0.10, -0.75, -1.40), apex=(0.10, -0.80, -0.95))
    p.tool(tuple(q + (h - q) * r + (l - q) * s for q, h, l in zip(REST_R, high, low)),
           REST_A + (pick(baby=108, grown=122, apex=112) - REST_A) * r + (pick(baby=-60, grown=-48, apex=-65) - REST_A) * s, 6 * s)
    p.add("SpineBone", -10 * max(point, r) + pick(baby=27, grown=40, apex=27) * s, 6 * point - 5 * blow, pick(baby=0, grown=-13, apex=0) * s).add("HipBone", pick(baby=11, grown=20, apex=11) * s).add("HeadBone", -22 * point * (1 - s) - 14 * s + 8 * blow, 6 * blow)
    p.add("JawBone", 10 * K(f, (17, 0), (20, 1), (24, 1), (27, 0)) * 2 + 9 * K(f, (28, 0), (30, 1), (32, 1), (34, 0)))
    jump = K(f, (14, 0), (18, 1), (20, 1), (22, 0, "in"))
    p.shift("RootBone", z=pick(baby=0.24, grown=0.12, apex=0.05) * H * jump)
    p.shift("HipBone", y=0.02 * H * s, z=(-pick(baby=0.022, grown=0.076, apex=0.10) * s + 0.02 * rattle(f, 23)) * H)
    p.step("Left", 0.03 * H * s, -0.05 * H * s, 0, 18 * jump).step("Right", -0.03 * H * s, 0.06 * H * s, 0, 12 * s + 18 * jump)
    p.add("TailBone", 18 * s - 8 * r, 0, 10 * sin(f * 0.8) * point)
    loose(p, f, 1.4, 4, 9, 22, 25)
    return p


# ---------------------------------------------------------------- egg
def egg_idle(f):
    lean = K(tick(f, 10, 4) / 10, (0, 0), (1, 1), (2, 0), (3, -1), (4, 0))
    return Pose().add("ShellBone", 1.2 * rattle(f, 7, 17, 27, 37), 3 * lean, 4 * lean + 1.2 * rattle(f, 7, 17, 27, 37))


def egg_wobble(f):
    rock = K(f, (1, 0), (3, 15), (5, 15), (8, -13), (10, -13), (13, 9), (15, 9), (18, -5), (20, -5), (24, 0))
    hop = K(f, (5, 0), (7, 1, "out"), (9, 0, "in"), (15, 0), (17, 0.5, "out"), (19, 0, "in"))
    p = Pose().add("ShellBone", 2.5 * rattle(f, 9, 19), 12 * K(f, (8, 0), (10, 1), (15, 1), (18, 0)), rock)
    return p.shift("RootBone", z=0.06 * H * hop).add("RootBone", 0, 0, 0.25 * rock * hop)


def egg_hatch(f):
    k = K(f, (1, 0), (15, 1, "in"), (17, 1), (19, 0), (30, 0))
    p = Pose().add("ShellBone", 4 * k * sin(f * 2.9), K(f, (3, 0), (17, 330, "in"), (19, 360, "out"), (30, 360)), 6 * k * sin(f * 2.2) + 5 * K(f, (18, 0), (21, 1), (25, -0.5), (30, 0)))
    return p.shift("RootBone", z=H * K(f, (15, 0), (18, 0.10, "out"), (22, 0, "in"), (25, 0.02), (28, 0)))


mark = lambda c, t: (("Charge", c), ("TriggerVFX", t))
if STAGE == "egg":
    CLIPS = [("Egg_Idle", 40, egg_idle, ()), ("Egg_Wobble", 24, egg_wobble, ()), ("Egg_Hatch", 30, egg_hatch, (("TriggerVFX", 18),))]
else:
    CLIPS = [("Idle", 60, idle, ()), ("Walk", 30, walk, ()), ("Run", 20, run, ()), ("Happy", 45, happy, ()), ("Eat", 50, eat, ()),
             ("Ability_Free", 24, free, mark(1, 7)), ("Ability_Melee", 24, melee, mark(1, 8)), ("Ability_Ranged", 24, ranged, mark(1, 10)),
             ("Ability_AoE", 24, aoe, mark(1, 11)), ("Ability_Ultimate", 36, ultimate, mark(5, 22))]
LOOPS = {"Idle", "Walk", "Run", "Happy", "Egg_Idle"}

for a in list(bpy.data.actions):
    bpy.data.actions.remove(a)
actions = [clip(*c) for c in CLIPS]

# ---------------------------------------------------------------- numbers: floor, loops, jumps between frames
meshes = [o for o in scene.objects if o.type == "MESH"]
bone_pts = {}
for o in meshes:
    for v in o.data.vertices:
        g = o.vertex_groups[v.groups[0].group].name
        bone_pts.setdefault((o.name.replace(NAME, "Body"), g), []).append((*(o.matrix_world @ v.co), 1))
bone_pts = {k: np.array(v) for k, v in bone_pts.items()}
for (action, length), (cname, _, fn, _) in zip(actions, CLIPS):
    rig.animation_data.action = action
    low, jump, last, tools = (9, "", 0), (0, "", 0), {}, []
    for f in range(1, length + 1):
        scene.frame_set(f)
        for (part, b), pts in bone_pts.items():
            z = (pts @ np.array(rig.pose.bones[b].matrix @ BONE[b].matrix_local.inverted()).T)[:, 2].min()
            if part == getattr(globals().get("TOOL"), "name", None):
                tools.append(z)
            if z < low[0] and part != "LooseBolt":
                low = (z, part + ":" + b, f)
        for pb in rig.pose.bones:
            q = pb.matrix_basis.to_quaternion()
            if pb.name in last:
                deg = math.degrees(last[pb.name].rotation_difference(q).angle)
                deg = min(deg, 360 - deg)
                if deg > jump[0] and pb.name not in ("TailBone",):
                    jump = (deg, pb.name, f)
            last[pb.name] = q
    seam = 0
    if cname in LOOPS:
        a, b = solve(fn(1)), solve(fn(length + 1))
        for n in ORDER:
            deg = math.degrees(a[n][0].to_quaternion().rotation_difference(b[n][0].to_quaternion()).angle)
            seam = max(seam, min(deg, 360 - deg))
    print(f"CLIP {cname:17} lowest {low[0]:+.3f} {low[1]} @{low[2]} | biggest turn {jump[0]:.0f} deg {jump[1]} @{jump[2]} | loop seam {seam:.1f} | tool low {min(tools, default=0):.2f} @{int(np.argmin(tools)) + 1 if tools else 0}")

# ---------------------------------------------------------------- export
anim_dir = os.path.join(FOLDER, "animations")
os.makedirs(anim_dir, exist_ok=True)
for action, length in actions:
    rig.animation_data.action = action
    scene.frame_start, scene.frame_end = 1, length
    bpy.ops.object.select_all(action="DESELECT")
    rig.select_set(True)
    bpy.context.view_layer.objects.active = rig
    bpy.ops.export_scene.fbx(filepath=os.path.join(anim_dir, action.name + ".fbx"), use_selection=True, global_scale=0.01, apply_unit_scale=True,
                             add_leaf_bones=False, bake_anim=True, bake_anim_use_all_actions=False, bake_anim_use_nla_strips=False, bake_anim_simplify_factor=0.0)
rig.animation_data.action = None
for pb in rig.pose.bones:
    pb.rotation_euler = pb.location = (0, 0, 0)
bpy.context.view_layer.update()
bpy.ops.wm.save_mainfile()
print("DONE", STAGE, len(actions), "clips")
