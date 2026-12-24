"""Stage 7: bubble cannon, target and projectile (PDF page 20) and the jetpack charging station (page 21). Fronts face -Y; z = 0 is the ground (the water line for the target)."""
import sys, os, json, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import build_social as so
from build_social import *
SZ = so.SZ = "INTERACTIVE_OBJECTS"; W_ = "WATERPARK_"; YB = R(math.pi / 2, 4, "Y"); PI2 = 2 * math.pi
def shot(o, axis, frames, name):
    """Demo move stored with the asset; on the island a script plays it."""
    keys(o, "rotation_euler", [(f, math.radians(a)) for f, a in frames], axis)
    o.animation_data.action.name = o.name + name; o.animation_data.action.use_fake_user = True; o["oneshot"] = 1
def tor(p, R_, r, a0, a1, mat, n=6, k=8, xf=Matrix(), sq=1.0):
    """Closed length of round tube bent around Z."""
    t = bmesh.new(); L = [[t.verts.new(((R_ + r * math.cos(b)) * math.cos(a), (R_ + r * math.cos(b)) * math.sin(a), r * sq * math.sin(b))) for b in [PI2 * j / k for j in range(k)]] for a in [a0 + (a1 - a0) * i / n for i in range(n + 1)]]
    [t.faces.new((u[j], u[(j + 1) % k], v[(j + 1) % k], v[j])) for u, v in zip(L, L[1:]) for j in range(k)]; t.faces.new(L[0]); t.faces.new(L[-1]); bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, xf, 0)
def band(p, r, z0, z1, mat, xf, segs=20, th=.18, n=0, bolt="WP_Gold", br=.17):
    """Raised strap round a barrel, with n rivets."""
    c = min(.08, th / 2); p.lathe([(r - .1, z0), (r + th - c, z0), (r + th, z0 + c), (r + th, z1 - c), (r + th - c, z1), (r - .1, z1)], mat, xf, segs)
    for i in range(n): a = PI2 * (i + .5) / n; p.stud(bolt, xf @ R(a, 4, "Z") @ T((r + th - .03, 0, (z0 + z1) / 2)) @ YB, br, .13, 6)
def screw(p, m, r=.5):
    """Big slotted screw head on local +Z."""
    p.cyl(r, .3, "WP_Gold", m @ T((0, 0, .13)), 10, .06); p.box((r * 1.7, r * .3, .06), "WP_Dark", m @ T((0, 0, .29)) @ R(.6, 4, "Z"), 0)
def arc(p, r0, r1, a0, a1, z, th, mat, m, n=5): A = [a0 + (a1 - a0) * i / n for i in range(n + 1)]; slab(p, [(r1 * math.cos(a), r1 * math.sin(a)) for a in A] + [(r0 * math.cos(a), r0 * math.sin(a)) for a in A[::-1]], th, mat, m @ T((0, 0, z)))


# ---- bubble cannon: swivel at the pedestal, tilt at the trunnions (z 7.3)
PV = 7.3
def pedestal(parent=None, loc=(0, 0, 0)):
    ID = W_ + "BUBBLE_PEDESTAL_V01"; r = empty(ID, parent, loc); p = Part(31); k = 2.9
    slab(p, [(3.5, -k), (3.5, k), (k, 3.5), (-k, 3.5), (-3.5, k), (-3.5, -k), (-k, -3.5), (k, -3.5)], .62, "WP_Metal"); slab(p, [(x * .95, y * .95) for x, y in ((3.5, -k), (3.5, k), (k, 3.5), (-k, 3.5), (-3.5, k), (-3.5, -k), (-k, -3.5), (k, -3.5))], .2, "WP_Metal", T((0, 0, .6)))
    for x in (-1, 1):
        for y in (-1, 1): p.stud("WP_MetalDark", T((x * 2.75, y * 2.75, .8)), .36, .24, 6); p.beam((x * 1.5, y * 1.5, -.02), (x * 2.9, y * 2.9, -.02), .7, .1, "WP_MetalDark", up=Z1, bevel=0)
    p.lathe([(1.0, .02), (1.7, .02), (1.7, -.08), (1.0, -.08)], "WP_MetalDark", Matrix(), 16, True)
    p.lathe([(0, .8), (3.1, .8), (3.1, 1.1), (2.55, 1.75), (0, 1.75)], "WP_Gold", Matrix(), 12)
    for i in range(12): a = PI2 * (i + .5) / 12; p.stud("WP_Gold", R(a, 4, "Z") @ T((2.73, 0, 1.42)) @ R(math.radians(50), 4, "Y"), .22, .2, 6)
    p.lathe([(0, 1.7), (2.4, 1.7), (2.4, 1.98), (0, 1.98)], "WP_SkyBlue", Matrix(), 16); p.lathe([(0, 1.95), (2.15, 1.95), (1.95, 2.3), (1.45, 2.5), (1.25, 2.5), (1.25, 2.85), (0, 2.85)], "WP_Metal", Matrix(), 16)
    for i in range(8): a = PI2 * i / 8; p.stud("WP_Metal", R(a, 4, "Z") @ T((1.98, 0, 2.2)) @ R(math.radians(55), 4, "Y"), .16, .14, 6)
    p.object(ID, SZ, r); y = Part(32); y.lathe([(0, 2.85), (1.5, 2.85), (1.6, 2.95), (1.6, 3.6), (1.5, 3.7), (0, 3.7)], "WP_Purple", Matrix(), 16); y.cyl(.7, .2, "WP_MetalDark", T((0, 0, 3.78)), 12, .05); y.box((4.9, 2.3, .5), "WP_Gold", T((0, 0, 3.3)), .1)
    for s in (-1, 1):
        m = Matrix(((0, 0, 1, s * 3.02 - .26), (1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 0, 1)))     # flat outline standing in the YZ plane
        slab(y, [(-1.25, 4.1), (1.25, 4.1)] + [(.98 * math.cos(a), PV + .98 * math.sin(a)) for a in [math.pi * i / 8 for i in range(9)]], .52, "WP_Gold", m); y.beam((s * 2.35, 0, 3.24), (s * 3.02, 0, 4.2), 2.46, .5, "WP_Gold", up=V((s * .82, 0, -.57)), bevel=.06)
        y.cyl(.62, .3, "WP_Metal", T((s * 3.38, 0, PV)) @ YB, 12, .06); y.cyl(.34, .24, "WP_MetalDark", T((s * 3.6, 0, PV)) @ YB, 6, .04)
        for yy in (-.8, .8): y.stud("WP_Gold", T((s * 3.27, yy, 4.6)) @ R(s * math.pi / 2, 4, "Y"), .16, .12, 6)
    o = y.object(ID + "_YAW", SZ, r); shot(o, 2, [(1, 0), (40, 40), (110, -40), (150, 0)], "_AIM")
    col(ID, r, [((0, 0, .4), (7, 7, .8)), ((0, 0, 1.8), (4.8, 4.8, 2.2))]); col(ID + "_YAW", o, [((s * 3, 0, 5.6), (.6, 2.3, 5)) for s in (-1, 1)] + [((0, 0, 3.3), (6, 2.3, .8))]); return o
def barrel(parent=None, loc=(0, 0, 0)):
    """Local origin on the tilt axis, muzzle towards -Y."""
    ID = W_ + "BUBBLE_BARREL_V01"; r = empty(ID, parent, loc); p = Part(33); X = XF; N = 20; pu, bl = "WP_Purple", "WP_SkyBlue"
    p.lathe([(0, -4.35), (.9, -4.3), (1.6, -3.95), (2.1, -3.4), (2.35, -2.7), (2.35, 1.6), (1.5, 4.2), (1.2, 4.2)], pu, X, N)
    band(p, 2.33, -3.0, -2.3, bl, X, N, .2, 12); band(p, 2.28, 1.2, 1.95, bl, X, N, .24, 12); band(p, 1.5, 4.1, 4.85, "WP_Gold", X, N, .2, 10)
    p.lathe([(1.35, 4.8), (1.5, 4.8), (1.62, 6.0), (1.82, 6.1), (1.9, 6.25), (1.9, 6.75), (1.78, 6.87), (1.42, 6.87), (1.32, 6.75), (1.25, 5.2)], bl, X, N); p.lathe([(1.36, 6.7), (1.24, 4.6), (0, 4.6)], "WP_Screen", X, N)
    p.lathe([(1.15, -4.2), (1.2, -4.45), (1.05, -4.62), (0, -4.62)], "WP_Gold", X, 16); p.lathe([(.85, -4.55), (.85, -5.2), (.72, -5.35), (0, -5.38)], bl, X, 16)
    tube(p, [(0, 5.3, -.2), (0, 5.55, -.9), (0, 5.4, -1.7), (0, 4.8, -2.3), (0, 4.0, -2.4), (0, 3.5, -2.0)], .2, "WP_MetalDark", segs=7)
    for a in (.0,): p.box((1.0, 3.0, .3), bl, T((0, .55, 2.4)), .08); tube(p, [(0, -.7, 2.4), (0, -.7, 3.0), (0, -.45, 3.25), (0, 1.55, 3.25), (0, 1.8, 3.0), (0, 1.8, 2.4)], .2, "WP_Gold", segs=8); [p.lathe([(.2, -.1), (.34, -.08), (.34, .1), (.2, .12)], "WP_Gold", T((0, y, 2.62)), 8) for y in (-.7, 1.8)]
    m = R(math.radians(-52), 4, "Y") @ T((0, .5, 2.3)); slab(p, rrect(1.0, 2.3, .4, 3), .22, "WP_Gold", m); slab(p, rrect(.62, 1.85, .28, 3), .08, "WP_GlowCyan", m @ T((0, 0, .2)))      # sight glass
    m = R(math.radians(50), 4, "Y") @ T((0, .1, 2.2)); p.lathe([(.55, 0), (.55, .35), (.95, .4), (.95, .78), (.78, .82), (.78, .68), (0, .68)], "WP_Gold", m, 14); p.lathe([(.78, .69), (0, .69)], "WP_White", m, 14); G = m @ R(math.pi / 2, 4, "Z"); [arc(p, .5, .7, a, b, .69, .04, c, G, 4) for a, b, c in ((2.3, 3.7, "WP_Green"), (1.2, 2.25, "WP_Yellow"), (-.5, 1.15, "WP_Red"))]
    for s in (-1, 1): tube(p, [(s * 1.7, 2.75, .7), (s * 2.7, 2.95, .8), (s * 3.25, 3.3, .8), (s * 3.3, 3.6, .75)], .19, "WP_Gold", segs=7); g = T((s * 3.3, 3.7, .7)) @ R(math.radians(-10), 4, "X"); p.lathe([(0, -1.35), (.28, -1.3), (.33, -.9), (.29, 0), (.31, .1), (0, .1)], "WP_WoodDark", g, 8); p.cyl(.27, .4, "WP_Gold", g @ T((0, 0, .25)), 8, .06); p.cyl(.95, .5, "WP_MetalDark", T((s * 2.5, 0, 0)) @ YB, 12, .05)
    o = p.object(ID, SZ, r); shot(o, 0, [(1, 0), (40, -24), (110, 8), (150, 0)], "_TILT"); o["island_rot"] = [math.radians(-16), 0, 0]
    n = Part(); n.box((.1, .72, .05), "WP_Dark", T((0, .24, 0)), 0); n.cyl(.12, .09, "WP_Dark", Matrix(), 8, 0); q = n.object(ID + "_NEEDLE", SZ, o); q.matrix_basis = m @ T((0, 0, .78)); q.rotation_mode = "XYZ"; sway(q, 2, 14, 0, 5)
    col(ID, o, [((0, -.4, 0), (4.6, 7, 4.6)), ((0, -5.4, 0), (3.4, 3, 3.4))]); return o
def cannon(parent=None, loc=(0, 0, 0)): y = pedestal(parent, loc); return y, barrel(y, (0, 0, PV))
def star(p, m, r, mat="WP_Yellow"):
    t = bmesh.new(); P = [t.verts.new((q * math.cos(a), q * math.sin(a), 0)) for i in range(10) for q, a in [((r, r * .48)[i % 2], math.pi / 2 + math.pi * i / 5)]]
    F, K = [t.verts.new((0, 0, s * r * .42)) for s in (1, -1)]; [(t.faces.new((P[i], P[(i + 1) % 10], F)), t.faces.new((P[(i + 1) % 10], P[i], K))) for i in range(10)]; bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, m, 0)
def target(parent=None, loc=(0, 0, 0), turn=0.0):
    ID = W_ + "BUBBLE_TARGET_RING_V01"; r = empty(ID, parent, loc, turn); p = Part(34); RR, rr = 2.5, .82; z = 6.6; q = math.radians
    for i in range(4): a = q(45 + 90 * i); tor(p, RR, rr, a + .24, a + PI2 / 4 - .24, "WP_Red", 6, 10); tor(p, RR, rr * 1.05, a - .25, a + .25, "WP_Yellow", 3, 10)
    for i in range(4): a, b = q(45 + 90 * i), q(135 + 90 * i); tube(p, [((RR + rr * (1.0 + .06 * (j in (0, 6)))) * math.cos(a + (b - a) * j / 6), (RR + rr * 1.02) * math.sin(a + (b - a) * j / 6), .28 - .5 * math.sin(math.pi * j / 6)) for j in range(7)], .1, "WP_Steel", segs=5)
    p.beam((-RR, 0, .3), (RR, 0, .3), .7, .4, "WP_SkyBlue", up=Z1, bevel=.08); p.cyl(.75, .7, "WP_SkyBlue", T((0, 0, .5)), 12, .1); p.cyl(.3, 3.6, "WP_SkyBlue", T((0, 0, 2.3)), 10, .04)
    D = T((0, 0, z)) @ XF; p.lathe([(0, -.34), (2.75, -.34), (2.95, -.2), (2.95, .2), (2.75, .34), (0, .34)], "WP_Red", D, 24)
    for s in (0, 1):
        m = D @ R(math.pi * s, 4, "Y")
        for k, (ra, c) in enumerate(((2.25, "WP_SkyBlue"), (1.7, "WP_White"), (1.12, "WP_Red"), (.55, "WP_Yellow"))): p.lathe([(ra, .3), (ra, .38 + .05 * k), (0, .38 + .05 * k)], c, m, 20)
        [p.stud("WP_Gold", m @ T((2.5 * math.cos(a), 2.5 * math.sin(a), .33)), .16, .12, 6) for a in [PI2 * i / 10 for i in range(10)]]
    for sx in (-1, 1):
        for sy in (-1, 1):                                  # four mooring chains, links turned a quarter each
            a, b = V((sx * 1.55, sy * .3, z - 2.35)), V((sx * 1.95, sy * 1.6, .75)); d = (b - a) / 6; p.stud("WP_Steel", T(a + V((0, 0, .1))), .2, .2, 6)
            for i in range(6): m = T(a + d * (i + .5)) @ d.to_track_quat("X", "Z").to_matrix().to_4x4() @ R(math.pi / 2 * (i % 2), 4, "X") @ Matrix.Diagonal((1.25, .8, 1, 1)); p.lathe([(.27 + .085 * math.cos(u), .085 * math.sin(u)) for u in (0, 1.57, 3.14, 4.71)], "WP_Steel", m, 8, True)
    p.cyl(.2, .5, "WP_Gold", T((0, 0, z + 3.05)), 8, .04); star(p, T((0, 0, z + 4.0)) @ XF, 1.0); o = p.object(ID, SZ, r); N = 6; ph = [PI2 * i / (4 * N) * N for i in range(4 * N + 1)]
    for i, a in enumerate(ph): o.location.z = .28 * math.sin(a / 1); o.rotation_euler = (q(3) * math.sin(a / 2), q(3.5) * math.cos(a / 2), 0); f = 1 + LOOP * i / (4 * N); o.keyframe_insert("location", index=2, frame=f); o.keyframe_insert("rotation_euler", frame=f)
    o.animation_data.action.name = o.name + "_BOB"; col(ID, o, [((0, 0, z), (5.8, .8, 5.8)), ((0, 0, .1), (5.6, 5.6, 1.5))]); return r
def bubble(parent=None, loc=(0, 0, 0)):
    ID = W_ + "BUBBLE_PROJECTILE_V01"; r = empty(ID, parent, loc); p = Part(35); S_ = lambda q, n=8, z=0.: [(q * math.sin(math.pi * i / n), z - q * math.cos(math.pi * i / n)) for i in range(n + 1)]
    p.lathe(S_(1.1, 10), "WP_Bubble", Matrix(), 18); g = Part(36)
    for sc, a in ((1, 2.5), (.35, 1.65), (.5, 5.6)): tor(g, .8, .08, a - .45 * sc, a + .45 * sc, "WP_White", 5, 6, T((0, -.52, 0)) @ XF)
    g.lathe(S_(.34, 6), "WP_GlowCyan", Matrix(), 10); o = p.object(ID, SZ, r); o2 = g.object(ID + "_GLOW", SZ, o)
    for i, (x, y, z, k) in enumerate(((.7, 1.5, -.7, .34), (-.6, 1.9, .5, .24))): q = Part(); q.lathe(S_(k, 6), "WP_Bubble", Matrix(), 10); q.object(ID + f"_TRAIL_{i + 1}", SZ, o, (x, y, z))
    for f in range(0, 91, 6):                                # lobbed flight, wobble, then a quick swell before it pops
        u = f / 90; o.location = (0, -46 * u, 34 * u * (1 - u)); w = .07 * math.sin(f * .6); k = 1 if f < 90 else 1.35; o.scale = (k * (1 + w), k * (1 - w), k * (1 + w)); o.keyframe_insert("location", frame=1 + f); o.keyframe_insert("scale", frame=1 + f)
    o.animation_data.action.name = o.name + "_FLIGHT"; return r


# ---- jetpack charging station: pad top at 1.8
PT = 1.8; AX, AY, ATURN, AZ = -12.5, -1.8, math.radians(50), 7.6; CX, CY = 8.6, 8.6
def foot(p, a, r1=13.2, w=3.0):
    m = R(a, 4, "Z") @ XF; slab(p, [(8.8, 0), (r1, 0), (r1, .55), (r1 - .4, .8), (10.9, 1.62), (8.8, 1.62)], w, "WP_Metal", m @ T((0, 0, -w / 2))); return R(a, 4, "Z") @ T((r1 - 1.35, 0, 1.17)) @ R(math.atan2(.82, 1.9), 4, "Y")
def pad(parent=None):
    ID = W_ + "TECH_LAUNCH_PAD_V01"; r = empty(ID, parent); p = Part(41); mt, md = "WP_Metal", "WP_MetalDark"
    p.lathe([(0, .15), (10.3, .15), (10.5, .3), (10.5, .75), (10.2, .9), (9.6, .9), (0, .9)], md, Matrix(), 32); p.lathe([(8.5, .85), (9.9, .85), (9.9, 1.35), (9.55, PT), (8.75, PT), (8.6, PT - .1), (0, PT - .1)], mt, Matrix(), 32)
    [p.stud(md, R(PI2 * (i + .5) / 32, 4, "Z") @ T((10.02, 0, 1.0)) @ R(.5, 4, "Y"), .2, .14, 6) for i in range(32)]; [p.box((1.1, .1, .05), md, R(PI2 * i / 8, 4, "Z") @ T((9.15, 0, PT)), 0) for i in range(8)]
    for x in range(-6, 7):
        for y in range(-6, 7):
            X, Y = x * 1.18, y * 1.18; d = math.hypot(X, Y)
            if d < 2.75 or 3.95 < d < 6.35 or 8.0 < d < 8.3: p.cyl(.32, .12, mt, T((X, Y, PT - .05)), 8, .03)
    for i in range(4):
        m = foot(p, math.pi / 4 + i * math.pi / 2)
        if i: screw(p, m, .62)
    for s in (-1, 1):                                        # stepped entry with lit risers between two cheeks
        slab(p, [(-9.4, 0), (-13.0, 0), (-13.0, .55), (-10.2, 2.0), (-9.4, 2.0)], .7, mt, Matrix(((0, 0, 1, s * 3.15 - .35), (1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 0, 1)))); [bolts(p, T((s * 3.15, y, z)) @ R(-.48, 4, "X") @ R(math.pi, 4, "Z"), [(0, 0)], .17, md, .12) for y, z in ((-12.3, .93), (-10.7, 1.76))]
    for i in range(3): y = -12.4 + 1.05 * i; z = .6 * (i + 1); p.box((5.7, 1.25, .3), mt, T((0, y + .1, z - .15)), .06); p.box((5.6, 1.0, z - .28), md, T((0, y + .2, (z - .28) / 2)), 0); p.box((4.9, .1, .16), "WP_GlowCyan", T((0, y - .32, z - .4)), 0)
    p.box((4.2, 4.2, .2), mt, T((0, 0, .1)), .05); [p.beam((3.8 * math.cos(a) + b * math.sin(a), 3.8 * math.sin(a) + b * math.cos(a), .1), (10 * math.cos(a) + b * math.sin(a), 10 * math.sin(a) + b * math.cos(a), .1), .3, .2, c, up=Z1, bevel=0) for a in (0, math.pi / 2, math.pi, -math.pi / 2) for b, c in ((-.5, "WP_Gold"), (.5, "WP_Red"))]
    p.object(ID, SZ, r)
    for k, (n, ra, w) in enumerate((("A", 3.2, .36), ("B", 7.0, .4))):
        q = Part(); q.lathe([(ra, PT - .12), (ra, PT + .05), (ra + w, PT + .05), (ra + w, PT - .12)], "WP_GlowRing" + n, Matrix(), 40, True); q.object(ID + ("_RING_CYAN", "_RING_MAGENTA")[k], SZ, r)
        e = material("WP_GlowRing" + n).node_tree.nodes["Principled BSDF"].inputs["Emission Strength"]
        for i in range(13): e.default_value = 1.15 if (i + k) % 2 else .3; e.keyframe_insert("default_value", frame=1 + i * 30)
    c = Part(); c.cyl(9.7, PT, "WP_Wood", T((0, 0, PT / 2)), 16, 0); c.cyl(10.4, .9, "WP_Wood", T((0, 0, .45)), 16, 0); [c.box((5.7, 1.05, .6 * (i + 1)), "WP_Wood", T((0, -12.4 + 1.05 * i, .3 * (i + 1))), 0) for i in range(3)]; [c.box((.7, 3.4, 1.6), "WP_Wood", T((s * 3.15, -11.2, .8)), 0) for s in (-1, 1)]; [c.box((4.2, 3, 1.1), "WP_Wood", R(math.pi / 4 + i * math.pi / 2, 4, "Z") @ T((11.2, 0, .55)), 0) for i in range(4)]; raw(c, ID, r); return r
def console(parent=None, loc=(0, 11.4, 0)):
    ID = W_ + "TECH_FUEL_CONSOLE_V01"; r = empty(ID, parent, loc); p = Part(42); mt, md, cy, mg = "WP_Metal", "WP_MetalDark", "WP_GlowCyan", "WP_GlowMagenta"; H = 14.4
    p.box((6.6, 4.9, 2.4), "WP_Gold", T((0, 0, 1.2)), .14); [bolts(p, SF(0, -2.45, 1.2) @ R(k, 4, "Y") if k == 0 else SF(0, 2.45, 1.2) @ R(k, 4, "Y"), [(x, y) for x in (-2.7, 2.7) for y in (-.7, .7)], .22) for k in (0, math.pi)]
    p.box((5.9, 4.4, .8), mt, T((0, 0, 2.7)), .14); p.box((5.4, 3.9, H - 2.8), mt, T((0, 0, (H + 2.8) / 2)), .16); p.box((6.1, 4.6, 1.0), mt, T((0, 0, H + .3)), .16); p.box((2.9, 1.9, .5), cy, T((0, 0, H + 1.0)), .14)
    [p.stud("WP_Gold", T((x * 2.5, y * 1.8, H + .8)), .3, .24, 8) for x in (-1, 1) for y in (-1, 1)]
    f = SF(0, -1.95, 8.7); slab(p, rrect(3.9, 8.9, .5, 3), .22, md, f); slab(p, rrect(3.5, 8.5, .42, 3), .1, cy, f @ T((0, 0, .2))); slab(p, rrect(3.1, 8.1, .32, 3), .1, "WP_Screen", f @ T((0, 0, .26))); g = f @ T((0, 0, .36))
    bolts(p, f, [(x, y) for x in (-2.35, 2.35) for y in (-5, 5)], .16)
    P = [(-.95, 2.2), (-.35, 2.8), (.05, 2.45), (.8, 3.25)]; [p.beam(g @ V((*a, .03)), g @ V((*b, .03)), .2, .06, cy, up=V((0, 1, 0)), bevel=0) for a, b in zip(P, P[1:])]; slab(p, [(1.1, 3.55), (.4, 3.4), (.95, 2.85)], .06, cy, g)
    for i in range(3): p.box((2.1, .5, .05), md, g @ T((0, 1.25 - .72 * i, .02)), 0)
    for i, z in enumerate((11.9, 10.7)): p.box((.1, 1.0 if i == 0 else 2.1, .8 if i == 0 else .28), cy if i == 0 else mg, T((2.73, -.8 if i == 0 else 0, z)), 0)
    p.box((.1, 1.2, .28), mg, T((2.73, .9, 12.1)), 0); p.box((.1, 1.5, .28), mg, T((2.73, .3, 10.1)), 0)
    for z in (6.6, 4.6): m = T((2.7, .2, z)) @ YB; p.lathe([(0, 0), (.75, 0), (.75, .3), (.55, .4), (.55, .75), (0, .75)], "WP_Gold", m, 10)
    m = T((-2.7, 0, 8.6)) @ R(-math.pi / 2, 4, "Y") @ R(-math.pi / 2, 4, "Z"); slab(p, rrect(2.6, 7.6, .3, 2), .18, md, m); [p.box((1.6, .22, .12), "WP_Dark", m @ T((0, y, .2)), 0) for y in (2.7, 2.2, 1.7, 1.2, -1.6, -2.1, -2.6)]; p.box((.3, 1.1, .3), "WP_Gold", m @ T((.8, -.2, .25)), .05)
    m = SF(0, 1.95, 0) @ R(math.pi, 4, "Y"); slab(p, rrect(3.9, 3.0, .25, 2), .2, md, m @ T((0, 11.6, 0))); bolts(p, m @ T((0, 11.6, .18)), [(x, y) for x in (-1.6, 1.6) for y in (-1.15, 1.15)], .16); vent(p, m @ T((0, 5.6, 0)), 3.2, 2.2); p.object(ID, SZ, r)
    for i in range(3):                                       # fuel bars grow from the left, then start again
        b = Part(); b.box((2.0, .42, .06), (cy, "WP_White", mg)[i], T((1.0, 0, 0)), 0); o = b.object(ID + f"_BAR_{i + 1}", SZ, r); o.matrix_basis = g @ T((-1.0, 1.25 - .72 * i, .08)); keys(o, "scale", [(1, .12), (1 + 60 + 50 * i, .12), (150 + 50 * i, 1), (330, 1), (1 + LOOP, .12)], 0); o.animation_data.action.name = o.name + "_FILL"
    q = Part(); arc(q, .42, .72, 0, PI2 * .9999, 0, .06, mg, Matrix(), 16); [q.box((.24, .3, .06), mg, R(PI2 * i / 8, 4, "Z") @ T((0, .82, .03)), 0) for i in range(8)]; q.cyl(.2, .06, mg, T((0, 0, .03)), 8, 0); o = q.object(ID + "_GEAR", SZ, r); o.matrix_basis = g @ T((0, -2.5, .02)); o.rotation_mode = "XYZ"
    h = empty(ID + "_GEAR_MOUNT", r); h.matrix_basis = g @ T((0, -2.5, .02)); o.parent = h; o.matrix_basis = Matrix(); spin(o, 2, 2, "_SPIN"); col(ID, r, [((0, 0, 1.2), (6.6, 4.9, 2.4)), ((0, 0, 8.6), (5.8, 4.4, 13.2))]); return r
def cell(parent=None, loc=(0, 0, 0)):
    """Crystal fuel cell; the magenta crystal is the fuel level."""
    ID = W_ + "TECH_FUEL_INDICATOR_V01"; r = empty(ID, parent, loc); p = Part(43); p.box((3.0, 3.0, .55), "WP_Metal", T((0, 0, .27)), .1) if not parent else None
    p.lathe([(0, .4), (1.45, .4), (1.45, .95), (1.3, 1.1), (1.3, 1.75), (1.15, 1.85), (0, 1.85)], "WP_Gold", Matrix(), 14); p.lathe([(0, 5.6), (1.15, 5.6), (1.35, 5.75), (1.35, 6.5), (1.15, 6.7), (.85, 6.75), (.85, 7.1), (0, 7.1)], "WP_Gold", Matrix(), 14); [p.stud("WP_Gold", R(PI2 * i / 6, 4, "Z") @ T((1.33, 0, 6.12)) @ YB, .16, .12, 6) for i in range(6)]
    for i in range(3): a = PI2 * i / 3 + .5; p.box((.2, .2, 3.9), "WP_Metal", T((1.05 * math.cos(a), 1.05 * math.sin(a), 3.7)), 0)
    p.lathe([(0, 7.0), (.55, 7.05), (.8, 8.1), (0, 10.0)], "WP_GlowCyan", Matrix(), 6); [p.lathe([(0, 7.0), (.24, 7.05), (.28, 7.6), (0, 8.2)], "WP_GlowCyan", T((.6 * math.cos(a), .6 * math.sin(a), 0)), 5) for a in (.4, 2.5, 4.6)]; p.object(ID, SZ, r)
    g = Part(); g.lathe([(1.0, 1.8), (1.0, 5.65)], "WP_Glass", Matrix(), 14); g.object(ID + "_GLASS", SZ, r); f = Part(); f.lathe([(0, 0), (.42, .55), (.66, 1.7), (.4, 2.9), (0, 3.6)], "WP_GlowMagenta", Matrix(), 6); o = f.object(ID + "_LEVEL", SZ, r, (0, 0, 1.9)); keys(o, "scale", [(1, 1), (120, .15), (300, 1), (1 + LOOP, 1)], 2); o.animation_data.action.name = o.name + "_REFILL"; col(ID, r, [((0, 0, 3.6), (2.8, 2.8, 7.2))]); return r
def hoses(p):
    a, b = V((3.4, 11.6, 6.6)), V((3.4, 11.6, 4.6)); X, Y = CX, CY
    tube(p, [a, a + V((1.0, 0, .1)), a + V((2.1, 0, -.4)), (6.5, 11.4, 5.0), (7.1, 11.1, 3.6), (7.3, 10.6, 2.4), (7.6, 10.0, 1.5), (X - .5, Y + .7, 1.15)], .42, "WP_MetalDark", segs=8); tube(p, [b, b + V((.8, 0, 0)), b + V((1.5, -.4, -.5)), (5.6, 10.6, 2.9), (6.0, 9.9, 2.2), (6.7, 9.1, 1.9), (X - 1.0, Y, 1.6)], .26, "WP_Gold", segs=7)
    for q, d in ((a + V((1.1, 0, .1)), V((1, 0, 0))), (V((7.05, 11.15, 3.7)), V((.35, -.25, -1)))): p.lathe([(.4, -.16), (.55, -.13), (.55, .13), (.4, .16)], "WP_Gold", T(q) @ d.to_track_quat("Z", "Y").to_matrix().to_4x4(), 8)
def jetpack(parent, loc):
    ID = W_ + "TECH_CHARGING_ARM_V01_JETPACK"; p = Part(44); st, md = "WP_Steel", "WP_MetalDark"
    for s in (-1, 1):
        m = T((s * 1.5, 0, 0)); p.lathe([(.95, -1.7), (1.05, -1.6), (1.05, 1.3), (.95, 1.4)], st, m, 14); p.lathe([(1.0, 1.25), (1.12, 1.3), (1.1, 1.75), (.8, 2.25), (.35, 2.45), (0, 2.45)], "WP_Gold", m, 14); p.lathe([(0, 2.4), (.28, 2.4), (.28, 2.75), (.2, 2.85), (0, 2.85)], md, m, 8)
        p.lathe([(1.03, -.95), (1.12, -.92), (1.12, -.6), (1.03, -.57)], "WP_GlowMagenta", m, 14); p.lathe([(1.0, -1.0), (1.1, -1.05), (1.08, -1.6), (.7, -1.95), (0, -1.95)], "WP_Gold", m, 14); p.lathe([(.42, -1.9), (.5, -2.15), (.82, -2.85), (.7, -2.85), (.3, -2.1), (0, -2.1)], "WP_Dark", m, 12)
    p.box((1.5, 1.5, 2.9), md, T((0, 0, 0)), .16); p.box((1.0, .3, 2.0), "WP_Dark", T((0, -.85, .1)), .08); [p.box((.4, .12, .26), c, T((.12, -1.02, z)), 0) for c, z in (("WP_Green", .8), ("WP_Green", .35), ("WP_Yellow", -.1), ("WP_Red", -.55))]; [p.box((4.4, .35, .4), md, T((0, .85, z)), .06) for z in (.85, -.45)]
    return p.object(ID, SZ, parent, loc)
def arm(parent=None, loc=(0, 0, 0), turn=0.0):
    """Post swivel, shoulder and wrist joints; the arm reaches along local +X."""
    ID = W_ + "TECH_CHARGING_ARM_V01"; r = empty(ID, parent, loc, turn); mt, md = "WP_Metal", "WP_MetalDark"; L, al = 7.0, math.radians(33); p = Part(45)
    p.box((3.4, 3.4, .7), mt, T((0, 0, .35)), .12); p.lathe([(0, .7), (1.45, .7), (1.45, 1.2), (1.3, 1.35), (0, 1.35)], "WP_Gold", Matrix(), 12); bolts(p, T((0, 0, .7)), [(x, y) for x in (-1.35, 1.35) for y in (-1.35, 1.35)], .2); p.object(ID, SZ, r)
    b = Part(46); b.box((1.9, 1.7, 4.9), mt, T((0, 0, 3.75)), .16); b.box((.3, 1.2, 2.6), md, T((-.95, 0, 3.6)), .05); [b.box((1.5, .55, 2.0), mt, T((0, s * .92, AZ - .75)), .12) for s in (-1, 1)]; [b.cyl(.88, .55, mt, T((0, s * .92, AZ)) @ XF, 14, .06) for s in (-1, 1)]; [b.cyl(.45, .2, "WP_Gold", T((0, s * 1.26, AZ)) @ XF, 8, .04) for s in (-1, 1)]
    y = b.object(ID + "_SWIVEL", SZ, r); shot(y, 2, [(1, 0), (40, -42), (130, -42), (170, 0)], "_SERVE")
    u = V((math.cos(al), 0, math.sin(al))); w = u * L; n = V((-u.z, 0, u.x)); q = Part(47); q.cyl(.86, 1.1, md, XF, 14, .06); q.beam(u * .5, w - u * .5, 1.05, 1.15, mt, up=n, bevel=.14); q.beam(u * 1.8, w - u * 1.9, 1.2, .55, md, up=n, bevel=.06); [q.cyl(.78, .42, mt, T(w + V((0, s * .74, 0))) @ XF, 12, .06) for s in (-1, 1)]; [q.cyl(.36, .16, "WP_Gold", T(w + V((0, s * 1.02, 0))) @ XF, 8, .03) for s in (-1, 1)]; [q.beam(w - u * 1.4 + V((0, s * .74, 0)), w + V((0, s * .74, 0)), .4, 1.0, mt, up=n, bevel=.06) for s in (-1, 1)]
    q.cyl(.3, 2.4, md, T(u * 2.5 + n * .85) @ u.to_track_quat("Z", "Y").to_matrix().to_4x4(), 8, .04); q.cyl(.17, 2.2, "WP_Steel", T(u * 4.5 + n * .85) @ u.to_track_quat("Z", "Y").to_matrix().to_4x4(), 8, 0); [q.box((.5, .5, .6), mt, T(u * k + n * .75), .06) for k in (1.3, 5.5)]
    tube(q, [u * 1.2 - n * .5, u * 1.5 - n * 1.1, u * 2.7 - n * 1.6, u * 4.3 - n * 1.5, u * 5.4 - n * 1.0, u * 5.7 - n * .5], .17, "WP_Gold", segs=6)
    o = q.object(ID + "_SHOULDER", SZ, y, (0, 0, AZ)); shot(o, 1, [(1, 0), (40, 0), (75, 54), (100, 54), (130, 0), (170, 0)], "_SERVE")
    g = Part(48); g.cyl(.74, .98, md, XF, 12, .05); g.box((1.5, .9, .9), mt, T((.8, 0, -.1)), .1); g.box((.5, 1.9, 2.0), mt, T((1.35, .5, -.1)), .1); g.box((5.6, .4, .6), mt, T((4.0, 1.4, .2)), .08); [g.box((.45, 1.5, .5), mt, T((6.65, .75, z)), .08) for z in (.75, -.35)]; g.box((.45, .4, 1.6), mt, T((6.65, 1.4, .2)), .08); [g.box((.3, .45, .5), mt, T((6.5, -.05, z)), .05) for z in (.75, -.35)]
    k = g.object(ID + "_WRIST", SZ, o, w); shot(k, 1, [(1, 0), (40, 0), (75, -54), (100, -54), (130, 0), (170, 0)], "_SERVE"); jetpack(k, (4.0, 0, 0)); col(ID, r, [((0, 0, 4.2), (2.4, 2.4, 8.4)), ((0, 0, .35), (3.4, 3.4, .7))]); return r
def station():
    ID = W_ + "TECH_JETPACK_STATION_V01"; r = empty(ID); pad(r); console(r); cell(r, (CX, CY, .9)); arm(r, (AX, AY, 0), ATURN); p = Part(49); hoses(p); p.beam((-10.0, AY, .45), (-11.0, AY, .45), 2.6, .7, "WP_Metal", up=Z1, bevel=.08); p.object(ID, SZ, r); return r
def cannon_target(): r = empty(W_ + "BUBBLE_CANNON_TARGET_V01"); cannon(r); target(r, (8.6, -2.0, .82)); return r


B_, H_ = "BUBBLE_", "TECH_"
def one(f, lab, cu, det=()): return lambda: (f(), lab, cu, [W_ + d for d in det])[1:]
CL = {"Muzzle": (0, -6.6, PV + 1.5), "Pressure gauge": (2.2, -.1, PV + 2), "Sight glass": (-2, -.5, PV + 1.5), "Carry handle": (0, -.4, PV + 3.2), "Grip": (-3.3, 3.6, PV + .3), "Tilt joint": (-3.6, 0, PV), "Swivel": (-1.2, -1.2, 3.3)}
ALL = {
    B_ + "CANNON_TARGET_V01": one(cannon_target, {**CL, "Target": (8.6, -2.5, 8.4), "Life ring": (8.6, -5.2, .9)}, {"Gauge and band": ((1.8, -.6, PV + 1.6), (.8, -.8, .7), 5), "Breech and hose": ((0, 4.6, PV - .6), (.8, .7, .1), 6), "Tilt joint": ((-3, 0, PV - 1), (-1, -.4, .2), 5), "Pedestal bolts": ((0, -2.4, 1.6), (.4, -1, .6), 6), "Target face": ((8.6, -2, 7.4), (-.3, -1, .1), 7), "Chains and ring": ((8.6, -2, 2), (-.4, -1, .4), 7)}, (B_ + "PEDESTAL_V01", B_ + "PEDESTAL_V01_YAW", B_ + "BARREL_V01", B_ + "TARGET_RING_V01")),
    B_ + "PEDESTAL_V01": one(pedestal, {"Yoke": (-3, -.9, 5.4), "Swivel collar": (0, -1.6, 3.3), "Gold ring": (1, -2.7, 1.4), "Base plate": (-2.4, -3.5, .5)}, {"Swivel": ((0, -1, 2.6), (.3, -1, .4), 5)}, (B_ + "PEDESTAL_V01", B_ + "PEDESTAL_V01_YAW")),
    B_ + "BARREL_V01": one(barrel, {"Muzzle": (0, -6.8, 1.6), "Gauge": (2.1, -.2, 1.9), "Sight glass": (-2.1, -.5, 1.5), "Carry handle": (0, .4, 3.3), "Grip": (-3.3, 3.6, .2), "Rivets": (1.4, -1.6, -2)}, {"Gauge": ((2, -.1, 1.8), (.9, -.5, .8), 3), "Muzzle": ((0, -6, 0), (.5, -1, .2), 5), "Breech and hose": ((0, 4.6, -.6), (.8, .8, .1), 5)}, (B_ + "BARREL_V01", B_ + "BARREL_V01_NEEDLE")),
    B_ + "TARGET_RING_V01": one(target, {"Star": (0, 0, 10.9), "Bullseye": (0, -.6, 6.6), "Chains": (-1.7, -1, 3), "Life ring": (2.4, -2, .4)}, {"Star": ((0, 0, 10.2), (.4, -1, .3), 3.6), "Chains": ((-1.6, -.8, 2.4), (-.5, -1, .3), 4.5), "Bullseye": ((0, -.4, 6.6), (.4, -1, .2), 6)}),
    B_ + "PROJECTILE_V01": one(bubble, {"Highlight": (-.3, -.7, .8), "Glowing core": (0, 0, 0), "Trail bubble": (.7, 1.5, -.7)}, {"Bubble": ((0, 0, 0), (-.3, -1, .4), 3)}, (B_ + "PROJECTILE_V01", B_ + "PROJECTILE_V01_GLOW")),
    H_ + "JETPACK_STATION_V01": one(station, {"Fuel console": (-2, 9.2, 13), "Charging arm": (-9.6, 1.6, 9.8), "Jetpack": (-6.4, 4.4, 10.4), "Magenta ring": (5.2, -5, 1.9), "Cyan ring": (-2.4, -2.3, 1.9), "Entry steps": (0, -12.4, .6), "Fuel crystal": (CX, CY, 10)}, {"Screen": ((0, 9.3, 8.7), (.2, -1, .1), 10), "Jetpack": ((-6.3, 5.4, 11), (.3, -1, .1), 9), "Arm joint": ((AX, AY, 7), (-.5, -1, .4), 7), "Fuel cell and hoses": ((7, 10, 5), (1, -.4, .3), 11), "Steps and glow": ((0, -11.4, 1), (.4, -1, .6), 9), "Rear panels": ((0, 13.4, 8), (.4, 1, .2), 15)}, (H_ + "LAUNCH_PAD_V01", H_ + "FUEL_CONSOLE_V01", H_ + "CHARGING_ARM_V01_JETPACK", H_ + "FUEL_INDICATOR_V01")),
    H_ + "LAUNCH_PAD_V01": one(pad, {"Magenta ring": (5.2, -5, 1.9), "Cyan ring": (-2.4, -2.3, 1.9), "Entry steps": (0, -12.4, .6), "Anchor foot": (8.8, -8.8, 1)}, {"Steps": ((0, -11.4, 1), (.4, -1, .6), 9), "Deck studs and ring": ((4.5, -4.5, 1.8), (.3, -1, .9), 6), "Anchor foot": ((8.4, -8.4, 1), (.6, -1, .7), 6)}, (H_ + "LAUNCH_PAD_V01", H_ + "LAUNCH_PAD_V01_RING_CYAN", H_ + "LAUNCH_PAD_V01_RING_MAGENTA")),
    H_ + "FUEL_CONSOLE_V01": one(lambda: console(None, (0, 0, 0)), {"Status light": (0, -.8, 15.6), "Trend arrow": (.6, -2.4, 11.8), "Fuel bars": (-.6, -2.4, 9.4), "Gear": (0, -2.4, 6.2), "Gold base": (-2, -2.5, 1.2), "Hose ports": (3.3, .2, 5.6)}, {"Screen": ((0, -2, 8.7), (.2, -1, .1), 9.5), "Side lights": ((2.8, 0, 10.6), (1, -.3, .2), 6), "Rear panels": ((0, 2, 8.4), (.4, 1, .2), 11)}, (H_ + "FUEL_CONSOLE_V01", H_ + "FUEL_CONSOLE_V01_GEAR", H_ + "FUEL_CONSOLE_V01_BAR_1")),
    H_ + "CHARGING_ARM_V01": one(arm, {"Shoulder joint": (0, -1.3, AZ), "Wrist joint": (5.9, -1, AZ + 3.8), "Hydraulic ram": (2.2, 0, 10.2), "Jetpack": (8.4, -1, 12), "Swivel base": (0, -1.4, 1), "Gold hose": (3.8, 0, 8)}, {"Shoulder": ((0, 0, 7.6), (-.4, -1, .3), 5), "Jetpack": ((9.8, 0, 11.4), (.2, -1, .1), 8), "Clamp": ((10, 1, 11.4), (.3, 1, .5), 8)}, (H_ + "CHARGING_ARM_V01_SWIVEL", H_ + "CHARGING_ARM_V01_SHOULDER", H_ + "CHARGING_ARM_V01_WRIST", H_ + "CHARGING_ARM_V01_JETPACK")),
    H_ + "FUEL_INDICATOR_V01": one(cell, {"Crystal": (0, 0, 9), "Glass tube": (-.9, -.5, 4.6), "Fuel level": (0, 0, 3.6), "Gold collar": (1.2, -.6, 6.1)}, {"Fuel crystal": ((0, 0, 3.8), (.3, -1, .2), 5), "Top crystal": ((0, 0, 7.8), (.3, -1, .4), 4.5)}, (H_ + "FUEL_INDICATOR_V01", H_ + "FUEL_INDICATOR_V01_LEVEL")),
}
if __name__ == "__main__":
    want = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    for k, f in ALL.items():
        if want and k not in want: continue
        ID = W_ + k; new_scene(); lab, cu, det = f(); s = bpy.context.scene; s["labels"], s["closeups"], s["detached"] = json.dumps(lab), json.dumps(cu), json.dumps(det); s.frame_start, s.frame_end = 1, LOOP; s.frame_set(1)
        m = [o for o in s.objects if o.type == "MESH" and not o.hide_render]; assert all(o.data.uv_layers for o in m); miss = [d for d in det if d not in s.objects]; assert not miss, miss
        print("ASSET", ID, "tris", sum(tris(o) for o in m), {o.name[10:]: tris(o) for o in m if tris(o) > 3000})
        bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", ID + ".blend"))
