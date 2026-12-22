# Refines a floating island for the texture pass: the same rocks, trees, bushes
# and vines in the same places, with new textures, leaf cards, a turf edge over
# soil, branching trunks and occlusion in the vertex colours.
#   blender -b --factory-startup --python refine_island.py -- <out folder> <A|B|Main|Hub> [fresh] [bare]
# Writes <island>_v2.glb, .blend and the textures into <out folder>.
# `fresh` paints the textures again; `bare` exports the meshes without them, for
# a second kind that takes the uploaded ones from the first kind's kit.
# Main is the arenas' island: its plants come once per arena, each clear of that
# arena's bases (bases.json: place, height and right side, in this model's units).
# Hub is the same island at the hub's size, with all its plants.

import bpy, json, math, os, random, sys
import bmesh
import numpy as np
from mathutils import Matrix, Vector, noise
from mathutils.bvhtree import BVHTree

HERE = os.path.dirname(os.path.abspath(__file__))
ARGS = sys.argv[sys.argv.index("--") + 1:]
OUT = ARGS[0]
TEXTURES = os.path.join(OUT, "textures")
os.makedirs(TEXTURES, exist_ok=True)
HUB = "Hub" in ARGS[1:]
MAIN = HUB or "Main" in ARGS[1:]
NAME = "Main_World_Base_Island" if MAIN else "Floating_Island_" + ("B" if "B" in ARGS[1:] else "A")
SIZE = 0.48 if HUB else 1.5 if MAIN else 1.0  # how much bigger it stands in the world; textures keep their size
LIMIT = 19000  # triangles in one mesh
BASES = json.load(open(os.path.join(HERE, "bases.json"))) if MAIN and not HUB else {"": []}
BASE_HALF, BASE_HEIGHT = 55.5 / SIZE, 60 / SIZE  # SocketSize and BaseMargin, as in BaseClear

# The original island, rebuilt from its own script (seeded, so it is identical).
source = open(os.path.join(HERE, "build_islands.py"), encoding="utf-8").read()
names = ["Main_World_Base_Island", "Floating_Island_A", "Floating_Island_B"]
marks = [source.index(f'    "{n}": dict(') for n in names] + [source.index("}\n\n# A fresh scene")]
mine = names.index(NAME)
source = source[:marks[0]] + source[marks[mine]:marks[mine + 1]] + source[marks[-1]:]
old = {"DIR": os.path.join(OUT, "_old"), "__name__": "old"}
exec(compile(source, "build_islands.py", "exec"), old)
isl, SPEC = old["ISLES"][NAME], old["SPECS"][NAME]
objects = {o.name[len(NAME) + 1:]: o for o in bpy.data.collections[NAME].objects}

# The big plant meshes came in two halves; whole again until they are dealt out.
for key in ("Leaves", "Moss"):
    if key not in objects:
        first, second = objects[key + "a"], objects.pop(key + "b")
        with bpy.context.temp_override(active_object=first, object=first, selected_objects=[first, second], selected_editable_objects=[first, second]):
            bpy.ops.object.join()
        objects[key] = objects.pop(key + "a")

for o in objects.values():
    o.name = "Old_" + o.name

rng = random.Random(5)

# ---------------------------------------------------------------- textures


def fractal(n, seed, beta, sx=1.0, sy=1.0):
    old["N"] = n
    return old["fnoise"](seed, beta, sx, sy)


def save(name, rgb, alpha=None):
    n = rgb.shape[0]
    img = bpy.data.images.new(name, n, n, alpha=alpha is not None)
    px = np.ones((n, n, 4), np.float32)
    px[..., :3] = np.clip(rgb, 0, 1)
    if alpha is not None:
        px[..., 3] = np.clip(alpha, 0, 1)
    img.pixels.foreach_set(px.ravel())
    ext = "png" if alpha is not None else "jpg"
    img.file_format = "PNG" if alpha is not None else "JPEG"
    img.filepath_raw = os.path.join(TEXTURES, name + "." + ext)
    img.save(quality=92)
    return img


def normals(name, h, strength):
    gx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * strength
    gy = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * strength
    n = np.stack([-gx, -gy, np.ones_like(h)], -1)
    n /= np.linalg.norm(n, axis=-1, keepdims=True)
    img = save(name, n * 0.5 + 0.5)
    img.colorspace_settings.name = "Non-Color"
    return img


def rgb(*c):
    return np.array(c, np.float64) / 255


def facets(n, seed, across, up, tilt):
    """Tileable split stone: each cell of a warped Voronoi is one flat, tilted
    face. Returns the height, the distance to the nearest break and a tone."""
    r = np.random.default_rng(seed)
    y, x = np.mgrid[0:n, 0:n] / n
    x = x + (fractal(n, seed + 1, 2.0) - 0.5) * 0.08
    y = y + (fractal(n, seed + 2, 2.0) - 0.5) * 0.05
    gx, gy = x * across, y * up
    ix, iy = np.floor(gx).astype(int), np.floor(gy).astype(int)
    px, py, tone, tx, ty, lift = (r.random((up, across)) for _ in range(6))
    d1, d2 = np.full((n, n), 9.0), np.full((n, n), 9.0)
    out, height = np.zeros((n, n)), np.zeros((n, n))
    for ox in (-1, 0, 1):
        for oy in (-1, 0, 1):
            cx, cy = (ix + ox) % across, (iy + oy) % up
            dx, dy = gx - (ix + ox + px[cy, cx]), gy - (iy + oy + py[cy, cx])
            d = np.abs(dx) * 0.55 + np.abs(dy) * 0.35 + np.hypot(dx, dy) * 0.5
            near = d < d1
            d2 = np.where(near, d1, np.minimum(d2, d))
            out = np.where(near, tone[cy, cx], out)
            plane = (tx[cy, cx] - 0.5) * dx + (ty[cy, cx] - 0.35) * dy
            height = np.where(near, plane * tilt + lift[cy, cx] * 0.4, height)
            d1 = np.minimum(d1, d)
    return height, d2 - d1, out


def rock_texture(n=2048):
    """A weathered limestone face: big split planes broken by smaller ones, faint
    bedding, cracks that come and go, and streaks where water runs down."""
    big, big_gap, big_tone = facets(n, 4, 4, 5, 1.5)
    small, small_gap, small_tone = facets(n, 14, 11, 15, 1.3)
    grain, wide, mid = fractal(n, 5, 0.9), fractal(n, 6, 1.9), fractal(n, 7, 1.4)
    y = np.mgrid[0:n, 0:n][0] / n
    level = y + (fractal(n, 8, 2.2) - 0.5) * 0.12 + big * 0.03
    bands = np.sin(level * 2 * math.pi * 9) * 0.5 + np.sin(level * 2 * math.pi * 23 + 1.3) * 0.3
    # Cracks only open up in places.
    crack = np.clip(1 - big_gap / 0.045, 0, 1) ** 1.5 * np.clip((mid - 0.38) * 4, 0, 1)
    fine = np.clip(1 - small_gap / 0.05, 0, 1) ** 1.5 * np.clip((wide - 0.52) * 4, 0, 1)
    bed_line = np.clip(1 - np.abs(np.sin(level * math.pi * 6)) * 22, 0, 1) * np.clip((fractal(n, 9, 1.5) - 0.5) * 5, 0, 1)
    dark = np.clip(np.maximum(np.maximum(crack, fine * 0.55), bed_line * 0.7), 0, 1)
    height = big * 0.8 + small * 0.26 + bands * 0.02 + grain * 0.045 - dark * 0.16
    slope = np.roll(height, -3, 0) - np.roll(height, 3, 0)
    tone = 0.46 + (big_tone - 0.5) * 0.3 + (small_tone - 0.5) * 0.16 + bands * 0.07 + (grain - 0.5) * 0.16 - np.clip(slope * 9, -0.16, 0.16)
    colour = old["ramp"](np.clip(tone, 0, 1), [(0, (108, 100, 96)), (0.35, (148, 139, 129)), (0.65, (184, 174, 158)), (1, (224, 214, 196))])
    lit = np.clip(1 - np.abs(big_gap - 0.09) / 0.035, 0, 1) * 0.07 * np.clip((mid - 0.4) * 3, 0, 1)
    colour = colour * (1 - 0.6 * dark)[..., None] + lit[..., None]
    streak = np.clip((fractal(n, 10, 1.25, 1.0, 11.0) - 0.56) * 3, 0, 1) * np.clip(wide * 2 - 0.6, 0, 1)
    colour = old["mix"](colour, colour * rgb(140, 134, 134), streak * 0.7)
    warm = np.clip((fractal(n, 11, 1.8) - 0.55) * 2.4, 0, 1)
    colour = old["mix"](colour, colour * rgb(255, 226, 190), warm * 0.6)
    lichen = np.clip((fractal(n, 12, 1.2) - 0.8) * 8, 0, 1) * np.clip(grain * 2 - 0.5, 0, 1)
    colour = old["mix"](colour, np.broadcast_to(rgb(168, 180, 122), colour.shape), lichen * 0.45)
    return save("rock_color", colour), normals("rock_normal", height, 15)


def leaf(canvas, height, alpha, at, angle, length, width, colour, wrap, lift, ivy=False):
    """Stamps one leaf, its lower half in shade, a pale midrib down the middle."""
    n = canvas.shape[0]
    reach = int(length * 0.62) + 3
    cx, cy = at
    xs, ys = np.arange(int(cx) - reach, int(cx) + reach), np.arange(int(cy) - reach, int(cy) + reach)
    if not wrap:
        xs, ys = xs[(xs >= 0) & (xs < n)], ys[(ys >= 0) & (ys < n)]
        if len(xs) == 0 or len(ys) == 0:
            return
    dx, dy = np.meshgrid(xs - cx, ys - cy)
    c, s = math.cos(angle), math.sin(angle)
    u = (dx * c + dy * s) / length + 0.5
    v = (-dx * s + dy * c) / width
    along = np.clip(u, 0, 1)
    if ivy:
        half = 0.5 * np.sqrt(along) * (1 - along) ** 0.55 * 1.75 * (0.8 + 0.28 * np.cos(along * 15))
    else:
        half = 0.5 * np.sin(math.pi * along ** 0.75) ** 0.85
    mask = np.clip((half - np.abs(v)) * width / 1.4, 0, 1) * ((u > 0) & (u < 1))
    shade = np.where(v > 0, 1.12, 0.84) * (0.8 + 0.34 * along)
    rib = np.clip(1 - np.abs(v) * width / 2.2, 0, 1) * 0.3
    rim = np.clip((half - np.abs(v)) * width / 5, 0, 1)
    shade = shade * (0.72 + 0.28 * rim) + rib
    ix = np.ix_(ys % n, xs % n)
    m = mask[..., None]
    canvas[ix] = canvas[ix] * (1 - m) + np.clip(colour * shade[..., None], 0, 1) * m
    dome = lift + 0.25 * (1 - np.abs(v) * 1.6) - rib * 0.4
    height[ix] = height[ix] * (1 - mask) + dome * mask
    alpha[ix] = np.maximum(alpha[ix], mask)


LEAF_TONES = [rgb(46, 104, 38), rgb(62, 130, 42), rgb(84, 154, 48), rgb(112, 178, 58), rgb(140, 198, 72)]


def leaf_tile(n=1024):
    canvas = np.ones((n, n, 3)) * rgb(22, 54, 24)
    height, alpha = np.zeros((n, n)), np.zeros((n, n))
    count = 700
    for i in range(count):
        t = i / count
        tone = LEAF_TONES[min(4, int(t * 3.2 + rng.random() * 1.6))] * (0.62 + 0.38 * t)
        size = rng.uniform(80, 120)
        leaf(canvas, height, alpha, (rng.random() * n, rng.random() * n), rng.uniform(-2.6, -0.5), size, size * 0.5, tone, True, t)
    return save("leaf_color", canvas), normals("leaf_normal", height, 7)


def leaf_cards(n=1024):
    """Four sprays of leaves, radiating from the middle of each quarter."""
    canvas = np.ones((n, n, 3)) * rgb(58, 118, 42)
    height, alpha = np.zeros((n, n)), np.zeros((n, n))
    half = n // 2
    for q in range(4):
        cx, cy = (q % 2 + 0.5) * half, (q // 2 + 0.5) * half
        count = 46
        for i in range(count):
            t = i / count
            a = rng.random() * 2 * math.pi
            out = (1 - t) ** 0.6 * half * 0.36
            size = rng.uniform(84, 112)
            tone = LEAF_TONES[min(4, int(t * 3 + rng.random() * 2))] * (0.72 + 0.28 * t)
            leaf(canvas, height, alpha, (cx + math.cos(a) * out, cy + math.sin(a) * out),
                 a + rng.uniform(-0.5, 0.5), size, size * 0.52, tone, False, t)
    return save("leafcard_color", canvas, alpha)


def ivy(n=512):
    canvas = np.ones((n, n, 3)) * rgb(50, 104, 40)
    height, alpha = np.zeros((n, n)), np.zeros((n, n))
    y, x = np.mgrid[0:n, 0:n]
    middle = n / 2 + np.sin(y / n * 2 * math.pi) * n * 0.05
    stem = np.clip(7 - np.abs(x - middle), 0, 1)
    canvas = canvas * (1 - stem[..., None]) + rgb(92, 74, 48) * stem[..., None]
    alpha = np.maximum(alpha, stem)
    for i in range(34):
        side = 1 if i % 2 else -1
        yy = (i + rng.uniform(-0.3, 0.3)) / 34 * n
        out = rng.uniform(0.08, 0.25) * n
        size = rng.uniform(92, 130)
        xx = n / 2 + math.sin(yy / n * 2 * math.pi) * n * 0.05 + side * out
        tone = LEAF_TONES[rng.randrange(4)] * 0.86
        # Hanging leaves point down and out.
        leaf(canvas, height, alpha, (xx, yy), -math.pi / 2 + side * rng.uniform(0.3, 1.1), size, size * 0.8, tone, True, 0, True)
    return save("ivy_color", canvas, alpha)


def fringe(n=512):
    """Grass hanging over an edge: full at the top, single blades at the bottom."""
    canvas = np.ones((n, n, 3)) * rgb(74, 130, 40)
    height, alpha = np.zeros((n, n)), np.zeros((n, n))
    for i in range(190):
        t = i / 190
        length = rng.uniform(0.4, 0.93) * n
        x = rng.random() * n
        tone = (rgb(66, 122, 38) * (1 - t) + rgb(136, 190, 66) * t) * rng.uniform(0.85, 1.1)
        blade = np.arange(int(n - length), n)
        lean = rng.uniform(-0.18, 0.18) * length
        for yy in blade:
            k = max(0.0, (yy - (n - length)) / length)  # 0 at the tip, 1 at the root
            w = 1.2 + 8.5 * k ** 0.6
            c = x + lean * (1 - k) ** 2
            xs = np.arange(int(c - w) - 1, int(c + w) + 2)
            m = np.clip(w - np.abs(xs - c), 0, 1)
            shade = (0.62 + 0.45 * (1 - k)) * np.where(xs > c, 1.06, 0.92)
            xi = xs % n
            canvas[yy, xi] = canvas[yy, xi] * (1 - m[:, None]) + np.clip(tone * shade[:, None], 0, 1) * m[:, None]
            alpha[yy, xi] = np.maximum(alpha[yy, xi], m)
    alpha[-6:] = 1
    return save("fringe_color", canvas, alpha)


def bark(n=1024):
    ridge = fractal(n, 61, 1.25, 1.0, 6.0)
    ridge = 1 - np.abs(ridge * 2 - 1)
    plates = np.clip((ridge - 0.35) * 2.2, 0, 1)
    grain, wide = fractal(n, 62, 0.8, 1.0, 4.0), fractal(n, 63, 1.7)
    c = old["ramp"](np.clip(plates * 0.7 + grain * 0.3, 0, 1), [(0, (52, 36, 27)), (0.45, (104, 76, 54)), (0.8, (142, 108, 78)), (1, (172, 138, 102))])
    c = old["mix"](c, np.broadcast_to(rgb(98, 118, 58), c.shape), np.clip((wide - 0.68) * 3, 0, 0.55))
    return save("bark_color", c), normals("bark_normal", plates + grain * 0.15, 12)


def soil(n=1024):
    old["N"] = n
    stone, shade = old["cracks"](81, 13, 13)
    base = old["ramp"](fractal(n, 82, 1.1), [(0, (66, 46, 32)), (0.6, (108, 78, 52)), (1, (146, 112, 78))])
    pebble = np.where(shade > 0.68, np.clip(stone * 2.5 - 0.4, 0, 1), 0)
    c = old["mix"](base, old["ramp"](shade, [(0.6, (128, 118, 104)), (1, (182, 170, 150))]), pebble)
    root = 1 - np.clip(np.abs(fractal(n, 83, 1.5, 1.0, 0.35) - 0.5) * 60, 0, 1)
    c = old["mix"](c, np.broadcast_to(rgb(150, 118, 84), c.shape), root * 0.6)
    return save("soil_color", c), normals("soil_normal", pebble * 0.6 + root * 0.4 + fractal(n, 84, 0.9) * 0.3, 8)


def turf(n=1024):
    canvas = np.ones((n, n, 3)) * rgb(58, 108, 34)
    height, alpha = np.zeros((n, n)), np.zeros((n, n))
    for i in range(2600):
        t = i / 2600
        tone = (rgb(66, 120, 36) * (1 - t) + rgb(126, 182, 62) * t) * rng.uniform(0.86, 1.12)
        size = rng.uniform(44, 84)
        leaf(canvas, height, alpha, (rng.random() * n, rng.random() * n), rng.uniform(-2.2, -0.9), size, size * 0.17, tone, True, t)
    return save("turf_color", canvas), normals("turf_normal", height, 5)


def material(name, colour, normal=None, alpha=False):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt, bsdf = m.node_tree, m.node_tree.nodes["Principled BSDF"]
    bsdf.inputs["Roughness"].default_value = 0.9
    tex = nt.nodes.new("ShaderNodeTexImage")
    tex.image = colour
    ao = nt.nodes.new("ShaderNodeVertexColor")
    ao.layer_name = "Shade"
    mul = nt.nodes.new("ShaderNodeMix")
    mul.data_type, mul.blend_type = "RGBA", "MULTIPLY"
    mul.inputs["Factor"].default_value = 1
    nt.links.new(tex.outputs["Color"], mul.inputs[6])
    nt.links.new(ao.outputs["Color"], mul.inputs[7])
    nt.links.new(mul.outputs[2], bsdf.inputs["Base Color"])
    if alpha:
        nt.links.new(tex.outputs["Alpha"], bsdf.inputs["Alpha"])
    if normal:
        t, k = nt.nodes.new("ShaderNodeTexImage"), nt.nodes.new("ShaderNodeNormalMap")
        t.image = normal
        nt.links.new(t.outputs["Color"], k.inputs["Color"])
        nt.links.new(k.outputs["Normal"], bsdf.inputs["Normal"])
    m.use_backface_culling = not alpha
    return m


def kept(make, *names):
    """The textures from the last run, unless `fresh` is asked for or one is missing."""
    paths = [os.path.join(TEXTURES, n) for n in names]
    if "fresh" in ARGS or not all(os.path.exists(p) for p in paths):
        out = make()
        return out if isinstance(out, tuple) else (out,)
    out = tuple(bpy.data.images.load(p) for p in paths)
    if len(out) > 1:
        out[1].colorspace_settings.name = "Non-Color"
    return out


MAT = {
    "Rock": material("Rock2", *kept(rock_texture, "rock_color.jpg", "rock_normal.jpg")),
    "Leaf": material("Leaf2", *kept(leaf_tile, "leaf_color.jpg", "leaf_normal.jpg")),
    "Card": material("LeafCard", kept(leaf_cards, "leafcard_color.png")[0], None, True),
    "Ivy": material("Ivy", kept(ivy, "ivy_color.png")[0], None, True),
    "Fringe": material("Fringe", kept(fringe, "fringe_color.png")[0], None, True),
    "Bark": material("Bark2", *kept(bark, "bark_color.jpg", "bark_normal.jpg")),
    "Soil": material("Soil", *kept(soil, "soil_color.jpg", "soil_normal.jpg")),
    "Turf": material("Turf", *kept(turf, "turf_color.jpg", "turf_normal.jpg")),
}

# ---------------------------------------------------------------- meshes

made = bpy.data.collections.new(NAME + "_v2")
bpy.context.scene.collection.children.link(made)


# The falls run down two notches; nothing may stand out past the water there.
# Both of A's use the wider one's rim.
FALL_HALF, FALL_TAPER = 24.0 if MAIN else {"A": 10.0, "B": 11.3}[NAME[-1]], 3.0
FALL_RIM = (lambda a: 84.5) if NAME[-1] == "A" else isl.radius
FALL_REACH = {"Cliff": -4.5, "Soil": -3.5, "Lip": -1.5, "Moss": -6.0}
if MAIN:
    FALL_REACH = {"Cliff": -11.0, "Soil": -10.0, "Moss": -12.0} if HUB else {"Cliff": -8.0, "Soil": -7.0, "Moss": -9.0}
SILL = -11.0 if HUB else -5.0  # the ponds' beds at the lip
TUCK = 13.0 if HUB else 4.0  # how far in the turf reaches over the terrain's edge


def fall_offsets(p):
    for a, _ in SPEC["falls"]:
        out = Vector((math.cos(a), math.sin(a), 0))
        yield out, p.dot(out), abs(out.x * p.y - out.y * p.x), FALL_RIM(a)


def clear_of_falls(name, p):
    reach = next((r for k, r in FALL_REACH.items() if name.startswith(k)), None)
    if reach is None or not -70 < p.z < 1:
        return p
    for out, r, across, rim in fall_offsets(p):
        limit = rim + reach + max(0.0, across - FALL_HALF) * FALL_TAPER
        if r > limit:
            p = p - out * (r - limit)
        if name == "Lip" and r > 0 and across < FALL_HALF:
            p = Vector((p.x, p.y, min(p.z, -0.3)))  # under the pool's water
        if MAIN and r > 0 and across < FALL_HALF:
            p = Vector((p.x, p.y, min(p.z, SILL)))  # and under the pond's sill
    return p


def in_base(arena, p):
    for x, y, z, rx, ry in BASES[arena]:
        d = p - Vector((x, y, z))
        if abs(d.z) < BASE_HEIGHT and abs(d.x * rx + d.y * ry) < BASE_HALF and abs(d.y * rx - d.x * ry) < BASE_HALF:
            return True
    return False


def names(key, arena, total):
    """What the parts of one old mesh are called: a, b... when it takes several."""
    parts = max(2 if key in ("Leaves", "Moss") else 1, math.ceil(total / LIMIT)) if MAIN else 1
    start = arena + "_" if arena else ""
    return [start + key + ("abcdef"[k] if parts > 1 else "") for k in range(parts)]


class Mesh:
    def __init__(self):
        self.tag, self.tags = None, []
        self.v, self.f, self.uv, self.n, self.c = [], [], [], [], []

    def add(self, points, uvs, colours, face_normals=None):
        base = len(self.v)
        self.tags.append(self.tag)
        self.v.extend(points)
        self.f.append(list(range(base, base + len(points))))
        self.uv.append(uvs)
        self.c.append(colours)
        self.n.append(face_normals)

    def part(self, picked):
        out = Mesh()
        for i in picked:
            out.add([self.v[k] for k in self.f[i]], self.uv[i], self.c[i], self.n[i])
        return out

    def plant(self, key, kind):
        """One set per arena, without what belongs to a felled tree or bush, nor
        any loose leaf that reaches into a base."""
        for arena in BASES:
            picked = [i for i, t in enumerate(self.tags) if not felled(arena, t) and not any(in_base(arena, self.v[k]) for k in self.f[i])] if MAIN else range(len(self.f))
            called = names(key, arena, sum(len(self.f[i]) - 2 for i in picked))
            each = math.ceil(len(picked) / len(called))
            for k, name in enumerate(called):
                self.part(picked[k * each:(k + 1) * each]).make(name, kind)

    def make(self, name, kind):
        me = bpy.data.meshes.new(name)
        me.from_pydata([clear_of_falls(name, p) for p in self.v], [], self.f)
        layer = me.uv_layers.new(name="UVMap")
        shade = me.color_attributes.new("Shade", "BYTE_COLOR", "CORNER")
        at, custom = 0, []
        for i, face in enumerate(self.f):
            for j in range(len(face)):
                layer.data[at].uv = self.uv[i][j]
                k = self.c[i][j]
                shade.data[at].color = (k[0], k[1], k[2], 1) if isinstance(k, tuple) else (k, k, k, 1)
                custom.append(self.n[i][j] if self.n[i] else (0, 0, 0))
                at += 1
        me.polygons.foreach_set("use_smooth", [True] * len(me.polygons))
        if any(self.n):
            me.normals_split_custom_set(custom)
        me.materials.append(MAT[kind])
        ob = bpy.data.objects.new(NAME + "_" + name, me)
        made.objects.link(ob)
        return ob


def islands_of(me):
    """The loose pieces of a mesh, as lists of vertex indices."""
    parent = list(range(len(me.vertices)))

    def find(a):
        while parent[a] != a:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a

    for e in me.edges:
        a, b = find(e.vertices[0]), find(e.vertices[1])
        if a != b:
            parent[b] = a
    groups = {}
    for i in range(len(parent)):
        groups.setdefault(find(i), []).append(i)
    return list(groups.values())


verts, tris = [], []
for key, o in objects.items():
    if key.startswith(("Cliff", "Spikes", "Grass", "Dirt", "Stones")):
        base = len(verts)
        verts.extend(v.co.copy() for v in o.data.vertices)
        tris.extend([base + i for i in p.vertices] for p in o.data.polygons)
TREE = BVHTree.FromPolygons(verts, tris)
RAYS = []
for i in range(40):
    z = (i + 0.5) / 40
    a = i * 2.39996
    r = math.sqrt(1 - z * z)
    RAYS.append(Vector((math.cos(a) * r, math.sin(a) * r, z)))


def occlusion(p, n, reach=16.0):
    turn = n.to_track_quat("Z", "Y")
    total = 0.0
    for ray in RAYS:
        hit = TREE.ray_cast(p + n * 0.15, turn @ ray, reach)
        total += 1.0 if hit[0] is None else hit[3] / reach
    return total / len(RAYS)


def split(ob, key, arenas):
    """The loose pieces of a finished mesh, dealt out by arena and by size."""
    pieces = islands_of(ob.data)
    size = {}
    where = {v: i for i, g in enumerate(pieces) for v in g}
    for p in ob.data.polygons:
        size[where[p.vertices[0]]] = size.get(where[p.vertices[0]], 0) + len(p.vertices) - 2
    for arena in arenas:
        stay = [i for i, g in enumerate(pieces) if not arena or not felled(arena, (key, min(g)))]
        called = names(key, arena, sum(size[i] for i in stay))
        each = math.ceil(len(stay) / len(called))
        for k, name in enumerate(called):
            mine_ = {v for i in stay[k * each:(k + 1) * each] for v in pieces[i]}
            me = ob.data.copy()
            bm = bmesh.new()
            bm.from_mesh(me)
            bmesh.ops.delete(bm, geom=[v for v in bm.verts if v.index not in mine_], context="VERTS")
            bm.to_mesh(me)
            bm.free()
            made.objects.link(bpy.data.objects.new(NAME + "_" + name, me))
    bpy.data.objects.remove(ob)


def reuse(key, kind, tile, tint=None):
    """The old mesh as it is, with finer UVs and shade in its corners."""
    me = objects[key].data.copy()
    me.name = key + "_v2"
    layer = me.uv_layers[0]
    ratio = old["TILE"]["Rock" if kind == "Rock" else "Leaf" if kind == "Leaf" else "Bark"] / tile * SIZE
    cliff = key.startswith("Cliff")
    for v in me.vertices:
        v.co = clear_of_falls(key, v.co.copy())
    for item in layer.data:
        # Whole repeats only around the island, or the seam shows.
        item.uv = (item.uv[0] * (round(ratio) if cliff else ratio), item.uv[1] * ratio)
    shade = me.color_attributes.new("Shade", "BYTE_COLOR", "CORNER")
    me.color_attributes.active_color = shade
    done = {}
    for loop in me.loops:
        i = loop.vertex_index
        if i not in done:
            v = me.vertices[i]
            done[i] = tint(v) if tint else occlusion(v.co, v.normal)
        k = done[i]
        shade.data[loop.index].color = (k[0], k[1], k[2], 1) if isinstance(k, tuple) else (k, k, k, 1)
    me.materials.clear()
    me.materials.append(MAT[kind])
    ob = bpy.data.objects.new(NAME + "_" + key, me)
    made.objects.link(ob)
    return ob


def rock_shade(v):
    k = 0.3 + 0.7 * occlusion(v.co, v.normal) ** 1.2
    # Damp and green just under the turf and on ledges, paler towards the tips.
    damp = max(0.0, 1 + v.co.z / 34) * 0.35 + max(0.0, v.normal.z - 0.25) * 0.5
    damp = min(0.6, damp * (0.5 + noise.noise(v.co / 11)))
    damp = max(0.0, damp)
    return (k * (1 - 0.42 * damp), k * (1 - 0.18 * damp), k * (1 - 0.55 * damp))


# Which trees, bushes and stones each arena goes without: all of any that has a
# corner in a base.
FELLED = {arena: set() for arena in BASES}


def felled(arena, tag):
    return tag in FELLED[arena]


for key in ("Bushes", "Stones"):
    data = objects[key].data
    for group in islands_of(data):
        for arena in BASES:
            if any(in_base(arena, data.vertices[i].co) for i in group):
                FELLED[arena].add((key, min(group)))

for key in [k for k in objects if k.startswith(("Cliff", "Spikes", "Stones")) or (k.startswith("FloatRock") and "Turf" not in k)]:
    ob = reuse(key, "Rock", 35 if key.startswith(("Cliff", "Spikes")) else 24, rock_shade)
    if MAIN and key == "Stones":
        split(ob, key, BASES)
reuse("Roots", "Bark", 8, lambda v: 0.75)
ob = reuse("Moss", "Leaf", 9, lambda v: 0.55 + 0.45 * max(0.0, v.normal.z))
if MAIN:
    split(ob, "Moss", [""])

# Trees: the trunks' own lines, with a root flare and boughs into the crown.
trees = []
me = objects["Trunks"].data
for group in islands_of(me):
    points = [me.vertices[i].co for i in sorted(group)]
    rings = [points[k:k + 6] for k in range(0, 18, 6)]
    line = [sum(ring, Vector()) / 6 for ring in rings]
    radii = [(ring[0] - c).length for ring, c in zip(rings, line)]
    trees.append({"line": line, "radii": radii, "blobs": [], "corners": points, "tag": ("Tree", len(trees))})


def crown_blobs(key):
    me = objects[key].data
    out = []
    for group in islands_of(me):
        points = [me.vertices[i].co for i in group]
        centre = sum(points, Vector()) / len(points)
        size = sum((p - centre).length for p in points) / len(points)
        out.append({"centre": centre, "size": size, "group": group})
    return out


blobs = crown_blobs("Leaves")
for blob in blobs:
    tree = min(trees, key=lambda t: (t["line"][2] - blob["centre"]).length)
    tree["blobs"].append(blob)
    blob["tree"] = tree
for tree in trees:
    if tree["blobs"]:
        tree["low"] = min(b["centre"].z - b["size"] for b in tree["blobs"])
        tree["high"] = max(b["centre"].z + b["size"] for b in tree["blobs"])
        tree["centre"] = sum((b["centre"] for b in tree["blobs"]), Vector()) / len(tree["blobs"])


for tree in trees:
    corners = tree["corners"] + [objects["Leaves"].data.vertices[i].co for b in tree["blobs"] for i in b["group"]]
    for arena in BASES:
        if any(in_base(arena, p) for p in corners):
            FELLED[arena].add(tree["tag"])
            FELLED[arena].update(("Leaves", min(b["group"])) for b in tree["blobs"])


def bough(mesh, line, radii, sides, flare=0.0):
    length, rows = 0.0, []
    for i, (p, r) in enumerate(zip(line, radii)):
        if i:
            length += (p - line[i - 1]).length
        way = (line[min(i + 1, len(line) - 1)] - line[max(i - 1, 0)]).normalized()
        turn = way.to_track_quat("Z", "Y")
        row = []
        for k in range(sides + 1):
            a = k / sides * 2 * math.pi
            wide = r * (1 + (flare * (0.75 + 0.5 * math.cos(a * 5 + line[0].x)) if i == 0 else 0))
            out = turn @ Vector((math.cos(a), math.sin(a), 0))
            row.append((p + out * wide, out, (k / sides * 2, length / 8)))
        rows.append(row)
    for i in range(len(rows) - 1):
        dark = [0.62 if i == 0 else 0.95, 0.95 if i < len(rows) - 2 else 0.6]
        for k in range(sides):
            q = [rows[i][k], rows[i][k + 1], rows[i + 1][k + 1], rows[i + 1][k]]
            mesh.add([p[0] for p in q], [p[2] for p in q], [dark[0], dark[0], dark[1], dark[1]], [p[1] for p in q])


trunks = Mesh()
for tree in trees:
    trunks.tag = tree["tag"]
    a, b, c = tree["line"]
    ra, rb, rc = tree["radii"]
    line = [a, a.lerp(b, 0.16), a.lerp(b, 0.55), b, b.lerp(c, 0.55), c]
    bough(trunks, line, [ra * 1.05, ra * 0.92, (ra + rb) / 2 * 0.95, rb, (rb + rc) / 2, rc * 0.9], 9, 0.75)
    for blob in sorted(tree["blobs"], key=lambda k: k["centre"].z)[:4]:
        root = b.lerp(c, rng.uniform(0.35, 0.9))
        end = blob["centre"]
        bend = root.lerp(end, 0.5) - Vector((0, 0, (end - root).length * 0.12))
        bough(trunks, [root, bend, end], [rc * 0.75, rc * 0.5, rc * 0.2], 6)
trunks.plant("Trunks", "Bark")


def crown_shade(p, low, high):
    t = max(0.0, min(1.0, (p.z - low) / max(high - low, 0.1)))
    return (0.42 + 0.58 * t, 0.5 + 0.5 * t, 0.5 + 0.38 * t)


owner = {}
for blob in blobs:
    for i in blob["group"]:
        owner[i] = blob["tree"]
ob = reuse("Leaves", "Leaf", 10, lambda v: tuple(k * 0.86 for k in crown_shade(v.co, owner[v.index]["low"], owner[v.index]["high"])))
if MAIN:
    split(ob, "Leaves", BASES)
bushes = crown_blobs("Bushes")
bush_of = {i: b for b in bushes for i in b["group"]}
ob = reuse("Bushes", "Leaf", 8, lambda v: tuple(k * 0.86 for k in crown_shade(v.co, bush_of[v.index]["centre"].z - bush_of[v.index]["size"], bush_of[v.index]["centre"].z + bush_of[v.index]["size"])))

if MAIN:
    split(ob, "Bushes", BASES)

# Sprays of leaves standing off the crowns, all lit as if on one round shape.
cards = Mesh()


def spray(centre, size, count, low, high, middle):
    turn = rng.random() * 6.28
    for i in range(count):
        z = 1 - (i + 0.5) / count * 1.75
        a = i * 2.39996 + turn
        r = math.sqrt(max(0.0, 1 - z * z))
        out = Vector((math.cos(a) * r, math.sin(a) * r, z * 0.78))
        p = centre + out * size * rng.uniform(0.9, 1.08)
        facing = (out.normalized() + Vector([rng.uniform(-0.55, 0.55) for _ in range(3)])).normalized()
        frame = facing.to_track_quat("Z", "Y") @ Matrix.Rotation(rng.random() * 6.28, 3, "Z").to_quaternion()
        half = size * rng.uniform(0.5, 0.68)
        q = rng.randrange(4)
        u, v = (q % 2) * 0.5, (q // 2) * 0.5
        corners = [(-1, -1), (1, -1), (1, 1), (-1, 1)]
        points = [p + frame @ Vector((x * half, y * half, 0)) for x, y in corners]
        lit = [((pt - centre).normalized() * 0.5 + (pt - middle).normalized() * 0.5 + Vector((0, 0, 0.3))).normalized() for pt in points]
        cards.add(points, [(u + (x + 1) / 4, v + (y + 1) / 4) for x, y in corners], [crown_shade(pt, low, high) for pt in points], lit)


for blob in blobs:
    tree = blob["tree"]
    cards.tag = tree["tag"]
    spray(blob["centre"], blob["size"], 22, tree["low"], tree["high"], tree["centre"])
for bush in bushes:
    cards.tag = ("Bushes", min(bush["group"]))
    spray(bush["centre"], bush["size"], 14, bush["centre"].z - bush["size"], bush["centre"].z + bush["size"], bush["centre"])
cards.plant("LeafCards", "Card")

# Vines: the old lines, as ribbons of ivy.
vines = Mesh()
me = objects["Vines"].data
last, run = None, 0.0
faces = [[me.vertices[i].co for i in p.vertices] for p in me.polygons]
for i in range(0, len(faces), 6):
    a, b, c, d = faces[i]
    top, low = (a + d) / 2, (b + c) / 2
    if MAIN and any(r > 0 and across < FALL_HALF + 2 for _, r, across, _ in fall_offsets(low)):
        continue
    if last is None or (top - last).length > 0.05:
        run = rng.random()
    half = (d - a) / 2
    wide = half.normalized() * max(1.3, half.length * 2.7)
    nxt = run - (low - top).length / (wide.length * 2)
    out = Vector((top.x, top.y, 0)).normalized()
    lit = [(out + Vector((0, 0, 0.4))).normalized()] * 4
    sway = out * 0.35
    k = [0.85] * 4
    vines.add([top - wide + sway, low - wide + sway, low + wide + sway, top + wide + sway], [(0, run), (0, nxt), (1, nxt), (1, run)], k, lit)
    last, run = low, nxt
vines.make("Vines", "Ivy")

# The edge: turf rolling over, a fringe of hanging grass, and soil under it.
lip, hang, earth = Mesh(), Mesh(), Mesh()
count = SPEC["segments"] * 2
rows = [(3.2, 0.12), (0.4, 0.25), (-1.7, -0.35), (-2.5, -1.7), (-1.9, -3.0), (-0.6, -3.6)]


# The arenas' ground is terrain, whose rim runs straight between 72 spots: the
# turf reaches in to it where it falls short, and out over it where it doesn't.
SPOTS = [isl.radius(i / 72 * 2 * math.pi) for i in range(72)]


def edge(i, inset, z):
    a = i / count * 2 * math.pi
    if MAIN:
        at = i / count * 72
        k = int(at)
        past = SPOTS[k % 72] + (SPOTS[(k + 1) % 72] - SPOTS[k % 72]) * (at - k) - isl.radius(a)
        inset = max(3.2, TUCK - past) if inset == rows[0][0] and (HUB or past < 0) else inset - max(0.0, past)
    ring = Vector((math.cos(a) * 9, math.sin(a) * 9, 0))
    sag = 0.7 + 0.75 * (noise.noise(ring) + 0.5) + 0.35 * noise.noise(ring * 4.3)
    return isl.rim(a, inset, z * sag if z < 0 else z), Vector((math.cos(a), math.sin(a), 0)), sag


around = [0.0]
for i in range(count):
    around.append(around[-1] + (edge(i + 1, 0, 0)[0] - edge(i, 0, 0)[0]).length)
fit = lambda tile: round(around[-1] / tile) / around[-1]
for i in range(count):
    poured = MAIN and any(r > 0 and across < FALL_HALF for _, r, across, _ in fall_offsets(edge(i, 0, 0)[0]))
    for k in range(0 if poured else len(rows) - 1):
        q = [(i, k), (i, k + 1), (i + 1, k + 1), (i + 1, k)]
        points, uvs, lit = [], [], []
        for ii, kk in q:
            p, out, _ = edge(ii, *rows[kk])
            tip = [0.0, 0.25, 0.8, 1.0, 1.0, 0.6][kk]
            points.append(p)
            uvs.append((around[ii] * fit(9 / max(SIZE, 1)), -kk * 0.17))
            lit.append((out * tip + Vector((0, 0, [1, 1, 0.75, 0.1, -0.35, -0.9][kk]))).normalized())
        lip.add(points, uvs, [[1, 1, 1, 0.9, 0.7, 0.5][kk] for _, kk in q], lit)
    # Two staggered layers of hanging blades.
    for layer in range(2):
        points, uvs = [], []
        for ii, end in ((i, 0), (i, 1), (i + 1, 1), (i + 1, 0)):
            z = [-0.5, -1.8][layer]
            p, out, sag = edge(ii, [-2.35, -2.2][layer], z)
            drop = (3.4 + 2.6 * (noise.noise(Vector((ii % count * 0.21, layer * 7, 3))) + 0.5)) * sag
            points.append(p + (out * 0.5 - Vector((0, 0, drop)) if end else Vector()))
            uvs.append((around[ii] * fit(8 / max(SIZE, 1)) + layer * 0.37, 1 - end))
        out = edge(i, 0, 0)[1]
        middle = sum(points, Vector()) / 4
        if any(r > 0 and across < FALL_HALF for _, r, across, _ in fall_offsets(middle)):
            continue
        lit = [(out + Vector((0, 0, 0.7))).normalized()] * 4
        hang.add(points, uvs, [0.95, 0.8, 0.8, 0.95] if layer == 0 else [0.75, 0.62, 0.62, 0.75], lit)
    points, uvs = [], []
    for ii, end in ((i, 0), (i, 1), (i + 1, 1), (i + 1, 0)):
        p, out, sag = edge(ii, -1.4 if not end else -0.7, -2.0)
        if end:
            ring = Vector((out.x * 13, out.y * 13, 4))
            p = p - Vector((0, 0, 4.2 + 3.2 * noise.noise(ring)))
            wall = isl.cliff_point(ii % count / count * 2 * math.pi, max(0.0, (-p.z - 2) / SPEC["depth"]) ** (1 / 1.05))
            p.x, p.y = out.x * (wall.xy.length + 0.35), out.y * (wall.xy.length + 0.35)
        points.append(p)
        uvs.append((around[ii] * fit(12 / SIZE), p.z / 12 * SIZE))
    out = edge(i, 0, 0)[1]
    earth.add(points, uvs, [0.55, 0.9, 0.9, 0.55], [out] * 4)
lip.make("Lip", "Turf")
hang.make("Fringe", "Fringe")
earth.make("Soil", "Soil")

# ---------------------------------------------------------------- out

report = {}
for o in made.objects:
    o.data.color_attributes.active_color = o.data.color_attributes["Shade"]
    o.data.color_attributes.render_color_index = 0
    pts = np.array([v.co[:] for v in o.data.vertices])
    lo, hi = pts.min(0), pts.max(0)
    report[o.name] = (sum(len(p.vertices) - 2 for p in o.data.polygons), ((lo + hi) / 2).round(2).tolist(), (hi - lo).round(2).tolist())
for name, (count_, centre, size) in sorted(report.items()):
    print("REPORT", name, count_, centre, size)
print("REPORT felled", {a: len(v) for a, v in FELLED.items()})
print("REPORT total", sum(r[0] for r in report.values()), "old", sum(sum(len(p.vertices) - 2 for p in o.data.polygons) for k, o in objects.items() if not k.startswith(("Water", "Collision"))))

for o in bpy.context.scene.objects:
    o.select_set(o.name in made.objects)
bare = {"export_materials": "NONE", "export_active_vertex_color_when_no_material": True} if "bare" in ARGS else {}
bpy.ops.export_scene.gltf(filepath=os.path.join(OUT, NAME + "_v2.glb"), export_format="GLB", use_selection=True,
                          export_yup=True, export_vertex_color="ACTIVE", export_all_vertex_colors=False, export_animations=False, **bare)
print("REPORT glb MB", round(os.path.getsize(os.path.join(OUT, NAME + "_v2.glb")) / 1e6, 1))

for key, o in objects.items():
    keep = key in ("Grass", "Dirt", "Tufts") or key.endswith("_Turf")
    o.hide_render = not keep
    if keep and key != "Dirt":
        o.data.materials.clear()
        o.data.materials.append(MAT["Turf"])
        c = o.data.color_attributes.new("Shade", "BYTE_COLOR", "CORNER")
        c.data.foreach_set("color", [1.0] * (4 * len(o.data.loops)))
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(OUT, NAME + "_v2.blend"), compress=True)
