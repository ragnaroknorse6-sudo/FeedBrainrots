# Runs INSIDE Blender (headless is fine). Builds PizzaChef from its reference sheet and exports the FBX.
# Design units are pixels of the 3x front-view crop (work/ref_front.png): X right, Z up, front = -Y.
# Everything is scaled to HEIGHT studs at the end.
import bpy, bmesh, math, os, random
from mathutils import Vector, Matrix, noise

HEIGHT = 5.0  # studs
NAME = "PizzaChef"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CX, FLOOR_PY = 390, 1287
rng = random.Random(7)

for o in list(bpy.data.objects):
    bpy.data.objects.remove(o, do_unlink=True)
col = bpy.data.collections.new("COL_" + NAME)
bpy.context.scene.collection.children.link(col)

# key: (hex, roughness, coat, bump strength, bump scale)
PALETTE = {
    "Cheese": ("FFD550", 0.34, 0.25, 0.25, 9), "CheeseSpot": ("EC8A1F", 0.35, 0.2, 0.2, 14),
    "Dough": ("F5C266", 0.6, 0.0, 0.4, 14), "Sauce": ("D2491C", 0.35, 0.2, 0.3, 12),
    "Crust": ("CF7F27", 0.42, 0.15, 0.6, 9), "CrustToast": ("A8561A", 0.42, 0.15, 0.6, 12),
    "CrustCut": ("F0C46E", 0.65, 0.0, 0.5, 20), "Pepperoni": ("CC3420", 0.28, 0.4, 0.3, 16),
    "PepRim": ("A32318", 0.3, 0.4, 0.2, 16), "PepDot": ("E8603F", 0.28, 0.4, 0.0, 1),
    "Basil": ("4F9A22", 0.42, 0.1, 0.25, 18), "Vein": ("8CC63F", 0.45, 0.0, 0.0, 1),
    "Skin": ("F3B766", 0.4, 0.1, 0.0, 1), "Nose": ("F2AE55", 0.38, 0.15, 0.0, 1),
    "White": ("F4F0EA", 0.25, 0.3, 0.0, 1), "Iris": ("5A3016", 0.1, 0.8, 0.0, 1),
    "Pupil": ("150A06", 0.1, 0.8, 0.0, 1), "Hair": ("4A2612", 0.4, 0.15, 0.35, 26),
    "Mouth": ("4C0F0B", 0.5, 0.0, 0.0, 1), "Tongue": ("DE5A55", 0.35, 0.3, 0.0, 1),
    "Scarf": ("D72A1E", 0.55, 0.0, 0.3, 30), "Stitch": ("F0685A", 0.6, 0.0, 0.0, 1),
    "Hat": ("F2EFEA", 0.75, 0.0, 0.3, 30), "Wood": ("E3AC66", 0.45, 0.1, 0.3, 14),
    "Grain": ("B87F43", 0.5, 0.0, 0.0, 1), "Shoe": ("F1EFEC", 0.4, 0.15, 0.15, 30),
    "Sole": ("DCD8D2", 0.55, 0.0, 0.0, 1),
}


def lin(c):
    return ((c + 0.055) / 1.055) ** 2.4 if c > 0.04045 else c / 12.92


def material(key):
    name = "PC_" + key
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    hx, rough, coat, bump, bscale = PALETTE[key]
    m = bpy.data.materials.new(name)
    rgba = tuple(lin(int(hx[i:i + 2], 16) / 255) for i in (0, 2, 4)) + (1.0,)
    m.diffuse_color = rgba
    m.use_nodes = True
    nt = m.node_tree
    b = nt.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = rgba
    b.inputs["Roughness"].default_value = rough
    b.inputs["Coat Weight"].default_value = coat
    if bump:
        tc = nt.nodes.new("ShaderNodeTexCoord")
        no = nt.nodes.new("ShaderNodeTexNoise")
        no.inputs["Scale"].default_value = float(bscale)
        no.inputs["Detail"].default_value = 3.0
        if key == "Wood":
            mp = nt.nodes.new("ShaderNodeMapping")
            mp.inputs["Rotation"].default_value = (0, math.radians(-63), 0)
            mp.inputs["Scale"].default_value = (1.0, 1.0, 0.1)
            nt.links.new(tc.outputs["Object"], mp.inputs["Vector"])
            nt.links.new(mp.outputs["Vector"], no.inputs["Vector"])
        else:
            nt.links.new(tc.outputs["Object"], no.inputs["Vector"])
        bu = nt.nodes.new("ShaderNodeBump")
        bu.inputs["Strength"].default_value = bump
        bu.inputs["Distance"].default_value = 0.05
        nt.links.new(no.outputs["Fac"], bu.inputs["Height"])
        nt.links.new(bu.outputs["Normal"], b.inputs["Normal"])
    return m


parts = {}  # part name -> list of objects, joined at the end


def P(px, py, y=0.0):
    """Front-view pixel -> model point."""
    return Vector((px - CX, y, FLOOR_PY - py))


def make(name, verts, faces, key, smooth=True, part=True):
    me = bpy.data.meshes.new(name)
    me.from_pydata([tuple(v) for v in verts], [], faces)
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.05)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(material(key))
    for p in me.polygons:
        p.use_smooth = smooth
    o = bpy.data.objects.new(name, me)
    col.objects.link(o)
    if part:
        parts.setdefault(name, []).append(o)
    return o


def rows_mesh(name, key, rows, wrap=True, caps=True, **kw):
    n = len(rows[0])
    verts = [p for r in rows for p in r]
    faces = []
    for i in range(len(rows) - 1):
        for j in range(n if wrap else n - 1):
            k = (j + 1) % n
            faces.append((i * n + j, i * n + k, (i + 1) * n + k, (i + 1) * n + j))
    if caps:
        faces.append(tuple(range(n - 1, -1, -1)))
        faces.append(tuple((len(rows) - 1) * n + j for j in range(n)))
    return make(name, verts, faces, key, **kw)


def spline(pts, steps):
    Q = [Vector(p) for p in pts]
    Q = [Q[0]] + Q + [Q[-1]]
    out = []
    for i in range(1, len(Q) - 2):
        for s in range(steps):
            t = s / steps
            a, b, c, d = Q[i - 1], Q[i], Q[i + 1], Q[i + 2]
            out.append(0.5 * (2 * b + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t * t
                              + (-a + 3 * b - 3 * c + d) * t ** 3))
    out.append(Q[-2])
    return out


def interp(vals, f):
    a = int(min(f * (len(vals) - 1), len(vals) - 2))
    return vals[a] + (vals[a + 1] - vals[a]) * (f * (len(vals) - 1) - a)


def tube(name, key, pts, radii, sides=10, steps=5, round_ends=True, **kw):
    path = spline(pts, steps) if steps else [Vector(p) for p in pts]
    n = len(path)
    frames = []
    normal = None
    for i, p in enumerate(path):
        t = (path[min(i + 1, n - 1)] - path[max(i - 1, 0)]).normalized()
        if normal is None:
            normal = t.orthogonal().normalized()
        normal = (normal - t * normal.dot(t)).normalized()
        frames.append((p, t, normal, t.cross(normal), interp(radii, i / (n - 1))))

    def ring(p, nm, side, r):
        return [p + (nm * math.cos(q) + side * math.sin(q)) * r for q in (2 * math.pi * k / sides for k in range(sides))]

    rows = [ring(p, nm, sd, r) for p, t, nm, sd, r in frames]
    if round_ends:
        for end, sign in ((frames[0], -1), (frames[-1], 1)):
            p, t, nm, sd, r = end
            cap = [ring(p + t * sign * r * math.sin(a), nm, sd, r * math.cos(a)) for a in (0.5, 1.0, 1.45)]
            rows = cap[::-1] + rows if sign < 0 else rows + cap
    return rows_mesh(name, key, rows, **kw)


def ellipsoid(name, key, c, r, seg=24, rings=14, rot=None, **kw):
    c = Vector(c)
    M = rot or Matrix.Identity(3)
    rows = []
    for i in range(rings + 1):
        phi = -math.pi / 2 + math.pi * i / rings
        cp = max(math.cos(phi), 0.01)
        rows.append([c + M @ Vector((r[0] * cp * math.cos(2 * math.pi * j / seg),
                                     r[1] * cp * math.sin(2 * math.pi * j / seg),
                                     r[2] * math.sin(phi))) for j in range(seg)])
    return rows_mesh(name, key, rows, **kw)


def apply_modifiers(o):
    dg = bpy.context.evaluated_depsgraph_get()
    me = bpy.data.meshes.new_from_object(o.evaluated_get(dg))
    old = o.data
    o.modifiers.clear()
    o.data = me
    bpy.data.meshes.remove(old)


def tri_count(me):
    me.calc_loop_triangles()
    return len(me.loop_triangles)


def blob(name, key, pieces, voxel, tris, smooth_iters=4):
    """Fuse overlapping primitives into one soft surface."""
    bm = bmesh.new()
    for o in pieces:
        bm.from_mesh(o.data)
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(material(key))
    for o in pieces:
        old = o.data
        bpy.data.objects.remove(o)
        bpy.data.meshes.remove(old)
    o = bpy.data.objects.new(name, me)
    col.objects.link(o)
    r = o.modifiers.new("remesh", "REMESH")
    r.mode, r.voxel_size = "VOXEL", voxel
    s = o.modifiers.new("smooth", "SMOOTH")
    s.factor, s.iterations = 0.6, smooth_iters
    apply_modifiers(o)
    d = o.modifiers.new("decimate", "DECIMATE")
    d.ratio = min(1.0, tris / tri_count(o.data))
    apply_modifiers(o)
    for p in o.data.polygons:
        p.use_smooth = True
    parts.setdefault(name, []).append(o)
    return o


E = lambda *a, **k: ellipsoid("tmp", "Skin", *a, part=False, **k)
T = lambda *a, **k: tube("tmp", "Skin", *a, part=False, **k)


# ---------------------------------------------------------------- the slice (three stacked layers)
def width(pz, top_pz, tip_pz, left, right, tip_x):
    """x range of the triangle at height pz (front-view pixel row)."""
    f = min(max((pz - top_pz) / (tip_pz - top_pz), 0.0), 1.0)
    l, r = left + (tip_x - left) * f, right + (tip_x - right) * f
    if f > 0.9:  # rounded tip
        m, h = (l + r) / 2, (right - left) / 2 * 0.1
        h *= math.sqrt(max(1 - ((f - 0.9) / 0.1) ** 2, 0.02))
        l, r = m - h, m + h
    return l, r


def depth(pz):
    return 80 - 36 * min(max((pz - 400) / 700, 0), 1)


LAYERS = {  # name: (key, top, tip, left, right, extra depth, wave)
    "Dough": ("Dough", 380, 1118, 108, 672, 0, 3.0),
    "Sauce": ("Sauce", 383, 1098, 118, 662, 4, 5.0),
    "Cheese": ("Cheese", 388, 1072, 140, 640, 11, 9.0),
}


def layer_edges(name, py):
    key, top, tip, left, right, extra, wave = LAYERS[name]
    l, r = width(py, top, tip, left, right, 388)
    fade = min(1.0, (tip - py) / 90)
    l += wave * fade * (math.sin(py * 0.061) + 0.6 * math.sin(py * 0.143 + 1.7))
    r += wave * fade * (math.sin(py * 0.067 + 2.0) + 0.6 * math.sin(py * 0.131))
    return l, r


def front_y(px, py, name="Cheese"):
    """y of the front face of a layer (negative = towards the viewer)."""
    l, r = layer_edges(name, py)
    f = min(abs(px - (l + r) / 2) / max((r - l) / 2, 1), 0.97)
    return -(depth(py) + LAYERS[name][5]) * (1 - f ** 8) ** 0.125


for name, (key, top, tip, *_) in LAYERS.items():
    rows = []
    N, S = 44, 40
    for i in range(N + 1):
        py = top + (tip - top) * i / N
        l, r = layer_edges(name, py)
        c, w, h = (l + r) / 2, max((r - l) / 2, 2), depth(py) + LAYERS[name][5]
        row = []
        for j in range(S):
            q = 2 * math.pi * j / S
            cs, sn = math.cos(q), math.sin(q)
            row.append(P(c + w * math.copysign(abs(cs) ** 0.3, cs), py, h * math.copysign(abs(sn) ** 0.3, sn)))
        rows.append(row)
    rows_mesh(name, key, rows)

# cheese drips over the edges
for px, py, ln in ((150, 455, 34), (632, 470, 40), (222, 690, 30), (545, 735, 36), (338, 1005, 30), (420, 1035, 34)):
    x = px
    l, r = layer_edges("Cheese", py)
    x = l + 6 if px < 388 else r - 6
    tube("Cheese", "Cheese", [P(x, py, front_y(x, py) + 8), P(x, py + ln * 0.6, front_y(x, py + ln * 0.6) + 2),
                              P(x, py + ln, front_y(x, py + ln))], [13, 7, 11], sides=10, steps=4)

# ---------------------------------------------------------------- toppings
PEPPERONI = ((222, 482, 48), (574, 466, 44), (318, 778, 44), (454, 836, 41), (417, 958, 43))
BACK_PEPPERONI = ((262, 505, 46), (515, 490, 44), (455, 790, 38))


def pepperoni(px, py, r, back=False):
    s = 1 if back else -1
    base = -front_y(px, py) if back else front_y(px, py)
    seg = 28

    def ring(rad, lift):
        out = []
        for j in range(seg):
            q = 2 * math.pi * j / seg
            x, z = px + rad * math.cos(q), py + rad * math.sin(q)
            surf = -front_y(x, z) if back else front_y(x, z)
            out.append(P(x, z, surf + s * lift))
        return out

    rows_mesh("Pepperoni", "Pepperoni", [ring(r, -6), ring(r, 5), ring(r * 0.93, 9), ring(r * 0.8, 6.5),
                                        ring(r * 0.45, 7.5), ring(r * 0.05, 8)])
    rows_mesh("PepperoniRims", "PepRim", [ring(r + 0.5, -4), ring(r + 2.5, 6), ring(r * 0.93, 10.5), ring(r * 0.86, 6)],
              caps=False)
    for k in range(9):
        a = k * 2.4 + px
        d = r * 0.68 * math.sqrt((k + 0.6) / 9)
        x, z = px + d * math.cos(a), py + d * math.sin(a)
        rr = rng.uniform(3.0, 6.5)
        ellipsoid("PepperoniSpots", "PepDot", P(x, z, base + s * 7), (rr, 2.6, rr), seg=8, rings=4)


for p in PEPPERONI:
    pepperoni(*p)
for p in BACK_PEPPERONI:
    pepperoni(*p, back=True)


def basil(px, py, length, ang):
    a = math.radians(ang)
    u, v = (math.cos(a), -math.sin(a)), (math.sin(a), math.cos(a))  # in pixel space
    W = length * 0.3

    def at(f, g, extra=0.0):
        half = W * math.sin(math.pi * min(max(f, 0.02), 0.98) ** 0.8)
        x = px + u[0] * (f - 0.5) * length + v[0] * g * half
        z = py + u[1] * (f - 0.5) * length + v[1] * g * half
        lift = 6 + 7 * abs(g) ** 2 - 3 * max(0, 0.25 - abs(g)) + 3 * f ** 3  # curled edges, creased midrib
        return P(x, z, front_y(x, z) - lift - extra)

    rows = [[at(i / 12, g) for g in (-1, -0.66, -0.33, 0, 0.33, 0.66, 1)] for i in range(13)]
    back = [[p + Vector((0, 5, 0)) for p in r] for r in rows]
    rows_mesh("Basil", "Basil", [r + b[::-1] for r, b in zip(rows, back)])
    tube("BasilVeins", "Vein", [at(f, 0, 0.8) for f in (-0.02, 0.3, 0.6, 0.92)], [2.6, 0.8], sides=4, steps=2)
    for f in (0.25, 0.45, 0.63):
        for g in (-1, 1):
            tube("BasilVeins", "Vein", [at(f, 0, 0.6), at(f + 0.1, g * 0.4, 0.6), at(f + 0.19, g * 0.75, 0.6)],
                 [1.5, 0.5], sides=4, steps=2)


for spec in ((270, 416, 58, 55), (250, 597, 66, -40), (551, 593, 66, 40), (499, 727, 44, -30), (352, 910, 66, 62),
             (374, 1018, 40, -50)):
    basil(*spec)

# baked orange spots, front and back
keep_out = [(p[0], p[1], p[2] + 8) for p in PEPPERONI] + [(400, 530, 135)]
for back in (False, True):
    avoid = [(p[0], p[1], p[2] + 8) for p in BACK_PEPPERONI] if back else keep_out
    placed = 0
    while placed < (42 if back else 34):
        px, py = rng.uniform(160, 620), rng.uniform(410, 1030)
        l, r = layer_edges("Cheese", py)
        rr = rng.uniform(4, 11)
        if not (l + 18 < px < r - 18) or any(math.hypot(px - a, py - b) < c for a, b, c in avoid):
            continue
        y = front_y(px, py)
        ellipsoid("CheeseSpots", "CheeseSpot", P(px, py, -y if back else y), (rr, 1.8, rr * rng.uniform(0.6, 1.0)),
                  seg=8, rings=4, rot=Matrix.Rotation(rng.uniform(0, 3.14), 3, "Y"))
        placed += 1

# ---------------------------------------------------------------- crust
CRUST = [P(122, 372), P(200, 345), P(300, 331), P(392, 327), P(490, 333), P(586, 345), P(657, 372)]
CRUST_R = [44, 52, 55, 57, 55, 52, 44]
SY = 1.9  # crust is deeper than it is tall
crust = tube("Crust", "Crust", CRUST, CRUST_R, sides=56, steps=12, round_ends=False)
for v in crust.data.vertices:
    n = noise.noise(v.co * 0.028) * 7 + noise.noise(v.co * 0.085) * 2.2
    axis_z = FLOOR_PY - 350
    radial = Vector((0, v.co.y, v.co.z - axis_z)).normalized()
    v.co += radial * n
    v.co.y *= SY
crust.data.update()

# darker toasted patches: the same surface lifted a hair, only where the noise says so
me = crust.data
me.calc_loop_triangles()


def toast(co):
    if co.z <= FLOOR_PY - 375:
        return -1.0
    return noise.noise(co * 0.021 + Vector((4.2, 1.0, 9.0))) - 0.2


value = [toast(v.co) for v in me.vertices]
lifted = [v.co + v.normal * 0.9 for v in me.vertices]
verts, faces = [], []
for tri in me.loop_triangles:  # clip each triangle along the noise contour, so patch edges stay smooth
    face = []
    for k in range(3):
        i, j = tri.vertices[k], tri.vertices[(k + 1) % 3]
        if value[i] > 0:
            face.append(lifted[i])
        if (value[i] > 0) != (value[j] > 0):
            face.append(lifted[i].lerp(lifted[j], value[i] / (value[i] - value[j])))
    if len(face) > 2:
        faces.append(tuple(range(len(verts), len(verts) + len(face))))
        verts += face
make("CrustToast", verts, faces, "CrustToast")

# pale cut ends
for end, nxt in ((0, 1), (-1, -2)):
    out = (CRUST[end] - CRUST[nxt]).normalized()
    c = CRUST[end] + out * 1
    q = out.to_track_quat("Z", "Y").to_matrix()
    ellipsoid("CrustEnds", "CrustCut", c, (44 * SY * 0.97, 44 * 0.97, 15), seg=56, rings=16, rot=q)

# ---------------------------------------------------------------- face
for side, ex in ((-1, 346), (1, 458)):
    y = front_y(ex, 485)
    ellipsoid("EyeWhites", "White", P(ex, 484, y - 2), (32, 20, 38), seg=30, rings=18)
    ellipsoid("Irises", "Iris", P(ex - side * 4, 488, y - 18), (20, 8, 23))
    ellipsoid("Pupils", "Pupil", P(ex - side * 4, 488, y - 23), (11, 5, 13))
    ellipsoid("EyeShine", "White", P(ex - side * 4 + 8, 479, y - 28), (5.5, 2.5, 6), seg=10, rings=6)
    ellipsoid("EyeShine", "White", P(ex - side * 4 - 6, 496, y - 28), (2.5, 1.5, 2.5), seg=8, rings=5)

for pts in (((302, 437), (322, 413), (346, 407), (366, 417)), ((434, 417), (456, 405), (480, 413), (497, 437))):
    tube("Brows", "Hair", [P(x, z, front_y(x, z) - 8) for x, z in pts], [6, 11, 11, 6], sides=12, steps=6)

# cheeks: soft bulges in the cheese
for cx_ in (312, 492):
    ellipsoid("Cheese", "Cheese", P(cx_, 546, front_y(cx_, 546) + 10), (40, 20, 32))

y0 = front_y(400, 560)
ellipsoid("Nose", "Nose", P(401, 523, y0 - 25), (31, 32, 27), seg=30, rings=18)

# moustache: two fat handles that curl up at the tips
for s in (-1, 1):
    pts = [(402, 551, -28), (402 + s * 30, 547, -36), (402 + s * 62, 566, -28), (402 + s * 98, 566, -16),
           (402 + s * 118, 545, -10), (402 + s * 110, 524, -9), (402 + s * 96, 529, -9)]
    path = [P(x, z, y0 + d) for x, z, d in pts]
    tube("Moustache", "Hair", path, [15, 26, 26, 17, 10, 7, 4], sides=18, steps=8)
    for off, lift in ((-8, 1.0), (7, 0.9)):  # raised hair strands
        strand = [p + Vector((0, -r * lift, off * min(1.0, r / 22))) for p, r in zip(path[:5], (12, 23, 23, 15, 8))]
        tube("Moustache", "Hair", strand, [3, 4.5, 3, 1.5], sides=7, steps=6)


def half_disc(name, key, px, py, a, b, lift, thick, top=0.0):
    seg = 28
    pts = [(px + a * math.cos(math.pi * j / seg), py + b * math.sin(math.pi * j / seg)) for j in range(seg + 1)]
    pts += [(px - a + 2 * a * j / 10, py - top * math.sin(math.pi * j / 10)) for j in range(1, 10)]
    front = [P(x, z, front_y(x, z) - lift) for x, z in pts]
    back = [p + Vector((0, thick, 0)) for p in front]
    rows_mesh(name, key, [front, back], smooth=False)


half_disc("Mouth", "Mouth", 401, 578, 60, 56, 7, 14, top=-6)
half_disc("Teeth", "White", 401, 579, 46, 21, 9, 6)
ellipsoid("Tongue", "Tongue", P(402, 621, y0 - 7), (33, 7, 13))
tube("Lips", "Nose", [P(x, z, front_y(x, z) - 8) for x, z in ((340, 580), (356, 615), (378, 634), (401, 640),
                                                              (424, 634), (446, 615), (462, 580))],
     [4, 8, 9, 10, 9, 8, 4], sides=10, steps=5)

# ---------------------------------------------------------------- scarf
KNOT = (401, 692)


def scarf_loop(lift, dz):
    """Closed band hugging the slice: lowest at the front knot, higher round the sides and back."""
    out = []
    for j in range(72):
        q = 2 * math.pi * j / 72
        cs, sn = math.cos(q), math.sin(q)
        py = 660 + 28 * max(-sn, 0) ** 2 - 12 * max(sn, 0) + dz + 3 * math.sin(q * 7)
        l, r = layer_edges("Dough", py)
        c, w, h = (l + r) / 2, (r - l) / 2 + lift, depth(py) + 12 + lift
        out.append(P(c + w * math.copysign(abs(cs) ** 0.3, cs), py, h * math.copysign(abs(sn) ** 0.3, sn)))
    return out


def ribbon(name, key, path, thick, height, closed=False, sides=10):
    rows = []
    n = len(path)
    for i in range(n + (1 if closed else 0)):
        p = path[i % n]
        t = (path[(i + 1) % n if closed else min(i + 1, n - 1)] - path[(i - 1) % n if closed else max(i - 1, 0)]).normalized()
        out = t.cross(Vector((0, 0, 1))).normalized()
        up = out.cross(t).normalized()
        h = height[int(i % n / n * len(height))] if isinstance(height, list) else height
        rows.append([p + out * thick * math.cos(2 * math.pi * k / sides) + up * h * math.sin(2 * math.pi * k / sides)
                     for k in range(sides)])
    return rows_mesh(name, key, rows, caps=not closed)


ribbon("Scarf", "Scarf", scarf_loop(2, 0), 11, 27, closed=True)
ribbon("Scarf", "Scarf", scarf_loop(6, -13), 8, 9, closed=True)  # folds
ribbon("Scarf", "Scarf", scarf_loop(8, 7), 8, 8, closed=True)
for dz in (-22, 21):
    loop = scarf_loop(11, dz)
    for i in range(0, 72, 2):
        a, b = loop[i], loop[(i + 1) % 72]
        tube("ScarfStitch", "Stitch", [a, a.lerp(b, 0.75)], [1.7, 1.7], sides=4, steps=0, round_ends=False)

ky = front_y(*KNOT) - 36
for tip_px, tip_py, bend in ((338, 772, -8), (470, 764, 8)):
    mid = ((KNOT[0] + tip_px) / 2 + bend, (KNOT[1] + tip_py) / 2 - 4)
    path = spline([P(*KNOT, ky), P(mid[0], mid[1], ky - 8), P(tip_px, tip_py, front_y(tip_px, tip_py) - 14)], 8)
    across = Vector((tip_py - KNOT[1], 0, tip_px - KNOT[0])).normalized()
    rows = []
    for i, p in enumerate(path):
        f = i / (len(path) - 1)
        hw = (11 + 25 * math.sin(math.pi * f * 0.82)) * (1 - f ** 4) + 1.5
        sec = []
        for k in range(16):
            q = 2 * math.pi * k / 16
            fold = 5 * math.cos(3 * math.cos(q) * 1.6) * min(1, f * 3)
            sec.append(p + across * hw * math.cos(q) + Vector((0, 6 * math.sin(q) - fold, 0)))
        rows.append(sec)
    rows_mesh("Scarf", "Scarf", rows)
ellipsoid("Scarf", "Scarf", P(*KNOT, ky - 4), (31, 25, 27), rot=Matrix.Rotation(0.25, 3, "Y"))
for off in (-13, 12):  # wraps around the knot
    tube("Scarf", "Scarf", [P(KNOT[0] + off - 8, KNOT[1] - 23, ky - 12), P(KNOT[0] + off, KNOT[1], ky - 30),
                            P(KNOT[0] + off + 8, KNOT[1] + 23, ky - 12)], [5, 7, 5], sides=10)

# ---------------------------------------------------------------- chef hat
HX = P(392, 0).x


def lathe(name, key, profile, seg=64, folds=0, amp=0.0, **kw):
    rows = []
    for r, py, fold in profile:
        row = []
        for j in range(seg):
            q = 2 * math.pi * j / seg
            k = 1 - amp * fold * (1 - abs(math.sin(q * folds / 2)) ** 0.5)
            row.append(Vector((HX + r * k * math.cos(q), r * k * math.sin(q), FLOOR_PY - py)))
        rows.append(row)
    return rows_mesh(name, key, rows, **kw)


lathe("HatBand", "Hat", [(88, 290, 0), (98, 280, 0), (99, 240, 0), (93, 232, 0)])
for py in (274, 244):
    tube("HatStitch", "Sole", [Vector((HX + 99.5 * math.cos(a / 24 * math.pi), 99.5 * math.sin(a / 24 * math.pi),
                                       FLOOR_PY - py)) for a in range(49)], [1.6, 1.6], sides=4, steps=0)
lathe("HatPleats", "Hat", [(88, 240, 0), (90, 230, 0.6), (94, 205, 1), (104, 180, 0.8), (108, 160, 0.3)],
      seg=96, folds=16, amp=0.09)

lobes = [E((HX, 0, FLOOR_PY - 135), (104, 104, 62)), E((HX, 0, FLOOR_PY - 100), (78, 78, 52))]
for k in range(8):
    a = 2 * math.pi * (k + 0.5) / 8
    lobes.append(E((HX + 84 * math.cos(a), 84 * math.sin(a), FLOOR_PY - 130 - 5 * (k % 2)), (50, 50, 54)))
puff = blob("HatPuff", "Hat", lobes, voxel=4.5, tris=4000, smooth_iters=6)
for v in puff.data.vertices:
    q = math.atan2(v.co.y, v.co.x - HX)
    rad = math.hypot(v.co.x - HX, v.co.y)
    crease = max(0, math.cos(8 * q)) ** 12 * min(1, rad / 70)
    k = 1 - 0.085 * crease
    v.co.x, v.co.y = HX + (v.co.x - HX) * k, v.co.y * k
    v.co.z -= 7 * crease * (v.co.z > FLOOR_PY - 120)

# ---------------------------------------------------------------- pizza peel
H0, H1 = P(86, 988, -100), P(662, 696, -100)
D = (H1 - H0).normalized()
N_ = Vector((D.z, 0, -D.x)).normalized()
if N_.z < 0:
    N_ = -N_
tube("PeelHandle", "Wood", [H0, H0.lerp(H1, 0.5), H1], [18, 16, 17], sides=20, steps=6)

head = [(-22, 17), (10, 20), (38, 36), (58, 66), (82, 76), (190, 80), (222, 70), (240, 45), (246, 0)]
outline = head + [(u, -v) for u, v in head[-2::-1]]
pts = spline([Vector((u, v, 0)) for u, v in outline + [outline[0]]], 6)[:-1]
mid_uv = Vector((125, 0, 0))


def peel_pt(q, shrink, y):
    d = q - mid_uv
    ln = max(d.length, 1)
    q = mid_uv + d * max(0, (ln - shrink) / ln)
    return H1 + D * q.x + N_ * q.y + Vector((0, y, 0))


rows_mesh("PeelHead", "Wood", [[peel_pt(q, s, y) for q in pts] for s, y in ((7, -14), (2, -11), (0, -5), (0, 5), (2, 11), (7, 14))])
tube("PeelGrain", "Grain", [peel_pt(Vector((-14, 0, 0)), 0, -17), peel_pt(Vector((34, 0, 0)), 0, -13)], [2, 1], sides=5)
for v_, a, b in ((48, 80, 200), (24, 55, 150), (2, 100, 232), (-22, 68, 185), (-47, 95, 215), (-60, 120, 170)):
    for side in (-1, 1):
        tube("PeelGrain", "Grain", [peel_pt(Vector((u, v_ + 3 * math.sin(u * 0.05 + v_), 0)), 0, side * 13.6)
                                    for u in (a, (2 * a + b) / 3, (a + 2 * b) / 3, b)], [0.6, 1.5, 0.6], sides=4, steps=4)


# ---------------------------------------------------------------- arms and hands
def hand(centre_px, arm_end):
    """Fist wrapped round the handle at the given image column."""
    f = (centre_px - CX - H0.x) / (H1.x - H0.x)
    c = H0.lerp(H1, f)
    front = Vector((0, -1, 0))
    pieces = []
    for k in range(4):
        along = c + D * (k - 1.5) * 20
        short = 1 - 0.12 * abs(k - 1.3)
        ring = [along + (N_ * math.cos(a) + front * math.sin(a)) * 24
                for a in (math.radians(x) for x in (150, 110, 70, 30, -10 * short))]
        pieces.append(T(ring, [10, 10, 9.5, 8.5], sides=14))
        pieces.append(E(ring[2] + front * 2, (10.5, 10.5, 10.5)))  # knuckle
    palm = c + N_ * 12 + Vector((0, 17, 0))
    q = D.to_track_quat("X", "Z").to_matrix()
    pieces.append(E(palm, (41, 17, 28), rot=q))
    pieces.append(T([palm - D * 22, c - D * 30 - N_ * 24 + Vector((0, 2, 0)), c - D * 6 - N_ * 27 - Vector((0, 8, 0))],
                    [13, 11, 8.5], sides=14))
    pieces.append(T([arm_end, palm], [17, 19], sides=14))
    return pieces


def arm(name, shoulder, elbow, wrist, grip_px):
    pieces = [E(shoulder, (23, 23, 23)), T([shoulder, shoulder.lerp(elbow, 0.55), elbow], [19, 17, 18], sides=18),
              E(elbow, (19, 19, 19)), T([elbow, elbow.lerp(wrist, 0.6), wrist], [18, 15, 16], sides=18)]
    pieces += hand(grip_px, wrist)
    blob(name, "Skin", pieces, voxel=2.2, tris=3600, smooth_iters=3)


arm("ArmR", P(232, 708, -8), P(147, 800, -38), P(206, 886, -82), 240)
arm("ArmL", P(560, 738, -8), P(603, 822, -40), P(610, 752, -76), 598)

# ---------------------------------------------------------------- legs and shoes
for s, name, hip, knee, ankle in ((-1, "LegR", P(338, 965), P(319, 1095), P(305, 1215)),
                                  (1, "LegL", P(438, 965), P(457, 1095), P(472, 1215))):
    tube(name, "Skin", [hip, knee, ankle], [20, 18.5, 16.5], sides=20, steps=8)
    x = ankle.x + s * 6
    turn = Matrix.Rotation(s * math.radians(16), 3, "Z")
    base = Vector((x, 0, 0))

    def at(dx, dy, z):
        return base + turn @ Vector((dx, dy, 0)) + Vector((0, 0, z))

    upper = [E(at(0, -38, 37), (48, 56, 29), rot=turn), E(at(0, 8, 46), (42, 42, 40), rot=turn),
             E(at(0, 2, 68), (31, 34, 24), rot=turn), E(at(0, -8, 30), (47, 74, 20), rot=turn)]
    blob("Shoes", "Shoe", upper, voxel=3.5, tris=1600)
    rows = []
    for z, k in ((0, 0.93), (3, 1.0), (17, 1.02), (22, 0.95)):
        rows.append([at(52 * k * math.copysign(abs(math.cos(q)) ** 0.8, math.cos(q)),
                        -16 + 80 * k * math.copysign(abs(math.sin(q)) ** 0.85, math.sin(q)), z)
                     for q in (2 * math.pi * j / 48 for j in range(48))])
    rows_mesh("ShoeSoles", "Sole", rows)
    tube("ShoeCollars", "Shoe", [at(24 * math.cos(a / 12 * math.pi), 2 + 27 * math.sin(a / 12 * math.pi), 84)
                                 for a in range(25)], [10, 10], sides=12, steps=0)
    for a in range(-9, 10):  # toe-cap stitching
        q = math.radians(-90 + a * 8)
        p0, p1 = (at(47.5 * math.cos(t), -12 + 74 * math.sin(t), 33) for t in (q - 0.035, q + 0.035))
        tube("ShoeStitch", "Sole", [p0, p1], [1.6, 1.6], sides=4, steps=0, round_ends=False)

# ---------------------------------------------------------------- join per part, floor at 0, scale to studs
all_objs = [o for objs in parts.values() for o in objs]
floor = min(v.co.z for o in all_objs for v in o.data.vertices)
top_z = max(v.co.z for o in all_objs for v in o.data.vertices)
M = Matrix.Scale(HEIGHT / (top_z - floor), 4) @ Matrix.Translation((0, 0, -floor))

report = {}
for part, objs in parts.items():
    bm = bmesh.new()
    for o in objs:
        bm.from_mesh(o.data)
    me = bpy.data.meshes.new(part)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(objs[0].data.materials[0])
    me.transform(M)
    for o in objs:
        old = o.data
        bpy.data.objects.remove(o, do_unlink=True)
        bpy.data.meshes.remove(old)
    o = bpy.data.objects.new(part, me)
    me.name = part
    col.objects.link(o)
    report[part] = tri_count(me)

bpy.ops.wm.save_as_mainfile(filepath=os.path.join(ROOT, NAME + ".blend"))
bpy.ops.object.select_all(action="SELECT")
bpy.ops.export_scene.fbx(filepath=os.path.join(ROOT, NAME + "_Parts.fbx"), use_selection=True, global_scale=0.01,
                         apply_unit_scale=True, apply_scale_options="FBX_SCALE_ALL", object_types={"MESH"},
                         mesh_smooth_type="FACE", add_leaf_bones=False)
print("TRIS", report, "TOTAL", sum(report.values()), "MAX", max(report.values()))
