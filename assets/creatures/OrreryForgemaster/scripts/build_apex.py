"""004 stage 4, Orrery Forgemaster. blender -b --factory-startup --python build_apex.py"""

import math
import os
import sys

import numpy as np
from mathutils import Matrix, Vector

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import body
import kit
import lib

lib.reset()
H = 6.0
ob = body.load_shape("apex", H, centre_y=True)
co = np.array([v.co for v in ob.data.vertices])
V, Z = Vector, Vector((0, 0, 1))
WRIST = -0.83
hands = {}
for s in (1, -1):
    h = co[(co[:, 0] * s > 0.9) & (co[:, 1] < WRIST - 0.12) & (co[:, 2] > 3.0)]
    hands[s] = (h.min(0) + h.max(0)) / 2
print("HANDS", hands[1].round(3), hands[-1].round(3), "MIN", co.min(0).round(2), "MAX", co.max(0).round(2))
HEAD_P, HEAD_N = V((0, -0.74, 4.60)), V((0, -0.686, 0.728)).normalized()
ARM = {s: (V((s * 0.80, 0, 4.436)), V((s * 0.16, 0, 0.987)).normalized()) for s in (1, -1)}
LEG = {s: (V((0, 0, 2.70)), V((-s * 0.80, 0, 0.60)).normalized()) for s in (1, -1)}
KNEE_P, KNEE_N = V((0, 0, 1.86)), V((0, 0.40, 0.917)).normalized()
WAIST, ELBOW, ANKLE, INNER, JAW = 3.73, 3.90, 0.47, 0.84, 5.20


def is_arm(c):
    s = 1 if c.x > 0 else -1
    if abs(c.x) < 0.98 and c.z < 3.45:  # tips of the hip plates
        return False
    return abs(c.x) > INNER and c.z > 3.12 and (c - ARM[s][0]).dot(ARM[s][1]) < 0


def is_head(c):
    return abs(c.x) < (0.47 if c.z > 5.38 else 0.37) and c.z > 4.5 and (c - HEAD_P).dot(HEAD_N) > 0


def label(c):
    s = 1 if c.x > 0 else -1
    side = "Left" if s > 0 else "Right"
    if is_head(c):
        return "JawBone" if c.z < JAW and c.y < -0.25 else "HeadBone"
    if is_arm(c):
        return side + ("Hand" if c.y < WRIST else "Forearm" if c.z < ELBOW else "Arm")
    if c.z < 3.6 and (c - LEG[s][0]).dot(LEG[s][1]) < 0:
        return side + ("Foot" if c.z < ANKLE else "Shin" if (c - KNEE_P).dot(KNEE_N) < 0 else "Leg")
    return "SpineBone" if c.z > WAIST else "HipBone"


cuts = [(HEAD_P, HEAD_N, lambda c: abs(c.x) < 0.5 and c.z > 4.4), (V((0, 0, JAW)), Z, lambda c: abs(c.x) < 0.47 and c.y < 0),
        (V((0, -0.25, 0)), V((0, 1, 0)), lambda c: abs(c.x) < 0.37 and 4.8 < c.z < JAW + 0.01), (V((0, 0, WAIST)), Z, lambda c: abs(c.x) < INNER),
        (V((0, 0, ANKLE)), Z, lambda c: c.z < 1.0), (KNEE_P, KNEE_N, lambda c: 1.3 < c.z < 2.5)]
for s in (1, -1):
    cuts += [(V((s * INNER, 0, 0)), V((1, 0, 0)), lambda c, s=s: c.x * s > 0.5 and 3.1 < c.z < 4.6), (*ARM[s], lambda c, s=s: c.x * s > 0.7 and 4.0 < c.z < 4.8),
             (V((0, 0, ELBOW)), Z, lambda c, s=s: c.x * s > 0 and is_arm(c)), (V((0, WRIST, 0)), V((0, 1, 0)), lambda c, s=s: c.x * s > 0 and is_arm(c)),
             (*LEG[s], lambda c, s=s: c.x * s > 0 and 2.3 < c.z < 3.73 and not is_arm(c))]
balls = [("HeadBone", (0, -0.05, 5.28), 0.30), ("SpineBone", (0, 0.05, WAIST), 0.34)]
wrists = {}
for s, side in ((1, "Left"), (-1, "Right")):
    wrists[s] = (float(hands[s][0]) * 0.96, WRIST, float(hands[s][2]) + 0.02)
    balls += [(side + "Forearm", (s * 1.21, 0.0, ELBOW), 0.19), (side + "Hand", wrists[s], 0.15), (side + "Leg", (s * 0.42, 0.0, 3.05), 0.32),
              (side + "Shin", (s * 0.63, 0.02, 1.84), 0.24), (side + "Foot", (s * 0.75, 0.05, ANKLE), 0.20)]
plates = body.split(ob, cuts, label, balls, 6300, {"HeadBone": 2.4, "JawBone": 2.2, "LeftHand": 2.0, "RightHand": 1.8, "LeftLeg": 0.8, "RightLeg": 0.8})
print("PLATES", sorted((o["bone"], lib.tris([o])) for o in plates if o.name.startswith("Body_")))
# the back sheet shows the rings here, so the back plate is painted instead
for o in plates:
    if o.name == "Body_SpineBone":
        me = o.data
        for p in me.polygons:
            if p.normal.y > 0.35 and abs(p.center.x) < 1.0:
                me.attributes["tone"].data[p.index].value = kit.NAMES.index("plate")

# ---------------------------------------------------------------- back orrery
RC = V((0, 0.98, 4.42))
tilt = lambda deg, axis: Matrix.Rotation(math.radians(deg), 3, axis)
hub = kit.Part("OrreryHub", "SpineBone")
hub.lathe([(0.52, -0.50), (0.52, -0.30), (0.40, -0.26), (0.40, -0.16), (0.27, -0.12), (0.27, 0.02), (0.15, 0.06), (0.13, 0.12)], 16,
          ["pale", "brass", "bronze", "pale", "bronze", "pale", "brass"], RC, (0, 1, 0), cap1=True)


def orrery(name, r, wide, half, n, rot, planets, spokes=0, studs=0):
    """Ring round the origin, moved by its object location, so a script can spin it about its own axis."""
    p = kit.Part(name, "SpineBone")
    ax = rot @ V((0, 1, 0))
    p.ring((0, 0, 0), r - wide, r, half, n, ax, "brass", "pale")
    on = lambda deg, rad: rot @ V((math.sin(math.radians(deg)) * rad, 0, math.cos(math.radians(deg)) * rad))
    for deg, tone, size in planets:
        p.ball(on(deg, r - wide / 2), size, 8, 6, tone)
    for k in range(spokes):
        a, b = on(45 + k * 360 / spokes, 0.24), on(45 + k * 360 / spokes, r - wide * 0.8)
        p.lathe([(0.022, 0), (0.022, (b - a).length)], 4, "pale", a, b - a)
    for k in range(studs):
        c = on(k * 360 / studs, r - wide / 2)
        u, w = on(k * 360 / studs, 1).normalized(), on(k * 360 / studs + 90, 1).normalized()
        for q in (1, -1):
            tip = c + ax * q * (half + 0.035)
            rim = [c + ax * q * half + u * 0.13, c + ax * q * half + w * 0.09, c + ax * q * half - u * 0.13, c + ax * q * half - w * 0.09]
            for i in range(4):
                ids = p.add([rim[i], rim[(i + 1) % 4], tip])
                p.face(ids, "pale")
    o = p.build()
    o.location = RC
    return o


lean = tilt(-15, "X")
rings = [orrery("OrreryRing_Outer", 1.55, 0.19, 0.055, 36, lean, [(-42, "planet_orange", 0.13), (42, "planet_teal", 0.13)], 4, 4),
         orrery("OrreryRing_Middle", 1.20, 0.13, 0.045, 32, lean, [(-140, "planet_teal", 0.115), (75, "planet_cream", 0.09)]),
         orrery("OrreryRing_Inner", 0.85, 0.10, 0.035, 28, tilt(30, "Y") @ tilt(28, "X"), [(100, "planet_orange", 0.085)])]

# ---------------------------------------------------------------- hammer, planet, pendulum
HX, HY = float(hands[-1][0]), float(hands[-1][1])
hammer = kit.Part("ForgeHammer", "RightHand")
at = Matrix.Translation((HX, HY, 0.41))
hammer.block((0.68, 0.92, 0.76), 0.09, "steel", at)
hammer.lathe([(0.19, 0.76), (0.19, 0.86), (0.13, 0.88), (0.12, 1.36), (0.155, 1.38), (0.155, 1.46), (0.085, 1.47), (0.085, 2.78), (0.115, 2.79), (0.115, 2.87),
              (0.09, 2.88), (0.09, 4.46), (0.12, 4.48), (0.12, 4.55), (0.09, 4.57), (0.17, 4.70), (0.10, 4.90)], 8,
             ["pale", "pale", "brass", "pale", "pale", "pale", "wood", "pale", "pale", "pale", "leather", "pale", "pale", "pale", "hot", "pale"], (HX, HY, 0), cap1=True)
planet = kit.Part("MiniPlanet", "LeftHand")
PC = V((float(hands[1][0]), float(hands[1][1]), float(hands[1][2]) + 0.62))
planet.ball(PC, 0.225, 12, 8, "ember")
pend = kit.Part("Pendulum", "TailBone")
PY = 0.72
pend.block((0.20, 0.34, 0.17), 0.03, "pale", Matrix.Translation((0, PY - 0.13, 2.79)))
pend.block((0.085, 0.06, 1.00), 0.015, "brass", Matrix.Translation((0, PY, 2.22)))
pend.lathe([(0.13, -0.10), (0.25, -0.04), (0.25, 0.04), (0.15, 0.07), (0.14, 0.10), (0.04, 0.115)], 14, ["brass", "pale", "brass", "bronze", "pale"], (0, PY, 1.50), (0, 1, 0), True, True)
pend.lathe([(0.04, -0.23), (0.055, -0.26), (0.001, -0.42)], 6, "pale", (0, PY, 1.50))
extras = [hub.build()] + rings + [hammer.build(), planet.build(80), pend.build()]

chest = float(co[(np.abs(co[:, 0]) < 0.15) & (np.abs(co[:, 2] - 4.37) < 0.12), 1].min())
face = float(co[(np.abs(co[:, 0]) < 0.18) & (np.abs(co[:, 2] - 5.46) < 0.06), 1].min())
print("CHEST", chest, "FACE", face)
j = dict(hip=(0, 0.02, 3.30), spine=(0, 0.05, WAIST), head=(0, -0.02, 5.28), crown=(0, -0.15, 5.95), jaw=(0, -0.28, 5.22), chin=(0, -0.68, 4.95), back=(0.3, 0.55, 4.9),
         tail=(0, PY, 2.79), tailtip=(0, PY, 1.10), leg=(0.42, 0, 3.05), knee=(0.63, 0.02, 1.84), ankle=(0.75, 0.05, ANKLE), toe=(0.80, -0.50, 0.12))
for k, s in (("L", 1), ("R", -1)):
    j.update({k + "shoulder": (s * 1.05, 0.02, 4.80), k + "elbow": (s * 1.21, 0, ELBOW), k + "wrist": wrists[s],
              k + "tip": (float(hands[s][0]), float(hands[s][1]) - 0.25, float(hands[s][2]))})
rig = body.biped(j)
atts = [("GroundAttachment", (0, 0, 0), "RootBone"), ("ChestAttachment", (0, chest, 4.37), "SpineBone"), ("MouthAttachment", (0, face, 5.18), "JawBone"),
        ("LeftHandAttachment", tuple(PC), "LeftHand"), ("RightHandAttachment", (HX, HY, 0.41), "RightHand")]
views = body.body_views("apex", plates, {"back": ("Spine", "LeftArm", "LeftForearm", "LeftHand")}, by_feet=("back",))
img = kit.load(os.path.join(lib.ROOT, "refs", "apex.jpg"))
rows = img.shape[0]


def cracked(centre, r, width):
    """Every side of the hammer head shows the cracked face of the front sheet."""
    c = V(centre).dot(V(r))
    return lambda x, z: np.stack([67 + (x - c) / width * 47, rows - 606 + 2 + z / 0.79 * 60], -1)


hv = {k: kit.View(img, d, r, cracked((HX, HY, 0), r, 0.68 if r[0] else 0.92)) for k, (d, r) in kit.DIRS.items()}
glows = [(-0.12, face, 5.465, 0.11), (0.12, face, 5.465, 0.11), (0, chest, 4.37, 0.40), (HX, HY, 0.41, 0.95)]
rest = [o for o in extras if o.name != "ForgeHammer"]
body.finish("OrreryForgemaster_Apex", "Stage4_Apex", "Apex", plates, extras, rig, atts, H,
            [(plates, views, ["bronze", "plate"]), ([o for o in extras if o.name == "ForgeHammer"], hv, ["pale", "brass", "leather", "wood", "hot"]), (rest, None, [])], glows,
            size=2048, scale={"Body_HeadBone": 1.6, "Body_JawBone": 1.5}, budget=10000)
