# Builds LighthouseSeahorse (front = -Y, lowest point on Z = 0) and saves the .blend and FBX.
# Run: blender --background --factory-startup --python build.py
import bpy, bmesh, math, os
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
NAME = "LighthouseSeahorse"
TAU = math.tau
LOW = globals().get("LOW", False)  # True: light Roblox meshes (see game.py)


def lod(n, low):
    return low if LOW else n

for o in list(bpy.data.objects):
    bpy.data.objects.remove(o, do_unlink=True)


def collection(name):
    c = bpy.data.collections.new(name)
    bpy.context.scene.collection.children.link(c)
    return c


model = collection("COL_" + NAME)


# Measurements are pixels of the left side view of the reference image, enlarged 3x.
S = 0.006


def P(px, py, x=0.0):
    return Vector((x, (px - 440) * S, (1335 - py) * S))


def lin(c):
    def f(v):
        v /= 255
        return v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4
    return (f(c[0]), f(c[1]), f(c[2]), 1.0)


def material(name, color, rough=0.5, metal=0.0, coat=0.0, emit=None, strength=0.0, bump=0.0, alpha=1.0):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    b = nt.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = lin(color)
    m.diffuse_color = lin(color)  # so the plain viewport shows colour too
    m["srgb"] = color
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    b.inputs["Coat Weight"].default_value = coat
    b.inputs["Alpha"].default_value = alpha
    if alpha < 1:
        m.surface_render_method = "BLENDED"
    if emit:
        b.inputs["Emission Color"].default_value = lin(emit)
        b.inputs["Emission Strength"].default_value = strength
    if bump:
        tc = nt.nodes.new("ShaderNodeTexCoord")
        noise = nt.nodes.new("ShaderNodeTexNoise")
        noise.inputs["Scale"].default_value = 28
        nt.links.new(tc.outputs["Object"], noise.inputs["Vector"])
        bn = nt.nodes.new("ShaderNodeBump")
        bn.inputs["Strength"].default_value = bump
        bn.inputs["Distance"].default_value = 0.02
        nt.links.new(noise.outputs["Fac"], bn.inputs["Height"])
        nt.links.new(bn.outputs["Normal"], b.inputs["Normal"])
    return m


IVORY = material("Ivory_Skin", (250, 228, 194), 0.5, bump=0.12)
RED = material("Red_Stripe", (222, 52, 40), 0.3, coat=0.35, bump=0.12)
TEAL = material("Teal_Metal", (62, 134, 128), 0.34, metal=0.35)
GOLD = material("Gold_Metal", (222, 166, 70), 0.28, metal=0.95)
GLASS = material("Lantern_Glass", (255, 214, 110), 0.04, coat=1.0, emit=(255, 190, 60), strength=0.55, alpha=0.42)
LIGHT = material("Glow_Light", (255, 232, 140), 0.4, emit=(255, 224, 110), strength=2.2)
EYEWHITE = material("Eye_White", (248, 244, 236), 0.12, coat=1.0)
IRIS = material("Eye_Brown", (112, 56, 22), 0.08, coat=1.0)
PUPIL = material("Eye_Pupil", (26, 12, 8), 0.04, coat=1.0)
SHINE = material("Eye_Highlight", (255, 255, 255), 0.1, emit=(255, 255, 255), strength=1.0)
BROW = material("Brow_Brown", (124, 72, 34), 0.55)
CAVITY = material("Snout_Inner", (160, 100, 62), 0.7)


def add(name, verts, faces, mats, face_mats=None, col=None, smooth=True, recalc=True):
    me = bpy.data.meshes.new(name)
    me.from_pydata([tuple(v) for v in verts], [], faces)
    for m in (mats if isinstance(mats, list) else [mats]):
        me.materials.append(m)
    if face_mats:
        me.polygons.foreach_set("material_index", face_mats)
    if recalc:
        bm = bmesh.new()
        bm.from_mesh(me)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        bm.to_mesh(me)
        bm.free()
    for p in me.polygons:
        p.use_smooth = smooth
    me.update()
    o = bpy.data.objects.new(name, me)
    (col or model).objects.link(o)
    return o


def catmull(pts, t):
    """pts: list of tuples; t in [0, len-1]"""
    i = min(int(t), len(pts) - 2)
    u = t - i
    p0, p1 = pts[max(i - 1, 0)], pts[i]
    p2, p3 = pts[i + 1], pts[min(i + 2, len(pts) - 1)]
    return tuple(0.5 * (2 * b + (c - a) * u + (2 * a - 5 * b + 4 * c - d) * u * u
                        + (3 * b - a - 3 * c + d) * u ** 3) for a, b, c, d in zip(p0, p1, p2, p3))


def tube(name, points, radii, mat, sides=16, steps=12, closed_ends=True):
    """round tube through 3D points with a radius at each point"""
    if LOW:
        sides, steps = min(max(sides // 3, 6), 10), max(steps // 4, 1)
    data = [(*p, r) for p, r in zip(points, radii)]
    n = (len(data) - 1) * steps
    rows = [catmull(data, i / steps) for i in range(n + 1)]
    cs = [Vector(r[:3]) for r in rows]
    verts, faces = [], []
    side = None
    for i, c in enumerate(cs):
        t = (cs[min(i + 1, n)] - cs[max(i - 1, 0)]).normalized()
        if side is None:
            side = t.orthogonal().normalized()
        side = (side - t * side.dot(t)).normalized()
        other = t.cross(side)
        for k in range(sides):
            a = TAU * k / sides
            verts.append(c + (side * math.cos(a) + other * math.sin(a)) * rows[i][3])
    for i in range(n):
        for k in range(sides):
            a, b = i * sides + k, i * sides + (k + 1) % sides
            faces.append((a, b, b + sides, a + sides))
    if closed_ends:
        faces.append(tuple(range(sides))[::-1])
        faces.append(tuple(range(n * sides, n * sides + sides)))
    return add(name, verts, faces, mat)


def lathe(name, profile, mat, center, segs=lod(64, 24)):
    """closed profile of (radius, z) points spun around a vertical axis"""
    n = len(profile)
    verts, faces = [], []
    for k in range(segs):
        a = TAU * k / segs
        for r, z in profile:
            verts.append(center + Vector((math.cos(a) * r, math.sin(a) * r, z)))
    for k in range(segs):
        for i in range(n):
            a, b = k * n + i, k * n + (i + 1) % n
            c, d = ((k + 1) % segs) * n + (i + 1) % n, ((k + 1) % segs) * n + i
            faces.append((a, b, c, d))
    o = add(name, verts, faces, mat)
    if not LOW:
        bev = o.modifiers.new("Bevel", "BEVEL")
        bev.width, bev.segments, bev.limit_method = 0.018, 3, "ANGLE"
    return o


def ellipsoid(name, center, radii, mat, axes=None, segs=48, rings=28, col=None):
    if LOW:
        segs, rings = 18, 10
    ax = axes or (Vector((1, 0, 0)), Vector((0, 1, 0)), Vector((0, 0, 1)))
    verts, faces = [], []
    for j in range(rings + 1):
        t = math.pi * j / rings
        for k in range(segs):
            a = TAU * k / segs
            u, v, w = math.sin(t) * math.cos(a), math.sin(t) * math.sin(a), math.cos(t)
            verts.append(center + ax[0] * u * radii[0] + ax[1] * v * radii[1] + ax[2] * w * radii[2])
    for j in range(rings):
        for k in range(segs):
            a, b = j * segs + k, j * segs + (k + 1) % segs
            faces.append((a, a + segs, b + segs, b))
    return add(name, verts, faces, mat, col=col)


# ---------------------------------------------------------------- body and curled tail
# (px, py, radius px, width factor) along the middle of the body
BODY = [(478, 470, 78, 1.0), (476, 540, 80, 1.0), (464, 605, 80, 1.04), (450, 660, 92, 1.08),
        (436, 725, 106, 1.12), (426, 800, 118, 1.14), (434, 880, 128, 1.12), (458, 958, 128, 1.08),
        (505, 1030, 110, 1.05), (548, 1095, 88, 1.04), (566, 1175, 70, 1.06), (532, 1245, 66, 1.08),
        (465, 1284, 61, 1.1), (392, 1288, 55, 1.1), (336, 1257, 50, 1.1), (315, 1202, 44, 1.1),
        (338, 1160, 38, 1.1), (388, 1146, 32, 1.1), (430, 1168, 27, 1.1), (436, 1208, 22, 1.1),
        (410, 1232, 16, 1.1), (388, 1220, 11, 1.1)]


def body_at(t):
    px, py, r, w = catmull(BODY, t)
    return P(px, py), r * S, w


N = 1400
ts = [i * (len(BODY) - 1) / N for i in range(N + 1)]
pos = [body_at(t)[0] for t in ts]
arc = [0.0]
for a, b in zip(pos, pos[1:]):
    arc.append(arc[-1] + (b - a).length)


def arc_near(px, py):
    target = P(px, py)
    return arc[min(range(N // 2 + 100), key=lambda i: (pos[i] - target).length)]


# stripe boundaries: the upper ones are read off the side view, the tail ones shrink with its radius
bounds = [arc_near(*p) for p in ((470, 578), (452, 648), (438, 718), (428, 788), (430, 866),
                                 (450, 942), (495, 1016), (538, 1078), (562, 1132))]
s = bounds[-1]
while True:
    i = next(k for k in range(N + 1) if arc[k] >= s)
    s += max(body_at(ts[i])[1] * 0.92, 0.10)
    if s > arc[-1] - 0.08:
        break
    bounds.append(s)


def t_at_arc(s):
    lo = next(k for k in range(1, N + 1) if arc[k] >= s)
    u = (s - arc[lo - 1]) / (arc[lo] - arc[lo - 1])
    return ts[lo - 1] + (ts[lo] - ts[lo - 1]) * u


rings = sorted({round(i * arc[-1] / lod(620, 120), 5) for i in range(1, lod(620, 120))}
               | {round(b + d, 5) for b in bounds for d in lod((-0.03, -0.012, 0.0, 0.012, 0.03), (-0.025, 0.0, 0.025))})
rings = [0.0] + [r for r in rings if 0 < r < arc[-1]] + [arc[-1]]
SIDES = lod(96, 32)
X = Vector((1, 0, 0))
verts, faces, fmats = [], [], []
for s in rings:
    t = t_at_arc(s) if s > 0 else 0.0
    c, r, w = body_at(t)
    tan = (body_at(min(t + 0.01, len(BODY) - 1))[0] - body_at(max(t - 0.01, 0))[0]).normalized()
    nrm = tan.cross(X).normalized()  # towards the back
    groove = 1 - 0.045 * max(math.exp(-((s - b) / 0.014) ** 2) for b in bounds)
    for k in range(SIDES):
        a = TAU * k / SIDES
        seam = 1.0
        for sa in (0.0, math.pi, -math.pi / 2):  # moulded seams: both sides and the belly
            d = math.atan2(math.sin(a - sa), math.cos(a - sa))
            seam -= 0.012 * math.exp(-(d / 0.035) ** 2)
        verts.append(c + (X * math.cos(a) * w + nrm * math.sin(a)) * r * groove * seam)
for j in range(len(rings) - 1):
    mid = (rings[j] + rings[j + 1]) / 2
    colour = sum(1 for b in bounds if b < mid) % 2  # 0 ivory, 1 red
    for k in range(SIDES):
        a, b = j * SIDES + k, j * SIDES + (k + 1) % SIDES
        faces.append((a, b, b + SIDES, a + SIDES))
        fmats.append(colour)
faces.append(tuple(range(SIDES))[::-1])
fmats.append(0)
faces.append(tuple(range((len(rings) - 1) * SIDES, len(rings) * SIDES)))
fmats.append(len(bounds) % 2)
add("Body_Tail", verts, faces, [IVORY, RED], fmats)

# ---------------------------------------------------------------- head and snout (one welded mesh)
blobs = [ellipsoid("h1", P(445, 440), (134 * S, 125 * S, 122 * S), IVORY),
         ellipsoid("h2", P(412, 495), (128 * S, 112 * S, 82 * S), IVORY),
         ellipsoid("h3", P(462, 510), (100 * S, 98 * S, 82 * S), IVORY),
         tube("h4", [P(400, 498), P(330, 522), P(255, 541), P(183, 560)],
              [86 * S, 62 * S, 50 * S, 51 * S], IVORY, sides=40)]
bpy.ops.object.select_all(action="DESELECT")
for o in blobs:
    o.select_set(True)
head = blobs[0]
bpy.context.view_layer.objects.active = head
bpy.ops.object.join()
head.name = head.data.name = "Head_Snout"
rm = head.modifiers.new("Remesh", "REMESH")
rm.mode, rm.voxel_size = "VOXEL", 0.022
sm = head.modifiers.new("Smooth", "SMOOTH")
sm.iterations, sm.factor = 34, 0.6
bpy.ops.object.modifier_apply(modifier=rm.name)
bpy.ops.object.modifier_apply(modifier=sm.name)
if LOW:
    dm = head.modifiers.new("Decimate", "DECIMATE")
    dm.ratio = 5000 / sum(len(p.vertices) - 2 for p in head.data.polygons)
    bpy.ops.object.modifier_apply(modifier=dm.name)

# cut clean stripe edges into the back of the head, then colour the faces
bm = bmesh.new()
bm.from_mesh(head.data)
head.data.materials.append(RED)
mw = head.matrix_world.copy()
bm.transform(mw)


def cut(co, no):
    bmesh.ops.bisect_plane(bm, geom=list(bm.verts) + list(bm.edges) + list(bm.faces), plane_co=co, plane_no=no)


slant = (P(520, 400) - P(430, 330))
slant_n = Vector((0, -slant.z, slant.y)).normalized()
if slant_n.y < 0:
    slant_n.negate()
cut(P(440, 335), slant_n)
for py in (398,):
    cut(P(440, py), Vector((0, 0, 1)))


def line(a, b):
    """(px, py) line: returns a signed side test, and cuts the mesh along it"""
    d = P(*b) - P(*a)
    n = Vector((0, -d.z, d.y)).normalized()
    cut(P(*a), n)
    probe = P(a[0] + 40, a[1] + 40) - P(*a)
    if n.dot(probe) < 0:
        n.negate()
    return lambda c: (c - P(*a)).dot(n) > 0


upper = line((480, 500), (590, 458))
lower = line((465, 575), (590, 540))
front = line((540, 470), (478, 580))
for f in bm.faces:
    c = f.calc_center_median()
    px, py = c.y / S + 440, 1335 - c.z / S
    top = py < 398 and (c - P(440, 335)).dot(slant_n) > 0
    band = upper(c) and not lower(c) and front(c)
    f.material_index = 1 if top or band else 0
    f.smooth = True
bm.transform(mw.inverted())
bm.to_mesh(head.data)
bm.free()





def raycast(origin, direction):
    inv = head.matrix_world.inverted()
    hit, loc, nrm, _ = head.ray_cast(inv @ origin, inv.to_3x3() @ direction)
    assert hit, (origin, direction)
    return head.matrix_world @ loc, (head.matrix_world.to_3x3() @ nrm).normalized()


bpy.context.view_layer.update()

# snout lip and opening
axis = (P(183, 560) - P(255, 541)).normalized()
u = X.copy()
v = axis.cross(u).normalized()
tip = P(178, 561)


def circle(center, r, n=40):
    return [center + (u * math.cos(TAU * i / n) + v * math.sin(TAU * i / n)) * r for i in range(n + 1)]


ring = circle(tip + axis * 0.05, 41 * S)
tube("Snout_Lip", ring, [17 * S] * len(ring), IVORY, sides=24, steps=2, closed_ends=False)
ellipsoid("Snout_Opening", tip + axis * 0.075, (31 * S, 31 * S, 0.025), CAVITY, axes=(u, v, axis))

# eyes, brows, smile
for side, tag in ((1, "L"), (-1, "R")):
    hit, nrm = raycast(Vector((side * 0.47, -8, P(0, 440).z)), Vector((0, 1, 0)))
    n = (nrm + Vector((0, -0.55, 0))).normalized()
    right = Vector((0, 0, 1)).cross(n).normalized()
    up = n.cross(right)
    ax = (right, up, n)
    ellipsoid("Eye_White_" + tag, hit - n * 0.05, (0.27, 0.315, 0.135), EYEWHITE, axes=ax)
    look = hit - right * side * 0.025
    ellipsoid("Eye_Iris_" + tag, look + n * 0.055, (0.192, 0.232, 0.055), IRIS, axes=ax)
    ellipsoid("Eye_Pupil_" + tag, look + n * 0.092, (0.126, 0.158, 0.032), PUPIL, axes=ax)
    ellipsoid("Eye_Shine_" + tag, look + n * 0.125 + up * 0.07 - right * 0.05, (0.044, 0.048, 0.014), SHINE, axes=ax)
    ellipsoid("Eye_Shine2_" + tag, look + n * 0.125 - up * 0.075 + right * 0.052, (0.02, 0.02, 0.01), SHINE, axes=ax)

    pts = []
    for x, py in ((0.24, 374), (0.37, 356), (0.52, 354), (0.65, 372)):
        hit, nrm = raycast(Vector((side * x, -8, P(0, py).z)), Vector((0, 1, 0)))
        pts.append(hit + nrm * 0.015)
    tube("Brow_" + tag, pts, [0.02, 0.034, 0.033, 0.016], BROW)

    pts = []
    for px, py in ((298, 548), (330, 555), (357, 546), (376, 527)):
        hit, nrm = raycast(Vector((side * 8, P(px, py).y, P(px, py).z)), Vector((-side, 0, 0)))
        pts.append(hit + nrm * 0.004)
    tube("Smile_" + tag, pts, [0.008, 0.017, 0.017, 0.013], BROW)

# ---------------------------------------------------------------- back ridge and spines
BACK = [(500, 335), (552, 368), (582, 432), (580, 508), (558, 592), (541, 680), (545, 760), (554, 845),
        (573, 920), (603, 990), (625, 1060), (633, 1130), (621, 1200), (588, 1258)]
dense = [Vector(catmull(BACK, i / 40)) for i in range((len(BACK) - 1) * 40 + 1)]
length = [0.0]
for a, b in zip(dense, dense[1:]):
    length.append(length[-1] + (b - a).length)


def back_at(d):
    i = next(k for k in range(1, len(dense)) if length[k] >= d)
    t = (dense[i] - dense[i - 1]).normalized()
    return dense[i], t, Vector((t.y, -t.x))  # point, tangent, outward (pixel space)


tube("Back_Ridge", [P(p.x - 2, p.y) for p in dense[::40]],
     [20 * S] * 6 + [18 * S] * 4 + [15 * S] * 2 + [10 * S] * 2, IVORY)

count = 16
step = (length[-1] - 40) / (count - 1)
for i in range(count):
    d = 20 + i * step
    p, t, out = back_at(d)
    size = 1.0 if d < length[-1] * 0.7 else 1.0 - 0.45 * (d / length[-1] - 0.7) / 0.3
    half, high, thick = 33 * size, 52 * size, 23 * size
    M, K = lod((24, 32), (5, 10))
    verts, faces = [], []
    for j in range(M + 1):
        h = j / M  # base -> tip
        w = max((1 - h ** 1.7) ** 0.75, 0.06)
        for k in range(K):
            a = TAU * k / K
            q = p + t * (math.cos(a) * half * w) + out * (h * high - 9)
            verts.append(P(q.x, q.y, math.sin(a) * thick * S * max(w, 0.25)))
    for j in range(M):
        for k in range(K):
            a, b = j * K + k, j * K + (k + 1) % K
            faces.append((a, b, b + K, a + K))
    faces.append(tuple(range(K))[::-1])
    faces.append(tuple(range(M * K, M * K + K)))
    add("Spine_%02d" % (i + 1), verts, faces, IVORY)


# ---------------------------------------------------------------- side fins
def fin(side, tag):
    root = P(490, 790, side * 0.74)
    out = Vector((side * 0.76, 0.5, -0.4)).normalized()
    normal = Vector((side * 0.72, -0.68, 0.14))
    normal = (normal - out * normal.dot(out)).normalized()
    across = normal.cross(out).normalized()
    if across.z < 0:
        across.negate()
    LOBES, (NU, NV) = 4, lod((34, 96), (8, 32))
    lengths = [1.2, 1.44, 1.37, 1.05]  # upper lobe last
    verts, faces = [], []
    for face in (1, -1):
        for i in range(NU + 1):
            r = i / NU
            for j in range(NV + 1):
                v = j / NV
                ang = math.radians(-36 + 68 * v)
                lobe = min(int(v * LOBES), LOBES - 1)
                local = v * LOBES - lobe
                bulge = math.sin(math.pi * local) ** 0.5 if 0 < local < 1 else 0.0
                k = min(max(v * LOBES - 0.5, 0), LOBES - 1)
                k0 = min(int(k), LOBES - 2)
                reach = lengths[k0] + (lengths[k0 + 1] - lengths[k0]) * (k - k0)
                reach *= 0.86 + 0.14 * bulge
                edge = math.sin(math.pi * min(max(v, 0.02), 0.98)) ** 0.25
                dist = 0.02 + r * reach * (0.8 + 0.2 * edge)
                width = 1 + 0.9 * (1 - r) ** 3
                p = root + out * (math.cos(ang) * dist) + across * (math.sin(ang) * dist * width)
                rim = math.sqrt(max(1 - r ** 6, 0)) * min(1, math.sin(math.pi * min(max(v, 0.004), 0.996)) * 9) ** 0.5
                thick = (0.11 - 0.055 * r) * (1 - 0.5 * (1 - bulge) * min(1, r * 2.2)) * rim
                verts.append(p + normal * face * thick + normal * 0.09 * r * r)
    row = NV + 1
    total = (NU + 1) * row
    for f in (0, 1):
        for i in range(NU):
            for j in range(NV):
                a = f * total + i * row + j
                faces.append((a, a + 1, a + row + 1, a + row))
    border = ([i * row for i in range(NU)] + [NU * row + j for j in range(NV)]
              + [i * row + NV for i in range(NU, 0, -1)] + list(range(NV, 0, -1)))
    for a, b in zip(border, border[1:] + border[:1]):
        faces.append((a, b, b + total, a + total))
    o = add("Fin_" + tag, verts, faces, IVORY)
    bm = bmesh.new()
    bm.from_mesh(o.data)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.001)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(o.data)
    bm.free()


fin(1, "L")
fin(-1, "R")

# ---------------------------------------------------------------- lighthouse lantern
C = P(440, 320)  # centre of the bottom rim


def H(py):
    return (320 - py) * S


def prof(*pts):
    return [(r * S, H(py)) for r, py in pts]


lathe("Lantern_BaseRim", prof((0, 336), (118, 336), (126, 328), (126, 306), (118, 300), (104, 298), (0, 298)), TEAL, C)
lathe("Lantern_BaseRim_Groove", prof((124, 320), (128, 320), (128, 314), (124, 314)), GOLD, C)
lathe("Lantern_Gallery_Floor", prof((0, 300), (92, 300), (92, 282), (0, 282)), TEAL, C)
lathe("Lantern_Rail", prof((110, 270), (116, 267), (122, 263), (122, 256), (116, 253), (110, 256)), TEAL, C)
for i in range(16):
    a = TAU * (i + 0.5) / 16
    d = Vector((math.cos(a), math.sin(a), 0)) * 115 * S
    tube("Lantern_RailPost_%02d" % (i + 1), [C + d + Vector((0, 0, H(py))) for py in (300, 260)], [6.5 * S] * 2,
         TEAL, sides=12, steps=1)
lathe("Lantern_LampBase", prof((0, 284), (52, 284), (52, 274), (34, 268), (22, 248), (0, 248)), GOLD, C)
ellipsoid("Lantern_Light", C + Vector((0, 0, H(208))), (38 * S, 38 * S, 50 * S), LIGHT)
glass = [(84, 282), (90, 262), (99, 238), (102, 212), (99, 188), (90, 165), (78, 148)]
lathe("Lantern_Glass", prof(*glass, (75, 148), *[(r - 3, py) for r, py in glass[::-1]]), GLASS, C)
for i in range(8):
    a = TAU * (i + 0.5) / 8
    d = Vector((math.cos(a), math.sin(a), 0))
    tube("Lantern_Strut_%02d" % (i + 1), [C + d * (r + 1) * S + Vector((0, 0, H(py))) for r, py in glass],
         [6.5 * S] * len(glass), TEAL, sides=12, steps=8)
lathe("Lantern_TopCollar", prof((0, 152), (86, 152), (90, 147), (86, 140), (0, 140)), TEAL, C)
lathe("Lantern_Roof", prof((0, 142), (108, 142), (112, 136), (106, 130), (80, 118), (55, 103), (38, 88), (24, 80),
                           (0, 78)), TEAL, C)
lathe("Lantern_Finial_Neck", prof((0, 82), (13, 82), (10, 72), (0, 72)), GOLD, C)
ellipsoid("Lantern_Finial_Ball", C + Vector((0, 0, H(58))), (18 * S,) * 3, TEAL)

# ---------------------------------------------------------------- ground, save, export
bpy.context.view_layer.update()
low = min((o.matrix_world @ v.co).z for o in model.objects for v in o.data.vertices)
for o in list(model.objects):
    o.data.transform(o.matrix_world)
    o.matrix_world.identity()
    o.data.transform(__import__("mathutils").Matrix.Translation((0, 0, -low)))
LIFT = -low

tris = sum(len(p.vertices) - 2 for o in model.objects for p in o.data.polygons)
dims = [max(v.co[i] for o in model.objects for v in o.data.vertices)
        - min(v.co[i] for o in model.objects for v in o.data.vertices) for i in range(3)]
print("STATS parts=%d tris=%d size=%.2f x %.2f x %.2f studs" % (len(model.objects), tris, *dims))

if not LOW:
    bpy.ops.wm.save_as_mainfile(filepath=f"{ROOT}/{NAME}.blend")
    bpy.ops.object.select_all(action="DESELECT")
    for o in model.objects:
        o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=f"{ROOT}/{NAME}_Parts.fbx", use_selection=True, object_types={"MESH"},
                             axis_forward="-Z", axis_up="Y", use_mesh_modifiers=True)
