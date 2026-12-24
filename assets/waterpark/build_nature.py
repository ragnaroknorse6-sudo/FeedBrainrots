"""Stage 8: plants, crystals, park props and sky pieces (PDF pages 23 to 25). Fronts face -Y; z = 0 is the ground or the water line."""
import sys, os, json, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import build_social as so
from build_social import *
SZ = so.SZ = "DECORATION"; W_ = "WATERPARK_ENV_"; PI2 = 2 * math.pi; RG = random.Random
def flat(o): o.data.polygons.foreach_set("use_smooth", [False] * len(o.data.polygons)); return o
def pol(a, r=1.0, z=0.0): return V((r * math.cos(a), r * math.sin(a), z))
def facets(p, t, mats, rng, xf=Matrix()):
    """Adds a mesh with each face in a random shade, for hand-cut foliage."""
    G = {}; [G.setdefault(rng.choice(mats), []).append([v.co.copy() for v in f.verts]) for f in t.faces]
    for m, fs in G.items(): b = bmesh.new(); [b.faces.new([b.verts.new(c) for c in f]) for f in fs]; b.normal_update(); p._add(b, m, xf, 0)
    t.free()
def ball(p, c, r, mats, rng, sub=2, sq=1.0, cut=None):
    t = bmesh.new(); bmesh.ops.create_icosphere(t, subdivisions=sub, radius=r)
    for v in t.verts:
        v.co *= rng.uniform(.93, 1.05); v.co.z *= sq
        if cut is not None: v.co.z = max(v.co.z, cut)
    bmesh.ops.dissolve_degenerate(t, dist=1e-4, edges=t.edges[:]); t.normal_update(); facets(p, t, mats, rng, T(c) @ R(rng.uniform(0, 6), 4, "Z"))
def leaf(p, m, w, l, mat, up=.16):
    """Closed diamond leaf, tip along local +Y, ridge up +Z."""
    t = bmesh.new(); a, b, c, d = [t.verts.new(q) for q in ((0, 0, 0), (w / 2, l * .45, 0), (0, l, 0), (-w / 2, l * .45, 0))]; u, n = t.verts.new((0, l * .45, up * l)), t.verts.new((0, l * .45, -.04))
    for x, y in ((a, b), (b, c), (c, d), (d, a)): t.faces.new((x, y, u)); t.faces.new((y, x, n))
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, m, 0)
def limb(p, pts, rs, mat, n=8, lobe=None):
    """Tapering trunk or branch through points; lobe(i, a) swells a ring outwards for root flare."""
    t = bmesh.new(); L = []; e = V((0, 0, 1)); m = Matrix.Identity(3)
    for i, (q, r) in enumerate(zip(pts, rs)):
        q = V(q); d = (V(pts[min(i + 1, len(pts) - 1)]) - V(pts[max(i - 1, 0)])).normalized(); m = e.rotation_difference(d).to_matrix() @ m; e = d; L.append([t.verts.new(q + m @ pol(PI2 * k / n, r * (lobe(i, k) if lobe else 1))) for k in range(n)])
    [t.faces.new((a[k], a[(k + 1) % n], b[(k + 1) % n], b[k])) for a, b in zip(L, L[1:]) for k in range(n)]; t.faces.new(L[0]); t.faces.new(L[-1]); bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, Matrix(), 2)
GREENS = ("WP_Leaf", "WP_Leaf", "WP_LeafLight", "WP_LeafDark")


# ---- plants
def tree(size="A", parent=None, loc=(0, 0, 0), turn=0.0, k=1.0):
    ID = W_ + "TREE_V01_" + size; p = Part(51); rng = RG(5 if size == "A" else 9); big = size == "A"; H = 10.5 if big else 6.6; r = 1.15 if big else .8; n = 10
    lobe = lambda i, k_: (1.0 + (.5, .24, .06)[i] * (k_ % 2 == 0) - (.25, .1, 0)[i] * (k_ % 2)) if i < 3 else 1
    limb(p, [(0, 0, -.3), (0, 0, .7), (.05, 0, 2.0), (.1, .05, H * .6), (0, 0, H)], [r * 1.75, r * 1.3, r * 1.05, r * .85, r * .8], "WP_Bark", n, lobe)
    A = [math.radians(a) for a in ((40, 140, 225, 320) if big else (20, 145, 265))]; q, z0 = (4.9, 11.3) if big else (3.1, 7.4)
    for i, a in enumerate(A): limb(p, [(0, 0, H * .5 + .3 * i), pol(a, q * .35, H * .66 + .3 * i), pol(a, q * .8, z0 - .6)], [r * .62, r * .45, r * .36], "WP_Bark", 6)
    ball(p, (0, 0, 15.6 if big else 10.0), 5.1 if big else 3.4, GREENS, rng)
    for i, a in enumerate(A): ball(p, pol(a, q, z0 + (.3, -.3)[i % 2]), (3.2 if big else 2.1) * rng.uniform(.95, 1.06), GREENS, rng)
    o = flat(p.object(ID, SZ, parent, loc)); o.rotation_euler.z = turn; o.scale = (k,) * 3; c = Part(); c.cyl(r * 1.15, H, "WP_Bark", T((0, 0, H / 2)), 8, 0); raw(c, ID, o); return o
def bush(parent=None, loc=(0, 0, 0), k=1.0):
    ID = W_ + "BUSH_V01"; p = Part(52); rng = RG(4); ball(p, (0, 0, 1.15), 2.75, ("WP_Bush", "WP_Bush", "WP_BushLight"), rng, 2, .86, -1.2)
    for i in range(26):                                      # leaf pairs spread evenly over the dome
        z = .05 + .93 * (i + .5) / 26; a = i * 2.39996; d = V((math.sqrt(1 - z * z) * math.cos(a), math.sqrt(1 - z * z) * math.sin(a), z)); q = V((d.x * 2.68, d.y * 2.68, 1.15 + d.z * 2.3)); f = d.to_track_quat("Z", "Y").to_matrix().to_4x4()
        for s in (-1, 1): leaf(p, T(q) @ f @ R(s * .75 + i, 4, "Z") @ R(.45, 4, "X"), .62, 1.0, "WP_BushLeaf")
    o = flat(p.object(ID, SZ, parent, loc)); o.scale = (k,) * 3; c = Part(); c.cyl(2.3, 2.8, "WP_Bush", T((0, 0, 1.4)), 8, 0); raw(c, ID, o); return o
def flowers(parent=None, loc=(0, 0, 0), k=1.0, turn=0.0):
    ID = W_ + "FLOWERS_V01"; p = Part(53)
    for i in range(9): a = PI2 * i / 9; leaf(p, T(pol(a, .15)) @ R(a - math.pi / 2, 4, "Z") @ R(.45 + .35 * (i % 2), 4, "X"), .55, 1.75 - .3 * (i % 2), "WP_Stem", .1)
    for i, (a, d, h, c) in enumerate(((.2, .95, 2.3, "WP_Yellow"), (1.3, .85, 2.7, "WP_White"), (2.5, 1.0, 2.35, "WP_Pink"), (3.6, .9, 2.1, "WP_White"), (4.6, .95, 2.25, "WP_Pink"), (5.5, .15, 3.05, "WP_Pink"), (5.4, 1.05, 1.75, "WP_Yellow"))):
        e = pol(a, d, h); n = (pol(a, .5 * min(1, d)) + V((0, -.25, 1))).normalized(); limb(p, [pol(a, .1), pol(a, d * .45, h * .6), e], [.09, .08, .07], "WP_Stem", 4); m = T(e) @ n.to_track_quat("Z", "Y").to_matrix().to_4x4() @ R(i, 4, "Z"); N = 6
        for s in range(N): leaf(p, m @ R(PI2 * s / N, 4, "Z") @ R(.12, 4, "X"), .48, .7, c, .1)
        p.lathe([(.24, .02), (.2, .17), (0, .24)], "WP_Gold" if c != "WP_Yellow" else "WP_Orange", m, 6)
    o = p.object(ID, SZ, parent, loc); o.scale = (k,) * 3; o.rotation_euler.z = turn; return o
def vine(parent=None, loc=(0, 0, 0), turn=0.0, k=1.0):
    """Creeper that starts on the grass, bends over the lip at y = 0 and hangs down the face towards -Y."""
    ID = W_ + "VINE_V01"; p = Part(54); rng = RG(8)
    for x, L in ((-1.5, 5.6), (-.4, 8.6), (.8, 7.0), (1.8, 4.2)):
        P = [V((x * .7, 1.5, .1)), V((x * .85, .2, .2)), V((x, -.45, -.35))]; n = max(3, round(L / 1.2)); P += [V((x + .3 * math.sin(j * 1.7 + x), -.6 - .1 * math.sin(j * 1.1), -.35 - L * (j + 1) / n)) for j in range(n)]
        limb(p, P, [.16] * 3 + [.15 - .08 * j / n for j in range(n)], "WP_Stem", 5)
        for a, b in zip(P, P[1:]):
            for u in (.25, .75):
                for s in (-1, 1): q = a.lerp(b, u); top = a.y > .1; m = T(q) @ (R(s * 1.2, 4, "Z") @ R(.2, 4, "X") if top else Matrix(((1, 0, 0, 0), (0, 0, -1, 0), (0, 1, 0, 0), (0, 0, 0, 1))) @ R(math.pi - s * rng.uniform(.6, 1.1), 4, "Z") @ R(.25, 4, "X")); leaf(p, m, .7, rng.uniform(.85, 1.15), rng.choice(("WP_BushLight", "WP_BushLeaf", "WP_Leaf")), .14)
    o = flat(p.object(ID, SZ, parent, loc)); o.rotation_euler.z = turn; o.scale = (k,) * 3; return o


# ---- crystals and rock
def gem(p, at, d, h, r, mats, rng):
    """Six-sided prism that widens to a shoulder and ends in an off-centre point."""
    m = T(at) @ V(d).normalized().to_track_quat("Z", "Y").to_matrix().to_4x4() @ R(rng.uniform(0, 1), 4, "Z"); t = bmesh.new(); L = [[t.verts.new(pol(PI2 * i / 6, r * q, h * z + (r * .16 * math.cos(i * 2.1) if z > .5 else 0))) for i in range(6)] for q, z in ((.72, -.05), (1, .68))]; e = t.verts.new((r * .12, 0, h))
    [t.faces.new((L[0][i], L[0][(i + 1) % 6], L[1][(i + 1) % 6], L[1][i])) for i in range(6)]; [t.faces.new((L[1][i], L[1][(i + 1) % 6], e)) for i in range(6)]; t.faces.new(L[0][::-1]); t.normal_update()
    G = [[v.co.copy() for v in f.verts] for f in t.faces]; pts = [m @ v.co for v in t.verts]; t.free()
    for i, f in enumerate(G): b = bmesh.new(); b.faces.new([b.verts.new(c) for c in f]); b.normal_update(); p._add(b, mats[(i + (i > 5)) % 3 == 0], m, 0)
    p.lathe([(r * .68, -.12 * r), (r * 1.15, -.1 * r), (r * 1.1, .28 * r), (r * .74, .34 * r)], "WP_RockDark", m, 8); return pts
def solid(o, name, parent):
    """Collider made of the same convex stones."""
    c = bpy.data.objects.new(name + "_COL", o.data.copy()); bpy.data.collections["COLLISION_MESHES"].objects.link(c); c.parent = parent; c.data.materials.clear(); c.display_type = "WIRE"; c.hide_render = True
SPIKES = ((0, 0, 0, 0, 8.2, 1.35), (-1.9, .2, -.55, .1, 4.9, .85), (1.8, .3, .5, .12, 5.3, .9), (.7, -1.6, .2, -.55, 3.3, .65), (-1.1, -1.5, -.3, -.5, 2.7, .55), (.2, 1.7, .05, .6, 4.2, .75))
def crystals(kind, parent=None, loc=(0, 0, 0), turn=0.0, k=1.0, tilt=0.0):
    ID = W_ + f"CRYSTAL_{kind}_V01"; p = Part(55); rng = RG(3 if kind == "CYAN" else 6); mats = ("WP_CrystalSky", "WP_CrystalCyanPale") if kind == "CYAN" else ("WP_CrystalViolet", "WP_CrystalVioletPale")
    c = Part()
    for x, y, dx, dy, h, r in SPIKES:
        q = gem(p, (x, y, .05), (dx, dy, 1), h * rng.uniform(.92, 1.08), r, mats, rng); t = bmesh.new(); [t.verts.new(v) for v in q]; bmesh.ops.convex_hull(t, input=t.verts[:]); c._add(t, "WP_Rock", Matrix(), 0)
    o = flat(p.object(ID, SZ, parent, loc)); o.rotation_euler = (0, tilt, turn); o.scale = (k,) * 3; raw(c, ID, o); return o
def crystal_rock():
    ID = W_ + "CRYSTALS_ROCKS_V01"; r = empty(ID); p = Part(56); rng = RG(12); B_ = lambda c, s, y=0.0, t=.8: boulder(p, (c[0], c[1], c[2] + s[2] / 2), s, y, rng, taper=t)
    B_((1.2, 1.4, -.3), (7.4, 6.4, 14.6), .2, .62); B_((-3.4, 1.0, -.3), (6.6, 6.4, 11.4), -.2, .72); B_((4.6, -.2, -.3), (6.2, 6.4, 10.2), .1, .78); B_((-.4, 4.2, -.3), (7.0, 5.2, 9.0), .1, .75); B_((4.6, 3.6, -.3), (5.4, 5.0, 7.6), -.3, .75); B_((-5.0, 4.0, -.3), (5.4, 5.0, 7.0), .3, .75)
    B_((-6.8, -2.4, -.3), (6.0, 5.6, 4.7), .1, .85); B_((6.9, -2.8, -.3), (5.8, 5.4, 4.0), -.1, .85); B_((0, -3.6, -.3), (6.8, 4.8, 5.0), 0, .8); B_((.4, -2.0, 3.2), (4.0, 3.4, 3.4), .2, .75)
    for i in range(9): a = math.radians(192 + 19.5 * i); B_((9.0 * math.cos(a), 6.3 * math.sin(a), -.3), (3.6 * rng.uniform(.85, 1.15), 2.9, rng.uniform(2.2, 3.4)), a + math.pi / 2, .78)
    solid(flat(p.object(ID, "ENVIRONMENT", r)), ID, r); g = Part(57)
    for cx, cy, z, w, d in ((4.6, -.4, 10.0, 2.7, 2.7), (-3.9, .6, 11.15, 2.4, 2.4)):
        grass_cap(g, [(cx + w * math.cos(a) * rng.uniform(.9, 1.1), cy + d * math.sin(a) * rng.uniform(.9, 1.1)) for a in [PI2 * i / 9 for i in range(9)]], z + .25, rng, "WP_Grass", (.7, 2.0), .35, .3); [g.stud("WP_GrassStud", T((cx + x, cy + y, z + .25)), .42, .22, 8) for x, y in ((-1, -.6), (.9, -.9), (.2, .9))]
        for j in range(4): a = 1.3 * j + 1; [leaf(g, T((cx + w * .75 * math.cos(a), cy + d * .75 * math.sin(a), z + .2)) @ R(j + s, 4, "Z") @ R(1.15, 4, "X"), .3, 1.2, "WP_LeafDark", .1) for s in (0, 2.1, 4.2)]
    flat(g.object(ID + "_MOSS", "ENVIRONMENT", r)); crystals("CYAN", r, (-7.6, -2.8, 4.1), .3, .92, -.18); crystals("MAGENTA", r, (7.5, -3.0, 3.4), 2.7, .85, .0)
    return r


# ---- park props
def base(p, m=Matrix()): p.box((3.0, 3.0, .7), "WP_Stone", m @ T((0, 0, .35)), .12); p.lathe([(0, .65), (1.75, .65), (1.25, 2.5), (0, 2.5)], "WP_Stone", m @ R(math.pi / 4, 4, "Z"), 4); [p.stud("WP_Stone", m @ T((x * 1.2, y * 1.2, .7)), .2, .14, 6) for x in (-1, 1) for y in (-1, 1)]
def sign(parent=None, loc=(0, 0, 0)):
    ID = W_ + "SIGNBOARD_V01"; p = Part(58); base(p); p.box((1.05, 1.05, 10.3), "WP_Wood", T((0, 0, 6.6)), .1); p.box((.8, .8, .3), "WP_WoodDark", T((0, 0, 11.8)), .1); r = p.object(ID, SZ, parent, loc); c = Part(); c.box((1.6, 1.6, 11.8), "WP_Wood", T((0, 0, 5.9)), 0); raw(c, ID, r)
    for i, (w, m, z, yaw) in enumerate((("SLIDE", "WP_Mint", 10.3, 128), ("DOCK", "WP_SignPink", 8.3, -35), ("BRIDGE", "WP_Yellow", 6.3, 39))):
        q = Part(60 + i); L = 3.35; slab(q, [(-L + .55, 0), (-L, .85), (L - .8, .85), (L, 0), (L - .8, -.85), (-L, -.85)], .34, m, XF @ T((0, 0, .5)))
        for s in (0, 1): letters(q, w, 1.12, "WP_WoodDark", (XF if s == 0 else R(math.pi, 4, "Z") @ XF) @ T((-.05 if s == 0 else .05, .02, .87 if s == 0 else -.47)), .02, .08, True)
        [q.stud("WP_Steel", XF @ T((0, y, .82)), .13, .1, 6) for y in (-.66, .66)]; o = q.object(ID + "_" + w, SZ, r, (0, 0, z)); o.rotation_euler.y = math.radians((-3, 2, -3)[i]); o["island_rot"] = [0, o.rotation_euler.y, math.radians(yaw)]
        if i == 0: u = math.radians(yaw); o["island_loc"] = [-1.34 * math.sin(u), 1.34 * math.cos(u), z]      # hung on the far side of the post, so it reads from the path
    return r
def fence(parent=None, loc=(0, 0, 0), turn=0.0):
    ID = W_ + "FENCE_V01"; p = Part(63); X = 2.75
    for s in (-1, 1): p.box((.95, .95, 5.0), "WP_Wood", T((s * X, 0, 2.35)), .12); p.box((.75, .75, .2), "WP_WoodDark", T((s * X, 0, 4.9)), .08)
    for y in (-1, 1):
        for i, (a, b) in enumerate(((1.3, 1.2), (3.05, 2.45), (4.05, 4.1))):
            if y > 0 and i == 1: a, b = b, a
            p.beam((-3.5, y * .6, a), (3.5, y * .6, b), .72, .34, "WP_WoodDark" if i == 1 else "WP_Wood", up=V((0, 0, 1)), bevel=.08) if False else p.beam((-3.5, y * .6, a), (3.5, y * .6, b), .34, .72, "WP_WoodDark" if i == 1 else "WP_Wood", up=V((0, 0, 1)), bevel=.08)
            [p.stud("WP_Steel", T((s * X, y * .76, a + (b - a) * (s * X + 3.5) / 7)) @ YF(y), .15, .1, 6) for s in (-1, 1)]
    o = p.object(ID, SZ, parent, loc); o.rotation_euler.z = turn; c = Part(); c.box((7, 1.5, 4.9), "WP_Wood", T((0, 0, 2.45)), 0); raw(c, ID, o); return o
def lantern(parent=None, loc=(0, 0, 0), turn=0.0):
    ID = W_ + "LANTERN_POST_V01"; p = Part(64); base(p); p.box((1.1, 1.1, 10.4), "WP_Wood", T((0, 0, 6.9)), .1); md = "WP_Dark"
    p.box((1.0, 5.2, 1.0), "WP_Wood", T((0, -1.75, 11.5)), .1); p.box((1.35, 1.35, 1.5), md, T((0, 0, 11.45)), .1); p.box((1.25, .8, 1.25), md, T((0, -3.7, 11.5)), .08); p.beam((0, -.4, 8.6), (0, -2.7, 11.1), .7, .6, "WP_Wood", up=V((1, 0, 0)), bevel=.08); [bolts(p, T((s * .68, 0, 11.45)) @ R(s * math.pi / 2, 4, "Y"), [(a, b) for a in (-.45, .45) for b in (-.4, .4)], .13) for s in (-1, 1)]
    tube(p, [(0, -3.7, 10.95), (0, -3.7, 10.7)], .16, md); p.lathe([(.24 + .08 * math.cos(u), .08 * math.sin(u)) for u in (0, 2.1, 4.2)], md, T((0, -3.7, 10.5)) @ R(math.pi / 2, 4, "Y"), 8, True)
    o = p.object(ID, SZ, parent, loc); o.rotation_euler.z = turn; q = Part(65); q.lathe([(.22 + .07 * math.cos(u), .07 * math.sin(u)) for u in (0, 2.1, 4.2)], md, T((0, 0, -.25)) @ XF, 8, True); sq = R(math.pi / 4, 4, "Z")
    q.lathe([(0, -.4), (.25, -.45), (.4, -.7), (1.25, -1.15), (1.25, -1.3), (0, -1.3)], md, sq, 4); q.lathe([(0, -3.0), (1.05, -3.0), (1.15, -3.15), (1.15, -3.3), (0, -3.35)], md, sq, 4); q.box((1.1, 1.1, 1.75), "WP_Glow", T((0, 0, -2.15)), 0); [q.box((.2, .2, 1.8), md, T((x * .62, y * .62, -2.15)), 0) for x in (-1, 1) for y in (-1, 1)]; [q.box((.1, .1, 1.7), md, R(f * math.pi / 2, 4, "Z") @ T((0, -.58, -2.15)), 0) for f in range(4)]
    h = q.object(ID + "_LAMP", SZ, o, (0, -3.7, 10.33)); sway(h, 1, 5, 0, 4); c = Part(); c.box((1.8, 1.8, 12), "WP_Wood", T((0, 0, 6)), 0); raw(c, ID, o); return o
def lily(parent=None, loc=(0, 0, 0), turn=0.0):
    ID = W_ + "LILY_FLOWER_V01"; r = empty(ID, parent, loc, turn); p = Part(66); n = 20; g = math.radians(17); A = [g + (PI2 - 2 * g) * i / n for i in range(n + 1)]; t = bmesh.new(); q = 3.1
    E = [[t.verts.new(pol(a, q * k, z)) for a in A] for k, z in ((.86, .14), (.97, .38), (1, .28), (.95, -.14))]; c, d = t.verts.new((.5, 0, .14)), t.verts.new((.5, 0, -.14))
    for i in range(n): t.faces.new((c, E[0][i], E[0][i + 1])); t.faces.new((d, E[3][i + 1], E[3][i])); [t.faces.new((a[i], b[i], b[i + 1], a[i + 1])) for a, b in zip(E, E[1:])]
    t.faces.new([c, d] + [e[0] for e in E[::-1]]); t.faces.new([d, c] + [e[-1] for e in E]); bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, "WP_Lily", Matrix(), 0); [p.beam(V((.5, 0, .15)) + pol(a, .15), pol(a, q * .84, .15), .16, .14, "WP_LilyVein", up=pol(a + math.pi / 2), bevel=0) for a in [A[0] + (A[-1] - A[0]) * (i + .5) / 7 for i in range(7)]]
    o = p.object(ID, SZ, r); f = Part(67)
    for N, tl, L, w, m, a0 in ((8, .32, 1.75, .8, "WP_LilyPink", 0), (8, .72, 1.6, .72, "WP_LilyPale", .39), (6, 1.1, 1.3, .6, "WP_LilyPink", .1)):      # three whorls, steeper towards the middle
        for i in range(N): leaf(f, R(PI2 * i / N + a0, 4, "Z") @ T((0, .18, .22)) @ R(tl, 4, "X"), w, L, m, -.12 if tl > .5 else .1)
    f.lathe([(0, .2), (.42, .25), (.46, .6), (.3, .82), (0, .86)], "WP_Gold", Matrix(), 9); [f.cyl(.07, .5, "WP_Yellow", T(pol(PI2 * i / 9, .4, .8)) @ R(PI2 * i / 9, 4, "Z") @ R(.4, 4, "Y"), 5, 0) for i in range(9)]; flat(f.object(ID + "_BLOOM", SZ, o, (-.35, 0, 0)))
    for i in range(9): a = PI2 * i / 4; o.location.z = .12 + .1 * math.sin(a); o.rotation_euler = (.025 * math.cos(a), .02 * math.sin(a), 0); fr = 1 + LOOP * i / 8; o.keyframe_insert("location", index=2, frame=fr); o.keyframe_insert("rotation_euler", frame=fr)
    o.animation_data.action.name = o.name + "_BOB"; c = Part(); c.cyl(3.0, .4, "WP_Lily", Matrix(), 10, 0); raw(c, ID, o); return r


# ---- sky
def drift(o, amp, cycles, name):
    b = o.location.copy(); n = 8 * cycles
    for i in range(n + 1): a = PI2 * cycles * i / n; o.location = b + V((amp[0] * math.sin(a), amp[1] * math.sin(a), amp[2] * math.sin(a + 1.2))); o.keyframe_insert("location", frame=1 + LOOP * i / n)
    o.animation_data.action.name = o.name + name
def mini(parent=None, loc=(0, 0, 0), k=1.0):
    ID = W_ + "MINI_ISLAND_V01"; r = empty(ID, parent, loc); r.scale = (k,) * 3; rng = RG(17); q = [(11.5 * u * math.cos(a), 11.5 * u * math.sin(a)) for a, u in [(PI2 * i / 12, (1.0, .9)[i % 2]) for i in range(12)]]; p = Part(70); grass_cap(p, q, 0, rng, "WP_Grass", (1.2, 2.2), .5, .4)
    p.lathe([(0, -.6), (10.4, -.6), (8.6, -8), (4.5, -15), (0, -19)], "WP_RockDark", Matrix(), 12)
    for R_, z, n, w, h in ((9.6, -5.2, 11, 5.8, 9.5), (6.9, -11, 8, 5.6, 8), (3.7, -16, 5, 5.2, 7.5)): [boulder(p, pol(PI2 * i / n + z, R_, z + rng.uniform(-.6, .6)), (w * rng.uniform(.95, 1.25), 4.6, h * rng.uniform(.9, 1.1)), PI2 * i / n + z + math.pi / 2, rng, taper=1.2) for i in range(n)]
    boulder(p, (0, 0, -19.5), (4.6, 4.4, 6), 0, rng, taper=1.5)
    for a, R_, z in ((-.5, 8.4, -9.5), (2.8, 8.4, -9.5), (1.4, 5.6, -14)):
        e = pol(a, R_, z); limb(p, [e, e + pol(a, 1.2, -1.6), e + pol(a, .9, -3.4), e + pol(a, 1.7, -5.2)], [.45, .36, .26, .1], "WP_Bark", 5); limb(p, [e + pol(a, 1.2, -1.6), e + pol(a + .4, 2.4, -3.2), e + pol(a + .5, 2.6, -4.6)], [.3, .2, .08], "WP_Bark", 5)
    o = flat(p.object(ID, SZ, r)); s = Part(71); [s.stud("WP_GrassStud", T((x * 1.9, y * 1.9, 0)), .55, .3, 8) for x in range(-5, 6) for y in range(-5, 6) if math.hypot(x, y) * 1.9 < 9.2 and math.hypot(x * 1.9 - 4.5, y * 1.9 - 2) > 2.4 and math.hypot(x * 1.9 + 6, y * 1.9 + .5) > 2.8]; s.object(ID + "_STUDS", SZ, o)
    tree("B", o, (4.5, 2, 0), .5, 1.0); bush(o, (-6, -.5, 0), .85); flowers(o, (-1.5, -6.5, 0), .8); flowers(o, (1.2, 6.4, 0), .7, 2)
    for i, (x, y, z, w) in enumerate(((12.6, -2.5, -7, 2.4), (-12.2, 3, -9.5, 1.9), (9.5, 7, -14, 1.7))): b = Part(72 + i); boulder(b, (0, 0, 0), (w, w * .85, w * 1.2), i, rng); g = flat(b.object(ID + f"_ROCK_{i + 1}", SZ, o, (x, y, z))); drift(g, (0, 0, .7), 2 + i % 2, "_FLOAT")
    drift(o, (1.5, 0, 1.6), 1, "_DRIFT"); c = Part(); c.cyl(10.8, 2, "WP_Rock", T((0, 0, -1)), 12, 0); raw(c, ID, o); return r
def cloud(parent=None, loc=(0, 0, 0), k=1.0):
    ID = W_ + "CLOUD_V01"; r = empty(ID, parent, loc); r.scale = (k,) * 3; p = Part(75)
    for x, y, z, q in ((0, 0, 3.6, 7.6), (-8.2, .4, .6, 5.6), (8.4, -.4, .8, 5.8), (-14.6, 0, -1.4, 3.7), (14.8, .2, -1.3, 3.9), (-3.6, -4.2, -.6, 5.0), (4.2, -4.4, -.8, 5.2), (0, 4.6, -.4, 5.4)):
        t = bmesh.new(); bmesh.ops.create_icosphere(t, subdivisions=3, radius=q); bmesh.ops.scale(t, vec=(1, 1, .92), verts=t.verts); [setattr(v.co, "z", max(v.co.z, -4.2 - z)) for v in t.verts]; bmesh.ops.dissolve_degenerate(t, dist=1e-3, edges=t.edges[:]); p._add(t, "WP_Cloud", T((x, y, z)), 0)
    o = p.object(ID, SZ, r); o.data.polygons.foreach_set("use_smooth", [True] * len(o.data.polygons)); drift(o, (5, 0, .9), 1, "_DRIFT"); return r


def one(f, lab, cu, det=()): return lambda: (f(), lab, cu, [W_ + d for d in det])[1:]
def trees(): tree("A", None, (-7, 0, 0)); tree("B", None, (7, 0, 0))
def flora(): r = empty(W_ + "TREES_FLORA_V01"); tree("A", r, (-6, 0, 0)); bush(r, (4.6, -1.5, 0)); flowers(r, (9.6, -2, 0), 1.2)
def props(): r = empty(W_ + "PROPS_SET_V01"); sign(r, (-8.5, 0, 0)); fence(r, (0, 2.2, 0)); lantern(r, (8, 1.5, 0)); lily(r, (1, -5, .14), 1.2)
def sky(): r = empty(W_ + "SKY_DECOR_V01"); mini(r, (-14, 0, 0)); cloud(r, (22, 0, -4), .85)
TA, BU, FL, CY_, MG_, SI, FE, LA, LI, MI, CLO = "TREE_V01_A", "BUSH_V01", "FLOWERS_V01", "CRYSTAL_CYAN_V01", "CRYSTAL_MAGENTA_V01", "SIGNBOARD_V01", "FENCE_V01", "LANTERN_POST_V01", "LILY_FLOWER_V01", "MINI_ISLAND_V01", "CLOUD_V01"
ALL = {
    "TREES_FLORA_V01": one(flora, {"Faceted crown": (-6, -5, 17), "Branch": (-8, -2, 8.4), "Root flare": (-6, -1.8, .5), "Leafy bush": (4.6, -3.8, 2), "Wildflowers": (9.6, -3, 3)}, {"Branches": ((-6, 0, 7.4), (-.2, -1, -.1), 10), "Root flare": ((-6, 0, .9), (-.3, -1, .4), 6), "Bush leaves": ((4.6, -2, 2), (.2, -1, .5), 6), "Flowers": ((9.6, -2.2, 2.4), (.1, -1, .6), 4.4)}, (TA, BU, FL)),
    "TREE_V01": one(trees, {"Large tree": (-7, -5, 17), "Small tree": (7, -3.4, 11), "Root flare": (-7, -1.8, .5)}, {"Branches": ((-7, 0, 7.4), (-.2, -1, -.1), 10)}, (TA, "TREE_V01_B")),
    "BUSH_V01": one(bush, {"Leaves": (.6, -2.3, 2.4), "Dome": (-1.6, -2, 1)}, {"Leaves": ((0, -2, 2), (.2, -1, .5), 4)}),
    "FLOWERS_V01": one(flowers, {"Petals": (-.8, .5, 2.5), "Stem": (0, -.4, 1.2), "Leaves": (1.2, -.8, .6)}, {"Petals": ((0, 0, 2.5), (.1, -1, .9), 2.8)}),
    "VINE_V01": one(vine, {"Runs over the lip": (0, .4, .4), "Hanging stem": (-.4, -.6, -7), "Leaves": (1.2, -.8, -3)}, {"Leaves": ((0, -.7, -2.6), (.3, -1, .2), 3.6)}),
    "CRYSTAL_CYAN_V01": one(lambda: crystals("CYAN"), {"Point": (0, 0, 8), "Shoulder": (1.2, -.6, 5.4), "Stone collar": (0, -1.4, .3)}, {"Facets": ((0, 0, 4.5), (.3, -1, .3), 5), "Stone collars": ((0, -.8, .8), (.2, -1, .6), 4.4)}),
    "CRYSTAL_MAGENTA_V01": one(lambda: crystals("MAGENTA"), {"Point": (0, 0, 8), "Shoulder": (1.2, -.6, 5.4), "Stone collar": (0, -1.4, .3)}, {"Facets": ((0, 0, 4.5), (.3, -1, .3), 5), "Stone collars": ((0, -.8, .8), (.2, -1, .6), 4.4)}),
    "CRYSTALS_ROCKS_V01": one(crystal_rock, {"Cyan crystals": (-7.8, -4, 9), "Magenta crystals": (7.6, -4, 8), "Moss cap": (4.6, -3, 10.2), "Stacked rock": (0, -6, 3)}, {"Cyan crystals": ((-7.4, -3, 7), (-.4, -1, .3), 9), "Magenta crystals": ((7.4, -3, 6), (.4, -1, .3), 9), "Moss cap": ((4.6, -1, 10), (.2, -1, .5), 6)}, ("CRYSTALS_ROCKS_V01", CY_, MG_)),
    "PROPS_SET_V01": one(props, {"Signboard": (-7, -.9, 10.3), "Fence": (0, 1.4, 4), "Lantern": (8, -2.6, 9.6), "Water lily": (1, -5.6, 1.2)}, {"Sign lettering": ((-8.5, -1, 8.4), (.2, -1, .1), 8), "Lantern": ((8, -2, 9.8), (.7, -1, .1), 6), "Fence joint": ((-2.8, 1.4, 3), (-.4, -1, .3), 4), "Water lily": ((.8, -5, .8), (.2, -1, .8), 5)}, (SI, FE, LA, LI)),
    "SIGNBOARD_V01": one(sign, {"Slide arrow": (2, -.9, 10.3), "Dock arrow": (2, -.9, 8.3), "Bridge arrow": (2, -.9, 6.3), "Stone base": (-1, -1.4, .8)}, {"Lettering": ((0, -.9, 8.4), (.2, -1, .1), 8)}, (SI, SI + "_SLIDE", SI + "_DOCK", SI + "_BRIDGE")),
    "FENCE_V01": one(fence, {"Post": (-2.75, -.5, 4.4), "Loose middle rail": (0, -.8, 2.8), "Bolt": (2.75, -.8, 4.1)}, {"Post and rails": ((-2.7, -.5, 3.2), (-.4, -1, .3), 4)}),
    "LANTERN_POST_V01": one(lantern, {"Lamp": (0, -4.2, 8.4), "Metal bracket": (-.7, 0, 11.4), "Studded post": (0, -.7, 5.4), "Stone base": (-1, -1.4, .8)}, {"Lamp": ((0, -3.6, 9), (.8, -1, .1), 5), "Bracket": ((0, -.8, 11), (-1, -.6, .2), 5)}, (LA, LA + "_LAMP")),
    "LILY_FLOWER_V01": one(lily, {"Petals": (-.4, -1.2, 1.1), "Stamens": (-.35, 0, 1), "Leaf notch": (2.2, 0, .1)}, {"Bloom": ((-.35, 0, .8), (.2, -1, .8), 3.6)}, (LI, LI + "_BLOOM")),
    "SKY_DECOR_V01": one(sky, {"Grass top": (-16, -8, .3), "Tree": (-9.5, -1, 11), "Roots": (-7, -5, -13), "Floating rock": (-1.4, -3, -7), "Cloud": (22, -6, 1)}, {"Garden": ((-14, -2, 3), (-.1, -1, .6), 17), "Roots and rocks": ((-7, -4, -10), (.4, -1, 0), 12)}, (MI, CLO)),
    "MINI_ISLAND_V01": one(mini, {"Tree": (4.5, -1.5, 10), "Bush": (-6, -2.6, 2), "Roots": (8.5, -5, -13), "Floating rock": (12.6, -3.4, -7)}, {"Garden": ((0, -2, 3), (-.1, -1, .6), 17)}, (MI, MI + "_ROCK_1", MI + "_STUDS")),
    "CLOUD_V01": one(cloud, {"Puffs": (0, -5, 7), "Flat base": (0, -8, -4)}, {"Puffs": ((3, -5, 2), (.3, -1, .3), 14)}),
}
if __name__ == "__main__":
    want = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    for k, f in ALL.items():
        if want and k not in want: continue
        ID = W_ + k; new_scene(); lab, cu, det = f(); s = bpy.context.scene; s["labels"], s["closeups"], s["detached"] = json.dumps(lab), json.dumps(cu), json.dumps(det); s.frame_start, s.frame_end = 1, LOOP; s.frame_set(1)
        m = [o for o in s.objects if o.type == "MESH" and not o.hide_render]; assert all(o.data.uv_layers for o in m); miss = [d for d in det if d not in s.objects]; assert not miss, miss
        print("ASSET", ID, "tris", sum(tris(o) for o in m), {o.name[10:]: tris(o) for o in m if tris(o) > 3000})
        bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", ID + ".blend"))
