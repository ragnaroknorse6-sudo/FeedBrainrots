"""Builds the spring launch pad in a scene of its own and exports it.

Run inside Blender. 1 unit = 1 stud, Z up, the raised end points to +Y.
Meshes are one per moving group and colour: Static_*, Deck_* (swings on the
hinge) and Spring1..4 (stretch). studio_setup.luau colours them by suffix.
"""

import math
import os

import bmesh
import bpy
from mathutils import Matrix, Vector

OUT = os.path.dirname(os.path.abspath(__file__))

COLORS = {  # sRGB
    "Navy": (52, 74, 122), "Dark": (44, 50, 68), "Gold": (248, 184, 52), "Steel": (158, 168, 184),
    "Cyan": (64, 214, 255), "Glow": (205, 250, 255), "Blue": (58, 176, 238), "Purple": (146, 108, 226),
    "Pink": (240, 134, 214),
}

FLOOR = 2.0  # top of the base's inner floor
HINGE = Vector((0, -5.4, 3.0))
TILT = math.radians(25)
DECK_W, DECK_L, DECK_T = 9.6, 12.0, 1.0
SPRINGS = ((-3.0, 8.6), (3.0, 8.6), (-3.0, 4.2), (3.0, 4.2))  # x, distance up the deck

pieces = {}  # name -> bmesh


def bm_for(name):
    if name not in pieces:
        pieces[name] = bmesh.new()
    return pieces[name]


def add(name, verts, faces, bevel=0.0, matrix=Matrix.Identity(4)):
    tmp = bmesh.new()
    made = [tmp.verts.new(matrix @ Vector(v)) for v in verts]
    for face in faces:
        tmp.faces.new([made[i] for i in face])
    bmesh.ops.recalc_face_normals(tmp, faces=tmp.faces)
    if bevel:
        bmesh.ops.bevel(tmp, geom=tmp.edges[:], offset=bevel, segments=1, affect="EDGES", profile=0.5,
                        clamp_overlap=True)
    mesh = bpy.data.meshes.new("tmp")
    tmp.to_mesh(mesh)
    tmp.free()
    bm_for(name).from_mesh(mesh)
    bpy.data.meshes.remove(mesh)


def prism(name, outline, z0, z1, bevel=0.0, matrix=Matrix.Identity(4)):
    n = len(outline)
    verts = [(x, y, z0) for x, y in outline] + [(x, y, z1) for x, y in outline]
    faces = [list(range(n)), list(range(n, 2 * n))]
    faces += [(i, (i + 1) % n, (i + 1) % n + n, i + n) for i in range(n)]
    add(name, verts, faces, bevel, matrix)


def box(name, size, at, bevel=0.0, matrix=Matrix.Identity(4)):
    x, y, z = (s / 2 for s in size)
    prism(name, [(-x, -y), (x, -y), (x, y), (-x, y)], -z, z, bevel, matrix @ Matrix.Translation(at))


def cyl(name, radius, height, matrix, sides=12, bevel=0.0):
    pts = [(math.cos(a) * radius, math.sin(a) * radius) for a in (math.tau * i / sides for i in range(sides))]
    prism(name, pts, 0, height, bevel, matrix)


def octagon(radius):
    """Vertices of an octagon with flat sides facing the axes, `radius` to a flat."""
    r = radius / math.cos(math.pi / 8)
    return [(math.cos(a) * r, math.sin(a) * r) for a in (math.pi / 8 + math.tau * i / 8 for i in range(8))]


def ring(name, outer, inner, z0, z1, bevel):
    o, i = octagon(outer), octagon(inner)
    for k in range(8):
        j = (k + 1) % 8
        prism(name, [o[k], o[j], i[j], i[k]], z0, z1, bevel)


def bolt(name_group, at, normal, radius=0.42):
    m = Matrix.Translation(at) @ Vector(normal).to_track_quat("Z", "Y").to_matrix().to_4x4()
    cyl(f"{name_group}_Dark", radius * 1.35, 0.1, m, 12)
    cyl(f"{name_group}_Steel", radius, 0.38, m, 6, 0.07)


# ------------------------------------------------------------ octagonal base
prism("Static_Dark", octagon(7.4), 0, 0.35, 0.1)
ring("Static_Navy", 8.5, 6.4, 0.2, 1.9, 0.18)
prism("Static_Dark", octagon(6.5), 0.35, FLOOR, 0.0)
ring("Static_Gold", 8.15, 6.35, 1.9, 2.55, 0.14)
for k in range(4):  # corner blocks on the four axis sides
    turn = Matrix.Rotation(math.tau * k / 4, 4, "Z")
    box("Static_Navy", (2.9, 1.5, 2.6), (0, 8.15, 1.45), 0.25, turn)
    box("Static_Gold", (1.5, 1.2, 0.3), (0, 7.5, 2.8), 0.08, turn)
    bolt("Static", turn @ Vector((0, 8.9, 1.35)), turn @ Vector((0, 1, 0)))
for k in range(4):  # angled sides: side bolts and frame screws
    turn = Matrix.Rotation(math.tau * k / 4 + math.pi / 4, 4, "Z")
    for s in (-1.9, 1.9):
        bolt("Static", turn @ Vector((s, 8.5, 1.05)), turn @ Vector((0, 1, 0)), 0.36)
    bolt("Static", turn @ Vector((0, 7.25, 2.55)), (0, 0, 1), 0.42)
    box("Static_Dark", (2.2, 0.5, 0.7), (0, 6.2, 2.1), 0.1, turn)  # inner brackets
# underside: mounting plate and corner supports
prism("Static_Navy", octagon(4.6), -0.12, 0.05, 0.05)
prism("Static_Dark", octagon(3.0), -0.22, -0.1, 0.05)
for k in range(8):
    p = Vector((*octagon(6.3)[k], -0.14))
    cyl("Static_Steel", 0.45, 0.2, Matrix.Translation(p), 6)

# ------------------------------------------------------------ hinge (fixed half)
for x in (-3.6, 3.6):
    box("Static_Gold", (1.3, 1.9, 0.35), (x, HINGE.y, FLOOR + 0.17), 0.08)
    box("Static_Navy", (0.8, 1.0, HINGE.z - FLOOR), (x, HINGE.y, (HINGE.z + FLOOR) / 2), 0.12)
    side = Matrix.Translation((x - 0.55, HINGE.y, HINGE.z)) @ Matrix.Rotation(math.pi / 2, 4, "Y")
    cyl("Static_Steel", 0.48, 1.1, side, 12, 0.07)
cyl("Static_Dark", 0.25, 7.2, Matrix.Translation((-3.6, HINGE.y, HINGE.z)) @ Matrix.Rotation(math.pi / 2, 4, "Y"), 8)

# ------------------------------------------------------------ raised platform
# Deck space: origin on the hinge, +Y up the slope, +Z out of the display.
DECK = Matrix.Translation(HINGE) @ Matrix.Rotation(TILT, 4, "X")


def plate(name, outline, z0, z1, bevel=0.0):
    prism(name, outline, z0, z1, bevel, DECK)


def rect(x0, x1, y0, y1, cut=0.0):
    if not cut:
        return [(x0, y0), (x1, y0), (x1, y1), (x0, y1)]
    return [(x0 + cut, y0), (x1 - cut, y0), (x1, y0 + cut), (x1, y1 - cut),
            (x1 - cut, y1), (x0 + cut, y1), (x0, y1 - cut), (x0, y0 + cut)]


hw, top = DECK_W / 2, DECK_T / 2
plate("Deck_Navy", rect(-hw, hw, -0.2, DECK_L, 0.9), -top, top, 0.2)
for s in (-1, 1):  # gold side rails and their screws
    x0, x1 = sorted((s * (hw - 0.25), s * (hw + 0.35)))
    plate("Deck_Gold", rect(x0, x1, 0.9, DECK_L - 1.1), -top - 0.1, top - 0.15, 0.12)
    for y in (2.0, DECK_L - 2.2):
        bolt("Deck", DECK @ Vector((s * (hw + 0.34), y, -0.1)), DECK.to_3x3() @ Vector((s, 0, 0)), 0.22)
plate("Deck_Cyan", rect(-2.6, 2.6, DECK_L - 0.12, DECK_L + 0.18), -0.18, 0.22, 0.06)  # glowing front edge
plate("Deck_Cyan", rect(-2.6, 2.6, -0.34, -0.1), -0.15, 0.18, 0.04)
# display: blue over purple, pink corners
dx, y0, y1 = hw - 0.75, 0.6, DECK_L - 0.7
plate("Deck_Cyan", rect(-dx - 0.18, dx + 0.18, y0 - 0.18, y1 + 0.18, 0.75), top - 0.05, top + 0.07)
plate("Deck_Blue", rect(-dx, dx, y0 + 3.6, y1, 0.0), top, top + 0.14)
plate("Deck_Purple", rect(-dx, dx, y0, y0 + 3.6), top, top + 0.14)
for sx in (-1, 1):
    for cy, sy in ((y0, 1), (y1, -1)):
        tri = [(sx * dx, cy), (sx * (dx - 1.5), cy), (sx * dx, cy + sy * 2.1)]
        plate("Deck_Pink", tri, top + 0.1, top + 0.18)
for k, base in enumerate((2.0, 4.8, 7.6)):  # three chevrons, each its own shells
    for s in (-1, 1):
        arm = [(0, base + 1.7), (s * 2.7, base), (s * 2.7, base + 1.05), (0, base + 2.75)]
        plate("Deck_Cyan", [(x * 1.08, y + (y - base - 1.35) * 0.1) for x, y in arm], top + 0.1, top + 0.2)
        plate("Deck_Glow", arm, top + 0.15, top + 0.34, 0.05)
# underside plate and moving hinge knuckles
plate("Deck_Dark", rect(-hw + 0.9, hw - 0.9, 1.0, DECK_L - 1.0, 0.6), -top - 0.3, -top + 0.05, 0.1)
for x in (-2.5, 2.5):
    knuckle = Matrix.Translation((x - 0.5, HINGE.y, HINGE.z)) @ Matrix.Rotation(math.pi / 2, 4, "Y")
    cyl("Deck_Steel", 0.45, 1.0, knuckle, 12, 0.07)
    plate("Deck_Gold", rect(x - 0.55, x + 0.55, 0.0, 1.6), -top - 0.35, -top, 0.08)


# ------------------------------------------------------------ springs
def helix(name, centre, z0, z1, radius=0.95, wire=0.2, coils=4.5, steps=14, sides=6):
    count = int(coils * steps)
    verts, faces = [], []
    for i in range(count + 1):
        a = math.tau * i / steps
        radial = Vector((math.cos(a), math.sin(a), 0))
        mid = centre + radial * radius + Vector((0, 0, z0 + wire + (z1 - z0 - 2 * wire) * i / count))
        for j in range(sides):
            b = math.tau * j / sides
            verts.append(mid + radial * (math.cos(b) * wire) + Vector((0, 0, math.sin(b) * wire)))
    for i in range(count):
        for j in range(sides):
            p, q = i * sides + j, i * sides + (j + 1) % sides
            faces.append((p, q, q + sides, p + sides))
    faces.append(list(range(sides)))
    faces.append([count * sides + j for j in range(sides)])
    add(name, verts, faces)


for index, (x, d) in enumerate(SPRINGS, 1):
    under = DECK @ Vector((x, d, -top - 0.3))
    y = under.y
    z_top = under.z - 0.45
    cyl("Static_Gold", 1.35, 0.35, Matrix.Translation((x, y, FLOOR)), 8, 0.08)
    cyl("Static_Dark", 0.55, 0.6, Matrix.Translation((x, y, FLOOR + 0.3)), 8)
    helix(f"Spring{index}", Vector((x, y, 0)), FLOOR + 0.35, z_top)
    cyl("Deck_Gold", 1.2, 0.35, Matrix.Translation((x, y, z_top)), 8, 0.08)
    box("Deck_Gold", (1.5, 1.5, 0.45), (x, y, z_top + 0.4), 0.08)

# ------------------------------------------------------------ scene and export
old = bpy.data.scenes.get("LaunchPad")
if old:
    for obj in list(old.objects):
        bpy.data.objects.remove(obj)
    bpy.data.scenes.remove(old)
scene = bpy.data.scenes.new("LaunchPad")
bpy.context.window.scene = scene

materials = {}
for color, rgb in COLORS.items():
    mat = bpy.data.materials.get("LP_" + color) or bpy.data.materials.new("LP_" + color)
    mat.use_nodes = True
    bsdf = mat.node_tree.nodes["Principled BSDF"]
    linear = [((c / 255 + 0.055) / 1.055) ** 2.4 for c in rgb]
    bsdf.inputs["Base Color"].default_value = (*linear, 1)
    bsdf.inputs["Roughness"].default_value = 0.45
    if color in ("Cyan", "Glow"):
        bsdf.inputs["Emission Color"].default_value = (*linear, 1)
        bsdf.inputs["Emission Strength"].default_value = 0.6
    materials[color] = mat

triangles = {}
for name, bm in sorted(pieces.items()):
    full = name + "_Steel" if name.startswith("Spring") else name
    mesh = bpy.data.meshes.new("LP_" + full)
    bmesh.ops.triangulate(bm, faces=bm.faces)
    bm.to_mesh(mesh)
    bm.free()
    obj = bpy.data.objects.new(full, mesh)
    obj.data.materials.append(materials[full.split("_")[-1]])
    scene.collection.objects.link(obj)
    triangles[full] = len(mesh.polygons)

for obj in scene.objects:
    obj.select_set(True)
bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, "LaunchPad.fbx"), use_selection=True,
                         object_types={"MESH"}, axis_forward="-Z", axis_up="Y", add_leaf_bones=False)
bpy.data.libraries.write(os.path.join(OUT, "LaunchPad.blend"), {scene}, fake_user=True)
