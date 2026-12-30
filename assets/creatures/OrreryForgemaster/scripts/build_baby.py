"""004 stage 2, Tinker. blender -b --factory-startup --python build_baby.py"""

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
H = 2.5
ob = body.load_shape("baby", H)
co = np.array([v.co for v in ob.data.vertices])
near = (np.abs(co[:, 0]) < 0.17) & (np.abs(co[:, 2] - 1.05) < 0.17) & (co[:, 1] > 0.2)
rim = co[(np.abs(co[:, 0]) < 0.24) & (np.abs(co[:, 2] - 1.05) < 0.05) & (np.abs(co[:, 0]) > 0.18) & (co[:, 1] > 0.1)]
BACK = float(rim[:, 1].max()) + 0.02
co[near, 1] = np.minimum(co[near, 1], BACK)  # remove the stump of the key; the real key is a part of its own
ob.data.vertices.foreach_set("co", co.ravel())
fist = co[(co[:, 0] < -0.64)]
FIST = (fist.min(0) + fist.max(0)) / 2
print("BACK", BACK, "FIST", FIST.round(3), "MIN", co.min(0).round(2), "MAX", co.max(0).round(2))

V = Vector
# right arm: outside a slanted plane beside the shoulder; left arm: the same, then straight down beside the hand
arm_n = {1: V((0.90, 0, 0.40)).normalized(), -1: V((-0.90, 0, 0.40)).normalized()}
arm_p = {1: V((0.29, 0, 1.25)), -1: V((-0.29, 0, 1.25))}
JAW_P, JAW_N = V((0, -0.10, 1.55)), V((0, -0.36, 0.93)).normalized()
ELB = {1: (V((0.50, 0, 0.99)), V((0.52, 0, -0.85)).normalized()), -1: (V((-0.455, 0, 1.0)), V((-1, 0, 0)))}
WRI = {1: (V((0.625, 0, 0.745)), V((0.45, 0, -0.89)).normalized()), -1: (V((-0.60, 0, 1.0)), V((-1, 0, 0)))}
HIP = {s: (V((s * 0.21, 0, 0.478)), V((-s * 0.56, 0, 0.83)).normalized()) for s in (1, -1)}


def is_arm(c):
    s = 1 if c.x > 0 else -1
    if not 0.42 < c.z < 1.30:
        return False
    if s > 0 and c.z < 0.86:
        return c.x > 0.462
    return (c - arm_p[s]).dot(arm_n[s]) > 0 and c.z > 0.72


def label(c):
    s = 1 if c.x > 0 else -1
    side = "Left" if s > 0 else "Right"
    if c.z > 1.295:
        return "JawBone" if (c - JAW_P).dot(JAW_N) < 0 and c.y < -0.08 else "HeadBone"
    if is_arm(c):
        if (c - WRI[s][0]).dot(WRI[s][1]) > 0:
            return side + "Hand"
        return side + ("Forearm" if (c - ELB[s][0]).dot(ELB[s][1]) > 0 else "Arm")
    if c.z < 0.62 and (c - HIP[s][0]).dot(HIP[s][1]) < 0:
        return side + ("Foot" if c.z < 0.145 else "Shin" if c.z < 0.325 else "Leg")
    return "SpineBone" if c.z > 0.595 else "HipBone"


low = lambda c: c.z < 0.62
cuts = [(V((0, 0, 1.295)), V((0, 0, 1)), lambda c: abs(c.x) < 0.5), (JAW_P, JAW_N, lambda c: c.z > 1.295 and c.y < -0.0),
        (V((0, -0.08, 1.4)), V((0, 1, 0)), lambda c: 1.29 < c.z < 1.62), (V((0, 0, 0.595)), V((0, 0, 1)), lambda c: abs(c.x) < 0.46)]
for s in (1, -1):
    cuts += [(arm_p[s], arm_n[s], lambda c, s=s: c.x * s > 0.1 and 0.7 < c.z < 1.3), (*ELB[s], lambda c, s=s: c.x * s > 0 and is_arm(c)),
             (*WRI[s], lambda c, s=s: c.x * s > 0 and is_arm(c)), (*HIP[s], lambda c, s=s: c.x * s > 0 and low(c) and abs(c.x) < 0.45)]
cuts += [(V((0, 0, z)), V((0, 0, 1)), low) for z in (0.145, 0.325)]
balls = [("HeadBone", (0, 0.0, 1.29), 0.17), ("RightForearm", (-0.455, float(FIST[1]) * 0.4, 1.0), 0.05), ("LeftForearm", (0.50, 0, 0.99), 0.055),
         ("LeftArm", (0.35, 0, 1.16), 0.085), ("RightArm", (-0.35, 0, 1.16), 0.085)]
for s, side in ((1, "Left"), (-1, "Right")):
    balls += [(side + "Leg", (s * 0.22, 0.02, 0.47), 0.10), (side + "Shin", (s * 0.235, 0.02, 0.325), 0.085), (side + "Foot", (s * 0.24, 0.03, 0.15), 0.08)]
plates = body.split(ob, cuts, label, balls, 2900, {"HeadBone": 0.8, "JawBone": 1.2, "LeftHand": 1.7, "RightHand": 1.7, "SpineBone": 0.95})
print("PLATES", sorted((o["bone"], lib.tris([o])) for o in plates if o.name.startswith("Body_")))

# giant wrench, traced from the front sheet (sheet pixels enlarged twice)
PX, CX, FL = 416, 502, 1170
trace = [(140, 538), (162, 538), (160, 588), (194, 612), (212, 588), (204, 521), (228, 518), (257, 548), (270, 592), (262, 632), (240, 668),
         (240, 700), (264, 1008), (290, 1030), (314, 1068), (316, 1112), (303, 1155), (274, 1152), (276, 1106), (253, 1085), (228, 1106), (234, 1167),
         (208, 1163), (180, 1135), (171, 1090), (182, 1050), (206, 1022), (186, 700), (158, 672), (127, 640), (116, 592), (122, 555)]
pts = [((x - CX) / PX, (FL - y) / PX) for x, y in trace]
wrench = kit.Part("Wrench", "RightHand")
WY = float(FIST[1])
wrench.plate(pts, [], 0.10, "brass", Matrix.Translation((0, WY, 0)), edge="pale")

# winding key: the stem runs back out of the kettle, the bow is tilted as in the back sheet
key = kit.Part("WindingKey", "TailBone")
KZ = 1.05
key.lathe([(0.13, -0.05), (0.13, 0.03), (0.075, 0.05), (0.075, 0.09), (0.05, 0.09), (0.05, 0.26)], 8, "pale", (0, BACK, KZ), (0, 1, 0), cap1=True)
arc = lambda cx, a: (cx + math.cos(math.radians(a)) * 0.125, 0.29 + math.sin(math.radians(a)) * 0.125)
lobe = [(0.0, 0.345)] + [arc(0.19, a) for a in (115, 60, 0, -60, -115)] + [(0.05, 0.215)]
hole = lambda s: [(s * 0.19 + math.cos(a) * 0.06, 0.29 + math.sin(a) * 0.06) for a in np.linspace(0, 2 * math.pi, 8)[:-1]]
up = V((-0.57, 0, 0.82)).normalized()
m = Matrix((up, V((0, 1, 0)).cross(up), V((0, 1, 0)))).transposed().to_4x4()
m.translation = (0, BACK, KZ)
key.plate(lobe + [(-x, z) for x, z in reversed(lobe[1:])], [hole(1), hole(-1)], 0.06, "brass", m, edge="pale")
extras = [wrench.build(), key.build()]

tail = (0, BACK, KZ)
rig = body.biped(dict(hip=(0, 0.02, 0.50), spine=(0, 0, 0.60), head=(0, 0, 1.30), crown=(0, 0, 2.40), jaw=(0, -0.10, 1.52), chin=(0, -0.46, 1.38),
                      Lshoulder=(0.37, 0, 1.17), Lelbow=(0.50, 0, 0.99), Lwrist=(0.625, -0.02, 0.745), Ltip=(0.69, -0.05, 0.50),
                      Rshoulder=(-0.37, 0, 1.17), Relbow=(-0.455, WY * 0.4, 1.0), Rwrist=(-0.60, WY * 0.8, 0.98), Rtip=(-0.80, WY, 0.98),
                      back=(0.12, BACK - 0.05, 1.15), tail=tail, tailtip=(0, BACK + 0.42, KZ), leg=(0.22, 0.02, 0.47), knee=(0.235, 0.02, 0.325),
                      ankle=(0.24, 0.03, 0.15), toe=(0.24, -0.22, 0.05)))
front = float(co[(np.abs(co[:, 0]) < 0.1) & (np.abs(co[:, 2] - 0.8) < 0.1), 1].min())
face = float(co[(np.abs(co[:, 0]) < 0.35) & (np.abs(co[:, 2] - 1.8) < 0.1), 1].min())
atts = [("GroundAttachment", (0, 0, 0), "RootBone"), ("ChestAttachment", (0, front, 0.80), "SpineBone"), ("MouthAttachment", (0, face, 1.45), "JawBone"),
        ("LeftHandAttachment", (0.68, -0.05, 0.55), "LeftHand"), ("RightHandAttachment", (-0.74, WY, 1.42), "RightHand")]
views = body.body_views("baby", plates, {"right": ("Arm", "Forearm", "Hand")})
sheet = body.sheet_views("baby", PX / 2, FL / 2, {"front": CX / 2, "back": 746 + 353 / 2})
glows = [(-0.22, face + 0.02, 1.815, 0.165), (0.24, face + 0.02, 1.825, 0.125), (0, front, 0.80, 0.22)]
body.finish("OrreryForgemaster_Baby", "Stage2_Baby", "Baby", plates, extras, rig, atts, H,
            [(plates, views, ["bronze"]), (extras[:1], sheet, ["bronze", "pale"]), (extras[1:], None, [])], glows,
            scale={"Body_HeadBone": 1.15, "Body_JawBone": 1.1})
