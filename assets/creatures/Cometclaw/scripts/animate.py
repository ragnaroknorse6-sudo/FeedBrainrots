"""Build every clip on the finished model and export one FBX per clip.
blender -b <Stage>.blend --python animate.py -- egg|baby|grown|apex

The locked rig has one bone per arm and per leg (no elbows or knees). Limbs therefore aim at their target and slide a little
in or out of the shell, so soles and planted claws stay where they stand. Claws stop where they touch each other."""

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
NAME = "Cometclaw_" + STAGE.title()
scene = bpy.context.scene
scene.render.fps = 30
rig = next(o for o in scene.objects if o.type == "ARMATURE")
H = {"egg": 3.0, "baby": 2.5, "grown": 3.5, "apex": 5.0}[STAGE]
TAU = 2 * math.pi
pick = lambda **k: k[STAGE]
sin, cos = math.sin, math.cos

BONE = rig.data.bones
HEAD = {b.name: b.head_local.copy() for b in BONE}
QUAT = {b.name: b.matrix_local.to_quaternion() for b in BONE}
ORDER = [b.name for b in BONE]
PARENT = {b.name: b.parent.name if b.parent else None for b in BONE}
Tr = Matrix.Translation
SIDES = (("Left", 1), ("Right", -1))


def turn(pyr):
    """(pitch, yaw, roll) degrees about the world axes: +pitch nose down, +yaw to its left, +roll tips to its left."""
    return Euler((math.radians(pyr[0]), math.radians(pyr[2]), math.radians(pyr[1])), "XYZ").to_matrix().to_4x4()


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


def thud(f, *stops, n=7):
    """The weight of the shell bouncing on after a hard stop."""
    return sum(cos((f - s) * 1.5) * (1 - (f - s) / n) ** 2 for s in stops if 0 <= f - s < n)


def mix(a, b, t):
    return tuple(x + (y - x) * t for x, y in zip(a, b))


# ---------------------------------------------------------------- pose solver
class Pose:
    def __init__(self):
        self.rot, self.move, self.foot, self.limb, self.ground = {}, {}, {}, {}, None

    def add(self, bone, pitch=0, yaw=0, roll=0):
        p, y, r = self.rot.get(bone, (0, 0, 0))
        self.rot[bone] = (p + pitch, y + yaw, r + roll)
        return self

    def shift(self, bone, x=0, y=0, z=0):
        """Studs."""
        self.move[bone] = Vector(self.move.get(bone, (0, 0, 0))) + Vector((x, y, z))
        return self

    def step(self, side, x=0, y=0, z=0, pitch=0, yaw=0):
        """Foot target: offset in studs from its place on the floor (x outward), and the angle of the sole."""
        self.foot[side] = (x, y, z, pitch, yaw)
        return self

    def leg(self, side, pitch=0, out=0, tuck=0):
        """Free leg: swung from the hip, pulled in by tuck studs."""
        self.foot[side] = ("free", pitch, out, tuck)
        return self

    def arm(self, side, lift=0, inward=0, out=0, claw=(0, 0, 0), slide=0, meet=None):
        """Degrees: lift forward and up (0 hangs, 90 straight ahead), swing inward, away from the body. claw: (pitch, inward, roll)
        on top of the arm. slide: studs. meet: gap in studs kept to the middle plane, so two claws clap instead of crossing."""
        self.limb[side] = ("free", lift, inward, out, claw, slide, meet)
        return self

    def arms(self, *a, **k):
        for s, _ in SIDES:
            self.arm(s, *a, **k)
        return self

    def plant(self, side, x=0, y=0, z=0, claw=(0, 0, 0)):
        """Claw standing on the floor: offset in studs from straight below its rest place (x outward)."""
        self.limb[side] = ("plant", x, y, z, claw)
        return self


def corners(bone):
    pts = [v.co for v in main.data.vertices if owner[v.index] == bone]
    low = min(p.z for p in pts)
    pts = [p for p in pts if p.z < low + 0.05 * H]
    return [max(pts, key=lambda p, a=a: p.x * cos(a) + p.y * sin(a) - p.z * 0.6).copy() for a in np.linspace(0, TAU, 12, endpoint=False)]


ident = lambda m: m.to_3x3().to_4x4()


def lowest(D, bones):
    return min((float((PTS[b] @ np.array(D[b])[:3].T)[:, 2].min()), b) for b in bones)


def solve(p):
    """Pose -> rotation and move of every bone in rest axes."""
    d, D = {}, {}

    def put(n, rot, move=Vector()):
        parent = D[PARENT[n]] if PARENT[n] else Matrix.Identity(4)
        d[n] = (rot, Vector(p.move.get(n, (0, 0, 0))) + move)
        D[n] = parent @ Tr(HEAD[n] + d[n][1]) @ rot @ Tr(-HEAD[n])

    def aim(up, tip, target, short, long):
        rest = HEAD[tip] - HEAD[up]
        want = D[PARENT[up]].inverted() @ target - HEAD[up]
        slide = max(-short * rest.length, min(long * rest.length, want.length - rest.length))
        put(up, rest.rotation_difference(want).to_matrix().to_4x4(), want.normalized() * slide)

    for n in ORDER:
        side = "Left" if n.startswith("Left") else "Right"
        q = 1 if side == "Left" else -1
        part = n.replace(side, "", 1)
        if n in D:
            continue
        foot = side + ("BackFoot" if part == "BackLeg" else "FrontFoot")
        if part == "BackLeg":
            t = p.foot.get(side, (0, 0, 0, 0, 0))
            if t[0] == "free":
                rest = (HEAD[foot] - HEAD[n]).normalized()
                r = turn((t[1], 0, -q * t[2]))
                put(n, r, -(r.to_3x3() @ rest) * t[3])
                put(foot, turn(p.rot.get(foot, (0, 0, 0))))
                continue
            r = turn((t[3], q * t[4], 0))
            ankle = HEAD[foot] + Vector((q * t[0], t[1], t[2]))
            low = min((ankle + r.to_3x3() @ (c - HEAD[foot])).z for c in SOLE[side])
            if low < 0:
                ankle.z -= low
            aim(n, foot, D["RootBone"] @ ankle, 0.75, 0.25)
            put(foot, ident(D[n]).inverted() @ ident(D["RootBone"]) @ r)
        elif part == "FrontLeg" and side in p.limb:
            t = p.limb[side]
            if t[0] == "plant":
                r = turn((t[4][0], -q * t[4][1], -q * t[4][2]))
                wrist = HEAD[foot] + Vector((q * t[1], t[2], 0))
                wrist.z = t[3] - float((PTS[foot][:, :3] @ np.array(r.to_3x3()).T)[:, 2].min() - (r.to_3x3() @ HEAD[foot]).z)
                aim(n, foot, D["RootBone"] @ wrist, 0.45, 0.32)
                put(foot, ident(D[n]).inverted() @ ident(D["RootBone"]) @ r)
                continue
            _, lift, inward, out, claw, slide, meet = t
            rest = (HEAD[foot] - HEAD[n]).normalized()

            def place(i):
                r = turn((-lift, -q * i, -q * out))
                put(n, r, (r.to_3x3() @ rest) * slide)
                put(foot, turn((-claw[0], -q * claw[1], -q * claw[2])))
                m = np.array(D["SpineBone"].inverted() @ D[foot])[:3]
                return float((PTS[foot] @ m.T)[:, 0].min() if q > 0 else -(PTS[foot] @ m.T)[:, 0].max())

            gap = place(inward)
            if meet is not None and gap < meet:
                lo, hi = inward - 140, inward  # open far enough, then close until the claws touch
                for _ in range(12):
                    mid = (lo + hi) / 2
                    lo, hi = (mid, hi) if place(mid) >= meet else (lo, mid)
                place(lo)
            under = lowest(D, [foot])[0]
            if under < 0 and p.ground is None:  # a hanging claw does not go through the floor
                d[n] = (d[n][0], d[n][1] + D[PARENT[n]].to_3x3().inverted() @ Vector((0, 0, -under)))
                D[n] = D[PARENT[n]] @ Tr(HEAD[n] + d[n][1]) @ d[n][0] @ Tr(-HEAD[n])
                D[foot] = D[n] @ Tr(HEAD[foot] + d[foot][1]) @ d[foot][0] @ Tr(-HEAD[foot])
        else:
            put(n, turn(p.rot.get(n, (0, 0, 0))))
    if p.ground is None:  # a tail that would dip into the floor bends up instead
        up = 0
        while lowest(D, ["TailBone"])[0] < 0 and up < 70:
            up += 2
            put("TailBone", turn((up, 0, 0)) @ turn(p.rot.get("TailBone", (0, 0, 0))))
    if p.ground is not None:  # lying body: rest its lowest point on the floor (blend 0..1)
        k, p.ground = p.ground, None
        z = lowest(D, PTS)[0]
        k = k if z > 0 else 1
        p.shift("RootBone", z=-z * k)
        d["RootBone"] = (d["RootBone"][0], Vector(p.move["RootBone"]))
        p.ground = 1
        p.shift("RootBone", z=z * k)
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
            m = q.inverted() @ d[n][0].to_quaternion() @ q
            e = m.to_euler("XYZ", prev[n]) if n in prev else m.to_euler("XYZ")
            prev[n] = e.copy()
            pb.rotation_euler = e
            pb.keyframe_insert("rotation_euler", frame=frame)
            pb.location = q.inverted() @ d[n][1]
            pb.keyframe_insert("location", frame=frame)
    for label, frame in markers:
        action.pose_markers.new(label).frame = frame
    return action, length


if STAGE != "egg":
    main = bpy.data.objects[NAME]
    owner = {v.index: main.vertex_groups[max(v.groups, key=lambda g: g.weight).group].name for v in main.data.vertices}
    PTS = {}
    for v in main.data.vertices:
        PTS.setdefault(owner[v.index], []).append((*v.co, 1))
    PTS = {k: np.array(v) for k, v in PTS.items()}
    SOLE = {s: corners(s + "BackFoot") for s, _ in SIDES}
    LEG = HEAD["LeftBackLeg"].z - HEAD["LeftBackFoot"].z
    ARM = (HEAD["LeftFrontFoot"] - HEAD["LeftFrontLeg"]).length
    HANG = PTS["LeftFrontFoot"][:, 2].min()  # how high the claws hang above the floor
    print("LEG", round(LEG, 2), "ARM", round(ARM, 2), "HANG", round(HANG, 2))


def wave(f, length, beats=1, lag=0):
    return sin((f - 1 - lag) / length * TAU * beats)


# ---------------------------------------------------------------- everyday clips
def idle(f):
    p = Pose()
    b = (1 - cos((f - 1) / 60 * TAU)) / 2
    lag = (1 - cos((f - 4) / 60 * TAU)) / 2  # the shell follows three frames later
    if STAGE == "baby":  # taps its claws together, looks at them, pleased
        w = K(f, (3, 0), (12, 1), (36, 1), (47, 0))
        tap = K(f, (12, 0), (15, 1, "in"), (18, 0.1), (21, 1, "in"), (24, 0.1), (27, 1, "in"), (36, 0.9))
        glad = K(f, (27, 0), (32, 1), (42, 1), (54, 0))
        p.arms(62 * w, 45 * w * tap, 5 * b, claw=(14 * w, 10 * w, 0), meet=0.004)
        p.shift("HipBone", z=-0.018 * H * b - 0.012 * H * w)
        p.add("SpineBone", 4 * w - 2 * lag, 0, 3 * glad * sin(f * 0.55)).add("HeadBone", 13 * w - 17 * glad, 0, 9 * glad * sin(f * 0.55 - 0.6) + 5 * w * (1 - glad))
        p.add("TailBone", 0, 16 * wave(f, 60, 4) * (0.35 + 0.65 * glad))
    elif STAGE == "grown":  # rolls its shoulders, cracks its neck left, then right
        r = K(f, (2, 0), (10, 1), (20, 1), (27, 0))
        a = (f - 2) / 25 * TAU
        left = K(f, (26, 0), (29, 1, "in"), (33, 1), (37, 0))
        right = K(f, (37, 0), (40, 1, "in"), (45, 1), (52, 0))
        p.shift("HipBone", z=-0.016 * H * b)
        p.add("SpineBone", -2.5 * lag - 6 * sin(a) * r, 0, 6 * cos(a) * r - 3 * left + 3 * right)
        for s, q in SIDES:
            p.arm(s, 4 + 14 * sin(a + 0.6) * r * q, 0, 5 + 8 * r + 2 * b, claw=(8 * r, 6 * (left + right), 0), slide=-0.05 * H * r * (0.5 + 0.5 * cos(a + 0.4)))
        p.add("HeadBone", 5 * (left + right) - 2 * b, 8 * left - 8 * right, 27 * left - 27 * right)
        p.add("JawBone", 5 * K(f, (28, 0), (29, 1), (31, 0)) + 5 * K(f, (39, 0), (40, 1), (42, 0)))
        p.add("TailBone", 0, 10 * wave(f, 60, 2))
    else:  # breathes slowly, claws resting on the ground
        p.shift("HipBone", z=(-0.050 - 0.014 * b) * H)
        p.add("HipBone", 3).add("SpineBone", 5 - 3.5 * lag).add("HeadBone", -7 + 3 * b, K(f, (1, 0), (16, 11), (26, 11), (42, -11), (50, -11), (61, 0)))
        for s, q in SIDES:
            p.plant(s, 0.01 * H, -0.03 * H, claw=(-4, 0, 0))
        p.add("JawBone", 4 * lag).add("TailBone", 0, 7 * wave(f, 60))
    return p


def gait(p, u, stride, lift, stance, toe, phase=0.5):
    for side, ph in (("Left", 0.0), ("Right", phase)):
        c = (u + ph) % 1
        if c < stance:
            y, z, pitch = -stride + 2 * stride * c / stance, 0, K(c / stance, (0, -toe * 0.5), (0.15, 0.0), (0.7, 0.0), (1, toe))
        else:
            s = (c - stance) / (1 - stance)
            y = stride - 2 * stride * s * s * (3 - 2 * s)
            z, pitch = lift * sin(math.pi * s), toe * (1 - s) - toe * 0.5 * s
        p.step(side, 0, y, z, pitch)


def fore(p, side, c, stride, lift, stance, base=0.0, out=0.0, tilt=0):
    """One claw walking: planted for stance of its cycle c (0..1), then swung forward."""
    c %= 1
    if c < stance:
        p.plant(side, out, base - stride + 2 * stride * c / stance, 0, claw=(tilt, 0, 0))
    else:
        s = (c - stance) / (1 - stance)
        p.plant(side, out + 0.02 * H * sin(math.pi * s), base + stride - 2 * stride * s * s * (3 - 2 * s), lift * sin(math.pi * s), claw=(tilt + 16 * sin(math.pi * s), 0, 0))


def walk(f):
    p = Pose()
    u = (f - 1) / 30
    s, c = sin(u * TAU), cos(u * TAU)
    sl, cl = sin((u - 0.1) * TAU), cos((u - 0.1) * TAU)  # shell, three frames later
    bob = 1 + cos(u * 2 * TAU)
    if STAGE == "baby":  # waddles; the big head tips it forward, the claws catch it, on it goes
        gait(p, u, 0.42 * LEG, 0.34 * LEG, 0.6, 20)
        trip = K(f, (13, 0), (19, 1, "in"), (22, 1), (29, 0))
        p.shift("HipBone", x=0.022 * H * s, z=-0.010 * H * bob - 0.02 * H * trip, y=-0.01 * H * trip)
        p.add("HipBone", 13 * trip, 8 * c, 9 * s).add("SpineBone", 3 + 17 * trip, -12 * cl, -3 * sl).add("HeadBone", 13 * trip - 3, 5 * c, -7 * sl)
        for side, q in SIDES:
            p.arm(side, 12 + 60 * trip - 12 * q * c * (1 - trip), 0, 18 + 6 * q * s, claw=(18 * trip, 0, 0))
        p.add("JawBone", 12 * trip).add("TailBone", 14 * trip, 14 * s)
    elif STAGE == "grown":  # swagger, the claws drag behind
        gait(p, u, 0.36 * LEG, 0.24 * LEG, 0.6, 16)
        p.shift("HipBone", x=0.022 * H * s, z=-0.045 * H - 0.008 * H * bob)
        p.add("HipBone", 6, 9 * c, 5 * s).add("SpineBone", 11, -13 * cl, -8 * sl).add("HeadBone", -14, 5 * c, 4 * sl)
        for side, q in SIDES:
            p.plant(side, 0.01 * H, 0.03 * H - 0.055 * H * q * cl, 0.0, claw=(-24 - 5 * q * c, 0, 0))
        p.add("TailBone", 0, 18 * s)
    else:  # heavy, each claw planted like a pillar
        gait(p, u, 0.26 * LEG, 0.20 * LEG, 0.62, 12)
        p.shift("HipBone", x=0.013 * H * s, z=-0.055 * H - 0.007 * H * bob)
        p.add("HipBone", 4, 5 * c, 3 * s).add("SpineBone", 7, -7 * cl, -5 * sl).add("HeadBone", -10, 3 * c, 3 * sl)
        fore(p, "Right", u + 0.04, 0.075 * H, 0.07 * H, 0.62, -0.05 * H)
        fore(p, "Left", u + 0.54, 0.075 * H, 0.07 * H, 0.62, -0.05 * H)
        p.add("TailBone", 0, 10 * s)
    return p


def run(f):
    p = Pose()
    u = (f - 1) / 20
    s, c = sin(u * TAU), cos(u * TAU)
    if STAGE == "baby":  # has fallen on its belly and slides, the legs still running
        p.add("RootBone", 74, 5 * s, 7 * c).add("SpineBone", -5 + 2 * s, 5 * c, 0).add("HeadBone", -34 + 4 * sin(u * 2 * TAU), 5 * s)
        for side, q in SIDES:
            p.leg(side, 38 * sin(u * 2 * TAU) * q, 6, 0.02 * H)
            p.add(side + "BackFoot", 30 + 20 * cos(u * 2 * TAU) * q)
            p.arm(side, 118 + 6 * q * s, 0, 30 + 8 * q * c, claw=(18, 0, 0))
        p.add("JawBone", 12).add("TailBone", -28, 24 * sin(u * 2 * TAU))
        p.ground = 1
    elif STAGE == "grown":  # gallops on its knuckles: both claws, then both feet
        push = (u + 0.5) % 1
        gait(p, push, 0.55 * LEG, 0.45 * LEG, 0.45, 30, phase=0.06)
        for side, q in SIDES:
            fore(p, side, u + 0.03 * q, 0.13 * H, 0.10 * H, 0.45, -0.16 * H, tilt=-10)
        pitch, low = 24 + 12 * sin((u - 0.02) * TAU), cos((u - 0.12) * TAU)
        p.shift("HipBone", z=(-0.06 + 0.035 * sin((u + 0.55) * TAU)) * H, y=0.02 * H * c)
        p.add("HipBone", 0.45 * pitch).add("SpineBone", 0.55 * pitch + 4 * low, 0, 2 * s).add("HeadBone", -0.85 * pitch - 3 * low, 0, 0)
        p.add("JawBone", 7).add("TailBone", -10 + 14 * low, 6 * s)
    else:  # charges behind both claws like a snow plough
        gait(p, u, 0.40 * LEG, 0.24 * LEG, 0.5, 24)
        shake = 0.004 * H * sin(f * 2.3)
        p.shift("HipBone", z=-0.075 * H - 0.008 * H * cos(u * 2 * TAU), x=0.01 * H * s)
        p.add("HipBone", 13, 5 * c, 0).add("SpineBone", 17 + 2 * sin(u * 2 * TAU - 0.9), -5 * c, 2 * s).add("HeadBone", -24, 0, 0)
        for side, q in SIDES:
            p.plant(side, -0.055 * H, -0.23 * H + shake * q - 0.012 * H * q * c, 0, claw=(20, 28, 0))
        p.add("JawBone", 9).add("TailBone", -12, 11 * s)
    return p


def happy(f):
    p = Pose()
    if STAGE == "baby":  # hops, lands on its back and spins like a top, rolls up again
        down = K(f, (5, 0), (12, 1, "in"), (35, 1), (42, 0))
        crouch = K(f, (1, 0), (4, 1), (6, 0), (41, 0), (43, 0.7), (46, 0))
        spin = K(f, (11, 0), (24, 660, "lin"), (36, 1080, "out"))
        air = 0.16 * H * max(0, K(f, (4, 0), (8, 1, "out"), (12, 0, "in"))) + 0.05 * H * K(f, (35, 0), (38, 1), (42, 0))
        rock = K(f, (12, 0), (14, 1), (34, 1), (36, 0))
        p.add("RootBone", -84 * down + 5 * sin(f * 0.9) * rock, spin, 0).shift("RootBone", z=air)
        p.shift("HipBone", z=-0.04 * H * crouch)
        p.add("SpineBone", 12 * rock).add("HeadBone", 20 * rock, 0, 7 * sin(f * 0.8) * rock).add("JawBone", 13 * down)
        for side, q in SIDES:
            kick = sin(f * 1.05 + (0 if q > 0 else math.pi))
            if down > 0.02:
                p.leg(side, (-34 + 26 * kick) * down, 12 * down, 0.03 * H * down)
            p.arm(side, (55 + 18 * kick) * max(down, crouch), 0, 40 * down, claw=(12 * down, 0, 0))
        p.add("TailBone", -20 * down, 16 * wave(f, 45, 6))
        if down > 0:
            p.ground = K(f, (5, 0), (11, 1), (36, 1), (42, 0))
    elif STAGE == "grown":  # claps over its head and stamps, three times
        beat = ((f - 1) % 15) / 15
        n = (f - 1) // 15
        w = K(f, (1, 0), (6, 1), (40, 1), (46, 0))
        shut = K(beat * 15, (0, 0.25), (3, 0), (8, 1, "in"), (10, 1), (15, 0.25))
        hit = thud(f, 9, 24, 39)
        p.arms(148 * w, 60 * shut * w, (30 - 24 * shut) * w, claw=(6 * w, 0, 0), meet=0.006)
        p.shift("HipBone", z=(-0.02 * w - 0.022 * max(hit, 0)) * H)
        up = K(beat * 15, (1, 0), (5, 1), (8, 0, "in")) * w
        side, q = SIDES[n % 2]
        p.step(side, 0.01 * H * up, -0.03 * H * up, 0.10 * H * up, 10 * up)
        p.add("HipBone", 0, 0, -5 * q * up).add("SpineBone", -9 * w + 5 * hit, 0, -4 * q * up).add("HeadBone", -10 * w + 5 * hit, 0, 8 * q * up)
        p.add("JawBone", 14 * w * (0.5 + 0.5 * shut)).add("TailBone", 0, 22 * wave(f, 45, 3))
    else:  # slow, proud clap; the floor shakes
        def shut_at(a):
            return K(f, (a - 9, 0), (a, 1, "in"), (a + 4, 1), (a + 10, 0))
        w = K(f, (1, 0), (6, 1), (38, 1), (46, 0))
        shut = shut_at(14) + shut_at(33)
        hit = thud(f, 14, 33, n=9)
        p.arms(82 * w, (-34 + 95 * shut) * w, 0, claw=(4 * w, 12 * shut * w, 0), slide=-0.02 * H * shut, meet=0.008)
        p.shift("HipBone", z=(-0.022 * w * shut - 0.018 * hit) * H)
        p.step("Left", 0.02 * H * w).step("Right", 0.02 * H * w)
        p.add("SpineBone", -7 * w + 6 * shut + 3 * hit).add("HeadBone", -10 * w + 3 * shut + 3 * hit).add("JawBone", 9 * hit + 5 * w).add("TailBone", 5 * hit, 8 * wave(f, 45, 1))
    return p


def eat(f):
    p = Pose()
    chew = sin((f - 13) / 26 * 3 * math.pi) ** 2 if 13 <= f <= 38 else 0
    gulp = K(f, (38, 0), (42, 1), (50, 0))
    up = K(f, (1, 0), (10, 1), (37, 1), (46, 0))
    dip = K(f, (1, 0), (12, 1), (38, 0.75), (42, 0), (50, 0))
    if STAGE == "baby":  # holds the food in both claws, face first
        p.arms((60 + 5 * chew) * up, 45 * up, 0, claw=(38 * up, 18 * up, 0), slide=-0.20 * ARM * up, meet=0.075)
        p.shift("HipBone", z=-0.02 * H * up)
        p.add("SpineBone", 9 * dip).add("HeadBone", 21 * dip - 6 * chew, 0, 5 * sin(f * 0.6) * dip).add("TailBone", 0, 16 * wave(f, 50, 5) * up)
    elif STAGE == "grown":  # cracks it open on its own shell, then eats out of the claw
        crack = K(f, (1, 0), (5, 1), (6, 0.93), (8, 1.06, "in"), (10, 1), (13, 0))
        hold = K(f, (9, 0), (14, 1), (37, 1), (47, 0))
        p.arm("Right", 158 * crack + 88 * hold, 6 * crack + 40 * hold, -4 * crack, claw=(30 * crack + 30 * hold, 40 * hold, 0), slide=(-0.12 * crack - 0.22 * hold) * ARM, meet=-0.12)
        p.arm("Left", 60 * hold, 35 * hold, 0, claw=(25 * hold, 30 * hold, 0), slide=-0.1 * ARM * hold, meet=0.10)
        jolt = thud(f, 8)
        p.add("SpineBone", 9 * crack + 5 * hold + 5 * jolt, 0, 7 * crack).add("HeadBone", 8 * crack + 13 * hold - 5 * chew + 5 * jolt, -10 * hold, -8 * crack)
        p.shift("HipBone", z=(-0.015 * crack - 0.012 * hold - 0.012 * jolt) * H).add("TailBone", 0, 12 * wave(f, 50, 2))
    else:  # crushes it in one claw, catches the pieces in the other
        grab = K(f, (1, 0), (5, 1), (10, 1), (15, 0))
        squeeze = K(f, (5, 0), (8, 1, "in"), (10, 1), (13, 0))
        hold = K(f, (6, 0), (13, 1), (37, 1), (48, 0))
        p.arm("Left", 84 * grab + 1.6 * sin(f * 2.4) * squeeze, 18 * grab, 0, claw=(10 * grab, 22 * squeeze, 0), slide=-0.05 * ARM * grab, meet=0.05)
        p.arm("Right", 52 * grab * (1 - hold) + 80 * hold, 26 * max(grab, hold), 0, claw=(20 * grab * (1 - hold) + 36 * hold, 44 * hold, 0), slide=-0.28 * ARM * hold, meet=-0.15)
        p.add("SpineBone", 5 * grab + 7 * hold, 6 * grab - 7 * hold).add("HeadBone", 6 * grab + 12 * hold - 4 * chew, 9 * grab - 11 * hold)
        p.shift("HipBone", z=-0.018 * H * max(grab, hold)).add("TailBone", 0, 7 * wave(f, 50))
    p.add("JawBone", pick(baby=20, grown=18, apex=16) * max(chew, K(f, (9, 0), (12, 0.9), (13, 0)))).add("HeadBone", -pick(baby=30, grown=26, apex=22) * gulp).add("SpineBone", -5 * gulp)
    return p


# ---------------------------------------------------------------- combat clips
def free(f):  # one claw pulls back, a short punch, then it shakes the claw as if it hurt
    p = Pose()
    w = K(f, (1, 0), (5, 1), (6, 1), (8, 0, "lin"), (24, 0))
    h = K(f, (6, 0), (8, 1, "lin"), (11, 1), (15, 0.55), (20, 0.5), (24, 0))
    ow = K(f, (12, 0), (14, 1), (19, 1), (23, 0))
    p.arm("Right", -46 * w + 92 * h - 14 * ow, -4 * w + 22 * h, 16 * w + 6 * ow, claw=(-10 * w + 4 * h + 26 * sin(f * 2.1) * ow, 24 * sin(f * 2.1 + 1) * ow, 0), slide=(-0.12 * w + 0.16 * h * (1 - ow)) * ARM, meet=-0.35)
    p.arm("Left", 26 * max(w, h), 6 * h, 12 * w + 6 * h)
    p.add("HipBone", 0, -10 * w + 12 * h * (1 - ow)).add("SpineBone", -4 * w + 9 * h * (1 - ow), -22 * w + 30 * h * (1 - ow))
    p.add("HeadBone", 2 * w + 12 * ow, 22 * w - 28 * h * (1 - ow) - 16 * ow, 9 * ow).add("JawBone", 13 * h * (1 - ow) + 9 * ow)
    p.shift("HipBone", y=(0.025 * w - 0.05 * h * (1 - 0.6 * ow)) * H, z=-0.018 * H * (w + h))
    p.step("Right", 0, -0.07 * H * h, 0.05 * H * K(f, (6, 0), (7, 1), (8, 0))).step("Left", 0, 0.03 * H * h)
    p.add("TailBone", 0, 12 * w - 14 * h)
    return p


def melee(f):  # both claws wide, clap, dragged back by their weight
    p = Pose()
    w = K(f, (1, 0), (6, 1), (7, 1), (8, 0, "lin"), (24, 0))
    h = K(f, (7, 0), (8, 1, "lin"), (12, 1), (24, 0))
    drag = K(f, (12, 0), (17, 1), (24, 0))
    hit = thud(f, 8, n=6)
    for side, q in SIDES:
        p.arm(side, pick(baby=80, grown=72, apex=74) * w + 84 * h * (1 - drag) - 26 * drag, -72 * w + 100 * h * (1 - drag), 6 * w + 16 * drag, claw=(4 * w - 8 * drag, -10 * w + 14 * h * (1 - drag), 0), slide=0.10 * ARM * h * (1 - drag), meet=0.006)
    p.add("HipBone", -4 * w + 6 * h * (1 - drag)).add("SpineBone", -11 * w + 15 * h * (1 - drag) - 7 * drag + 3 * hit).add("HeadBone", -5 * w - 13 * h * (1 - drag) + 5 * drag + 3 * hit).add("JawBone", 7 * w + 17 * h * (1 - drag))
    p.shift("HipBone", y=(0.03 * w - 0.06 * h * (1 - drag) + 0.03 * drag) * H, z=(-0.02 * w - 0.028 * h) * H)
    lunge = h * (1 - 0.6 * drag)
    p.step("Right", 0.01 * H * w, -0.09 * H * lunge, 0.05 * H * K(f, (6, 0), (7, 1), (8, 0))).step("Left", 0.01 * H * w, 0.035 * H * lunge, 0, 8 * lunge)
    p.add("TailBone", 14 * w - 16 * h, 0)
    return p


def ranged(f):  # claws close round a growing light, thrown open to fire, the kick slides it backward
    p = Pose()
    c = K(f, (1, 0), (6, 1), (9, 1), (10, 0, "lin"), (24, 0))
    grow = K(f, (4, 0), (9, 1))
    b = K(f, (9, 0), (10, 0.7, "lin"), (12, 1, "out"), (15, 1), (24, 0))
    kick = K(f, (10, 0), (16, 1, "out"), (18, 1), (24, 0))
    hum = 1.4 * sin(f * 2.6) * c
    p.arms(74 * c + pick(baby=88, grown=82, apex=84) * b + hum, 60 * c - 26 * b, 0, claw=(8 * c + 10 * b, 18 * c - 24 * b, 0), slide=(-0.14 * c + 0.12 * b) * ARM, meet=(0.05 + 0.03 * grow) * H / 2.5 * 1.2)
    p.add("HipBone", 3 * c - 6 * b).add("SpineBone", 9 * c - 11 * b).add("HeadBone", 6 * c + 7 * b).add("JawBone", 4 * c + 19 * b)
    p.shift("RootBone", y=0.10 * H * kick)
    p.shift("HipBone", y=(-0.02 * c + 0.02 * b) * H, z=-0.024 * H * max(c, b))
    back = K(f, (17, 0), (20, 1), (23, 0))
    p.step("Left", 0.015 * H * b, -0.05 * H * b, 0, -8 * K(f, (10, 0), (12, 1), (18, 0))).step("Right", 0.015 * H * b, 0.05 * H * b, 0.02 * H * back)
    p.add("TailBone", 12 * c - 18 * b, 8 * sin(f * 1.3) * c)
    return p


def aoe(f):  # stands up on its back legs, both claws slam down, the shell bounces after them
    p = Pose()
    r = K(f, (1, 0), (8, 1), (9, 1), (11, 0, "lin"), (24, 0))
    s = K(f, (9, 0), (11, 1, "lin"), (17, 1), (24, 0))
    hit = thud(f, 11, n=9)
    base = -pick(baby=0.20, grown=0.17, apex=0.15) * H
    if s > 0.5 and f < 18:
        for side, q in SIDES:
            p.plant(side, -0.02 * H, base, 0, claw=(pick(baby=30, grown=28, apex=24), 8, 0))
    else:
        k = s if f >= 17 else 0
        p.arms(138 * r + 52 * k, 8 * r + 6 * k, 8 * r, claw=(16 * r + 16 * k, 0, 0), slide=0.05 * ARM * r, meet=0.02)
    p.add("HipBone", -9 * r + 14 * s).add("SpineBone", -11 * r + 20 * s + 5 * hit).add("HeadBone", -4 * r - 19 * s + 5 * hit).add("JawBone", 8 * r + 18 * s * K(f, (9, 0), (11, 1), (16, 0.2)))
    p.shift("HipBone", z=(0.02 * r - 0.062 * s - 0.016 * hit) * H, y=(0.03 * r - 0.02 * s) * H)
    toe = K(f, (3, 0), (8, 1), (9, 1), (11, 0, "in"))
    for side, q in SIDES:
        p.step(side, 0.02 * H * s, 0, 0, 14 * toe)
    p.add("TailBone", 12 * r - 10 * s + 8 * hit)
    return p


def ultimate(f):  # into the shell and up out of the picture, a point of light, lands as a comet, claws first
    p = Pose()
    hide = K(f, (1, 0), (6, 1), (18, 1), (20, 0))
    crouch = K(f, (1, 0), (6, 1), (8, 0, "in"))
    high = K(f, (6, 0), (12, 1, "in"), (18, 1), (22, 0, "in"))
    dive = K(f, (16, 0), (19, 1), (21, 1), (22, 0, "lin"))
    s = K(f, (21, 0), (22, 1, "lin"), (28, 1), (36, 0))
    hit = thud(f, 22, n=10)
    p.shift("RootBone", z=3.2 * H * high)
    p.add("RootBone", 0, K(f, (6, 0), (18, 720, "in")))
    if hide > 0 or dive > 0:
        for side, q in SIDES:
            p.leg(side, -28 * hide + 32 * dive, 0, (0.42 * LEG) * hide)
            p.arm(side, 40 * hide + 128 * dive, 30 * hide * (1 - dive) + 6 * dive, 0, claw=(30 * hide * (1 - dive), 24 * hide * (1 - dive), 0), slide=(-0.34 * hide + 0.1 * dive) * ARM, meet=0.02)
        if crouch > 0 and f <= 8:
            p.foot = {}
        p.shift("HeadBone", y=pick(baby=0.0, grown=0.10, apex=0.10) * H * hide * (1 - dive), z=-pick(baby=0.10, grown=0.03, apex=0.03) * H * hide * (1 - dive))
        p.add("HeadBone", 16 * hide * (1 - dive) - 16 * dive)
        p.shift("HipBone", z=-0.075 * H * crouch)
        p.add("HipBone", 16 * dive).add("SpineBone", 12 * crouch + 22 * dive)
    if s > 0:
        base = -pick(baby=0.20, grown=0.17, apex=0.15) * H
        if f <= 28:
            for side, q in SIDES:
                p.plant(side, 0.0, base, 0, claw=(pick(baby=30, grown=28, apex=24), 8, 0))
        else:
            p.arms(52 * s, 6 * s, 0, claw=(16 * s, 0, 0))
        for side, q in SIDES:
            p.step(side, 0.03 * H * s, (-0.05 if q > 0 else 0.06) * H * s, 0, 0 if q > 0 else 12 * s)
        p.add("HipBone", 15 * s).add("SpineBone", 22 * s + 5 * hit).add("HeadBone", -22 * s * K(f, (24, 0), (30, 1)) + 14 * s * K(f, (24, 1), (30, 0)) + 4 * hit)
        p.shift("HipBone", z=(-0.075 * s - 0.018 * hit) * H).add("JawBone", 14 * K(f, (28, 0), (31, 1), (33, 1), (36, 0)))
    p.add("TailBone", -14 * hide + 10 * hit)
    return p


# ---------------------------------------------------------------- egg
def egg_idle(f):  # shivers from the cold, twice, and tilts between
    lean = wave(f, 40)
    cold = K(f, (6, 0), (9, 1), (14, 0)) + K(f, (26, 0), (29, 1), (34, 0))
    return Pose().add("ShellBone", 1.5 * wave(f, 40, 2), 2 * lean, 3.5 * lean + 1.8 * sin(f * 2.7) * cold)


def egg_wobble(f):  # three knocks from inside, the last one makes it hop
    knock = lambda a, k: k * K(f, (a, 0), (a + 1, 1, "out"), (a + 3, -0.45), (a + 5, 0.18), (a + 7, 0))
    p = Pose().add("ShellBone", knock(2, -9) + knock(8, -11) + knock(14, -13), knock(8, 7), knock(2, 8) + knock(8, -9) + knock(14, 6))
    hop = K(f, (14, 0), (16, 1, "out"), (19, 0, "in"), (21, 0.18), (23, 0))
    return p.shift("RootBone", z=0.07 * H * hop).add("RootBone", 0, 0, 3 * hop)


def egg_hatch(f):  # shakes harder and harder, swells upward, bursts at 18, the rest settles
    k = K(f, (1, 0.1), (15, 1, "in"), (17, 1), (19, 0), (30, 0))
    p = Pose().add("ShellBone", 6 * k * sin(f * 2.9), 5 * k * sin(f * 1.7), 7 * k * sin(f * 2.3) + 7 * K(f, (18, 0), (20, 1), (24, -0.6), (28, 0.2), (30, 0)))
    return p.shift("ShellBone", z=H * K(f, (12, 0), (16, -0.012), (18, 0.09, "out"), (22, 0, "in"), (24, 0.015), (26, 0)))


mark = lambda c, t: (("Charge", c), ("TriggerVFX", t))
if STAGE == "egg":
    CLIPS = [("Egg_Idle", 40, egg_idle, ()), ("Egg_Wobble", 24, egg_wobble, ()), ("Egg_Hatch", 30, egg_hatch, (("TriggerVFX", 18),))]
else:
    CLIPS = [("Idle", 60, idle, ()), ("Walk", 30, walk, ()), ("Run", 20, run, ()), ("Happy", 45, happy, ()), ("Eat", 50, eat, ()),
             ("Ability_Free", 24, free, mark(1, 7)), ("Ability_Melee", 24, melee, mark(1, 8)), ("Ability_Ranged", 24, ranged, mark(1, 10)),
             ("Ability_AoE", 24, aoe, mark(1, 11)), ("Ability_Ultimate", 36, ultimate, mark(1, 22))]
LOOPS = {"Idle", "Walk", "Run", "Happy", "Egg_Idle"}

for a in list(bpy.data.actions):
    bpy.data.actions.remove(a)
actions = [clip(*c) for c in CLIPS]

# ---------------------------------------------------------------- numbers: floor, loops, start pose, jumps between frames
meshes = [o for o in scene.objects if o.type == "MESH"]
bone_pts = {}
for o in meshes:
    for v in o.data.vertices:
        g = o.vertex_groups[max(v.groups, key=lambda g: g.weight).group].name
        bone_pts.setdefault(g, []).append((*(o.matrix_world @ v.co), 1))
bone_pts = {k: np.array(v) for k, v in bone_pts.items()}
for (action, length), (cname, _, fn, _) in zip(actions, CLIPS):
    rig.animation_data.action = action
    low, jump, last, gap = (9, "", 0), (0, "", 0), {}, (9, 0)
    for f in range(1, length + 1):
        scene.frame_set(f)
        world = {}
        for b, pts in bone_pts.items():
            world[b] = pts @ np.array(rig.pose.bones[b].matrix @ BONE[b].matrix_local.inverted()).T
            z = world[b][:, 2].min()
            if z < low[0]:
                low = (z, b, f)
        if STAGE != "egg":
            to = np.array((rig.pose.bones["SpineBone"].matrix @ BONE["SpineBone"].matrix_local.inverted()).inverted()).T
            gap = min(gap, (float((world["LeftFrontFoot"] @ to)[:, 0].min() - (world["RightFrontFoot"] @ to)[:, 0].max()), f))
        for pb in rig.pose.bones:
            q = pb.matrix_basis.to_quaternion()
            if pb.name in last:
                deg = math.degrees(last[pb.name].rotation_difference(q).angle)
                deg = min(deg, 360 - deg)
                if deg > jump[0]:
                    jump = (deg, pb.name, f)
            last[pb.name] = q
    seam = 0
    a, b = solve(fn(1)), solve(fn(length + 1))
    if cname in LOOPS:
        for n in ORDER:
            deg = math.degrees(a[n][0].to_quaternion().rotation_difference(b[n][0].to_quaternion()).angle)
            seam = max(seam, min(deg, 360 - deg), (a[n][1] - b[n][1]).length * 100)
    print(f"CLIP {cname:17} lowest {low[0]:+.3f} {low[1]} @{low[2]} | biggest turn {jump[0]:.0f} deg {jump[1]} @{jump[2]} | loop seam {seam:.1f} | claw gap {gap[0]:+.2f} @{gap[1]}")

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
