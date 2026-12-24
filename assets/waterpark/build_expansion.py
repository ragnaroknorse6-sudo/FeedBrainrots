"""Bigger island (600 x 560 studs). Everything inside the old rim keeps its place; only the rim moves out.
Smooth weathered cliffs, one closed underside, tiled roads, empty plots, twigs, rounded trees.
  blender -b --python build_expansion.py            writes Island_Expansion.blend, the FBX and a layout json for Studio"""
import sys, os, re, json
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from wp_terrain import *
from mathutils.kdtree import KDTree
V, T, R = Vector, Matrix.Translation, Matrix.Rotation; TAU = math.tau
OX, OY, K = 200, 186, 1.5; RX, RY = OX * K, OY * K; TOP, HIGH, FALL, BED = 4, 10, 40, -7; rng = random.Random(33)
LAND_TEX = os.path.join(TEX, "Land"); new_scene()
MATS = {"CliffMoss": 32, "Cliff": 32, "RoadTiles": 9, "RiverBed": 26, "Leaves": 1, "BushLeaves": 1}
def material(name):
    m = bpy.data.materials.get(name)
    if m: return m
    m = bpy.data.materials.new(name); m.use_nodes = True; nt = m.node_tree; b = next(n for n in nt.nodes if n.type == "BSDF_PRINCIPLED")
    if name in MATS:
        for kind, sock in (("Color", "Base Color"), ("Rough", "Roughness"), ("Normal", None)):
            f = os.path.join(LAND_TEX, f"{'Leaves' if name == 'BushLeaves' and kind != 'Color' else name}_{kind}.png"); t = nt.nodes.new("ShaderNodeTexImage"); t.image = bpy.data.images.load(f, check_existing=True)
            if kind != "Color": t.image.colorspace_settings.name = "Non-Color"
            if sock: nt.links.new(t.outputs[0], b.inputs[sock])
            else: q = nt.nodes.new("ShaderNodeNormalMap"); nt.links.new(t.outputs[0], q.inputs["Color"]); nt.links.new(q.outputs[0], b.inputs["Normal"])
    else:
        c = {"Grass": "#70AC3A", "Kerb": "#9A9DA6", "Bark": "#80553A", "Step": "#B9B2A6", "Root": "#70482A", "CrystalCyan": "#4FD6EA", "CrystalGold": "#F2B33A"}[name]
        b.inputs["Base Color"].default_value = (*lin(c), 1); b.inputs["Roughness"].default_value = .7
    return m
MADE = []
def mesh(name, vs, fs, uvs, mat, col=False):
    """uvs: one per vertex, or one list per face corner."""
    me = bpy.data.meshes.new(name); me.from_pydata([tuple(v) for v in vs], [], fs)
    if uvs is not None:
        l = me.uv_layers.new(name="UVMap"); l.data.foreach_set("uv", [float(c) for q in ((uvs[v] for f in fs for v in f) if len(uvs) == len(vs) else uvs) for c in q])
    me.polygons.foreach_set("use_smooth", [True] * len(fs)); me.materials.append(material(mat)) if mat else None
    o = bpy.data.objects.new(name, me); bpy.data.collections["COLLISION_MESHES" if col else "ENVIRONMENT"].objects.link(o); o.hide_render = col; MADE.append(o); return o
def from_bm(name, t, mat, uv=None, col=False):
    t.verts.index_update(); vs = [v.co.copy() for v in t.verts]; fs = [[v.index for v in f.verts] for f in t.faces]; t.free(); return mesh(name, vs, fs, uv(vs) if uv else [(0, 0)] * len(vs), mat, col)

# ---- outlines: read from the block-out, rim points pushed out
src = open(os.path.join(HERE, "build_blockout.py"), encoding="utf8").read()
ns = dict(TOP=TOP, HIGH=HIGH); exec(re.search(r"LAND = \{.*?\]\}\n", src, re.S)[0] + re.search(r"HILLS = \{.*?\n.*?HIGH - 1, 26\),.*?13\)\}\n", src, re.S)[0], ns); LAND, HILLS = ns["LAND"], ns["HILLS"]
def snap(poly, push=True):
    out = []
    for x, y in poly:
        k = math.hypot(x / OX, y / OY); rim = push and k > .9; a = math.atan2(y / OY, x / OX)
        if rim and out and out[-1][1]:
            d = (a - out[-1][2] + math.pi) % TAU - math.pi; n = int(abs(d) / .06); a0 = out[-1][2]; out += [((RX * math.cos(a0 + d * i / (n + 1)), RY * math.sin(a0 + d * i / (n + 1))), True, a0 + d * i / (n + 1)) for i in range(1, n + 1)]
        out.append(((RX * math.cos(a), RY * math.sin(a)) if rim else (x, y), rim, a))
    return [o[0] for o in out]
OUT = {n: ccw(chaikin(snap(q), 2)) for n, q in LAND.items()}
HO = {n: (ccw(chaikin(snap(q, n == "TERRACE"), 2)), a, b) for n, (q, a, b) in HILLS.items()}
CLIFF = ccw(chaikin([(-88, 107), (-100, 132), (-92, 158), (-66, 172), (-40, 183), (-12, 158), (-14, 126), (-30, 106)], 1))
LEDGE = ccw(chaikin([(RX * k * math.cos(math.radians(a)), RY * k * math.sin(math.radians(a))) for k, rr in ((1.065, range(146, 181, 4)), (.96, range(180, 145, -4))) for a in rr], 1))
# ---- roads. The first ones are the old roads; the rest lead to the empty plots
s_ = open(os.path.join(HERE, "build_terrain.py"), encoding="utf8").read(); ns = dict(TOP=TOP, HIGH=HIGH); exec(re.search(r"PATHS = \[.*?TOP\)\]\n", s_, re.S)[0], ns); PATHS = ns["PATHS"]
PATHS = [p for p in PATHS if p[0][-1] != (-197, 3)] + [([(-164, 18), (-190, 4), (-240, 2), (-296, 3)], TOP)]
PLOTS = {"WEST": (-240, 52, TOP, 29), "NORTHWEST": (-208, 152, TOP, 30), "NORTH": (-64, 234, TOP, 28), "SOUTHWEST": (-158, -192, TOP, 29), "SOUTH": (-62, -232, TOP, 28), "SOUTHEAST": (178, -178, TOP, 29), "EAST": (252, 22, TOP, 28), "TERRACE": (212, 144, HIGH, 29), "HILLTOP": (100, 228, HIGH, 26)}
for line, z in [([(-178, 60), (-196, 58)], TOP), ([(-150, 108), (-166, 122), (-181, 135)], TOP), ([(-134, 126), (-134, 170), (-112, 208), (-88, 222)], TOP), ([(-108, -149), (-124, -164), (-138, -174)], TOP), ([(-88, -132), (-84, -172), (-73, -208)], TOP),
        ([(86, -100), (98, -128), (124, -152), (151, -168)], TOP), ([(124, 14), (150, 40), (196, 46), (227, 33)], TOP), ([(152, 98), (168, 112), (188, 128)], HIGH), ([(122, 112), (148, 128), (146, 170), (124, 208)], HIGH)]: PATHS.append((line, z))
PATHS = [(p[0] if p[0][-1] != (-196, 58) else [(-178, 60), (-212, 56)], p[1]) for p in PATHS]
STAIRS = [((-134, 126, TOP), (-96, 138, FALL), 9), ((92, 130, HIGH), (74, 154, 26), 8), ((-90, -92, TOP), (-108, -98, 14), 8), ((106, -86, TOP), (124, -88, 13), 8), ((-307, 7, TOP), (-307, 56, -15), 7), ((96, 53, TOP), (96, 65, HIGH), 10)]
def align(a, b, w):
    if b[2] < a[2]: return a, b, w
    hill = CLIFF if b[2] == FALL else next(o for o, z0, z1 in HO.values() if z1 == b[2] and inside(np.array([b[:2]]), o)[0]); d = V(b) - V(a); d.z = 0; l = d.length; d /= l
    hit = next(k for k in np.arange(0, l + 12, .25) if inside(np.array([[a[0] + d.x * k, a[1] + d.y * k]]), hill)[0]) + .8; m = d * (hit - l); return tuple(V(a) + m), tuple(V(b) + m), w
STAIRS = [align(*q) for q in STAIRS]
near_stair = lambda x, y, e=2.6: any(dist(np.array([[x, y]]), [a, b])[0] < w / 2 + e for a, b, w in STAIRS)
LINES = [(chaikin(l, 3, False), z) for l, z in PATHS]

# ---- smooth weathered rock wall: rounded stones pressed into one skin
class Stones:
    def __init__(self, pts, seed): self.k = KDTree(len(pts)); [self.k.insert(p, i) for i, p in enumerate(pts)]; self.k.balance(); r = random.Random(seed); self.out = [r.uniform(-.5, .5) for _ in pts]
    def __call__(self, p, size):
        (a, i, d1), (b, j, d2) = self.k.find_n(p, 2); e = min(1, (d2 - d1) / (size * .55)); return math.sqrt(1 - (1 - e) ** 2), self.out[i]
def wob(x, y, z, f): return math.sin(x * f + 1.7 * math.sin(z * f * 1.3)) * .5 + math.sin(y * f * 1.21 + 2.1 * math.sin(x * f * .7)) * .5
def rock_wall(name, outline, z0, z1, seed, cell=8.5, amp=1.9, hole=None, mat="CliffMoss", step=1.5, flatten=near_stair):
    ring = resample(outline, step); n = len(ring); m = max(5, round((z1 - z0) / step)); r = random.Random(seed); per = 0; S = [0]
    for a, b in zip(ring, ring[1:] + ring[:1]): S.append(S[-1] + math.dist(a[:2], b[:2]))
    L = S[-1]; pts = []
    for row in range(max(2, round((z1 - z0) / (cell * .62)))):
        z = z0 + (row + .5) * (z1 - z0) / max(2, round((z1 - z0) / (cell * .62))); c = max(3, round(L / cell))
        for i in range(c): t = ((i + .5 * (row % 2) + r.uniform(-.28, .28)) / c % 1) * n; q = ring[int(t) % n]; pts.append((q[0], q[1], (z + r.uniform(-1, 1)) * 1.35))
    st = Stones(pts, seed); vs, uv = [], []; rep = max(1, round(L / 32))
    for i in range(n + 1):
        x, y, nx, ny = ring[i % n]; f = 0 if flatten(x, y) else 1
        for j in range(m + 1):
            z = z0 + (z1 - z0) * j / m; e, o = st((x, y, z * 1.35), cell); tuck = min(1, (z1 - z) / 1.6 + .25); d = f * tuck * (amp * (e - .35) + amp * .55 * o + .25 * wob(x, y, z, .5)) + .3
            vs.append((x + nx * d, y + ny * d, z)); uv.append((i / n * rep, (z - z1) / 32))
    q = lambda i, j: i * (m + 1) + j; F = []
    for i in range(n):
        x, y, *_ = ring[i]
        for j in range(m):
            if hole and hole(x, y, z0 + (z1 - z0) * (j + .5) / m): continue
            F.append((q(i, j), q(i + 1, j), q(i + 1, j + 1), q(i, j + 1)))
    part, cap = [], 9000                                 # Roblox takes 20,000 triangles a mesh
    for a in range(0, len(F), cap):
        G = F[a:a + cap]; use = sorted({v for f in G for v in f}); ix = {v: k for k, v in enumerate(use)}; o = mesh(name + (f"_{a // cap + 1}" if len(F) > cap else ""), [vs[v] for v in use], [[ix[v] for v in f] for f in G], [uv[v] for v in use], mat); part.append(o)
    return part
def stone(t, c, size, yaw, r, sub=2):
    """Rounded boulder added to a bmesh."""
    b = bmesh.new(); bmesh.ops.create_icosphere(b, subdivisions=sub, radius=1); ph = r.random() * 9; m = T(c) @ R(yaw, 4, "Z") @ R(r.uniform(-.12, .12), 4, "X")
    for v in b.verts:
        d = v.co.normalized(); k = 1 / (abs(d.x) ** 3.4 + abs(d.y) ** 3.4 + abs(d.z) ** 3.4) ** (1 / 3.4); k *= 1 + .07 * math.sin(3.1 * d.x + ph) + .06 * math.sin(4.3 * d.y + 2 * ph) + .05 * math.sin(3.7 * d.z + 3 * ph); v.co = m @ V((d.x * k * size[0] / 2, d.y * k * size[1] / 2, d.z * k * size[2] / 2))
    M = {v: t.verts.new(v.co) for v in b.verts}; [t.faces.new([M[v] for v in f.verts]) for f in b.faces]; b.free()
rockuv = lambda vs: [((v.x + v.y * .6) / 22, (v.z + v.y * .5) / 22) for v in vs]
def grass(name, poly, z, seed):
    """Lawn with a round lip and a soft hanging fringe. In Studio it takes Roblox's own Grass material, like the main islands."""
    ring = resample(ccw(poly), 1.8); t = bmesh.new(); r = random.Random(seed); n = len(ring); prof = ((0, 0), (.75, -.12), (1.25, -.5), (1.4, -1.0)); L = [[t.verts.new((x + nx * a, y + ny * a, z + b)) for x, y, nx, ny in ring] for a, b in prof]
    L.append([t.verts.new((x + nx * 1.25, y + ny * 1.25, z - 1.9 - .8 * math.sin(i * .9) - .5 * math.sin(i * .37 + 2) - r.uniform(0, .35))) for i, (x, y, nx, ny) in enumerate(ring)]); top = t.faces.new(L[0])
    for a, b in zip(L, L[1:]): [t.faces.new((b[i], b[(i + 1) % n], a[(i + 1) % n], a[i])) for i in range(n)]
    bmesh.ops.triangulate(t, faces=[top]); return from_bm(name, t, "Grass", lambda vs: [(v.x / 16, v.y / 16) for v in vs])
def block(name, outline, z0, z1, grow=1.0):
    q = [(x + nx * grow, y + ny * grow) for x, y, nx, ny in resample(outline, 5)]; n = len(q); t = bmesh.new(); lo = [t.verts.new((*p, z0)) for p in q]; hi = [t.verts.new((*p, z1)) for p in q]; t.faces.new(hi); t.faces.new(lo[::-1]); [t.faces.new((lo[i], lo[(i + 1) % n], hi[(i + 1) % n], hi[i])) for i in range(n)]
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); bmesh.ops.triangulate(t, faces=t.faces[:]); return from_bm(name + "_COL", t, None, None, True)
B_, C_ = "WATERPARK_ENV_ISLAND_BASE_V02_", "WATERPARK_ENV_CLIFF_TIER_V02_"
for i, (n, o) in enumerate(OUT.items()): rock_wall(B_ + n + "_CLIFF", o, BED - 1, TOP - .5, 10 + i); grass(B_ + n + "_GRASS", o, TOP, i); block(B_ + n, o, BED - 1, TOP)
for i, (n, (o, z0, z1)) in enumerate(HO.items()): rock_wall(C_ + n + "_CLIFF", o, z0 - .6, z1 - .5, 30 + i, 7.5); grass(C_ + n + "_GRASS", o, z1, 40 + i); block(C_ + n, o, z0, z1)
hole = lambda x, y, z: y < 114 and -71 < x < -49 and z < 19.5
rock_wall(C_ + "FALLS_CLIFF", CLIFF, TOP - .6, FALL - .5, 51, 11, 2.6, hole); grass(C_ + "FALLS_GRASS", CLIFF, FALL, 52)
def cave(o):
    bpy.ops.mesh.primitive_cube_add(size=1); a = bpy.context.object; a.scale = (18, 26, 15); a.location = (-60, 107, TOP + 7.5); bpy.ops.mesh.primitive_cube_add(size=1); b = bpy.context.object; b.scale = (34, 26, 19); b.location = (-58, 132, TOP + 9.5)
    for c in (a, b): m = o.modifiers.new("Cave", "BOOLEAN"); m.object = c; m.operation = "DIFFERENCE"; m.solver = "EXACT"
    bpy.context.view_layer.update(); o.data = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get())); o.modifiers.clear(); bpy.data.objects.remove(a); bpy.data.objects.remove(b); return o
c = cave(block(C_ + "FALLS", CLIFF, TOP - 1, FALL, .6)); inner = c.copy(); inner.data = c.data.copy(); inner.name = C_ + "FALLS_CAVE"; bpy.data.collections["COLLISION_MESHES"].objects.link(inner); bpy.data.collections["COLLISION_MESHES"].objects.unlink(inner); bpy.data.collections["ENVIRONMENT"].objects.link(inner); inner.hide_render = False
q = bmesh.new(); q.from_mesh(inner.data); bmesh.ops.delete(q, geom=[f for f in q.faces if not (-76 < f.calc_center_median().x < -40 and 95 < f.calc_center_median().y < 146 and f.calc_center_median().z < 24 and abs(f.normal.z) < 2 and all(94 < v.co.y < 146 and v.co.z < 24 for v in f.verts))], context="FACES"); MADE.append(inner); inner.data.materials.clear(); inner.data.materials.append(material("Cliff"))
bmesh.ops.subdivide_edges(q, edges=q.edges[:], cuts=5, use_grid_fill=True); uvl = q.loops.layers.uv.verify()
for f in q.faces:
    ax = max(range(3), key=lambda i: abs(f.normal[i])); i, j = [k for k in range(3) if k != ax]
    for l in f.loops: l[uvl].uv = (l.vert.co[i] / 24, l.vert.co[j] / 24)
[setattr(v.co, "z", TOP + .16) for v in q.verts if abs(v.co.z - TOP) < .05]
bmesh.ops.delete(q, geom=[v for v in q.verts if not v.link_faces], context="VERTS"); q.to_mesh(inner.data); q.free()
t = bmesh.new()                                         # stones that frame the cave mouth
for x, z, s in ((-72.5, 9, (7, 8, 12)), (-72, 17, (6.5, 8, 9)), (-47.5, 9, (7, 8, 12)), (-48, 17, (6.5, 8, 9)), (-66, 22, (9, 8, 7)), (-60, 23, (9, 8, 7)), (-54, 22, (9, 8, 7))): stone(t, (x, 106.8, z), s, rng.uniform(-.2, .2), rng)
from_bm(C_ + "FALLS_MOUTH", t, "Cliff", rockuv)
rock_wall(C_ + "LOWER_LEDGE_CLIFF", LEDGE, -34, -15.5, 61, 12, 2.6); t = bmesh.new(); q = resample(LEDGE, 5); lo = [t.verts.new((x, y, -33.6)) for x, y, *_ in q]; mid = [t.verts.new((x - nx * 5, y - ny * 5, -39 - 2 * math.sin(i))) for i, (x, y, nx, ny) in enumerate(q)]; [t.faces.new((lo[i], lo[(i + 1) % len(q)], mid[(i + 1) % len(q)], mid[i])) for i in range(len(q))]; t.faces.new(mid); bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); bmesh.ops.triangulate(t, faces=[f for f in t.faces if len(f.verts) > 4])
t.normal_update(); [bmesh.ops.reverse_faces(t, faces=t.faces[:]) for _ in range(1) if sum(f.normal.z * f.calc_area() for f in t.faces) > 0]; from_bm(C_ + "LOWER_LEDGE_BOTTOM", t, "Cliff", lambda vs: [((v.x + v.y * .6) / 22, (v.z + v.y * .5) / 22) for v in vs]); grass(C_ + "LOWER_LEDGE_GRASS", LEDGE, -15, 62); block(C_ + "LOWER_LEDGE", LEDGE, -21, -15)

# ---- underside: one closed skin with a stone sill where the rivers leave
PROF = [(.95, BED), (.978, -1.6), (.992, -1.3), (1.0, -2.4), (1.003, -9), (.985, -20), (.95, -33), (.86, -52), (.74, -72), (.60, -94), (.44, -116), (.28, -136), (.13, -150), (.0, -158)]
A, M = 208, 62; dd = [0]
for a, b in zip(PROF, PROF[1:]): dd.append(dd[-1] + math.hypot((a[0] - b[0]) * 290, a[1] - b[1]))
rows = [0, dd[1], dd[2], dd[3]] + list(np.linspace(dd[3], dd[-1], M)[1:]); kk = np.interp(rows, dd, [p[0] for p in PROF]); zz = np.interp(rows, dd, [p[1] for p in PROF]); r = random.Random(7); big, small = [], []
for size, bag in ((34, big), (15, small)):
    z = -4.0
    while z > -156: k = float(np.interp(-z, [-p[1] for p in PROF[3:]], [p[0] for p in PROF[3:]])); c = max(3, round(TAU * 290 * k / size)); [bag.append((RX * k * math.cos(TAU * (i + r.uniform(-.3, .3)) / c), RY * k * math.sin(TAU * (i + r.uniform(-.3, .3)) / c), z + r.uniform(-4, 4))) for i in range(c)]; z -= size * .62
S1, S2 = Stones(big, 1), Stones(small, 2); P = []; TIPS = []
for ring_, cnt in ((.8, 17), (.62, 13), (.42, 9), (.2, 4)):                      # rock points that hang down, never under a fall
    for i in range(cnt): a = TAU * (i + r.uniform(-.25, .25)) / cnt; TIPS.append((RX * ring_ * math.cos(a), RY * ring_ * math.sin(a), r.uniform(17, 27), r.uniform(18, 40)))
def hang(x, y): return max(h * math.exp(-((x - a) ** 2 + (y - b) ** 2) / (w * w)) for a, b, w, h in TIPS)
for j, (k, z) in enumerate(zip(kk, zz)):
    for i in range(A):
        a = TAU * i / A; x, y = RX * k * math.cos(a), RY * k * math.sin(a); f = 0 if j < 4 else min(1, (-z - 2) / 16); e, o = S1((x, y, z), 34); e2, o2 = S2((x, y, z), 15); d = f * (15 * (e - .5) + 12 * o + 4 * (e2 - .5) + 2.6 * o2); n = V((math.cos(a) / RX, math.sin(a) / RY, 0)).normalized(); P.append((x + n.x * d * (.3 + .7 * min(1, k * 2)), y + n.y * d * (.3 + .7 * min(1, k * 2)), z - f * (3 * e + 3 * o) * (1 - k * .6) - (hang(x, y) * min(1, (-z - 20) / 25) if z < -20 else 0)))
J = len(kk)
for s in range(4):
    a0, a1 = A * s // 4, A * (s + 1) // 4; w = a1 - a0 + 1; vs = [P[j * A + i % A] for j in range(J) for i in range(a0, a1 + 1)]; F = [(j * w + i, (j + 1) * w + i, (j + 1) * w + i + 1, j * w + i + 1) for j in range(J - 1) for i in range(w - 1)]
    uv = [((a0 + v % w) / A * 44, rows[v // w] / 44) if zz[f[0] // w] > -33 else (vs[v][0] / 44, vs[v][1] / 44) for f in F for v in f]      # wrapped round the side, laid flat below, so nothing pinches at the tip
    mesh(f"{B_}UNDERSIDE_{s + 1}", vs, F, uv, "Cliff")
ell = lambda k, n=72: [(RX * k * math.cos(TAU * i / n), RY * k * math.sin(TAU * i / n)) for i in range(n)]
t = bmesh.new(); t.faces.new([t.verts.new((x, y, BED)) for x, y in ell(.965)]); bmesh.ops.triangulate(t, faces=t.faces[:]); from_bm("WATERPARK_WATER_RIVER_BED_V02", t, "RiverBed", lambda vs: [(v.x / 26, v.y / 26) for v in vs]); block("WATERPARK_WATER_RIVER_BED_V02", ccw(ell(.985)), BED - 2, BED, 0)
FALLS = []
for deg, w in ((200.3, 40), (269.7, 36), (291, 62), (343.6, 56), (82.6, 26)):       # the gaps between lands grew with the rim
    a = math.radians(deg); k = math.atan2(math.sin(a) / OY, math.cos(a) / OX); FALLS.append((k, w * K * .97))
by_fall = lambda a: any(abs((a - k + math.pi) % TAU - math.pi) < w / 2 / 285 + .05 for k, w in FALLS)
p = Part(3); PALETTE.update({"Root": ("#70482A", .8, 0), "CrystalCyan": ("#4FD6EA", .15, 0), "CrystalGold": ("#F2B33A", .2, 0)})
def limb(t, pts, rs, n=6):
    L = []; e = V((0, 0, 1)); m = Matrix.Identity(3)
    for i, (q, r_) in enumerate(zip(pts, rs)): d = (V(pts[min(i + 1, len(pts) - 1)]) - V(pts[max(i - 1, 0)])).normalized(); m = e.rotation_difference(d).to_matrix() @ m; e = d; L.append([t.verts.new(V(q) + m @ V((r_ * math.cos(TAU * k / n), r_ * math.sin(TAU * k / n), 0))) for k in range(n)])
    [t.faces.new((a[k], a[(k + 1) % n], b[(k + 1) % n], b[k])) for a, b in zip(L, L[1:]) for k in range(n)]; t.faces.new(L[0][::-1]); t.faces.new(L[-1])
def under(a, z): k = float(np.interp(-z, [-q[1] for q in PROF[3:]], [q[0] for q in PROF[3:]])); return V((RX * k * math.cos(a), RY * k * math.sin(a), z)), V((math.cos(a), math.sin(a), 0))
t = bmesh.new()
for i in range(30):
    a = TAU * (i + rng.random() * .6) / 30
    if by_fall(a): continue
    q, d = under(a, rng.choice((-40, -62, -90))); pts = [q - d * 3]; rs = [1.7]
    for s in range(6): pts.append(pts[-1] + V((rng.uniform(-2.5, 2.5), rng.uniform(-2.5, 2.5), -rng.uniform(3, 6))) + d * (4.5 - 1.6 * s)); rs.append(rs[-1] * .76)
    limb(t, pts, rs, 7)
from_bm(B_ + "ROOTS", t, "Root")
for kind in ("CrystalCyan", "CrystalGold"):
    t = bmesh.new()
    for i in range(13):
        a = TAU * (i + (.5 if kind == "CrystalGold" else 0) + rng.random() * .3) / 13
        if by_fall(a): continue
        q, d = under(a, rng.choice((-34, -56, -84)))
        for h, r_, sw in ((13, 2.3, 0), (8.5, 1.6, .5), (7, 1.3, -.55)):
            m = T(q) @ (V((math.cos(a + sw), math.sin(a + sw), -.45))).to_track_quat("Z", "Y").to_matrix().to_4x4(); X = [[t.verts.new(m @ V((r_ * k * math.cos(TAU * c / 6), r_ * k * math.sin(TAU * c / 6), z))) for c in range(6)] for k, z in ((.7, -3), (1, h * .68))]; e = t.verts.new(m @ V((0, 0, h))); [t.faces.new((X[0][c], X[0][(c + 1) % 6], X[1][(c + 1) % 6], X[1][c])) for c in range(6)]; [t.faces.new((X[1][c], X[1][(c + 1) % 6], e)) for c in range(6)]
    o = from_bm(B_ + "CRYSTALS_" + kind[7:].upper(), t, kind); o.data.polygons.foreach_set("use_smooth", [False] * len(o.data.polygons))

# ---- tiled roads with kerb stones; plots are lawns ringed by the same paving
RD, KB = [], bmesh.new(); W = 9.0
def strip(rows, L):
    """rows: [(x, y, nx, ny, half width, z)]"""
    vs, uv = [], []; rep = max(1, round(L / W)); n = len(rows)
    for i, (x, y, nx, ny, h, z) in enumerate(rows):
        v = i / (n - 1) * rep
        for s, dz, u in ((-1, -.5, -.05), (-1, .16, 0), (-.5, .24, .25), (0, .27, .5), (.5, .24, .75), (1, .16, 1), (1, -.5, 1.05)): vs.append((x + nx * h * s, y + ny * h * s, z + dz)); uv.append((u, v))
    RD.append((vs, [(i * 7 + j, i * 7 + j + 1, i * 7 + j + 8, i * 7 + j + 7) for i in range(n - 1) for j in range(6)], uv))
def kerb(x, y, z, yaw, l):
    b = bmesh.new(); bmesh.ops.create_cube(b, size=1); bmesh.ops.scale(b, vec=(l, 1.05, .95), verts=b.verts); bmesh.ops.bevel(b, geom=b.edges[:], offset=.24, segments=1, affect="EDGES"); m = T((x, y, z + .14)) @ R(yaw + rng.uniform(-.04, .04), 4, "Z"); M = {v: KB.verts.new(m @ v.co) for v in b.verts}; [KB.faces.new([M[v] for v in f.verts]) for f in b.faces if f.normal.z > -.5]; b.free()
ALLP = [np.array([p[:2] for p in l]) for l, _ in LINES]
for i, (l, z) in enumerate(LINES):
    r_ = resample(l, 2.2, False); L = sum(math.dist(a, b) for a, b in zip(l, l[1:])); strip([(x, y, nx, ny, W / 2, z + .012 * (i % 5)) for x, y, nx, ny in r_], L)
    for x, y, nx, ny in resample(l, 2.75, False):
        for s in (-1, 1):
            q = (x + nx * s * (W / 2 + .45), y + ny * s * (W / 2 + .45)); Q = np.array([q])
            if any(LINES[j][1] == z and j != i and dist(Q, LINES[j][0])[0] < W / 2 + .2 for j in range(len(LINES))) or near_stair(*q, .3) or (z == HIGH and math.hypot(q[0] - 140, q[1] - 88) < 13.6) or any(math.hypot(q[0] - a, q[1] - b) < c + 5.2 for a, b, h, c in PLOTS.values()): continue
            kerb(*q, z, math.atan2(ny, nx) + math.pi / 2, rng.uniform(2.3, 2.6))
for n, (a, b, z, r_) in PLOTS.items():
    c = 72; strip([(a + r_ * math.cos(TAU * i / c), b + r_ * math.sin(TAU * i / c), math.cos(TAU * i / c), math.sin(TAU * i / c), 2.6, z + .07) for i in range(c + 1)], TAU * r_)
    for rr in (r_ - 3.0, r_ + 3.0):
        m = round(TAU * rr / 2.75)
        for i in range(m):
            u = TAU * i / m; q = (a + rr * math.cos(u), b + rr * math.sin(u))
            if rr > r_ and any(LINES[j][1] == z and dist(np.array([q]), LINES[j][0])[0] < W / 2 + .2 for j in range(len(LINES))): continue
            kerb(*q, z, u + math.pi / 2, 2.45)
c = 40; vs = [(140, 88, HIGH + .22)] + [(140 + 13 * math.cos(TAU * i / c), 88 + 13 * math.sin(TAU * i / c), HIGH + .2) for i in range(c)]; RD.append((vs, [(0, 1 + i, 1 + (i + 1) % c) for i in range(c)], [(v[0] / W, v[1] / W) for v in vs]))      # campfire floor
vs, fs, uv = [], [], []
for a, b, c in RD: k = len(vs); vs += a; fs += [[k + i for i in f] for f in b]; uv += c
mesh("WATERPARK_ENV_ROAD_V02_TILES", vs, fs, uv, "RoadTiles")
KB.verts.index_update(); F = [[v.index for v in f.verts] for f in KB.faces]; X = [v.co.copy() for v in KB.verts]; tri = lambda G: sum(len(f) - 2 for f in G); per = 60 * 0 + 1; cut = [0]; acc = 0
for i, f in enumerate(F):
    acc += len(f) - 2
    if acc > 17000 and (i + 1 == len(F) or min(F[i + 1]) > max(max(g) for g in F[max(0, i - 60):i + 1])): cut.append(i + 1); acc = 0
for i, (a, b) in enumerate(zip(cut, cut[1:] + [len(F)])):
    if a < b: use = sorted({v for f in F[a:b] for v in f}); ix = {v: k for k, v in enumerate(use)}; mesh(f"WATERPARK_ENV_ROAD_V02_KERB_{i + 1}", [X[v] for v in use], [[ix[v] for v in f] for f in F[a:b]], [(0, 0)] * len(use), "Kerb")
# stairs
t = bmesh.new(); q = bmesh.new()
def cube(t, m, size, bev):
    b = bmesh.new(); bmesh.ops.create_cube(b, size=1); bmesh.ops.scale(b, vec=size, verts=b.verts); bmesh.ops.bevel(b, geom=b.edges[:], offset=bev, segments=2, affect="EDGES") if bev else 0; M = {v: t.verts.new(m @ v.co) for v in b.verts}; [t.faces.new([M[v] for v in f.verts]) for f in b.faces]; b.free()
for a, b, w in STAIRS:
    a, b = sorted((V(a), V(b)), key=lambda v: v.z); n = math.ceil((b.z - a.z) / 1.5); run = V((b.x - a.x, b.y - a.y, 0)); yaw = math.atan2(run.y, run.x); st = run.length / n
    for i in range(n): z = a.z + (b.z - a.z) * (i + 1) / n; m = a + run * ((i + .5) / n); th = min(z - a.z + .4, 4.5) if a.z > 0 else 3.4; cube(t, T((m.x, m.y, z - th / 2)) @ R(yaw, 4, "Z"), (st + .35, w, th), .22)
    k = run / n / 2; u = V((-run.y, run.x, 0)).normalized() * w / 2; th = 4.4 if a.z > 0 else 3.4
    for lo, hi in ((a - k, b - k), (b - k, b)):
        g = bmesh.new(); A_ = [g.verts.new(c) for c in (lo - u, lo + u, hi + u, hi - u)]; C2 = [g.verts.new(v.co - V((0, 0, th))) for v in A_]; g.faces.new(A_); g.faces.new(C2[::-1]); [g.faces.new((A_[c], C2[c], C2[(c + 1) % 4], A_[(c + 1) % 4])) for c in range(4)]; bmesh.ops.recalc_face_normals(g, faces=g.faces[:]); M = {v: q.verts.new(v.co) for v in g.verts}; [q.faces.new([M[v] for v in f.verts]) for f in g.faces]; g.free()
cube(t, T((-303.5, 2.6, TOP - 2.45)), (10, 9, 5), .3); cube(q, T((-303.5, 2.6, TOP - 2)), (10, 9, 4), 0)
from_bm("WATERPARK_ENV_ROAD_V02_STAIRS", t, "Step"); from_bm("WATERPARK_ENV_ROAD_V02_STAIRS_COL", q, None, None, True)

# ---- loose rocks: banks, clusters, rapids, clifftop pool
allout = list(OUT.values()); wet = lambda x, y: math.hypot(x / RX, y / RY) < .95 and not any(inside(np.array([[x, y]]), o)[0] for o in allout)
t = bmesh.new()
for o in allout:
    for x, y, nx, ny in resample(o, 12):
        q = (x + nx * 3.2, y + ny * 3.2)
        if wet(*q) and rng.random() < .55: stone(t, (*q, -1.4), (rng.uniform(3, 6), rng.uniform(2.6, 4.6), rng.uniform(3, 5)), rng.random() * 3, rng, 2)
from_bm("WATERPARK_ENV_ROCK_V02_BANKS", t, "Cliff", rockuv)
t = bmesh.new(); SPOTS = [(26, -172, TOP), (-36, 90, 0), (47, 60, 0), (160, -106, TOP), (-168, -78, TOP), (-190, -28, TOP), (176, 60, TOP), (-90, 96, 0), (-112, -206, TOP), (228, -132, TOP), (-262, 104, TOP), (-20, 208, TOP), (256, 78, TOP), (-218, -104, TOP), (38, -236, TOP), (62, 206, HIGH), (238, 112, HIGH)]
for x, y, z in SPOTS: [stone(t, (x + k * 3 * math.cos(k * 2.4), y + k * 3 * math.sin(k * 2.4), z + 1.3 - k * .4), (7.5 - k * 1.7, 6.4 - k * 1.4, 6 - k * 1.6), rng.random() * 3, rng) for k in range(3)]
RAP = ((2, -158, -90, 20), (66, -150, -68, 34), (160, -44, -20, 26), (-164, -50, 205, 22), (4, -238, -90, 34), (98, -222, -68, 52), (238, -72, -20, 44), (-240, -76, 205, 36), (33, 226, 83, 22))
for x, y, yaw, w in RAP:
    m = T((x, y, 0)) @ R(math.radians(yaw - 90), 4, "Z")
    for k in range(6): c = m @ V((rng.uniform(-.42, .42) * w, rng.uniform(-9, 8), -.6)); stone(t, c, (rng.uniform(3.4, 5.4), rng.uniform(3, 4.6), rng.uniform(3.6, 5)), rng.random() * 3, rng)
from_bm("WATERPARK_ENV_ROCK_V02_CLUSTERS", t, "Cliff", rockuv)
t = bmesh.new(); POOL = ccw([(-60 + 17 * math.cos(a) * (1 + .08 * math.sin(3 * a)), 146 + 13 * math.sin(a)) for a in [TAU * i / 28 for i in range(28)]])
for x, y, nx, ny in resample(POOL, 5):
    if not (y < 140 and abs(x + 60) < 11): stone(t, (x + nx, y + ny, FALL + .4), (5.8, 4.2, 3.4), math.atan2(ny, nx) + 1.57, rng)
for y in range(108, 136, 6): [stone(t, (-60 + s * 10.6, y, FALL + .4), (4.2, 5.8, 3.2), rng.uniform(-.2, .2), rng) for s in (-1, 1)]
from_bm("WATERPARK_ENV_ROCK_V02_FALLS", t, "Cliff", rockuv)

# ---- twigs on the lawns
road = lambda x, y, z: min([dist(np.array([[x, y]]), l)[0] for l, h in LINES if h == z] or [99]); t = bmesh.new(); n = 0
while n < 190:
    x, y = rng.uniform(-285, 285), rng.uniform(-265, 265); q = np.array([[x, y]])
    if not any(inside(q, o)[0] and dist(q, o, True)[0] > 4 for o in allout): continue
    if inside(q, CLIFF)[0] or any(dist(q, h[0], True)[0] < 5 for h in HO.values()): continue
    z = max([h[2] for h in HO.values() if inside(q, h[0])[0]] or [TOP]); d = road(x, y, z)
    if d < 6.5 or (d > 22 and rng.random() < .6) or near_stair(x, y, 3) or any(math.hypot(x - a, y - b) < c + 4 for a, b, h, c in PLOTS.values()): continue
    m = T((x, y, z + .22)) @ R(rng.random() * 6.3, 4, "Z"); L = rng.uniform(1.6, 3.6); r_ = rng.uniform(.1, .19); c = rng.uniform(-.3, .3); limb(t, [m @ V(v) for v in ((-L / 2, 0, 0), (-L / 6, c, .08), (L / 4, c * .4, .04), (L / 2, -c, .1))], [r_, r_ * .95, r_ * .75, r_ * .4], 5)
    for s in (-1, 1): limb(t, [m @ V((L * .05 * s, c * .7, .05)), m @ V((L * .05 * s + L * .16, c + s * .45, .18)), m @ V((L * .05 * s + L * .26, c + s * .9, .16))], [r_ * .6, r_ * .45, r_ * .2], 4)
    n += 1
from_bm("WATERPARK_ENV_TWIGS_V02", t, "Bark")

# ---- rounded trees and a bush, one mesh each: Studio repeats them
def crown(name, balls, mat, sub, seed, extra=None):
    lo = min(c[2] - r for c, r in balls); hi = max(c[2] + r for c, r in balls); vs, fs, uv = [], [], []; r_ = random.Random(seed)
    for c, r in balls:
        b = bmesh.new(); bmesh.ops.create_icosphere(b, subdivisions=sub, radius=1); k = len(vs); ph = r_.random() * 9; b.verts.index_update(); q = []
        for v in b.verts: d = v.co.normalized(); g = 1 + .07 * math.sin(5 * d.x + ph) * math.sin(4 * d.y + ph) + .05 * math.sin(7 * d.z + 4 * d.x + ph); q.append(V((c[0] + d.x * r * g, c[1] + d.y * r * g, c[2] + d.z * r * g * .9)))
        keep = [f for f in b.faces if not all((q[v.index] - V(c2)).length < r2 * .86 for v in f.verts for c2, r2 in [(c2, r2) for c2, r2 in balls if c2 is not c][:1])]
        for f in keep:
            P_ = [q[v.index] for v in f.verts]; U_ = [math.atan2(p.y - c[1], p.x - c[0]) / TAU for p in P_]; U_ = [u + 1 if max(U_) - u > .5 else u for u in U_]; j = len(vs); vs += P_; fs.append([j, j + 1, j + 2]); uv += [(u * max(2, round(r * .9)) * .5, min(.985, max(.015, (p.z - lo) / (hi - lo)))) for u, p in zip(U_, P_)]
        b.free()
    o = mesh(name, vs, fs, uv, mat); t = bmesh.new(); t.from_mesh(o.data); bmesh.ops.remove_doubles(t, verts=t.verts[:], dist=.001); t.to_mesh(o.data); t.free(); o.data.polygons.foreach_set("use_smooth", [True] * len(o.data.polygons)); return o
def tree(size, big):
    ID = "WATERPARK_ENV_TREE_V02_" + size; H, r = (10.5, 1.15) if big else (6.6, .8); t = bmesh.new(); n = 12
    limb(t, [(0, 0, -.4), (0, 0, .5), (.05, 0, 1.6), (.12, .05, H * .55), (0, 0, H + 1)], [r * 1.9, r * 1.45, r * 1.08, r * .85, r * .7], n); A_ = [math.radians(a) for a in ((40, 140, 225, 320) if big else (20, 145, 265))]; q, z0 = (4.9, 11.3) if big else (3.1, 7.4)
    for i, a in enumerate(A_): d = V((math.cos(a), math.sin(a), 0)); limb(t, [V((0, 0, H * .5 + .3 * i)), d * q * .35 + V((0, 0, H * .66 + .3 * i)), d * q * .8 + V((0, 0, z0 - .4))], [r * .6, r * .45, r * .34], 8)
    from_bm(ID + "_TRUNK", t, "Bark"); k = 1.05 if big else .7; balls = [((0, 0, 15.6 * (1 if big else .65)), 5.3 * k)] + [((q * math.cos(a), q * math.sin(a), z0 + (.5, -.2)[i % 2]), 3.7 * k) for i, a in enumerate(A_)] + [((q * .62 * math.cos(a + .75), q * .62 * math.sin(a + .75), z0 + 3.1 * k), 3.3 * k) for a in A_]; crown(ID + "_CROWN", balls, "Leaves", 3, 3)
tree("A", True); tree("B", False)
crown("WATERPARK_ENV_BUSH_V02", [((0, 0, 1.3), 2.1), ((1.5, .5, .9), 1.5), ((-1.4, .7, .9), 1.55), ((.3, -1.5, .8), 1.45), ((-.5, 1.6, .8), 1.3)], "BushLeaves", 2, 5)
for o in MADE:
    if o.name.startswith(("WATERPARK_ENV_TREE", "WATERPARK_ENV_BUSH")): o.location = (0, 0, 60)

# ---- checks, lawn map for Studio, files
bad = [(o.name, tris(o)) for o in MADE if tris(o) > 20000]; print("OVER", bad); print("MESHES", len(MADE), "visible tris", sum(tris(o) for o in MADE if not o.hide_render)); [print("  ", o.name, tris(o)) for o in MADE]
lawns = [(o, TOP) for o in OUT.values()] + [(h[0], h[2]) for h in HO.values()] + [(CLIFF, FALL), (LEDGE, -15)]
gx, gy = np.meshgrid(np.arange(-332, 332, 4) + 2, np.arange(-312, 312, 4) + 2); G = np.c_[gx.ravel(), gy.ravel()].astype(float); lvl = np.full(len(G), -99.); land = np.zeros(len(G), bool); water = np.hypot(G[:, 0] / RX, G[:, 1] / RY) < .972; bank = np.full(len(G), 99.)
for o, z in lawns:
    i = inside(G, o); d = dist(G, o, True); lvl[(i) & (d > 3.2)] = np.maximum(lvl[i & (d > 3.2)], z); lvl[(d <= 3.2) & (lvl < z)] = -99 if z == TOP else -99
    if z == TOP: land |= i & (d > 2.5); bank = np.minimum(bank, np.where(i, 0, d))
rd = np.full(len(G), 99.)
for l, z in LINES: rd = np.where(lvl == z, np.minimum(rd, dist(G, l)), rd)
json.dump(dict(cells=[(int(x), int(y), int(l)) for (x, y), l in zip(G, lvl) if l > -90], water=[(int(x), int(y)) for (x, y), w, l in zip(G, water, land) if w and not l], falls=FALLS, rapids=RAP, plots=PLOTS, roads=[(l[::4] + [l[-1]], z) for l, z in LINES], stairs=[(a, b, w) for a, b, w in STAIRS], RX=RX, RY=RY), open(os.path.join(PROJECT, "06_Roblox_Studio", "expansion_layout.json"), "w"))
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Island_Expansion.blend"))
import export_fbx as X
for o in MADE:
    if o.hide_render: o.data.materials.clear()
for m in bpy.data.materials:                             # Studio adds the pictures itself, so each one is uploaded once
    if m.node_tree: [m.node_tree.nodes.remove(n) for n in list(m.node_tree.nodes) if n.type in ("TEX_IMAGE", "NORMAL_MAP")]
X.write(os.path.join(X.FBX, "Environment", "Island_Expansion", "WP_EXPANSION_LAND.fbx"), [o for o in MADE if "TREE_V02" not in o.name and "BUSH_V02" not in o.name])
X.write(os.path.join(X.FBX, "Environment", "Island_Expansion", "WP_EXPANSION_PLANTS.fbx"), [o for o in MADE if "TREE_V02" in o.name or "BUSH_V02" in o.name])
