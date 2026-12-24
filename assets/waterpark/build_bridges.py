"""Stage 3: bridges (PDF pages 3-5) and WATERPARK_WATER_WHEEL_V01 (page 5). One .blend per asset; MAIN holds the assembled bridge."""
import sys, os, math, random, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wp_timber import *
V, T, R = Vector, Matrix.Translation, Matrix.Rotation
BR, WS, CM = "BRIDGES", "WATER_SYSTEM", "COLLISION_MESHES"; N = "WATERPARK_BRIDGE_"
YF = lambda side: R(math.radians(-90 * side), 4, "X")       # local Z -> outwards on that Y side


# ---- pieces shared by the assembled bridge
def lantern_mesh():
    p = Part(); p.lathe([(.32, -.09), (.5, -.09), (.5, .09), (.32, .09)], "WP_Steel", T((0, 0, -.35)) @ R(math.pi / 2, 4, "X"), 10, True)
    q = R(math.pi / 4, 4, "Z"); p.lathe([(0, -1.65), (1.75, -1.65), (1.75, -1.4), (.35, -.75), (0, -.75)], "WP_Steel", q, 4)
    p.box((1.55, 1.55, 1.9), "WP_Glow", T((0, 0, -2.55)), .1)
    for x in (-.85, .85):
        for y in (-.85, .85): p.box((.3, .3, 2), "WP_Steel", T((x, y, -2.6)), .05)
    p.box((2.3, 2.3, .4), "WP_Steel", T((0, 0, -3.7)), .1); p.lathe([(0, -4.3), (.4, -4.1), (.4, -3.9)], "WP_Gold", Matrix(), 8); return p
def bunting_mesh(L, s, n):
    """String along local X from 0 to L, flags hanging in -Z."""
    p = Part(); q = sag((0, 0, 0), (L, 0, 0), s, 10); tube(p, q, .13, "WP_Rope", segs=5)
    for i in range(n):
        f = (i + .5) / n; x = L * f; z = -4 * s * f * (1 - f); w = min(.95, L / n * .42); t = bmesh.new(); vs = [t.verts.new((x + a, y, z + b)) for y in (-.06, .06) for a, b in ((-w, 0), (w, 0), (0, -2.1))]
        for f_ in ((0, 1, 2), (5, 4, 3), (0, 3, 4, 1), (1, 4, 5, 2), (2, 5, 3, 0)): t.faces.new([vs[k] for k in f_])
        bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, ("WP_Teal", "WP_Gold", "WP_Red", "WP_Cream")[i % 4], Matrix(), 0)
    return p


LEN, RISE, PX = 84.0, 12.0, 20.0                       # main span, height of the crown, pier position
arc = lambda x: RISE * (1 - (2 * x / LEN) ** 2)
tilt = lambda x: R(-math.atan(-8 * RISE * x / LEN ** 2), 4, "Y")
GZ = RISE + .25                                        # deck top at the crown
def main_deck(root):
    ID = N + "MAIN_V01"; p = Part(2); xs = np.linspace(-LEN / 2, LEN / 2, 19)
    for y in (-6.1, 6.1): sweep(p, [(x, y, arc(x)) for x in xs], 2.4, 1.4, "WP_Wood", drop=.35)
    n = 38
    for i in range(n):                                 # planks across the beams, alternate tones
        x = LEN * ((i + .5) / n - .5); m = T((x, 0, arc(x))) @ tilt(x); p.box((LEN / n * (1.07 if abs(x) < 25 else 1.16) - .16, 13.4, .7), "WP_WoodDark" if i % 5 == 2 else "WP_Wood", m @ T((0, 0, -.1)), .12)
        for y in (-5.6, 5.6) if i % 2 else (): p.stud("WP_WoodDark", m @ T((0, y * .93, .25)), .34, .2, 8)
    for x in (-32, -26, -14, -7, 0, 7, 14, 26, 32): p.box((1.2, 11, 1.3), "WP_WoodDark", T((x, 0, arc(x) - 1.6)) @ tilt(x))
    for sx in (-1, 1):                                 # posts and braces standing on the stone piers
        for y in (-6.1, 6.1):
            top = arc(PX) - 2.6; p.box((1.8, 1.6, top + 1.4), "WP_Wood", T((sx * PX, y, (top - .6) / 2)))
            for dx in (-7.5, 7.5): e = sx * (PX + dx); p.beam((sx * PX + sx * math.copysign(.6, dx), y, .4), (e, y, arc(e) - 2.5), 1.2, 1.2, "WP_Wood")
            for x in (PX,): plate(p, T((sx * x, y + math.copysign(.7, y), arc(x) - 1.6)) @ YF(1 if y > 0 else -1), 2.6, 2.6)
            plate(p, T((sx * PX, y + math.copysign(.75, y), .2)) @ YF(1 if y > 0 else -1), 2.4, 1.4, k=1)
        p.box((1.3, 10.6, 1.4), "WP_WoodDark", T((sx * PX, 0, 4)))
    for y in (-1, 1): plate(p, T((0, y * 6.8, RISE - 1.6)) @ YF(y), 2.8, 2.6)
    for sx in (-1, 1):                                 # gold shoes where the beams land
        for y in (-6.1, 6.1): p.box((2.6, 2.4, 3), "WP_Gold", T((sx * 41, y, arc(41) - 1.3)) @ tilt(sx * 41), .2); [p.stud("WP_Gold", T((sx * 41 + a, y + math.copysign(1.2, y), arc(41) - 1.3)) @ YF(1 if y > 0 else -1), .36, .26, 8) for a in (-.6, .6)]
    for sx in (-1, 1):                                 # tall end posts with a lantern arm
        for y in (-6.1, 6.1):
            z = arc(38); post(p, sx * 38, y, z - 1.2, z + 13, 1.5); p.box((2.1, 2.1, 1.1), "WP_Gold", T((sx * 38, y, z + 5.2)), .15)
            p.box((3.6, .7, .7), "WP_WoodDark", T((sx * 39.6, y, z + 11.6))); p.beam((sx * 38.6, y, z + 9.6), (sx * 40.4, y, z + 11.4), .5, .5, "WP_WoodDark", bevel=.08)
    main = p.object(ID, BR, root)
    p = Part(3)                                        # teal railings
    for sx in (-1, 1):
        for y in (-6.1, 6.1):
            q = [(sx * x, y, arc(x)) for x in np.linspace(8, 38, 8)]; q = q if sx > 0 else q[::-1]
            for up, h, d in ((4.6, .8, 1.0), (1.3, .5, .7)): sweep(p, [(a, b, c + up) for a, b, c in q], h, d, "WP_Teal")
            for x in np.arange(9.7, 37, 1.72):
                if min(abs(x - 17.8), abs(x - 27.9)) > .9: p.box((.42, .42, 3.0), "WP_Teal", T((sx * x, y, arc(x) + 2.4)), 0)
            for x in (17.8, 27.9): post(p, sx * x, y, arc(x) - .4, arc(x) + 5)
    for y in (-6.1, 6.1):
        for z, h, d in ((4.6, .8, 1.0), (1.3, .5, .7)): p.box((15, d, h), "WP_Teal", T((0, y, RISE + z - h / 2)))
        for x in np.arange(-6.02, 6.1, 1.72): p.box((.42, .42, 3.0), "WP_Teal", T((x, y, RISE + 2.4)), 0)
    p.object(ID + "_RAILS", BR, root)
    p = Part()                                         # smooth ramp, rail walls and gazebo-free middle
    c = np.linspace(-LEN / 2, LEN / 2, 15)
    for a, b in zip(c, c[1:]):
        p.beam((a, 0, arc(a) - .75), (b, 0, arc(b) - .75), 2, 13.4, "WP_Wood", bevel=0)
        for y in (-6.1, 6.1):
            if abs(a + b) / 2 < 39.5: a_, b_ = max(a, -38.7), min(b, 38.7); p.beam((a_, y, arc(a_) + 2.6), (b_, y, arc(b_) + 2.6), 5, 1.2, "WP_Wood", bevel=0)
    raw(p, ID, root); return main
def gazebo(root, loc):
    """Pyramid roof on four posts; origin at deck level in the middle."""
    ID = N + "GAZEBO_V01"; p = Part(4); H, E0, UP = 11.8, 11.2, 7.6
    for x in (-8, 8):
        for y in (-6.1, 6.1):
            p.box((1.6, 1.6, 12.4), "WP_Wood", T((x, y, 4.9)))
            for z in (.7, 5.2, 9.2): p.box((2.15, 2.15, .9), "WP_Gold", T((x, y, z)), .14)
            sx, sy = math.copysign(1, x), math.copysign(1, y)
            p.beam((x, y, 7.6), (x - sx * 3.4, y, 10.9), .9, .9, "WP_Wood"); p.beam((x, y, 7.6), (x, y - sy * 2.9, 10.9), .9, .9, "WP_Wood", up=V((1, 0, 0)))
    for y in (-6.1, 6.1): p.box((20.6, 1.4, 1.5), "WP_Wood", T((0, y, 11.3)))
    for x in (-8, 8): p.box((1.4, 16.6, 1.5), "WP_Wood", T((x, 0, 11.45)))
    C = 6
    for k in range(4):
        m = R(k * math.pi / 2, 4, "Z")
        for i in range(C):                             # lapped boards, each course over the one below
            a, b = i / C, min((i + 1.12) / C, .97); ha, hb = H * (1 - a), H * (1 - b)
            hexa(p, [(-ha, -ha, E0 + UP * a + .95), (ha, -ha, E0 + UP * a + .95)], [(-hb, -hb, E0 + UP * b + .6), (hb, -hb, E0 + UP * b + .6)], .6, "WP_WoodDark" if i == 0 else "WP_Wood", m)
        p.beam(m @ V((-H - .2, -H - .2, E0 + .75)), m @ V((-.6, -.6, E0 + UP + .75)), 1.0, 1.0, "WP_Wood", up=(m @ V((1, -1, 0)) - m @ V((0, 0, 0))).normalized())
        p.box((1.7, 1.7, 1.2), "WP_Gold", m @ T((-H, -H, E0 + .75)) @ R(math.pi / 4, 4, "Z"), .16)
    p.lathe([(0, 0), (3.1, 0), (3.1, .5), (.9, 2.2), (0, 2.2)], "WP_Gold", T((0, 0, E0 + UP - .2)) @ R(math.pi / 4, 4, "Z"), 4); p.stud("WP_Gold", T((0, 0, E0 + UP + 2)), .5, .45, 8)
    o = p.object(ID, BR, root, loc); p = Part()
    for x in (-8, 8):
        for y in (-6.1, 6.1): p.box((1.6, 1.6, 12), "WP_Wood", T((x, y, 5)), 0)
    p.lathe([(0, E0), (H * 1.414, E0), (H * 1.414, E0 + 1), (1.5, E0 + UP + 1), (0, E0 + UP + 1)], "WP_Wood", R(math.pi / 4, 4, "Z"), 4); raw(p, ID, o); return o
PIER_H = 10.0
def pier_obj(root, loc):
    p = Part(5); pier(p, PIER_H); o = p.object(N + "PIER_V01", BR, root, loc); p = Part(); p.box((6, 5.4, PIER_H), "WP_Stone", T((0, 0, PIER_H / 2)), 0); raw(p, N + "PIER_V01", o); return o


def asm_main():
    ID = N + "MAIN_V01"; root = bpy.data.objects.new(ID + "_ROOT", None); root.empty_display_size = 6; bpy.data.collections[BR].objects.link(root)
    main_deck(root); gazebo(root, (0, 0, GZ))
    first = None
    for i, (x, y) in enumerate(((-PX, -6.1), (PX, -6.1), (-PX, 6.1), (PX, 6.1))):
        if first is None: first = pier_obj(root, (x, y, -11)); col = bpy.data.objects[N + "PIER_V01_COL"]
        else: o = link(first, f"{N}PIER_V01.{i:03d}", BR, root, (x, y, -11)); c = link(col, f"{N}PIER_V01_COL.{i:03d}", CM, o, (0, 0, 0)); c.display_type = "WIRE"; c.hide_render = True
    lan = lantern_mesh().object(N + "LANTERN_V01", BR, root)
    for i, (sx, y) in enumerate(((-1, -6.1), (1, -6.1), (-1, 6.1), (1, 6.1))):
        o = lan if i == 0 else link(lan, f"{N}LANTERN_V01.{i:03d}", BR, root, (0, 0, 0)); o.location = (sx * 40.7, y, arc(38) + 11.3); sway(o, 0, 5, i * 1.1)
    a, b = V((8.6, 0, RISE + 9.6)), V((37.6, 0, arc(38) + 12.2)); d = b - a; bl = bs = None
    for i, (sx, y) in enumerate(((1, -6.1), (1, 6.1), (-1, -6.1), (-1, 6.1))):
        nm = N + "BUNTING_V01_LONG" + (f".{i:03d}" if i else ""); rot = (0, math.atan2(-d.z, d.x), 0 if sx > 0 else math.pi); loc = (sx * a.x, y, a.z)
        if bl is None: bl = o = bunting_mesh(d.length, 2.6, 12).object(nm, BR, root, loc); o.rotation_euler = rot
        else: o = link(bl, nm, BR, root, loc, rot)
        sway(o, 0, 7, i * .9)
    for i, sx in enumerate((-1, 1)):
        nm = N + "BUNTING_V01_SHORT" + (f".{i:03d}" if i else ""); loc, rot = (sx * 8, -5.2, GZ + 10), (0, 0, math.pi / 2)
        if bs is None: bs = o = bunting_mesh(10.4, 1.0, 5).object(nm, BR, root, loc); o.rotation_euler = rot
        else: o = link(bs, nm, BR, root, loc, rot)
        sway(o, 0, 7, 1 + i)
    return ({"Gazebo roof": (-3, -8, GZ + 15.2), "Teal railing": (24, -6.6, arc(24) + 4.2), "Lantern": (-40.7, -7, arc(38) + 8.6), "Bunting": (-23, -6.1, 18), "Stone pier": (PX, -9, -7), "Curved beam": (10, -6.9, arc(10) - 1.6), "Gold plate": (0, -7, RISE - 1.6), "Brace": (-14, -6.7, 4.6)},
            {"Studs, planks and gold plate": ((PX, -7, arc(PX) - .5), (-.3, -1, .5), 11), "Railing and posts": ((22, -6.5, arc(22) + 2), (-.3, -1, .4), 15), "Lantern and end post": ((-39, -6, arc(38) + 9), (-.5, -1, .2), 11), "Roof and gold cap": ((0, -4, GZ + 17), (-.5, -1, .7), 20), "Stone pier and braces": ((-PX, -7, 0), (-.4, -1, .2), 26), "Moving parts: bunting": ((23, -6, 17.5), (-.2, -1, .2), 26)},
            [N + "MAIN_V01", N + "MAIN_V01_RAILS", N + "GAZEBO_V01", N + "PIER_V01"])


def solo(kind):
    def f():
        if kind == "GAZEBO": gazebo(None, (0, 0, 0)); return {"Gold cap": (0, 0, 21), "Lapped roof board": (4, -8, 14), "Knee brace": (-6.4, -6.5, 9.2), "Gold collar": (8, -7.2, 5.2)}, {"Roof edge": ((-9, -10, 12), (-.6, -1, .3), 11), "Gold cap": ((0, -1, 19.5), (-.5, -1, .6), 9)}, []
        if kind == "PIER": pier_obj(None, (0, 0, 0)); return {"Cap block": (0, -2.6, 9.4), "Stud": (-1.1, -2.6, 4), "Plinth": (2, -3.1, 1)}, {"Studs": ((0, -2.8, 4), (-.5, -1, .4), 5)}, []
        if kind == "LANTERN": o = lantern_mesh().object(N + "LANTERN_V01", BR); sway(o, 0, 5, 0); return {"Hook ring": (0, -.1, -.35), "Steel roof": (.6, -.9, -1.4), "Glowing glass": (0, -.8, -2.5)}, {"Glass and frame": ((0, 0, -2.6), (-.5, -1, .4), 4)}, []
        a = bunting_mesh(30.6, 2.6, 12).object(N + "BUNTING_V01_LONG", BR, None, (-15, 0, 0)); b = bunting_mesh(10.4, 1, 5).object(N + "BUNTING_V01_SHORT", BR, None, (-5, 0, -8)); sway(a, 0, 7, 0); sway(b, 0, 7, 1)
        return {"Rope": (-12, 0, -.9), "Flag": (3.8, 0, -3.4)}, {"Flags": ((0, 0, -3), (-.3, -1, .1), 10)}, [a.name, b.name]
    return f


# ---- rope rail and the four-way bridge
def rope_rail(p, bases, xf=Matrix(), h=4.8):
    for x, y, z in bases:
        p.box((1.15, 1.15, h + .8), "WP_Wood", xf @ T((x, y, z + h / 2 - .4))); p.box((1.5, 1.5, .5), "WP_WoodDark", xf @ T((x, y, z + h + .2)), .12); p.stud("WP_WoodDark", xf @ T((x, y, z + h + .45)), .4, .3, 8)
        for k in (4.0, 2.2): p.box((1.5, 1.5, .6), "WP_Rope", xf @ T((x, y, z + k)), 0)
    for a, b in zip(bases, bases[1:]):
        for k in (4.0, 2.2): tube(p, [q + V((0, 0, k)) for q in sag(a, b, .55, 4)], .24, "WP_Rope", xf, 5)
def rope_module():
    p = Part(); rope_rail(p, [(-10, 0, 0), (0, 0, 0), (10, 0, 0)]); p.object(N + "ROPE_RAIL_V01", BR); p = Part(); p.box((21.2, 1.2, 5), "WP_Wood", T((0, 0, 2.5)), 0); raw(p, N + "ROPE_RAIL_V01")
    return {"Post": (-10, -.6, 1), "Rope": (-5, -.2, 3.45), "Rope binding": (0, -.7, 4)}, {"Binding": ((0, 0, 3.6), (-.5, -1, .4), 5)}, []
def crossdeck():
    ID = N + "CROSSDECK_V01"; W = 7.0; RZ = 10.0; p = Part(6); q = Part(7); c = Part()
    for i in range(7): p.box((1.9, 2 * W + .2, .7), "WP_WoodDark" if i == 3 else "WP_Wood", T((-6 + 2 * i, 0, RZ - .1)), .12)
    for k in range(4):
        m = R(k * math.pi / 2, 4, "Z"); L = (34.0, 28.0)[k % 2]; f = lambda r: RZ * (1 - ((r - W) / (L - W)) ** 2) if r > W else RZ
        rs = np.linspace(W - 1.4, L, 10); n = round((L - W) / 2.1)
        for y in (-6.3, 6.3): sweep(p, [(r, y, f(r)) for r in rs], 2.2, 1.3, "WP_Wood", m, .35)
        for i in range(n):
            r = W + (L - W) * (i + .5) / n; g = math.atan(2 * RZ * (r - W) / (L - W) ** 2); p.box(((L - W) / n / math.cos(g) - .08, 13.8, .7), "WP_WoodDark" if i % 5 == 3 else "WP_Wood", m @ T((r, 0, f(r) - .1)) @ R(g, 4, "Y"), .12)
        for y in (-6.3, 6.3):
            b = [(r, y, f(r)) for r in np.linspace(W + 2.4, L - 1.2, 4 if k % 2 == 0 else 3)]; rope_rail(q, b, m); p.box((2.4, 2.2, 2.8), "WP_Stone", m @ T((L - .6, y, .1)), .25)
        p.beam(m @ V((W + 1, -5.6, RZ - 2)), m @ V((L * .72, 5.6, f(L * .72) - 2)), 1, .9, "WP_WoodDark", up=V((0, 0, 1))); p.beam(m @ V((W + 1, 5.6, RZ - 2)), m @ V((L * .72, -5.6, f(L * .72) - 2)), 1, .9, "WP_WoodDark", up=V((0, 0, 1)))
        for y in (-6.3, 6.3): p.beam(m @ V((W + .8, y, 1)), m @ V((W + 8, y, f(W + 8) - 2.4)), 1.2, 1.2, "WP_Wood", up=(m.to_3x3() @ V((0, 1, 0))))
        s = np.linspace(W - .2, L, 7)
        for a, b in zip(s, s[1:]):
            u = m.to_3x3() @ V((0, 1, 0)); c.beam(m @ V((a, 0, f(a) - .75)), m @ V((b, 0, f(b) - .75)), 2, 13.8, "WP_Wood", up=u, bevel=0)
            for y in (-6.3, 6.3): c.beam(m @ V((max(a, W + 1.8), y, f(max(a, W + 1.8)) + 2.6)), m @ V((min(b, L - .6), y, f(min(b, L - .6)) + 2.6)), 5, 1.2, "WP_Wood", up=u, bevel=0)
    c.box((2 * W, 2 * W, 2), "WP_Wood", T((0, 0, RZ - .75)), 0)
    p.object(ID, BR); q.object(ID + "_ROPE_RAILS", BR)
    p = Part(8)
    for x in (-7, 7):
        for y in (-7, 7): pier(p, 18.2, T((x * 1.05, y * 1.05, -11))); c.box((5.6, 5.2, 18.2), "WP_Stone", T((x * 1.05, y * 1.05, -1.9)), 0); c.box((1.6, 1.6, 12), "WP_Wood", T((x, y, RZ + 5)), 0)
    p.object(ID + "_PIERS", BR)
    p = Part(9); Z = RZ + 11.2; UP, OV, EX = 6.4, 10.6, 11.4       # gable roof, ridge along X
    for x in (-7, 7):
        for y in (-7, 7):
            p.box((1.6, 1.6, 13), "WP_Wood", T((x, y, RZ + 4.8))); p.box((2.1, 2.1, .8), "WP_Gold", T((x, y, RZ + .7)), .14)
            p.beam((x, y, Z - 3.8), (x - math.copysign(3.2, x), y, Z - .6), .9, .9, "WP_Wood"); p.beam((x, y, Z - 3.8), (x, y - math.copysign(3.2, y), Z - .6), .9, .9, "WP_Wood", up=V((1, 0, 0)))
    for y in (-7, 7): p.box((21.6, 1.4, 1.4), "WP_Wood", T((0, y, Z)))
    for x in (-7, 7): p.box((1.4, 16.4, 1.4), "WP_Wood", T((x, 0, Z + .1))); p.box((1.1, 1.1, UP - 1.6), "WP_Wood", T((x, 0, Z + UP / 2 - .8)))
    for sd in (0, 1):
        m = R(sd * math.pi, 4, "Z")
        for i in range(6):
            a, b = i / 6, min((i + 1.12) / 6, 1); hexa(p, [(-EX, -OV * (1 - a), Z + UP * a + .5 - 1.6), (EX, -OV * (1 - a), Z + UP * a - 1.1)], [(-EX, -OV * (1 - b), Z + UP * b - 1.45), (EX, -OV * (1 - b), Z + UP * b - 1.45)], .6, "WP_Wood", m)
        for x in (-EX, EX): p.beam(m @ V((x, -OV - .5, Z - 1.7)), m @ V((x, .3, Z + UP - .9)), 1.5, 1.1, "WP_Teal", up=V((1, 0, 0)))
    p.box((2 * EX + 1.2, 1.7, .9), "WP_Teal", T((0, 0, Z + UP - .7)), .2); [p.stud("WP_Teal", T((x, 0, Z + UP - .25)), .45, .36, 8) for x in range(-10, 11, 4)]
    p.object(ID + "_ROOF", BR); raw(c, ID)
    L0 = lantern_mesh().object(ID + "_LANTERN", BR, None, (-10.4, -7, Z - .7))
    for i, (x, y) in enumerate(((10.4, -7), (-10.4, 7), (10.4, 7)), 1): link(L0, f"{ID}_LANTERN.{i:03d}", BR, None, (x, y, Z - .7))
    b0 = bunting_mesh(12.4, 1, 6).object(ID + "_BUNTING", BR, None, (-6.2, -7, Z - .9)); link(b0, ID + "_BUNTING.001", BR, None, (-6.2, 7, Z - .9))
    for i, o in enumerate(x for x in bpy.data.collections[BR].objects if "LANTERN" in x.name or "BUNTING" in x.name): sway(o, 0, 5, i)
    return ({"Gable roof": (3, -6, Z + 2.6), "Teal trim": (-EX - .4, -5, Z + 2), "Rope rail": (20, -6.8, 11.5), "Stone pier": (7.3, -10, -4), "Side arm": (0, -22, 4), "Lantern": (-10.4, -8, Z - 3)},
            {"Rope rail": ((18, -6.3, 11), (-.4, -1, .4), 14), "Roof trim": ((-10, -7, Z + 2), (-.8, -1, .3), 15), "Underside bracing": ((14, 0, 4), (.3, -.6, -1), 34), "Pier and studs": ((7.4, -9, -4), (-.4, -1, .2), 16)}, [ID, ID + "_ROPE_RAILS", ID + "_ROOF", ID + "_PIERS"])


LOGC = lambda x: -1.15 + 3.2 * (1 - (x / 16) ** 2)         # log centre line; footings sit on the banks at z = 0
def log_crossing():
    ID = N + "LOG_CROSSING_V01"; p = Part(10); rng = random.Random(3); n = 12
    for i in range(n):
        x = -14.3 + 2.6 * i; e = rng.uniform(-.35, .35); log(p, (x, -6.6 + e, LOGC(x)), (x, 6.6 + e, LOGC(x)), 1.36, "WP_WoodDark" if i % 4 == 1 else "WP_Wood")
    for y in (-4.9, 4.9): tube(p, [(x, y, LOGC(x) - 1.9) for x in np.linspace(-16.6, 16.6, 9)], .95, "WP_WoodDark", segs=10)
    p.object(ID, BR); p = Part(11)
    for x in (-13, 13):
        for y in (-8.3, 8.3):
            p.box((4, 3.4, 1.6), "WP_Stone", T((x, y, .1)), .3); [p.stud("WP_Stone", T((x + a, y + b, .9)), .36, .28, 8) for a in (-1.5, 1.5) for b in (-1.2, 1.2)]
            log(p, (x, y, .7), (x, y, 7), 1.15, "WP_Wood"); ring(p, 1.12, T((x, y, 5.6)), "WP_Teal", 1, 1.0, 12, .2); [p.stud("WP_Steel", T((x, y, 5.6)) @ R(a, 4, "Z") @ T((1.3, 0, 0)) @ R(math.pi / 2, 4, "Y"), .28, .22, 8) for a in (0, math.pi / 2, math.pi, -math.pi / 2)]
            ring(p, 1.12, T((x, y, 1.5)), "WP_Steel", 1, .9, 12, .2)
    p.object(ID + "_POSTS", BR); p = Part(12)
    for x in (-13, 13):
        for y in (-8.3, 8.3):
            ring(p, 1.12, T((x, y, 3.6)), n=4); s = math.copysign(1, y)
            for k in (-1, 1): tube(p, [(x + 1.2 * k, y - s * .1, 3.4), (x + 1.75 * k, y - s * 1.8, LOGC(13) + 1.2), (x - 1.0 * k, y - s * 3.0, LOGC(13) + 1.55)], .2, "WP_Rope")
    for y in (-5.4, 5.4):                               # rope woven over the logs
        q = []
        for i in range(n): x = -14.3 + 2.6 * i; q += [(x - .75, y, LOGC(x) + 1.18), (x, y, LOGC(x) + 1.45), (x + .75, y, LOGC(x) + 1.18)]
        tube(p, q, .17, "WP_Rope", segs=5)
    p.object(ID + "_ROPES", BR); p = Part(); c = np.linspace(-15.6, 15.6, 9)
    for a, b in zip(c, c[1:]): p.beam((a, 0, LOGC(a) + .3), (b, 0, LOGC(b) + .3), 2, 13.2, "WP_Wood", bevel=0)
    for x in (-13, 13):
        for y in (-8.3, 8.3): p.box((2.3, 2.3, 7), "WP_Wood", T((x, y, 3.5)), 0)
    raw(p, ID); return ({"Log deck": (0, -2, 3.4), "Rope lashing": (-13, -9.4, 3.6), "Teal strap": (13, -9.6, 5.6), "Stone footing": (13, -10, .4), "Support log": (3, -5.8, .1)}, {"Lashing and footing": ((-13, -8, 3), (-.5, -1, .5), 10), "Log ends": ((0, -6.6, 1.8), (-.3, -1, .3), 11)}, [ID, ID + "_POSTS", ID + "_ROPES"])


# ---- second water wheel: no stand, pillow blocks bolt to whatever carries it. Origin on the axle line.
def wheel():
    ID = "WATERPARK_WATER_WHEEL_V01"; RI, RO, HW, SP = 12.2, 15.2, 5.0, 8; Y = R(-math.pi / 2, 4, "X"); spin = lambda a: R(a, 4, "Y")
    root = bpy.data.objects.new(ID + "_ROOT", None); root.empty_display_size = 4; bpy.data.collections[WS].objects.link(root); p = Part(3)
    for sd in (-1, 1):
        y = sd * HW; at = T((0, y, 0)) @ YF(sd)
        p.lathe([(RI, -.5), (RI + .15, -.65), (RO - .2, -.65), (RO, -.45), (RO, .45), (RO - .2, .65), (RI + .15, .65), (RI, .5)], "WP_Teal", at, 40, True)
        p.lathe([(RI - .5, -.4), (RI + .1, -.4), (RI + .1, .4), (RI - .5, .4)], "WP_WoodDark", at, 40, True)
        p.lathe([(0, -.8), (4.5, -.8), (4.7, -.6), (4.7, .7), (4.5, .95), (0, .95)], "WP_Teal", at, 28); p.lathe([(2.2, .9), (3.8, .9), (3.8, 1.35), (3.6, 1.5), (2.2, 1.5)], "WP_Gold", at, 28, True)
        for k in range(SP): p.stud("WP_Gold", at @ R(2 * math.pi * (k + .5) / SP, 4, "Z") @ T((3.0, 0, 1.5)), .36, .26, 8)
        for k in range(SP):
            a = 2 * math.pi * k / SP; m = spin(a) @ T((0, y, 0))
            p.box((1.7, 1.7, 13), "WP_Wood", m @ T((0, 0, 10.5)), .2)                      # arm runs past the rim
            p.box((2.7, .5, RO - RI + .3), "WP_Gold", m @ T((0, sd * 1.0, (RI + RO) / 2)), .14); p.box((2.3, .4, 1.3), "WP_Gold", m @ T((0, sd * .95, 5.6)), .12)
            for z in (-.85, .85): p.stud("WP_Gold", m @ T((0, sd * 1.25, (RI + RO) / 2 + z)) @ YF(sd), .42, .34)
            for da in (-.2, 0, .2): p.stud("WP_Steel", spin(a + math.pi / SP + da) @ T((0, y + sd * .65, (RI + RO) / 2)) @ YF(sd), .4, .3, 8)
    p.cyl(2.3, 2 * HW, "WP_WoodDark", Y, 20); rotor = p.object(ID + "_ROTOR", WS, root)
    p = Part(4); p.cyl(1.05, 2 * HW + 10, "WP_Steel", Y, 14, .22); p.object(ID + "_AXLE", WS, rotor)
    p = Part(5)
    for z in (9.1, 11.4, 13.7): p.box((.8, 2 * HW - 1.4, 2.2), "WP_Wood", T((0, 0, z)), .14)
    for y in (-2.4, 2.4):
        p.box((.5, 1, 6.4), "WP_WoodDark", T((-.6, y, 11.4)), .12); [p.stud("WP_Gold", T((-.85, y, z)) @ R(-math.pi / 2, 4, "Y"), .3, .2, 8) for z in (9.1, 11.4, 13.7)]
    first = p.object(ID + "_PADDLE_01", WS, rotor); [link(first, f"{ID}_PADDLE_{k + 1:02d}", WS, rotor, (0, 0, 0), (0, 2 * math.pi * k / SP, 0)) for k in range(1, SP)]
    p = Part(6)
    for sd in (-1, 1):
        y = sd * (HW + 3.3); at = T((0, y, 0)) @ YF(sd)
        p.lathe([(1.12, -1.2), (2.4, -1.2), (2.6, -1), (2.6, 1), (2.4, 1.2), (1.12, 1.2)], "WP_Steel", at, 24, True); p.lathe([(1.1, 1.1), (1.7, 1.1), (1.7, 1.45), (1.1, 1.45)], "WP_Gold", at, 20, True)
        for sx in (-1, 1): p.box((1.6, 2.4, 2.6), "WP_Steel", T((sx * 1.8, y, -1.6)), .2)
        p.box((7.6, 3, 1.2), "WP_Steel", T((0, y, -3.2)), .2)
        for x in (-3, 3): p.stud("WP_Gold", T((x, y, -2.6)), .5, .45, 8)
    bear = p.object(ID + "_BEARINGS", WS, root)
    p = Part(); p.lathe([(0, -HW - 1), (16.9, -HW - 1), (16.9, HW + 1), (0, HW + 1)], "WP_Steel", Y, 12); raw(p, ID + "_ROTOR", rotor)
    p = Part(); [p.box((7.6, 3, 6.4), "WP_Steel", T((0, sd * (HW + 3.3), -.6)), 0) for sd in (-1, 1)]; raw(p, ID + "_BEARINGS", root)
    for f, v in ((1, 0), (LOOP + 1, -2 * math.pi)): rotor.rotation_euler[1] = v; rotor.keyframe_insert("rotation_euler", index=1, frame=f)
    ad = rotor.animation_data; ad.action.name = ID + "_SPIN"
    for fc in ad.action.layers[0].strips[0].channelbag(ad.action_slot).fcurves:
        for k in fc.keyframe_points: k.interpolation = "LINEAR"
    bpy.context.scene.frame_set(1)
    return ({"Teal rim": (-5.6, -5.7, 12.6), "Gold band": (0, -6.4, 13.7), "Arm past the rim": (11.8, -5.9, 11.8), "Bearing block": (0, -9.8, -3), "Gold hub ring": (2.5, -6.6, 2), "Paddle (1 of 8)": (11, 0, 0)},
            {"Gold band and rivets": ((0, -6, 13.7), (-.4, -1, .4), 8), "Mechanical: hub and bearing": ((0, -7, -.6), (-.9, -1, .4), 13), "Moving part: paddle": ((11, 0, 1), (.5, -.7, 1), 15)}, [rotor.name, first.name, bear.name, ID + "_AXLE"])


ALL = {N + "MAIN_V01": asm_main, N + "GAZEBO_V01": solo("GAZEBO"), N + "PIER_V01": solo("PIER"), N + "LANTERN_V01": solo("LANTERN"), N + "BUNTING_V01": solo("BUNTING"), N + "CROSSDECK_V01": crossdeck, N + "ROPE_RAIL_V01": rope_module, N + "LOG_CROSSING_V01": log_crossing, "WATERPARK_WATER_WHEEL_V01": wheel}
for ID, f in ALL.items():
    new_scene(); lab, cu, det = f(); s = bpy.context.scene; s["labels"], s["closeups"], s["detached"] = json.dumps(lab), json.dumps(cu), json.dumps(det); s.frame_start, s.frame_end = 1, LOOP; s.frame_set(1)
    m = [o for o in s.objects if o.type == "MESH" and not o.hide_render]; assert all(o.data.uv_layers for o in m)
    print("ASSET", ID, "tris", sum(tris(o) for o in m), "biggest", max(tris(o) for o in m), "parts", len(m))
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", ID + ".blend"))
