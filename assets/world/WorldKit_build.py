# Builds the v2 Sky Islands world kit (step W1) in Blender.
# Run inside Blender: exec(open(r"<repo>/assets/world/WorldKit_build.py").read())
#
# Units: 1 Blender unit = 1 stud. Z up here; with FBX export -Z forward / Y up,
# Blender +Y becomes Roblox -Z (front). Walkable tops are at height 0.
# A piece is a collection "WK_<name>" holding one mesh per colour, all with
# their origin at the piece origin and identity transforms.
# Ridge pieces: origin is the start connector, the strip runs toward +X.

import bpy, bmesh, math, random
from mathutils import Matrix, Vector

# ---------------------------------------------------------------- settings
RIDGE_HALF = 42.0
STRAIGHT_LEN = 144.0
# Plot ring: 8 curved segments around the generator island, one plot each.
CURVE_RADIUS = 280.0
CURVE_ANGLE = math.radians(45)
CURVE_LEN = CURVE_RADIUS * CURVE_ANGLE
CAP_LEN = 40.0
PLOT = 60.0

PAL = {
    "Grass": (112, 222, 72), "Soil": (232, 136, 72), "Rock": (158, 112, 214), "RockDark": (118, 82, 180),
    "Path": (255, 232, 168), "White": (255, 252, 244), "Pink": (255, 105, 170), "Red": (255, 74, 88),
    "Orange": (255, 152, 48), "Yellow": (255, 214, 40), "Lime": (168, 232, 52), "Green": (44, 186, 96),
    "Cyan": (60, 214, 240), "Blue": (64, 140, 255), "Purple": (170, 92, 255), "Dark": (66, 58, 92),
    "Wood": (190, 112, 60), "Cloud": (248, 250, 255), "CloudPink": (255, 222, 240),
}


def lin(c):
    c /= 255
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4


def mat(name):
    m = bpy.data.materials.get("WK_" + name) or bpy.data.materials.new("WK_" + name)
    col = [lin(v) for v in PAL[name]] + [1]
    m.diffuse_color = col
    m.use_nodes = True
    bsdf = m.node_tree.nodes.get("Principled BSDF")
    bsdf.inputs["Base Color"].default_value = col
    bsdf.inputs["Roughness"].default_value = 0.75
    return m


# ---------------------------------------------------------------- reset
for s in list(bpy.data.scenes):
    if s.name.startswith("WorldKit"):
        bpy.data.scenes.remove(s)
for o in list(bpy.data.objects):
    if not o.users_scene or any(c.name.startswith(("Piece_", "WK_")) for c in o.users_collection):
        bpy.data.objects.remove(o, do_unlink=True)
for c in list(bpy.data.collections):
    if c.name.startswith(("Piece_", "WK_")):
        bpy.data.collections.remove(c)
for me in list(bpy.data.meshes):
    if me.users == 0:
        bpy.data.meshes.remove(me)

scene = bpy.data.scenes.new("WorldKit")
scene.unit_settings.system = 'METRIC'
scene.unit_settings.scale_length = 1.0

# ---------------------------------------------------------------- piece builder
PIECES = {}


class Piece:
    def __init__(self, name, smooth=False):
        self.name, self.smooth, self.groups = name, smooth, {}
        PIECES[name] = self

    def add(self, color, bm, M=None):
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        if M is not None:
            bm.transform(M)
        g = self.groups.setdefault(color, ([], []))
        off = len(g[0])
        bm.verts.index_update()
        g[0].extend(v.co.copy() for v in bm.verts)
        g[1].extend([off + v.index for v in f.verts] for f in bm.faces)
        bm.free()

    def box(self, color, size, pos, bevel=0.6, rz=0.0, rx=0.0, ry=0.0):
        bm = bmesh.new()
        bmesh.ops.create_cube(bm, size=1)
        bm.transform(Matrix.Diagonal((*size, 1)))
        if bevel:
            bmesh.ops.bevel(bm, geom=bm.edges[:], offset=min(bevel, min(size) * 0.45), segments=1,
                            affect='EDGES', profile=0.5)
        self.add(color, bm, Matrix.Translation(pos) @ Matrix.Rotation(rz, 4, 'Z')
                 @ Matrix.Rotation(ry, 4, 'Y') @ Matrix.Rotation(rx, 4, 'X'))

    def cyl(self, color, r1, r2, h, pos, seg=12, bevel=0.0, M=None):
        """Cylinder or cone standing on pos."""
        bm = bmesh.new()
        bmesh.ops.create_cone(bm, cap_ends=True, segments=seg, radius1=r1, radius2=max(r2, 0.001), depth=h)
        if bevel:
            edges = [e for e in bm.edges if abs(e.verts[0].co.z - e.verts[1].co.z) < 1e-5]
            bmesh.ops.bevel(bm, geom=edges, offset=bevel, segments=1, affect='EDGES', profile=0.5)
        T = Matrix.Translation(pos)
        if M is not None:
            T = T @ M
        self.add(color, bm, T @ Matrix.Translation((0, 0, h / 2)))

    def ball(self, color, r, pos, sub=2, scale=(1, 1, 1), flat=None, jitter=0.0, seed=0):
        bm = bmesh.new()
        bmesh.ops.create_icosphere(bm, subdivisions=sub, radius=r)
        rng = random.Random(seed)
        for v in bm.verts:
            if jitter:
                v.co *= 1 + rng.uniform(-jitter, jitter)
            v.co = Vector((v.co.x * scale[0], v.co.y * scale[1], v.co.z * scale[2]))
            if flat is not None:
                v.co.z = max(v.co.z, flat - pos[2])
        self.add(color, bm, Matrix.Translation(pos))

    def loft(self, color, rings, cap=True):
        """Connect equal-length point rings into a closed shell."""
        bm = bmesh.new()
        vs = [[bm.verts.new(p) for p in ring] for ring in rings]
        n = len(rings[0])
        for a, b in zip(vs, vs[1:]):
            for i in range(n):
                bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
        if cap:
            bm.faces.new(vs[0])
            bm.faces.new(vs[-1])
        bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.001)
        self.add(color, bm)

    def finish(self):
        coll = bpy.data.collections.new("WK_" + self.name)
        for color, (verts, faces) in self.groups.items():
            me = bpy.data.meshes.new(f"{self.name}_{color}")
            me.from_pydata(verts, [], faces)
            me.validate()
            me.materials.append(mat(color))
            if self.smooth:
                for p in me.polygons:
                    p.use_smooth = True
            coll.objects.link(bpy.data.objects.new(f"{self.name}_{color}", me))
        self.coll = coll


# ---------------------------------------------------------------- round islands
def outline(radius, n, wobble, seed):
    rng = random.Random(seed)
    return [(math.cos(a) * radius * k, math.sin(a) * radius * k)
            for a, k in ((math.tau * i / n, 1 + rng.uniform(-wobble, wobble)) for i in range(n))]


def ring(pts, k, z, zj=0.0, rng=None):
    return [(x * k, y * k, z + (rng.uniform(-zj, zj) if rng else 0)) for x, y in pts]


def island(p, radius, depth, seed, n=28, thick=1.0):
    rng = random.Random(seed)
    pts = outline(radius, n, 0.05, seed)
    bev = 2.0 / radius
    lip = [-(3.5 + (2.5 if i % 2 else 0) * thick) for i in range(n)]
    p.loft("Grass", [ring(pts, 0.9, -4), [(x, y, lip[i]) for i, (x, y) in enumerate(pts)],
                     ring(pts, 1.0, -2), ring(pts, 1 - bev, 0)])
    p.loft("Soil", [ring(pts, 0.87, -13 * thick, 1.2, rng), ring(pts, 0.985, -8), ring(pts, 0.95, -3.5)])
    top = -11.5 * thick
    p.loft("Rock", [ring(pts, 0.34, top - depth * 0.55, depth * 0.08, rng),
                    ring(pts, 0.66, top - depth * 0.28, depth * 0.06, rng),
                    ring(pts, 0.9, top)])
    low = outline(radius * 0.36, 10, 0.18, seed + 5)
    p.loft("RockDark", [ring(low, 0.08, top - depth), ring(low, 0.7, top - depth * 0.74, depth * 0.05, rng),
                        ring(low, 1.05, top - depth * 0.5)])
    for i in range(5):
        a = math.tau * i / 5 + rng.uniform(-0.3, 0.3)
        r = radius * rng.uniform(0.5, 0.66)
        s = radius * rng.uniform(0.09, 0.14)
        x, y = math.cos(a) * r, math.sin(a) * r
        h = depth * rng.uniform(0.3, 0.55)
        p.cyl("RockDark", s * 0.1, s, h, (x, y, top - depth * 0.2 - h), seg=6)


for name, radius, depth, seed in (("Island_S", 30, 26, 3), ("Island_M", 50, 44, 8), ("Island_L", 80, 68, 15)):
    island(Piece(name), radius, depth, seed)


# ---------------------------------------------------------------- ridge strip
def straight_path(s):
    return Vector((s, 0, 0)), Vector((0, 1, 0))


def curve_path(s):
    a = s / CURVE_RADIUS
    pos = Vector((CURVE_RADIUS * math.sin(a), -CURVE_RADIUS * (1 - math.cos(a)), 0))
    return pos, Vector((math.sin(a), math.cos(a), 0))  # second value: left normal


def sweep(p, color, path, stations, profile):
    """profile(i, s) returns (lateral, z) points around the cross section."""
    rings = []
    for i, s in enumerate(stations):
        pos, left = path(s)
        rings.append([pos + left * u + Vector((0, 0, z)) for u, z in profile(i, s)])
    p.loft(color, rings)


def ridge(name, path, length, seed, cap=False):
    p = Piece(name)
    n = 10 if cap else 18
    st = [length * i / n for i in range(n + 1)]
    rng = random.Random(seed)
    bumps = [rng.uniform(-1, 1) for _ in st]
    deep = [rng.uniform(-1, 1) for _ in st]
    bumps[0] = deep[0] = 0
    if not cap:
        bumps[-1] = deep[-1] = 0

    def width(s):
        if not cap:
            return 1.0
        return max(math.sqrt(max(0.0, 1 - (s / length) ** 2)), 0.06)

    def grass(i, s):
        w = (RIDGE_HALF + bumps[i] * 1.6) * width(s)
        lip = -(3.5 + (2.5 if i % 2 else 0))
        return [(w - 2 * width(s), 0), (w, -2), (w, lip), (w - 3 * width(s), -4.5),
                (-w + 3 * width(s), -4.5), (-w, lip), (-w, -2), (-w + 2 * width(s), 0)]

    def soil(i, s):
        w = (RIDGE_HALF - 0.6 + bumps[i] * 1.4) * width(s)
        low = -13.5 - deep[i] * 1.2
        return [(w, -3.5), (w, -9.5), (w * 0.9, low), (-w * 0.9, low), (-w, -9.5), (-w, -3.5)]

    def rock(i, s):
        k = width(s)
        w = (RIDGE_HALF - 6 + bumps[i] * 2) * k
        d = (30 + deep[i] * 6 + (4 if i % 3 == 1 else 0) * (0 < i < n)) * (0.35 + 0.65 * k)
        return [(w, -11.5), (w * 0.72, -11.5 - d * 0.5), (w * 0.28, -11.5 - d),
                (-w * 0.28, -11.5 - d * 0.9), (-w * 0.72, -11.5 - d * 0.5), (-w, -11.5)]

    sweep(p, "Grass", path, st, grass)
    sweep(p, "Soil", path, st, soil)
    sweep(p, "Rock", path, st, rock)
    # hanging dark spikes under the strip
    for i in range(1 if cap else 4):
        s = length * (0.3 if cap else (i + 0.5) / 4)
        pos, left = path(s)
        q = pos + left * rng.uniform(-9, 9) * width(s)
        h = rng.uniform(16, 24)
        p.cyl("RockDark", 0.6, rng.uniform(7, 10) * width(s), h, (q.x, q.y, -34 - h * 0.6), seg=6)


ridge("Ridge_Straight", straight_path, STRAIGHT_LEN, 21)
ridge("Ridge_Curved", curve_path, CURVE_LEN, 34)
ridge("Ridge_EndCap", straight_path, CAP_LEN, 55, cap=True)

# ---------------------------------------------------------------- arena
# One solid base: generator in the middle, 8 plots on a circle of PLOT_RADIUS.
# Shops, trees and grass are separate models placed on the empty grass.
PLOT_RADIUS = 380.0
ARENA_R = 445.0


def annulus(p, color, r0, r1, z0, z1, n=64):
    rings = [[(math.cos(math.tau * i / n) * r, math.sin(math.tau * i / n) * r, z) for i in range(n)]
             for r, z in ((r0, z0), (r1, z0), (r1, z1), (r0, z1), (r0, z0))]
    p.loft(color, rings, cap=False)


p = Piece("Arena_Base")
island(p, ARENA_R, 120, 77, n=64, thick=1.6)
p.cyl("Path", 46, 46, 0.6, (0, 0, -0.3), seg=32)
annulus(p, "Purple", 36, 40, 0.0, 0.5, 32)
annulus(p, "Path", PLOT_RADIUS - 52, PLOT_RADIUS - 38, -0.3, 0.25)
for i in range(8):
    a = math.radians(45 * i)
    mid = (45 + PLOT_RADIUS - 46) / 2
    p.box("Path", (PLOT_RADIUS - 91, 14, 0.5), (math.cos(a) * mid, math.sin(a) * mid, 0.0), bevel=0.15, rz=a)

p = Piece("Plot_Pad")  # 60x60, front (gate side) is +Y
p.box("Path", (PLOT - 4, PLOT - 4, 1.0), (0, 0, 0.1), 0.3)
for s in (-1, 1):
    p.box("Purple", (3, PLOT, 1.4), (s * (PLOT / 2 - 1.5), 0, 0.2), 0.5)
p.box("Purple", (PLOT - 6, 3, 1.4), (0, -(PLOT / 2 - 1.5), 0.2), 0.5)
p.box("Cyan", (PLOT - 6, 3, 1.4), (0, PLOT / 2 - 1.5, 0.2), 0.5)
for x in (-1, 1):
    for y in (-1, 1):
        q = (x * (PLOT / 2 - 2), y * (PLOT / 2 - 2))
        p.cyl("White", 1.6, 1.2, 7, (*q, 0), seg=8, bevel=0.3)
        p.ball("Yellow", 2.0, (*q, 8.4), sub=2)

# ---------------------------------------------------------------- void
p = Piece("Void_Swirl")  # flat spiral far below the arena
p.cyl("Dark", 70, 70, 2, (0, 0, -3), seg=32)
for k, color in enumerate(("Purple", "Blue", "Pink", "Purple", "Blue", "Pink")):
    rings = []
    for i in range(25):
        t = i / 24
        r = 50 + 520 * t
        a = math.tau * k / 6 + t * 3.6
        half = 34 * math.sin(math.pi * min(0.08 + t * 0.92, 0.98))
        u = Vector((math.cos(a), math.sin(a), 0))
        z = Vector((0, 0, k * 0.3))
        rings.append([u * (r - half) + z, u * (r + half) + z, u * (r + half) + z + Vector((0, 0, 1)),
                      u * (r - half) + z + Vector((0, 0, 1))])
    p.loft(color, rings)

p = Piece("Void_CloudSea", smooth=True)  # tile of low clouds, repeat around the arena
rng = random.Random(5)
for i in range(28):
    a, r = rng.uniform(0, math.tau), 110 * math.sqrt(rng.random())
    p.ball("CloudPink" if i % 4 == 0 else "Cloud", rng.uniform(20, 38), (math.cos(a) * r, math.sin(a) * r, 0),
           sub=2, scale=(1, 1, 0.45))

# ---------------------------------------------------------------- hub
HUB_R = 115.0
p = Piece("Hub_Base")
island(p, HUB_R, 80, 42, n=40)
p.cyl("Path", 34, 34, 0.5, (0, 0, -0.1), seg=28)
p.cyl("Pink", 12, 12, 0.5, (0, 0, 0.1), seg=24)
p.cyl("White", 7, 7, 0.5, (0, 0, 0.3), seg=20)
for a, L in ((0, 46), (90, 58), (180, 46), (270, 36)):  # paths to the four areas
    a = math.radians(a)
    r = 33 + L / 2
    p.box("Path", (L, 14, 0.5), (math.cos(a) * r, math.sin(a) * r, 0.1), bevel=0.2, rz=a)


def treadmill(name, color):
    """Lane runs along Y, console at -Y."""
    p = Piece(name)
    p.box(color, (14, 30, 2), (0, 0, 1), 0.8)
    p.box("Dark", (10, 26, 0.6), (0, 0.5, 2.1), 0.2)
    for i in range(5):
        y = -9 + i * 5
        for s in (-1, 1):
            p.box("White", (4.4, 1, 0.3), (s * 1.9, y, 2.5), 0.1, rz=s * math.radians(28))
    for s in (-1, 1):
        for y in (-12, 8):
            p.box("White", (1.2, 1.2, 6), (s * 6.2, y, 4.5), 0.35)
        p.box(color, (1.8, 23, 1.6), (s * 6.2, -2, 8), 0.6)
        p.box("White", (1.6, 1.6, 9), (s * 4.5, -13.5, 6), 0.45)
    p.box("Dark", (12, 2, 5), (0, -13.5, 11.5), 0.7, rx=math.radians(12))
    p.box("Cyan", (8, 0.5, 3), (0, -12.2, 11.6), 0.2, rx=math.radians(12))


for name, color in (("Treadmill_Slow", "Lime"), ("Treadmill_Fast", "Orange"), ("Treadmill_Turbo", "Red")):
    treadmill(name, color)

p = Piece("SpinStage")  # wheel faces +Y
p.cyl("Purple", 20, 20, 2, (0, 0, 0), seg=24, bevel=0.6)
p.cyl("Pink", 16, 16, 2, (0, 0, 2), seg=24, bevel=0.6)
for i in range(10):
    a = math.tau * i / 10
    p.ball("Yellow", 0.9, (math.cos(a) * 18.4, math.sin(a) * 18.4, 2.4), sub=1)
for s in (-1, 1):
    p.box("White", (2.4, 2.4, 17), (s * 7, -7.5, 12), 0.7, ry=math.radians(-s * 14))
WHEEL_Z, WHEEL_R = 20.0, 12.0
slices = ("Red", "Orange", "Yellow", "Lime", "Cyan", "Blue", "Purple", "Pink")
for i, c in enumerate(slices):
    angles = [math.tau * (i + j / 4) / 8 for j in range(5)]
    face = [(0, 0)] + [(math.cos(a) * WHEEL_R, math.sin(a) * WHEEL_R) for a in angles]
    p.loft(c, [[(x, y, WHEEL_Z + z) for x, z in face] for y in (-6.5, -4.5)])
rim = [[(math.cos(a) * r, y, WHEEL_Z + math.sin(a) * r) for a in (math.tau * i / 32 for i in range(32))]
       for r, y in ((12, -7), (13.6, -7), (13.6, -4), (12, -4), (12, -7))]
p.loft("White", rim, cap=False)
p.cyl("Yellow", 2.4, 2.4, 2, (0, -3, WHEEL_Z), seg=14, M=Matrix.Rotation(math.radians(90), 4, 'X'))
p.cyl("Red", 0.01, 2.4, 5, (0, -3.5, WHEEL_Z + 11.5), seg=4)

# ---------------------------------------------------------------- props
p = Piece("LaunchPad")  # launches toward +Y
p.cyl("Dark", 9, 8, 1.6, (0, 0, 0), seg=20, bevel=0.4)
for z in (1.6, 2.8, 4.0):
    p.cyl("White", 5, 5, 0.7, (0, 0, z), seg=14, bevel=0.2)
    p.cyl("Dark", 3, 3, 0.6, (0, 0, z + 0.65), seg=10)
p.cyl("Orange", 8, 8, 1.6, (0, 0, 5.2), seg=20, bevel=0.6)
p.cyl("Yellow", 6, 6, 0.4, (0, 0, 6.7), seg=20)
p.box("White", (2.6, 5, 0.6), (0, -1.6, 7.2), 0.2)
p.loft("White", [[(-3.6, 0.6, z), (3.6, 0.6, z), (0, 4.8, z)] for z in (6.9, 7.5)])

CLOUDS = {
    "Cloud_A": ("Cloud", [(0, 0, 0, 9), (10, 1, -1, 7), (-10, 0, -1, 7), (4, -2, 5, 6.5), (-5, 2, 4, 6)]),
    "Cloud_B": ("Cloud", [(0, 0, 0, 7), (9, 0, -1, 5.5), (17, 1, -2, 4), (-8, 1, -1.5, 5), (2, 0, 4, 5)]),
    "Cloud_C": ("CloudPink", [(0, 0, 0, 11), (11, -2, -2, 7.5), (-11, 2, -2, 8), (-2, 0, 8, 7), (7, 3, 5, 6)]),
    "Cloud_D": ("CloudPink", [(0, 0, 0, 6), (7, 0, 0, 5), (-6, 0, -1, 4)]),
}
for name, (color, blobs) in CLOUDS.items():
    p = Piece(name, smooth=True)
    for x, y, z, r in blobs:
        p.ball(color, r, (x, y, z), sub=3 if r > 5 else 2, flat=-4)

for name, r, seed in (("FloatRock_A", 9, 4), ("FloatRock_B", 6, 9), ("FloatRock_C", 3.5, 13)):
    p = Piece(name)
    pts = outline(r, 9, 0.16, seed)
    rng = random.Random(seed)
    p.loft("Grass", [ring(pts, 0.96, -r * 0.16), ring(pts, 1.04, -r * 0.08), ring(pts, 0.9, r * 0.1)])
    p.loft("Rock", [ring(pts, 0.12, -r * 1.5), ring(pts, 0.66, -r * 0.85, r * 0.14, rng), ring(pts, 0.95, -r * 0.14)])


def crystal_cluster(name, main, accent, spikes):
    p = Piece(name)
    p.ball("RockDark", 4, (0, 0, 0), sub=1, scale=(1.3, 1.2, 0.5), jitter=0.15, seed=2)
    for i, (x, y, h, r, tx, ty) in enumerate(spikes):
        c = accent if i % 2 else main
        M = Matrix.Rotation(math.radians(tx), 4, 'X') @ Matrix.Rotation(math.radians(ty), 4, 'Y')
        p.cyl(c, r * 0.75, r, h, (x, y, 0), seg=6, M=M)
        p.cyl(c, r, 0.01, r * 1.7, Vector((x, y, 0)) + M @ Vector((0, 0, h)), seg=6, M=M)


crystal_cluster("Crystal_Pink", "Pink", "Purple",
                [(0, 0, 9, 1.9, 0, 0), (2.8, 1, 5, 1.3, -10, 26), (-2.6, .5, 6, 1.4, 8, -24), (.5, -2.4, 4, 1.1, 28, 6)])
crystal_cluster("Crystal_Cyan", "Cyan", "Blue",
                [(-1, 0, 7, 1.6, 0, -12), (1.8, -.5, 10, 1.7, 4, 14), (-.2, 2.2, 4, 1.1, -26, -6)])

for name, color in (("Flag_Red", "Red"), ("Flag_Blue", "Blue")):
    p = Piece(name)
    p.cyl("White", 0.6, 0.6, 18, (0, 0, 0), seg=8)
    p.cyl("Dark", 2, 1.4, 1.2, (0, 0, 0), seg=10, bevel=0.3)
    p.ball("Yellow", 1.2, (0, 0, 18.6), sub=2)
    wave = [(0.4, 0), (4, 0.8), (7.5, -0.5), (11, 0.2)]
    rings = []
    for i, (x, y) in enumerate(wave):
        half = 3.6 * (1 - i / 3.4)
        rings.append([(x, y - .25, 14 - half), (x, y + .25, 14 - half), (x, y + .25, 14 + half), (x, y - .25, 14 + half)])
    p.loft(color, rings)

for piece in PIECES.values():
    piece.finish()


def tris(name):
    return sum(len(f) - 2 for _, faces in PIECES[name].groups.values() for f in faces)


# ---------------------------------------------------------------- placing
def place(target, name, pos=(0, 0, 0), yaw=0.0, scale=1.0):
    """Linked copy of a piece (shared mesh data)."""
    for src in PIECES[name].coll.objects:
        o = src.copy()
        o.location = pos
        o.rotation_euler = (0, 0, yaw)
        o.scale = (scale,) * 3
        target.objects.link(o)
