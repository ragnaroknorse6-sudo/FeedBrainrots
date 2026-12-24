"""Every reusable module, built once. Origin at the base (pivot for barrels)."""
from dlib import *
from wp_timber import tube, sweep


def torus(p, R_, r, mat, xf=Matrix(), segs=18, n=8, mats=None):
    """Ring round local Z; mats = colours of equal sectors."""
    mats = mats or [mat]
    per = segs // len(mats) if len(mats) > 1 else segs
    for i in range(segs):
        m = mats[(i // per) % len(mats)]
        t = bmesh.new()
        L = [[t.verts.new(((R_ + r * math.cos(b)) * math.cos(a), (R_ + r * math.cos(b)) * math.sin(a), r * math.sin(b)))
              for b in (math.tau * k / n for k in range(n))] for a in (math.tau * i / segs, math.tau * (i + 1) / segs)]
        for k in range(n):
            t.faces.new((L[0][k], L[1][k], L[1][(k + 1) % n], L[0][(k + 1) % n]))
        p._add(t, m, xf, 0)


def hull(p, pts, mat, bevel, xf=Matrix(), above=-1e9):
    """Faceted convex lump with a soft bevel along its edges."""
    t = bmesh.new()
    for q in pts:
        t.verts.new(q)
    bmesh.ops.convex_hull(t, input=t.verts[:])
    bmesh.ops.delete(t, geom=[v for v in t.verts if not v.link_faces], context="VERTS")
    bmesh.ops.dissolve_limit(t, angle_limit=.22, verts=t.verts[:], edges=t.edges[:])
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    if bevel:
        bmesh.ops.bevel(t, geom=[e for e in t.edges if (e.verts[0].co.z + e.verts[1].co.z) / 2 > above], offset=bevel, segments=1, affect="EDGES", clamp_overlap=True)
        bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    p._add(t, mat, xf, 0)


def rock_points(rng, sx, sy, sz, taper):
    """Chamfered, jittered block standing on z = 0."""
    pts = []
    for z, k, n, a0 in ((0, .92, 6, 0), (.42, 1.0, 7, .4), (.8, taper, 6, .2), (1.0, taper * .62, 4, .7)):
        for i in range(n):
            a = a0 + math.tau * i / n + rng.uniform(-.22, .22)
            j = rng.uniform(.82, 1.12)
            pts.append((sx / 2 * k * j * math.cos(a), sy / 2 * k * j * math.sin(a), sz * z * (rng.uniform(.9, 1.1) if z else 1)))
    return pts


def rocks():
    for name, seed, taper, mat in (("A", 3, .66, "Rock"), ("B", 11, .82, "RockLight"), ("C", 27, .74, "RockDark"), ("D", 41, .55, "Rock")):
        p = Part(seed)
        hull(p, rock_points(p.rng, 11, 11, 10, taper), mat, .5, above=6.0)
        module(f"ROCK_{name}", p, flat=True)
    p = Part(5)                                      # core of a lobe: radius 1, height 1, scaled per lobe
    pts = [(math.cos(a) * p.rng.uniform(.93, 1.04), math.sin(a) * p.rng.uniform(.93, 1.04)) for a in (math.tau * i / 18 for i in range(18))]
    prism(p, pts, 0, 1, "RockDark")
    module("LOBE_CORE", p, flat=True)
    p = Part(8)                                      # thick grass lid with a scalloped hanging edge, radius 20
    n = 66
    t = bmesh.new()
    rings = []
    for k, (dr, z, sc) in enumerate(((-.9, .0, 0), (.5, -.25, 0), (1.15, -.9, 0), (1.05, -1.7, 1), (.35, -1.9, 1))):
        row = []
        for i in range(n):
            a = math.tau * i / n
            r = 20 + dr + .35 * math.sin(5 * a) + .2 * math.sin(11 * a + 2)
            zz = z - sc * 1.5 * abs(math.sin(math.pi * i / 3 + .3))
            row.append(t.verts.new((r * math.cos(a), r * math.sin(a), zz)))
        rings.append(row)
    t.faces.new(rings[0])
    for a, b in zip(rings, rings[1:]):
        for i in range(n):
            t.faces.new((b[i], b[(i + 1) % n], a[(i + 1) % n], a[i]))
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    p._add(t, "Grass", Matrix(), 0)
    module("GRASS_CAP", p, smooth_angle=50)
    p = Part(2)
    prism(p, [(x * p.rng.uniform(.9, 1.1), y * p.rng.uniform(.9, 1.1)) for x, y in circle(10, 14)], -.3, .15, "Dirt")
    for x, y in ((-6, 0), (-2.5, 2.5), (-2, -3), (1.5, .5), (5, -2), (5.5, 2.5), (1, 5), (1, -6)):
        prism(p, [(x + a * p.rng.uniform(.8, 1.2), y + b * p.rng.uniform(.8, 1.2)) for a, b in circle(1.5, 6, p.rng.random() * 6)], 0, .32, "Stone")
    module("PATH_PATCH", p, flat=True)


def plants():
    p = Part(4)                                      # round tree: one trunk, a cloud of faceted balls
    p.lathe([(0, 0), (1.25, 0), (.75, 1.5), (.7, 5.5), (0, 5.5)], "Trunk", segs=8)
    for x in (-1, 1):
        tube(p, [(0, 0, 3.5), (x * 1.9, 0, 6)], .35, "Trunk", segs=5)
    for c, r, m in (((0, 0, 9.2), 4.3, "Leaf"), ((-3.0, -.6, 7.4), 2.9, "LeafLight"), ((3.0, .3, 7.6), 3.0, "Leaf"), ((.6, -2.2, 7.6), 2.6, "Leaf"),
                    ((-1.2, 1.8, 10.6), 2.8, "Leaf"), ((1.4, -.4, 11.6), 2.8, "LeafLight")):
        ico(p, c, r, m, 2, .92, p.rng, .025)
    module("TREE", p, flat=True)
    p = Part(6)                                      # layered pine with a soft lower rim on every tier
    p.lathe([(0, 0), (.95, 0), (.8, 3), (0, 3)], "Trunk", segs=8)
    for i, (z, r, h) in enumerate(((2.6, 5.0, 4.6), (5.4, 4.1, 4.3), (8.1, 3.1, 4.0), (10.7, 2.1, 3.6))):
        p.lathe([(0, z + .5), (r * .9, z - .1), (r, z + .35), (r * .42, z + h * .62), (0, z + h)], "Pine" if i % 2 == 0 else "PineLight", segs=11)
    module("PINE", p, smooth_angle=30)
    p = Part(9)
    for c, r in (((0, 0, 1.3), 2.2), ((-1.9, .3, .8), 1.5), ((1.9, -.2, .9), 1.6)):
        ico(p, c, r, "Pine" if c[0] else "Leaf", 2, .85, p.rng, .04)
    for c in ((-.8, -1.8, 2.3), (.9, -1.6, 2.6), (.1, -1.2, 3.2), (2.2, -1.2, 1.8), (-2.1, -.9, 1.7)):
        ico(p, c, .45, "White", 1, .6)
    module("BUSH", p, flat=True)
    p = Part(14)                                     # grass tuft
    for i in range(9):
        a = math.tau * i / 9 + p.rng.uniform(-.2, .2)
        lean, h = p.rng.uniform(.3, 1.1), p.rng.uniform(1.4, 2.6)
        base = V((.45 * math.cos(a), .45 * math.sin(a), 0))
        side = V((-math.sin(a), math.cos(a), 0)) * .26
        tip = base + V((lean * math.cos(a), lean * math.sin(a), h))
        sheet(p, [[base - side, base + side], [tip, tip]], "Grass" if i % 2 else "GrassDark")
    module("GRASS_TUFT", p, flat=True)
    p = Part(12)                                     # three flowers: pink, yellow, orange
    for x, y, h, col in ((0, 0, 3.0, "Pink"), (1.5, .7, 2.3, "Yellow"), (-1.4, .4, 1.9, "Orange")):
        tube(p, [(x * .5, y * .5, 0), (x, y, h)], .13, "Pine", segs=4)
        for k in range(5):
            a = math.tau * k / 5
            ico(p, (x + .52 * math.cos(a), y - .1, h + .52 * math.sin(a)), .4, col, 1, .8)
        ico(p, (x, y - .35, h), .3, "Gold", 1)
    for s in (-1, 1):
        sheet(p, [[(0, 0, .1), (0, 0, .1)], [(s * 1.6, -.4, .9), (s * 1.3, .5, 1.0)]], "Leaf")
    module("FLOWERS", p, flat=True)


def fences():
    p = Part(1)                                      # 8 long along +X: rounded posts, two rails
    for x in (0, 8):
        p.lathe([(0, 0), (.62, 0), (.62, 4.0), (.45, 4.5), (0, 4.6)], "WoodDark", T((x, 0, 0)), 8)
    for z in (1.5, 3.1):
        p.box((8, .55, .7), "Wood", T((4, 0, z)), .18)
    module("FENCE", p, smooth_angle=45)


def bunting():
    p = Part(1)                                      # 24 long along +X, sags 2
    n = 8
    q = [V((24 * i / n, 0, -8 * (i / n) * (1 - i / n))) for i in range(n + 1)]
    tube(p, q, .12, "WoodDark", segs=4)
    for i, (a, b) in enumerate(zip(q, q[1:])):
        m = a.lerp(b, .5)
        tip = (m.x, 0, m.z - 2.8)
        sheet(p, [[a.lerp(b, .08), a.lerp(b, .92)], [tip, tip]], ("Red", "Yellow", "Blue", "Orange", "Green", "Pink", "Blue", "Red")[i])
    module("BUNTING", p, flat=True)
    p = Part(1)                                      # tall banner on a pole
    p.cyl(.45, 20, "Metal", T((0, 0, 10)), 8, .1)
    ico(p, (0, 0, 20.4), .8, "Gold", 2)
    p.box((5.2, .4, .4), "Metal", T((2.4, 0, 19)), 0)
    p.box((4.6, .3, 11), "TEAM", T((2.7, 0, 13.3)), .12)
    module("BANNER", p)
    p = Part(1)                                      # small pennant for the peaks
    p.cyl(.22, 8, "WoodDark", T((0, 0, 4)), 6, 0)
    sheet(p, [[(0, 0, 8), (5, 0, 6.6)], [(0, 0, 5.2), (5, 0, 6.5)]], "TEAM")
    module("PENNANT", p, flat=True)


def floodlight():
    p = Part(1)                                      # lattice mast, 30 tall
    for x in (-1.4, 1.4):
        for y in (-1.4, 1.4):
            p.beam((x, y, 0), (x * .7, y * .7, 30), .45, .45, "Metal", bevel=0)
    for i in range(6):
        z0, z1, k0, k1 = i * 5, i * 5 + 5, 1.4 - .07 * i, 1.33 - .07 * i
        for s in (-1, 1):
            d = 1 if i % 2 else -1
            p.beam((-k0 * d, s * k0, z0), (k1 * d, s * k1, z1), .25, .25, "Metal", bevel=0)
            p.beam((s * k0, -k0 * d, z0), (s * k1, k1 * d, z1), .25, .25, "Metal", up=V((1, 0, 0)), bevel=0)
    p.box((4.4, 4.4, 1.2), "StoneDark", T((0, 0, .6)), .3)
    module("LIGHT_MAST", p)
    p = Part(1)                                      # lamp grid, faces -Y, origin bottom centre
    p.box((16, 1.8, 10.4), "Metal", T((0, 0, 5.2)), .8)
    for i in range(4):
        for j in range(3):
            p.lathe([(1.5, 0), (1.35, .55), (0, .85)], "Light", T((-5.55 + 3.7 * i, -.9, 2.0 + 3.2 * j)) @ R(math.pi / 2, 4, "X"), 10)
    module("LAMP_GRID", p)


def podium():
    p = Part(1)                                      # round spawn platform, origin at the deck top
    p.lathe([(0, -8), (12.0, -8), (12.0, -2.4), (0, -2.4)], "Stone", segs=16)
    p.lathe([(0, -2.6), (12.4, -2.6), (13.0, -2.0), (13.0, -.45), (12.55, 0), (0, 0)], "TEAM", segs=36)
    sector(p, 8.6, 10.0, 0, 360, .06, "White", 36)
    for i in range(14):
        a = math.tau * i / 14
        if abs(math.atan2(math.sin(a + math.pi * .25), math.cos(a + math.pi * .25))) < .5 or abs(math.atan2(math.sin(a - math.pi * .8), math.cos(a - math.pi * .8))) < .5:
            continue
        x, y = 11.9 * math.cos(a), 11.9 * math.sin(a)
        p.lathe([(0, 0), (.55, 0), (.55, 3.6), (0, 3.7)], "TEAM", T((x, y, 0)), 8)
        ico(p, (x, y, 4.0), .72, "TEAM", 2)
        b = math.tau * (i + 1) / 14
        if not (abs(math.atan2(math.sin(b + math.pi * .25), math.cos(b + math.pi * .25))) < .5 or abs(math.atan2(math.sin(b - math.pi * .8), math.cos(b - math.pi * .8))) < .5):
            tube(p, [(x, y, 2.9), (11.9 * math.cos(b), 11.9 * math.sin(b), 2.9)], .24, "Grey", segs=6)
    module("PODIUM", p, smooth_angle=40)
    p = Part(1)
    prism(p, circle(12.9, 16), -2, 0, "Stone")
    module("PODIUM_COL", p)
    p = Part(1)                                      # pole with a square team flag, origin at the foot
    p.lathe([(0, 0), (1.5, 0), (1.35, .8), (.55, 1.1), (0, 1.1)], "TEAM", segs=14)
    p.cyl(.36, 11, "TEAM", T((0, 0, 6.5)), 10, .1)
    ico(p, (0, 0, 12.3), .6, "Gold", 2)
    sheet(p, [[(.3, 0, 11.8), (2.2, .25, 11.7), (4.6, 0, 11.6)], [(.3, 0, 8.0), (2.2, .25, 7.9), (4.6, 0, 7.8)]], "TEAM")
    module("PODIUM_FLAG", p, smooth_angle=40)


BRIDGE_RISE = 2.0


def stairs():
    p = Part(1)                                      # lobe collider: radius 1, 1 thick, top at z = 0
    prism(p, circle(1.0, 16), -1, 0, "Stone")
    module("LOBE_COL", p)
    for name, rails in (("STAIR", True), ("STAIR_OPEN", False)):
        p = Part(1)                                      # 8 wide, climbs 6 over 10 along +Y: stone sides, plank treads
        n = 7
        for i in range(n):
            y, z = 10 / n * (i + .5), 6 / n * (i + 1)
            p.box((7.2, 10 / n + .1, z), "TEAM", T((0, y, z / 2 - .6)), .08)
            p.box((7.0, 10 / n + .35, .45), "Wood", T((0, y - .1, z - .35)), .15)
        for x in (-4.1, 4.1):
            p.beam((x, -.2, -.3), (x, 10, 5.8), 1.0, 1.1, "StoneDark", up=V((0, -.5, .86)), bevel=.25)
            if not rails:
                continue
            for y in (.4, 5, 9.6):
                p.lathe([(0, 0), (.45, 0), (.45, 3.9), (0, 4.2)], "WoodDark", T((x, y, y * .6)), 8)
            p.beam((x, .4, 4.0), (x, 9.6, 9.5), .5, .5, "Wood", up=V((0, -.5, .86)), bevel=.14)
        module(name, p)
    p = Part(1)
    t = bmesh.new()
    vs = [t.verts.new((x, y, z)) for x in (-4, 4) for y, z in ((0, -1), (10, 5), (10, 6), (0, 0))]
    for f in ((0, 1, 2, 3), (7, 6, 5, 4), (0, 4, 5, 1), (1, 5, 6, 2), (2, 6, 7, 3), (3, 7, 4, 0)):
        t.faces.new([vs[i] for i in f])
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    p._add(t, "Stone", Matrix(), 0)
    module("STAIR_COL", p)
    arch = lambda y: 4 * BRIDGE_RISE * (y / 20) * (1 - y / 20)
    p = Part(1)                                      # arched bridge: 20 long along +Y, 9 wide
    for i in range(12):
        y0, y1 = 20 * i / 12, 20 * (i + 1) / 12
        p.beam((0, y0 + .08, arch(y0) - .35), (0, y1 - .08, arch(y1) - .35), 9, .7, "Wood" if i % 2 else "WoodDark", up=V((0, 0, 1)), bevel=.2)
    for x in (-4.7, 4.7):
        q = [V((x, 20 * i / 10, arch(20 * i / 10))) for i in range(11)]
        tube(p, [a + V((0, 0, -.7)) for a in q], .5, "WoodDark", segs=7)
        tube(p, [a + V((0, 0, 3.1)) for a in q], .4, "Wood", segs=7)
        for a in (q[0], q[3], q[7], q[10]):
            p.lathe([(0, 0), (.6, 0), (.6, 4.0), (.42, 4.4), (0, 4.45)], "WoodDark", T(a + V((0, 0, -.6))), 8)
    module("BRIDGE", p, smooth_angle=45)
    p = Part(1)
    for i in range(5):
        y0, y1 = 4 * i, 4 * (i + 1)
        p.beam((0, y0, arch(y0) - .5), (0, y1, arch(y1) - .5), 9, 1, "Wood", up=V((0, 0, 1)), bevel=0)
    module("BRIDGE_COL", p)
    p = Part(1)                                      # box used for walkway colliders, unit size
    p.box((1, 1, 1), "Stone", T((0, 0, -.5)), 0)
    module("BOX_COL", p)
    p = Part(1)                                      # flat plank walkway, unit size
    for i in range(10):
        p.box((1, .092, 1), "Wood", T((0, -.45 + .1 * i, -.5)), 0)
    module("WALK", p)


# bleacher block: rows of 4.5 deep; each row is a stone step with a plank seat
ROW_D = 4.5


def bleachers():
    for name, rows, rise in (("BLEACHER_HIGH", 6, 2.75), ("BLEACHER_LOW", 3, 2.4)):
        p = Part(1)
        for i in range(rows):
            top = rise * i
            p.box((22, ROW_D + .1, top + 12), "Stone", T((0, ROW_D * i, (top - 12) / 2)), .3)
            p.box((19.8, 2.6, .7), "Wood", T((0, ROW_D * i + .7, top + 1.25)), .24)
            for x in (-8, 0, 8):
                p.box((.9, 1.3, 1.0), "StoneDark", T((x, ROW_D * i + .7, top + .5)), .1)
        for x in (-11.4, 11.4):                      # thick end walls
            p.beam((x, -ROW_D / 2, -.2), (x, ROW_D * (rows - .5), rise * (rows - 1) + 1.0), 1.4, 1.6, "StoneDark", up=V((0, 0, 1)), bevel=.4)
        module(name, p)


def cannons():
    for name, k in (("BIG", 1.0), ("SMALL", .62)):
        p = Part(1)                                  # base: the barrel pivot is at (0, 0, 5*k)
        p.lathe([(r * k, z * k) for r, z in ((0, 0), (4.6, 0), (4.6, .9), (3.9, 1.6), (0, 1.7))], "StoneDark", segs=16)
        for x in (-4.0 * k, 4.0 * k):
            sweep(p, [(-2.4 * k, 0, 1 * k), (-1.2 * k, 0, 4 * k), (0, 0, 6 * k), (1.2 * k, 0, 4 * k), (2.4 * k, 0, 1 * k)], 1.6 * k, 1.1 * k, "Gold",
                  xf=T((x, 0, 0)) @ R(math.pi / 2, 4, "Z"))
            p.cyl(1.2 * k, 1.3 * k, "Gold", T((x, 0, 5 * k)) @ R(math.pi / 2, 4, "Y"), 14, .25)
        module(f"CANNON_{name}_BASE", p, smooth_angle=45)
        p = Part(1)                                  # barrel along +Y, pivot at the origin
        M = R(-math.pi / 2, 4, "X")
        L = lambda pts, m: p.lathe([(r * k, z * k) for r, z in pts], m, M, 24)
        L([(0, -7.6), (2.4, -7.4), (3.3, -6.6), (3.5, -5.5), (3.3, 7.4), (0, 7.4)], "TEAM")
        for z, r in ((-5.6, 3.8), (6.0, 3.65)):
            L([(2.8, z - .8), (r - .2, z - .8), (r + .15, z), (r - .2, z + .8), (2.8, z + .8)], "Gold")
        L([(3.0, 7.0), (4.0, 7.4), (4.15, 8.5), (3.5, 9.4), (2.5, 9.3), (2.4, 7.8)], "TEAM")
        L([(2.45, 9.0), (2.3, 7.7), (0, 7.7)], "Navy")
        L([(0, -10.2), (1.1, -9.9), (1.4, -9.0), (.8, -8.2), (.9, -7.4), (0, -7.4)], "Gold")
        module(f"CANNON_{name}_BARREL", p, smooth_angle=45)


def stalls():
    p = Part(1)                                      # stone archway, faces -Y
    for x in (-8, 8):
        p.box((4, 5, 9), "Stone", T((x, 0, 4.5)), .7)
    for i in range(9):
        a0, a1 = math.pi * i / 9, math.pi * (i + 1) / 9
        p.beam((-8 * math.cos(a0), 0, 9 + 6 * math.sin(a0)), (-8 * math.cos(a1), 0, 9 + 6 * math.sin(a1)), 5, 3.4,
               "Stone" if i % 2 else "StoneDark", up=V((0, 1, 0)), bevel=.5)
    module("STONE_ARCH", p)
    p = Part(1)                                      # counter with a striped awning
    p.box((14, 4, 4.4), "TEAM", T((0, 0, 2.2)), .5)
    p.box((15, 4.8, .8), "Wood", T((0, 0, 4.8)), .3)
    for x in (-5, -1.5, 2, 5.5):
        ico(p, (x, -.4, 5.8), .9, "Orange" if x < 0 else "Yellow", 2, .7)
    for x in (-6.8, 6.8):
        p.cyl(.35, 10.5, "WoodDark", T((x, 0, 5.2)), 8, .1)
    for i in range(10):
        x0, x1 = -8 + 1.6 * i, -8 + 1.6 * (i + 1)
        m = "TEAM" if i % 2 == 0 else "White"
        xm = (x0 + x1) / 2
        sheet(p, [[(x0, -5.5, 9.3), (xm, -5.5, 9.3), (x1, -5.5, 9.3)], [(x0, -1.5, 11.9), (xm, -1.7, 12.5), (x1, -1.5, 11.9)],
                  [(x0, 2.5, 12.8), (xm, 2.5, 13.0), (x1, 2.5, 12.8)]], m)
        sheet(p, [[(x0, -5.5, 9.3), (xm, -5.5, 9.3), (x1, -5.5, 9.3)], [(x0, -5.5, 8.6), (xm, -5.5, 7.9), (x1, -5.5, 8.6)]], m)
    module("STALL", p, smooth_angle=50)
    p = Part(1)                                      # market umbrella
    p.cyl(.35, 10, "WoodDark", T((0, 0, 5)), 8, .1)
    n = 10
    for i in range(n):
        a0, a1 = math.tau * i / n, math.tau * (i + 1) / n
        pt = lambda a, r, z: (r * math.cos(a), r * math.sin(a), z)
        am = (a0 + a1) / 2
        m = "TEAM" if i % 2 == 0 else "UMB2"
        sheet(p, [[pt(a0, 7.5, 8.4), pt(am, 7.6, 8.1), pt(a1, 7.5, 8.4)], [pt(a0, 4.4, 10.6), pt(am, 4.6, 10.7), pt(a1, 4.4, 10.6)],
                  [(0, 0, 11.6), (0, 0, 11.6), (0, 0, 11.6)]], m)
    ico(p, (0, 0, 11.9), .6, "Gold", 2)
    module("UMBRELLA", p, smooth_angle=50)
    p = Part(1)
    p.box((9, 4.4, .7), "Wood", T((0, 0, 3.6)), .25)
    for y in (-3.6, 3.6):
        p.box((9, 1.4, .6), "Wood", T((0, y, 2.1)), .2)
    for x in (-3.4, 3.4):
        p.box((.8, 8.4, .6), "WoodDark", T((x, 0, 1.6)), 0)
        for y in (-1.6, 1.6):
            p.beam((x, y * 1.7, 0), (x, y * .6, 3.4), .7, .7, "WoodDark", up=V((1, 0, 0)), bevel=0)
    module("PICNIC", p)


def floats():
    p = Part(1)                                      # floating ring
    torus(p, 2.9, 1.05, "TEAM", segs=24, n=10)
    module("RING", p, smooth_angle=60)
    p = Part(1)                                      # life ring, standing, faces -Y
    torus(p, 2.0, .7, "Red", R(math.pi / 2, 4, "X"), 24, 8, mats=["Red", "White"] * 4)
    module("LIFE_RING", p, smooth_angle=60)
    p = Part(1)                                      # striped buoy
    p.lathe([(0, -1), (2.4, -1), (2.7, -.1), (2.2, .7), (0, .9)], "TEAM", segs=16)
    for i, (z0, z1, r0, r1) in enumerate(((.8, 2.6, 1.5, 1.3), (2.6, 4.2, 1.3, 1.1), (4.2, 5.6, 1.1, .9))):
        p.lathe([(r0, z0), (r1, z1)], "White" if i == 1 else "TEAM", segs=12)
    ico(p, (0, 0, 6.2), 1.1, "TEAM", 2)
    module("BUOY", p, smooth_angle=45)
    p = Part(1)                                      # traffic cone
    p.box((4.4, 4.4, .8), "Orange", T((0, 0, .4)), .35)
    for i, (z0, z1, r0, r1) in enumerate(((.7, 2.1, 1.65, 1.3), (2.1, 3.3, 1.3, 1.0), (3.3, 4.5, 1.0, .72), (4.5, 5.9, .72, .38))):
        p.lathe([(r0, z0), (r1, z1)], "White" if i % 2 else "Orange", segs=14)
    p.lathe([(.38, 5.9), (.25, 6.2), (0, 6.25)], "Orange", segs=14)
    module("CONE", p, smooth_angle=45)


def pads():
    def base(p, r=5.2):
        p.lathe([(0, -.1), (r, -.1), (r, .45), (r - .35, .8), (r - 1.0, .8), (0, .8)], "StoneDark", segs=28)
    p = Part(1)
    base(p)
    p.lathe([(4.0, .75), (3.7, 1.2), (3.0, 1.45), (0, 1.55)], "PadGreen", segs=28)
    module("PAD_JUMP", p, smooth_angle=45)
    p = Part(1)                                      # water-jet swirl, flush
    sector(p, 0, 6.6, 0, 360, .16, "TEAM", 32)
    for r0, r1 in ((5.6, 6.2), (3.9, 4.4), (1.2, 1.8)):
        sector(p, r0, r1, 0, 360, .24, "White", 32)
    for k in range(8):
        sector(p, 2.2, 3.4, k * 45, k * 45 + 26, .24, "PadLight", 3)
    module("PAD_JET", p)
    p = Part(1)
    base(p, 3.4)
    p.lathe([(2.2, .75), (2.0, 1.0), (0, 1.05)], "White", segs=22)
    module("PAD_DISC", p, smooth_angle=45)
    p = Part(1)
    base(p)
    p.lathe([(4.0, .75), (3.6, 1.25), (2.6, 1.55), (0, 1.65)], "Yellow", segs=28)
    module("PAD_GOLD", p, smooth_angle=45)
    p = Part(1)
    base(p)
    for i, (r0, r1) in enumerate(((3.2, 4.2), (2.1, 3.2), (1.0, 2.1), (0, 1.0))):
        sector(p, r0, r1, 0, 360, .86, "White" if i % 2 else "Red", 24)
    module("PAD_TARGET", p)
    p = Part(1)                                      # light-blue ring pad
    base(p)
    for i, (r0, r1, m) in enumerate(((2.8, 4.1, "PadLight"), (1.7, 2.8, "Blue"), (0, 1.7, "PadLight"))):
        sector(p, r0, r1, 0, 360, .86 + i * .01, m, 24)
    module("PAD_RING", p)


def arc_tube(p, pts, radii, mat, segs=10, cap=True):
    """Smooth tapering tube along a polyline."""
    t = bmesh.new()
    rings = []
    for i, (q, r) in enumerate(zip(pts, radii)):
        d = (pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized()
        x = d.orthogonal().normalized() if not rings else (prev - d * prev.dot(d)).normalized()
        y = d.cross(x)
        prev = x
        rings.append([t.verts.new(q + (x * math.cos(a) + y * math.sin(a)) * r) for a in (math.tau * k / segs for k in range(segs))])
    for a, b in zip(rings, rings[1:]):
        for k in range(segs):
            t.faces.new((a[k], a[(k + 1) % segs], b[(k + 1) % segs], b[k]))
    if cap:
        t.faces.new(rings[0][::-1])
        t.faces.new(rings[-1])
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    p._add(t, mat, Matrix(), 0)


def water():
    p = Part(3)                                      # cannon stream: smooth arc 22 along +Y, ends 5 below
    path = lambda t: V((0, 22 * t, 26 * t * (1 - t) - 5 * t * t))
    for off, r0, r1, m in ((V((0, 0, 0)), 1.0, 1.7, "Fall"), (V((0, 0, .9)), .4, .5, "Foam"), (V((.9, 0, -.2)), .3, .35, "Foam")):
        arc_tube(p, [path(i / 18) + off * (1 - .3 * i / 18) for i in range(19)], [r0 + (r1 - r0) * i / 18 for i in range(19)], m, 12)
    for i in range(12):
        ico(p, path(1) + V((p.rng.uniform(-2.2, 2.2), p.rng.uniform(-.5, 2.4), p.rng.uniform(-1.5, 1.6))), p.rng.uniform(.3, .65), "Foam", 2)
    module("WATER_ARC", p, smooth_angle=60)
    p = Part(3)                                      # fountain jet: a tall column with drooping arcs
    arc_tube(p, [V((0, 0, z)) for z in (0, 2.5, 5.5, 8, 9.2)], [1.15, .75, .6, .75, .2], "Fall", 10)
    for k in range(7):
        a = math.tau * k / 7
        c, s = math.cos(a), math.sin(a)
        q = [V((c * r, s * r, z)) for r, z in ((0, 7.6), (.9, 8.9), (2.0, 8.7), (2.9, 7.2), (3.4, 5.0))]
        arc_tube(p, q, [.42, .45, .4, .32, .14], "Foam" if k % 2 else "Fall", 7)
        ico(p, (c * 3.6, s * 3.6, 3.6), .3, "Foam", 1)
    torus(p, 2.7, .42, "Foam", T((0, 0, .25)), 22, 6)
    torus(p, 4.1, .2, "Fall", T((0, 0, .15)), 26, 5)
    module("WATER_SPOUT", p, smooth_angle=60)
    p = Part(5)                                      # splash ring: a crown of water
    torus(p, 4.0, .7, "Fall", T((0, 0, .2)), 18, 6)
    for k in range(12):
        a = math.tau * k / 12 + p.rng.uniform(-.1, .1)
        h = p.rng.uniform(1.6, 3.2)
        base = V((4.0 * math.cos(a), 4.0 * math.sin(a), .3))
        tip = base + V((1.3 * math.cos(a), 1.3 * math.sin(a), h))
        arc_tube(p, [base, base.lerp(tip, .6) + V((0, 0, .3)), tip], [.65, .35, .1], "Fall", 7)
        ico(p, tip + V((.3 * math.cos(a), .3 * math.sin(a), .5)), .32, "Foam", 1)
    for k in range(10):
        a = math.tau * k / 10 + .2
        ico(p, (5.2 * math.cos(a), 5.2 * math.sin(a), .15), p.rng.uniform(.5, .9), "Foam", 1, .35)
    module("SPLASH_RING", p, smooth_angle=60)
    p = Part(4)                                      # waterfall: 12 wide, drops 26, thick and curved over the lip
    prof = ((7.0, 26.2), (4.8, 26.7), (3.1, 26.0), (2.0, 24.0), (1.3, 20.0), (.8, 14.0), (.4, 8.0), (0, 0))
    n = 12
    front, back = [], []
    for j, (y, z) in enumerate(prof):
        k = 1 + .12 * j / len(prof)
        front.append([V(((-6 + 12 * i / n) * k, y - .9 * math.sin(math.pi * i / n) - .35 * (i % 2), z + .5 * math.sin(math.pi * i / n))) for i in range(n + 1)])
        back.append([V(((-6 + 12 * i / n) * k, y + .5, z - .25)) for i in range(n + 1)])
    t = bmesh.new()
    F = [[t.verts.new(q) for q in row] for row in front]
    B = [[t.verts.new(q) for q in row] for row in back]
    for j in range(len(prof) - 1):
        for i in range(n):
            t.faces.new((F[j][i], F[j + 1][i], F[j + 1][i + 1], F[j][i + 1]))
            t.faces.new((B[j][i + 1], B[j + 1][i + 1], B[j + 1][i], B[j][i]))
        t.faces.new((F[j][0], B[j][0], B[j + 1][0], F[j + 1][0]))
        t.faces.new((F[j][n], F[j + 1][n], B[j + 1][n], B[j][n]))
    for i in range(n):
        t.faces.new((F[0][i], F[0][i + 1], B[0][i + 1], B[0][i]))
        t.faces.new((F[-1][i], B[-1][i], B[-1][i + 1], F[-1][i + 1]))
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    p._add(t, "Fall", Matrix(), 0)
    for i, j0, j1 in ((1, 1, 7), (3, 3, 7), (5, 0, 5), (7, 2, 7), (9, 1, 6), (11, 4, 7)):
        arc_tube(p, [front[j][i] + V((0, -.25, 0)) for j in range(j0, j1 + 1)], [.22 + .22 * math.sin(math.pi * (j - j0 + .5) / (j1 - j0 + 1)) for j in range(j0, j1 + 1)], "Foam", 6)
    for i in range(22):
        ico(p, (p.rng.uniform(-7, 7), p.rng.uniform(-2.8, .8), p.rng.uniform(0, 1.3)), p.rng.uniform(.6, 1.5), "Foam", 1, .7)
    module("WATERFALL", p, smooth_angle=55)
    p = Part(7)
    for i in range(16):
        ico(p, (p.rng.uniform(-5.5, 5.5), p.rng.uniform(-2, 1.6), p.rng.uniform(-.2, .3)), p.rng.uniform(.6, 1.4), "Foam", 1, .4)
    module("FOAM", p, smooth_angle=60)


def build_all():
    for f in (rocks, plants, fences, bunting, floodlight, podium, stairs, bleachers, cannons, stalls, floats, pads, water):
        f()
