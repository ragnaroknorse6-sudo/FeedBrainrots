# Builds Floating_Island_A, Floating_Island_B and Main_World_Base_Island in
# Blender (1 unit = 1 stud, top of the ground at z = 0), with tiling textures,
# then exports one FBX each and saves SkyIslands.blend next to this file.
# Run inside Blender with DIR set to this folder.

import bmesh, bpy, math, os, random
import numpy as np
from mathutils import Vector, noise

TEX = os.path.join(DIR, "textures")
os.makedirs(TEX, exist_ok=True)

# ---------------------------------------------------------------- textures

N = 1024


def fnoise(seed, beta, sx=1.0, sy=1.0):
    """Tileable fractal noise in 0..1; sx/sy > 1 squash features on that axis."""
    rng = np.random.default_rng(seed)
    f = np.fft.fft2(rng.standard_normal((N, N)))
    fx = np.fft.fftfreq(N)[None, :] * N * sx
    fy = np.fft.fftfreq(N)[:, None] * N * sy
    r = np.sqrt(fx * fx + fy * fy)
    r[0, 0] = 1
    a = np.real(np.fft.ifft2(f / r ** beta))
    lo, hi = np.percentile(a, (1, 99))
    return np.clip((a - lo) / (hi - lo), 0, 1)


def ramp(t, stops):
    pos = [s[0] for s in stops]
    return np.stack([np.interp(t, pos, [s[1][c] for s in stops]) for c in range(3)], -1) / 255.0


def mix(a, b, m):
    return a + (b - a) * m[..., None]


def cracks(seed, cells_x, cells_y):
    """Tileable Voronoi: 0 on the cell borders, rising inside; plus a shade per cell."""
    rng = np.random.default_rng(seed)
    y, x = np.mgrid[0:N, 0:N] / N
    x = x + (fnoise(seed + 1, 1.8) - 0.5) * 0.09
    y = y + (fnoise(seed + 2, 1.8) - 0.5) * 0.09
    gx, gy = x * cells_x, y * cells_y
    ix, iy = np.floor(gx).astype(int), np.floor(gy).astype(int)
    px, py, sh = (rng.random((cells_y, cells_x)) for _ in range(3))
    d1 = np.full((N, N), 9.0)
    d2 = np.full((N, N), 9.0)
    shade = np.zeros((N, N))
    for ox in (-1, 0, 1):
        for oy in (-1, 0, 1):
            cx, cy = (ix + ox) % cells_x, (iy + oy) % cells_y
            d = np.hypot(ix + ox + px[cy, cx] - gx, iy + oy + py[cy, cx] - gy)
            near = d < d1
            d2 = np.where(near, d1, np.minimum(d2, d))
            shade = np.where(near, sh[cy, cx], shade)
            d1 = np.minimum(d1, d)
    return np.clip((d2 - d1) * 3.5, 0, 1), shade


def image(name, rgb, ext="JPEG"):
    img = bpy.data.images.new(name, N, N, alpha=True)
    rgba = np.ones((N, N, 4), np.float32)
    rgba[..., :3] = np.clip(rgb, 0, 1)
    img.pixels.foreach_set(rgba.ravel())
    img.filepath_raw = os.path.join(TEX, name + (".jpg" if ext == "JPEG" else ".png"))
    img.file_format = ext
    img.save(quality=88)
    return img


def normal_map(name, h, strength):
    dx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * strength
    dy = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * strength
    n = np.stack([-dx, -dy, np.ones_like(h)], -1)
    n /= np.linalg.norm(n, axis=-1, keepdims=True)
    return image(name, n * 0.5 + 0.5, "PNG")


def textures():
    out = {}
    # Rock: gray-brown strata, blocky cracks, warm highlights, moss in the cracks.
    edge, shade = cracks(11, 6, 4)
    fine_edge, _ = cracks(21, 17, 13)
    grain = fnoise(12, 1.0)
    strata = fnoise(13, 1.7, 3.5, 1.0)
    tone = np.clip(0.45 * shade + 0.35 * strata + 0.2 * grain, 0, 1)
    rock = ramp(tone, [(0, (116, 100, 84)), (0.45, (164, 148, 128)), (0.75, (194, 180, 158)), (1, (224, 210, 184))])
    rock *= (0.66 + 0.34 * edge ** 0.5)[..., None]
    rock *= (0.82 + 0.18 * fine_edge ** 0.5)[..., None]
    moss = np.clip((fnoise(14, 1.9) - 0.62) * 5 + (0.25 - edge), 0, 1) * np.clip(fnoise(15, 1.5) * 1.6 - 0.4, 0, 1)
    rock = mix(rock, ramp(fnoise(16, 0.8), [(0, (48, 72, 30)), (1, (104, 134, 48))]), moss)
    out["rock"] = image("rock_color", rock)
    out["rock_n"] = normal_map("rock_normal", edge ** 0.5 * 0.7 + fine_edge ** 0.5 * 0.2 + grain * 0.25 + strata * 0.3, 7)
    # Grass: fine blades, darker moss patches, a little dirt showing through.
    blades = fnoise(31, 0.35, 1.0, 0.35)
    clump = fnoise(32, 0.9)
    wide = fnoise(33, 2.2)
    g = ramp(np.clip(0.55 * blades + 0.45 * clump, 0, 1),
             [(0, (50, 92, 26)), (0.4, (82, 138, 36)), (0.7, (112, 170, 46)), (1, (168, 206, 78))])
    g = mix(g, ramp(blades, [(0, (40, 70, 28)), (1, (86, 122, 40))]), np.clip((wide - 0.7) * 2, 0, 0.45))
    g = mix(g, ramp(grain, [(0, (100, 76, 46)), (1, (160, 128, 82))]), np.clip((fnoise(34, 1.3) - 0.84) * 3, 0, 0.5))
    out["grass"] = image("grass_color", g)
    out["grass_n"] = normal_map("grass_normal", blades * 0.6 + clump * 0.4, 4)
    pebble, pshade = cracks(41, 14, 14)
    d = ramp(fnoise(42, 1.2), [(0, (84, 60, 40)), (0.6, (132, 100, 64)), (1, (170, 138, 92))])
    out["dirt"] = image("dirt_color", mix(d, ramp(pshade, [(0, (110, 104, 96)), (1, (168, 160, 146))]),
                                          np.where(pshade > 0.72, np.clip(pebble * 3, 0, 1), 0)))
    leaf_edge, leaf_shade = cracks(51, 15, 15)
    lf = ramp(np.clip(0.7 * leaf_shade + 0.3 * fnoise(52, 1.3), 0, 1),
              [(0, (34, 82, 28)), (0.5, (66, 130, 38)), (1, (128, 182, 58))])
    out["leaf"] = image("leaf_color", lf * (0.5 + 0.5 * leaf_edge ** 0.5)[..., None])
    bark = ramp(fnoise(61, 1.4, 1.0, 4.0), [(0, (58, 40, 28)), (0.6, (104, 76, 50)), (1, (146, 112, 76))])
    out["bark"] = image("bark_color", bark)
    streak = fnoise(71, 1.4, 0.8, 7.0)
    w = ramp(streak, [(0, (60, 150, 205)), (0.45, (118, 205, 232)), (0.7, (200, 238, 250)), (1, (255, 255, 255))])
    out["water"] = image("water_color", w)
    return out


# ---------------------------------------------------------------- materials


def material(name, color_img, normal_img=None, rough=0.9, alpha=1.0):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    bsdf = nt.nodes["Principled BSDF"]
    bsdf.inputs["Roughness"].default_value = rough
    tex = nt.nodes.new("ShaderNodeTexImage")
    tex.image = color_img
    nt.links.new(tex.outputs["Color"], bsdf.inputs["Base Color"])
    if normal_img:
        normal_img.colorspace_settings.name = "Non-Color"
        t = nt.nodes.new("ShaderNodeTexImage")
        t.image = normal_img
        n = nt.nodes.new("ShaderNodeNormalMap")
        nt.links.new(t.outputs["Color"], n.inputs["Color"])
        nt.links.new(n.outputs["Normal"], bsdf.inputs["Normal"])
    if alpha < 1:
        bsdf.inputs["Alpha"].default_value = alpha
        m.surface_render_method = "BLENDED"
    return m


# Studs covered by one repeat of each texture.
TILE = {"Rock": 70, "Grass": 56, "Dirt": 30, "Leaf": 14, "Bark": 8, "Water": 40}


class Builder:
    def __init__(self):
        self.v, self.f, self.uv = [], [], []

    def add(self, verts, faces, uvs=None):
        base = len(self.v)
        self.v.extend(Vector(p) for p in verts)
        for i, face in enumerate(faces):
            self.f.append([base + k for k in face])
            self.uv.append(uvs[i] if uvs else None)

    def make(self, name, kind, coll, mats, smooth=False):
        if not self.f:
            return None
        # Roblox takes 20,000 triangles a mesh; bigger ones are cut into parts.
        if sum(len(f) - 2 for f in self.f) > 19000 and len(self.f) > 1:
            half = len(self.f) // 2
            for suffix, faces, uvs in (("a", self.f[:half], self.uv[:half]), ("b", self.f[half:], self.uv[half:])):
                part = Builder()
                used = sorted({k for face in faces for k in face})
                at = {k: i for i, k in enumerate(used)}
                part.add([self.v[k] for k in used], [[at[k] for k in face] for face in faces], uvs)
                part.make(name + suffix, kind, coll, mats, smooth)
            return None
        me = bpy.data.meshes.new(name)
        me.from_pydata(self.v, [], self.f)
        me.update()
        layer = me.uv_layers.new(name="UVMap")
        tile = TILE[kind]
        for poly, given in zip(me.polygons, self.uv):
            n = poly.normal
            axis = max(range(3), key=lambda i: abs(n[i]))
            u_i, v_i = ((1, 2), (0, 2), (0, 1))[axis]
            for j, li in enumerate(poly.loop_indices):
                if given:
                    layer.data[li].uv = given[j]
                else:
                    p = me.vertices[me.loops[li].vertex_index].co
                    layer.data[li].uv = (p[u_i] / tile, p[v_i] / tile)
            poly.use_smooth = smooth is True
        me.materials.append(mats[kind])
        if smooth == "weld":
            # Faces were added with their own corners; shared ones shade smoothly.
            bm = bmesh.new()
            bm.from_mesh(me)
            bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.01)
            bm.to_mesh(me)
            bm.free()
            for poly in me.polygons:
                poly.use_smooth = True
            me.set_sharp_from_angle(angle=math.radians(65))
        ob = bpy.data.objects.new(name, me)
        coll.objects.link(ob)
        return ob


# ---------------------------------------------------------------- shapes


def icosphere(level):
    t = (1 + 5 ** 0.5) / 2
    v = [Vector(p).normalized() for p in (
        (-1, t, 0), (1, t, 0), (-1, -t, 0), (1, -t, 0), (0, -1, t), (0, 1, t),
        (0, -1, -t), (0, 1, -t), (t, 0, -1), (t, 0, 1), (-t, 0, -1), (-t, 0, 1))]
    f = [(0, 11, 5), (0, 5, 1), (0, 1, 7), (0, 7, 10), (0, 10, 11), (1, 5, 9), (5, 11, 4), (11, 10, 2),
         (10, 7, 6), (7, 1, 8), (3, 9, 4), (3, 4, 2), (3, 2, 6), (3, 6, 8), (3, 8, 9), (4, 9, 5),
         (2, 4, 11), (6, 2, 10), (8, 6, 7), (9, 8, 1)]
    for _ in range(level):
        cache, nf = {}, []

        def mid(a, b):
            k = (min(a, b), max(a, b))
            if k not in cache:
                cache[k] = len(v)
                v.append(((v[a] + v[b]) / 2).normalized())
            return cache[k]

        for a, b, c in f:
            ab, bc, ca = mid(a, b), mid(b, c), mid(c, a)
            nf += [(a, ab, ca), (b, bc, ab), (c, ca, bc), (ab, bc, ca)]
        f = nf
    return v, f


ICO = {0: icosphere(0), 1: icosphere(1), 2: icosphere(2)}


def blob(b, rng, centre, size, level=1, rough=0.25):
    v, f = ICO[level]
    c, s = Vector(centre), Vector(size)
    spin = rng.random() * 6.28
    cs, sn = math.cos(spin), math.sin(spin)
    out = []
    for p in v:
        k = 1 + rng.uniform(-rough, rough)
        q = Vector((p.x * s.x * k, p.y * s.y * k, p.z * s.z * k))
        out.append(c + Vector((q.x * cs - q.y * sn, q.x * sn + q.y * cs, q.z)))
    b.add(out, f)


def tube(b, points, radii, sides):
    verts, faces = [], []
    for p, r in zip(points, radii):
        for i in range(sides):
            a = i / sides * 2 * math.pi
            verts.append(Vector(p) + Vector((math.cos(a) * r, math.sin(a) * r, 0)))
    for k in range(len(points) - 1):
        for i in range(sides):
            a, c = k * sides + i, k * sides + (i + 1) % sides
            faces.append((a, c, c + sides, a + sides))
    b.add(verts, faces)


def spike(b, rng, top, radius, length):
    """A hanging rock point: a jagged tapering column."""
    top = Vector(top)
    sides, rows = 7, 5
    lean = Vector((rng.uniform(-0.18, 0.18), rng.uniform(-0.18, 0.18), 0)) * length
    verts, faces = [], []
    for k in range(rows):
        t = k / rows
        r = radius * (1 - t) ** 0.8
        for i in range(sides):
            a = i / sides * 2 * math.pi
            j = 1 + rng.uniform(-0.3, 0.3)
            verts.append(top + lean * t + Vector((math.cos(a) * r * j, math.sin(a) * r * j,
                                                  -length * t + rng.uniform(-0.05, 0.05) * length)))
    for k in range(rows - 1):
        for i in range(sides):
            a, c = k * sides + i, k * sides + (i + 1) % sides
            faces.append((a, a + sides, c + sides, c))
    tip = len(verts)
    verts.append(top + lean + Vector((0, 0, -length)))
    for i in range(sides):
        a, c = (rows - 1) * sides + i, (rows - 1) * sides + (i + 1) % sides
        faces.append((a, tip, c))
    b.add(verts, faces)


class Island:
    def __init__(self, spec):
        self.spec = spec
        rng = random.Random(spec["seed"])
        self.harm = [(k, rng.uniform(0.3, 1) * spec["wobble"] / k ** 0.6, rng.random() * 6.28) for k in (2, 3, 5, 8, 13)]
        self.notches = spec["falls"]

    def radius(self, a):
        r = 1 + sum(amp * math.sin(k * a + ph) for k, amp, ph in self.harm)
        r += noise.noise(Vector((math.cos(a) * 14, math.sin(a) * 14, self.spec["seed"]))) * self.spec["jag"]
        return max(self.spec["radius"] * r, self.spec["min_radius"])

    def height(self, x, y, frac):
        """Ground height: hills fade out at the rim; the main island stays flat."""
        h = self.spec["hill"]
        if not h:
            return 0.0
        fade = max(0.0, min(1.0, (1 - frac) * 3))
        return max(0.0, noise.fractal(Vector((x / 45, y / 45, self.spec["seed"] * 7.3)), 1, 2, 3) + 0.25) * h * fade

    def profile(self, t):
        pts = self.spec["profile"]
        for (t0, r0), (t1, r1) in zip(pts, pts[1:]):
            if t <= t1:
                return r0 + (r1 - r0) * (t - t0) / (t1 - t0)
        return pts[-1][1]

    def cliff_point(self, a, t):
        """A point of the rock wall at angle a, t = 0 (rim) .. 1 (bottom)."""
        sp = self.spec
        base = self.radius(a) * self.profile(t)
        z = -2.0 - t * sp["depth"]
        # Plates: a jittered Voronoi over (arc length, depth), tall cells.
        arc = a * sp["radius"]
        p = Vector((arc / sp["plate_w"], z / sp["plate_h"], sp["seed"] * 3.1))
        p.x += noise.noise(Vector((arc / 37, z / 29, 2.0))) * 0.35
        p.y += noise.noise(Vector((arc / 41, z / 23, 9.0))) * 0.35
        dist, pts = noise.voronoi(p)
        plate = noise.cell(pts[0] * 17.31)
        crack = min(1.0, (dist[1] - dist[0]) * 3.0)
        amp = sp["rough"] * min(1.0, t * 8 + 0.15) * max(0.25, min(1.0, (1 - t) * 3))
        off = plate * amp - (1 - crack) * amp * 0.7
        off += noise.noise(Vector((arc / 9, z / 9, 5.0))) * amp * 0.25
        r = max(2.0, base + off)
        z += noise.noise(Vector((arc / 33, z / 17, 4.0))) * sp["rough"] * 0.5 * min(1.0, t * 6)
        return Vector((math.cos(a) * r, math.sin(a) * r, z))

    def rim(self, a, inset=0.0, z=0.0):
        r = self.radius(a) - inset
        return Vector((math.cos(a) * r, math.sin(a) * r, z))


def angles_clear(a, falls, margin):
    return all(abs(math.atan2(math.sin(a - f[0]), math.cos(a - f[0]))) > margin for f in falls)


def build(name, spec, mats):
    rng = random.Random(spec["seed"] + 100)
    isl = Island(spec)
    coll = bpy.data.collections.new(name)
    bpy.context.scene.collection.children.link(coll)
    seg, rows = spec["segments"], spec["rows"]
    soft = "weld" if spec["hill"] else False
    angle = [i / seg * 2 * math.pi for i in range(seg)]

    # Ground: rings from the centre to the rim.
    fr = [0.12, 0.24, 0.36, 0.47, 0.57, 0.66, 0.74, 0.81, 0.87, 0.92, 0.96, 1.0]
    if spec["hill"]:
        # Hills need rings close together, or they show as long facets.
        fr = [(k + 1) / 28 for k in range(28)]
    ground, dirt = Builder(), Builder()
    verts = [Vector((0, 0, isl.height(0, 0, 0)))]
    for f in fr:
        for a in angle:
            p = isl.rim(a) * f
            p.z = isl.height(p.x, p.y, f) if f < 1 else 0.0
            verts.append(p)
    faces = [(0, 1 + i, 1 + (i + 1) % seg) for i in range(seg)]
    for k in range(len(fr) - 1):
        for i in range(seg):
            a, b = 1 + k * seg + i, 1 + k * seg + (i + 1) % seg
            faces.append((a, a + seg, b + seg, b))
    for face in faces:
        c = sum((verts[k] for k in face), Vector()) / len(face)
        bare = noise.fractal(Vector((c.x / spec["dirt_scale"], c.y / spec["dirt_scale"], 8.0 + spec["seed"])), 1, 2, 4)
        (dirt if bare > 0.62 else ground).add([verts[k] for k in face], [tuple(range(len(face)))])
    ground.make(name + "_Grass", "Grass", coll, mats, soft or True)
    dirt.make(name + "_Dirt", "Dirt", coll, mats, soft or True)

    # Cliff and underside, in four sectors so each mesh stays under the limit.
    grid = [[isl.cliff_point(a, (k / rows) ** 1.05) for a in angle] for k in range(rows + 1)]
    for i, a in enumerate(angle):
        grid[0][i] = isl.rim(a, 0.0, 0.0)
    quarter = seg // 4
    for q in range(4):
        rock = Builder()
        for k in range(rows):
            for i in range(q * quarter, (q + 1) * quarter):
                j = (i + 1) % seg
                a, b, c, d = grid[k][i], grid[k + 1][i], grid[k + 1][j], grid[k][j]
                ua, ub = i / seg, (i + 1) / seg
                reps = max(1, round(2 * math.pi * spec["radius"] / TILE["Rock"]))
                uv = lambda u, p: (u * reps, p.z / TILE["Rock"])
                rock.add([a, b, c, d], [(0, 1, 2, 3)], [[uv(ua, a), uv(ua, b), uv(ub, c), uv(ub, d)]])
        rock.make(f"{name}_Cliff{q + 1}", "Rock", coll, mats, soft)

    # The underside closes in rough steps, not a smooth cone.
    spikes = Builder()
    rings = [grid[rows]]
    for k in range(1, 7):
        f = 1 - k / 7
        ring = []
        for p in grid[rows]:
            q = Vector((p.x * f, p.y * f, p.z - spec["depth"] * 0.1 * k / 7))
            q.z += noise.noise(Vector((q.x / 26, q.y / 26, 6.0))) * spec["rough"] * 2.2
            q.x += noise.noise(Vector((q.x / 19, q.y / 19, 1.0))) * spec["rough"]
            q.y += noise.noise(Vector((q.x / 19, q.y / 19, 3.0))) * spec["rough"]
            ring.append(q)
        rings.append(ring)
    centre_low = Vector((0, 0, -2 - spec["depth"] * 1.1))
    for i in range(seg):
        j = (i + 1) % seg
        for upper, lower in zip(rings, rings[1:]):
            spikes.add([upper[i], lower[i], lower[j], upper[j]], [(0, 1, 2, 3)])
        spikes.add([rings[-1][i], centre_low, rings[-1][j]], [(0, 1, 2)])
    for _ in range(spec["spikes"]):
        a = rng.random() * 6.283
        t = rng.uniform(0.3, 0.92)
        p = isl.cliff_point(a, t)
        p.xy *= 0.86
        length = min(rng.uniform(0.5, 1.0) * spec["spike_len"], p.z + spec["floor"])
        if length > 8:
            spike(spikes, rng, p + Vector((0, 0, 4)), length * rng.uniform(0.2, 0.34), length)
    spike(spikes, rng, (0, 0, -spec["depth"] * 0.72), spec["radius"] * 0.2, spec["floor"] - spec["depth"] * 0.72)
    spikes.make(name + "_Spikes", "Rock", coll, mats, soft)

    # Turf hanging over the edge, with blade tufts.
    lip = Builder()
    n = seg * 2
    top, mid, low = [], [], []
    for i in range(n):
        a = i / n * 2 * math.pi
        drop = spec["lip"] * (0.35 + rng.random() * (1.0 if i % 2 else 0.4))
        top.append(isl.rim(a, 3.0, 0.06))
        mid.append(isl.rim(a, -2.2, -0.8))
        low.append(isl.rim(a, -rng.uniform(0.5, 2.5), -drop))
    for i in range(n):
        j = (i + 1) % n
        lip.add([top[i], mid[i], mid[j], top[j]], [(0, 1, 2, 3)])
        lip.add([mid[i], low[i], mid[j]], [(0, 1, 2)])
        lip.add([mid[j], low[i], low[j]], [(0, 1, 2)])
    lip.make(name + "_Lip", "Grass", coll, mats, soft)
    tufts = Builder()
    for _ in range(spec["tufts"]):
        a = rng.random() * 6.283
        p = isl.rim(a, rng.uniform(0.5, spec["rim_band"]))
        p.z = isl.height(p.x, p.y, p.xy.length / isl.radius(a)) - 0.1
        h = rng.uniform(1.0, 2.8)
        for _k in range(3):
            d = Vector((rng.uniform(-1, 1), rng.uniform(-1, 1), 0)).normalized()
            tip = p + Vector((rng.uniform(-0.8, 0.8), rng.uniform(-0.8, 0.8), h))
            tufts.add([p - d * 0.45, p + d * 0.45, tip], [(0, 1, 2)])
            tufts.add([p + d * 0.45, p - d * 0.45, tip], [(0, 1, 2)])
    tufts.make(name + "_Tufts", "Grass", coll, mats)

    # Trees and bushes around the rim, clear of the waterfalls.
    trunks, leaves, bushes, stones = Builder(), Builder(), Builder(), Builder()

    def spot(band):
        while True:
            a = rng.random() * 6.283
            if angles_clear(a, spec["falls"], spec["fall_gap"]):
                p = isl.rim(a, rng.uniform(*band))
                p.z = isl.height(p.x, p.y, p.xy.length / isl.radius(a))
                return p

    groves = [spot(spec["tree_band"]) for _ in range(spec["groves"])]
    for i in range(spec["trees"]):
        g = groves[i % len(groves)]
        p = g + Vector((rng.uniform(-14, 14), rng.uniform(-14, 14), 0))
        a = math.atan2(p.y, p.x)
        over = p.xy.length - (isl.radius(a) - 6)
        if over > 0:
            p.xy *= (p.xy.length - over) / p.xy.length
        h = rng.uniform(*spec["tree_h"])
        bend = Vector((rng.uniform(-0.1, 0.1) * h, rng.uniform(-0.1, 0.1) * h, 0))
        tube(trunks, [p - Vector((0, 0, 1)), p + bend * 0.4 + Vector((0, 0, h * 0.35)), p + bend + Vector((0, 0, h * 0.65))],
             [h * 0.085, h * 0.055, h * 0.03], 6)
        crown = p + bend + Vector((0, 0, h * 0.7))
        for c in range(7):
            off = Vector((rng.uniform(-1, 1), rng.uniform(-1, 1), rng.uniform(-0.35, 0.8))) * h * 0.24 if c else Vector((0, 0, h * 0.14))
            s = h * rng.uniform(0.16, 0.25)
            blob(leaves, rng, crown + off, (s, s, s * 0.75), 1, 0.3)
    trunks.make(name + "_Trunks", "Bark", coll, mats, soft)
    leaves.make(name + "_Leaves", "Leaf", coll, mats, soft)
    for _ in range(spec["bushes"]):
        p = spot((2, spec["rim_band"]))
        s = rng.uniform(1.6, 4.0)
        blob(bushes, rng, p + Vector((0, 0, s * 0.4)), (s, s, s * 0.75), 1, 0.35)
    bushes.make(name + "_Bushes", "Leaf", coll, mats, soft)
    for _ in range(spec["stones"]):
        p = spot((1.5, spec["rim_band"]))
        s = rng.uniform(1.2, 4.5)
        blob(stones, rng, p + Vector((0, 0, s * 0.2)), (s, s * rng.uniform(0.6, 1), s * 0.7), 1, 0.3)
    stones.make(name + "_Stones", "Rock", coll, mats, soft)

    # Vines and roots down the upper cliff; moss tufts on ledges.
    vines, roots, moss = Builder(), Builder(), Builder()
    for _ in range(spec["vines"]):
        a = rng.random() * 6.283
        if not angles_clear(a, spec["falls"], spec["fall_gap"] * 0.6):
            continue
        length = rng.uniform(0.3, 1.0) * spec["vine_len"]
        steps = max(4, int(length / 5))
        prev = isl.rim(a, -3.0, -1.0)
        side = Vector((-math.sin(a), math.cos(a), 0))
        w = rng.uniform(0.35, 0.8)
        out = 0.0
        for s in range(1, steps + 1):
            z = -1.0 - length * s / steps
            wall = isl.cliff_point(a, min(1.0, (-z - 2) / spec["depth"]) ** (1 / 1.05) if z < -2 else 0).xy.length
            out = max(wall + 2.0, out - 3.0)
            swing = side * math.sin(s * 1.3 + a * 40) * 0.8
            q = Vector((math.cos(a) * out, math.sin(a) * out, z)) + swing
            vines.add([prev - side * w, q - side * w, q + side * w, prev + side * w], [(0, 1, 2, 3)])
            vines.add([prev + side * w, q + side * w, q - side * w, prev - side * w], [(0, 1, 2, 3)])
            for _l in range(2):
                c = prev.lerp(q, rng.random())
                e = side * rng.choice((-1, 1)) * rng.uniform(1.0, 2.4)
                r = Vector((math.cos(a), math.sin(a), 0)) * 0.6
                leaf = [c, c + e * 0.5 + r + Vector((0, 0, 0.5)), c + e, c + e * 0.5 + r - Vector((0, 0, 1.0))]
                vines.add(leaf, [(0, 1, 2, 3)])
                vines.add(leaf[::-1], [(0, 1, 2, 3)])
            prev = q
    vines.make(name + "_Vines", "Leaf", coll, mats)
    for _ in range(spec["roots"]):
        a = rng.random() * 6.283
        t = rng.uniform(0.35, 0.85)
        p = isl.cliff_point(a, t)
        length = min(rng.uniform(0.4, 1.0) * spec["vine_len"], p.z + spec["floor"])
        pts = [p * 1.0]
        for s in range(1, 5):
            pts.append(pts[-1] + Vector((rng.uniform(-2, 2), rng.uniform(-2, 2), -length / 4)))
        tube(roots, pts, [1.1, 0.8, 0.55, 0.35, 0.1], 5)
    roots.make(name + "_Roots", "Bark", coll, mats)
    for _ in range(spec["moss"]):
        a = rng.random() * 6.283
        t = rng.uniform(0.03, 0.55)
        p = isl.cliff_point(a, t)
        s = rng.uniform(0.5, 1.0) * spec["moss_size"]
        blob(moss, rng, p, (s, s, s * 0.35), 1, 0.45)
    moss.make(name + "_Moss", "Leaf", coll, mats, soft)

    # Waterfalls: a shallow stream to the edge, then a ribbon falling clear of the rock.
    for index, (a, width) in enumerate(spec["falls"], 1):
        water = Builder()
        out = Vector((math.cos(a), math.sin(a), 0))
        side = Vector((-math.sin(a), math.cos(a), 0))
        lip_r = isl.radius(a)
        reach = max(isl.cliff_point(a, t / 20).xy.length for t in range(int(20 * min(1, spec["fall_len"] / spec["depth"])) + 1))
        path = [(out * (lip_r - spec["stream"]) + Vector((0, 0, 0.3)), width * 0.45),
                (out * (lip_r - spec["stream"] * 0.5) + Vector((0, 0, 0.35)), width * 0.7),
                (out * (lip_r + 1) + Vector((0, 0, 0.3)), width)]
        bulge = max(lip_r, reach) + 5
        for s in range(1, 15):
            t = s / 14
            r = lip_r + 1 + (bulge - lip_r - 1) * min(1.0, t * 4) ** 0.5 + t * 6
            path.append((out * r + Vector((0, 0, -spec["fall_len"] * t ** 1.4)), width * (1 + t * 0.7)))
        length = 0.0
        for k, ((p0, w0), (p1, w1)) in enumerate(zip(path, path[1:])):
            nxt = length + (p1 - p0).length / TILE["Water"]
            for c in range(4):
                u0, u1 = c / 4 - 0.5, (c + 1) / 4 - 0.5
                bow = lambda u: out * (1 - (2 * u) ** 2) * 1.5
                quad = [p0 + side * w0 * u0 + bow(u0), p1 + side * w1 * u0 + bow(u0),
                        p1 + side * w1 * u1 + bow(u1), p0 + side * w0 * u1 + bow(u1)]
                uvs = [(u0 * 2, -length), (u0 * 2, -nxt), (u1 * 2, -nxt), (u1 * 2, -length)]
                water.add(quad, [(0, 1, 2, 3)], [uvs])
            length = nxt
        water.make(f"{name}_Water{index}", "Water", coll, mats, True)

    # Loose rocks drifting nearby, each its own objects.
    for index in range(1, spec["floaters"] + 1):
        a = (index + rng.uniform(-0.3, 0.3)) / spec["floaters"] * 6.283
        if not angles_clear(a, spec["falls"], spec["fall_gap"]):
            a += spec["fall_gap"] * 2
        size = rng.uniform(*spec["floater_size"])
        r = isl.radius(a) + size * 1.4 + rng.uniform(4, spec["floater_out"])
        c = Vector((math.cos(a) * r, math.sin(a) * r, -rng.uniform(0.08, 0.55) * spec["depth"]))
        rock, cap = Builder(), Builder()
        blob(rock, rng, c, (size, size * 0.85, size * 0.45), 2, 0.22)
        spike(rock, rng, c - Vector((0, 0, size * 0.2)), size * 0.8, size * rng.uniform(1.1, 1.8))
        if index % 3:
            blob(cap, rng, c + Vector((0, 0, size * 0.36)), (size * 0.92, size * 0.8, size * 0.18), 2, 0.24)
        rock.make(f"{name}_FloatRock{index}", "Rock", coll, mats, soft)
        cap.make(f"{name}_FloatRock{index}_Turf", "Grass", coll, mats, soft)

    # Low-poly stand-in for collision.
    col = Builder()
    m = 24
    ring = lambda f, z: [Vector((math.cos(i / m * 6.283), math.sin(i / m * 6.283), 0)) * isl.radius(i / m * 6.283) * f + Vector((0, 0, z)) for i in range(m)]
    a, b = ring(0.98, 0.0), ring(0.55, -spec["depth"] * 0.6)
    col.add(a, [tuple(range(m))])
    for i in range(m):
        j = (i + 1) % m
        col.add([a[i], b[i], b[j], a[j]], [(0, 1, 2, 3)])
    col.add(b[::-1], [tuple(range(m))])
    ob = col.make(name + "_Collision", "Rock", coll, mats)
    ob.hide_render = True
    ob.hide_set(True)
    return coll, isl


SPECS = {
    "Main_World_Base_Island": dict(
        seed=3, radius=478, min_radius=440, wobble=0.07, jag=0.06, hill=0, dirt_scale=46,
        depth=200, floor=272, segments=384, rows=30, rough=17, plate_w=30, plate_h=52,
        profile=[(0, 1.0), (0.07, 1.012), (0.1, 0.965), (0.27, 0.955), (0.3, 0.875), (0.5, 0.83),
                 (0.53, 0.72), (0.72, 0.62), (0.78, 0.45), (0.92, 0.3), (1.0, 0.16)],
        spikes=90, spike_len=105, lip=9, tufts=1500, rim_band=34, groves=16, trees=64,
        tree_band=(12, 24), tree_h=(16, 30), bushes=170, stones=90, vines=170, vine_len=75,
        roots=60, moss=420, moss_size=6.5, falls=[(0.55, 18), (2.2, 26), (3.65, 14), (5.15, 22)],
        fall_gap=0.07, fall_len=262, stream=34, floaters=10, floater_size=(10, 28), floater_out=55),
    "Floating_Island_A": dict(
        seed=12, radius=82, min_radius=60, wobble=0.09, jag=0.08, hill=9, dirt_scale=22,
        depth=205, floor=265, segments=128, rows=40, rough=10, plate_w=17, plate_h=46,
        profile=[(0, 1.0), (0.06, 1.04), (0.13, 0.9), (0.3, 0.82), (0.36, 0.66), (0.55, 0.58),
                 (0.62, 0.42), (0.8, 0.3), (1.0, 0.05)],
        spikes=34, spike_len=75, lip=6, tufts=420, rim_band=22, groves=7, trees=24,
        tree_band=(10, 40), tree_h=(15, 28), bushes=60, stones=34, vines=85, vine_len=70,
        roots=30, moss=150, moss_size=4.0, falls=[(4.55, 11), (1.2, 7)],
        fall_gap=0.2, fall_len=235, stream=26, floaters=4, floater_size=(4, 9), floater_out=26),
    "Floating_Island_B": dict(
        seed=29, radius=118, min_radius=80, wobble=0.14, jag=0.1, hill=12, dirt_scale=26,
        depth=165, floor=235, segments=160, rows=34, rough=14, plate_w=34, plate_h=24,
        profile=[(0, 1.0), (0.09, 1.06), (0.14, 0.86), (0.34, 0.92), (0.4, 0.7), (0.58, 0.68),
                 (0.63, 0.45), (0.82, 0.36), (1.0, 0.1)],
        spikes=46, spike_len=70, lip=6, tufts=560, rim_band=30, groves=8, trees=26,
        tree_band=(12, 55), tree_h=(13, 24), bushes=90, stones=70, vines=80, vine_len=55,
        roots=36, moss=220, moss_size=4.5, falls=[(5.0, 16), (2.9, 6)],
        fall_gap=0.17, fall_len=215, stream=40, floaters=8, floater_size=(5, 15), floater_out=45),
}

# A fresh scene in the open session; whatever file was open stays as saved.
scene = bpy.data.scenes.new("SkyIslands")
bpy.context.window_manager.windows[0].scene = scene
for other in list(bpy.data.scenes):
    if other != scene:
        bpy.data.scenes.remove(other)
scene.name = "SkyIslands"
for group in (bpy.data.objects, bpy.data.collections, bpy.data.meshes, bpy.data.materials, bpy.data.images):
    for item in list(group):
        group.remove(item)

T = textures()
MATS = {
    "Rock": material("Rock", T["rock"], T["rock_n"], 0.92),
    "Grass": material("Grass", T["grass"], T["grass_n"], 0.95),
    "Dirt": material("Dirt", T["dirt"]),
    "Leaf": material("Leaf", T["leaf"], None, 0.8),
    "Bark": material("Bark", T["bark"]),
    "Water": material("Water", T["water"], None, 0.15, 0.72),
}

report = {}
ISLES = {}
for name, spec in SPECS.items():
    coll, isl = build(name, spec, MATS)
    ISLES[name] = isl
    objs = [o for o in coll.objects]
    pts = [o.matrix_world @ Vector(c) for o in objs for c in o.bound_box]
    bpy.context.view_layer.update()
    pts = [Vector(c) for o in objs for c in o.bound_box]
    lo, hi = Vector(map(min, zip(*pts))), Vector(map(max, zip(*pts)))
    tris = {o.name: sum(len(p.vertices) - 2 for p in o.data.polygons) for o in objs}
    report[name] = {"lo": [round(v, 1) for v in lo], "hi": [round(v, 1) for v in hi],
                    "objects": len(objs), "triangles": sum(tris.values()),
                    "over": {k: v for k, v in tris.items() if v > 20000}, "biggest": max(tris.values())}


def export(names=None):
    # Bump maps triple the file size, past what the upload finishes in time.
    for m in MATS.values():
        nt = m.node_tree
        for link in list(nt.nodes["Principled BSDF"].inputs["Normal"].links):
            nt.links.remove(link)
    for coll in scene.collection.children:
        if names and coll.name not in names:
            continue
        for o in scene.objects:
            o.select_set(False)
        objs = list(coll.objects)
        for o in objs:
            o.hide_set(False)
            o.select_set(True)
        bpy.context.view_layer.objects.active = objs[0]
        bpy.ops.export_scene.fbx(
            filepath=os.path.join(DIR, coll.name + ".fbx"), use_selection=True, object_types={"MESH"},
            apply_unit_scale=True, apply_scale_options="FBX_SCALE_UNITS", axis_forward="-Z", axis_up="Y",
            bake_space_transform=True, mesh_smooth_type="FACE", add_leaf_bones=False, bake_anim=False,
            path_mode="COPY", embed_textures=True)
        for o in objs:
            if o.name.endswith("_Collision"):
                o.hide_set(True)


def roblox(v):
    return [round(v[0], 2), round(v[2], 2), round(-v[1], 2)]


def layout():
    """The numbers studio_setup.luau needs to orient, scale and ground the imports."""
    lines = ["--!strict", "-- Written by build_islands.py (layout()). Studs, Roblox axes, origin on the ground", "-- at the island's centre.", "return {"]
    for coll in scene.collection.children:
        name = coll.name
        isl = ISLES[name]

        def box(o):
            pts = [Vector(c) for c in o.bound_box]
            lo, hi = Vector(map(min, zip(*pts))), Vector(map(max, zip(*pts)))
            return (lo + hi) / 2, hi - lo

        gc, gs = box(coll.objects[name + "_Grass"])
        rc, _ = box(coll.objects[name + "_FloatRock1"])
        radii = [round(isl.radius(i / 72 * 2 * math.pi), 1) for i in range(72)]
        v = lambda p: "Vector3.new(%g, %g, %g)" % tuple(roblox(p))
        lines.append("\t%s = {" % name)
        lines.append("\t\tGrassCentre = %s," % v(gc))
        lines.append("\t\tGrassWidth = %g," % round(gs.x, 2))
        lines.append("\t\tRockCentre = %s," % v(rc))
        lines.append("\t\t-- Rim radius every 5 degrees, from +X towards -Z.")
        lines.append("\t\tRadii = { %s }," % ", ".join("%g" % r for r in radii))
        tops, bottoms = [], []
        for i in range(len(isl.spec["falls"])):
            me = coll.objects["%s_Water%d" % (name, i + 1)].data
            a = isl.spec["falls"][i][0]
            tops.append(v(isl.rim(a)))
            low = min(p.co.z for p in me.vertices)
            end = [p.co for p in me.vertices if p.co.z < low + 0.5]
            bottoms.append(v(sum(end, Vector()) / len(end)))
        lines.append("\t\tFallTops = { %s }," % ", ".join(tops))
        lines.append("\t\tFallBottoms = { %s }," % ", ".join(bottoms))
        lines.append("\t},")
    lines.append("}")
    with open(os.path.join(DIR, "..", "..", "..", "src", "shared", "Config", "IslandLayout.luau"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")
