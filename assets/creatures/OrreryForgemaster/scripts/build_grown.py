"""004 stage 3, Brasswright. blender -b --factory-startup --python build_grown.py"""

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
H = 4.0
ob = body.load_shape("grown", H)
co = np.array([v.co for v in ob.data.vertices])
hand = co[(co[:, 0] < -0.72) & (co[:, 2] < 1.78) & (co[:, 2] > 1.2)]
GRIP = (hand.min(0) + hand.max(0)) / 2
print("GRIP", GRIP.round(3), "MIN", co.min(0).round(2), "MAX", co.max(0).round(2))
V = Vector
HEAD_P, HEAD_N = V((0, -0.507, 3.26)), V((0, -0.47, 0.883)).normalized()
ARM = {s: (V((s * 0.57, 0, 2.64)), V((-s * 0.35, 0, 0.937)).normalized()) for s in (1, -1)}
IN = {s: (V((s * 0.594, 0, 2.64)), V((s * 0.99, 0, 0.146)).normalized()) for s in (1, -1)}
KNEE_P, KNEE_N = V((0, 0, 1.12)), V((0, 0.30, 0.95)).normalized()
WAIST, HIPZ, ANKLE, ELBOW, WRIST = 2.20, 1.32, 0.335, 2.515, 1.82


def is_arm(c):
    s = 1 if c.x > 0 else -1
    if c.z > 2.95 or (c - ARM[s][0]).dot(ARM[s][1]) > 0:
        return False
    return abs(c.x) > 0.70 and c.z > 1.0 if c.z < 1.94 else (c - IN[s][0]).dot(IN[s][1]) > 0


def label(c):
    side = "Left" if c.x > 0 else "Right"
    if abs(c.x) < 0.335 and (c - HEAD_P).dot(HEAD_N) > 0 and c.z > 3.0:
        return "JawBone" if c.z < 3.445 and c.y < -0.22 else "HeadBone"
    if is_arm(c):
        return side + ("Hand" if c.z < WRIST else "Forearm" if c.z < ELBOW else "Arm")
    if c.z < HIPZ and not (c.y < -0.42 and c.z > 1.22 and abs(c.x) < 0.2):  # the apron hem stays with the hips
        return side + ("Foot" if c.z < ANKLE else "Shin" if (c - KNEE_P).dot(KNEE_N) < 0 else "Leg")
    return "SpineBone" if c.z > WAIST else "HipBone"


Z = V((0, 0, 1))
cuts = [(HEAD_P, HEAD_N, lambda c: abs(c.x) < 0.36 and c.z > 3.0), (V((0, 0, 3.445)), Z, lambda c: abs(c.x) < 0.33 and c.y < 0 and c.z > 3.2),
        (V((0, -0.22, 0)), V((0, 1, 0)), lambda c: abs(c.x) < 0.33 and 3.2 < c.z < 3.446), (V((0, 0, WAIST)), Z, lambda c: not is_arm(c)),
        (V((0, 0, HIPZ)), Z, lambda c: not is_arm(c)), (V((0, 0, ANKLE)), Z, lambda c: c.z < 0.8), (KNEE_P, KNEE_N, lambda c: 0.7 < c.z < HIPZ + 0.01 and not is_arm(c))]
for s in (1, -1):
    cuts += [(*ARM[s], lambda c, s=s: c.x * s > 0.5 and 2.3 < c.z < 3.1), (*IN[s], lambda c, s=s: c.x * s > 0.3 and 1.94 < c.z < 2.8),
             (V((s * 0.70, 0, 0)), V((1, 0, 0)), lambda c, s=s: c.x * s > 0.3 and 1.0 < c.z < 1.95)]
cuts += [(V((0, 0, z)), Z, lambda c: is_arm(c)) for z in (ELBOW, WRIST)]
balls = [("HeadBone", (0, 0.0, 3.30), 0.27), ("SpineBone", (0, 0.05, WAIST), 0.40)]
for s, side in ((1, "Left"), (-1, "Right")):
    balls += [(side + "Forearm", (s * 0.87, 0.04, ELBOW), 0.17), (side + "Hand", (s * 0.93, -0.06, WRIST), 0.13), (side + "Leg", (s * 0.40, 0.0, HIPZ), 0.24),
              (side + "Shin", (s * 0.43, 0.03, 1.10), 0.18), (side + "Foot", (s * 0.47, 0.04, ANKLE), 0.17)]
plates = body.split(ob, cuts, label, balls, 2960, {"HeadBone": 2.0, "JawBone": 2.0, "LeftHand": 1.7, "RightHand": 1.7, "HipBone": 0.8, "SpineBone": 0.95})
print("PLATES", sorted((o["bone"], lib.tris([o])) for o in plates if o.name.startswith("Body_")))

PX, FL = 137.0, 602.5  # sheet pixels per stud, floor row
# hammer, laid out as in the right-hand sheet, then moved so the handle runs through the closed fingers
a = math.radians(14.4)
along, up = V((0, -math.cos(a), -math.sin(a))), V((0, -math.sin(a), math.cos(a)))
HX = float(GRIP[0]) + 0.02
hold_sheet = V((HX, -0.10, 1.555))
hold = V((HX, float(GRIP[1]), float(GRIP[2]) - 0.03))
move = hold - hold_sheet
centre = V((HX, -0.80, 1.37)) + move
pommel = V((HX, 0.88, 1.79)) + move
m = Matrix((V((1, 0, 0)), -along, up)).transposed().to_4x4()
at = lambda x, y, z: Matrix.Translation(centre + V((1, 0, 0)) * x - along * y + up * z) @ m
hammer = kit.Part("ForgeHammer", "RightHand")
hammer.block((0.43, 0.38, 0.52), 0.04, "steel", at(0, 0, 0))
hammer.block((0.54, 0.47, 0.22), 0.06, "steel", at(0, 0, 0.34), end=("steel", "hot"))
hammer.block((0.54, 0.47, 0.22), 0.06, "steel", at(0, 0, -0.34), end=("hot", "steel"))
hammer.lathe([(0.10, 0.17), (0.10, 0.30), (0.06, 0.31)], 8, "pale", centre, -along)
length = (centre - pommel).length
hammer.lathe([(0.058, 0.28), (0.058, length - 0.05)], 8, "leather", centre, -along)
hammer.lathe([(0.09, length - 0.10), (0.09, length + 0.08)], 8, "pale", centre, -along, True, True)
for s in (1, -1):
    hammer.lathe([(0.10, 0.21), (0.10, 0.255)], 8, "pale", centre, (s, 0, 0), cap1=True)
hammer.lathe([(0.08, 0.18), (0.08, 0.25)], 6, "pale", centre, along, cap1=True)

chim = kit.Part("Chimney", "SpineBone")
path = [((-0.72, 0.44, 3.30), 0.10), ((-0.775, 0.475, 3.56), 0.105), ((-0.80, 0.495, 3.61), 0.105), ((-0.83, 0.54, 3.76), 0.09)]
loops = []
for i, (p, r) in enumerate(path):
    d = (V(path[min(i + 1, 3)][0]) - V(path[max(i - 1, 0)][0])).normalized()
    u = V((0, 1, 0)).cross(d).normalized()
    w = d.cross(u)
    loops.append([V(p) + (u * math.cos(k * math.pi / 4) + w * math.sin(k * math.pi / 4)) * r for k in range(8)])
chim.loft(loops, ["iron", "pale", "iron"])
chim.lathe([(0.075, 0), (0.075, 0.05), (0.145, 0.04), (0.001, 0.19)], 8, ["iron", "iron", "steel"], (-0.83, 0.54, 3.74))

pend = kit.Part("Pendulum", "TailBone")
back = float(co[(np.abs(co[:, 0]) < 0.15) & (np.abs(co[:, 2] - 1.6) < 0.35), 1].max())
PY = max(back + 0.09, 0.44)
pend.block((0.17, 0.12, 0.16), 0.03, "pale", Matrix.Translation((0, PY - 0.03, 2.05)))
pend.block((0.07, 0.05, 0.62), 0.012, "brass", Matrix.Translation((0, PY, 1.72)))
pend.lathe([(0.12, -0.085), (0.22, -0.035), (0.22, 0.035), (0.13, 0.06), (0.12, 0.085), (0.03, 0.10)], 11, ["brass", "pale", "brass", "brass", "pale"], (0, PY, 1.26), (0, 1, 0), True, True)
pend.lathe([(0.035, -0.20), (0.045, -0.23), (0.001, -0.37)], 6, "pale", (0, PY, 1.26))
extras = [hammer.build(), chim.build(), pend.build()]

front = float(co[(np.abs(co[:, 0]) < 0.1) & (np.abs(co[:, 2] - 2.6) < 0.1), 1].min())
face = float(co[(np.abs(co[:, 0]) < 0.12) & (np.abs(co[:, 2] - 3.6) < 0.04), 1].min())
chin = float(co[(np.abs(co[:, 0]) < 0.1) & (np.abs(co[:, 2] - 3.38) < 0.05), 1].min())
print("FRONT", front, "FACE", face, "CHIN", chin, "PEND", PY)
j = dict(hip=(0, 0.03, 1.40), spine=(0, 0.05, WAIST), head=(0, 0.02, 3.30), crown=(0, 0, 3.95), jaw=(0, -0.12, 3.46), chin=(0, chin, 3.28), back=(0.2, 0.45, 2.9),
         tail=(0, PY, 2.05), tailtip=(0, PY, 0.95), leg=(0.40, 0, HIPZ), knee=(0.43, 0.03, 1.10), ankle=(0.47, 0.04, ANKLE), toe=(0.50, -0.42, 0.10))
for k, s in (("L", 1), ("R", -1)):
    j.update({k + "shoulder": (s * 0.74, 0.02, 2.95), k + "elbow": (s * 0.87, 0.04, ELBOW), k + "wrist": (s * 0.93, -0.06, WRIST), k + "tip": (s * 0.92, -0.12, 1.30)})
rig = body.biped(j)
atts = [("GroundAttachment", (0, 0, 0), "RootBone"), ("ChestAttachment", (0, front, 2.60), "SpineBone"), ("MouthAttachment", (0, chin, 3.45), "JawBone"),
        ("LeftHandAttachment", (0.93, float(GRIP[1]), 1.50), "LeftHand"), ("RightHandAttachment", tuple(centre), "RightHand")]
views = body.body_views("grown", plates)
c_r = 1113 / 2
hv = body.sheet_views("grown", PX, FL, {"right": c_r, "left": (c_r, -1)}, shift=(move.y, move.z))
hv.update(body.sheet_views("grown", PX, FL, {"front": 235 + (HX * -1 - 1.0) * PX}, shift=(0, move.z)))
pv = body.sheet_views("grown", PX, FL, {"back": 746 + 331 / 2})
glows = [(-0.105, face, 3.606, 0.10), (0.105, face, 3.606, 0.10), (0, front, 2.60, 0.34), tuple(centre + up * 0.44) + (0.33,), tuple(centre - up * 0.44) + (0.33,)]
body.finish("OrreryForgemaster_Grown", "Stage3_Grown", "Grown", plates, extras, rig, atts, H,
            [(plates, views, ["bronze"]), ([extras[0]], hv, ["pale", "leather", "bronze", "hot"]), ([extras[1]], None, []), ([extras[2]], pv, ["pale"])], glows,
            scale={"Body_HeadBone": 1.5, "Body_JawBone": 1.5})
