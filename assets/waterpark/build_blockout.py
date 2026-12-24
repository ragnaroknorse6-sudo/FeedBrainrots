"""Stage 1 grey block-out of the whole island. Every block carries its permanent asset ID."""
import sys, os, math, random, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wp_lib import *
import wp_lib
for n, c in dict(G_Land="#B9BDB8", G_High="#CDD0CB", G_Rock="#85878A", G_Water="#9DB4C0", G_Prop="#E4E4E2", G_Dark="#6B6E72", G_Path="#D8D4CA", G_Ref="#E07A4F").items():
    PALETTE[n] = (c, .8, 0)
s = new_scene()
RX, RY, TOP, HIGH, FALL, BED = 200, 186, 4, 10, 40, -7
V, T = Vector, Matrix.Translation
def Rz(d): return Matrix.Rotation(math.radians(d), 4, "Z")

def snap(poly):
    """Pull near-edge points onto the island rim and follow the rim between them."""
    out = []
    for x, y in poly:
        k = math.hypot(x / RX, y / RY)
        rim = k > .9
        a = math.atan2(y / RY, x / RX)
        if rim and out and out[-1][1]:
            d = (a - out[-1][2] + math.pi) % (2 * math.pi) - math.pi
            n = int(abs(d) / .09)
            out += [((RX * math.cos(out[-1][2]), RY * math.sin(out[-1][2])), True, out[-1][2])] * 0
            a0 = out[-1][2]
            for i in range(1, n + 1):
                b = a0 + d * i / (n + 1); out.append(((RX * math.cos(b), RY * math.sin(b)), True, b))
        out.append(((RX * math.cos(a), RY * math.sin(a)) if rim else (x, y), rim, a))
    return [o[0] for o in out]
def prism(p, poly, z0, z1, mat):
    t = bmesh.new()
    lo = [t.verts.new((x, y, z0)) for x, y in poly]; hi = [t.verts.new((x, y, z1)) for x, y in poly]
    t.faces.new(hi); t.faces.new(lo[::-1])
    for i in range(len(poly)):
        j = (i + 1) % len(poly); t.faces.new((lo[i], lo[j], hi[j], hi[i]))
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); bmesh.ops.triangulate(t, faces=t.faces[:])
    p._add(t, mat, Matrix(), 0)
def sheet(p, pts, w, across, mat):
    """Thin curved water sheet through pts."""
    for a, b in zip(pts, pts[1:]): p.beam(a, b, .8, w, mat, up=V(across), bevel=0)
def tube(p, pts, r, mat):
    for a, b in zip(pts, pts[1:]):
        d = V(b) - V(a); p.cyl(r, d.length + r * .3, mat, T((V(a) + V(b)) / 2) @ d.to_track_quat("Z", "Y").to_matrix().to_4x4(), 10, 0)
def put(p, name, coll, loc, rot=0):
    o = p.object(name, coll, None, loc); o.rotation_euler[2] = math.radians(rot); return o
def copies(o, places):
    for i, (loc, rot, sc) in enumerate(places, 2):
        c = o.copy(); c.name = f"{o.name}.{i:03d}"; c.location = loc; c.rotation_euler[2] = math.radians(rot); c.scale = (sc,) * 3
        o.users_collection[0].objects.link(c)
B = lambda p, size, at, mat="G_Prop", rot=Matrix(): p.box(size, mat, T(at) @ rot, 0)

LAND = {
 "WEST": [(-198, -10), (-198, 40), (-185, 85), (-155, 120), (-115, 152), (-70, 176), (-20, 187), (12, 187), (24, 150), (22, 114), (-12, 107), (-24, 96), (-44, 95), (-50, 100), (-76, 100), (-94, 95), (-106, 84), (-112, 60), (-116, 36), (-128, 20), (-140, 2), (-158, -14), (-168, -30), (-186, -50)],
 "FRONT": [(-158, -58), (-120, -44), (-84, -34), (-52, -28), (-28, -22), (-14, -28), (-12, -46), (-20, -66), (-14, -90), (-10, -112), (-10, -135), (-18, -184), (-70, -175), (-113, -154), (-150, -122), (-176, -86)],
 "FOOTBRIDGE": [(16, -100), (34, -100), (48, -120), (46, -150), (40, -182), (16, -186), (14, -150), (12, -120)],
 "WHEEL_SIDE": [(70, -34), (96, -28), (130, -34), (158, -48), (180, -80), (150, -123), (110, -155), (95, -164), (90, -130), (84, -100), (68, -76), (62, -52)],
 "EAST": [(36, 186), (42, 140), (50, 100), (52, 66), (44, 38), (36, 14), (40, -2), (60, -12), (100, -12), (140, -20), (168, -28), (196, -30), (199, 20), (190, 60), (165, 105), (125, 145), (80, 170)],
 "ISLET": [(-30, 48), (-24, 58), (-12, 60), (-4, 52), (-8, 42), (-20, 40)]}
for n, poly in LAND.items():
    p = Part(); prism(p, snap(poly), BED - 1, TOP, "G_Land"); put(p, f"WATERPARK_ENV_ISLAND_BASE_V01_{n}", "ENVIRONMENT", (0, 0, 0))
HILLS = {   # name: outline, bottom, top
 "TERRACE": ([(38, 186), (46, 142), (54, 104), (60, 72), (90, 62), (130, 60), (164, 64), (186, 68), (165, 105), (125, 145), (80, 170)], TOP - 1, HIGH),
 "LOOKOUT": ([(42, 183), (50, 150), (66, 142), (82, 150), (84, 169)], HIGH - 1, 26),
 "GROVE": ([(-140, -84), (-112, -82), (-98, -100), (-106, -122), (-130, -126), (-146, -106)], TOP - 1, 14),
 "OVERLOOK": ([(120, -70), (146, -66), (158, -84), (144, -108), (120, -104)], TOP - 1, 13)}
for n, (poly, z0, z1) in HILLS.items():
    p = Part(); prism(p, snap(poly), z0, z1, "G_High"); put(p, f"WATERPARK_ENV_CLIFF_TIER_V01_{n}", "ENVIRONMENT", (0, 0, 0))
# waterfall cliff with an empty cave cut in behind the falling water
p = Part(); prism(p, snap([(-88, 107), (-100, 132), (-92, 158), (-40, 183), (-12, 158), (-14, 126), (-30, 106)]), TOP - 1, FALL, "G_High")
cliff = put(p, "WATERPARK_ENV_CLIFF_TIER_V01_FALLS", "ENVIRONMENT", (0, 0, 0))
p = Part(); B(p, (18, 16, 15), (-60, 112, TOP + 7.5)); B(p, (34, 26, 19), (-58, 132, TOP + 9.5)); cut = put(p, "CUT", "ENVIRONMENT", (0, 0, 0))
m = cliff.modifiers.new("Cave", "BOOLEAN"); m.object = cut; m.operation = "DIFFERENCE"; m.solver = "EXACT"; m.use_self = True
bpy.context.view_layer.update()
cliff.data = bpy.data.meshes.new_from_object(cliff.evaluated_get(bpy.context.evaluated_depsgraph_get())); cliff.modifiers.clear(); cliff.data.polygons.foreach_set("use_smooth", [False] * len(cliff.data.polygons)); bpy.data.objects.remove(cut)
# ledge below the western rim, reached by a ramp
p = Part(); q = [(math.radians(a), RX * k, RY * k) for k, rng_ in ((1.09, range(146, 181, 5)), (.96, range(180, 145, -5))) for a in rng_]
prism(p, [(x * math.cos(a), y * math.sin(a)) for a, x, y in q], -20, -15, "G_High"); put(p, "WATERPARK_ENV_CLIFF_TIER_V01_LOWER_LEDGE", "ENVIRONMENT", (0, 0, 0))
# underside
rng = random.Random(4); t = bmesh.new(); N = 44; prev = None
for z, k in ((BED, 1), (-22, 1.0), (-42, .88), (-64, .68), (-86, .46), (-108, .24), (-124, .07)):
    ring = [t.verts.new((RX * k * (1 + (rng.uniform(-.07, .05) if z < BED else 0)) * math.cos(2 * math.pi * i / N), RY * k * (1 + (rng.uniform(-.07, .05) if z < BED else 0)) * math.sin(2 * math.pi * i / N), z + (rng.uniform(-3, 3) if z < -16 else 0))) for i in range(N)]
    if prev:
        for i in range(N): t.faces.new((prev[i], prev[(i + 1) % N], ring[(i + 1) % N], ring[i]))
    else: t.faces.new(ring)
    prev = ring
t.faces.new(prev[::-1]); bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
p = Part(); p._add(t, "G_Rock", Matrix(), 0); o = put(p, "WATERPARK_ENV_ISLAND_BASE_V01_UNDERSIDE", "ENVIRONMENT", (0, 0, 0)); o.data.polygons.foreach_set("use_smooth", [False] * len(o.data.polygons))
# water
p = Part(); prism(p, [(RX * .995 * math.cos(2 * math.pi * i / 72), RY * .995 * math.sin(2 * math.pi * i / 72)) for i in range(72)], -.6, 0, "G_Water")
put(p, "WATERPARK_WATER_RIVER_SURFACE_V01", "WATER_SYSTEM", (0, 0, 0))
p = Part(); sheet(p, [(-60, 140, FALL + .3), (-60, 105, FALL + .3), (-60, 101, FALL - 3), (-60, 98.5, 20), (-60, 97.5, 0)], 18, (1, 0, 0), "G_Water")
put(p, "WATERPARK_ENV_WATERFALL_MODULE_V01", "WATER_SYSTEM", (0, 0, 0))
for i, (a, w) in enumerate(((200.3, 38), (269.7, 35), (291, 60), (343.6, 54), (82.6, 25)), 1):
    a = math.radians(a); d = V((math.cos(a), math.sin(a), 0)); e = V((RX * math.cos(math.atan2(d.y / RY, d.x / RX)), RY * math.sin(math.atan2(d.y / RY, d.x / RX)), 0)); ac = (-d.y, d.x, 0)
    p = Part(); sheet(p, [e - d * 5 + V((0, 0, .2)), e + d * 2, e + d * 5 - V((0, 0, 6)), e + d * 6.5 - V((0, 0, 24)), e + d * 7 - V((0, 0, 58))], w, ac, "G_Water")
    put(p, f"WATERPARK_WATER_EDGE_FALL_V01.{i:03d}", "WATER_SYSTEM", (0, 0, 0))

# main bridge, built along local X
LEN, RISE, BR = 84, 12, ((9, -15, TOP), 30.3)
arc = lambda x: RISE * (1 - (2 * x / LEN) ** 2)
p = Part(); xs = [LEN * (i / 20 - .5) for i in range(21)]
for a, b in zip(xs, xs[1:]):
    p.beam((a, 0, arc(a)), (b, 0, arc(b)), 1.4, 13, "G_Prop", bevel=0)
    for y in (-6, 6): p.beam((a, y, arc(a) + 4), (b, y, arc(b) + 4), .7, .7, "G_Dark", bevel=0)
for x in xs[::2]:
    for y in (-6, 6): B(p, (.9, .9, 4.4), (x, y, arc(x) + 2.2))
put(p, "WATERPARK_BRIDGE_MAIN_V01", "BRIDGES", *BR)
p = Part()
for x in (-15, 15):
    for y in (-5, 5): p.lathe([(0, BED - TOP), (4, BED - TOP), (2.6, arc(x) - .5), (0, arc(x) - .5)], "G_Rock", T((x, y, 0)), 8)
put(p, "WATERPARK_BRIDGE_PIER_V01", "BRIDGES", *BR)
p = Part()
for x in (-8, 8):
    for y in (-6, 6): B(p, (1.3, 1.3, 13), (x, y, RISE + 6))
p.lathe([(0, 12), (15, 12), (15, 13), (1.4, 20), (0, 20)], "G_Dark", T((0, 0, RISE)) @ Rz(45), 4)
put(p, "WATERPARK_BRIDGE_GAZEBO_V01", "BRIDGES", *BR)
p = Part()
for sx in (-1, 1):
    for y in (-6, 6): B(p, (1.2, 1.2, 14), (sx * 38, y, arc(38) + 7)); B(p, (1.6, 1.6, 2.4), (sx * 38, y * 1.25, arc(38) + 12), "G_Dark")
put(p, "WATERPARK_BRIDGE_LANTERN_V01", "BRIDGES", *BR)
p = Part()
for sx in (-1, 1):
    for y in (-6, 6):
        q = [(sx * (8 + 30 * k), y, (RISE + 11) * (1 - k) + (arc(38) + 13) * k - 9 * k * (1 - k)) for k in (0, .2, .4, .6, .8, 1)]
        for a, b in zip(q, q[1:]): p.beam(a, b, .25, .25, "G_Dark", bevel=0); B(p, (2, .15, 1.8), (V(a) + V(b)) / 2 - V((0, 0, 1)), "G_Path")
put(p, "WATERPARK_BRIDGE_BUNTING_V01", "BRIDGES", *BR)
p = Part()
for i in range(12):
    x = -14.3 + i * 2.6; p.cyl(1.35, 13, "G_Prop", T((x, 0, 3.2 * (1 - (x / 16) ** 2))) @ Matrix.Rotation(math.pi / 2, 4, "X"), 8, 0)
for x in (-13, 13):
    for y in (-6.5, 6.5): p.cyl(1.3, 9, "G_Dark", T((x, y, 1.5)), 8, 0)
put(p, "WATERPARK_BRIDGE_LOG_CROSSING_V01", "BRIDGES", (2, -124, TOP))

# slides
D = 32; TW = V((-140, 70, TOP)); local = lambda x, y, z: V((x, y, z)) - TW
p = Part()
for x in (-8, 8):
    for y in (-8, 8): B(p, (1.8, 1.8, D + 13), (x, y, (D + 13) / 2))
for z in (D / 2, D): B(p, (18, 18, 1.2), (0, 0, z))
for sx in (-1, 1): B(p, (13, 22, 1), (sx * 5.6, 0, D + 16), "G_Dark", Matrix.Rotation(sx * .55, 4, "Y"))
B(p, (9, 9, 1.2), (-12, -14, D / 2)); p.beam((-12, -44, 0), (-12, -18, D / 2), 1.2, 8, "G_Prop", up=V((1, 0, 0)), bevel=0); p.beam((-12, -10, D / 2), (-12, 9, D), 1.2, 7, "G_Prop", up=V((1, 0, 0)), bevel=0)
put(p, "WATERPARK_SLIDE_TOWER_DUAL_V01", "WATER_ACTIVITIES", TW)
p = Part(); e = local(-103, 46, 1); st = V((8, -5, D + 1)); d = (e - st); ac = V((-d.y, d.x, 0)).normalized()
prof = [(0, 1), (.12, .97), (.3, .74), (.5, .44), (.7, .2), (.86, .06), (1, 0)]
q = [V((st.x + d.x * k, st.y + d.y * k, e.z + (st.z - e.z) * h)) for k, h in prof]
for a, b in zip(q, q[1:]):
    p.beam(a, b, .9, 7, "G_Water", up=ac, bevel=0)
    for sgn in (-1, 1): p.beam(a + ac * 3.6 * sgn + V((0, 0, 1)), b + ac * 3.6 * sgn + V((0, 0, 1)), 2.4, .8, "G_Prop", up=ac, bevel=0)
put(p, "WATERPARK_SLIDE_STRAIGHT_V01", "WATER_ACTIVITIES", TW)
c = local(-120, 84, 0); q = [V((7, 6, D + 1))]
for i in range(25):
    a = math.radians(170 - 24 * i * .9); q.append(V((c.x + 10 * math.cos(a), c.y + 10 * math.sin(a), D - 1 - (D - 6) * i / 24)))
q.append(local(-100, 68, 1.5)); p = Part(); tube(p, q, 2.9, "G_Prop"); p.cyl(1, D, "G_Dark", T(c + V((0, 0, D / 2))), 8, 0)
put(p, "WATERPARK_SLIDE_SPIRAL_OPEN_V01", "WATER_ACTIVITIES", TW)
p = Part(); p.lathe([(2.6 + 1.3 * math.cos(a), 1.3 * math.sin(a)) for a in [2 * math.pi * i / 8 for i in range(8)]], "G_Prop", Matrix(), 14, True)
tubeo = put(p, "WATERPARK_OBBY_INFLATABLE_TUBE_V01", "WATER_ACTIVITIES", (-93, 42, .5)); copies(tubeo, [((-34, 76, .5), 0, 1), ((-8, 16, .5), 0, 1), ((20, 90, .5), 0, 1)])
# diving, boards face the pool
p = Part()
for x in (-6, 6):
    for y in (-6, 6): B(p, (1.7, 1.7, 36), (x, y, 18))
B(p, (14, 14, 1.2), (0, 0, 16)); B(p, (4, 15, .7), (0, -12.5, 17), "G_Dark"); B(p, (7, 14, 1), (10.5, 0, 16)); p.beam((10.5, 28, 0), (10.5, 7, 16), 1.2, 6, "G_Prop", up=V((1, 0, 0)), bevel=0); B(p, (3.5, .6, 17), (0, 6.6, 24))
put(p, "WATERPARK_DIVING_PLATFORM_V01", "WATER_ACTIVITIES", (4, 124, TOP), -12)
p = Part(); B(p, (14, 14, 1.2), (0, 0, 31)); B(p, (4, 17, .7), (0, -13.5, 32), "G_Dark"); put(p, "WATERPARK_DIVING_HIGH_BOARD_V01", "WATER_ACTIVITIES", (4, 124, TOP), -12)

# obstacle course
def tramp(seg, name, loc, rot=0):
    p = Part(); p.lathe([(8.2 + 2.2 * math.cos(a), 1.9 * math.sin(a)) for a in [2 * math.pi * i / 8 for i in range(8)]], "G_Prop", Matrix(), seg, True); p.cyl(5.7, .4, "G_Dark", T((0, 0, 1.1)), seg, 0); B(p, (3, .5, 6), (0, -11, -.5), "G_Dark"); return put(p, name, "OBBY", loc, rot)
tramp(28, "WATERPARK_OBBY_TRAMPOLINE_CIRCULAR_V01", (-66, 4, .7), 10); tramp(8, "WATERPARK_OBBY_TRAMPOLINE_OCTAGONAL_V01", (-96, -6, .7), 22.5)
p = Part(); p.cyl(1.7, 13, "G_Prop", Matrix.Rotation(math.pi / 2, 4, "X"), 10, 0)
lg = put(p, "WATERPARK_OBBY_FLOATING_LOG_V01", "OBBY", (-52, 16, .2), 35); copies(lg, [((-46, 21, .2), 35, 1), ((-40, 26, .2), 35, 1), ((-34, 31, .2), 35, 1), ((-28, 36, .2), 35, 1), ((-122, 14, .2), 45, 1), ((-114, 7, .2), 45, 1)])
p = Part(); p.cyl(3, 8, "G_Rock", T((0, 0, -3)), 7, .5)
st = put(p, "WATERPARK_OBBY_STEPPING_STONE_V01", "OBBY", (-152, -16, 0)); copies(st, [((-149, -25, 0), 30, 1.1), ((-146, -34, 0), 70, .95), ((-142, -43, 0), 110, 1.05)] + [((55 + 7.5 * i, -116 + 3.4 * i, 0), 40 * i, 1) for i in range(4)] + [((112 + i, -15 - 5 * i, 0), 50 * i, .9) for i in range(4)])
p = Part()
for sy in (-1, 1):
    for x in (-8, 8): p.beam((x, sy * 7.5, -2), (x, -sy * .8, 15), 1.5, 1.5, "G_Prop", up=V((1, 0, 0)), bevel=0)
    for i in range(7): z = 1 + i * 2; y = sy * (7.5 - 8.3 * (z + 2) / 17); B(p, (16, .35, .35), (0, y, z), "G_Dark")
    for i in range(7): x = -6 + i * 2; p.beam((x, sy * 6.5, 0), (x, sy * .3, 13.5), .35, .35, "G_Dark", up=V((1, 0, 0)), bevel=0)
B(p, (19, 1.4, 1.4), (0, 0, 13.7)); put(p, "WATERPARK_OBBY_CARGO_NET_V01", "OBBY", (-62, 58, 0), 55)
p = Part(); p.cyl(3.4, .5, "G_Land", Matrix(), 12, 0)
lp = put(p, "WATERPARK_OBBY_LILY_PAD_V01", "OBBY", (2, -52, .2)); copies(lp, [((10, -60, .2), 40, .8), ((-4, -60, .2), 90, 1.1), ((16, -48, .2), 10, .7), ((18, -72, .2), 60, .8)])

# dock on the calm lower pool, ladder side facing open water
p = Part(); B(p, (22, 22, 1.4), (0, 0, .7))
for x in (-10, 0, 10):
    for y in (-10, 10): B(p, (1.8, 1.8, 6), (x, y, 3))
for x in (-9.5, 0, 9.5):
    for y in (-9.5, 9.5): B(p, (2, 2, 11), (x, y, -5.5))
B(p, (3.4, .5, 10), (5, -11.4, -2), "G_Dark")
put(p, "WATERPARK_DOCK_FISHING_PLATFORM_V01", "SOCIAL_ZONES", (-4, -80, TOP), 90)
p = Part(); B(p, (4, 4, 4), (0, 0, 2)); B(p, (3, 1.6, 1.8), (4.5, -1, .9), "G_Dark"); p.lathe([(0, 0), (1, 0), (1.4, 2.4), (0, 2.4)], "G_Rock", T((-4, 0, 0)), 10); p.beam((3, 2, 0), (6, -5, 9), .35, .35, "G_Dark", bevel=0)
put(p, "WATERPARK_DOCK_FISHING_GEAR_V01", "SOCIAL_ZONES", (-7, -86, TOP + 1.4), 90)
# picnic terrace
p = Part(); B(p, (24, 20, 13), (0, 0, 6.5))
for sx in (-1, 1): B(p, (15, 23, .8), (sx * 6.6, 0, 15.4), "G_Dark", Matrix.Rotation(sx * .42, 4, "Y"))
put(p, "WATERPARK_SHOP_SNACKS_V01", "SOCIAL_ZONES", (112, 134, HIGH), 0)
p = Part(); B(p, (13, 1, 5), (0, -11.5, 18.5)); put(p, "WATERPARK_SHOP_SNACKS_SIGN_V01", "SOCIAL_ZONES", (112, 134, HIGH))
p = Part(); B(p, (17, 6, .6), (-2, -12.5, 10.5), "G_Dark", Matrix.Rotation(.35, 4, "X")); put(p, "WATERPARK_SHOP_SNACKS_AWNING_V01", "SOCIAL_ZONES", (112, 134, HIGH))
p = Part(); B(p, (10, 4.4, .6), (0, 0, 3.6)); B(p, (10, 1.6, .5), (0, 4.6, 2)); B(p, (10, 1.6, .5), (0, -4.6, 2))
for x in (-3.5, 3.5): B(p, (.8, 9, .8), (x, 0, 1.6), "G_Dark"); B(p, (.8, 3, 3.4), (x, 0, 1.7), "G_Dark")
tb = put(p, "WATERPARK_SOCIAL_PICNIC_BENCH_V01", "SOCIAL_ZONES", (94, 104, HIGH), 12); copies(tb, [((116, 108, HIGH), -14, 1)])
p = Part(); p.lathe([(3.2, 0), (4.6, 0), (4.6, 2), (3.2, 2)], "G_Rock", Matrix(), 14, True); p.lathe([(0, 1), (2, 1.4), (1.6, 3.5), (0, 8)], "G_Ref", Matrix(), 7)
put(p, "WATERPARK_CAMPFIRE_SET_V01", "SOCIAL_ZONES", (140, 88, HIGH))
p = Part(); p.cyl(1.6, 2.6, "G_Prop", T((0, 0, 1.3)), 10, 0)
ring = [((140 + 10 * math.cos(a), 88 + 10 * math.sin(a), HIGH), 0, 1) for a in [math.radians(x) for x in (0, 50, 180, 230, 310)]]
sl = put(p, "WATERPARK_CAMPFIRE_SEAT_LOG_V01", "SOCIAL_ZONES", ring[0][0]); copies(sl, ring[1:])
p = Part(); B(p, (8, 2.2, .6), (0, 0, 2)); B(p, (8, .6, 3), (0, 1.2, 3.8)); B(p, (.8, 2, 2), (-3, 0, 1)); B(p, (.8, 2, 2), (3, 0, 1)); put(p, "WATERPARK_SOCIAL_BENCH_V01", "SOCIAL_ZONES", (140, 99, HIGH))
# cannon and targets
p = Part(); B(p, (9, 9, 1), (0, 0, .5), "G_Dark"); p.lathe([(0, 1), (3.8, 1), (2.2, 4), (0, 4)], "G_Prop", Matrix(), 14); B(p, (1, 3, 6), (0, -3.6, 6.5)); B(p, (1, 3, 6), (0, 3.6, 6.5)); put(p, "WATERPARK_BUBBLE_PEDESTAL_V01", "INTERACTIVE_OBJECTS", (164, 82, HIGH), 200)
p = Part(); p.lathe([(0, -6), (2, -6), (3.1, -4), (3.1, 1), (1.9, 6), (2.5, 6.4), (2.5, 9), (0, 9)], "G_Prop", Matrix.Rotation(math.radians(76), 4, "Y"), 14); put(p, "WATERPARK_BUBBLE_BARREL_V01", "INTERACTIVE_OBJECTS", (164, 82, HIGH + 8.5), 200)
p = Part(); p.lathe([(2 + .8 * math.cos(a), .8 * math.sin(a)) for a in [2 * math.pi * i / 6 for i in range(6)]], "G_Dark", Matrix(), 12, True); p.cyl(.3, 4, "G_Prop", T((0, 0, 2)), 6, 0); p.cyl(2.6, .6, "G_Prop", T((0, 0, 5.6)) @ Matrix.Rotation(math.pi / 2, 4, "X"), 16, 0)
tg = put(p, "WATERPARK_BUBBLE_TARGET_RING_V01", "INTERACTIVE_OBJECTS", (38, 96, .5), 70); copies(tg, [((36, 68, .5), 60, 1), ((26, 44, .5), 50, 1)])
# jetpack station
JP = (162, 14, TOP)
p = Part(); p.cyl(11, 1.8, "G_Dark", T((0, 0, .9)), 24, .4); p.cyl(8, .5, "G_Prop", T((0, 0, 2)), 24, 0); put(p, "WATERPARK_TECH_LAUNCH_PAD_V01", "INTERACTIVE_OBJECTS", JP)
p = Part(); B(p, (6, 4.5, 14), (0, 12, 7)); put(p, "WATERPARK_TECH_FUEL_CONSOLE_V01", "INTERACTIVE_OBJECTS", JP)
p = Part(); B(p, (2, 2, 7), (-11, 3, 3.5)); p.beam((-11, 3, 7), (-8, 5, 11), 1.3, 1.3, "G_Prop", bevel=0); p.beam((-8, 5, 11), (-5, 6, 10), 1.3, 1.3, "G_Prop", bevel=0); B(p, (3, 2.4, 5), (-4, 6, 8), "G_Dark"); put(p, "WATERPARK_TECH_CHARGING_ARM_V01", "INTERACTIVE_OBJECTS", JP)
p = Part(); p.cyl(1.3, 6, "G_Prop", T((10, 8, 3)), 10, 0); p.lathe([(0, 6), (.9, 7), (0, 9.5)], "G_Dark", T((10, 8, 0)), 6); put(p, "WATERPARK_TECH_FUEL_INDICATOR_V01", "INTERACTIVE_OBJECTS", JP)

# paths and steps
p = Part()
def path(pts, z, w=7):
    for a, b in zip(pts, pts[1:]): p.beam((*a, z), (*b, z), .3, w, "G_Path", up=V((-(b[1] - a[1]), b[0] - a[0], 0)).normalized(), bevel=0)
def ramp(a, b, w=8):
    d = V(b) - V(a); p.beam(a, b, .8, w, "G_Path", up=V((-d.y, d.x, 0)).normalized(), bevel=0)
G = TOP + .1; H = HIGH + .1
path([(-27, -36), (-40, -60), (-56, -90), (-88, -132), (-115, -157)], G); path([(-56, -90), (-32, -108), (-11, -123)], G); path([(-46, -71), (-30, -78), (-15, -80)], G); path([(-56, -90), (-100, -72), (-146, -62)], G)
path([(-154, -8), (-164, 18), (-152, 26)], G); path([(-164, 18), (-178, 60), (-150, 108), (-134, 126)], G); path([(-116, 118), (-100, 102), (-80, 103)], G); path([(-150, 108), (-116, 118)], G)
path([(45, 6), (92, 16), (148, 12)], G); path([(92, 16), (96, 52)], G); path([(96, 64), (104, 90), (112, 118)], H); path([(104, 90), (128, 88)], H); path([(152, 88), (158, 84)], H); path([(112, 118), (94, 124), (92, 134)], H)
path([(17, -124), (36, -122), (46, -118)], G); path([(86, -100), (104, -72), (112, -36)], G); path([(104, -72), (108, -86)], G)
ramp((-134, 126, TOP), (-96, 138, FALL)); ramp((92, 130, HIGH), (74, 154, 26)); ramp((-90, -92, TOP), (-108, -98, 14)); ramp((106, -86, TOP), (124, -88, 13)); ramp((-196, 28, TOP), (-187, 78, -15), 7)
for i in range(6): B(p, (10, 2.2, 1 + i), (96, 53 + i * 1.8, TOP + (1 + i) / 2), "G_Path")
put(p, "WATERPARK_ENV_PATH_STONE_V01", "ENVIRONMENT", (0, 0, 0))
# planting and props
p = Part(); p.lathe([(0, 0), (1.7, 0), (1, 3), (1, 10), (0, 10)], "G_Dark", Matrix(), 7)
for at, r in (((0, 0, 15), 6), ((-5, 0, 11), 3.8), ((5, 1, 11), 3.8)):
    t = bmesh.new(); bmesh.ops.create_icosphere(t, subdivisions=1, radius=r); p._add(t, "G_High", T(at), 0)
tr = put(p, "WATERPARK_ENV_TREE_V01", "DECORATION", (-176, -6, TOP)); copies(tr, [((-46, 150, FALL), 0, 0.90), ((-84, 140, FALL), 47, 0.98), ((62, 160, 26), 94, 1.06), ((76, 164, 26), 141, 1.14), ((-120, -104, 14), 188, 0.90), ((-134, -100, 14), 235, 0.98), ((-116, -116, 14), 282, 1.06), ((140, -88, 13), 329, 1.14), ((-186, 10, TOP), 16, 0.90), ((-180, 38, TOP), 63, 0.98), ((-170, 84, TOP), 110, 1.06), ((-162, 66, TOP), 157, 1.14), ((-122, -60, TOP), 204, 0.90), ((-150, -90, TOP), 251, 0.98), ((-74, -150, TOP), 298, 1.06), ((-52, -160, TOP), 345, 1.14), ((-40, -140, TOP), 32, 0.90), ((-90, -54, TOP), 79, 0.98), ((30, -160, TOP), 126, 1.06), ((116, -134, TOP), 173, 1.14), ((160, -66, TOP), 220, 0.90), ((184, 30, TOP), 267, 0.98), ((178, -14, TOP), 314, 1.06), ((120, 30, TOP), 1, 1.14), ((74, 40, TOP), 48, 0.90), ((66, 100, HIGH), 95, 0.98), ((72, 120, HIGH), 142, 1.06), ((136, 126, HIGH), 189, 1.14), ((-6, 166, TOP), 236, 0.90), ((-16, 51, TOP), 283, 0.98)])
p = Part(); t = bmesh.new(); bmesh.ops.create_icosphere(t, subdivisions=1, radius=2.8); p._add(t, "G_Land", T((0, 0, 1.4)), 0)
bu = put(p, "WATERPARK_ENV_BUSH_V01", "DECORATION", (-22, -54, TOP)); copies(bu, [((-114, -138, TOP), 0, 0.90), ((-60, -60, TOP), 47, 0.98), ((-28, -150, TOP), 94, 1.06), ((52, -4, TOP), 141, 1.14), ((150, -100, 13), 188, 0.90), ((-150, 84, TOP), 235, 0.98), ((-126, -90, 14), 282, 1.06), ((70, 159, 26), 329, 1.14), ((58, 84, HIGH), 16, 0.90), ((150, 68, HIGH), 63, 0.98), ((-34, 140, FALL), 110, 1.06), ((12, 140, TOP), 157, 1.14), ((104, -140, TOP), 204, 0.90), ((-160, -76, TOP), 251, 0.98)])
p = Part()
for a, h, r in ((0, 8, 1.3), (70, 5, 1), (200, 5.5, 1), (300, 4, .8)): p.lathe([(0, 0), (r * .8, 0), (r, h * .65), (0, h)], "G_High", Rz(a) @ Matrix.Rotation(.0 if h == 8 else .45, 4, "Y"), 6)
cm = put(p, "WATERPARK_ENV_CRYSTAL_MAGENTA_V01", "DECORATION", (-134, -60, TOP)); copies(cm, [((84, -56, TOP), 0, 1), ((16, 160, TOP), 40, 1)])
cc = cm.copy(); cc.name = "WATERPARK_ENV_CRYSTAL_CYAN_V01"; cc.location = (134, -44, TOP); cm.users_collection[0].objects.link(cc); copies(cc, [((-124, 40, TOP), 0, .7), ((-124, 108, TOP), 0, 1)])
p = Part(); t = bmesh.new(); bmesh.ops.create_icosphere(t, subdivisions=1, radius=4); bmesh.ops.scale(t, vec=(1, .85, .8), verts=t.verts); p._add(t, "G_Rock", T((0, 0, 1)), 0)
rk = put(p, "WATERPARK_ENV_ROCK_V01", "ENVIRONMENT", (-100, -164, TOP)); copies(rk, [((26, -172, TOP), 0, 1.10), ((-82, 100, 0), 47, 1.18), ((-34, 99, 0), 94, 1.26), ((47, 60, 0), 141, 1.34), ((160, -106, TOP), 188, 1.10), ((-168, -78, TOP), 235, 1.18), ((-190, -28, TOP), 282, 1.26), ((176, 56, TOP), 329, 1.34), ((-70, -168, TOP), 16, 1.10), ((120, -120, TOP), 63, 1.18), ((-4, 178, TOP), 110, 1.26)])
p = Part()
for x in (-6, 0, 6): B(p, (1, 1, 4.6), (x, 0, 2.3))
for z in (1.6, 3.4): B(p, (13, .5, .8), (0, 0, z))
fe = put(p, "WATERPARK_ENV_FENCE_V01", "DECORATION", (82, -36, TOP), 15); copies(fe, [((130, -40, TOP), -12, 1), ((60, 82, HIGH), 105, 1), ((124, 64, HIGH), 0, 1), ((110, 64, HIGH), 0, 1), ((56, 110, HIGH), 98, 1), ((66, 146, 26), -24, 1)])
p = Part(); B(p, (.9, .9, 11), (0, 0, 5.5)); [B(p, (6.5, .5, 1.7), (.6, -.6, z)) for z in (5.6, 7.6, 9.6)]; put(p, "WATERPARK_ENV_SIGNBOARD_V01", "DECORATION", (-46, -52, TOP), -20)
p = Part(); B(p, (1, 1, 12), (0, 0, 6)); B(p, (5, .8, .8), (2, 0, 11.4)); B(p, (1.5, 1.5, 2.2), (4, 0, 9.2), "G_Dark")
la = put(p, "WATERPARK_ENV_LANTERN_POST_V01", "DECORATION", (-62, -84, TOP)); copies(la, [((86, 24, TOP), 90, 1), ((106, 72, HIGH), 0, 1), ((-168, 26, TOP), 0, 1), ((-104, -140, TOP), 0, 1)])
# sky
p = Part(); p.cyl(12, 2, "G_Land", T((0, 0, -1)), 11, 0); p.lathe([(0, -22), (3, -19), (8, -9), (11.5, -2), (0, -2)], "G_Rock", Matrix(), 9)
mi = put(p, "WATERPARK_ENV_MINI_ISLAND_V01", "DECORATION", (60, 330, 80)); copies(mi, [((270, 200, 50), 50, 1.1), ((-250, 270, 60), 90, 1)])
p = Part()
for x, z, r in ((0, 3, 8), (-9, 0, 6), (9, 0, 6.5), (-16, -2, 3.8), (16, -2, 4)):
    t = bmesh.new(); bmesh.ops.create_icosphere(t, subdivisions=2, radius=r); p._add(t, "G_Prop", T((x, 0, z)), 0)
cl = put(p, "WATERPARK_ENV_CLOUD_V01", "DECORATION", (-265, 90, 35)); copies(cl, [((258, -60, 5), 30, 1.3), ((-150, 330, 90), 0, 1.6), ((190, 340, 95), 0, 1.7)])
# 5-stud player figures for scale
p = Part(); B(p, (2, 1, 2), (0, 0, 1), "G_Ref"); B(p, (4, 1, 2), (0, 0, 3), "G_Ref"); B(p, (1.2, 1.2, 1.2), (0, 0, 4.6), "G_Ref")
rf = put(p, "REF_PLAYER_5_STUDS", "DECORATION", (9, -15, TOP + RISE + .7), 30); copies(rf, [((-60, -96, TOP), 0, 1), ((-132, 65, TOP + D + .6), 0, 1), ((122, 96, HIGH), 0, 1), ((160, 12, TOP + 1.8), 0, 1), ((-56, 128, TOP), 0, 1), ((66, 156, 26), 0, 1), ((-201, 40, -15), 0, 1), ((-122, -108, 14), 0, 1), ((130, -84, 13), 0, 1), ((-60, 130, FALL), 0, 1), ((-3, -124, TOP + 4.5), 90, 1), ((96, -52, TOP), 0, 1)])

# the finished wheel, linked in full colour
WB = os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", "WATERPARK_WATER_WHEEL_AFRAME_V01.blend")
with bpy.data.libraries.load(WB) as (src, dst): dst.objects = [n for n in src.objects if n.startswith("WATERPARK_")]
for o in dst.objects:
    hid = o.name.endswith("_COL"); bpy.data.collections["COLLISION_MESHES" if hid else "WATER_SYSTEM"].objects.link(o); o.hide_render = hid
    if o.parent is None: o.location = (36, -52, 0); o.rotation_euler[2] = math.radians(-45)
s.frame_start, s.frame_end = 1, 360

ids = sorted({"_".join(o.name.split(".")[0].split("_V01")[:1]) + "_V01" for o in s.objects if o.name.startswith("WATERPARK_")})
print("IDS", len(ids)); print("TRIS", sum(tris(o) for o in s.objects if o.type == "MESH"))
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Master_Island_BLOCKOUT.blend"))
