"""004 stage 1, Cog. blender -b --factory-startup --python build_egg.py"""

import math
import os
import sys

import bpy
import numpy as np
from mathutils import Matrix, Vector

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import kit
import lib

lib.reset()
FOLDER, NAME = "Stage1_Egg", "OrreryForgemaster_Egg"
H, N = 3.0, 16
PX = 1004 / H / 2  # sheet pixels per stud
FLOOR = 571  # sheet row of the floor
CX = {"front": 216, "right": 570, "back": 924, "left": 1278}
half = math.pi / N

feet = kit.Part("BallFeet", "RootBone")
for x, y in ((-0.505, -0.36), (0.505, -0.36), (0, 0.52)):
    c = Vector((x, y, 0.135))
    feet.ball(c, 0.135, 7, 4, "brass")
    up = (Vector((x * 0.72, y * 0.72, 0.40)) - c).normalized()
    feet.lathe([(0.055, 0.10), (0.06, 0.20), (0.115, 0.24), (0.115, 0.29)], 6, "brass", c, up)

bolt = kit.Part("LooseBolt", "RootBone")
b0, b1 = Vector((0.79, -0.50, 0.075)), Vector((1.03, -0.56, 0.13))
bolt.lathe([(0.05, 0), (0.05, 0.16)], 6, "brass", b0, b1 - b0)
bolt.lathe([(0.115, 0.15), (0.115, 0.25)], 6, "brass", b0, b1 - b0, True, True)

shell = kit.Part("EggShell", "ShellBone")
shell.lathe([(0.30, 0.215), (0.54, 0.40), (0.70, 0.62), (0.785, 0.88)], N, "brass", phase=half, cap0=True)
shell.lathe([(0.80, 1.24), (0.76, 1.49), (0.685, 1.715), (0.59, 1.70)], N, "brass", phase=half)
shell.lathe([(0.59, 1.66), (0.575, 1.86)], N, "hot", phase=half)
# the upper half is slightly unscrewed; its lip is chipped
top = shell.lathe([(0.575, 1.815), (0.655, 1.795), (0.555, 1.99), (0.41, 2.17), (0.25, 2.32)], N, "brass", phase=half)
for k, dz in ((1, 0.035), (2, -0.02), (6, 0.03), (9, 0.03), (13, -0.02), (14, 0.035)):
    shell.v[top[1][k]].z += dz
shell.lathe([(0.265, 2.29), (0.25, 2.335), (0.115, 2.38), (0.07, 2.43), (0.07, 2.53)], 8, "brass")

port = kit.Part("Porthole", "ShellBone")
nrm = Vector((0, -math.cos(math.radians(24)), math.sin(math.radians(24))))
c = Vector((0, -0.60, 1.755))
port.lathe([(0.385, -0.14), (0.385, 0.06), (0.36, 0.085), (0.27, 0.085), (0.255, 0.05)], 12, "brass", c, nrm)
port.lathe([(0.255, 0.05), (0.15, 0.105)], 12, "teal", c, nrm, cap1=True)

band = kit.Part("GearBand", "ShellBone")
band.lathe([(0.78, 0.86), (0.85, 0.89), (0.80, 0.93), (0.80, 1.18), (0.85, 1.215), (0.785, 1.255)], N, "brass", phase=half)
for k in range(N):
    m = Matrix.Rotation(2 * math.pi * k / N, 4, "Z")
    out = [(-0.115, -0.79, 0.925), (0.115, -0.79, 0.925), (0.115, -0.79, 1.185), (-0.115, -0.79, 1.185)]
    face = [(-0.09, -0.945, 0.945), (0.09, -0.945, 0.945), (0.09, -0.945, 1.165), (-0.09, -0.945, 1.165)]
    band.loft([[m @ Vector(p) for p in out], [m @ Vector(p) for p in face]], "brass", cap1=True)

bells = kit.Part("AlarmBells", "ShellBone")
for s in (-1, 1):
    ax = Vector((s * 0.62, 0, 0.785))
    bells.lathe([(0.045, 0), (0.04, 0.10), (0.20, 0.13), (0.165, 0.18), (0.15, 0.29), (0.08, 0.36), (0.03, 0.42)], 8, "brass", (s * 0.44, 0, 2.05), ax, cap1=True)

key = kit.Part("WindingKey", "ShellBone")
key.lathe([(0.10, 2.52), (0.10, 2.73), (0.07, 2.76)], 6, "brass", cap0=True, cap1=True)
right = [(0.0, 2.875)] + [(0.28 + math.cos(a) * 0.17, 2.83 + math.sin(a) * 0.17) for a in np.radians([130, 90, 35, -20, -70, -115])] + [(0.10, 2.56)]
outline = right + [(-x, z) for x, z in reversed(right[1:])]
holes = [[(s * 0.28 + math.cos(a) * 0.095, 2.83 + math.sin(a) * 0.095) for a in np.linspace(0, 2 * math.pi, 7)[:-1]] for s in (1, -1)]
key.plate(outline, holes, 0.085, "brass", Matrix.Identity(4))

parts = [p.build() for p in (feet, bolt, shell, port, band, bells, key)]
kit.unwrap(parts, scale={"Porthole": 1.5, "WindingKey": 1.1, "LooseBolt": 0.8})
sheet = kit.load(os.path.join(lib.ROOT, "refs", "egg.jpg"))
R = sheet.shape[0]
views = {k: kit.View(sheet, *kit.DIRS[k], (lambda cx: lambda x, z: np.stack([cx + x * PX, R - FLOOR + z * PX], -1))(CX[k])) for k in CX}
# the bolt is only drawn in front, so it takes the painted tone; the glow strip must stay pure
col, emi = kit.bake([([o for o in parts if o.name != "LooseBolt"], views, ["hot"]), ([bolt_ob for bolt_ob in parts if bolt_ob.name == "LooseBolt"], None, [])],
                    1024, H, [(0, -0.68, 1.78, 0.17)], tol=0.02)
mat = lib.material("OF_Egg", lib.image(NAME + "_Color", col, FOLDER), lib.image(NAME + "_Emissive", emi, FOLDER))
for o in parts:
    o.data.materials.append(mat)

rig = kit.armature("Master_Egg", [("RootBone", (0, 0, 0), (0, 0, 0.3), None), ("ShellBone", (0, 0, 0.40), (0, 0, 1.6), "RootBone")])
for o in parts:
    kit.bind(o, rig, o["bone"])
    print(o.name, lib.tris([o]))
atts = [lib.empty("GroundAttachment", (0, 0, 0), rig, "RootBone"), lib.empty("ChestAttachment", (0, -0.60, 1.755), rig, "ShellBone")]
pts = [v.co for o in parts if o.name != "LooseBolt" for v in o.data.vertices]
print("TOTAL", lib.tris(parts), "SIZE", [round(max(p[i] for p in pts) - min(p[i] for p in pts), 3) for i in range(3)], "floor", round(min(p.z for p in pts), 3))
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(lib.ROOT, FOLDER, NAME + ".blend"))
lib.export_fbx(os.path.join(lib.ROOT, FOLDER, NAME + ".fbx"), [rig] + parts + atts)
lib.preview(os.path.join(lib.ROOT, FOLDER, "preview"), (0, 0, 1.5), 3.0, views=("front", "right", "back", "iso"))
