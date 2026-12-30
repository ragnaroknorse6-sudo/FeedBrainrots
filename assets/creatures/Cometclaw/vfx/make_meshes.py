"""Real 3D ice for the Cometclaw effects. Posed creatures for the previews come from pacing/pose.py.
blender -b --factory-startup --python make_meshes.py -- parts
Axes: creature front (Blender -Y) becomes Roblox -Z, Blender +Z becomes +Y."""
import json
import math
import random
import sys
from pathlib import Path

import bmesh
import bpy
from mathutils import Matrix, Vector

HERE = Path(__file__).resolve().parent
SIM = Path.home() / ".claude/skills/roblox-vfx/sim/meshes"
args = sys.argv[sys.argv.index("--") + 1:]
BOX = HERE / "meshes.json"
box = json.loads(BOX.read_text()) if BOX.exists() else {}


def write_obj(name, verts, faces, uvs):
    """verts in Blender axes; faces = lists of (vertex, uv) index pairs."""
    pts = [(-x, z, y) for x, y, z in verts]
    lo, hi = [min(p[i] for p in pts) for i in range(3)], [max(p[i] for p in pts) for i in range(3)]
    lines = [f"v {p[0]:.5f} {p[1]:.5f} {p[2]:.5f}" for p in pts] + [f"vt {u:.5f} {v:.5f}" for u, v in uvs]
    lines += ["f " + " ".join(f"{a + 1}/{b + 1}" for a, b in f) for f in faces]
    text = "\n".join(lines) + "\n"
    (SIM / f"{name}.obj").write_text(text)
    (HERE / "meshes" / f"{name}.obj").write_text(text)
    box[name] = {"size": [round(h - l, 4) for l, h in zip(lo, hi)], "centre": [round((h + l) / 2, 4) for l, h in zip(lo, hi)], "tris": sum(len(f) - 2 for f in faces)}


class Ice:
    """Flat-shaded crystals; the picture runs from the root (v 0) to the tip (v 1)."""

    def __init__(self, seed):
        self.r, self.v, self.f, self.uv = random.Random(seed), [], [], []

    def face(self, pts, uvs):
        a, b = len(self.v), len(self.uv)
        self.v += [tuple(p) for p in pts]
        self.uv += uvs
        self.f.append([(a + i, b + i) for i in range(len(pts))])

    def crystal(self, base, axis, length, width, sides=6, low=0.0, blunt=None):
        """One irregular shard: narrow root, widest at a third, off-centre point."""
        r, axis = self.r, Vector(axis).normalized()
        q = Vector((0, 0, 1)).rotation_difference(axis).to_matrix()
        turn = r.uniform(0, 6.28)
        ang = [turn + (i + r.uniform(-0.28, 0.28)) * 2 * math.pi / sides for i in range(sides)]
        wide = [r.uniform(0.72, 1.12) for _ in range(sides)]
        rows = []
        for h, k in ((low, 0.72), (0.34, 1.0), (0.70 if blunt is None else blunt, 0.62)):
            rows.append([Vector(base) + q @ Vector((math.cos(a) * width * w * k, math.sin(a) * width * w * k * 0.82, length * (h + (r.uniform(-0.07, 0.07) if h > low else 0)))) for a, w in zip(ang, wide)])
        tip = Vector(base) + q @ Vector((r.uniform(-0.3, 0.3) * width, r.uniform(-0.3, 0.3) * width, length))
        hs = (0.02, 0.36, 0.7)
        for i in range(sides):
            j, u0, u1 = (i + 1) % sides, i / sides, (i + 1) / sides
            for a in (0, 1):
                self.face([rows[a][i], rows[a][j], rows[a + 1][j], rows[a + 1][i]], [(u0, hs[a]), (u1, hs[a]), (u1, hs[a + 1]), (u0, hs[a + 1])])
            self.face([rows[2][i], rows[2][j], tip], [(u0, 0.7), (u1, 0.7), ((u0 + u1) / 2, 0.98)])
        self.face(rows[0][::-1], [(0.5 + 0.1 * math.cos(a), 0.05) for a in ang])

    def save(self, name):
        write_obj(name, self.v, self.f, self.uv)
        print(name, box[name])


def parts():
    for k, (seed, extra) in enumerate(((3, 4), (8, 3), (21, 5))):  # a fat main shard with side shards and a broken stub
        c = Ice(seed)
        c.crystal((0, 0, -0.08), (0.05, 0.02, 1), 1.08, 0.17)
        for i in range(extra):
            a = i * 2 * math.pi / extra + c.r.uniform(-0.3, 0.3)
            s = c.r.uniform(0.38, 0.72)
            c.crystal((math.cos(a) * 0.12, math.sin(a) * 0.12, -0.06), (math.cos(a) * 0.55, math.sin(a) * 0.55, 1), s, 0.10 + 0.05 * s, 5)
        c.save(f"cc_spike_{k}")
    c = Ice(5)  # one lean single shard, for the running line
    c.crystal((0, 0, -0.08), (0, 0, 1), 1.08, 0.15, 5)
    c.crystal((0.1, 0.03, -0.05), (0.5, 0.1, 1), 0.5, 0.09, 5)
    c.save("cc_spike_3")
    for k, (n, lean, r0) in enumerate(((13, 0.85, 0.62), (17, 1.5, 0.80))):  # crowns: a ring of crystals leaning out, radius about 1
        c = Ice(40 + k)
        for i in range(n):
            a = (i + c.r.uniform(-0.3, 0.3)) * 2 * math.pi / n
            s = c.r.uniform(0.62, 1.05) if i % 2 else c.r.uniform(0.35, 0.6)
            q = r0 * c.r.uniform(0.86, 1.06)
            c.crystal((math.cos(a) * q, math.sin(a) * q, -0.08), (math.cos(a) * lean, math.sin(a) * lean, 1), s, 0.11 + 0.04 * s, 5)
        c.save(f"cc_crown_{k}")
    for k in range(3):  # broken chunks, centred
        c = Ice(60 + k)
        c.crystal((0, 0, -0.5), (0.1 * k, 0.05, 1), 1.0, 0.34 + 0.05 * k, 5, blunt=0.78)
        c.save(f"cc_chunk_{k}")
    c = Ice(71)  # the thrown spear: long blade with two short barbs
    c.crystal((0, 0, -0.5), (0, 0, 1), 1.0, 0.085, 6, blunt=0.62)
    for i in range(3):
        a = i * 2.1
        c.crystal((math.cos(a) * 0.03, math.sin(a) * 0.03, -0.42), (math.cos(a) * 0.45, math.sin(a) * 0.45, 1), 0.36, 0.045, 5)
    c.save("cc_spear")
    c = Ice(72)  # a block closing round a target, with a skirt of short crystals
    c.crystal((0, 0, 0), (0.03, 0.02, 1), 1.0, 0.36, 7, blunt=0.86)
    for i in range(9):
        a = i * 0.7 + c.r.uniform(-0.2, 0.2)
        c.crystal((math.cos(a) * 0.3, math.sin(a) * 0.3, -0.04), (math.cos(a) * 0.6, math.sin(a) * 0.6, 1), c.r.uniform(0.22, 0.5), 0.09, 5)
    c.save("cc_block")
    for k in range(2):  # a piece of glacier: a jagged wall, widest in the middle
        c = Ice(80 + k)
        for i in range(9):
            x = (i - 4) * 0.23
            h = (1 - 0.13 * abs(i - 4 + k)) * c.r.uniform(0.75, 1.05)
            c.crystal((x, c.r.uniform(-0.06, 0.06), -0.08), (x * 0.25, c.r.uniform(-0.12, 0.06), 1), h, 0.17, 5, blunt=0.8)
        c.save(f"cc_wall_{k}")
    c = Ice(90)  # comet core: crystals pointing every way
    for i in range(26):
        z = 1 - 2 * (i + 0.5) / 26
        a, q = i * 2.399963, math.sqrt(1 - z * z)
        c.crystal((0, 0, 0), (q * math.cos(a), q * math.sin(a), z), c.r.uniform(0.36, 0.5), 0.13, 5, low=0.3, blunt=0.8)
    c.save("cc_comet")
    BOX.write_text(json.dumps(box, indent=0))


if args[0] == "parts":
    parts()
