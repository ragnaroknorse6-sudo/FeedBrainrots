"""003 stage 1, Frostshell. blender -b --factory-startup --python build_egg.py"""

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
FOLDER, NAME = "Stage1_Egg", "Cometclaw_Egg"
os.makedirs(os.path.join(lib.ROOT, FOLDER), exist_ok=True)
H, PX, FLOOR = 3.0, 160.0, 566.0  # studs, sheet pixels per stud, sheet row of the floor
CX = {"front": 222, "right": 572, "back": 921, "left": 1270}
zz = lambda y: (FLOOR - y) / PX
# outline of the shell on the sheet: row -> half width, in pixels
ROWS = [158, 166, 176, 190, 215, 240, 262, 298, 330, 360, 385, 410, 440, 465, 488, 505, 524]
HALF = [20, 42, 62, 78, 98, 112, 120, 133, 139, 142, 144, 141, 132, 114, 90, 70, 40]
R = lambda y: float(np.interp(y, ROWS, HALF)) / PX


def at(az, y, lift=0.0):
    """Point on the shell. az in degrees, 0 = front, positive = the egg's left (picture right in the front view)."""
    a, r = math.radians(az), R(y) + lift
    return Vector((math.sin(a) * r, -math.cos(a) * r, zz(y)))


az_of = lambda dx, y: math.degrees(math.asin(max(-1, min(1, dx / PX / R(y)))))

# ---------------------------------------------------------------- dark glowing body under the plates
shell = kit.Part("EggShell", "ShellBone")
cols = [-32, -15, 0, 15, 32, 75, 120, 165, 210, 255, 298]
rows = [160, 200, 262, 308, 326, 348, 372, 392, 445, 495, 524]
loops = []
for y in rows:
    loop = []
    for a in cols:
        p = at(a, y, -0.055)
        if abs(a) <= 14 and 320 < y < 380:  # the hole: a hollow for the core
            p = p * 1.0
            p.y += 0.26 if a == 0 else 0.20
        loop.append(p)
    loops.append(loop)
shell.loft(loops, "seam", True, True)


def plate(points, lift=0.0, thick=0.10):
    """points: (azimuth, row). A raised plate with chamfered sides and a slightly domed top."""
    c_az, c_y = np.mean([p[0] for p in points]), np.mean([p[1] for p in points])
    low = [at(a, y, lift - thick) for a, y in points]
    top = [at(c_az + (a - c_az) * 0.9, c_y + (y - c_y) * 0.9, lift + 0.008) for a, y in points]
    if len(points) > 4:
        shell.loft([low, top], "snow")
        ring = shell.add(top)
        c = shell.add([at(c_az, c_y, lift + 0.02)])[0]
        for i in range(len(ring)):
            shell.face([ring[i], ring[(i + 1) % len(ring)], c], "snow")
    else:
        shell.loft([low, top], "snow", cap1=True)


def mirror(base, half):
    """Half an outline (dx, row; top to bottom, on the centre side of the plate at 45 degrees) -> the whole plate."""
    inner = [(az_of(dx, y), y) for dx, y in half]
    outer = [(90 - a, y) for a, y in reversed(inner)]
    return [(base + a, y) for a, y in inner + outer]


front = lambda pts: [(az_of(dx, y), y) for dx, y in pts]
for q in range(4):
    base = q * 90
    turn = lambda pts: [(base + a, y) for a, y in front(pts)]
    plate(turn([(-22, 163), (22, 163), (38, 188), (25, 213), (-25, 213), (-38, 188)]))
    if q:
        plate(turn([(-26, 220), (26, 220), (51, 262), (38, 299), (-38, 299), (-51, 262)]))
        plate(turn([(-42, 371), (42, 371), (55, 407), (31, 450), (-31, 450), (-55, 407)]))
    else:  # the broken plates above and below the hole
        plate(turn([(-26, 220), (26, 220), (51, 262), (34, 305), (-4, 319), (-34, 308), (-51, 262)]))
        plate(turn([(-26, 379), (-10, 371), (18, 380), (42, 389), (55, 407), (31, 450), (-31, 450), (-55, 407)]))
    plate(turn([(-29, 457), (29, 457), (45, 488), (22, 511), (-22, 511), (-45, 488)]))
    plate(mirror(base, [(28, 166), (43, 186)]))
    plate(mirror(base, [(44, 191), (31, 219), (57, 260)]))
    plate(mirror(base, [(58, 265), (45, 299)]))
    plate(mirror(base, [(50, 371), (62, 404)]))
    plate(mirror(base, [(62, 411), (38, 454), (53, 486)]))
    plate(mirror(base, [(50, 490), (30, 509)]))
# two loose pieces that lean over the edge of the hole
plate(front([(40, 305), (60, 303), (56, 333), (40, 322)]), 0.02)
plate(front([(-60, 306), (-38, 305), (-33, 320), (-46, 338)]), 0.02)

band = kit.Part("CometBand", "ShellBone")
ends = {0: (az_of(62, 330), az_of(45, 345), az_of(60, 366)), 1: (az_of(-60, 330), az_of(-46, 345), az_of(-60, 366))}
strips = []
for k in range(17):
    u = k / 16
    az = [ends[0][j] + (360 + ends[1][j] - ends[0][j]) * u for j in range(3)]
    strips.append([at(az[0], 301, -0.09), at(az[0], 303, 0.015), at(az[1], 336, 0.022), at(az[2], 367, 0.012), at(az[2], 370, -0.10)])
band.loft([list(s) for s in strips], "navy", True, True, closed=True)

crystal = kit.Part("TopCrystal", "ShellBone")


def spike(part, base, tip, r, sides, shoulder, twist=0.0, tone="ice", wide=0.86, step=0.10):
    """A faceted crystal: a straight-sided prism with an uneven shoulder and a sharp point."""
    base, tip = Vector(base), Vector(tip)
    ax = tip - base
    u = ax.cross(Vector((0.3, 1, 0.1))).normalized()
    w = ax.normalized().cross(u)
    ring = lambda rad, t, j: [base + ax * (t + (j if i % 2 else -j)) + (u * math.cos(2 * math.pi * i / sides + twist) + w * math.sin(2 * math.pi * i / sides + twist)) * rad for i in range(sides)]
    ids = part.loft([ring(r, 0, 0), ring(r * wide, shoulder, step / 2)], tone)
    top = part.add([tip])[0]
    for i in range(sides):
        part.face([ids[1][i], ids[1][(i + 1) % sides], top], tone)


spike(crystal, (0, 0, zz(172)), (0, 0, 3.0), 0.185, 6, 0.55)
for az, d, tip, r in ((58, 0.25, 142, 0.065), (-62, 0.26, 137, 0.07), (122, 0.26, 137, 0.07), (-124, 0.25, 142, 0.065), (4, 0.235, 150, 0.05), (182, 0.20, 152, 0.045)):
    a = math.radians(az)
    d3 = Vector((math.sin(a), -math.cos(a), 0))
    spike(crystal, d3 * d + Vector((0, 0, zz(176))), d3 * (d + 0.055) + Vector((0, 0, zz(tip))), r, 5, 0.5)

claw = kit.Part("TinyClaw", "ShellBone")
trace = [(252, 361), (266, 362), (273, 374), (270, 391), (257, 406), (240, 409), (250, 399), (254, 386), (247, 380), (243, 387), (241, 398), (234, 389), (236, 375), (247, 369)]
m = Matrix.Translation((0, -0.865, 0))
claw.plate([((x - 222) / PX, zz(y)) for x, y in trace], [], 0.09, "navy", m, edge="claw")

nest = kit.Part("SnowNest", "RootBone")
rnd = np.random.default_rng(5)
n = 18
wob = [1 + 0.06 * math.sin(3 * i * 2 * math.pi / n + 1) + 0.05 * math.sin(5 * i * 2 * math.pi / n) for i in range(n)]
prof = [(0.98, 0.0), (0.93, 0.10), (0.78, 0.18), (0.50, 0.31)]
nest.loft([[Vector((math.cos(2 * math.pi * i / n) * r * wob[i], math.sin(2 * math.pi * i / n) * r * wob[i], z)) for i in range(n)] for r, z in prof], "snow", cap0=True, cap1=True)
for az, d, size, turn, lean in ((-38, 0.70, (0.30, 0.22, 0.24), 20, 14), (36, 0.72, (0.32, 0.22, 0.24), -25, 12), (82, 0.74, (0.26, 0.24, 0.34), 10, 16), (-84, 0.74, (0.26, 0.24, 0.34), 5, 16),
                              (142, 0.70, (0.32, 0.22, 0.24), 25, 12), (-140, 0.72, (0.30, 0.22, 0.24), -15, 14), (180, 0.80, (0.15, 0.12, 0.12), 30, 8), (-12, 0.84, (0.15, 0.13, 0.12), 35, 6)):
    a = math.radians(az)
    c = Vector((math.sin(a) * d, -math.cos(a) * d, 0.12 + size[2] * 0.45))
    mm = Matrix.Translation(c) @ Matrix.Rotation(a, 4, "Z") @ Matrix.Rotation(math.radians(-lean), 4, "X") @ Matrix.Rotation(math.radians(turn), 4, "Z")
    x, y, z = (s / 2 for s in size)
    lo = [mm @ Vector(p) for p in ((-x, -y, -z), (x, -y, -z), (x, y, -z), (-x, y, -z))]
    hi = [mm @ Vector((px * 0.72, py * 0.72, pz)) for px, py, pz in ((-x, -y, z * 0.8), (x, -y, z), (x, y, z * 0.9), (-x, y, z * 0.7))]
    nest.loft([lo, hi], "stone", cap1=True)

parts = [p.build(28) for p in (nest, shell, band, crystal, claw)]
for o in parts:
    print(o.name, lib.tris([o]))
kit.unwrap(parts, scale={"TinyClaw": 1.3})
sheet = kit.load(os.path.join(lib.ROOT, "refs", "egg_fill.png"))
rows_n = sheet.shape[0]
views = {k: kit.View(sheet, *kit.DIRS[k], (lambda cx: lambda x, z: np.stack([cx + x * PX, rows_n - FLOOR + z * PX], -1))(CX[k])) for k in CX}


def pick(key, dx, z):
    px = views[key].to_px(dx, z)
    return sheet[np.clip(px[:, 1], 0, rows_n - 1).astype(int), np.clip(px[:, 0], 0, sheet.shape[1] - 1).astype(int), :3]


def band_paint(p):
    """Wrapped round the egg from the two side pictures and the back one."""
    az = np.degrees(np.arctan2(p[:, 0], -p[:, 1]))
    r = np.interp(FLOOR - p[:, 2] * PX, ROWS, HALF) / PX
    turn = np.radians(np.maximum(np.abs(az), 90 - 43) - 90)  # from the middle of the side picture; its navy tip fills the last stretch
    left = pick("left", np.sin(turn) * r, p[:, 2])
    right = pick("right", -np.sin(turn) * r, p[:, 2])
    side = np.where((az > 0)[:, None], left, right)
    back = pick("back", -np.sin(np.radians(180 - np.abs(az))) * np.sign(az) * r, p[:, 2])
    t = np.clip((np.abs(az) - 128) / 14, 0, 1)[:, None]
    return side * (1 - t) + back * t, np.ones(len(p), bool)


def core_paint(p):
    return pick("front", p[:, 0], p[:, 2]), (np.abs(p[:, 0]) < 0.44) & (p[:, 1] < -0.3) & (np.abs(p[:, 2] - zz(350)) < 0.26)


kit.CUSTOM.update(CometBand=band_paint, EggShell=core_paint)
# the front and side pictures put the comet heads in different places; the sides win
views["left"].skip = views["right"].skip = ("TinyClaw",)
glows = [(0, -0.6, zz(348), 0.42, "ice"), (0, 0, 2.75, 0.6, "faint"), (0, 0, 1.4, 1.35, "cyan")]
main = [o for o in parts if o.name not in ("SnowNest",)]
col, emi = kit.bake([(main, views, ["claw"]), ([parts[0]], views, ["stone", "snow"])], 1024, H, glows, tol=0.025, power=4)
mat = lib.material("CC_Egg", lib.image(NAME + "_Color", col, FOLDER), lib.image(NAME + "_Emissive", emi, FOLDER))
for o in parts:
    o.data.materials.append(mat)

rig = kit.armature("Master_Egg", [("RootBone", (0, 0, 0), (0, 0, 0.3), None), ("ShellBone", (0, 0, 0.40), (0, 0, 1.6), "RootBone")])
for o in parts:
    kit.bind(o, rig, o["bone"])
atts = [lib.empty("GroundAttachment", (0, 0, 0), rig, "RootBone"), lib.empty("ChestAttachment", (0, -0.62, zz(348)), rig, "ShellBone")]
pts = [v.co for o in parts for v in o.data.vertices]
print("TOTAL", lib.tris(parts), "SIZE", [round(max(p[i] for p in pts) - min(p[i] for p in pts), 3) for i in range(3)], "floor", round(min(p.z for p in pts), 3))
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(lib.ROOT, FOLDER, NAME + ".blend"))
lib.export_fbx(os.path.join(lib.ROOT, FOLDER, NAME + ".fbx"), [rig] + parts + atts)
lib.preview(os.path.join(lib.ROOT, FOLDER, "preview"), (0, 0, 1.5), 3.0, views=("front", "right", "back", "left", "iso"), res=700)
