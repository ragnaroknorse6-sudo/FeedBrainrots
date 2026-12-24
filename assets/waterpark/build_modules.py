"""Stage 2 reusable pieces. blender -b --python build_modules.py  -> one .blend per asset. Tiles sit on the 4-stud grid."""
import sys, os, math, random, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wp_terrain import *
import wp_lib
V, T = Vector, Matrix.Translation; E, W = "ENVIRONMENT", "WATER_SYSTEM"
BROWN = ("WP_RockBrown", "WP_RockBrown", "WP_RockBrownDark")
sq = lambda x, y, cx=0, cy=0: [(cx - x, cy - y), (cx + x, cy - y), (cx + x, cy + y), (cx - x, cy + y)]
def flat(o): o.data.polygons.foreach_set("use_smooth", [False] * len(o.data.polygons)); return o
def clamp(p, x0, x1, y0, y1, z0=-1e9):
    """Trims a piece to its footprint so neighbours meet cleanly."""
    for v in p.bm.verts: v.co = (min(max(v.co.x, x0), x1), min(max(v.co.y, y0), y1), max(v.co.z, z0))
    bmesh.ops.dissolve_degenerate(p.bm, dist=.001, edges=p.bm.edges[:])
def put(p, name, coll=E, loc=(0, 0, 0)): return p.object(name, coll, None, loc)
def col(boxes, name, loc=(0, 0, 0)):
    p = Part(); [p.box(sz, "WP_Rock", T(c), 0) for sz, c in boxes]; o = p.object(name + "_COL", "COLLISION_MESHES", None, loc); o.data.materials.clear(); o.display_type = "WIRE"; o.hide_render = True
def studs(p, x0, x1, y0, y1, z, mat="WP_GrassStud", skip=lambda x, y: False):
    for x in np.arange(x0 + 2, x1, 4):
        for y in np.arange(y0 + 2, y1, 4):
            if not skip(x, y): p.stud(mat, T((x, y, z)), G_STUD_R, G_STUD_H, 8)
def slab(p, poly, z0, z1, mat):
    t = bmesh.new(); a = [t.verts.new((x, y, z0)) for x, y in poly]; b = [t.verts.new((x, y, z1)) for x, y in poly]; n = len(poly)
    t.faces.new(a[::-1]); t.faces.new(b); [t.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i])) for i in range(n)]
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, Matrix(), 0)
def bricks(p, rng, x0, x1, y0, y1, z0, z1, wide, rows, mats=("WP_Rock", "WP_RockLight", "WP_RockDark"), sides="SNWE"):
    """Chunky rock faces around a box."""
    h = (z1 - z0) / rows
    for r in range(rows):
        for side in sides:
            a, b = (x0, x1) if side in "SN" else (y0, y1); n = max(1, round((b - a) / wide)); st = (b - a) / n
            for i in range(n + r % 2):
                c = a + st * (i + .5 - .5 * (r % 2)); c = min(max(c, a + st * .3), b - st * .3); z = z0 + h * (r + .5)
                q = dict(S=(c, y0 + 2.7, z), N=(c, y1 - 2.7, z), W=(x0 + 2.7, c, z), E=(x1 - 2.7, c, z))[side]
                boulder(p, q, (st * rng.uniform(1.12, 1.35), 5.5 * rng.uniform(.95, 1.15), h * rng.uniform(1.12, 1.3)), 0 if side in "SN" else math.pi / 2, rng, mats, .93)


def tile(ID, path):
    rng = random.Random(4); H = 24; R = 24
    p = Part(); slab(p, sq(21, 21), 1, H - .5, "WP_RockBrownDark"); bricks(p, rng, -24, 24, -24, 24, 0, H - 1.5, 13, 3, BROWN)
    for x, y in ((-1, -1), (1, -1), (-1, 1), (1, 1)): p.box((12, 12, 1.6), "WP_RockBrown", T((x * 17, y * 17, .8)), .5)
    clamp(p, -23.6, 23.6, -23.6, 23.6, 0); flat(put(p, ID + "_ROCK"))
    p = Part(); grass_cap(p, sq(24, 24), H, rng, out=0, thick=.6, drop=(1.6, 3.8)); put(p, ID + "_GRASS")
    on = lambda x, y: path and abs(math.hypot(x - 24, y + 24) - R) < 6.2
    p = Part(); studs(p, -24, 24, -24, 24, H, skip=on); put(p, ID + "_STUDS")
    if path:
        line = [(24 + R * math.cos(a), -24 + R * math.sin(a)) for a in np.linspace(math.pi, math.pi / 2, 14)]
        p = Part(); ribbon(p, line, 9, H + .06, "WP_Dirt"); clamp(p, -24, 24, -24, 24); put(p, ID + "_DIRT")
        p = Part(); path_stones(p, line, 9, H + .06, rng); clamp(p, -23.9, 23.9, -23.9, 23.9); put(p, ID + "_STONES")
    col([((48, 48, H), (0, 0, H / 2))], ID)
    lab = {"Grass edge": (-12, -24, H - 1), "Terrain stud": (-18, -18, H + .5), "Rock side": (-10, -23.6, 10), "Base": (23, -20, 1)}
    cu = {"Studs and grass edge": ((-16, -23, H), (-.4, -1, .6), 18), "Rock side": ((0, -23, 11), (-.3, -1, .15), 26)}
    if path:                                                 # creepers over two edges, as in the picture
        import build_nature as bn
        bn.SZ = bn.so.SZ = E
        for i, (x, y, a, k) in enumerate(((-15, -24.3, 0, 1.35), (24.3, 14, math.pi / 2, 1.2), (-24.3, 6, -math.pi / 2, 1.0))): bn.vine(None, (x, y, H), a, k).name = f"{ID}_VINE_{i + 1}"
        lab["Hanging vine"] = (-15, -25.4, H - 6)
    if path: lab["Path stone"] = (5, -8, H + .3); cu["Curved path"] = ((6, -8, H), (-.5, -1, 1), 32)
    return lab, cu, [ID + "_GRASS", ID + "_ROCK"] + ([ID + "_STONES"] if path else [ID + "_STUDS"])


def path_stone(ID):
    rng = random.Random(8)
    for n, line, x in (("STRAIGHT", [(0, -12), (0, 12)], -18), ("CURVE", [(12 - 24 + 24 * math.cos(a), -12 + 24 * math.sin(a)) for a in np.linspace(0, math.pi / 2, 14)], 12)):
        p = Part(); slab_ = p; ribbon(p, line, 9, .06, "WP_Dirt"); path_stones(p, line, 9, .06, rng); clamp(p, -60, 60, -12, 60) if n == "CURVE" else clamp(p, -6, 6, -12, 12); put(p, f"{ID}_{n}", E, (x, 0, 0))
    return {"Straight piece": (-18, -8, .4), "Curved piece": (22, 0, .4)}, {"Path stones": ((-18, -4, 0), (-.4, -1, .8), 16)}, [ID + "_STRAIGHT", ID + "_CURVE"]


def rocks(ID):
    rng = random.Random(12); shapes = {"A_BOULDER": [((0, 0, 3.4), (8.5, 7.5, 7.5))], "B_TALL": [((0, 0, 6), (7, 6, 13)), ((3.6, -1.5, 2.5), (5, 5, 5.6))],
        "C_FLAT": [((0, 0, 1.6), (11, 8.5, 3.8)), ((-1, .5, 3.4), (7, 5.5, 2.6))], "D_CLUSTER": [((-1.5, 1, 4), (7.5, 7, 9)), ((4, -.5, 2.6), (6, 5.5, 5.8)), ((-4.5, -3, 1.6), (4.8, 4.4, 3.8)), ((1, -4, 1.2), (3.8, 3.4, 2.8))]}
    names = []
    for i, (n, L) in enumerate(shapes.items()):
        p = Part(); [boulder(p, c, sz, rng.uniform(-.5, .5), rng) for c, sz in L]; clamp(p, -50, 50, -50, 50, 0); x = -22.5 + 15 * i; flat(put(p, f"{ID}_{n}", E, (x, 0, 0))); names.append(f"{ID}_{n}")
        col([((sz[0] * .85, sz[1] * .85, sz[2] * .9), c) for c, sz in L[:2]], f"{ID}_{n}", (x, 0, 0))
    return {"A boulder": (-22.5, -3, 5), "B tall": (-7.5, -2.5, 11), "C flat": (7.5, -3, 2.5), "D cluster": (21, -2, 7)}, {"Rock surface": ((-22.5, 0, 4), (-.4, -1, .5), 11), "Cluster": ((22, 0, 4), (-.4, -1, .5), 16)}, names


def cliffs(ID):
    names = []
    for i, (n, poly, h, rows, x) in enumerate((("STRAIGHT", None, 12, 1, -46), ("CORNER", None, 12, 1, 0), ("TALL", None, 24, 2, 46))):
        rng = random.Random(30 + i); y0, y1 = (-8, 8) if n != "CORNER" else (-16, 16)
        p = Part(); slab(p, sq(15, y1 - 2.6), .2, h - .5, "WP_RockDark"); bricks(p, rng, -16, 16, y0, y1, 0, h - 1.2, 10, rows, sides="SN" if n != "CORNER" else "SNWE")
        g = Part(); grass_cap(g, sq(16, y1), h, rng, "WP_GrassHigh", out=0, thick=.6, drop=(1.4, 3))
        clamp(p, -15.7, 15.7, y0 + .3, y1 - .3, 0); flat(put(p, f"{ID}_{n}_ROCK", E, (x, 0, 0)))
        studs(g, -16, 16, y0, y1, h, "WP_GrassStudHigh"); put(g, f"{ID}_{n}_TOP", E, (x, 0, 0)); names.append(f"{ID}_{n}_ROCK"); col([((32, y1 - y0, h), (0, 0, h / 2))], f"{ID}_{n}", (x, 0, 0))
    return {"Straight, 12 high": (-46, -8, 6), "Corner block": (0, -16, 6), "Tall, 24 high": (46, -8, 14), "Grass top": (-54, 0, 12.4)}, {"Grass lip and rock": ((-46, -8, 8), (-.4, -1, .5), 22), "Tall rows": ((46, -8, 12), (-.4, -1, .2), 30)}, names


def waterfall(ID):
    rng = random.Random(17); H = 36; PZ = 6            # cliff at the back (y > 0), pool in front
    p = Part(); slab(p, sq(21, 9.4, 0, 12.4), 2, H - 3, "WP_RockDark")
    for sx in (-1, 1): slab(p, sq(5.5, 11, sx * 16.5, 12.5), H - 4, H - .5, "WP_RockDark")
    bricks(p, rng, -24, 24, 0, 24, 2, H - 4, 12, 3)
    for sx in (-1, 1):
        for y in (3, 11, 20): boulder(p, (sx * 12.3, y, H - 1.6), (5, 8.5, 5.5), rng.uniform(-.15, .15), rng)
        for x, y, w, d in ((21, .8, 7, 4), (22, 12, 4, 12), (22, 20, 4, 8), (18, 22.4, 11, 4)): boulder(p, (sx * x, y, H - 2.8), (w, d, 5), 0, rng)
    clamp(p, -23.7, 23.7, .2, 23.7, 2); flat(put(p, ID + "_CLIFF"))
    p = Part(); slab(p, sq(22.5, 12, 0, -11), 2, 3, "WP_RiverBed")
    for x in np.arange(-20.5, 21, 8.2): boulder(p, (x, -21.6, 5), (9.4, 4.6, 6.6), 0, rng)
    for sx in (-1, 1):
        for y in (-17, -9, -2): boulder(p, (sx * 21.6, y, 5.2), (4.6, 9.4, 7), 0, rng)
    for x, y in ((-12, -6), (13, -10), (9, -4)): boulder(p, (x, y, PZ - .4), (4.6, 4, 4.4), rng.random(), rng)
    clamp(p, -23.7, 23.7, -23.7, 2, 2); flat(put(p, ID + "_POOL_ROCKS"))
    p = Part()                                          # grass pads
    for sx in (-1, 1): grass_cap(p, ccw(sq(4.9, 12, sx * 19.1, 12)), H, rng, "WP_GrassHigh", out=0, thick=.6, drop=(1.2, 2.8)); studs(p, *((14.2, 24) if sx > 0 else (-24, -14.2)), 0, 24, H, "WP_GrassStudHigh")
    put(p, ID + "_GRASS")
    p = Part(); fall_sheet(p, [(-23.5, H - 1.2), (-3, H - 1.2), (1, H - 1.9), (3.4, H - 5), (4.6, H - 12), (5.2, 18), (5.5, PZ - .3)], 20, T((0, 1.5, 0)) @ Matrix.Rotation(math.pi, 4, "Z"), "WP_Fall", .9, 14); put(p, ID + "_WATER_FALL", W)
    p = Part(); slab(p, sq(21.5, 11.5, 0, -10.5), PZ - .2, PZ, "WP_Water"); o = put(p, ID + "_WATER_POOL", W)
    for l in o.data.uv_layers[0].data: l.uv = l.uv * (UV_STUDS / 48)
    p = Part(); [foam_clump(p, (x, -5 + rng.uniform(-1.2, .6), PZ), 2.7, rng, 5) for x in np.arange(-9, 10, 3.6)]; put(p, ID + "_SPLASH", W); spray(ID, W, (0, -5.2, PZ), 20, random.Random(9))
    p = Part()                                          # timber frame with steel plates, as drawn under the block
    for y in (-22, 0, 22): p.box((47, 2.6, 2), "WP_WoodDark", T((0, y, 1)))
    for x in (-22, 0, 22): p.box((2.6, 47, 1.8), "WP_Wood", T((x, 0, 1.05)))
    for x in (-10, 10):
        p.box((5, 1, 3.6), "WP_Steel", T((x, -23.4, 1.8))); p.box((5, 5, .5), "WP_Steel", T((x, -20, -.1)))
        for k in (-1.3, 1.3):
            for z in (.9, 2.7): p.stud("WP_Steel", T((x + k, -23.9, z)) @ Matrix.Rotation(math.pi / 2, 4, "X"), .42, .3, 8)
    put(p, ID + "_FRAME")
    col([((48, 24, H - 4), (0, 12, (H - 4) / 2)), ((13, 24, 4), (-17.5, 12, H - 2)), ((13, 24, 4), (17.5, 12, H - 2)), ((48, 24, 3), (0, -12, 1.5)), ((48, 4, 5.5), (0, -22, 5.6)), ((4, 20, 5.5), (-22, -10, 5.6)), ((4, 20, 5.5), (22, -10, 5.6))], ID)
    return {"Falling water": (-4, -3.5, 22), "Grass top": (-19, 6, H + .4), "Splash foam": (6, -6, PZ + 1), "Pool": (-12, -14, PZ), "Pool rim": (12, -23, 6), "Cliff rock": (-18, 0, 16), "Timber frame": (-22, -23.5, 1)}, {
        "Water lip": ((0, 0, H - 2), (-.5, -1, .5), 28), "Splash and pool": ((0, -9, PZ), (-.4, -1, .7), 34), "Frame and steel plate": ((10, -23.5, 2.4), (-.3, -1, .1), 13), "Moving part: water": ((0, -3, 20), (-.2, -1, .15), 34)}, [ID + "_WATER_FALL", ID + "_CLIFF", ID + "_FRAME", ID + "_POOL_ROCKS"]


def river(ID):
    p = Part(); slab(p, sq(24, 24), -.6, 0, "WP_Water"); o = put(p, ID, W)
    for l in o.data.uv_layers[0].data: l.uv = l.uv * (UV_STUDS / 48)
    return {"Water tile, 48 x 48": (-10, -10, 0)}, {"Surface pattern": ((0, 0, 0), (-.4, -1, 1.2), 30)}, []


def rapids(ID):
    rng = random.Random(5); p = Part(); slab(p, sq(16, 14), -.6, 0, "WP_Water"); o = put(p, ID + "_WATER", W)
    for l in o.data.uv_layers[0].data: l.uv = l.uv * (UV_STUDS / 48)
    p = Part()
    for r in range(4):
        pts = [((c / 8 - .5) * 27, 9 - r * 6 - 2.2 * abs(c / 4 - 1) + rng.uniform(-.4, .4)) for c in range(9)]
        for a, b in zip(pts, pts[1:]): p.beam((*a, .12), (*b, .12), .55, 1.3 * rng.uniform(.7, 1.2), "WP_Foam", bevel=0)
    spots = [(-10, 6), (6, 8), (0, 0), (11, -4), (-7, -7)]
    [foam_clump(p, (x, y, .05), 3, rng, 5, .15) for x, y in spots]; put(p, ID + "_FOAM", W)
    p = Part(); [boulder(p, (x, y, .3), (4.6, 4, 4.8), rng.random() * 3, rng) for x, y in spots]; flat(put(p, ID + "_ROCKS", W)); col([((3.8, 3.4, 4.4), (x, y, .3)) for x, y in spots], ID)
    return {"Foam wave": (-3, -10, .3), "River rock": (11, -4, 2), "Water": (-14, -12, 0)}, {"Rock and foam": ((0, 0, 0), (-.4, -1, .7), 15)}, [ID + "_ROCKS", ID + "_FOAM"]


def edge(ID):
    rng = random.Random(6); fr = Matrix.Rotation(math.pi, 4, "Z"); p = Part()
    fall_sheet(p, [(-9, .1), (-2, .1), (2.5, -.6), (6, -4), (8, -12), (9.2, -34)], 32, fr, "WP_Fall", 1.1, 14); put(p, ID + "_UPPER", W)
    p = Part(); fall_sheet(p, [(9.2, -34), (9.8, -60), (10, -92)], 32, fr, "WP_FallFade", 1.1, 14, v01=True, wavy0=True); put(p, ID + "_FADE", W)
    p = Part(); [foam_clump(p, (x, 1, .1), 1.8, rng, 3, .3) for x in np.arange(-13, 14, 5)]; put(p, ID + "_FOAM", W)
    return {"Lip foam": (-8, 1, .4), "Upper fall": (0, -9, -20), "Fades into sky": (0, -10, -70)}, {"Lip": ((0, -2, -2), (-.4, -1, .5), 30), "Fade": ((0, -10, -65), (-.3, -1, .1), 50)}, [ID + "_UPPER", ID + "_FADE"]


ALL = {"WATERPARK_ENV_PATH_GRASS_V01": lambda i: tile(i, True), "WATERPARK_ENV_GRASS_TILE_V01": lambda i: tile(i, False), "WATERPARK_ENV_PATH_STONE_V01": path_stone, "WATERPARK_ENV_ROCK_V01": rocks, "WATERPARK_ENV_CLIFF_TIER_V01": cliffs,
       "WATERPARK_ENV_WATERFALL_MODULE_V01": waterfall, "WATERPARK_WATER_RIVER_SURFACE_V01": river, "WATERPARK_WATER_RAPIDS_V01": rapids, "WATERPARK_WATER_EDGE_FALL_V01": edge}
want = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
for ID, f in ALL.items():
    if want and ID not in want: continue
    new_scene(); s = bpy.context.scene; lab, cu, det = f(ID); s = bpy.context.scene
    s["labels"], s["closeups"], s["detached"] = json.dumps(lab), json.dumps(cu), json.dumps(det); s.frame_start, s.frame_end = 1, LOOP
    m = [o for o in s.objects if o.type == "MESH"]; bpy.context.view_layer.update(); assert all(o.data.uv_layers for o in m) and all(o.name.startswith(ID) for o in m)
    print("MODULE", ID, "tris", sum(tris(o) for o in m if not o.hide_render), "parts", sum(not o.hide_render for o in m))
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", ID + ".blend"))
