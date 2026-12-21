"""Builds the 3D leaderboard, exports Leaderboard.fbx / .blend and renders previews.

Run headless: blender --background --factory-startup --python build_leaderboard.py
1 unit = 1 stud, Z up, the front faces -Y, origin on the ground under the middle.
Meshes are named <Group>__<Material>; studio_setup.luau colours and sorts them.
No player information is modelled: the game fills the row surfaces.
"""

import math
import os
import random

import bmesh
import bpy
from mathutils import Matrix, Vector

OUT = os.path.dirname(os.path.abspath(__file__))
rng = random.Random(7)

COLORS = {  # sRGB
    "Wood": (122, 70, 40), "WoodDark": (82, 45, 30), "Gold": (250, 184, 40), "GoldDark": (190, 120, 24),
    "GoldLight": (255, 218, 82), "Cream": (255, 246, 214), "Silver": (158, 176, 208), "SilverDark": (96, 112, 148),
    "Bronze": (208, 116, 52), "BronzeDark": (138, 72, 36), "Navy": (30, 34, 54), "Slate": (60, 68, 96),
    "SlateTrim": (112, 124, 156), "Neon": (70, 222, 255), "Cyan": (52, 160, 205), "Red": (216, 40, 44),
    "Stone": (136, 134, 152), "StoneDark": (100, 98, 118), "Leaf": (92, 190, 52), "LeafDark": (52, 140, 44),
    "Avatar": (206, 212, 224),
}

pieces = {}


def add(name, verts, faces, bevel=0.0, matrix=Matrix.Identity(4), segments=2):
    tmp = bmesh.new()
    made = [tmp.verts.new(matrix @ Vector(v)) for v in verts]
    for face in faces:
        tmp.faces.new([made[i] for i in face])
    bmesh.ops.recalc_face_normals(tmp, faces=tmp.faces)
    if bevel:
        bmesh.ops.bevel(tmp, geom=tmp.edges[:], offset=bevel, segments=segments, affect="EDGES",
                        profile=0.5, clamp_overlap=True)
    mesh = bpy.data.meshes.new("tmp")
    tmp.to_mesh(mesh)
    tmp.free()
    pieces.setdefault(name, bmesh.new()).from_mesh(mesh)
    bpy.data.meshes.remove(mesh)


def prism(name, outline, y0, y1, bevel=0.0, matrix=Matrix.Identity(4), segments=2):
    """A front-facing (x, z) outline extruded from depth y0 to y1."""
    n = len(outline)
    verts = [(x, y0, z) for x, z in outline] + [(x, y1, z) for x, z in outline]
    faces = [list(range(n)), list(range(n, 2 * n))]
    faces += [(i, (i + 1) % n, (i + 1) % n + n, i + n) for i in range(n)]
    add(name, verts, faces, bevel, matrix, segments)


def slab(name, outline, z0, z1, bevel=0.0, matrix=Matrix.Identity(4)):
    """A top-down (x, y) outline extruded upwards."""
    n = len(outline)
    verts = [(x, y, z0) for x, y in outline] + [(x, y, z1) for x, y in outline]
    faces = [list(range(n)), list(range(n, 2 * n))]
    faces += [(i, (i + 1) % n, (i + 1) % n + n, i + n) for i in range(n)]
    add(name, verts, faces, bevel, matrix)


def box(name, size, at, bevel=0.0, matrix=None):
    sx, sy, sz = (s / 2 for s in size)
    m = Matrix.Translation(at) @ (matrix or Matrix.Identity(4))
    prism(name, [(-sx, -sz), (sx, -sz), (sx, sz), (-sx, sz)], -sy, sy, bevel, m)


def rounded(x0, x1, z0, z1, r, steps=4):
    pts = []
    for cx, cz, a in ((x1 - r, z1 - r, 0), (x0 + r, z1 - r, 90), (x0 + r, z0 + r, 180), (x1 - r, z0 + r, 270)):
        for i in range(steps + 1):
            t = math.radians(a + 90 * i / steps)
            pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
    return pts


def circle(cx, cz, r, sides=20, scallop=0.0):
    return [(cx + (r + (scallop if i % 2 == 0 else 0)) * math.cos(math.tau * i / sides),
             cz + (r + (scallop if i % 2 == 0 else 0)) * math.sin(math.tau * i / sides)) for i in range(sides)]


def star_points(cx, cz, r, inner=0.52):
    pts = []
    for i in range(10):
        a = math.pi / 2 + math.tau * i / 10
        k = r if i % 2 == 0 else r * inner
        pts.append((cx + k * math.cos(a), cz + k * math.sin(a)))
    return pts


def star(name, rim, cx, cz, r, y, depth):
    prism(rim, star_points(cx, cz, r), y, y + depth, r * 0.09)
    prism(name, star_points(cx, cz, r * 0.72), y - depth * 0.45, y + 0.05, r * 0.11)


def ball(name, at, radius, squash=(1, 1, 1), sub=2):
    tmp = bmesh.new()
    bmesh.ops.create_icosphere(tmp, subdivisions=sub, radius=radius)
    tmp.verts.ensure_lookup_table()
    verts = [(v.co.x * squash[0], v.co.y * squash[1], v.co.z * squash[2]) for v in tmp.verts]
    faces = [[v.index for v in f.verts] for f in tmp.faces]
    tmp.free()
    add(name, verts, faces, matrix=Matrix.Translation(at))


def rod(name, a, b, radius, sides=12, bevel=0.0):
    a, b = Vector(a), Vector(b)
    d = b - a
    m = Matrix.Translation(a) @ d.to_track_quat("Z", "Y").to_matrix().to_4x4()
    pts = [(radius * math.cos(math.tau * i / sides), radius * math.sin(math.tau * i / sides)) for i in range(sides)]
    slab(name, pts, 0, d.length, bevel, m)


def bolt(at, radius=0.22):
    x, y, z = at
    prism("Bolts__SilverDark", circle(x, z, radius * 1.5, 12), y - 0.06, y + 0.1)
    prism("Bolts__GoldLight", circle(x, z, radius, 6), y - 0.22, y, 0.06)


# ---------------------------------------------------------------- podium
def ellipse(rx, ry, a0, a1, steps):
    return [(rx * math.cos(a0 + (a1 - a0) * i / steps), ry * math.sin(a0 + (a1 - a0) * i / steps))
            for i in range(steps + 1)]


def blocks(name_a, name_b, rx, ry, depth, z0, z1, count, gap, bevel):
    step = math.tau / count
    for k in range(count):
        a0, a1 = k * step + gap, (k + 1) * step - gap
        outline = ellipse(rx, ry, a0, a1, 2) + list(reversed(ellipse(rx - depth, ry - depth, a0, a1, 2)))
        slab(name_a if k % 3 else name_b, outline, z0, z1 - rng.uniform(0, 0.08), bevel)


def band(name, rx, ry, depth, z0, z1, bevel=0.05, steps=64):
    for k in range(4):
        a0, a1 = k * math.pi / 2, (k + 1) * math.pi / 2
        outline = ellipse(rx, ry, a0, a1, steps // 4) + list(reversed(ellipse(rx - depth, ry - depth, a0, a1, steps // 4)))
        slab(name, outline, z0, z1, bevel)


blocks("StoneBase__Stone", "StoneBase__StoneDark", 14.0, 8.6, 2.6, 0.0, 2.2, 26, 0.008, 0.18)
slab("StoneBase__StoneDark", ellipse(11.9, 6.5, 0, math.tau, 48)[:-1], 0.0, 1.9)
blocks("StoneBase__Stone", "StoneBase__StoneDark", 11.8, 7.0, 2.2, 2.2, 3.5, 22, 0.01, 0.16)
slab("StoneBase__Stone", ellipse(9.8, 5.0, 0, math.tau, 48)[:-1], 1.9, 3.4, 0.1)
band("NeonAccents__Neon", 14.12, 8.72, 0.3, 0.75, 1.15, 0.04)
band("GoldTrim__Gold", 13.7, 8.3, 1.1, 2.15, 2.5)
band("GoldTrim__GoldDark", 11.95, 7.15, 0.55, 3.45, 3.8)
for x in (-6.2, 6.2):
    box("StoneBase__StoneDark", (2.3, 2.0, 2.5), (x, -7.9, 1.25), 0.28)

# front plaque with its star
prism("GoldTrim__GoldDark", [(-5.2, 3.4), (-4.2, 1.5), (4.2, 1.5), (5.2, 3.4), (4.4, 4.7), (1.6, 4.7), (0, 5.9),
                             (-1.6, 4.7), (-4.4, 4.7)], -8.75, -7.6, 0.2)
prism("GoldTrim__Gold", [(-4.5, 3.4), (-3.8, 2.0), (3.8, 2.0), (4.5, 3.4), (3.9, 4.2), (-3.9, 4.2)], -9.0, -8.6, 0.14)
star("Stars__GoldLight", "Stars__GoldDark", 0, 3.45, 2.3, -9.35, 0.5)

# portal disc in front of the board
for name, r, z0, z1 in (("GoldTrim__GoldDark", 4.9, 3.4, 3.85), ("Supports__SilverDark", 4.2, 3.8, 4.5),
                        ("NeonAccents__Neon", 3.3, 4.4, 4.62)):
    slab(name, [(x, y - 2.4) for x, y in circle(0, 0, r, 32)], z0, z1, 0.12)

# ---------------------------------------------------------------- legs
for s in (-1, 1):
    box("Supports__Stone", (2.6, 2.6, 1.7), (s * 8.0, 0, 4.35), 0.24)
    box("Supports__StoneDark", (2.2, 2.2, 0.5), (s * 8.0, 0, 5.4), 0.1)
    box("MainFrame__Wood", (1.7, 1.6, 4.2), (s * 8.0, 0, 7.3), 0.16)
    box("MainFrame__WoodDark", (0.3, 0.2, 3.2), (s * 8.0, -0.82, 7.1), 0.05)
    bolt((s * 8.0, -1.35, 4.35), 0.28)

# ---------------------------------------------------------------- frame and panel
box("Backing__Navy", (16.6, 1.0, 12.7), (0, 0.1, 15.15), 0.1)
for i in range(7):  # planks behind
    box("MainFrame__Wood" if i % 2 else "MainFrame__WoodDark", (2.55, 0.5, 13.2), (-7.65 + i * 2.55, 0.75, 15.15), 0.14)
for s in (-1, 1):
    box("MainFrame__Wood", (1.9, 2.0, 14.6), (s * 9.05, 0, 15.3), 0.25)
    box("NeonAccents__Neon", (0.55, 0.35, 11.8), (s * 8.95, -1.08, 15.4), 0.12)
    box("Brackets__SilverDark", (0.95, 0.2, 12.4), (s * 8.95, -0.98, 15.4), 0.08)
box("MainFrame__Wood", (19.0, 2.0, 1.2), (0, 0, 22.0), 0.2)
box("MainFrame__Wood", (19.0, 2.0, 1.3), (0, 0, 8.45), 0.2)
box("MainFrame__WoodDark", (17.2, 1.4, 0.35), (0, -0.4, 9.25), 0.08)
box("MainFrame__WoodDark", (17.2, 1.4, 0.35), (0, -0.4, 21.3), 0.08)
box("Brackets__SilverDark", (15.6, 0.2, 0.8), (0, -0.98, 8.55), 0.08)
box("NeonAccents__Neon", (15.0, 0.35, 0.4), (0, -1.08, 8.55), 0.1)
box("NeonAccents__Neon", (19.0, 0.6, 0.45), (0, -0.7, 22.55), 0.1)
for s in (-1, 1):
    # chunky cyan corner blocks
    box("Brackets__Cyan", (2.7, 2.6, 2.5), (s * 9.5, 0, 9.1), 0.35)
    box("NeonAccents__Neon", (0.75, 0.2, 1.3), (s * 9.5, -1.33, 9.1), 0.25)
    box("Brackets__SilverDark", (0.35, 0.2, 0.85), (s * 9.5, -1.42, 9.1), 0.1)
    box("Brackets__Cyan", (2.0, 2.4, 1.6), (s * 9.5, 0, 22.2), 0.3)
    bolt((s * 10.35, -1.34, 8.25), 0.14)
    bolt((s * 9.05, -1.05, 20.9))
    bolt((s * 9.05, -1.05, 10.9))
    # diagonal timbers behind the title, capped in cyan
    for a, b in (((s * 9.0, 0.7, 21.8), (s * 12.3, 0.7, 23.0)), ((s * 8.2, 0.9, 22.4), (s * 7.2, 0.9, 27.6))):
        rod("MainFrame__WoodDark", a, b, 0.6, 8, 0.1)
    box("Brackets__Cyan", (1.6, 1.5, 1.5), (s * 12.7, 0.3, 22.9), 0.26, Matrix.Rotation(s * 0.35, 4, "Y"))
    box("Brackets__Cyan", (1.7, 1.5, 1.6), (s * 7.2, 0.6, 28.1), 0.26, Matrix.Rotation(-s * 0.3, 4, "Y"))

# ---------------------------------------------------------------- five identical entry rows
ROW_Z = [18.65, 16.65, 14.65, 12.65, 10.65]  # also in studio_setup.luau
STYLES = [("GoldDark", "Gold"), ("SilverDark", "Silver"), ("BronzeDark", "Bronze"), ("SlateTrim", "Slate"),
          ("SlateTrim", "Slate")]
for i, (z, (edge, face)) in enumerate(zip(ROW_Z, STYLES), 1):
    g = f"Entry_{i:02d}"
    prism(f"{g}__{edge}", rounded(-7.75, 7.75, z - 0.87, z + 0.87, 0.45), -0.7, -0.3, 0.07)
    prism(f"{g}__{face}", rounded(-7.57, 7.57, z - 0.69, z + 0.69, 0.32), -0.85, -0.5, 0.06)
    # avatar holder; the portrait itself is drawn by the game
    prism(f"AvatarSocket_{i:02d}__{edge}", circle(-3.95, z, 0.72, 24), -0.98, -0.7, 0.05)
    prism(f"AvatarSocket_{i:02d}__Avatar", circle(-3.95, z, 0.58, 24), -1.02, -0.9, 0.02)
    if i <= 3:
        m = f"Medal_{i:02d}"
        metal = ("GoldLight", "Silver", "Bronze")[i - 1]
        prism(f"{m}__{edge}", circle(-6.3, z - 0.05, 0.8, 20, 0.14), -1.04, -0.75, 0.05)
        prism(f"{m}__{metal}", circle(-6.3, z - 0.05, 0.62, 24), -1.14, -0.95, 0.06)
        for s in (-1, 1):  # laurel leaves
            for k in range(3):
                a = math.radians(-90 + s * (38 + 32 * k))
                ball(f"{m}__{metal}", (-6.3 + 0.95 * math.cos(a), -0.92, z - 0.05 + 0.82 * math.sin(a)), 0.18,
                     (1, 0.6, 1), 1)
prism("Medal_01__GoldLight", [(-6.95, 19.3), (-5.65, 19.3), (-5.5, 20.15), (-6.0, 19.75), (-6.3, 20.3),
                              (-6.6, 19.75), (-7.1, 20.15)], -1.2, -0.85, 0.07)
box("Supports__SilverDark", (15.4, 0.2, 0.08), (0, -0.55, 19.65), 0.02)  # under the header

# ---------------------------------------------------------------- title plaque
def arc(x):
    return 24.95 - 1.5 * (x / 9.6) ** 2


def arch(half, up, down, steps=28):
    xs = [-half + 2 * half * i / steps for i in range(steps + 1)]
    return [(x, arc(x) - down) for x in xs] + [(x, arc(x) + up) for x in reversed(xs)]


prism("TitlePlaque__WoodDark", arch(10.0, 2.15, 2.0), -1.55, -0.5, 0.18)
prism("TitlePlaque__GoldDark", arch(9.65, 1.85, 1.72), -1.95, -1.4, 0.16)
prism("TitlePlaque__Gold", arch(9.25, 1.5, 1.38), -2.15, -1.8, 0.1)
for s in (-1, 1):  # ribbon ends
    prism("TitlePlaque__GoldDark", [(s * 9.3, 25.0), (s * 11.3, 24.3), (s * 10.4, 23.0), (s * 11.0, 21.6),
                                    (s * 9.0, 22.0)], -1.2, -0.6, 0.12)
box("Supports__SilverDark", (8.0, 1.2, 1.2), (0, -1.0, 22.45), 0.22)
box("NeonAccents__Neon", (6.0, 0.25, 0.4), (0, -1.65, 22.45), 0.1)


def title_text(name, offset, depth, y):
    curve = bpy.data.curves.new("title", "FONT")
    curve.body = "LEADERBOARD"
    for path in (r"C:\Windows\Fonts\ARLRDBD.TTF", r"C:\Windows\Fonts\ariblk.ttf"):
        if os.path.exists(path):
            curve.font = bpy.data.fonts.load(path)
            break
    curve.size, curve.align_x, curve.align_y = 2.3, "CENTER", "CENTER"
    curve.offset, curve.extrude, curve.resolution_u = offset, depth, 3
    obj = bpy.data.objects.new("title", curve)
    bpy.context.scene.collection.objects.link(obj)
    mesh = bpy.data.meshes.new_from_object(obj.evaluated_get(bpy.context.evaluated_depsgraph_get()))
    xs = [v.co.x for v in mesh.vertices]
    fit = 16.6 / (max(xs) - min(xs))
    for v in mesh.vertices:
        x, up, out = v.co.x * fit, v.co.y * 1.08, v.co.z
        v.co = (x, y - out, arc(x) + up)
    pieces.setdefault(name, bmesh.new()).from_mesh(mesh)
    bpy.data.objects.remove(obj)


title_text("TitleText__WoodDark", 0.11, 0.14, -2.22)
title_text("TitleText__Cream", 0.012, 0.14, -2.34)

# ---------------------------------------------------------------- crown
CY = -1.2
prism("Crown__Gold", [(-2.6, 27.5), (2.6, 27.5), (3.25, 30.6), (1.45, 29.2), (0, 31.6), (-1.45, 29.2), (-3.25, 30.6)],
      CY - 0.45, CY + 0.45, 0.14)
box("Crown__GoldDark", (5.6, 1.25, 0.7), (0, CY, 27.3), 0.2)
box("Crown__GoldLight", (5.3, 1.35, 0.22), (0, CY, 27.75), 0.08)
for x, z, r in ((-3.25, 30.85, 0.45), (0, 31.95, 0.55), (3.25, 30.85, 0.45)):
    ball("Crown__GoldLight", (x, CY, z), r)
star("Stars__Cream", "Stars__GoldDark", 0, 29.0, 1.1, CY - 0.62, 0.3)

# ---------------------------------------------------------------- wings, stars
for s, g in ((-1, "LeftWing"), (1, "RightWing")):
    for k, (length, angle, z, half) in enumerate(((7.0, 46, 25.0, 0.8), (7.2, 29, 24.5, 0.9), (6.8, 12, 23.9, 0.9),
                                                  (5.4, -4, 23.4, 0.8))):
        outline = [(0, -half * 0.6), (length * 0.55, -half)]
        outline += [(length - half + half * math.cos(t), half * math.sin(t))
                    for t in (math.radians(d) for d in range(-90, 91, 30))]
        outline += [(length * 0.55, half), (0, half * 0.6)]
        a = math.radians(angle)
        pts = [(s * (4.8 + x * math.cos(a) - w * math.sin(a)), z + x * math.sin(a) + w * math.cos(a)) for x, w in outline]
        prism(f"{g}__{'GoldLight' if k % 2 == 0 else 'Gold'}", pts, -0.45 + k * 0.1, 0.3 + k * 0.1, 0.26)
    star("Stars__GoldLight", "Stars__Gold", s * 11.15, 23.8, 2.3, -1.9, 0.75)

# ---------------------------------------------------------------- side banners
for s in (-1, 1):
    rod("BannerRods__Red", (s * 9.9, -0.6, 20.4), (s * 14.7, -0.6, 20.4), 0.42)
    for x in (10.15, 14.35):
        rod("BannerRods__Gold", (s * x, -0.6, 20.4), (s * (x + 0.35), -0.6, 20.4), 0.56, 12, 0.06)
    ball("BannerRods__GoldLight", (s * 15.2, -0.6, 20.4), 0.72)
    box("Brackets__SilverDark", (0.9, 1.0, 1.2), (s * 10.15, -0.4, 20.4), 0.15)
    cx = s * 12.35
    outline = [(cx - 1.85, 20.3), (cx + 1.85, 20.3), (cx + 1.85, 13.5), (cx, 14.8), (cx - 1.85, 13.5)]
    prism("Banners__Red", outline, -0.95, -0.7, 0.05)
    for x in (-1.45, 1.45):
        box("Banners__Gold", (0.2, 0.08, 5.6), (cx + x, -0.98, 17.2), 0.02)
    for x0, x1 in ((-1.45, 0.0), (0.0, 1.45)):
        za, zb = (14.3, 15.3) if x0 < 0 else (15.3, 14.3)
        prism("Banners__Gold", [(cx + x0, za), (cx + x1, zb), (cx + x1, zb + 0.22), (cx + x0, za + 0.22)],
              -1.02, -0.94)
    star("Stars__GoldLight", "Stars__Gold", cx, 17.8, 1.05, -1.12, 0.2)

# ---------------------------------------------------------------- plants and floating rocks
for s in (-1, 1):
    base = Vector((s * 10.4, -2.0, 3.6))
    ball("Plants__LeafDark", base + Vector((0, 0, 0.2)), 0.6, (1.3, 1.2, 0.8), 1)
    for k in range(9):
        yaw = math.tau * k / 9 + rng.uniform(-0.2, 0.2)
        lift = rng.uniform(0.55, 1.1)
        length = rng.uniform(2.0, 2.9)
        direction = Vector((math.cos(yaw) * math.cos(lift), math.sin(yaw) * math.cos(lift), math.sin(lift)))
        side = direction.cross(Vector((0, 0, 1))).normalized() * 0.55
        mid, tip = base + direction * length * 0.55, base + direction * length + Vector((0, 0, -0.25))
        verts = [base, mid + side, tip, mid - side, mid + Vector((0, 0, 0.3)), mid - Vector((0, 0, 0.05))]
        faces = [(0, 1, 4), (1, 2, 4), (2, 3, 4), (3, 0, 4), (0, 5, 1), (1, 5, 2), (2, 5, 3), (3, 5, 0)]
        add("Plants__Leaf" if k % 2 else "Plants__LeafDark", verts, faces)
    for x, z, r in ((12.9, 11.9, 0.95), (12.4, 9.3, 0.65)):
        box("Rocks__Stone", (r * 1.5, r * 1.4, r * 1.6), (s * x, -0.2, z), r * 0.3,
            Matrix.Rotation(rng.uniform(-0.6, 0.6), 4, "Y") @ Matrix.Rotation(rng.uniform(-0.5, 0.5), 4, "Z"))

# ---------------------------------------------------------------- objects, collections, export
scene = bpy.context.scene
for obj in list(scene.collection.objects):
    bpy.data.objects.remove(obj)
for col in list(scene.collection.children):
    bpy.data.collections.remove(col)


def linear(c):
    return tuple(((v / 255) / 12.92 if v / 255 <= 0.04045 else (((v / 255) + 0.055) / 1.055) ** 2.4) for v in c)


materials = {}
for key, rgb in COLORS.items():
    mat = bpy.data.materials.new("LB_" + key)
    mat.use_nodes = True
    bsdf = mat.node_tree.nodes["Principled BSDF"]
    bsdf.inputs["Base Color"].default_value = (*linear(rgb), 1)
    bsdf.inputs["Roughness"].default_value = 0.45
    if key.startswith(("Gold", "Silver", "Bronze")):
        bsdf.inputs["Metallic"].default_value = 0.35
    if key == "Neon":
        bsdf.inputs["Emission Color"].default_value = (*linear(rgb), 1)
        bsdf.inputs["Emission Strength"].default_value = 1.6
    mat.diffuse_color = (*linear(rgb), 1)
    materials[key] = mat

COLLECTIONS = {
    "TitlePlaque": "Title", "TitleText": "Title", "Crown": "Title", "LeftWing": "Decorations",
    "RightWing": "Decorations", "Stars": "Decorations", "Banners": "Decorations", "BannerRods": "Decorations",
    "Rocks": "Decorations", "Entry": "DisplayPanel", "Medal": "DisplayPanel", "AvatarSocket": "DisplayPanel",
    "Backing": "DisplayPanel", "NeonAccents": "Lighting", "StoneBase": "Podium", "GoldTrim": "Podium",
    "Plants": "Podium",
}
root = bpy.data.collections.new("Leaderboard")
scene.collection.children.link(root)
groups = {}
triangles = {}
for name, bm in sorted(pieces.items()):
    bmesh.ops.triangulate(bm, faces=bm.faces)
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    triangles[name] = len(mesh.polygons)
    bm.free()
    mesh.materials.append(materials[name.split("__")[1]])
    obj = bpy.data.objects.new(name, mesh)
    prefix = name.split("__")[0]
    folder = COLLECTIONS.get(prefix) or COLLECTIONS.get(prefix.split("_")[0]) or "MainFrame"
    if folder not in groups:
        groups[folder] = bpy.data.collections.new(folder)
        root.children.link(groups[folder])
    groups[folder].objects.link(obj)
    # pivot at the middle of the piece
    centre = sum((Vector(c) for c in obj.bound_box), Vector()) / 8
    mesh.transform(Matrix.Translation(-centre))
    obj.location = centre

for obj in root.all_objects:
    obj.select_set(True)
bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, "Leaderboard.fbx"), use_selection=True,
                         object_types={"MESH"}, axis_forward="-Z", axis_up="Y", add_leaf_bones=False)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(OUT, "Leaderboard.blend"))

print("MESHES", len(triangles), "TRIS", sum(triangles.values()), "MAX", max(triangles.items(), key=lambda kv: kv[1]))

# ---------------------------------------------------------------- previews (not exported)
world = bpy.data.worlds.new("w")
scene.world = world
world.use_nodes = True
world.node_tree.nodes["Background"].inputs["Color"].default_value = (0.045, 0.045, 0.055, 1)
world.node_tree.nodes["Background"].inputs["Strength"].default_value = 1.0
for energy, rot in ((3.0, (50, 0, -30)), (1.4, (65, 0, 55)), (1.6, (55, 0, 180))):
    sun = bpy.data.lights.new("sun", "SUN")
    sun.energy = energy
    o = bpy.data.objects.new("sun", sun)
    o.rotation_euler = [math.radians(a) for a in rot]
    scene.collection.objects.link(o)
cam = bpy.data.cameras.new("cam")
cam.lens = 85
camera = bpy.data.objects.new("cam", cam)
scene.collection.objects.link(camera)
scene.camera = camera
scene.render.engine = "BLENDER_EEVEE"
scene.render.resolution_x = scene.render.resolution_y = 1100
scene.view_settings.view_transform = "Standard"
TARGET = Vector((0, 0, 16))
for label, yaw, pitch in (("front", 0, 9), ("angle", 35, 18), ("back", 160, 15)):
    y, p = math.radians(yaw), math.radians(pitch)
    camera.location = TARGET + Vector((math.sin(y) * math.cos(p), -math.cos(y) * math.cos(p), math.sin(p))) * 88
    camera.rotation_euler = (TARGET - camera.location).to_track_quat("-Z", "Y").to_euler()
    scene.render.filepath = os.path.join(OUT, f"preview_{label}.png")
    bpy.ops.render.render(write_still=True)
