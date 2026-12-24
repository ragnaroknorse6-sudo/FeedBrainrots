"""The assembled arena. Positions are read off the reference picture with dlib.onz / dlib.ony."""
from dlib import *
import mods
from mods import torus, hull, ROW_D
from wp_timber import tube
from chutes import frames, profile, loft, water_strip

SEA_Z, POOL_Z, BED_Z = -20.0, -3.0, -8.0
WADE_Z = -4.5
POOL_C, POOL_R = (0.0, 2.0), 84.0
FLOOR_R = 60.0
SIDES = ((-1, "BLUE", "Blue"), (1, "RED", "Red"))

# lobes: x, y, rx, ry, top z. Entries with x != 0 are written for the left side and mirrored.
LOBES = [
    (0, -99, 38, 17.5, 0.0),
    (-64, -72, 18, 16, -5.0),        # podium rock
    (-112, -36, 29, 26, 7.0),        # side lobe by the podium
    (-145, 6, 21, 28, 5.5),          # outer lobe (banner, umbrella)
    (-138, 46, 25, 25, 10.0),        # slide tower ground
    (-108, 92, 27, 27, 16.0),        # archway tier
    (-108, 141, 31, 24, 30.0),       # top tier (parasol)
    (-58, 128, 26, 26, 17.0),        # behind the arch foot
    (0, 118, 46, 24, 2.0),           # under the screen
    (0, 150, 36, 17, -9.0),          # ledge behind the mountain
]


def lobe_list():
    for L in LOBES:
        x, y, rx, ry, z = L
        yield L
        if x:
            yield (-x, y, rx, ry, z)


def in_pool(x, y, pad=0.0):
    return math.hypot(x - POOL_C[0], y - POOL_C[1]) < POOL_R + pad


def island():
    rng = random.Random(21)
    every = list(lobe_list())
    for x, y, rx, ry, z in every:
        place("LOBE_CORE", (x, y, -24), scale=(rx - 2.5, ry - 2.5, z + 23.2), group="ISLAND")
        place("GRASS_CAP", (x, y, z + .05), rz=rng.choice((0, 33, 71, 128)) if abs(rx - ry) < 1 else 0,
              scale=(rx / 20, ry / 20, 1), group="ISLAND")
        place("LOBE_COL", (x, y, z), scale=(rx + 1.5, ry + 1.5, 12), group="COLLISION")   # thick: fast landings must not pass through
        n = max(6, int(math.tau * (rx + ry) / 2 / 11.5))
        for i in range(n):
            a = math.tau * (i + rng.uniform(-.3, .3)) / n
            px, py = x + (rx - 2.8) * math.cos(a), y + (ry - 2.8) * math.sin(a)
            if in_pool(px, py, 3) or any((px - b) ** 2 / (c - 5) ** 2 + (py - d) ** 2 / (e - 5) ** 2 < 1 and f >= z
                                         for b, d, c, e, f in every if (b, d) != (x, y)):
                continue
            height = z - SEA_Z + 3
            yaw = math.degrees(a) + 90
            tiers = 3 if height > 30 else 2
            cuts = [0.0] + [(k + rng.uniform(-.22, .22)) / tiers for k in range(1, tiers)] + [1.0]
            out = rng.uniform(1.0, 3.4)
            for k, (f0, f1) in enumerate(zip(cuts, cuts[1:])):
                top = k == tiers - 1
                off = 0.0 if top else out * (1 - k / tiers) + rng.uniform(-.6, .6)
                z0 = SEA_Z - 3 + height * f0 - (1.6 if k else 0)
                z1 = z - 2.4 if top else SEA_Z - 3 + height * f1
                place(f"ROCK_{rng.choice('ABCD')}", (px + off * math.cos(a), py + off * math.sin(a), z0), rz=yaw + rng.uniform(-35, 35),
                      scale=(rng.uniform(.9, 1.6), rng.uniform(.75, 1.1), (z1 - z0 + (.8 if top else 0)) / 10), group="ISLAND")
            if rng.random() < .55:
                k = rng.uniform(.3, .85)
                place(f"ROCK_{rng.choice('ABCD')}", (px + (out + 4.5) * math.cos(a + .1), py + (out + 4.5) * math.sin(a + .1), SEA_Z - 2), rz=rng.uniform(0, 360),
                      scale=(k, k, k * rng.uniform(.7, 1.2)), group="ISLAND")


def shore():
    p = Part(17)
    every = list(lobe_list())
    for x, y, rx, ry, z in every:
        n = 48
        for i in range(n):
            a0, a1 = math.tau * i / n, math.tau * (i + 1) / n
            am = (a0 + a1) / 2
            qx, qy = x + (rx + 5) * math.cos(am), y + (ry + 5) * math.sin(am)
            if in_pool(qx, qy, 10) or any((qx - b) ** 2 / (c + 4) ** 2 + (qy - d) ** 2 / (e + 4) ** 2 < 1
                                          for b, d, c, e, _ in every if (b, d) != (x, y)):
                continue
            for off, w, seg in ((4.4, .8, True), (7.6, .25, i % 4 == 0)):
                if not seg:
                    continue
                k0, k1 = off + .9 * math.sin(i * 1.7), off + .9 * math.sin((i + 1) * 1.7)
                sheet(p, [[(x + (rx + k) * math.cos(a), y + (ry + k) * math.sin(a), 0) for a, k in ((a0, k0), (a1, k1))],
                          [(x + (rx + k + w) * math.cos(a), y + (ry + k + w) * math.sin(a), 0) for a, k in ((a0, k0), (a1, k1))]], "Foam", two=False)
    module("WATER_EDGE", p, flat=True)
    place("WATER_EDGE", (0, 0, SEA_Z + .25), name="DUEL_WATER_EDGE", group="WATER_EDGE")


def floor():
    p = Part(1)
    for a0, a1, fm, rm in ((90, 270, "FloorBlue", "DeepBlue"), (-90, 90, "FloorRed", "DeepRed")):
        sector(p, 0, FLOOR_R - 4.5, a0, a1, 0, fm, 40)
        A = [math.radians(a0 + (a1 - a0) * i / 40) for i in range(40, -1, -1)]
        rows = [[(r * math.cos(a), r * math.sin(a), z) for a in A] for r, z in
                ((FLOOR_R - 4.5, 0), (FLOOR_R - 4.3, -.6), (FLOOR_R - 1.5, -1.6), (FLOOR_R - 1.0, -7))]
        sheet(p, rows, rm, two=False)
    p.box((1.1, 2 * (FLOOR_R - 5), .1), "White", T((0, 0, .06)), 0)
    sector(p, 15.0, 16.0, 0, 360, .14, "White", 48)
    sector(p, 4.6, 5.8, 0, 360, .14, "White", 32)
    sector(p, 50.8, 52.2, 0, 360, .14, "White", 72)
    for i in range(24):                              # rounded rim blocks with a light strip
        mid = 7.5 + 15 * i
        rm = "DeepBlue" if 90 < mid < 270 else "DeepRed"
        A = [math.radians(mid - 7.1 + 14.2 * k / 4) for k in range(5)]
        prof = [(FLOOR_R - 5.0, -.3), (FLOOR_R - 4.6, .7), (FLOOR_R - 3.9, 1.15), (FLOOR_R - 1.0, 1.15), (FLOOR_R - .25, .8), (FLOOR_R, .1), (FLOOR_R, -3.6), (FLOOR_R - 2, -4.2)]
        t = bmesh.new()
        rows = [[t.verts.new((r * math.cos(a), r * math.sin(a), z)) for r, z in prof] for a in A]
        for u, v in zip(rows, rows[1:]):
            for k in range(len(prof) - 1):
                t.faces.new((u[k], v[k], v[k + 1], u[k + 1]))
        t.faces.new(rows[0])
        t.faces.new(rows[-1][::-1])
        bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
        p._add(t, rm, Matrix(), 0)
        p.box((.4, 12.0, .5), "Light", R(math.radians(mid), 4, "Z") @ T((FLOOR_R, 0, -2.4)), 0)
        if i % 3 == 1:
            p.box((2.2, 2.6, .4), "Light", R(math.radians(mid), 4, "Z") @ T((FLOOR_R - 2.4, 0, 1.2)), .15)
    sector(p, 0, POOL_R + 3, 0, 360, BED_Z, "PoolBed", 72, *POOL_C)
    module("BATTLE_FLOOR", p, smooth_angle=50)
    place("BATTLE_FLOOR", (0, 0, 0), name="DUEL_BATTLE_FLOOR")
    p = Part(1)
    prism(p, circle(FLOOR_R, 24), -4, 0, "Stone")
    module("FLOOR_COL", p)
    place("FLOOR_COL", (0, 0, 0), name="FLOOR_COL", group="COLLISION")

    n = 0
    for mod, px, py, team in (("PAD_RING", 637, 346, None), ("PAD_JUMP", 553, 361, None), ("PAD_RING", 504, 400, None),
                              ("PAD_JUMP", 532, 442, None), ("PAD_DISC", 571, 462, None), ("PAD_JET", 619, 464, "Blue"),
                              ("PAD_JET", 710, 345, "Pink"), ("PAD_GOLD", 841, 399, None), ("PAD_JET", 803, 443, "Blue"),
                              ("PAD_TARGET", 723, 466, None)):
        n += 1
        q = onz(px, py, 0)
        place(mod, (q.x, q.y, 0), team=team, name=f"DUEL_PADMESH_{n:02d}_{mod[4:]}")
        marker(f"DUEL_PAD_{n}", (q.x, q.y, 1), props={"kind": mod[4:]})
        if mod == "PAD_JET":
            place("WATER_SPOUT", (q.x, q.y, .2), name=f"DUEL_JET_PAD_{n}")


def pool():
    p = Part(1)
    sector(p, 57.5, POOL_R + 3, 0, 360, 0, "Water", 72, *POOL_C)
    module("POOL_WATER", p)
    place("POOL_WATER", (0, 0, POOL_Z), name="DUEL_WATER_POOL", group="WATER")
    # floor to stand on just under the water, high enough to jump out over the rim
    place("LOBE_COL", (*POOL_C, WADE_Z), scale=(POOL_R + 4, POOL_R + 4, 10), group="COLLISION")
    rng = random.Random(5)
    n = 52
    for i in range(n):
        a = math.tau * i / n
        x, y = POOL_C[0] + (POOL_R + 4) * math.cos(a), POOL_C[1] + (POOL_R + 4) * math.sin(a)
        front = y < -55                      # under the bridges and podiums the wall stays low
        top = POOL_Z + (rng.uniform(.5, 2.2) if front else rng.uniform(2.4, 4.6))
        place(f"ROCK_{rng.choice('ABCD')}", (x, y, -14), rz=math.degrees(a) + 90 + rng.uniform(-25, 25),
              scale=(rng.uniform(.95, 1.3), .75, (top + 14) / 10), group="ISLAND")
        if i % 2 == 0:
            place("FOAM", (POOL_C[0] + (POOL_R - 1.5) * math.cos(a), POOL_C[1] + (POOL_R - 1.5) * math.sin(a), POOL_Z), rz=math.degrees(a) + 90,
                  scale=(.7, .35, .35), group="WATER")
    for i, (px, py, col) in enumerate(((397, 407, "Yellow"), (395, 455, "Green"), (457, 498, "Yellow"), (497, 522, "Blue"),
                                       (854, 524, "Pink"), (953, 400, "Orange"), (612, 320, "Pink"), (673, 313, "Yellow"),
                                       (815, 328, "Blue"), (940, 455, "Green"))):
        q = onz(px, py, POOL_Z + .5)
        if math.hypot(q.x, q.y) < FLOOR_R + 5:
            k = (FLOOR_R + 5) / math.hypot(q.x, q.y)
            q = V((q.x * k, q.y * k, q.z))
        place("RING", (q.x, q.y, POOL_Z + .5), team=col, name=f"DUEL_RING_{i + 1:02d}", group="FLOATS")
    for i, (px, py, col) in enumerate(((459, 352, "Blue"), (888, 352, "Blue"), (645, 320, "Yellow"), (712, 312, "Yellow"))):
        q = onz(px, py, POOL_Z + 1)
        place("BUOY", (q.x, q.y, POOL_Z), team=col, scale=.85, name=f"DUEL_BUOY_{i + 1:02d}", group="FLOATS")
    q = onz(915, 478, POOL_Z + 1)
    place("CONE", (q.x, q.y, POOL_Z), scale=1.2, name="DUEL_BUOY_CONE", group="FLOATS")
    for i, (px, py) in enumerate(((562, 318), (782, 318))):
        a = onz(px, py, POOL_Z)
        place("WATER_SPOUT", a, scale=1.3, name=f"DUEL_JET_POOL_{i + 1}", group="WATER")


def podiums():
    for s, tag, col in SIDES:
        c = V((s * 64.0, -68.5, 3.0))
        place("PODIUM", c, rz=0 if s < 0 else 270, team=col, name=f"DUEL_PODIUM_{tag}")
        place("PODIUM_FLAG", c, rz=0 if s < 0 else 180, team=col, name=f"DUEL_FLAG_PODIUM_{tag}", group="FLAGS")
        place("PODIUM_COL", c, name=f"PODIUM_{tag}_COL", group="COLLISION")
        face = yaw_to(c, (0, 0))
        fwd = V((-math.sin(math.radians(face)), math.cos(math.radians(face)), 0))
        right = V((fwd.y, -fwd.x, 0))
        for i in range(3):
            marker(f"DUEL_PODIUM_{tag}_{i + 1}", c + fwd * 5.0 + right * (i - 1) * 6.0 + V((0, 0, .1)), rz=face)
            marker(f"DUEL_PET_{tag}_{i + 1}", (s * 27.0, -18 + 18 * i, .1), rz=90 * s)
        # pedestal boulders
        for k, a in enumerate((200, 250, 300) if s < 0 else (340, 290, 240)):
            ang = math.radians(a)
            place(f"ROCK_{'ABC'[k]}", (c.x + 11.5 * math.cos(ang), c.y + 11.5 * math.sin(ang), -6), rz=a + 90, scale=(.6, .45, .5 + .08 * k), group="DRESS")
        span("BRIDGE", V((s * 31.0, -94.0, .1)), V((s * 55.0, -77.0, 3.0)), 20, 0)
        stair(V((s * 73.0, -62.0, 3.0)), V((s * 90.0, -49.0, 7.0)), 10, "StoneDark")


def span(mod, a, b, length, rise, team=None, width=1.0):
    """Stretch a module that runs along +Y from a to b."""
    d = b - a
    run = math.hypot(d.x, d.y)
    pitch = math.degrees(math.atan2(d.z - rise * 0, run))
    place(mod, a, rz=yaw_to(a, b), rx=pitch, scale=(width, d.length / length, 1), team=team)
    place(mod + "_COL", a, rz=yaw_to(a, b), rx=pitch, scale=(width, d.length / length, 1), group="COLLISION")


def stair(a, b, width, mat="Stone", rails=True):
    """Stair from the low point a to the high point b."""
    if b.z < a.z:
        a, b = b, a
    run, rise = math.hypot(b.x - a.x, b.y - a.y), max(b.z - a.z, .6)
    assert math.degrees(math.atan2(rise, run)) < 40, (a, b)
    mat = "StoneDark" if mat == "Stone" else mat
    for mod, grp in (("STAIR" if rails else "STAIR_OPEN", "ARENA"), ("STAIR_COL", "COLLISION")):
        place(mod, a, rz=yaw_to(a, b), scale=(width / 8, run / 10, rise / 6), team=mat if mod != "STAIR_COL" else None, group=grp)


def walk(a, b, width, mat="Wood"):
    """Flat plank walkway between two points at one height."""
    d = V(b) - V(a)
    place("BOX_COL", (V(a) + V(b)) / 2, rz=yaw_to(a, b), scale=(width, d.length + 2, 1), group="COLLISION")
    place("WALK", (V(a) + V(b)) / 2 + V((0, 0, .02)), rz=yaw_to(a, b), scale=(width, d.length, 1))


def stands():
    """Straight stone bleacher blocks round the pool, with stairs between them."""
    k = 0
    for s, tag, _ in SIDES:
        mir = lambda deg: math.radians(deg if s < 0 else 180 - deg)
        for name, rows, rise, z0, ang, r0 in (("BLEACHER_HIGH", 6, 2.75, -.5, 128.5, 89.5), ("BLEACHER_HIGH", 6, 2.75, -.5, 145.5, 89.5),
                                               ("BLEACHER_LOW", 3, 2.4, -1.0, 173.0, 89.0), ("BLEACHER_LOW", 3, 2.4, -1.0, 189.5, 89.0)):
            a = mir(ang)
            out = V((math.cos(a), math.sin(a), 0))
            base = V((POOL_C[0], POOL_C[1], 0)) + out * r0
            face = math.degrees(a) - 90
            place(name, base + V((0, 0, z0)), rz=face, group="STANDS", name=f"{name}_{tag}_{int(ang)}")
            for i in range(rows):
                c = base + out * (ROW_D * i) + V((0, 0, z0 + rise * i))
                place("BOX_COL", c, rz=face, scale=(22, ROW_D, 6), group="COLLISION")
                if i == rows // 2:
                    k += 1
                    marker(f"DUEL_SPECTATOR_{k}", c + V((0, 0, 1.6)), rz=yaw_to(c, (0, 0)))
        for ang, top_r, top_z in ((117.0, 118, 17.5), (157.5, 112, 11.0)):
            a = mir(ang)
            pt = lambda r, z: V((POOL_C[0] + r * math.cos(a), POOL_C[1] + r * math.sin(a), z))
            stair(pt(86, .4), pt(top_r, top_z), 8, "Stone", rails=False)
    # small stand between the two waterfalls, under the screen
    for i in range(4):
        p = (0, 89 + 6 * i, -.5 + 3.0 * i)
        place("BOX_COL", p, scale=(30, 6.0, 6), group="COLLISION")
    place("BLEACHER_LOW", (0, 90.5, -.5), scale=(1.35, 1.35, 1.25), group="STANDS")
    fence_line([(-15, 85.6), (15, 85.6)], -.5)
    marker("DUEL_SPECTATOR_%d" % (k + 1), (0, 95, 4.6), rz=180)


# picture pixels and heights of the slide centre lines, left side
OPEN_SLIDE = ((300, 188, 43.4), (345, 196, 42.0), (388, 214, 39.0))
# the rest in arena studs: every bend wide enough for the chute, clear of itself and of the tube slide
OPEN_LOOP = ((-88.0, 41.0, 36.6), (-95.0, 42.5, 35.2), (-102.0, 45.0, 34.0), (-109.0, 44.0, 32.6), (-113.0, 38.0, 31.0), (-109.5, 31.5, 29.2),
             (-102.0, 29.5, 27.5), (-95.0, 32.5, 26.2),
             (-88.5, 36.5, 25.0), (-82.0, 40.5, 23.8), (-78.5, 48.0, 22.4), (-81.5, 55.5, 20.9), (-89.0, 58.5, 19.4), (-96.0, 55.5, 17.9),
             (-98.5, 49.0, 16.2), (-95.0, 43.5, 13.8), (-88.0, 42.0, 9.8), (-80.0, 40.0, 4.2), (-72.9, 36.0, -1.8))
TUBE_SLIDE = ((206, 248, 29.0), (246, 257, 27.0), (283, 278, 22.0), (318, 305, 15.0), (350, 325, 9.5))
TUBE_END = (386, 342, 8.2)             # mouth: the last piece is turned towards the viewer
TUBE_R, TUBE_WALL, OPEN_R, OPEN_WALL = 5.0, .7, 4.2, .85


SLIDE_PATHS = {}


def chute(name, pts, r, wall, angle, cols, segs):
    """Slide mesh with its origin under the pool end; returns (origin, floor path) in world space."""
    path = catmull(pts, segs)
    SLIDE_PATHS[name] = [q.copy() for q in path]
    end = path[-1].copy()
    origin = V((end.x, end.y, POOL_Z))
    local = [q - origin for q in path]
    F = frames(local, [0] * len(local))
    tube_ = angle == 180
    red = name.endswith("RED")
    body = ("SlideRed" if tube_ else "SlidePink") if red else "SlideBlue"
    band = "DeepRed" if red else "DeepBlue"
    dark = "DarkRed" if red else "DarkBlue"
    n = len(F)
    flare = [1.0 if tube_ else 1.0 + .34 * max(0.0, (i - (n - 10)) / 9) ** 2 for i in range(n)]   # flared exit
    p = Part(1)
    prof = profile(r, wall, angle, cols)
    per, last = 12, n - 1
    for a in range(0, last, per):
        b = min(a + per, last)
        loft(p, F[a:b + 1], prof, body, flare[a:b + 1])
    for c in list(range(0, last, per * 2 if not tube_ else per)) + [last]:      # raised joint bands
        q, t, s, u = F[c]
        e = [(q - t * .5, t, s, u), (q + t * .5, t, s, u)]
        rr = profile(r + wall - .15, .5, angle, cols)
        loft(p, e, [(x, y - (wall - .15)) for x, y in rr], body if not tube_ else band, [flare[c]] * 2)
    if not tube_:                                                  # thick rounded edges along both sides and the lip
        for side in (-1, 1):
            x = math.radians(angle) * side
            edge = [q + s_ * (k * (r + wall / 2) * math.sin(x)) + u * (k * r - k * (r + wall / 2) * math.cos(x)) for (q, _, s_, u), k in zip(F, flare)]
            mods.arc_tube(p, edge, [wall * .8] * n, body, 8)
        q, t, s_, u = F[-1]
        k = flare[-1]
        lip = [q + s_ * (k * (r + wall / 2) * math.sin(x)) + u * (k * r - k * (r + wall / 2) * math.cos(x)) for x in [math.radians(-angle + 2 * angle * i / 14) for i in range(15)]]
        mods.arc_tube(p, lip, [wall * .85] * 15, band, 8)
    else:                                                          # thick rounded mouth, dark inside, blank team board
        q, t, s_, u = F[-1]
        c = q + u * r
        m = T(c) @ t.to_track_quat("Z", "Y").to_matrix().to_4x4()
        p.lathe([(r, -2.2), (r + 1.8, -2.2), (r + 2.9, -1.2), (r + 3.2, .3), (r + 2.8, 1.6), (r + 1.5, 2.3), (r + .4, 1.8), (r - .05, .6)], body, m, 32)
        inner = [(r - .12) * math.sin(math.tau * i / 24) for i in range(25)]
        skin = [[q_ + s2 * ((r - .12) * math.sin(math.tau * i / 24)) + u2 * (r - (r - .12) * math.cos(math.tau * i / 24)) for i in range(25)] for q_, _, s2, u2 in F[-9:]]
        sheet(p, skin, dark, two=False)
        flat = V((t.x, t.y, 0)).normalized()
        sq = c + V((0, 0, r + 6.4)) - flat * 1.0
        face = math.radians(22 if not red else -22)
        M = T(sq) @ R(face, 4, "Z")
        p.box((15.5, 1.4, 8.0), band, M, .65)
        p.box((13.0, .4, 5.6), body, M @ T((0, -.72, 0)), .25)
        for x in (-4.2, 4.2):
            p.cyl(.4, 3.0, "Metal", M @ T((x, 0, -4.4)), 8, .1)
    module(name, p, smooth_angle=55)
    w = Part(1)
    a_ = math.radians(46 if not tube_ else 40)
    angles = [-a_ + 2 * a_ * i / 6 for i in range(7)]
    water_strip(w, F[:-9] if tube_ else F, r, angles, flare)
    q, t, s_, u = F[-1]
    k = flare[-1]
    flat = V((t.x, t.y, 0)).normalized()
    side = V((-flat.y, flat.x, 0))
    drop = q.z
    lip = [q + u * .35 + flat * d + V((0, 0, z)) for d, z in ((0, 0), (1.6, -.1), (3.0, -drop * .35), (4.0, -drop * .75), (4.6, -drop - .2))]
    half = k * (r - .35) * math.sin(a_)
    for lift in (() if tube_ else (0.0, .3)):
        sheet(w, [[a + side * (half * (1 - lift) * j / 2) + flat * lift + V((0, 0, lift * (1 - abs(j) / 2))) for j in range(-2, 3)] for a in lip], "Fall")
    module(name + "_WATER", w)
    col = Part(1)
    loft(col, F[::4] + ([F[-1]] if (n - 1) % 4 else []), profile(r, .5, angle, 6 if not tube_ else 10), "Stone",
         flare[::4] + ([flare[-1]] if (n - 1) % 4 else []))
    module(name + "_COL", col)
    place(name, origin, name="DUEL_" + name)
    place(name + "_WATER", origin, name="DUEL_WATER_" + name, group="WATER")
    place(name + "_COL", origin, name=name + "_COL", group="COLLISION")
    foot = V((end.x, end.y, POOL_Z)) + flat * (11 if tube_ else 6)
    place("SPLASH_RING", foot, scale=.7, name=f"DUEL_WATER_SPLASH_{name}", group="WATER")
    place("FOAM", foot, rz=math.degrees(math.atan2(flat.y, flat.x)) + 90, scale=.6, group="WATER")
    return origin, path


def tower_module():
    p = Part(1)                       # two decks: 14 and 33 above the base, roof above
    for x in (-6, 6):
        for y in (-6, 6):
            p.box((1.5, 1.5, 44), "WoodDark", T((x, y, 22)), .2)
            p.box((2.2, 2.2, 5), "Stone", T((x, y, -1.5)), .3)
    for z0, z1 in ((0, 13), (16, 23), (23, 30)):
        for y in (-6, 6):
            if z0 == 0:
                p.beam((-6, y, z0), (6, y, z1), .7, .7, "Wood", bevel=0)
                p.beam((6, y, z0), (-6, y, z1), .7, .7, "Wood", bevel=0)
            else:
                p.box((12, .7, .8), "Wood", T((0, y, z1)), .2)
                if y < 0:
                    p.beam((-6, y, z0), (6, y, z1), .65, .65, "Wood", bevel=.15)
                    p.beam((6, y, z0), (-6, y, z1), .65, .65, "Wood", bevel=.15)
        if z0 == 0:
            for x in (-6, 6):
                p.beam((x, -6, z0), (x, 6, z1), .7, .7, "Wood", up=V((1, 0, 0)), bevel=0)
                p.beam((x, 6, z0), (x, -6, z1), .7, .7, "Wood", up=V((1, 0, 0)), bevel=0)
    for z in (14, 33):
        p.box((14.6, 14.6, .9), "Wood", T((0, 0, z - .45)), .2)
    for x in (-6.8, 6.8):
        p.box((.5, 13.6, .6), "Wood", T((x, 0, 36.7)), .1)
        for y in (-3.4, 0, 3.4):
            p.box((.4, .4, 3.4), "WoodDark", T((x, y, 34.9)), 0)
    for y in (-6.8, 6.8):
        for x in (-4.6, 4.6):
            p.box((4.4, .5, .6), "Wood", T((x, y, 36.7)), .1)
    E, A = 9.6, V((0, 0, 52.5))       # gable roof, ridge along Y
    for s in (-1, 1):
        for i in range(5):
            x0, z0 = s * E * (1 - i / 5), 43 + 8 * i / 5
            x1, z1 = s * E * (1 - (i + 1) / 5), 43 + 8 * (i + 1) / 5
            p.beam(((x0 + x1) / 2, -8.6, (z0 + z1) / 2), ((x0 + x1) / 2, 8.6, (z0 + z1) / 2), math.hypot(x1 - x0, z1 - z0) + .35, .6,
                   "Roof" if i % 2 else "WoodDark", up=V((-(z1 - z0) * s * -1, 0, abs(x1 - x0))).normalized(), bevel=.1)
    for y in (-6.6, 6.6):
        t = bmesh.new()
        t.faces.new([t.verts.new(q) for q in ((-7.6, y, 43), (7.6, y, 43), (0, y, 49.6))])
        t.faces.new([t.verts.new(q) for q in ((7.6, y + .05, 43), (-7.6, y + .05, 43), (0, y + .05, 49.6))])
        p._add(t, "Wood", Matrix(), 0)
    module("SLIDE_TOWER", p)


def slides():
    tower_module()
    for s, tag, _ in SIDES:
        m = lambda q: V((-s * q.x, q.y, q.z))              # left is as read from the picture
        for kind, data, r, wall, angle, cols, segs in (("OPEN", OPEN_SLIDE, OPEN_R, OPEN_WALL, 97, 10, 96),
                                                       ("TUBE", TUBE_SLIDE, TUBE_R, TUBE_WALL, 180, 20, 48)):
            pts = []
            for px, py, z in data:
                q = onz(px, py, z)
                if kind == "TUBE":
                    q.z = max(q.z - r, POOL_Z - .6)       # path is the chute floor, picture gives the centre
                pts.append(m(q))
            if kind == "OPEN":
                pts += [m(V(q)) for q in OPEN_LOOP]
            if kind == "TUBE":
                q = onz(*TUBE_END[:2], TUBE_END[2])
                q.z -= r
                pts += [m(q + V((-3.0, 8.0, 1.0))), m(q)]
            name = f"SLIDE_{kind}_{tag}"
            origin, path = chute(name, pts, r, wall, angle, cols, segs)
            a, b = path[0], path[-1]
            marker(f"DUEL_SLIDE_{tag}_{kind}_START", a + V((0, 0, 1)), rz=yaw_to(a, pts[1]),
                   props={"inner_radius": r, "floor_path": [[round(c, 2) for c in q] for q in path[::4]]})
            marker(f"DUEL_SLIDE_{tag}_{kind}_END", b + V((0, 0, 1)), rz=yaw_to(pts[-2], b))
        start_o = onz(*OPEN_SLIDE[0][:2], OPEN_SLIDE[0][2])
        tower = V((s * 122.0, 63.0, 10.0))
        place("SLIDE_TOWER", tower, name=f"DUEL_SLIDE_TOWER_{tag}")
        for z in (14, 33):
            place("BOX_COL", tower + V((0, 0, z)), scale=(14.6, 14.6, 1), group="COLLISION")
        # top tier -> top deck, lawn -> middle deck, middle deck -> tube mouth
        stair(V((s * 124.0, 122.0, 30.0)), V((s * 124.0, 69.0, 43.0)), 8, "StoneDark")
        stair(V((s * 151.0, 66.0, 10.0)), V((s * 128.5, 66.0, 24.0)), 8, "StoneDark")
        t0 = onz(*TUBE_SLIDE[0][:2], TUBE_SLIDE[0][2])
        # the tube is entered from behind its mouth: landing with its own stair from the lawn
        tq = V((-s * t0.x, t0.y, TUBE_SLIDE[0][2] - TUBE_R))
        back_ = V((s * 148.5, 55.0, tq.z))
        walk(back_, tq, 9)
        stair(V((s * 156.0, 31.0, 10.0)), back_ + V((0, -5.5, 0)), 8, "StoneDark")
        place("BOX_COL", back_, scale=(9, 9, 1), group="COLLISION")
        place("WALK", back_, scale=(9, 9, 1))
        for dx in (-3.5, 3.5):
            place("LOBE_CORE", (back_.x + dx, back_.y, 9), scale=(.7, .7, back_.z - 10), group="DRESS")


def mountain():
    """One faceted craggy massif behind the screen, with stepped ledges down its back."""
    p = Part(61)
    rng = p.rng

    def crag(cx, cy, rx, ry, base, top, n=13, levels=6, mat="Rock"):
        rows = []
        t = bmesh.new()
        for j in range(levels):
            f = j / levels
            k = 1 - f ** 1.5 * .62
            z = base + (top - base) * (f + (rng.uniform(-.04, .04) if j else 0))
            rows.append([t.verts.new((cx + rx * k * math.cos(a) * j1, cy + ry * k * math.sin(a) * j1, z + rng.uniform(-3, 3) * (j > 0)))
                         for i in range(n) for a, j1 in [(math.tau * (i + .5 * (j % 2) + rng.uniform(-.25, .25)) / n, rng.uniform(.78, 1.15))]])
        apex = t.verts.new((cx, cy, top))
        k_top = .34
        for u, v in zip(rows, rows[1:]):
            for i in range(n):
                i1 = (i + 1) % n
                t.faces.new((u[i], u[i1], v[i]))
                t.faces.new((u[i1], v[i1], v[i]))
        for i in range(n):
            t.faces.new((rows[-1][i], rows[-1][(i + 1) % n], apex))
        bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
        light, dark, plain = [], [], []
        for fc in t.faces:
            r_ = rng.random()
            (light if r_ < .22 else dark if r_ < .42 else plain).append(fc.index if False else fc)
        for faces, m in ((plain, mat), (light, "RockLight"), (dark, "RockDark")):
            u = bmesh.new()
            for fc in faces:
                u.faces.new([u.verts.new(v.co) for v in fc.verts])
            p._add(u, m, Matrix(), 0)
        t.free()

    crag(2, 132, 42, 29, -12, 82, 15, 8)
    crag(-27, 130, 27, 24, -12, 60, 12, 6)
    crag(29, 132, 26, 24, -12, 66, 12, 6)
    crag(-46, 123, 18, 18, -12, 42, 10, 5)
    crag(47, 123, 18, 18, -12, 46, 10, 5)
    for i in range(7):                               # rock steps down the back face
        x = 24 - 1.0 * i
        hull(p, [(x + dx + rng.uniform(-.7, .7), 166 - 2.8 * i + dy + rng.uniform(-.6, .6), dz)
                 for dx in (-5, 5) for dy in (-2, 2) for dz in (-10, -7 + 3.6 * i)], "RockLight" if i % 2 else "Rock", .5)
    module("MOUNTAIN", p, flat=True)
    place("MOUNTAIN", (0, 0, 0), name="DUEL_MOUNTAIN", group="ISLAND")
    solid("MOUNTAIN_COL", MODULES["MOUNTAIN"])
    p = Part(1)
    sector(p, 0, 17, 0, 360, 0, "Water", 24)
    module("BACK_POOL", p)
    place("BACK_POOL", (-8, 156, -7.4), scale=(1, .55, 1), name="DUEL_WATER_BACK_POOL", group="WATER")
    for i in range(11):
        a = math.radians(-10 + 20 * i)
        place(f"ROCK_{'ABCD'[i % 4]}", (-8 + 18 * math.cos(a), 156 + 11 * math.sin(a), -10), rz=math.degrees(a) + 90, scale=(.6, .45, .45), group="ISLAND")
    place("WATERFALL", (-9, 158, -7.4), rz=180, scale=(1.3, 1, 1.45), name="DUEL_WATER_FALL_BACK", group="WATER")
    place("SPLASH_RING", (-9, 158, -7.4), scale=.9, name="DUEL_WATER_SPLASH_BACK", group="WATER")


def stage():
    """Screen frame, side wings, truss arch and posts as one static mesh; the screen faces stay apart."""
    Y = 93.0
    a, b = ony(567, 140, Y), ony(777, 227, Y)
    w, h, cz = b.x - a.x, a.z - b.z, (a.z + b.z) / 2
    sa, sb = ony(531, 150, Y), ony(562, 226, Y)
    sw, sh, scz = (sb.x - sa.x) * 1.08, sa.z - sb.z, (sa.z + sb.z) / 2
    p = Part(1)

    def panel(cx, cy, cz_, w_, h_, rz):
        M = T((cx, cy, cz_)) @ R(math.radians(rz), 4, "Z")
        p.box((w_, 2.4, h_), "Navy", M, 1.1)
        rr = 2.2
        ring_ = [V((sx * (w_ / 2 - rr) + rr * math.cos(t), -1.0, sz * (h_ / 2 - rr) + rr * math.sin(t)))
                 for sx, sz, a0 in ((1, 1, 0), (-1, 1, 90), (-1, -1, 180), (1, -1, 270)) for t in [math.radians(a0 + 90 * i / 5) for i in range(6)]]
        mods.arc_tube(p, [M @ q for q in ring_ + [ring_[0], ring_[1]]], [.85] * (len(ring_) + 2), "DeepBlue", 8, cap=False)

    panel(0, Y, cz, w, h, 0)
    for s in (-1, 1):
        panel(s * (w / 2 + sw / 2 + 1.6), Y - 2.4, scz, sw, sh, -24 * s)
        p.box((3.4, 3.4, cz - h / 2 + 8), "Metal", T((s * (w / 2 - 6), Y + 2.2, (cz - h / 2 - 8) / 2)), .4)
    arch_y = 99.0
    foot, top = ony(490, 212, arch_y), ony(672, 82, arch_y)
    A, B, zf, th = -foot.x, top.z - foot.z, foot.z, 7.0
    n = 16
    for sgn, col in ((-1, "Yellow"), (1, "Red")):
        ang = [math.pi / 2 - sgn * math.pi / 2 * i / n for i in range(n + 1)]
        outer = [V((A * math.cos(t), arch_y, zf + B * math.sin(t))) for t in ang]
        inner = [V(((A - th) * math.cos(t), arch_y, zf + (B - th) * math.sin(t))) for t in ang]
        for y in (-1.6, 1.6):
            o = V((0, y, 0))
            mods.arc_tube(p, [q + o for q in outer], [1.1] * (n + 1), col, 8)
            mods.arc_tube(p, [q + o for q in inner], [.9] * (n + 1), col, 8)
            for i in range(n):
                tube(p, [outer[i] + o, inner[i + 1] + o], .45, col, segs=5)
                tube(p, [inner[i] + o, outer[i] + o], .4, col, segs=5)
        for i in range(0, n + 1, 2):
            tube(p, [outer[i] + V((0, -1.6, 0)), outer[i] + V((0, 1.6, 0))], .45, col, segs=5)
    module("STAGE", p, smooth_angle=45)
    place("STAGE", (0, 0, 0), name="DUEL_STAGE")

    def face(name, w_, h_, mat):
        q = Part(1)
        t = bmesh.new()
        t.faces.new([t.verts.new(v) for v in ((-w_ / 2, 0, -h_ / 2), (w_ / 2, 0, -h_ / 2), (w_ / 2, 0, h_ / 2), (-w_ / 2, 0, h_ / 2))])
        q._add(t, mat, Matrix(), 0)
        q.bm.faces.ensure_lookup_table()
        for f in q.bm.faces:
            for l, uv in zip(f.loops, ((0, 0), (1, 0), (1, 1), (0, 1))):
                l[q.uv].uv = uv
        module(name, q)

    fw = w - 3.4
    fh = min(h - 3.4, fw * 400 / 1024)
    face("SCREEN_FACE", fw, fh, "ScreenLogo")
    place("SCREEN_FACE", (0, Y - 1.3, cz), name="DUEL_SCREEN_FACE")
    marker("DUEL_SCREEN", (0, Y - 1.35, cz), rz=180, props={"width": round(fw, 2), "height": round(fh, 2), "default_picture": "04_Textures/SCREEN_LOGO.png"})
    face("SIDE_SCREEN_FACE", sw - 3.0, sh - 3.0, "ScreenFace")
    for s in (-1, 1):
        c = V((s * (w / 2 + sw / 2 + 1.6), Y - 2.4, scz))
        r = math.radians(-24 * s)
        place("SIDE_SCREEN_FACE", c + V((math.sin(r) * 1.27, -math.cos(r) * 1.27, 0)), rz=-24 * s,
              name=f"DUEL_SCREEN_FACE_{'L' if s < 0 else 'R'}")
    return A, zf, arch_y


def solid(name, *meshes):
    """One closed, single-colour collision copy of a module (the coloured one is split into open shells)."""
    t = bmesh.new()
    for me in meshes:
        t.from_mesh(me)
    bmesh.ops.remove_doubles(t, verts=t.verts[:], dist=.01)
    for f in t.faces:
        f.material_index = 0
    me = bpy.data.meshes.new(name)
    t.to_mesh(me)
    t.free()
    me.materials.append(material("Stone"))
    MODULES[name] = me
    place(name, (0, 0, 0), group="COLLISION")


def back():
    rng = random.Random(9)

    def peak(x, y, base, top, w, d, mat=None):
        place(f"ROCK_{mat or rng.choice('ABCD')}", (x, y, base), rz=rng.uniform(-25, 25), scale=(w / 11, d / 11, (top - base) / 10), group="ISLAND")

    def cap(x, y, z, r):
        place("GRASS_CAP", (x, y, z - .2), scale=(r / 20, r / 20, 1), group="ISLAND")
        place("LOBE_COL", (x, y, z - .2), scale=(r + .5, r + .5, 6), group="COLLISION")

    mountain()
    A, zf, arch_y = stage()
    for x, y, z, col in ((2, 132, 80, "Red"), (-27, 130, 58, "Orange"), (29, 132, 64, "Blue")):
        place("PENNANT", (x, y, z), team=col, scale=1.4, name=f"DUEL_FLAG_PEAK_{col.upper()}_{int(x)}", group="FLAGS")
    for x, y, z, r in ((2, 132, 79.5, 11), (-27, 130, 57.5, 8), (29, 132, 63.5, 8), (-46, 123, 39.5, 7), (47, 123, 43.5, 7)):
        cap(x, y, z, r)
    # ledges in front of the massif, beside the falls
    for x, y, top, w in ((-56, 104, 22, 16), (-44, 101, 31, 15), (-34, 105, 24, 14), (-16, 100, 16, 10), (16, 100, 17, 10),
                         (34, 105, 25, 14), (44, 101, 30, 15), (56, 104, 21, 16), (-37, 95, 9, 9), (37, 95, 9, 9), (-9, 112, 25, 14), (9, 112, 23, 14)):
        peak(x, y, -12, top, w, 13)
        if abs(x) in (44, 16):
            cap(x, y, top + .2, w * .5)
    for s in (-1, 1):
        a = ony(672 + s * 72, 300, 93)
        tag = "L" if s < 0 else "R"
        place("WATERFALL", (a.x, 87.0, POOL_Z), scale=(1.1, 1, 1.02), name=f"DUEL_WATER_FALL_{tag}", group="WATER")
        place("SPLASH_RING", (a.x, 86, POOL_Z), scale=1.15, name=f"DUEL_WATER_SPLASH_{tag}", group="WATER")
        place("WATERFALL", (s * 40, 108, 22), scale=(.8, 1, .75), name=f"DUEL_WATER_UPPER_{tag}", group="WATER")
    for x in (-A + 3.5, A - 3.5):
        peak(x, arch_y + 2, -8, zf + 1, 13, 11, "B")


def cannon(n, kind, base, target, tilt, col):
    h = 5.0 * (1.0 if kind == "BIG" else .62)
    yaw = yaw_to(base, target)
    k_ = .95 if kind == "BIG" else 1.0
    h *= k_
    place(f"CANNON_{kind}_BASE", base, rz=yaw, scale=k_, name=f"DUEL_CANNONBASE_{n}")
    pivot = V(base) + V((0, 0, h))
    place(f"CANNON_{kind}_BARREL", pivot, rz=yaw, rx=tilt, scale=k_, team=col, name=f"DUEL_CANNONBARREL_{n}")
    L = 9.6 * (1.0 if kind == "BIG" else .62) * k_
    muzzle = pivot + Euler((math.radians(tilt), 0, math.radians(yaw)), "XYZ").to_matrix() @ V((0, L, 0))
    marker(f"DUEL_CANNON_{n}", muzzle, rz=yaw, rx=tilt)
    k = 1.0 if kind == "BIG" else .6
    place("WATER_ARC", muzzle, rz=yaw, rx=10, scale=k, name=f"DUEL_JET_CANNON_{n}", group="WATER")


def cannons():
    n = 0
    for s, tag, col in SIDES:
        base = onz(672 + s * 158, 572, .2)
        n += 1
        cannon(n, "BIG", V((base.x, base.y, .2)), V((s * 14, -52, 0)), 28, col)
    for s, tag, col in SIDES:
        a = math.radians(184 if s < 0 else -4)
        base = V((60.5 * math.cos(a), 60.5 * math.sin(a), .6))
        n += 1
        cannon(n, "SMALL", base, V((s * 25, -2, 0)), 18, col)


def taken(x, y, z, pad=1.6):
    """Is this spot already used by a prop, path, stair or walkway?"""
    for q in PLACEMENTS:
        m = q["module"]
        if not m.startswith(("STAIR", "WALK", "BRIDGE", "PATH", "STALL", "PICNIC", "TREE", "PINE", "BUSH", "FENCE", "CONE", "STONE_ARCH", "BANNER", "FLOWERS",
                             "GRASS_TUFT", "CANNON", "LIGHT_MAST", "SLIDE_TOWER", "PODIUM", "UMBRELLA", "ROCK", "MOUNTAIN")) or not -12 < q["position"][2] - z < 9:
            continue
        a = -math.radians(q["rotation"][2])
        dx, dy = x - q["position"][0], y - q["position"][1]
        s = q["scale"] if isinstance(q["scale"], (list, tuple)) else [q["scale"]] * 3
        lx, ly = dx * math.cos(a) - dy * math.sin(a), dx * math.sin(a) + dy * math.cos(a)
        k = .5 if m in ("TREE", "PINE") else 1.0             # the crown is overhead, the trunk is not
        cos = [v.co for v in MODULES[m].vertices]
        if all(min(c[i] for c in cos) * s[i] * k - pad < l < max(c[i] for c in cos) * s[i] * k + pad for i, l in ((0, lx), (1, ly))):
            return True
    return False


def tufts():
    """Grass tufts and flowers round the edges of the lawns."""
    rng = random.Random(77)
    every = list(lobe_list())
    for x, y, rx, ry, z in every:
        if y > 148:
            continue
        for i in range(13):
            a = rng.uniform(0, math.tau)
            k = rng.uniform(.72, .93)
            px, py = x + rx * k * math.cos(a), y + ry * k * math.sin(a)
            if in_pool(px, py, 6) or any((px - b) ** 2 / c ** 2 + (py - d) ** 2 / e ** 2 < 1 and f > z + .5
                                         for b, d, c, e, f in every if (b, d) != (x, y)):
                continue
            if taken(px, py, z):
                continue
            mod = "FLOWERS" if i % 5 == 0 else "GRASS_TUFT"
            place(mod, (px, py, z), rz=rng.uniform(-30, 30), scale=rng.uniform(.8, 1.25), group="DRESS")


def underside():
    """Closed, tapering rock under the whole floating island."""
    every = list(lobe_list())
    C = V((0, 22, 0))
    N = 44
    rim = []
    for i in range(N):
        a = math.tau * i / N
        d = V((math.cos(a), math.sin(a), 0))
        far = 60.0
        for x, y, rx, ry, _ in every:
            # furthest point of each lobe along this direction
            for k in range(36):
                b = math.tau * k / 36
                q = V((x + (rx - 1) * math.cos(b), y + (ry - 1) * math.sin(b), 0)) - C
                if q.length and q.normalized().dot(d) > math.cos(math.tau / N):
                    far = max(far, q.dot(d))
        rim.append(far)
    p = Part(88)
    rng = p.rng
    t = bmesh.new()
    rows = []
    for j, (k, z) in enumerate(((.9, -17), (.93, -27), (.84, -40), (.76, -52), (.6, -66), (.45, -78), (.3, -92), (.14, -106))):
        rows.append([t.verts.new(C + V((math.cos(math.tau * (i + .5 * (j % 2)) / N) * rim[i] * k * (rng.uniform(.88, 1.07) if j > 1 else 1),
                                        math.sin(math.tau * (i + .5 * (j % 2)) / N) * rim[i] * k * (rng.uniform(.88, 1.07) if j > 1 else 1),
                                        z + (rng.uniform(-6, 6) if j > 1 else 0)))) for i in range(N)])
    tip = t.verts.new(C + V((4, -3, -120)))
    t.faces.new(rows[0])
    for u, v in zip(rows, rows[1:]):
        for i in range(N):
            i1 = (i + 1) % N
            t.faces.new((u[i], v[i], u[i1]))
            t.faces.new((u[i1], v[i], v[i1]))
    for i in range(N):
        t.faces.new((rows[-1][i], tip, rows[-1][(i + 1) % N]))
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    buckets = {"Rock": [], "RockDark": [], "RockLight": []}
    for f in t.faces:
        r = rng.random()
        buckets["RockLight" if r < .18 else "RockDark" if r < .55 else "Rock"].append(f)
    for m, faces in buckets.items():
        u = bmesh.new()
        for f in faces:
            u.faces.new([u.verts.new(v.co) for v in f.verts])
        p._add(u, m, Matrix(), 0)
    t.free()
    for _ in range(46):                              # hanging crags, each a closed lump
        a, k = rng.uniform(0, math.tau), rng.uniform(.25, .82)
        i = int(a / math.tau * N) % N
        cx, cy = C.x + math.cos(a) * rim[i] * k, C.y + math.sin(a) * rim[i] * k
        zt = -30 - (1 - k) * 62
        w, hgt = rng.uniform(10, 18), rng.uniform(12, 24)
        hull(p, [(cx + w * math.cos(b) * rng.uniform(.6, 1.1), cy + w * math.sin(b) * rng.uniform(.6, 1.1), zt + rng.uniform(-3, 4)) for b in (math.tau * q / 7 for q in range(7))]
             + [(cx + w * .5 * math.cos(b), cy + w * .5 * math.sin(b), zt - hgt * .5) for b in (math.tau * q / 4 for q in range(4))]
             + [(cx + rng.uniform(-2, 2), cy + rng.uniform(-2, 2), zt - hgt)], rng.choice(("Rock", "RockDark", "Rock")), .7)
    module("UNDERSIDE_ROCK", p, flat=True)
    place("UNDERSIDE_ROCK", (0, 0, 0), name="UNDERSIDE_ROCK", group="UNDERSIDE")
    solid("UNDERSIDE_COL", MODULES["UNDERSIDE_ROCK"])


def fence_line(pts, z, group="DRESS"):
    for a, b in zip(pts, pts[1:]):
        a, b = V((a[0], a[1], z)), V((b[0], b[1], z))
        L = (b - a).length
        n = max(1, round(L / 8))
        d = (b - a) / n
        for i in range(n):
            m = a + d * (i + .5)
            if math.hypot(abs(m.x) - 81.5, m.y - 30) < 10:      # keep clear of the slide exits
                continue
            place("FENCE", a + d * i, rz=math.degrees(math.atan2(d.y, d.x)), scale=(d.length / 8, 1, 1), group=group)


def bunting_line(a, b, k=None):
    a, b = V(a), V(b)
    n = k or max(1, round((b - a).length / 26))
    d = (b - a) / n
    for i in range(n):
        yaw = math.degrees(math.atan2(d.y, d.x))
        pitch = -math.degrees(math.atan2(d.z, math.hypot(d.x, d.y)))
        place("BUNTING", a + d * i, rz=yaw, ry=pitch, scale=(d.length / 24, 1, 1), group="FLAGS")


def dress():
    rng = random.Random(44)
    p = Part(1)
    for x in (-10, 10):
        p.cyl(.6, 4.4, "WoodDark", T((x, -85, 2.2)), 8, .2)
    tube(p, [(-10 + 20 * i / 8, -85, 3.6 - 5 * (i / 8) * (1 - i / 8)) for i in range(9)], .28, "Gold", segs=5)
    module("ROPE_RAIL", p)
    place("ROPE_RAIL", (0, 0, 0), group="DRESS")
    put = lambda mod, px, py, z, **kw: place(mod, onz(px, py, z), group=kw.pop("group", "DRESS"), **kw)
    for s, tag, col in SIDES:
        M = lambda x, y, z: V((-s * x, y, z))             # written with left-side (negative x) values

        def both(mod, px, py, z, **kw):
            q = onz(px, py, z)
            place(mod, M(q.x, q.y, q.z), group="DRESS", **kw)

        # front lobe half
        place("ROCK_B", (s * 26, -86.5, -.6), rz=25 * s, scale=(.75, .65, .55), group="DRESS")
        fence_line([(s * 33, -105), (s * 22, -110), (s * 7, -111)], 0)
        for k, (x, y) in enumerate(((5, -101), (15, -101), (24, -98), (31, -93))):
            place("PATH_PATCH", (s * x, y, .02 * k), rz=s * 25 * max(0, k - 1), scale=(.85, .75, 1), group="DRESS")
        place("FLOWERS", (s * 9, -108, 0), group="DRESS")
        place("FLOWERS", (s * 14, -87.5, 0), group="DRESS")
        # podium rock dressing
        place("ROCK_A", (s * 72, -82, -5), rz=30, scale=(.8, .7, .6), group="DRESS")
        place("BUSH", (s * 76, -76, -4.8), group="DRESS")
        # side lobe
        fence_line([M(-135, -38, 0)[:2], M(-131, -52, 0)[:2], M(-113, -59, 0)[:2], M(-99, -56, 0)[:2]], 7)
        fence_line([M(-88, -36, 0)[:2], M(-84, -20, 0)[:2]], 7)
        place("PATH_PATCH", M(-104, -35, 7), rz=30 * s, scale=(1.25, 1.4, 1), group="DRESS")
        both("TREE", 196, 448, 7, scale=1.25)
        both("BUSH", 236, 458, 7)
        both("FLOWERS", 150, 436, 7)
        both("BUSH", 270, 528, -5, scale=1.15)
        # outer lobe: banner, umbrella, pines, rail
        fence_line([M(-158.5, -12, 0)[:2], M(-163, 0, 0)[:2], M(-163, 12, 0)[:2], M(-158.5, 21, 0)[:2]], 5.5)
        place("BANNER", M(-158.5, -3, 5.5), rz=0 if s < 0 else 180, team=col, name=f"DUEL_FLAG_BANNER_{tag}", group="FLAGS")
        place("STALL", M(-155, 9.5, 5.5), rz=-90 * s, scale=.75, team="Blue" if s < 0 else "Orange", group="DRESS")
        place("PINE", M(-151, -13, 5.5), scale=1.2, group="DRESS")
        place("PINE", M(-127, 31, 10), scale=1.0, group="DRESS")
        place("TREE", M(-129.5, 11, 5.5), scale=1.2, group="DRESS")
        place("BUSH", M(-154, 20, 5.5), scale=1.0, group="DRESS")
        place("PATH_PATCH", M(-133, -1, 5.5), scale=.9, group="DRESS")
        # around the tower
        fence_line([M(-158.7, 37, 0)[:2], M(-161, 46, 0)[:2], M(-158.5, 56, 0)[:2]], 10)
        # archway tier with stall
        place("STONE_ARCH", M(-104, 98, 16), scale=1.0, group="DRESS")
        place("STALL", M(-90, 87, 16), rz=-18 * s, scale=1.0, team="PinkAwn", name=f"DUEL_STALL_{tag}", group="DRESS")
        place("TREE", M(-114.2, 108, 16), scale=.75, group="DRESS")
        fence_line([M(-101, 68.5, 0)[:2], M(-90, 75, 0)[:2]], 16)
        stair(M(-104, 100, 16), M(-104, 117.6, 30), 9, "Grey")
        # top tier: parasol, picnic, trees
        place("UMBRELLA", M(-104, 144, 30), team="Yellow" if s < 0 else "Red", scale=1.25, group="DRESS")
        for x, y, z, rz in ((-97, -55.5, 10.4, 0), (-162.4, 6.7, 8.6, -90 if s < 0 else 90), (-160.0, 47, 13.1, -90 if s < 0 else 90), (-29, -108, 3.4, 0)):
            place("LIFE_RING", M(x, y - .7, z), rz=rz, group="DRESS")
        for x, y, z in ((-90, -30, 7), (-34, -101.5, 0), (-148, 18, 5.5)):
            place("CONE", M(x, y, z), group="DRESS")
        place("PICNIC", M(-101, 134, 30), rz=12 * s, group="DRESS")
        place("PICNIC", M(-115, 140, 30), rz=-20 * s, group="DRESS")
        place("TREE", M(-87.5, 146, 30), scale=1.15, group="DRESS")
        place("PINE", M(-83.5, 133.5, 30), scale=1.1, group="DRESS")
        place("PINE", M(-129, 139, 30), scale=1.3, group="DRESS")
        cap_z = 30
        fence_line([M(-135, 132, 0)[:2], M(-129.5, 125.5, 0)[:2]], cap_z)
        fence_line([M(-98, 120.5, 0)[:2], M(-89, 124, 0)[:2]], cap_z)
        # rail along the pool in front of the stands
        a_ = [math.radians(d if s < 0 else 180 - d) for d in range(116, 192, 6)]
        for a0, a1 in zip(a_, a_[1:]):
            if 154 <= (math.degrees(a0) if s < 0 else 180 - math.degrees(a0)) < 160:
                continue
            fence_line([(86.3 * math.cos(a0), 2 + 86.3 * math.sin(a0)), (86.3 * math.cos(a1), 2 + 86.3 * math.sin(a1))], 0)
        # floodlights: outer pair and back pair
        for px, py, y, z0 in ((258, 116, 88, 10), (505, 75, 122, 20)):
            q = ony(px, py, y)
            x = -s * q.x
            place("LIGHT_MAST", (x, y, z0), scale=(1.1, 1.1, (q.z - z0) / 30))
            place("LAMP_GRID", (x, y, q.z), rz=-12 * s if y < 100 else 0, name=f"DUEL_LAMPS_{tag}_{'SIDE' if y < 100 else 'BACK'}")
            if y > 100:
                place("ROCK_C", (x, y + 2, -6), scale=(1.8, 1.6, (z0 + 6) / 10), group="ISLAND")
                place("GRASS_CAP", (x, y + 2, z0), scale=(.4, .4, 1), group="ISLAND")
                place("LOBE_COL", (x, y + 2, z0), scale=(8.5, 8.5, 6), group="COLLISION")
        # bunting: banner -> side floodlight -> back floodlight -> centre
        banner = M(-158.5, -3, 24)
        side_l = ony(258, 100, 88)
        back_l = ony(505, 62, 122)
        side_l, back_l = M(side_l.x, side_l.y, side_l.z), M(back_l.x, back_l.y, back_l.z)
        bunting_line(banner, side_l)
        bunting_line(side_l, back_l)
        bunting_line(M(back_l.x * -s, 122, back_l.z) if False else back_l, ony(672 + s * 92, 92, 128))
        bunting_line(M(-116, 90, 41), M(-70, 98, 38))
        bunting_line(ony(672 + s * 160, 236, 88), ony(672 + s * 72, 262, 88), 1)
        # landing spot for visitors is on the front lobe
    bunting_line(ony(585, 112, 95), ony(760, 112, 95), 2)
    tufts()


def links():
    """Stairs and walkways that join the lawns, stands and tiers."""
    for s, tag, _ in SIDES:
        M = lambda x, y, z: V((-s * x, y, z))
        stair(M(-141, 13, 5.5), M(-140, 23.5, 10), 9, "Stone")
        stair(M(-121, 52, 10), M(-111, 69, 16), 8, "Stone")
        walk(M(-103.5, 45, 11), M(-116, 46, 10), 9)
        walk(M(-53, 106, 17.4), M(-86, 101, 16), 9)
        walk(M(-118, -22, 6.6), M(-141, -6, 5.8), 10, "Dirt")


def markers():
    marker("DUEL_FLOOR_CENTRE", (0, 0, 0))
    marker("DUEL_ENTRANCE", (0, -101, .2), rz=0)
    marker("DUEL_LOCK_ZONE", (0, 0, 10), props={"half_x": 87.0, "half_y": 90.0, "half_z": 24.0})


def build():
    island()
    shore()
    floor()
    pool()
    podiums()
    stands()
    slides()
    back()
    underside()
    cannons()
    links()
    dress()
    markers()
