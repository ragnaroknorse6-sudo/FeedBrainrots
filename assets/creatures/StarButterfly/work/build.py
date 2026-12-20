# Builds StarButterfly inside Blender (1 unit = 1 stud, front = -Y, feet on Z = 0).
# Run from Blender: exec(open(r".../work/build.py", encoding="utf-8").read())
# Rebuilds only the COL_StarButterfly collection; everything else in the file is left alone.
import bpy, bmesh, math, os
import numpy as np
from mathutils import Vector, geometry

NAME = "StarButterfly"
ROOT = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/StarButterfly"
TEX = ROOT + "/textures"
os.makedirs(TEX, exist_ok=True)

# Measurements come from the front view of the reference sheet, in its pixels.
S = 0.018


def X(px):
    return (px - 198) * S


def Z(py):
    return (400 - py) * S


SWEEP = math.radians(30)  # wings are swept back by this much

# ---------------------------------------------------------------- collection
col = bpy.data.collections.get("COL_" + NAME)
if col:
    for o in list(col.objects):
        bpy.data.objects.remove(o, do_unlink=True)
else:
    col = bpy.data.collections.new("COL_" + NAME)
    bpy.context.scene.collection.children.link(col)
for group in (bpy.data.meshes, bpy.data.materials, bpy.data.images):
    for d in list(group):
        if d.users == 0 and d.name.startswith("SB_"):
            group.remove(d)


# ---------------------------------------------------------------- helpers
Q = globals().get("Q", 1.0)  # mesh detail: 1 = reference model, lower = game model (see game.py)


def lod(n, floor=6):
    return n if Q >= 1 else max(floor, round(n * Q))


def lin(c):
    """sRGB 0-255 -> linear RGBA"""
    def f(v):
        v /= 255
        return v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4
    return (f(c[0]), f(c[1]), f(c[2]), 1.0)


def save_image(name, rgba):
    """rgba: float array (h, w, 4), row 0 = bottom, sRGB values 0..1"""
    h, w, _ = rgba.shape
    old = bpy.data.images.get("SB_" + name)
    if old:
        bpy.data.images.remove(old)
    img = bpy.data.images.new("SB_" + name, w, h, alpha=True)
    img.pixels.foreach_set(np.ascontiguousarray(rgba, dtype=np.float32).ravel())
    img.filepath_raw = f"{TEX}/{NAME}_{name}.png"
    img.file_format = "PNG"
    img.save()
    img.pack()
    return img


def material(name, color=(128, 128, 128), rough=0.5, metal=0.0, emit=None, emit_strength=0.0,
             tex=None, emit_tex=None, alpha_tex=False, bump=0.0, coat=0.0):
    m = bpy.data.materials.new("SB_" + name)
    m.use_nodes = True
    nt = m.node_tree
    b = nt.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = lin(color)
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    b.inputs["Coat Weight"].default_value = coat
    b.inputs["Specular IOR Level"].default_value = 0.35
    if emit is not None:
        b.inputs["Emission Color"].default_value = lin(emit)
        b.inputs["Emission Strength"].default_value = emit_strength
    if tex:
        t = nt.nodes.new("ShaderNodeTexImage")
        t.image = tex
        t.extension = "EXTEND"
        nt.links.new(t.outputs["Color"], b.inputs["Base Color"])
        if alpha_tex:
            nt.links.new(t.outputs["Alpha"], b.inputs["Alpha"])
            m.surface_render_method = "DITHERED"
    if emit_tex:
        e = nt.nodes.new("ShaderNodeTexImage")
        e.image = emit_tex
        e.extension = "EXTEND"
        nt.links.new(e.outputs["Color"], b.inputs["Emission Color"])
        b.inputs["Emission Strength"].default_value = emit_strength
    if bump > 0:  # fine skin grain, Blender only (does not export)
        n = nt.nodes.new("ShaderNodeTexNoise")
        n.inputs["Scale"].default_value = 28
        bp = nt.nodes.new("ShaderNodeBump")
        bp.inputs["Strength"].default_value = bump
        bp.inputs["Distance"].default_value = 0.02
        co = nt.nodes.new("ShaderNodeTexCoord")
        nt.links.new(co.outputs["Object"], n.inputs["Vector"])
        nt.links.new(n.outputs["Fac"], bp.inputs["Height"])
        nt.links.new(bp.outputs["Normal"], b.inputs["Normal"])
    m.diffuse_color = lin(color)
    return m


def make_object(name, verts, faces, mat, uvs=None, parent=None, origin=None):
    """verts in world space; origin = pivot point (world)."""
    origin = Vector(origin) if origin is not None else Vector((0, 0, 0))
    me = bpy.data.meshes.new("SB_" + name)
    me.from_pydata([tuple(Vector(v) - origin) for v in verts], [], faces)
    me.update()
    if uvs is not None:
        layer = me.uv_layers.new(name="UVMap")
        k = 0
        for fi, f in enumerate(faces):
            for ci in range(len(f)):
                layer.data[k].uv = uvs[fi][ci]
                k += 1
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(mat)
    ob = bpy.data.objects.new(name, me)
    col.objects.link(ob)
    ob.location = origin
    if parent:
        set_parent(ob, parent)
    return ob


def set_parent(ob, parent):
    bpy.context.view_layer.update()
    ob.parent = parent
    ob.matrix_parent_inverse = parent.matrix_world.inverted()


def catmull(pts, n_per=8, closed=False):
    P = [Vector(p) for p in pts]
    n = len(P)
    out = []
    segs = n if closed else n - 1
    for i in range(segs):
        p0 = P[(i - 1) % n] if closed or i > 0 else P[0]
        p1 = P[i]
        p2 = P[(i + 1) % n]
        p3 = P[(i + 2) % n] if closed or i + 2 < n else P[-1]
        for j in range(n_per):
            t = j / n_per
            t2, t3 = t * t, t * t * t
            out.append(0.5 * ((2 * p1) + (-p0 + p2) * t + (2 * p0 - 5 * p1 + 4 * p2 - p3) * t2
                              + (-p0 + 3 * p1 - 3 * p2 + p3) * t3))
    if not closed:
        out.append(P[-1])
    return out


def interp(table, s):
    if s <= table[0][0]:
        return table[0][1]
    for (a, va), (b, vb) in zip(table, table[1:]):
        if s <= b:
            t = (s - a) / (b - a)
            t = t * t * (3 - 2 * t) * 0.5 + t * 0.5
            return va + (vb - va) * t
    return table[-1][1]


def tube(path, radius, seg=20, squash=1.0, caps=True):
    """path: list of Vectors; radius(s) for s in 0..1. Returns verts, faces."""
    seg = lod(seg)
    if Q < 1 and len(path) > 12:
        path = path[:-1:2] + [path[-1]]
    n = len(path)
    lengths = [0.0]
    for i in range(1, n):
        lengths.append(lengths[-1] + (path[i] - path[i - 1]).length)
    total = lengths[-1]
    rings = []
    prev_side = None
    for i in range(n):
        tan = (path[min(i + 1, n - 1)] - path[max(i - 1, 0)]).normalized()
        if prev_side is None:
            ref = Vector((1, 0, 0)) if abs(tan.x) < 0.9 else Vector((0, 1, 0))
            side = (ref - tan * ref.dot(tan)).normalized()
        else:
            side = (prev_side - tan * prev_side.dot(tan)).normalized()
        prev_side = side
        up = tan.cross(side)
        rings.append((path[i], tan, side, up, lengths[i] / total))
    verts, faces = [], []

    def ring(c, side, up, r):
        base = len(verts)
        for k in range(seg):
            a = 2 * math.pi * k / seg
            verts.append(c + side * (math.cos(a) * r) + up * (math.sin(a) * r * squash))
        return base

    cap = 5 if Q >= 1 else 3
    all_rings = []
    if caps:
        c, tan, side, up, s = rings[0]
        r = radius(0)
        for j in range(cap - 1, 0, -1):
            a = (math.pi / 2) * j / cap
            all_rings.append(ring(c - tan * (math.sin(a) * r * 0.8), side, up, math.cos(a) * r))
    for c, tan, side, up, s in rings:
        all_rings.append(ring(c, side, up, radius(s)))
    if caps:
        c, tan, side, up, s = rings[-1]
        r = radius(1)
        for j in range(1, cap):
            a = (math.pi / 2) * j / cap
            all_rings.append(ring(c + tan * (math.sin(a) * r * 0.8), side, up, math.cos(a) * r))
    for a, b in zip(all_rings, all_rings[1:]):
        for k in range(seg):
            faces.append((a + k, a + (k + 1) % seg, b + (k + 1) % seg, b + k))
    c0, t0 = rings[0][0], rings[0][1]
    c1, t1 = rings[-1][0], rings[-1][1]
    i0 = len(verts)
    verts.append(c0 - t0 * (radius(0) * 0.8 if caps else 0))
    i1 = len(verts)
    verts.append(c1 + t1 * (radius(1) * 0.8 if caps else 0))
    a, b = all_rings[0], all_rings[-1]
    for k in range(seg):
        faces.append((i0, a + (k + 1) % seg, a + k))
        faces.append((i1, b + k, b + (k + 1) % seg))
    return verts, faces


def ellipsoid(center, radii, seg=32, rings=20, axis=None):
    """axis: if given, the local Z of the ellipsoid points along it."""
    seg, rings = lod(seg, 8), lod(rings, 6)
    c = Vector(center)
    rot = None
    if axis is not None:
        rot = Vector((0, 0, 1)).rotation_difference(Vector(axis).normalized())
    verts, faces = [], []
    for j in range(1, rings):
        lat = -math.pi / 2 + math.pi * j / rings
        for k in range(seg):
            lon = 2 * math.pi * k / seg
            v = Vector((radii[0] * math.cos(lat) * math.cos(lon), radii[1] * math.cos(lat) * math.sin(lon),
                        radii[2] * math.sin(lat)))
            if rot:
                v.rotate(rot)
            verts.append(c + v)
    for j in range(rings - 2):
        for k in range(seg):
            a, b = j * seg + k, j * seg + (k + 1) % seg
            faces.append((a, b, b + seg, a + seg))
    bot, top = Vector((0, 0, -radii[2])), Vector((0, 0, radii[2]))
    if rot:
        bot.rotate(rot)
        top.rotate(rot)
    ib = len(verts)
    verts.append(c + bot)
    it = len(verts)
    verts.append(c + top)
    last = (rings - 2) * seg
    for k in range(seg):
        faces.append((ib, (k + 1) % seg, k))
        faces.append((it, last + k, last + (k + 1) % seg))
    return verts, faces


def merge(*parts):
    verts, faces = [], []
    for v, f in parts:
        base = len(verts)
        verts += list(v)
        faces += [tuple(i + base for i in face) for face in f]
    return verts, faces


# ---------------------------------------------------------------- materials
m_thorax = material("BodyMatte", (184, 92, 142), rough=0.55, bump=0.12, emit=(184, 92, 142), emit_strength=0.08)
m_abdomen = material("AbdomenMatte", (166, 82, 154), rough=0.45, bump=0.10, emit=(166, 82, 154), emit_strength=0.08)
m_limb = material("Limb", (164, 80, 138), rough=0.45, emit=(164, 80, 138), emit_strength=0.08)
m_antenna = material("Antenna", (128, 56, 128), rough=0.35, emit=(128, 56, 128), emit_strength=0.08)
m_star = material("StarGold", (255, 196, 84), rough=0.28, metal=0.55, emit=(255, 196, 92), emit_strength=0.85)
m_socket = material("WingSocket", (132, 54, 138), rough=0.3, coat=0.3, emit=(132, 54, 138), emit_strength=0.08)
m_mouth = material("Mouth", (70, 20, 50), rough=0.6)
m_white = material("EyeWhite", (245, 232, 240), rough=0.15, emit=(245, 232, 240), emit_strength=0.18)
m_glint = material("EyeGlint", (255, 255, 255), rough=0.1, emit=(255, 255, 255), emit_strength=1.2)

# ---------------------------------------------------------------- root
root = bpy.data.objects.new(NAME, None)
root.empty_display_type = "PLAIN_AXES"
root.empty_display_size = 0.6
col.objects.link(root)

# ---------------------------------------------------------------- thorax, neck, waist
THX = Vector((0, 0.15, 2.90))


def thorax_mesh():
    path = [Vector((0, 0.15 + 0.02 * math.sin(math.pi * i / 24), 3.34 - 0.94 * i / 24)) for i in range(25)]
    return tube(path, lambda s: 0.325 * math.sin(math.pi * (0.1 + 0.8 * s)) ** 0.75 * (1.04 - 0.08 * s), seg=36, squash=0.9)


v, f = thorax_mesh()
thorax = make_object("Thorax", v, f, m_thorax, parent=root, origin=THX)
v, f = tube([Vector((0, 0.10, 3.16)), Vector((0, 0.06, 3.28)), Vector((0, 0.01, 3.40))],
            lambda s: 0.125 + 0.02 * (2 * s - 1) ** 2, seg=24)
neck = make_object("Neck", v, f, m_thorax, parent=thorax, origin=(0, 0.1, 3.2))
v, f = ellipsoid((0, 0.24, 2.45), (0.17, 0.16, 0.12), seg=28, rings=14)
waist = make_object("Waist", v, f, m_limb, parent=thorax, origin=(0, 0.24, 2.45))

# ---------------------------------------------------------------- abdomen (overlapping plates)
ab_ctrl = [(0, 0.27, 2.48), (0, 0.42, 2.12), (0, 0.55, 1.70), (0, 0.57, 1.30), (0, 0.55, 1.06)]
ab_path = catmull(ab_ctrl, n_per=28)
ab_prof = [(0, 0.11), (0.1, 0.25), (0.3, 0.37), (0.52, 0.405), (0.74, 0.34), (0.9, 0.20), (1, 0.035)]
AB_CUTS = [0.0, 0.17, 0.34, 0.51, 0.67, 0.82, 1.0]


def ab_radius(s):
    r = interp(ab_prof, s)
    for a, b in zip(AB_CUTS, AB_CUTS[1:]):
        if a <= s <= b:
            p = (s - a) / (b - a)
            lip = 0.058 * p ** 1.6  # each plate flares then tucks under the next
            fall = min(1.0, (1 - p) / 0.07)
            rise = min(1.0, p / 0.05)
            r *= 0.965 + lip * fall - 0.02 * (1 - rise)
            break
    return r


v, f = tube(ab_path, ab_radius, seg=40, squash=0.92)
abdomen = make_object("Abdomen", v, f, m_abdomen, parent=thorax, origin=ab_ctrl[0])

# ---------------------------------------------------------------- head with painted skin
HC = Vector((0, -0.06, 3.83))
HR = (0.73, 0.64, 0.60)


def muzzle(x, z):
    return 0.075 * math.exp(-(x * x / 0.07 + (z - 3.63) ** 2 / 0.025))


def head_point(d):
    """unit direction -> point on the head surface"""
    p = HC + Vector((d.x * HR[0], d.y * HR[1], d.z * HR[2]))
    if d.y < 0:
        p.y -= muzzle(p.x, p.z) * min(1.0, -d.y * 2)
    return p


def head_front_y(x, z):
    k = 1 - (x / HR[0]) ** 2 - ((z - HC.z) / HR[2]) ** 2
    dy = -math.sqrt(max(k, 0.0))
    return HC.y + dy * HR[1] - muzzle(x, z) * min(1.0, -dy * 2)


def head_texture():
    w, h = 1024, 512
    u = (np.arange(w) + 0.5) / w
    v = (np.arange(h) + 0.5) / h
    U, V = np.meshgrid(u, v)
    lon = U * 2 * np.pi - np.pi / 2 - np.pi  # seam at the back of the head
    lat = V * np.pi - np.pi / 2
    dx, dy, dz = np.cos(lat) * np.cos(lon), np.cos(lat) * np.sin(lon), np.sin(lat)
    px, pz = dx * HR[0], HC.z + dz * HR[2]
    base = np.zeros((h, w, 3))
    top, bot = np.array((214, 112, 160)), np.array((180, 86, 140))
    t = np.clip(dz * 0.5 + 0.5, 0, 1)[..., None]
    base[:] = bot + (top - bot) * t
    front = np.clip(-dy * 2.2, 0, 1)
    for side in (-1, 1):
        d2 = ((px - side * 0.54) / 0.17) ** 2 + ((pz - 3.555) / 0.11) ** 2
        a = (np.exp(-d2) * front * 1.0)[..., None]
        base = base * (1 - a) + np.array((255, 92, 132)) * a
    rng = np.random.default_rng(3)
    grain = rng.random((h // 2, w // 2)).repeat(2, 0).repeat(2, 1)
    base += ((grain - 0.5) * 7)[..., None]
    rgba = np.ones((h, w, 4))
    rgba[..., :3] = np.clip(base / 255, 0, 1)
    return save_image("head", rgba)


def head_mesh(seg=64, rings=44):
    seg, rings = lod(seg), lod(rings)
    verts, faces, uvs = [], [], []
    for j in range(rings + 1):
        lat = -math.pi / 2 + math.pi * j / rings
        for k in range(seg + 1):
            lon = 2 * math.pi * k / seg - 3 * math.pi / 2
            d = Vector((math.cos(lat) * math.cos(lon), math.cos(lat) * math.sin(lon), math.sin(lat)))
            verts.append(head_point(d))
    n = seg + 1
    for j in range(rings):
        for k in range(seg):
            a = j * n + k
            faces.append((a, a + 1, a + n + 1, a + n))
            uvs.append([(k / seg, j / rings), ((k + 1) / seg, j / rings),
                        ((k + 1) / seg, (j + 1) / rings), (k / seg, (j + 1) / rings)])
    return verts, faces, uvs


head_tex = head_texture()
m_head = material("HeadSkin", rough=0.5, tex=head_tex, emit_tex=head_tex, emit_strength=0.08, bump=0.10)
v, f, uv = head_mesh()
head = make_object("Head", v, f, m_head, uvs=uv, parent=neck, origin=(0, 0.0, 3.34))
bm = bmesh.new()
bm.from_mesh(head.data)
bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
bm.to_mesh(head.data)
bm.free()


# ---------------------------------------------------------------- face
def dome_patch(cx, cz, rx, rz, lift, rings=10, seg=48):
    """a disc hugging the face; lift(x, z, rho) = how far it stands off the skin"""
    rings, seg = lod(rings, 3), lod(seg, 10)
    verts, faces, uvs = [], [], []

    def add(rho, a):
        x = cx + rx * rho * math.cos(a)
        z = cz + rz * rho * math.sin(a)
        verts.append(Vector((x, head_front_y(x, z) - lift(x, z, rho), z)))
        return (0.5 + 0.5 * rho * math.cos(a), 0.5 + 0.5 * rho * math.sin(a))

    cuv = add(0.0, 0.0)
    uvl = []
    for j in range(1, rings + 1):
        rho = j / rings
        uvl.append([add(rho, 2 * math.pi * k / seg) for k in range(seg)])
    for k in range(seg):
        faces.append((0, 1 + k, 1 + (k + 1) % seg))
        uvs.append([cuv, uvl[0][k], uvl[0][(k + 1) % seg]])
    for j in range(rings - 1):
        for k in range(seg):
            a, b = 1 + j * seg + k, 1 + j * seg + (k + 1) % seg
            faces.append((a, a + seg, b + seg, b))
            uvs.append([uvl[j][k], uvl[j + 1][k], uvl[j + 1][(k + 1) % seg], uvl[j][(k + 1) % seg]])
    return verts, faces, uvs


def iris_texture():
    n = 512
    g = (np.arange(n) + 0.5) / n * 2 - 1
    Xg, Yg = np.meshgrid(g, g)
    r = np.sqrt(Xg ** 2 + Yg ** 2)
    col_ = np.zeros((n, n, 3)) + np.array((24, 8, 30))
    # soft purple crescent glowing in the lower half
    d = np.sqrt((Xg / 0.72) ** 2 + ((Yg + 0.46) / 0.46) ** 2)
    a = (np.clip(1.25 - d, 0, 1) ** 1.3)[..., None]
    col_ = col_ * (1 - a) + np.array((150, 62, 140)) * a
    # pupil
    p = np.clip((0.55 - np.sqrt(Xg ** 2 + (Yg - 0.08) ** 2)) * 8, 0, 1)[..., None]
    col_ = col_ * (1 - p) + np.array((12, 3, 16)) * p
    rim = np.clip((r - 0.86) * 9, 0, 1)[..., None]
    col_ = col_ * (1 - rim) + np.array((52, 18, 58)) * rim
    rgba = np.ones((n, n, 4))
    rgba[..., :3] = col_ / 255
    return save_image("eye", rgba)


eye_tex = iris_texture()
m_eye = material("EyeGloss", rough=0.22, coat=0.0, tex=eye_tex, emit_tex=eye_tex, emit_strength=0.25)
m_eye.node_tree.nodes['Principled BSDF'].inputs['Specular IOR Level'].default_value = 0.0
EZ = 3.845
for side, tag in ((1, "L"), (-1, "R")):
    cx = side * 0.335

    def white_lift(x, z, rho, cx=cx):
        rw = ((x - cx) / 0.212) ** 2 + ((z - EZ) / 0.255) ** 2
        return 0.004 + 0.032 * math.sqrt(max(0.0, 1 - rw))

    v, f, uv = dome_patch(cx, EZ, 0.212, 0.255, white_lift)
    white = make_object(f"EyeWhite_{tag}", v, f, m_white, parent=head, origin=(cx, head_front_y(cx, EZ), EZ))
    ix, iz = cx - side * 0.007, EZ - 0.006

    def iris_lift(x, z, rho, wl=white_lift):
        return wl(x, z, rho) + 0.006 + 0.022 * math.sqrt(max(0.0, 1 - rho * rho))

    v, f, uv = dome_patch(ix, iz, 0.195, 0.238, iris_lift)
    iris = make_object(f"Eye_{tag}", v, f, m_eye, uvs=uv, parent=head, origin=(ix, head_front_y(ix, iz), iz))

    glints = []
    for gx, gz, gr, grz in ((-0.062, 0.078, 0.052, 0.062), (0.064, -0.082, 0.024, 0.024), (-0.02, -0.005, 0.012, 0.012)):
        def glint_lift(x, z, rho, wl=white_lift, ix=ix, iz=iz):
            ri = ((x - ix) / 0.195) ** 2 + ((z - iz) / 0.238) ** 2
            return wl(x, z, rho) + 0.011 + 0.022 * math.sqrt(max(0.0, 1 - ri))

        v, f, _ = dome_patch(ix + gx, iz + gz, gr, grz, glint_lift, rings=4, seg=24)
        glints.append((v, f))
    v, f = merge(*glints)
    make_object(f"EyeHighlights_{tag}", v, f, m_glint, parent=iris)

# smile
mouth_pts = []
for i in range(25):
    t = -1 + 2 * i / 24
    x = 0.135 * t
    z = 3.555 - 0.052 * (1 - t * t)
    mouth_pts.append(Vector((x, head_front_y(x, z) - 0.008, z)))
v, f = tube(mouth_pts, lambda s: 0.0085 + 0.0085 * math.sin(math.pi * s), seg=10)
make_object("Mouth", v, f, m_mouth, parent=head, origin=(0, head_front_y(0, 3.53), 3.53))


# ---------------------------------------------------------------- antennae and stars
def star_mesh(center, R, r, depth):
    c = Vector(center)
    ctrl = []
    for i in range(10):
        a = math.pi / 2 + i * math.pi / 5
        rad = R if i % 2 == 0 else r
        p = Vector((math.cos(a) * rad, math.sin(a) * rad, 0))
        if i % 2 == 0:  # blunt, rounded tips
            for off in (-0.14, 0.14):
                ctrl.append(Vector((math.cos(a + off) * rad * 0.93, math.sin(a + off) * rad * 0.93, 0)))
        else:
            ctrl.append(p)
    outline = catmull(ctrl, n_per=5 if Q >= 1 else 2, closed=True)
    n = len(outline)
    scales = [1.0, 0.93, 0.8, 0.6, 0.36]
    verts, faces = [], []
    rings = {}

    def ring(k, sign):
        base = len(verts)
        sc = scales[k]
        d = depth * math.sqrt(max(0.0, 1 - sc * sc)) * sign
        for p in outline:
            verts.append(c + Vector((p.x * sc, -d, p.y * sc)))
        return base

    rim = ring(0, 0)
    for sign in (1, -1):
        prev = rim
        for k in range(1, len(scales)):
            cur = ring(k, sign)
            for i in range(n):
                faces.append((prev + i, prev + (i + 1) % n, cur + (i + 1) % n, cur + i))
            prev = cur
        apex = len(verts)
        verts.append(c + Vector((0, -depth * sign, 0)))
        for i in range(n):
            faces.append((apex, prev + i, prev + (i + 1) % n))
    return verts, faces


for side, tag in ((1, "L"), (-1, "R")):
    base_x = side * 0.25
    zk = 1 - (base_x / HR[0]) ** 2 - ((0.02) / HR[1]) ** 2
    base = Vector((base_x, HC.y - 0.02, HC.z + HR[2] * math.sqrt(zk) - 0.02))
    star_c = Vector((side * 1.01, -0.12, 5.73))
    ctrl = [base, Vector((side * 0.34, -0.09, 4.82)), Vector((side * 0.55, -0.14, 5.28)),
            Vector((side * 0.80, -0.14, 5.57)), star_c + Vector((-side * 0.07, 0, -0.07))]
    path = catmull(ctrl, n_per=12)
    v, f = tube(path, lambda s: 0.052 - 0.022 * s, seg=14)
    bead = ellipsoid(base + Vector((side * 0.008, 0, 0.035)), (0.085, 0.085, 0.07), seg=20, rings=12)
    v, f = merge((v, f), bead)
    ant = make_object(f"Antenna_{tag}", v, f, m_antenna, parent=head, origin=base)
    v, f = star_mesh(star_c, 0.285, 0.165, 0.11)
    star = make_object(f"Star_{tag}", v, f, m_star, parent=ant, origin=star_c)
    star.rotation_euler.z = side * math.radians(30)


# ---------------------------------------------------------------- arms and legs
def segment(name, a, b, ra, rb, ball, mat, parent):
    """tapered limb from a to b with a rounded joint at a (the pivot)"""
    a, b = Vector(a), Vector(b)
    mid = a.lerp(b, 0.5)
    path = catmull([a, mid, b], n_per=8)
    v, f = tube(path, lambda s: ra + (rb - ra) * s + 0.008 * math.sin(math.pi * s), seg=18)
    if ball:
        v, f = merge((v, f), ellipsoid(a, (ball, ball, ball), seg=20, rings=14))
    return make_object(name, v, f, mat, parent=parent, origin=a)


for side, tag in ((1, "L"), (-1, "R")):
    shoulder = (side * 0.29, 0.10, 3.00)
    elbow = (side * 0.60, 0.04, 2.38)
    wrist = (side * 0.80, -0.07, 1.93)
    upper = segment(f"UpperArm_{tag}", shoulder, elbow, 0.064, 0.048, 0.084, m_limb, thorax)
    fore = segment(f"Forearm_{tag}", elbow, wrist, 0.056, 0.036, 0.060, m_limb, upper)
    axis = (Vector(wrist) - Vector(elbow)).normalized()
    hc = Vector(wrist) + axis * 0.12
    v, f = ellipsoid(hc, (0.078, 0.062, 0.135), seg=24, rings=16, axis=axis)
    thumb = ellipsoid(hc + Vector((-side * 0.062, -0.012, 0.028)), (0.028, 0.028, 0.06), seg=14, rings=10,
                      axis=Vector((-side * 0.45, 0, -1)))
    v, f = merge((v, f), thumb)
    make_object(f"Hand_{tag}", v, f, m_limb, parent=fore, origin=wrist)

    hip = (side * 0.17, 0.30, 1.66)
    knee = (side * 0.285, 0.02, 0.90)
    ankle = (side * 0.325, 0.21, 0.37)
    thigh = segment(f"Thigh_{tag}", hip, knee, 0.078, 0.052, 0.095, m_limb, thorax)
    shin = segment(f"Shin_{tag}", knee, ankle, 0.066, 0.040, 0.082, m_limb, thigh)
    toe = Vector((side * 0.335, 0.07, 0.11))
    axis = (toe - Vector(ankle)).normalized()
    fc = Vector(ankle).lerp(toe, 0.82)
    v, f = ellipsoid(fc, (0.112, 0.125, 0.215), seg=28, rings=18, axis=axis)
    v, f = merge((v, f), ellipsoid(ankle, (0.056, 0.056, 0.056), seg=18, rings=12))
    foot = make_object(f"Foot_{tag}", v, f, m_thorax, parent=shin, origin=ankle)

# rest the soles exactly on the floor
bpy.context.view_layer.update()
for tag in ("L", "R"):
    foot = bpy.data.objects[f"Foot_{tag}"]
    low = min((foot.matrix_world @ v.co).z for v in foot.data.vertices)
    for v in foot.data.vertices:
        w = foot.matrix_world @ v.co
        t = max(0.0, min(1.0, (0.36 - w.z) / (0.36 - low)))
        v.co.z -= low * t

exec(open(ROOT + "/work/wings.py", encoding="utf-8").read())

tris = {o.name: sum(len(p.vertices) - 2 for p in o.data.polygons) for o in col.objects if o.type == "MESH"}
result = {"objects": len(tris), "total_tris": sum(tris.values()), "max_part": max(tris.items(), key=lambda kv: kv[1])}
