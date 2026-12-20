# Runs INSIDE Blender. Builds the CanoeGondolier from its reference sheet.
# Design units are reference-sheet pixels (front view): X right, Z up, front = -Y.
# Everything is scaled to HEIGHT studs at the end.
import bpy, bmesh, math
from mathutils import Vector, Matrix

HEIGHT = 3.0  # studs, design doc 2.2f
NAME = "CanoeGondolier"

col = bpy.data.collections.get("COL_" + NAME)
if col:
    for o in list(col.objects):
        bpy.data.objects.remove(o, do_unlink=True)
else:
    col = bpy.data.collections.new("COL_" + NAME)
    bpy.context.scene.collection.children.link(col)

PALETTE = {
    "Hull": ("2B2624", 0.55, 0.0), "HullInner": ("3A302B", 0.65, 0.0),
    "Rim": ("4A403A", 0.45, 0.0), "Seam": ("141110", 0.8, 0.0),
    "Face": ("332C29", 0.5, 0.0), "Ivory": ("F1E3C2", 0.4, 0.0),
    "Pupil": ("120D0B", 0.2, 0.0), "Shine": ("FFFFFF", 0.2, 0.0),
    "Mouth": ("140807", 0.6, 0.0), "Tongue": ("B8393B", 0.4, 0.0),
    "Gold": ("E8A81E", 0.25, 1.0), "Wood": ("B9844A", 0.5, 0.0),
    "Scarf": ("C8141C", 0.6, 0.0), "Leather": ("D4151D", 0.25, 0.0),
    "LeatherDark": ("6E080D", 0.3, 0.0), "Foot": ("1E1C1C", 0.6, 0.0),
}

def lin(c):
    return ((c + 0.055) / 1.055) ** 2.4 if c > 0.04045 else c / 12.92

def material(key):
    hx, rough, metal = PALETTE[key]
    m = bpy.data.materials.get("CG_" + key) or bpy.data.materials.new("CG_" + key)
    rgba = tuple(lin(int(hx[i:i + 2], 16) / 255) for i in (0, 2, 4)) + (1.0,)
    m.diffuse_color = rgba
    m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = rgba
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    return m

parts = {}  # part name -> list of objects, joined at the end

def add(part, key, verts, faces, smooth=True):
    me = bpy.data.meshes.new(part)
    me.from_pydata([tuple(v) for v in verts], [], faces)
    bm = bmesh.new(); bm.from_mesh(me)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.05)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(me); bm.free()
    me.materials.append(material(key))
    for p in me.polygons:
        p.use_smooth = smooth
    o = bpy.data.objects.new(part, me)
    col.objects.link(o)
    parts.setdefault(part, []).append(o)
    return o

def grid(part, key, rows, wrap=False):
    """rows: list of equally long point lists; quads between neighbours."""
    n = len(rows[0]); verts = [p for r in rows for p in r]; faces = []
    for i in range(len(rows) - 1):
        for j in range(n if wrap else n - 1):
            k = (j + 1) % n
            faces.append((i * n + j, i * n + k, (i + 1) * n + k, (i + 1) * n + j))
    return add(part, key, verts, faces)

def spline(pts, steps):
    """Catmull-Rom through pts."""
    P = [Vector(p) for p in pts]; P = [P[0]] + P + [P[-1]]; out = []
    for i in range(1, len(P) - 2):
        for s in range(steps):
            t = s / steps; a, b, c, d = P[i - 1], P[i], P[i + 1], P[i + 2]
            out.append(0.5 * (2 * b + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t * t
                              + (-a + 3 * b - 3 * c + d) * t ** 3))
    out.append(P[-2])
    return out

def tube(part, key, pts, radii, sides=10, steps=6):
    path = spline(pts, steps) if steps else [Vector(p) for p in pts]
    n = len(path); rows = []; normal = None
    for i, p in enumerate(path):
        t = (path[min(i + 1, n - 1)] - path[max(i - 1, 0)]).normalized()
        if normal is None:
            normal = t.orthogonal().normalized()
        normal = (normal - t * normal.dot(t)).normalized()
        side = t.cross(normal)
        f = i / (n - 1) * (len(radii) - 1); a = int(min(f, len(radii) - 2))
        r = radii[a] + (radii[a + 1] - radii[a]) * (f - a)
        rows.append([p + (normal * math.cos(q) + side * math.sin(q)) * r
                     for q in (2 * math.pi * k / sides for k in range(sides))])
    o = grid(part, key, rows, wrap=True)
    bm = bmesh.new(); bm.from_mesh(o.data)
    bmesh.ops.holes_fill(bm, edges=[e for e in bm.edges if e.is_boundary], sides=0)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(o.data); bm.free()
    return o

def ball(part, key, centre, size, seg=16, rings=10, rot=None):
    c = Vector(centre); M = rot or Matrix.Identity(3); rows = []
    for i in range(rings + 1):
        phi = -math.pi / 2 + math.pi * i / rings
        rows.append([c + M @ Vector((size[0] * math.cos(phi) * math.cos(2 * math.pi * j / seg),
                                     size[1] * math.cos(phi) * math.sin(2 * math.pi * j / seg),
                                     size[2] * math.sin(phi))) for j in range(seg)])
    return grid(part, key, rows, wrap=True)

def slab(part, key, outline, thick, matrix, bevel):
    """2D outline (u, v) in the local XZ plane, extruded along local Y."""
    bm = bmesh.new()
    vs = [bm.verts.new((u, -thick / 2, v)) for u, v in outline]
    f = bm.faces.new(vs)
    ext = bmesh.ops.extrude_face_region(bm, geom=[f])
    bmesh.ops.translate(bm, verts=[g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)],
                        vec=(0, thick, 0))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bmesh.ops.bevel(bm, geom=list(bm.edges), offset=bevel, segments=2, affect="EDGES",
                    clamp_overlap=True, profile=0.6)
    bmesh.ops.transform(bm, matrix=matrix, verts=bm.verts)
    bm.verts.ensure_lookup_table(); bm.verts.index_update()
    verts = [v.co.copy() for v in bm.verts]
    faces = [[v.index for v in face.verts] for face in bm.faces]
    bm.free()
    return add(part, key, verts, faces, smooth=False)

# ---------------- hull profile ----------------
Z0, Z1 = 17.0, 612.0
WIDTHS = [(17, 3), (37, 12), (97, 27), (177, 40), (277, 49), (367, 51), (457, 46), (517, 38), (567, 23), (612, 3)]
THICK = 7.0

def width(z):
    for (za, a), (zb, b) in zip(WIDTHS, WIDTHS[1:]):
        if z <= zb:
            return 1.13 * (a + (b - a) * max(0.0, (z - za) / (zb - za)))
    return WIDTHS[-1][1]

def rimy(z):
    t = (z - Z0) / (Z1 - Z0)
    return 24 * (1 - (2 * t - 1) ** 2) - 14  # banana: the middle bows back

def depth(z):
    return 76 * (width(z) / 58) ** 0.8

def outer(z, a, grow=0.0):  # a: 0 = right rim, pi/2 = back, pi = left rim
    return Vector(((width(z) + grow) * math.cos(a), rimy(z) + (depth(z) + grow) * math.sin(a), z))

def inner(z, a):
    w = max(width(z) - THICK, 0.5); d = max(depth(z) - THICK, 0.5)
    return Vector((w * math.cos(a), rimy(z) + d * math.sin(a), z))

zs = [Z0 + (Z1 - Z0) * i / 48 for i in range(49)]
ang = [math.pi * j / 20 for j in range(21)]
grid("Hull", "Hull", [[outer(z, a) for a in ang] for z in zs])
grid("HullInner", "HullInner", [[inner(z, a) for a in ang] for z in zs])
for a, sign in ((0, 1), (math.pi, -1)):
    grid("Rim", "Rim", [[outer(z, a), inner(z, a)] for z in zs])
    tube("Rim", "Rim", [outer(z, a) for z in zs[::3]], [2, 4.5, 5, 4.5, 2], sides=8, steps=3)
# plank seams on the back and sides
for a in (0.45, 0.95, math.pi / 2, math.pi - 0.95, math.pi - 0.45):
    tube("Seam", "Seam", [outer(z, a, 0.3) for z in zs[1:-1:3]], [0.4, 1.0, 1.0, 0.4], sides=5, steps=2)

# ---------------- closed face panel (top) and lower deck (bottom) ----------------
def panel(part, key, z_lo, z_hi, bulge, rows=18):
    out = []
    for i in range(rows + 1):
        z = z_lo + (z_hi - z_lo) * i / rows
        w = max(width(z) - 3, 0.5)
        out.append([Vector((w * u, rimy(z) - bulge * math.cos(u * math.pi / 2), z))
                    for u in (-1 + 2 * j / 16 for j in range(17))])
    return grid(part, key, out)

panel("Face", "Face", 425, Z1 - 4, 18)
panel("Hull", "Hull", Z0 + 2, 62, 3, rows=5)

def face_y(x, z):
    u = max(-1.0, min(1.0, x / max(width(z) - 3, 0.5)))
    return rimy(z) - 18 * math.cos(u * math.pi / 2)

def on_face(x, z, lift):
    return Vector((x, face_y(x, z) - lift, z))

# sill under the mouth
tube("Rim", "Rim", [on_face(x, 425, 0) for x in (-42, -20, 0, 20, 42)], [3, 4, 4, 4, 3], sides=8)

# ---------------- face ----------------
for s in (-1, 1):
    c = on_face(s * 17, 494, 1)
    ball("Eye", "Ivory", c, (13.5, 7, 16))
    ball("Pupil", "Pupil", c + Vector((-s * 1.5, -6.2, -1)), (7, 2.6, 8.5))
    ball("Shine", "Shine", c + Vector((-s * 1.5 - 2.5, -8.8, 2.5)), (2.4, 1, 2.6), 10, 6)
    tube("Brow", "Ivory", [on_face(s * x, z, 3) for x, z in ((6, 516), (15, 525), (25, 522), (31, 513))],
         [1.5, 3.8, 3.5, 1.2])
    tube("Moustache", "Ivory",
         [on_face(s * x, z, 6) for x, z in ((1, 464), (10, 467), (20, 459), (31, 456), (39, 463), (38, 471), (33, 469))],
         [5, 7.5, 6, 4.5, 3, 2, 1.2])

def mouth_plate(part, key, pts, lift):
    verts = [on_face(x, z, lift) for x, z in pts]
    add(part, key, verts, [tuple(range(len(verts)))])

mouth_plate("Mouth", "Mouth", [(-17, 455), (-8, 453), (0, 453), (8, 453), (17, 455), (14, 443), (7, 436),
                               (0, 434), (-7, 436), (-14, 443)], 2.0)
mouth_plate("Tongue", "Tongue", [(-9, 440), (-4, 444), (4, 444), (9, 440), (5, 436), (0, 435), (-5, 436)], 2.8)
tube("Seam", "Seam", [on_face(x, z, 0.5) for x, z in ((-12, 590), (-20, 560), (-27, 530), (-37, 470))],
     [0.3, 0.9, 0.9, 0.3], sides=5)
tube("Seam", "Seam", [on_face(x, z, 0.5) for x, z in ((12, 590), (20, 560), (27, 530), (37, 470))],
     [0.3, 0.9, 0.9, 0.3], sides=5)

# ---------------- golden prow ornament (yawed 45 deg so it reads from front and side) ----------------
ornament = [(-6, 580), (5, 580), (5, 592), (24, 592), (24, 601), (5, 601), (5, 611), (25, 611), (25, 620),
            (5, 620), (5, 630), (24, 630), (24, 639), (9, 640), (16, 643), (22, 650), (22, 655), (15, 662),
            (4, 664), (-5, 660), (-11, 648), (-12, 632), (-9, 612)]
top = Matrix.Translation((0, rimy(600) + 3, 0)) @ Matrix.Rotation(math.radians(-45), 4, "Z")
ornament = [(u * 1.3, 580 + (v - 580) * 1.2) for u, v in ornament]
slab("Ornament", "Gold", ornament, 10, top, 2.2)
ball("Ornament", "Gold", (0, rimy(586) + 3, 584), (9, 9, 6), 12, 8)

# ---------------- arms, hands, paddles ----------------
for s in (-1, 1):
    shoulder = Vector((s * 62, 14, 438))
    hand = Vector((s * 100, -22, 424))
    tube("Arm", "Wood", [(s * 44, 22, 440), shoulder], [5, 5], sides=10, steps=0)
    ball("Joint", "Gold", shoulder, (15, 15, 15))
    tube("Arm", "Wood", [shoulder, hand], [5.5, 4.5], sides=10, steps=0)
    grip = Vector((s * 80, -22, 414)); tip = Vector((s * 180, -22, 468))
    d = (tip - grip).normalized(); side = Vector((-d.z, 0, d.x))
    neck = grip + d * ((tip - grip).length - 62)
    tube("Paddle", "Wood", [grip, neck + d * 8], [4.2, 4.2], sides=10, steps=0)
    ball("Paddle", "Wood", grip, (5.5, 5.5, 5.5), 10, 8)
    blade = [(0, 5), (10, 9), (30, 17), (52, 18), (61, 13), (64, 0), (61, -13), (52, -18), (30, -17), (10, -9), (0, -5)]
    frame = Matrix(((d.x, 0, side.x, neck.x), (0, 1, 0, neck.y), (d.z, 0, side.z, neck.z), (0, 0, 0, 1)))
    slab("Paddle", "Wood", blade, 6, frame, 2.0)
    # hand: palm behind, four curled fingers in front, thumb on top
    ball("Hand", "Gold", hand + Vector((0, 6, 0)), (11, 8, 11))
    for k in range(4):
        c = hand + d * (-10.5 + 7 * k)
        ring = [c + side * (8 * math.sin(q)) + Vector((0, -8 * math.cos(q), 0))
                for q in (math.radians(v) for v in range(-120, 121, 30))]
        tube("Hand", "Gold", ring, [3.6, 3.9, 3.6], sides=8, steps=2)
    tube("Hand", "Gold", [hand + Vector((0, 6, 9)), hand + side * (10 * (1 if side.z > 0 else -1)) + d * 6],
         [4.2, 3.2], sides=8, steps=0)

# ---------------- scarf ----------------
def scarf_loop(z, n=64):
    pts = []; back = n * 2 // 3
    for j in range(back):  # round the back, right rim to left rim
        a = math.pi * j / back
        g = 5.5 + 1.2 * math.sin(a * 9 + z * 0.15)
        pts.append(outer(z, a, g))
    w = width(z) + 5.5
    for j in range(n - back):  # straight across the open front
        u = -1 + 2 * j / (n - back)
        fold = 2.2 * math.sin((z - 372) / 26 * math.pi * 3 + u * 2.5)
        pts.append(Vector((w * u, rimy(z) - 8 - 4 * math.cos(u * math.pi / 2) - fold, z)))
    return pts

rows = []
for i in range(11):
    f = i / 10
    z = 370 + 34 * f
    loop = scarf_loop(z)
    rows.append([Vector((p.x, p.y, p.z + 3 * math.sin(j / 64 * 2 * math.pi * 2))) for j, p in enumerate(loop)])
grid("Scarf", "Scarf", rows, wrap=True)
for f in (0, 10):
    tube("Scarf", "Scarf", rows[f] + [rows[f][0]], [2.4, 2.4], sides=6, steps=0)

knot = outer(385, math.pi - 0.45, 10)  # character's right hip, toward the back
ball("Scarf", "Scarf", knot, (15, 13, 16))
tube("Scarf", "Scarf", [knot + Vector((-4, -9, 13)), knot + Vector((-12, -7, 0)), knot + Vector((0, -10, -12))],
     [5, 6.5, 5], sides=8)

def tail(dx, dy, length, halfw):
    path = spline([knot + Vector((-4, 0, -6)), knot + Vector((dx * 0.7 - 6, dy * 0.5, -length * 0.45)),
                   knot + Vector((dx - 4, dy, -length))], 10)
    across = Vector((0.35, -0.94, 0)).normalized(); normal = Vector((0.94, 0.35, 0))
    loops = []
    for i, p in enumerate(path):
        t = i / (len(path) - 1)
        w = halfw * (0.45 + 0.55 * t)
        loop = []
        for k in range(12):
            q = 2 * math.pi * k / 12
            fold = 2.0 * math.sin(math.cos(q) * 5 + t * 4)
            loop.append(p + across * (w * math.cos(q)) + normal * (3 * math.sin(q) - fold))
        loops.append(loop)
    o = grid("Scarf", "Scarf", loops, wrap=True)
    bm = bmesh.new(); bm.from_mesh(o.data)
    bmesh.ops.holes_fill(bm, edges=[e for e in bm.edges if e.is_boundary], sides=0)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(o.data); bm.free()

tail(-10, -14, 98, 12)
tail(2, 8, 80, 11)

# ---------------- seat ----------------
def cushion(part, key, centre, half, p=0.35, rot=0.0):
    """Superellipsoid: a box with soft rounded edges."""
    c = Vector(centre); R = Matrix.Rotation(rot, 3, "X")
    sgn = lambda v: math.copysign(abs(v) ** p, v)
    rows = []
    for i in range(17):
        phi = -math.pi / 2 + math.pi * i / 16
        rows.append([c + R @ Vector((half[0] * sgn(math.cos(phi)) * sgn(math.cos(th)),
                                     half[1] * sgn(math.cos(phi)) * sgn(math.sin(th)),
                                     half[2] * sgn(math.sin(phi))))
                     for th in (2 * math.pi * j / 32 for j in range(32))])
    return grid(part, key, rows, wrap=True)

# deck the chair stands on, following the inside of the hull
deck = []
for z in (268, 281):
    front = [Vector((x, rimy(z) - 2, z)) for x in (-(width(z) - 6), 0, width(z) - 6)]
    deck.append(front + [inner(z, a) for a in ang[1:-1]])
grid("Deck", "HullInner", deck, wrap=True)
n = len(deck[0])
add("Deck", "HullInner", deck[1], [tuple(range(n))], smooth=False)

cushion("Seat", "Leather", (0, 20, 297), (35, 31, 14))
cushion("Seat", "Leather", (0, 47, 342), (32, 11, 34), rot=math.radians(-8))
for x in (-32, 32):  # piping seams
    tube("SeatSeam", "LeatherDark", [(x * 0.88, -6, 305), (x * 0.9, 20, 307), (x * 0.88, 44, 305)], [1, 1], sides=5)
tube("SeatSeam", "LeatherDark", [(-27, -7.5, 304), (0, -9, 305), (27, -7.5, 304)], [1, 1], sides=5)
for x in (-13, 13):
    ball("SeatSeam", "LeatherDark", (x, 35.5, 352), (4.5, 3, 4.5), 10, 6)
    ball("SeatSeam", "LeatherDark", (x, 16, 309.5), (4, 4, 1.8), 10, 6)

# ---------------- feet ----------------
for s in (-1, 1):
    tube("Foot", "Foot", [(s * 17, 2, 62), (s * 27, -2, 16)], [8, 13], sides=12, steps=0)
    rows = []
    for i in range(9):  # flat-soled toe dome
        phi = math.pi / 2 * i / 8
        rows.append([Vector((s * 30 + 20 * math.cos(phi) * math.cos(t),
                             -10 + 29 * math.cos(phi) * math.sin(t),
                             4 + 21 * math.sin(phi))) for t in (2 * math.pi * j / 20 for j in range(20))])
    grid("Foot", "Foot", rows, wrap=True)
    base = [Vector((s * 30 + 20 * math.cos(t), -10 + 29 * math.sin(t), 0)) for t in (2 * math.pi * j / 20 for j in range(20))]
    grid("Foot", "Foot", [base, rows[0]], wrap=True)
    add("Foot", "Foot", base, [tuple(range(20))], smooth=False)

# ---------------- join per part, scale to studs, floor at 0 ----------------
top_z = max(v.co.z for objs in parts.values() for o in objs for v in o.data.vertices)
k = HEIGHT / top_z
report = {}
bpy.ops.object.select_all(action="DESELECT")
for part, objs in parts.items():
    for o in objs:
        o.data.transform(Matrix.Scale(k, 4))
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    if len(objs) > 1:
        bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    ob.name = part; ob.data.name = part
    ob.data.calc_loop_triangles()
    report[part] = len(ob.data.loop_triangles)
    ob.select_set(False)
result = {"tris": report, "total": sum(report.values())}
