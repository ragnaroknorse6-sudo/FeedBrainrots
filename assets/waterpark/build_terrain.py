"""Stage 2: swaps the grey land and water of the block-out for finished terrain. Attractions stay grey."""
import sys, os, math, random, ast, re
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
exec(compile(open(os.path.join(HERE, "build_blockout.py"), encoding="utf8").read().split("\nids = sorted(")[0], "blockout", "exec"))
from wp_terrain import *
rng = random.Random(21); E = "ENVIRONMENT"; W = "WATER_SYSTEM"
# all grey terrain goes; colliders are rebuilt from the smoothed outlines below
for o in list(bpy.data.collections[E].objects) + [o for o in bpy.data.collections[W].objects if "WHEEL" not in o.name]:
    bpy.data.objects.remove(o)
def flat(o): o.data.polygons.foreach_set("use_smooth", [False] * len(o.data.polygons)); return o
rim = lambda x, y: math.hypot(x / RX, y / RY)
OUT = {n: ccw(chaikin(snap(q), 2)) for n, q in LAND.items()}
HO = {n: (ccw(chaikin(snap(q), 1)), a, b) for n, (q, a, b) in HILLS.items()}
CLIFF = ccw(chaikin(snap([(-88, 107), (-100, 132), (-92, 158), (-40, 183), (-12, 158), (-14, 126), (-30, 106)]), 1))
LEDGE = ccw([(RX * k * math.cos(math.radians(a)), RY * k * math.sin(math.radians(a))) for k, rr in ((1.09, range(146, 181, 5)), (.96, range(180, 145, -5))) for a in rr])
PATHS = [([(-27, -36), (-40, -60), (-56, -90), (-88, -132), (-108, -149)], TOP), ([(-56, -90), (-32, -108), (-11, -123)], TOP), ([(-46, -71), (-30, -78), (-17.5, -80)], TOP), ([(-56, -90), (-100, -72), (-146, -62)], TOP),
 ([(-154, -8), (-164, 18), (-178, 60), (-150, 108), (-134, 126)], TOP), ([(-164, 18), (-150, 20), (-137, 24), (-133, 32)], TOP), ([(-164, 18), (-182, 6), (-197, 3)], TOP), ([(-150, 108), (-116, 118), (-100, 102), (-76, 103.5)], TOP), ([(-44, 100.5), (-28, 101), (-15, 109), (-7, 111)], TOP),
 ([(45, 6), (92, 16), (148, 12)], TOP), ([(92, 16), (96, 52)], TOP), ([(96, 64), (104, 90), (112, 120)], HIGH), ([(104, 90), (128, 88)], HIGH), ([(151, 88), (159, 84)], HIGH), ([(112, 118), (96, 122), (92, 130)], HIGH),
 ([(17, -124), (36, -122), (43, -119)], TOP), ([(86, -100), (104, -72), (112, -36)], TOP), ([(104, -72), (107, -86)], TOP)]
STAIRS = [((-134, 126, TOP), (-96, 138, FALL), 9), ((92, 130, HIGH), (74, 154, 26), 8), ((-90, -92, TOP), (-108, -98, 14), 8), ((106, -86, TOP), (124, -88, 13), 8), ((-205, 7, TOP), (-205, 56, -15), 7), ((96, 53, TOP), (96, 65, HIGH), 10)]
def align(a, b, w):
    """Slides a stair along its own line so the top step meets the edge of the hill it climbs."""
    if b[2] < a[2]: return a, b, w
    hill = CLIFF if b[2] == FALL else next(o for o, z0, z1 in HO.values() if z1 == b[2] and inside(np.array([b[:2]]), o)[0])
    d = (V(b) - V(a)); d.z = 0; l = d.length; d /= l
    hit = next(k for k in np.arange(0, l + 12, .25) if inside(np.array([[a[0] + d.x * k, a[1] + d.y * k]]), hill)[0]) + .8
    m = d * (hit - l); return tuple(V(a) + m), tuple(V(b) + m), w
STAIRS = [align(*q) for q in STAIRS]
near_stair = lambda x, y: any(dist(np.array([[x, y]]), [a, b])[0] < w / 2 + 2.6 for a, b, w in STAIRS)
no_stair = lambda x, y: not near_stair(x, y)
s["stairs"], s["paths"] = str([(tuple(map(float, a)), tuple(map(float, b)), w) for a, b, w in STAIRS]), str(PATHS)
CLEAR = [(44.4, 5.7, 8.5), (-26.4, -35.7, 8.5), (-13, -124, 10), (17, -124, 10), (-140, 70, 13), (112, 134, 18), (7, 124, 12), (-4, 122, 9), (162, 14, 17), (140, 88, 13.5), (164, 82, 7), (-157, 46, 8), (-147, 40, 8), (-138, 35, 8), (9.7, 140, 8), (94, 104, 7), (121, 107, 8)]

# ---- land: core, cliff boulders, grass, studs
def collider(name, outline, z0, z1):
    p = Part(); prism(p, outline, z0, z1, "WP_RockDark"); o = p.object(name + "_COL", "COLLISION_MESHES"); o.data.materials.clear(); o.display_type = "WIRE"; o.hide_render = True; return o
def core(name, outline, z0, z1):
    p = Part(); prism(p, outline, z0, z1, "WP_RockDark"); return flat(p.object(name, E))
def studs_for(outline, z, holes, mat, name, margin=2.3):
    xs = [a for a, _ in outline]; ys = [b for _, b in outline]
    X, Y = np.meshgrid(np.arange(math.floor(min(xs) / 4) * 4 + 2, max(xs), STUD_GAP), np.arange(math.floor(min(ys) / 4) * 4 + 2, max(ys), STUD_GAP)); P = np.c_[X.ravel(), Y.ravel()]
    ok = inside(P, outline) & (dist(P, outline, True) > margin)
    for h in holes: ok &= ~inside(P, h) & (dist(P, h, True) > 3.4)
    for line, zz in PATHS:
        if zz == z: ok &= dist(P, line) > 5.6
    for a, b, w in STAIRS: ok &= dist(P, [a, b]) > w / 2 + 1.6
    for x, y, r in CLEAR: ok &= np.hypot(P[:, 0] - x, P[:, 1] - y) > r
    return stud_field(name, [tuple(map(float, v)) for v in P[ok]], z, mat, E)
BASE, TIER = "WATERPARK_ENV_ISLAND_BASE_V01_", "WATERPARK_ENV_CLIFF_TIER_V01_"
upper = [h[0] for n, h in HO.items() if n != "LOOKOUT"] + [CLIFF]
for n, o in OUT.items():
    core(BASE + n + "_CORE", o, BED - 1, TOP - .5); collider(BASE + n, o, BED - 1, TOP)
    p = Part(); wall(p, rng, o, BED - 1, TOP - .9, 8.5, 6)
    for x, y, nx, ny in resample(o, 13):                 # loose rocks at the waterline
        if rim(x, y) < .97 and rng.random() < .5: boulder(p, (x + nx * 3.4, y + ny * 3.4, -1.2), (rng.uniform(3, 5.5), rng.uniform(3, 4.5), rng.uniform(3.5, 5.5)), rng.random() * 3, rng)
    flat(p.object(BASE + n + "_CLIFF", E))
    p = Part(); grass_cap(p, o, TOP, rng); p.object(BASE + n + "_GRASS", E)
    studs_for(o, TOP, upper, "WP_GrassStud", BASE + n)
for n, (o, z0, z1) in HO.items():
    core(TIER + n + "_CORE", o, z0, z1 - .5); collider(TIER + n, o, z0, z1)
    p = Part(); wall(p, rng, o, z0 - .6, z1 - .9, 8, 5, no_stair, rows=2 if z1 - z0 > 12 else 1); flat(p.object(TIER + n + "_CLIFF", E))
    p = Part(); grass_cap(p, o, z1, rng, "WP_GrassHigh"); p.object(TIER + n + "_GRASS", E)
    studs_for(o, z1, [HO["LOOKOUT"][0]] if n == "TERRACE" else [], "WP_GrassStudHigh", TIER + n)
# waterfall cliff keeps its hollow cave
def cave(o):
    p = Part(); B(p, (18, 24, 15), (-60, 108, TOP + 7.5)); B(p, (34, 26, 19), (-58, 132, TOP + 9.5)); cut = p.object("CUT", E)
    m = o.modifiers.new("Cave", "BOOLEAN"); m.object = cut; m.operation = "DIFFERENCE"; m.solver = "EXACT"; m.use_self = True; bpy.context.view_layer.update()
    o.data = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get())); o.modifiers.clear(); bpy.data.objects.remove(cut); return o
c = cave(core(TIER + "FALLS_CORE", CLIFF, TOP - 1, FALL - .5)); c.data.materials.clear(); c.data.materials.append(material("WP_RockDark")); c.data.polygons.foreach_set("material_index", [0] * len(c.data.polygons)); flat(c)
cave(collider(TIER + "FALLS", CLIFF, TOP - 1, FALL)).data.materials.clear()
mouth = lambda x, y: not (y < 112 and -72 < x < -48) and no_stair(x, y)
p = Part(); wall(p, rng, CLIFF, TOP - .6, FALL - .9, 11, 7, mouth, 3)
for x, y, nx, ny in resample(CLIFF, 9):                 # lintel over the cave mouth
    if y < 112 and -72 < x < -48: boulder(p, (x, y, 30), (13, 7, 19), math.atan2(ny, nx) + math.pi / 2, rng)
for sx in (-73, -47): boulder(p, (sx, 107, 11.5), (7, 9, 17), rng.random(), rng)
seen = set()                                             # low rocks beside the cave mouth step back, so the shore path has headroom
for v in list(p.bm.verts):
    if v in seen: continue
    st, rock = [v], []; seen.add(v)
    while st:
        q = st.pop(); rock.append(q); new = [w for w in (e.other_vert(q) for e in q.link_edges) if w not in seen]; seen.update(new); st += new
    y = min(q.co.y for q in rock)
    if y < 105.2 and min(q.co.z for q in rock) < TOP + 5 and max(q.co.x for q in rock) > -82 and min(q.co.x for q in rock) < -30:
        for q in rock: q.co.y += 105.2 - y
flat(p.object(TIER + "FALLS_CLIFF", E))
p = Part(); grass_cap(p, CLIFF, FALL, rng, "WP_GrassHigh"); p.object(TIER + "FALLS_GRASS", E)
POOL = [(-60 + 17 * math.cos(a) * (1 + .08 * math.sin(3 * a)), 146 + 13 * math.sin(a)) for a in [2 * math.pi * i / 28 for i in range(28)]]
CLEAR += [(-60, 146, 20), (-60, 128, 13), (-60, 114, 13)]
studs_for(CLIFF, FALL, [], "WP_GrassStudHigh", TIER + "FALLS")
# lower ledge
core(TIER + "LOWER_LEDGE_CORE", LEDGE, -21, -15.5); collider(TIER + "LOWER_LEDGE", LEDGE, -21, -15)
p = Part(); wall(p, rng, LEDGE, -30, -16, 13, 12); flat(p.object(TIER + "LOWER_LEDGE_CLIFF", E))
p = Part(); grass_cap(p, LEDGE, -15, rng); p.object(TIER + "LOWER_LEDGE_GRASS", E); studs_for(LEDGE, -15, [], "WP_GrassStud", TIER + "LOWER_LEDGE")

FALLS = ((200.3, 40), (269.7, 36), (291, 62), (343.6, 56), (82.6, 26))
def by_fall(a):
    d = math.degrees(math.atan2(RY * math.sin(a), RX * math.cos(a)))
    return any(abs((d - f + 180) % 360 - 180) < math.degrees(w / 2 / 185) + 3 for f, w in FALLS)
# ---- underside: core, big hanging rocks, roots, crystals
ell = lambda k: [(RX * k * math.cos(2 * math.pi * i / 72), RY * k * math.sin(2 * math.pi * i / 72)) for i in range(72)]
p = Part(); p.lathe([(0, BED - .2), (.985, BED - .2), (.95, -24), (.80, -46), (.60, -68), (.40, -88), (.18, -108), (0, -118)], "WP_RockDark", Matrix.Diagonal((RX, RY, 1, 1)), 40); flat(p.object(BASE + "UNDERSIDE_CORE", E))
ROWS = [(.965, -17, 25, 28), (.88, -37, 27, 32), (.73, -57, 28, 34), (.55, -77, 28, 34), (.35, -96, 26, 34), (.14, -112, 24, 34)]
for i, (k, z, w, h) in enumerate(ROWS, 1):
    p = Part()
    for x, y, nx, ny in resample(ell(k), w * .8):
        hh = h * rng.uniform(.85, 1.15); boulder(p, (x + nx * rng.uniform(-3, 2), y + ny * rng.uniform(-3, 2), min(z + rng.uniform(-4, 3), -4 - hh / 2)), (w * rng.uniform(.95, 1.3), w * .75, hh), math.atan2(ny, nx) + math.pi / 2, rng, taper=1.25)
    flat(p.object(f"{BASE}UNDERSIDE_ROCKS_{i:02d}", E))
p = Part()
for i in range(26):
    a = 2 * math.pi * (i + rng.random() * .6) / 26
    if by_fall(a): continue
    k = rng.choice((.93, .8, .66)); q = V((RX * k * math.cos(a), RY * k * math.sin(a), {.93: -34, .8: -54, .66: -72}[k])); r = 1.5
    d = V((math.cos(a), math.sin(a), 0)); q += d * 6
    for s_ in range(5):
        e = q + V((rng.uniform(-3, 3), rng.uniform(-3, 3), -rng.uniform(5, 8))) + d * (1.5 - s_); v = e - q
        p.lathe([(r, 0), (r * .72, v.length)], "WP_Root", T(q) @ v.to_track_quat("Z", "Y").to_matrix().to_4x4(), 6); q = e; r *= .72
p.object(BASE + "ROOTS", E)
p = Part()
for i in range(22):
    a = 2 * math.pi * (i + rng.random() * .5) / 22
    if by_fall(a): continue
    k, z = rng.choice(((1.03, -22), (.95, -42), (.80, -62), (.62, -82))); d = V((RX * math.cos(a), RY * math.sin(a), 0)).normalized()
    crystal(p, (RX * k * math.cos(a), RY * k * math.sin(a), z), rng.uniform(9, 14), rng.uniform(1.8, 2.6), rng.uniform(1.9, 2.4), math.atan2(d.y, d.x), rng.choice(("WP_CrystalCyan", "WP_CrystalGold")))
flat(p.object(BASE + "CRYSTALS", E))

# ---- paths and stairs
p = Part(); q = Part()
for line, z in PATHS: l = chaikin(line, 2, False); ribbon(p, l, 9, z + .06 + .004 * PATHS.index((line, z)), "WP_Dirt", rng); path_stones(q, l, 9, z + .06, rng)
p.lathe([(0, .09), (13, .09)], "WP_Dirt", T((140, 88, HIGH)), 28)
p.object("WATERPARK_ENV_PATH_STONE_V01_DIRT", E); q.object("WATERPARK_ENV_PATH_STONE_V01_STONES", E)
p = Part()
for a, b, w in STAIRS:
    a, b = V(a), V(b)
    if a.z > b.z: a, b = b, a
    n = math.ceil((b.z - a.z) / 1.5); run = V((b.x - a.x, b.y - a.y, 0)); yaw = math.atan2(run.y, run.x); step = run.length / n
    for i in range(n):
        z = a.z + (b.z - a.z) * (i + 1) / n; m = a + run * ((i + .5) / n); th = min(z - a.z + .4, 4.5) if a.z > 0 else 3.4
        p.box((step + .35, w, th), "WP_PathStone" if i % 2 else "WP_RockLight", T((m.x, m.y, z - th / 2)) @ Matrix.Rotation(yaw, 4, "Z"), .2)
        for sg in (-1, 1): p.stud("WP_RockLight", T((m.x, m.y, z)) @ Matrix.Rotation(yaw, 4, "Z") @ T((0, sg * (w / 2 - .9), 0)), .5, .3, 8)
p.box((10, 9, 5), "WP_RockLight", T((-203.5, 2.6, TOP - 2.45)), .4)      # landing above the ledge stairs
p.object("WATERPARK_ENV_PATH_STONE_V01_STAIRS", E)
p = Part()                                              # smooth ramps to walk on
for a, b, w in STAIRS:
    a, b = sorted((V(a), V(b)), key=lambda v: v.z); run = V((b.x - a.x, b.y - a.y, 0)); k = run / math.ceil((b.z - a.z) / 1.5) / 2; u = V((-run.y, run.x, 0)).normalized() * w / 2; th = 4.4 if a.z > 0 else 3.4
    for lo, hi in ((a - k, b - k), (b - k, b)):              # the slope meets the middle of every tread, then the last tread is flat
        t = bmesh.new(); A = [t.verts.new(q) for q in (lo - u, lo + u, hi + u, hi - u)]; C = [t.verts.new(v.co - V((0, 0, th))) for v in A]
        t.faces.new(A); t.faces.new(C[::-1]); [t.faces.new((A[c], C[c], C[(c + 1) % 4], A[(c + 1) % 4])) for c in range(4)]; bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, "WP_Rock", Matrix(), 0)
p.box((10, 9, 4), "WP_Rock", T((-203.5, 2.6, TOP - 2)), 0)
o = p.object("WATERPARK_ENV_PATH_STONE_V01_STAIRS_COL", "COLLISION_MESHES"); o.data.materials.clear(); o.display_type = "WIRE"; o.hide_render = True
p = Part()
for (x, y, z) in [(26, -172, TOP), (-36, 90, 0), (47, 60, 0), (160, -106, TOP), (-168, -78, TOP), (-190, -28, TOP), (176, 56, TOP), (-70, -168, TOP), (120, -124, TOP), (-4, 178, TOP), (-100, -160, TOP), (-90, 96, 0)]:
    for k in range(3): boulder(p, (x + k * 3 * math.cos(k * 2.4), y + k * 3 * math.sin(k * 2.4), z + 1.6 - k * .5), (7 - k * 1.6, 6 - k * 1.3, 6.5 - k * 1.8), rng.random() * 3, rng)
flat(p.object("WATERPARK_ENV_ROCK_V01_CLUSTERS", E))

# ---- water
p = Part(); t = bmesh.new(); vs = [t.verts.new((x, y, 0)) for x, y in ell(.992)]; t.faces.new(vs); bmesh.ops.triangulate(t, faces=t.faces[:]); p._add(t, "WP_Water", Matrix(), 0)
o = p.object("WATERPARK_WATER_RIVER_SURFACE_V01", W); [setattr(l, "uv", l.uv * (UV_STUDS / 48)) for l in o.data.uv_layers[0].data]
p = Part(); p.lathe([(0, BED + .1), (.99, BED + .1)], "WP_RiverBed", Matrix.Diagonal((RX, RY, 1, 1)), 48); p.object("WATERPARK_WATER_RIVER_SURFACE_V01_BED", W)
p = Part()                                              # foam line where water meets the banks
for o_ in OUT.values():
    r = resample(o_, 3); n = len(r)
    for i in range(n):
        a, b = r[i], r[(i + 1) % n]
        if rim(*a[:2]) > .965 or rim(*b[:2]) > .965: continue
        w1, w2 = (4.6 + 1.1 * math.sin(i * 1.3), 4.6 + 1.1 * math.sin((i + 1) % n * 1.3)); t = bmesh.new()
        t.faces.new([t.verts.new((a[0] + a[2] * 1, a[1] + a[3] * 1, .07)), t.verts.new((a[0] + a[2] * w1, a[1] + a[3] * w1, .07)), t.verts.new((b[0] + b[2] * w2, b[1] + b[3] * w2, .07)), t.verts.new((b[0] + b[2] * 1, b[1] + b[3] * 1, .07))]); p._add(t, "WP_Foam", Matrix(), 0)
p.object("WATERPARK_WATER_RIVER_SURFACE_V01_SHORE_FOAM", W)
# main waterfall: clifftop pool, stream, drop, splash
FW = "WATERPARK_ENV_WATERFALL_MODULE_V01"
p = Part(); t = bmesh.new(); t.faces.new([t.verts.new((x, y, FALL + .3)) for x, y in POOL]); bmesh.ops.triangulate(t, faces=t.faces[:]); p._add(t, "WP_Water", Matrix(), 0)
fall_sheet(p, [(-32, FALL + .32), (-4, FALL + .32), (0, FALL - .4), (2.4, FALL - 4), (3.6, FALL - 11), (4.2, 18), (4.5, -.3)], 18, T((-60, 102, 0)) @ Matrix.Rotation(math.pi, 4, "Z"), "WP_Fall", 1.0, 14); o = p.object(FW + "_WATER", W)
p = Part()
for x, y, nx, ny in resample(ccw(POOL), 5): 
    if not (y < 140 and abs(x + 60) < 11): boulder(p, (x + nx, y + ny, FALL + .5), (5.5, 4, 3.4), math.atan2(ny, nx) + 1.57, rng)
for y in range(108, 136, 6):
    for sx in (-1, 1): boulder(p, (-60 + sx * 10.6, y, FALL + .5), (4, 5.5, 3.2), rng.uniform(-.2, .2), rng)
flat(p.object(FW + "_ROCKS", W))
p = Part(); [foam_clump(p, (-60 + x, 95.5 + rng.uniform(-2, 1), .2), 3.4, rng, 5) for x in range(-10, 11, 4)]; p.object(FW + "_SPLASH", W); spray(FW, W, (-60, 96.6, .2), 18, random.Random(9))
# edge falls
for i, (deg, w) in enumerate(FALLS, 1):
    a = math.radians(deg); d = V((math.cos(a), math.sin(a), 0)); k = math.atan2(d.y / RY, d.x / RX); e = V((RX * math.cos(k), RY * math.sin(k), 0))
    nrm = V((math.cos(k) / RX, math.sin(k) / RY, 0)).normalized(); fr = Matrix((V((-nrm.y, nrm.x, 0)), nrm, V((0, 0, 1)))).transposed().to_4x4(); fr = T(e) @ fr @ Matrix.Diagonal((-1, 1, 1, 1)); sag = w * w / (8 * 193)
    p = Part(); cols = round(w / 2.2)
    fall_sheet(p, [(-9 - sag, .1), (-2, .1), (2.5, -.6), (6, -4), (8, -12), (9.2, -34)], w, fr, "WP_Fall", 1.1, cols)
    fall_sheet(p, [(9.2, -34), (9.8, -60), (10, -92)], w, fr, "WP_FallFade", 1.1, cols, v01=True, wavy0=True)
    for c in range(int(w / 5)): foam_clump(p, fr @ V((w * ((c + .5) / int(w / 5) - .5), -1 - sag * .5, 0)), 1.8, rng, 3, .3)
    o = p.object(f"WATERPARK_WATER_EDGE_FALL_V01.{i:03d}", W)
# rapids before the lips
for i, (x, y, yaw, w) in enumerate(((2, -158, -90, 20), (66, -150, -68, 34), (160, -44, -20, 26), (-164, -50, 205, 22)), 1):
    p = Part(); m = T((x, y, 0)) @ Matrix.Rotation(math.radians(yaw - 90), 4, "Z")
    for r in range(4):
        pts = [((c / 8 - .5) * w * .8, r * 5 - 8 + 2.2 * abs(c / 4 - 1) + rng.uniform(-.4, .4)) for c in range(9)]
        for a_, b_ in zip(pts, pts[1:]): p.beam(m @ V((*a_, .12)), m @ V((*b_, .12)), .55, 1.3 * rng.uniform(.7, 1.2), "WP_Foam", up=(m.to_3x3() @ V((0, 1, 0))), bevel=0)
    for k in range(5): c_ = m @ V((rng.uniform(-.4, .4) * w, rng.uniform(-9, 8), 0)); boulder(p, c_ + V((0, 0, .2)), (4.4, 3.8, 4.4), rng.random() * 3, rng); foam_clump(p, c_ + V((0, 0, .05)), 2.6, rng, 4, .15)
    p.object(f"WATERPARK_WATER_RAPIDS_V01.{i:03d}", W)

for o in s.objects:                                      # figures: move the one that stood in the stream
    if o.name.startswith("REF_PLAYER") and abs(o.location.x + 60) < 1 and o.location.z > 30: o.location = (-34, 150, FALL)
# ---- finished assets replace their grey stand-ins: file -> location, turn
from place_assets import place
place()
# ---- collision and hidden faces
def solid(name, src):
    """Adds the convex boulders of src to a collider, so rocks stop a player where they are seen."""
    c = bpy.data.objects.get(name + "_COL")
    if c is None: c = bpy.data.objects.new(name + "_COL", bpy.data.meshes.new(name + "_COL")); bpy.data.collections["COLLISION_MESHES"].objects.link(c); c.display_type = "WIRE"; c.hide_render = True
    b = bmesh.new(); b.from_mesh(c.data); b.from_mesh(src.data); b.to_mesh(c.data); b.free(); c.data.materials.clear()
G = lambda n: bpy.data.objects[n]
for n in OUT: solid(BASE + n, G(BASE + n + "_CLIFF"))
for n in [*HO, "FALLS", "LOWER_LEDGE"]: solid(TIER + n, G(TIER + n + "_CLIFF"))
solid("WATERPARK_ENV_ROCK_V01_CLUSTERS", G("WATERPARK_ENV_ROCK_V01_CLUSTERS")); solid(FW + "_ROCKS", G(FW + "_ROCKS"))
collider(BASE + "RIVER_BED", ell(.995), BED - 2, BED + .1)                # floor of the lake and rivers
from optimise_assets import trim
bpy.context.view_layer.update(); land = [o for o in bpy.data.objects if o.type == "MESH" and re.search("CORE$|_CLIFF$|_GRASS$|_DIRT$|UNDERSIDE_ROCKS", o.name) and o.name.startswith(("WATERPARK_ENV_ISLAND", "WATERPARK_ENV_CLIFF", "WATERPARK_ENV_PATH"))]
for o in [o for o in land if o.name.endswith("_CLIFF") or "UNDERSIDE_ROCKS" in o.name] + [G("WATERPARK_ENV_PATH_STONE_V01_STONES"), G("WATERPARK_ENV_PATH_STONE_V01_STAIRS"), G("WATERPARK_ENV_ROCK_V01_CLUSTERS"), G(FW + "_ROCKS")]:
    box = lambda q: ([min((q.matrix_world @ V(c))[i] for c in q.bound_box) for i in range(3)], [max((q.matrix_world @ V(c))[i] for c in q.bound_box) for i in range(3)])
    lo, hi = box(o); near = [q for q in land if q is not o and all(a - 3 <= d and c - 3 <= b for a, b, c, d in zip(lo, hi, *box(q)))]
    n0, n1 = trim(o.data, 4, [(q.data, o.matrix_world.inverted() @ q.matrix_world) for q in near]); print("TRIM", o.name[10:], n0, "->", n1)
s["trimmed"] = 1
s.frame_start, s.frame_end = 1, LOOP
big = [(o.name, tris(o)) for o in s.objects if o.type == "MESH" and o.name.startswith(("WATERPARK_ENV", "WATERPARK_WATER")) and tris(o) > 20000]
tot = sum(tris(o) for c_ in (E, W) for o in bpy.data.collections[c_].objects if o.type == "MESH" and "WHEEL" not in o.name)
print("TERRAIN tris", tot, "objects", len(bpy.data.collections[E].objects), "over limit", big)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Master_Island.blend"))

# the terrain on its own, for the ISLAND_BASE sheet
for o in list(s.objects):
    if not o.name.startswith(("WATERPARK_ENV_ISLAND_BASE", "WATERPARK_ENV_CLIFF_TIER", "WATERPARK_ENV_PATH_STONE", "WATERPARK_ENV_ROCK", "WATERPARK_ENV_WATERFALL", "WATERPARK_WATER_RIVER", "WATERPARK_WATER_EDGE", "WATERPARK_WATER_RAPIDS")): bpy.data.objects.remove(o)
import json
s["labels"] = json.dumps({"Studded grass": (-60, -120, TOP), "Main waterfall": (-60, 97, 22), "River": (20, -70, 0), "Edge waterfall": (66, -178, -20), "Cliff rock": (-120, -152, -8), "Lookout hill": (62, 145, 20), "Hanging rocks": (-60, -120, -70), "Stone path": (-72, -110, TOP)})
s["closeups"] = json.dumps({"Studded grass and path": ((-56, -90, TOP), (-.3, -1, .8), 46), "Cliff and grass lip": ((-60, -178, -4), (-.3, -1, .25), 60), "Main waterfall": ((-60, 98, 20), (-.4, -1, .35), 75), "Rapids and edge fall": ((66, -160, -4), (.1, -1, .6), 95), "Underside crystals and roots": ((-40, -150, -45), (-.2, -1, -.25), 110), "Stairs to the clifftop": ((-116, 132, 22), (-.6, 1, .5), 75)})
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", "WATERPARK_ENV_ISLAND_BASE_V01.blend"))
