"""001 Lunar Drakino, egg stage. blender -b --factory-startup --python build_egg.py"""

import math
import os
import sys

import bpy
import numpy as np
from mathutils import Matrix, Vector

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib

lib.reset()
FOLDER = "Stage1_Egg"
SIZE = 1024
rng = np.random.default_rng(7)

# ---------------------------------------------------------------- shape data
PROFILE_Z = [0.28, 0.38, 0.75, 1.15, 1.45, 1.75, 2.00, 2.22]
PROFILE_R = [0.46, 0.57, 0.83, 0.92, 0.885, 0.77, 0.66, 0.53]
Z0, Z1 = 0.28, 2.34
# Atlas: shell uses V 0.25..1; the bottom quarter holds gold, ring engravings, blue, crystal and white swatches.
SHELL_V0 = 0.25


def radius(z):
    zs, rs = PROFILE_Z, PROFILE_R
    i = int(np.clip(np.searchsorted(zs, z) - 1, 0, len(zs) - 2))

    def slope(k):
        a, b = max(k - 1, 0), min(k + 1, len(zs) - 1)
        return (rs[b] - rs[a]) / (zs[b] - zs[a])

    h = zs[i + 1] - zs[i]
    t = (z - zs[i]) / h
    return ((2 * t**3 - 3 * t**2 + 1) * rs[i] + (t**3 - 2 * t**2 + t) * h * slope(i)
            + (-2 * t**3 + 3 * t**2) * rs[i + 1] + (t**3 - t**2) * h * slope(i + 1))


# ---------------------------------------------------------------- textures
def lerp(a, b, t):
    return a + (np.asarray(b) - a) * t[..., None]


def hexc(h):
    return np.array([int(h[i:i + 2], 16) / 255 for i in (0, 2, 4)])


def value_noise(p, scale, seed):
    g = np.random.default_rng(seed).random((64, 64, 64))
    q = p * scale + 17.3
    i = np.floor(q).astype(int)
    f = q - i
    f = f * f * (3 - 2 * f)
    out = 0
    for dx in (0, 1):
        for dy in (0, 1):
            for dz in (0, 1):
                w = (f[..., 0] if dx else 1 - f[..., 0]) * (f[..., 1] if dy else 1 - f[..., 1]) * (f[..., 2] if dz else 1 - f[..., 2])
                out = out + w * g[(i[..., 0] + dx) % 64, (i[..., 1] + dy) % 64, (i[..., 2] + dz) % 64]
    return out


colour = np.zeros((SIZE, SIZE, 3))
glow = np.zeros((SIZE, SIZE, 3))

# shell: every texel gets its 3D point on the egg, so paint wraps without seams
rows = int(SIZE * (1 - SHELL_V0))
first = SIZE - rows
uu = (np.arange(SIZE) + 0.5) / SIZE
zz = Z0 + (np.arange(rows) + 0.5) / rows * (Z1 - Z0)
ang = uu * 2 * math.pi - math.pi / 2  # u = 0 is the front (-Y), u = 0.5 the back
rad = np.array([radius(z) for z in zz])
P = np.stack([np.cos(ang)[None, :] * rad[:, None], np.sin(ang)[None, :] * rad[:, None],
              np.repeat(zz[:, None], SIZE, 1)], axis=-1)

n1, n2 = value_noise(P, 2.2, 1), value_noise(P, 6.0, 2)
col = lerp(hexc("24184F"), hexc("3F2C85"), np.clip(n1 * 1.5 - 0.3, 0, 1))
col = lerp(col, hexc("6B3A9E"), np.clip((n2 - 0.55) * 2.2, 0, 1))
emis = np.zeros_like(col)

# galaxy spiral on the back, fading round the sides
gx = -(P[..., 0]) / 0.75
gz = (P[..., 2] - 1.14) / 0.56
rr = np.sqrt(gx**2 + gz**2)
th = np.arctan2(gz, gx)
arms = (0.5 + 0.5 * np.cos(2 * th - 7.5 * np.log(rr + 0.12) + (n2 - 0.5) * 2)) ** 2
fall = np.exp(-(rr / 1.05) ** 2) * np.clip(P[..., 1] * 4 + 0.6, 0, 1)
col = lerp(col, hexc("D27BF0"), np.clip(arms * fall * 1.9, 0, 1))
col = lerp(col, hexc("FFE6FF"), np.clip(np.exp(-(rr / 0.25) ** 2) * fall * 1.6, 0, 1))
emis += (np.clip(arms * fall - 0.35, 0, 1) * 0.6)[..., None]

# smaller swirls on the left and right
for side in (-1, 1):
    sx, sz = (P[..., 1] + 0.1) / 0.5, (P[..., 2] - 0.85) / 0.3
    r2 = np.sqrt(sx**2 + sz**2)
    a2 = (0.5 + 0.5 * np.cos(2 * np.arctan2(sz, sx * side) - 6 * np.log(r2 + 0.15))) ** 2
    col = lerp(col, hexc("8E4FC4"), np.clip(a2 * np.exp(-r2**2) * (P[..., 0] * side > 0.3), 0, 1))

# specks
speck = value_noise(P, 30, 3)
s = np.clip((speck - 0.86) * 9, 0, 1)
col = lerp(col, hexc("D9D0FF"), s)
emis += (s * 0.35)[..., None]

# Voronoi cracks: distance between the two nearest seeds on the surface
seeds = []
while len(seeds) < 34:
    z = rng.uniform(0.3, 2.3)
    a = rng.uniform(0, 2 * math.pi)
    p = np.array([math.cos(a) * radius(z), math.sin(a) * radius(z), z])
    if all(np.linalg.norm(p - q) > 0.40 for q in seeds):
        seeds.append(p)
jit = np.stack([value_noise(P, 9, 11), value_noise(P, 9, 12), value_noise(P, 9, 13)], -1) - 0.5
Q = P + jit * 0.11
d = np.stack([np.linalg.norm(Q - q, axis=-1) for q in seeds])
d.partition(1, axis=0)
edge = d[1] - d[0]
broken = np.clip((value_noise(P, 2.6, 5) - 0.36) * 6 + np.clip(P[..., 2] - 1.85, 0, 1) * 5, 0, 1)
core = np.clip((0.024 - edge) / 0.012, 0, 1) * broken
halo = np.clip((0.11 - edge) / 0.11, 0, 1) ** 2 * broken
col = lerp(col, hexc("6E86FF"), halo * 0.75)
col = lerp(col, hexc("DDF4FF"), core)
emis += np.clip(core + halo * 0.45, 0, 1)[..., None]


def star4(px, pz, size):
    """Coverage of a concave four-point star."""
    v = (np.abs(px) / size) ** 0.55 + (np.abs(pz) / size) ** 0.55
    return np.clip((1.05 - v) * 6, 0, 1)


for a_deg, z in ((-52, 1.82), (48, 1.88), (-30, 0.62), (62, 0.72), (-108, 1.28), (112, 1.55),
                 (-150, 0.66), (150, 0.6), (-140, 1.95), (135, 1.9), (90, 1.05), (-78, 0.82), (20, 1.98), (178, 1.93)):
    a = math.radians(a_deg) - math.pi / 2
    du = np.angle(np.exp(1j * (ang - a)))[None, :] * radius(z)
    m = star4(np.repeat(du, rows, 0), P[..., 2] - z, 0.095)
    col = lerp(col, hexc("FFD878"), m)
    emis = emis * (1 - m[..., None]) + (m * 0.55)[..., None]

colour[first:] = col
glow[first:] = np.clip(emis, 0, 1)

# swatch strips in the bottom quarter, each 204 px wide with a vertical gradient
strip_h = first
v = np.linspace(0, 1, strip_h)[:, None] * np.ones((1, 204))
x = np.arange(204)[None, :] * np.ones((strip_h, 1))


def put(slot, rgb, emit):
    colour[:strip_h, slot * 204:(slot + 1) * 204] = rgb
    glow[:strip_h, slot * 204:(slot + 1) * 204] = emit


brush = np.random.default_rng(3).random((strip_h, 1))
gold = lerp(hexc("8A5E22"), hexc("E8B84B"), np.clip(v * 1.1 + (brush - 0.5) * 0.18, 0, 1))
gold = lerp(gold, hexc("FFE7A0"), np.clip((v - 0.82) * 5, 0, 1))
put(0, gold, gold * 0.08)
ring = lerp(hexc("B9862F"), hexc("E2B04A"), v)
# engraved celestial marks along the band (this swatch wraps the ring)
for k in range(6):
    cx = 17 + k * 34
    m = star4((x - cx) / 100, (v - 0.5) * 0.9, 0.11) if k % 2 == 0 else np.clip((3 - np.abs(np.hypot(x - cx, (v - 0.5) * 200) - 9)), 0, 1)
    ring = lerp(ring, hexc("6E4716"), m)
ring[(v < 0.14) | (v > 0.86)] = hexc("F5D478")
put(1, ring, 0)
blue = lerp(hexc("1E4A9E"), hexc("5AA2FF"), v)
blue = lerp(blue, hexc("D8F4FF"), np.clip((v - 0.7) * 3, 0, 1))
put(2, blue, blue * 0.25)
crystal = lerp(hexc("A89BFF"), hexc("8FD8FF"), np.clip(v * 2, 0, 1))
crystal = lerp(crystal, hexc("FFFFFF"), np.clip((v - 0.5) * 2, 0, 1))
put(3, crystal, lerp(np.full(crystal.shape, 0.35), hexc("9A9A9A"), v))
white = lerp(hexc("BDE6FF"), hexc("FFFFFF"), v)
put(4, white, 0.75)

tex = lib.image("LunarDrakino_Egg_Color", colour, FOLDER)
emi = lib.image("LunarDrakino_Egg_Emissive", glow, FOLDER)
MAT = lib.material("LD_Egg", tex, emi)


def swatch(slot, t, across=0.5):
    """UV inside swatch `slot` at height t (0..1)."""
    return ((slot * 204 + 6 + across * 192) / SIZE, (4 + t * (strip_h - 8)) / SIZE)


# ---------------------------------------------------------------- mesh building
def mesh_obj(name, verts, faces, uvs, smooth=False):
    me = bpy.data.meshes.new(name)
    me.from_pydata([tuple(v) for v in verts], [], faces)
    layer = me.uv_layers.new()
    i = 0
    for f in uvs:
        for uv in f:
            layer.data[i].uv = uv
            i += 1
    me.materials.append(MAT)
    if smooth:
        for p in me.polygons:
            p.use_smooth = True
    me.validate()
    o = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(o)
    return o


class Builder:
    def __init__(self):
        self.v, self.f, self.uv = [], [], []

    def add(self, pts):
        base = len(self.v)
        self.v += [Vector(p) for p in pts]
        return list(range(base, base + len(pts)))

    def face(self, idx, uvs):
        self.f.append(idx)
        self.uv.append(uvs)

    def solid(self, pts, slot, shade):
        """A face of new verts, coloured by height inside one swatch."""
        idx = self.add(pts)
        self.face(idx, [swatch(slot, s, 0.3 + 0.4 * (k % 2)) for k, s in enumerate(shade)])

    def obj(self, name, smooth=False):
        return mesh_obj(name, self.v, self.f, self.uv, smooth)


def ring_pts(r, z, n, phase=0.0):
    return [(math.cos(2 * math.pi * k / n - math.pi / 2 + phase) * r,
             math.sin(2 * math.pi * k / n - math.pi / 2 + phase) * r, z) for k in range(n)]


def lathe(b, profile, n, slot, closed_bottom=True, closed_top=True):
    """profile: list of (radius, z, shade)."""
    loops = [b.add(ring_pts(r, z, n)) for r, z, _ in profile]
    for i in range(len(profile) - 1):
        for k in range(n):
            j = (k + 1) % n
            s0, s1 = profile[i][2], profile[i + 1][2]
            b.face([loops[i][k], loops[i][j], loops[i + 1][j], loops[i + 1][k]],
                   [swatch(slot, s0, k % 2), swatch(slot, s0, (k + 1) % 2), swatch(slot, s1, (k + 1) % 2), swatch(slot, s1, k % 2)])
    if closed_bottom:
        b.face(list(reversed(loops[0])), [swatch(slot, profile[0][2])] * n)
    if closed_top:
        b.face(loops[-1], [swatch(slot, profile[-1][2])] * n)


# Cup stand
b = Builder()
lathe(b, [(0.695, 0.0, 0.2), (0.72, 0.03, 0.9), (0.72, 0.08, 0.55), (0.64, 0.34, 0.75),
          (0.66, 0.35, 0.95), (0.66, 0.40, 1.0), (0.58, 0.40, 0.45), (0.55, 0.24, 0.1)], 24, 0)
for k in range(8):
    a = 2 * math.pi * k / 8 - math.pi / 2
    out = Vector((math.cos(a), math.sin(a), 0))
    side = Vector((-out.y, out.x, 0))
    c = out * 0.668 + Vector((0, 0, 0.21))
    rim = [c + Vector((0, 0, 0.07)), c - side * 0.07, c - Vector((0, 0, 0.07)), c + side * 0.07]
    tip = c + out * 0.055
    for i in range(4):
        b.solid([rim[i], rim[(i + 1) % 4], tip], 2, [(0.95, 0.3, 0.6)[i % 3], 0.4, 0.75])
cup = b.obj("CupStand")

# Egg shell
b = Builder()
N = 24
zs = [0.28, 0.40, 0.60, 0.85, 1.10, 1.35, 1.60, 1.80, 1.98, 2.10]
jag = [2.32, 2.17, 2.28, 2.15, 2.30, 2.19, 2.32, 2.16, 2.27, 2.18, 2.31, 2.15]
loops = [b.add(ring_pts(radius(z), z, N)) for z in zs]
top_z = [jag[k % len(jag)] + (0.02 if k % 5 == 0 else 0) for k in range(N)]
loops.append(b.add([(p[0], p[1], top_z[k]) for k, p in enumerate(ring_pts(0.52, 0, N))]))
zsel = [[z] * N for z in zs] + [top_z]


def suv(k, z):
    return (k / N, SHELL_V0 + (z - Z0) / (Z1 - Z0) * (1 - SHELL_V0 - 0.002))


for i in range(len(loops) - 1):
    for k in range(N):
        j = (k + 1) % N
        b.face([loops[i][k], loops[i][j], loops[i + 1][j], loops[i + 1][k]],
               [suv(k, zsel[i][k]), suv(k + 1, zsel[i][j]), suv(k + 1, zsel[i + 1][j]), suv(k, zsel[i + 1][k])])
inner = b.add(ring_pts(0.42, 2.06, N))
last = loops[-1]
for k in range(N):
    j = (k + 1) % N
    b.face([last[k], last[j], inner[j], inner[k]], [swatch(3, 0.0)] * 4)
b.face(inner, [swatch(3, 0.0)] * N)
b.face(list(reversed(loops[0])), [suv(0, Z0)] * N)
shell = b.obj("EggShell", smooth=True)

# Star gem badge on the front
b = Builder()
CZ = 1.45


def badge_pt(x, z, depth):
    # y follows the shell's curve so the bezel sits flush
    r = radius(CZ + z)
    return Vector((x, -math.sqrt(max(r * r - x * x, 0.01)) - depth, CZ + z))


def star_outline(w, h, inner_k, diag_k):
    pts = []
    for q in range(4):
        a = math.pi / 2 + q * math.pi / 2
        for da, k in ((0, 1.0), (math.pi / 8, inner_k), (math.pi / 4, diag_k), (3 * math.pi / 8, inner_k)):
            pts.append((math.cos(a + da) * w / 2 * k, math.sin(a + da) * h / 2 * k))
    return pts


outer = star_outline(0.70, 0.80, 0.56, 0.72)
mid = [(x * 0.80, z * 0.80) for x, z in outer]
o0 = [badge_pt(x, z, -0.02) for x, z in outer]
o1 = [badge_pt(x, z, 0.085) for x, z in mid]
o2 = [badge_pt(x * 0.62, z * 0.62, 0.07) for x, z in outer]
n = len(outer)
for i in range(n):
    j = (i + 1) % n
    b.solid([o0[i], o0[j], o1[j], o1[i]], 0, [0.35, 0.35, 0.95, 0.95] if i % 2 else [0.2, 0.2, 0.7, 0.7])
    b.solid([o1[i], o1[j], o2[j], o2[i]], 0, [0.85, 0.85, 0.5, 0.5])
core_pts = star_outline(0.44, 0.54, 0.34, 0.34)
core_pts = [core_pts[i] for i in range(16) if i % 2 == 0]
rim = [badge_pt(x, z, 0.075) for x, z in core_pts]
apex = badge_pt(0, 0, 0.19)
for i in range(len(rim)):
    j = (i + 1) % len(rim)
    b.solid([rim[i], rim[j], apex], 4, [(0.1, 0.7)[i % 2], (0.3, 0.9)[i % 2], 1.0])
badge = b.obj("StarGemBadge")

# Crystal crown: hexagonal prisms
b = Builder()


def prism(base, tip, r, tip_len):
    base, tip = Vector(base), Vector(tip)
    axis = (tip - base).normalized()
    u = axis.orthogonal().normalized()
    w = axis.cross(u)
    ring = lambda c, rr: [c + (u * math.cos(i * math.pi / 3) + w * math.sin(i * math.pi / 3)) * rr for i in range(6)]
    a, m = ring(base, r * 0.8), ring(tip - axis * tip_len, r)
    for i in range(6):
        j = (i + 1) % 6
        lit = (0.0, 0.25, 0.12, 0.35, 0.05, 0.3)[i]
        b.solid([a[i], a[j], m[j], m[i]], 3, [lit, lit + 0.05, 0.55 + lit, 0.5 + lit])
        b.solid([m[i], m[j], tip], 3, [0.55 + lit, 0.6 + lit, 1.0])


prism((0, 0, 2.02), (0, 0, 3.00), 0.20, 0.30)
for az, out_deg, top, r, off in ((0, 14, 2.66, 0.125, 0.23), (55, 22, 2.55, 0.105, 0.30), (108, 12, 2.80, 0.135, 0.21),
                                 (162, 20, 2.56, 0.11, 0.29), (214, 13, 2.72, 0.13, 0.22), (262, 24, 2.48, 0.10, 0.31),
                                 (312, 15, 2.78, 0.135, 0.22), (335, 25, 2.50, 0.085, 0.34)):
    a = math.radians(az) - math.pi / 2
    d = Vector((math.cos(a), math.sin(a), 0))
    base = d * off + Vector((0, 0, 2.05))
    length = (top - 2.05) / math.cos(math.radians(out_deg))
    tip = base + Vector((d.x * math.sin(math.radians(out_deg)), d.y * math.sin(math.radians(out_deg)),
                         math.cos(math.radians(out_deg)))) * length
    prism(base, tip, r, r * 1.3)
crown = b.obj("CrystalCrown")

# Orbit ring: rectangular band, 32 segments, origin at its own centre so a script can spin it
b = Builder()
section = [(1.16, -0.043), (1.30, -0.043), (1.30, 0.043), (1.16, 0.043)]
rot = Matrix.Rotation(math.radians(-22), 4, "Y") @ Matrix.Rotation(math.radians(20), 4, "X")
# +X rotation lifts +Y (back); -Y rotation lifts +X (viewer's right in the front view)
loops = [b.add([rot @ Vector(p) for p in ring_pts(r, z, 32)]) for r, z in section]
for s in range(4):
    a, c = loops[s], loops[(s + 1) % 4]
    flat = s in (0, 2)
    for k in range(32):
        j = (k + 1) % 32
        lo, hi = (0.05, 0.95)
        u0, u1 = (k % 6) / 6, (k % 6 + 1) / 6
        if flat or s == 1:
            b.face([a[k], a[j], c[j], c[k]], [swatch(1, lo, u0), swatch(1, lo, u1), swatch(1, hi, u1), swatch(1, hi, u0)])
        else:
            b.face([a[k], a[j], c[j], c[k]], [swatch(0, 0.4, u0), swatch(0, 0.4, u1), swatch(0, 0.6, u1), swatch(0, 0.6, u0)])
orbit = b.obj("OrbitRing")
orbit.location = (0, 0, 1.30)

parts = [cup, shell, badge, crown, orbit]
for o in parts:
    bpy.context.view_layer.objects.active = o
    o.select_set(True)
    bpy.ops.object.mode_set(mode="EDIT")
    bpy.ops.mesh.select_all(action="SELECT")
    bpy.ops.mesh.remove_doubles(threshold=0.0005)
    bpy.ops.mesh.normals_make_consistent(inside=False)
    bpy.ops.object.mode_set(mode="OBJECT")
    o.select_set(False)

# ---------------------------------------------------------------- rig
arm = bpy.data.armatures.new("Master_Egg")
rig = bpy.data.objects.new("Master_Egg", arm)
bpy.context.scene.collection.objects.link(rig)
bpy.context.view_layer.objects.active = rig
bpy.ops.object.mode_set(mode="EDIT")
root = arm.edit_bones.new("RootBone")
root.head, root.tail = (0, 0, 0), (0, 0, 0.3)
sb = arm.edit_bones.new("ShellBone")
sb.head, sb.tail = (0, 0, 0.35), (0, 0, 1.6)
sb.parent = root
bpy.ops.object.mode_set(mode="OBJECT")
for o in parts:
    bone = "RootBone" if o is cup else "ShellBone"
    o.vertex_groups.new(name=bone).add(range(len(o.data.vertices)), 1.0, "REPLACE")
    o.parent = rig
    o.modifiers.new("Armature", "ARMATURE").object = rig
atts = [lib.empty("GroundAttachment", (0, 0, 0), rig, "RootBone"),
        lib.empty("ChestAttachment", (0, -1.00, 1.45), rig, "ShellBone")]

for o in parts:
    print(o.name, lib.tris([o]))
print("TOTAL", lib.tris(parts))
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(lib.ROOT, FOLDER, "LunarDrakino_Egg.blend"))
lib.export_fbx(os.path.join(lib.ROOT, FOLDER, "LunarDrakino_Egg.fbx"), [rig] + parts + atts)
lib.preview(os.path.join(lib.ROOT, FOLDER, "preview"), (0, 0, 1.5), 3.0)
