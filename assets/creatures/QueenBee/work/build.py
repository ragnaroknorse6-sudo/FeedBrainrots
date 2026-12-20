# Builds QueenBee in its own Blender scene (1 unit = 1 stud, front = -Y, feet on Z = 0).
# Run from Blender: exec(open(r".../work/build.py", encoding="utf-8").read())
# Rebuilds only the "QueenBee" scene; other scenes in the file are left alone.
import bpy, bmesh, math, os
import numpy as np
from mathutils import Vector, Matrix

NAME = "QueenBee"
ROOT = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/QueenBee"
TEX = ROOT + "/textures"
os.makedirs(TEX, exist_ok=True)

# Measurements come from the front view of the supplied reference image, in its pixels.
S = 0.016
Q = globals().get("Q", 1.0)  # mesh detail: 1 = reference model, lower = game model (see game.py)


def lod(n, floor=6):
    return n if Q >= 1 else max(floor, round(n * Q))


def X(px):
    return (px - 150) * S


def Z(py):
    return (455 - py) * S


def P(px, fwd, py):
    """reference pixels -> world. fwd = pixels in front of the body axis"""
    return Vector((X(px), -fwd * S, Z(py)))


# ---------------------------------------------------------------- scene and collection
scene = bpy.data.scenes.get(NAME) or bpy.data.scenes.new(NAME)
if bpy.context.window:
    bpy.context.window.scene = scene
col = bpy.data.collections.get("COL_" + NAME)
if col:
    for o in list(col.objects):
        bpy.data.objects.remove(o, do_unlink=True)
else:
    col = bpy.data.collections.new("COL_" + NAME)
    scene.collection.children.link(col)
for group in (bpy.data.meshes, bpy.data.materials, bpy.data.images):
    for d in list(group):
        if d.users == 0 and d.name.startswith("QB_"):
            group.remove(d)


# ---------------------------------------------------------------- helpers
def lin(c):
    def f(v):
        v /= 255
        return v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4
    return (f(c[0]), f(c[1]), f(c[2]), 1.0)


def save_image(name, rgba):
    """rgba: float array (h, w, 4), row 0 = bottom, sRGB values 0..1"""
    h, w, _ = rgba.shape
    old = bpy.data.images.get("QB_" + name)
    if old:
        bpy.data.images.remove(old)
    img = bpy.data.images.new("QB_" + name, w, h, alpha=True)
    img.pixels.foreach_set(np.ascontiguousarray(rgba, dtype=np.float32).ravel())
    img.filepath_raw = f"{TEX}/{NAME}_{name}.png"
    img.file_format = "PNG"
    img.save()
    img.pack()
    return img


def material(name, color=(128, 128, 128), rough=0.5, metal=0.0, emit=0.06, tex=None,
             alpha_tex=False, coat=0.0, spec=0.35):
    """emit = strength of a soft self-glow in the base colour (keeps the toy look in shadow)"""
    m = bpy.data.materials.new("QB_" + name)
    m.use_nodes = True
    nt = m.node_tree
    b = nt.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = lin(color)
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    b.inputs["Coat Weight"].default_value = coat
    b.inputs["Specular IOR Level"].default_value = spec
    b.inputs["Emission Color"].default_value = lin(color)
    b.inputs["Emission Strength"].default_value = emit
    if tex:
        t = nt.nodes.new("ShaderNodeTexImage")
        t.image = tex
        t.extension = "EXTEND"
        nt.links.new(t.outputs["Color"], b.inputs["Base Color"])
        nt.links.new(t.outputs["Color"], b.inputs["Emission Color"])
        if alpha_tex:
            nt.links.new(t.outputs["Alpha"], b.inputs["Alpha"])
            m.surface_render_method = "BLENDED"
            m.use_transparency_overlap = False
    m.diffuse_color = lin(color)
    return m


def make_object(name, verts, faces, mat, uvs=None, parent=None, origin=None, smooth=True):
    origin = Vector(origin) if origin is not None else Vector((0, 0, 0))
    me = bpy.data.meshes.new("QB_" + name)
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
    if smooth:
        for p in me.polygons:
            p.use_smooth = True
    me.materials.append(mat)
    ob = bpy.data.objects.new(name, me)
    col.objects.link(ob)
    ob.location = origin
    if parent:
        scene.view_layers[0].update()
        ob.parent = parent
        ob.matrix_parent_inverse = parent.matrix_world.inverted()
    return ob


def catmull(pts, n_per=8):
    Q = [Vector(p) for p in pts]
    n = len(Q)
    out = []
    for i in range(n - 1):
        p0, p1, p2, p3 = Q[max(i - 1, 0)], Q[i], Q[i + 1], Q[min(i + 2, n - 1)]
        for j in range(n_per):
            t = j / n_per
            out.append(0.5 * ((2 * p1) + (-p0 + p2) * t + (2 * p0 - 5 * p1 + 4 * p2 - p3) * t * t
                              + (-p0 + 3 * p1 - 3 * p2 + p3) * t ** 3))
    out.append(Q[-1])
    return out


def tube(path, radius, seg=20, squash=1.0):
    """capsule-ended tube. radius(s), s in 0..1"""
    seg = lod(seg)
    if Q < 1 and len(path) > 12:
        path = path[:-1:2] + [path[-1]]
    n = len(path)
    lengths = [0.0]
    for i in range(1, n):
        lengths.append(lengths[-1] + (path[i] - path[i - 1]).length)
    total = lengths[-1]
    frames, side = [], None
    for i in range(n):
        tan = (path[min(i + 1, n - 1)] - path[max(i - 1, 0)]).normalized()
        if side is None:
            side = Vector((1, 0, 0)) if abs(tan.x) < 0.9 else Vector((0, 1, 0))
        side = (side - tan * side.dot(tan)).normalized()
        frames.append((path[i], tan, side, tan.cross(side), lengths[i] / total))
    verts, faces, rings = [], [], []

    def ring(c, a_, b_, r):
        base = len(verts)
        for k in range(seg):
            a = 2 * math.pi * k / seg
            verts.append(c + a_ * (math.cos(a) * r) + b_ * (math.sin(a) * r * squash))
        rings.append(base)

    cap = 5 if Q >= 1 else 3
    c, tan, sd, up, s = frames[0]
    for j in range(cap - 1, 0, -1):
        a = math.pi / 2 * j / cap
        ring(c - tan * (math.sin(a) * radius(0)), sd, up, math.cos(a) * radius(0))
    for c, tan, sd, up, s in frames:
        ring(c, sd, up, radius(s))
    c, tan, sd, up, s = frames[-1]
    for j in range(1, cap):
        a = math.pi / 2 * j / cap
        ring(c + tan * (math.sin(a) * radius(1)), sd, up, math.cos(a) * radius(1))
    for a, b in zip(rings, rings[1:]):
        for k in range(seg):
            faces.append((a + k, a + (k + 1) % seg, b + (k + 1) % seg, b + k))
    i0 = len(verts)
    verts.append(frames[0][0] - frames[0][1] * radius(0))
    verts.append(frames[-1][0] + frames[-1][1] * radius(1))
    for k in range(seg):
        faces.append((i0, rings[0] + (k + 1) % seg, rings[0] + k))
        faces.append((i0 + 1, rings[-1] + k, rings[-1] + (k + 1) % seg))
    return verts, faces


def ellipsoid(center, radii, seg=32, rings=20, axis=None):
    seg, rings = lod(seg, 8), lod(rings, 6)
    c = Vector(center)
    rot = None
    if axis is not None:
        rot = Vector((0, 0, 1)).rotation_difference(Vector(axis).normalized())

    def point(v):
        if rot:
            v.rotate(rot)
        return c + v

    verts, faces = [], []
    for j in range(1, rings):
        lat = -math.pi / 2 + math.pi * j / rings
        for k in range(seg):
            lon = 2 * math.pi * k / seg
            verts.append(point(Vector((radii[0] * math.cos(lat) * math.cos(lon),
                                       radii[1] * math.cos(lat) * math.sin(lon), radii[2] * math.sin(lat)))))
    for j in range(rings - 2):
        for k in range(seg):
            a, b = j * seg + k, j * seg + (k + 1) % seg
            faces.append((a, b, b + seg, a + seg))
    ib = len(verts)
    verts.append(point(Vector((0, 0, -radii[2]))))
    verts.append(point(Vector((0, 0, radii[2]))))
    last = (rings - 2) * seg
    for k in range(seg):
        faces.append((ib, (k + 1) % seg, k))
        faces.append((ib + 1, last + k, last + (k + 1) % seg))
    return verts, faces


def lathe(profile, seg=64, center=(0, 0, 0), sy=1.0, axis=None):
    seg = lod(seg, 12)
    """profile: list of (radius, z), bottom to top. Ends are closed."""
    c = Vector(center)
    rot = Vector((0, 0, 1)).rotation_difference(Vector(axis).normalized()) if axis is not None else None

    def point(x, y, z):
        v = Vector((x, y, z))
        if rot:
            v.rotate(rot)
        return c + v

    verts, faces = [], []
    for r, z in profile:
        for k in range(seg):
            a = 2 * math.pi * k / seg
            verts.append(point(r * math.cos(a), r * math.sin(a) * sy, z))
    for j in range(len(profile) - 1):
        for k in range(seg):
            a, b = j * seg + k, j * seg + (k + 1) % seg
            faces.append((a, b, b + seg, a + seg))
    ib = len(verts)
    verts.append(point(0, 0, profile[0][1]))
    verts.append(point(0, 0, profile[-1][1]))
    last = (len(profile) - 1) * seg
    for k in range(seg):
        faces.append((ib, (k + 1) % seg, k))
        faces.append((ib + 1, last + k, last + (k + 1) % seg))
    return verts, faces


def puffy(zb, zt, rb, rt, n=28, power=2.6, round_=0.16):
    n = lod(n, 10)
    """profile of one inflated ring from zb to zt"""
    mid, h = (zb + zt) / 2, (zt - zb) / 2
    out = []
    for i in range(n + 1):
        t = -math.cos(math.pi * i / n)
        r = rb + (rt - rb) * (t + 1) / 2
        out.append((r - round_ * (1 - max(0.0, 1 - abs(t) ** power) ** (1 / power)), mid + h * t))
    return out


def merge(*parts):
    verts, faces = [], []
    for v, f in parts:
        base = len(verts)
        verts += list(v)
        faces += [tuple(i + base for i in face) for face in f]
    return verts, faces


def part(name, mesh, mat, parent=None, origin=None, **kw):
    return make_object(name, mesh[0], mesh[1], mat, parent=parent, origin=origin, **kw)


# ---------------------------------------------------------------- materials
SKIN = (253, 214, 112)
m_skin = material("Skin", SKIN, rough=0.52, emit=0.07)
m_honey = material("HoneyGold", (250, 176, 32), rough=0.27, coat=0.35, emit=0.05)
m_amber = material("Amber", (219, 128, 18), rough=0.27, coat=0.35, emit=0.05)
m_frame = material("DoorFrame", (246, 168, 34), rough=0.32, coat=0.25)
m_door = material("DoorWood", (122, 66, 28), rough=0.55)
m_door2 = material("DoorWoodDark", (104, 54, 22), rough=0.6)
m_recess = material("DoorRecess", (58, 27, 10), rough=0.8, emit=0.02)
m_foot = material("Foot", (112, 62, 26), rough=0.7)
m_antenna = material("Antenna", (172, 110, 34), rough=0.3, metal=0.35, emit=0.08)
m_gold = material("CrownGold", (255, 193, 38), rough=0.2, metal=0.8, emit=0.22)
m_brow = material("Brow", (126, 70, 28), rough=0.6)
m_lash = material("Lash", (50, 24, 12), rough=0.4)
m_mouth = material("Mouth", (142, 62, 28), rough=0.5)
m_white = material("EyeWhite", (255, 246, 232), rough=0.15, emit=0.2)
m_glint = material("EyeGlint", (255, 255, 255), rough=0.1, emit=1.2)
m_wingedge = material("WingBorder", (206, 230, 248), rough=0.2, coat=0.4, emit=0.12)

root = bpy.data.objects.new(NAME, None)
root.empty_display_type = "PLAIN_AXES"
col.objects.link(root)

# ---------------------------------------------------------------- hive dress
#        name, top py, bottom py, half width at bottom, at top, material
HIVE = [("HiveRing_1", 390, 427, 93, 86, m_amber),
        ("HiveRing_2", 362, 394, 83, 74, m_honey),
        ("HiveRing_3", 335, 366, 74, 61, m_amber),
        ("HiveRing_4", 311, 339, 61, 47, m_honey),
        ("HiveRing_5", 291, 315, 47, 33, m_amber)]
SY = 0.90  # the hive is slightly flatter front to back
hive_root = bpy.data.objects.new("HiveDress", None)
col.objects.link(hive_root)
hive_root.parent = root
for name, top, bot, wb, wt, mat in HIVE:
    part(name, lathe(puffy(Z(bot), Z(top), wb * S, wt * S, round_=(bot - top) * S * 0.36), seg=72, sy=SY),
         mat, parent=hive_root, origin=(0, 0, (Z(top) + Z(bot)) / 2))

# ---------------------------------------------------------------- upper body
TORSO = [("Torso_Waist", 274, 295, 27, 31, m_honey),
         ("Torso_Stripe", 260, 277, 27, 28, m_amber),
         ("Torso_Chest", 240, 263, 27, 28, m_honey),
         ("Torso_Collar", 217, 243, 21, 26, m_amber)]
torso_root = bpy.data.objects.new("Torso", None)
col.objects.link(torso_root)
torso_root.parent = root
for name, top, bot, wb, wt, mat in TORSO:
    part(name, lathe(puffy(Z(bot), Z(top), wb * S, wt * S, round_=0.11), seg=56, sy=0.86),
         mat, parent=torso_root, origin=(0, 0, (Z(top) + Z(bot)) / 2))
neck = part("Neck", lathe(puffy(Z(230), Z(210), 14 * S, 14 * S, round_=0.03), seg=36), m_skin,
            parent=torso_root, origin=(0, 0, Z(224)))

# ---------------------------------------------------------------- head
HC = Vector((0, -2 * S, Z(163)))
HR = (59 * S, 53 * S, 56 * S)


def muzzle(x, z):
    return 0.085 * math.exp(-(x * x / 0.035 + (z - (HC.z - 0.20)) ** 2 / 0.014))


def head_point(d):
    p = HC + Vector((d.x * HR[0], d.y * HR[1], d.z * HR[2]))
    if d.y < 0:
        p.y -= muzzle(p.x, p.z) * min(1.0, -d.y * 2)
    return p


def head_front_y(x, z):
    k = 1 - (x / HR[0]) ** 2 - ((z - HC.z) / HR[2]) ** 2
    dy = -math.sqrt(max(k, 0.0))
    return HC.y + dy * HR[1] - muzzle(x, z) * min(1.0, -dy * 2)


def on_face(x, z, lift=0.0):
    return Vector((x, head_front_y(x, z) - lift, z))


def head_texture():
    w, h = 1024, 512
    U, V = np.meshgrid((np.arange(w) + 0.5) / w, (np.arange(h) + 0.5) / h)
    lon = U * 2 * np.pi - 3 * np.pi / 2
    lat = V * np.pi - np.pi / 2
    dx, dy, dz = np.cos(lat) * np.cos(lon), np.cos(lat) * np.sin(lon), np.sin(lat)
    px, pz = dx * HR[0], dz * HR[2]
    top, bot = np.array((255, 220, 122)), np.array((250, 200, 98))
    base = bot + (top - bot) * np.clip(dz * 0.7 + 0.5, 0, 1)[..., None]
    front = np.clip(-dy * 2.2, 0, 1)
    for side in (-1, 1):
        d = np.sqrt(((px - side * 0.56) / 0.175) ** 2 + ((pz + 0.335) / 0.125) ** 2)
        a = (np.clip((1.3 - d) / 0.65, 0, 1) * front * 0.78)[..., None]
        base = base * (1 - a) + np.array((255, 134, 104)) * a
    rng = np.random.default_rng(5)
    grain = rng.random((h // 2, w // 2)).repeat(2, 0).repeat(2, 1)
    base += ((grain - 0.5) * 5)[..., None]
    rgba = np.ones((h, w, 4))
    rgba[..., :3] = np.clip(base / 255, 0, 1)
    return save_image("head", rgba)


def head_mesh(seg=72, rings=52):
    seg, rings = lod(seg), lod(rings)
    verts, faces, uvs = [], [], []
    for j in range(rings + 1):
        lat = -math.pi / 2 + math.pi * j / rings
        for k in range(seg + 1):
            lon = 2 * math.pi * k / seg - 3 * math.pi / 2
            verts.append(head_point(Vector((math.cos(lat) * math.cos(lon), math.cos(lat) * math.sin(lon),
                                            math.sin(lat)))))
    n = seg + 1
    for j in range(rings):
        for k in range(seg):
            a = j * n + k
            faces.append((a, a + 1, a + n + 1, a + n))
            uvs.append([(k / seg, j / rings), ((k + 1) / seg, j / rings),
                        ((k + 1) / seg, (j + 1) / rings), (k / seg, (j + 1) / rings)])
    return verts, faces, uvs


head_tex = head_texture()
m_head = material("HeadSkin", SKIN, rough=0.5, tex=head_tex, emit=0.07)
v, f, uv = head_mesh()
head = make_object("Head", v, f, m_head, uvs=uv, parent=neck, origin=(0, 0, Z(218)))
bm = bmesh.new()
bm.from_mesh(head.data)
bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
bm.to_mesh(head.data)
bm.free()


# ---------------------------------------------------------------- face
def dome_patch(cx, cz, rx, rz, lift, rings=10, seg=48):
    """a disc hugging the face; lift(x, z, rho) = how far it stands off the skin"""
    rings, seg = lod(rings, 3), lod(seg, 12)
    verts, faces, uvs = [], [], []

    def add(rho, a):
        x, z = cx + rx * rho * math.cos(a), cz + rz * rho * math.sin(a)
        verts.append(on_face(x, z, lift(x, z, rho)))
        return (0.5 + 0.5 * rho * math.cos(a), 0.5 + 0.5 * rho * math.sin(a))

    cuv = add(0.0, 0.0)
    uvl = [[add(j / rings, 2 * math.pi * k / seg) for k in range(seg)] for j in range(1, rings + 1)]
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
    c = np.zeros((n, n, 3)) + np.array((66, 30, 12))
    d = np.sqrt((Xg / 0.74) ** 2 + ((Yg + 0.50) / 0.44) ** 2)
    a = (np.clip(1.2 - d, 0, 1) ** 1.2)[..., None]
    c = c * (1 - a) + np.array((190, 104, 36)) * a
    p = np.clip((0.56 - np.sqrt(Xg ** 2 + (Yg - 0.07) ** 2)) * 9, 0, 1)[..., None]
    c = c * (1 - p) + np.array((24, 9, 4)) * p
    rim = np.clip((r - 0.84) * 8, 0, 1)[..., None]
    c = c * (1 - rim) + np.array((40, 17, 6)) * rim
    rgba = np.ones((n, n, 4))
    rgba[..., :3] = c / 255
    return save_image("eye", rgba)


eye_tex = iris_texture()
m_eye = material("EyeGloss", (60, 28, 10), rough=0.2, tex=eye_tex, emit=0.3, spec=0.0)
EZ = HC.z - 0.09
ERX, ERZ = 0.225, 0.272
for side, tag in ((1, "L"), (-1, "R")):
    cx = side * 0.375

    def white_lift(x, z, rho, cx=cx):
        return 0.004 + 0.034 * math.sqrt(max(0.0, 1 - ((x - cx) / ERX) ** 2 - ((z - EZ) / ERZ) ** 2))

    v, f, _ = dome_patch(cx, EZ, ERX, ERZ, white_lift)
    make_object(f"EyeWhite_{tag}", v, f, m_white, parent=head, origin=on_face(cx, EZ))
    ix, iz, irx, irz = cx - side * 0.018, EZ - 0.008, 0.196, 0.248

    def iris_lift(x, z, rho, wl=white_lift):
        return wl(x, z, rho) + 0.007 + 0.022 * math.sqrt(max(0.0, 1 - rho * rho))

    v, f, uv = dome_patch(ix, iz, irx, irz, iris_lift)
    iris = make_object(f"Eye_{tag}", v, f, m_eye, uvs=uv, parent=head, origin=on_face(ix, iz))
    glints = []
    for gx, gz, gr, grz in ((-0.055, 0.082, 0.052, 0.060), (0.062, -0.075, 0.025, 0.025)):
        def glint_lift(x, z, rho, wl=white_lift, ix=ix, iz=iz, irx=irx, irz=irz):
            ri = ((x - ix) / irx) ** 2 + ((z - iz) / irz) ** 2
            return wl(x, z, rho) + 0.012 + 0.022 * math.sqrt(max(0.0, 1 - ri))

        v, f, _ = dome_patch(ix + gx, iz + gz, gr, grz, glint_lift, rings=4, seg=24)
        glints.append((v, f))
    part(f"EyeHighlights_{tag}", merge(*glints), m_glint, parent=iris)

    # upper lid line with three lashes on the outer corner
    def rim_pt(deg, k=1.02, lift=0.026):
        a = math.radians(deg)
        return on_face(cx + side * ERX * k * math.cos(a), EZ + ERZ * k * math.sin(a), lift)

    lid = [rim_pt(d) for d in range(16, 141, 4)]
    pieces = [tube(lid, lambda s: 0.009 + 0.017 * math.sin(math.pi * (0.15 + 0.7 * (1 - s))), seg=10)]
    for deg, length in ((24, 0.10), (41, 0.11), (58, 0.095)):
        a = math.radians(deg)
        base = rim_pt(deg, 1.0, 0.03)
        out = Vector((side * math.cos(a), 0, math.sin(a)))
        mid = base + out * length * 0.6 + Vector((0, -0.035, 0))
        tip = base + out * length + Vector((side * 0.012, -0.03, 0.04))
        pieces.append(tube(catmull([base, mid, tip], 6), lambda s: 0.017 * (1 - s) + 0.003, seg=8))
    part(f"Eyelashes_{tag}", merge(*pieces), m_lash, parent=head, origin=rim_pt(90))

    brow = [on_face(side * (0.235 + 0.27 * t), HC.z + 0.305 + 0.075 * math.sin(math.pi * (0.12 + 0.76 * t)), 0.008)
            for t in (i / 16 for i in range(17))]
    part(f"Eyebrow_{tag}", tube(brow, lambda s: 0.012 + 0.010 * math.sin(math.pi * s), seg=10), m_brow,
         parent=head, origin=brow[8])

mouth = [on_face(0.15 * t, HC.z - 0.375 - 0.07 * (1 - t * t), 0.008) for t in (i / 12 - 1 for i in range(25))]
part("Mouth", tube(mouth, lambda s: 0.009 + 0.011 * math.sin(math.pi * s), seg=10), m_mouth,
     parent=head, origin=mouth[12])

# ---------------------------------------------------------------- antennae
for side, tag in ((1, "L"), (-1, "R")):
    bx = side * 34 * S
    base = Vector((bx, HC.y, HC.z + HR[2] * math.sqrt(1 - (bx / HR[0]) ** 2) - 0.03))
    ctrl = [base, P(150 + side * 41, 4, 94), P(150 + side * 49, 5, 81), P(150 + side * 58, 6, 80),
            P(150 + side * 63, 6, 87)]
    path = catmull(ctrl, 14)
    stalk = tube(path, lambda s: 0.060 - 0.024 * s, seg=16)
    socket = ellipsoid(base + Vector((0, 0, 0.02)), (0.085, 0.085, 0.055), seg=24, rings=12)
    ant = part(f"Antenna_{tag}", merge(stalk, socket), m_antenna, parent=head, origin=base)
    part(f"AntennaTip_{tag}", ellipsoid(path[-1], (8.2 * S,) * 3, seg=28, rings=18), m_gold,
         parent=ant, origin=path[-1])

# ---------------------------------------------------------------- crown
CC = Vector((0, HC.y + 0.02, Z(111)))  # centre of the base band
CR = 22 * S


def crown_shell():
    """five-point shell with thickness"""
    seg, rows = (120, 6) if Q >= 1 else (48, 3)
    verts, faces = [], []

    def top(a):
        u = ((a + math.pi / 2) / (2 * math.pi / 4)) % 1.0  # 0 at each peak (one faces front)
        d = min(u, 1 - u) * 2
        return 0.18 + 0.30 * (1 - d) ** 1.3

    for inner in (False, True):
        for j in range(rows + 1):
            for k in range(seg):
                a = 2 * math.pi * k / seg
                t = j / rows
                z = -0.02 + (top(a) + 0.02) * t
                r = CR * (1 + 0.22 * t * z / 0.48) - (0.055 if inner else 0.0)
                verts.append(CC + Vector((r * math.cos(a), r * math.sin(a), z)))
    stride = (rows + 1) * seg
    for off in (0, stride):
        for j in range(rows):
            for k in range(seg):
                a, b = off + j * seg + k, off + j * seg + (k + 1) % seg
                faces.append((a, b, b + seg, a + seg))
    for k in range(seg):
        n = (k + 1) % seg
        faces.append((rows * seg + k, rows * seg + n, stride + rows * seg + n, stride + rows * seg + k))
        faces.append((k, stride + k, stride + n, n))
    return verts, faces


def torus(center, R, r, seg=96):
    seg = lod(seg, 24)
    c = Vector(center)
    verts, faces = [], []
    m = lod(16, 6)
    for i in range(seg):
        a = 2 * math.pi * i / seg
        for j in range(m):
            b = 2 * math.pi * j / m
            rr = R + r * math.cos(b)
            verts.append(c + Vector((rr * math.cos(a), rr * math.sin(a), r * math.sin(b))))
    for i in range(seg):
        for j in range(m):
            a, b = i * m + j, i * m + (j + 1) % m
            c2, d = ((i + 1) % seg) * m + (j + 1) % m, ((i + 1) % seg) * m + j
            faces.append((a, d, c2, b))
    return verts, faces


crown = part("Crown", crown_shell(), m_gold, parent=head, origin=CC, smooth=False)
if Q >= 1:
    bev = crown.modifiers.new("Bevel", "BEVEL")
    bev.width, bev.segments, bev.limit_method, bev.angle_limit = 0.012, 2, "ANGLE", math.radians(40)
for p in crown.data.polygons:
    p.use_smooth = True
crown.data.set_sharp_from_angle(angle=math.radians(50))
part("CrownBand", merge(torus(CC + Vector((0, 0, 0.015)), CR + 0.005, 0.048),
                        torus(CC + Vector((0, 0, 0.11)), CR + 0.005, 0.016)), m_gold, parent=crown, origin=CC)
balls = []
for i in range(4):
    a = -math.pi / 2 + i * 2 * math.pi / 4
    rr = CR * 1.21 - 0.027
    balls.append(ellipsoid(CC + Vector((rr * math.cos(a), rr * math.sin(a), 0.515)), (0.088,) * 3, seg=24, rings=16))
part("CrownBalls", merge(*balls), m_gold, parent=crown, origin=CC)


# ---------------------------------------------------------------- hive door
def surf(z):
    """front depth (positive = forward) of the hive at height z, ignoring the grooves"""
    for name, top, bot, wb, wt, mat in HIVE:
        if Z(bot) <= z <= Z(top):
            t = (z - Z(bot)) / (Z(top) - Z(bot))
            return (wb + (wt - wb) * t) * S * SY
    return HIVE[0][3] * S * SY


DW, DB, DT = 24 * S, Z(408), Z(357)
SPRING = DT - DW
# the hive bulges are widest at each ring's middle: the door leans along the line through them
MID1, MID3 = (Z(HIVE[0][1]) + Z(HIVE[0][2])) / 2, (Z(HIVE[2][1]) + Z(HIVE[2][2])) / 2
SLOPE = (surf(MID1) - surf(MID3)) / (MID3 - MID1)
DY = -(surf(MID1) + SLOPE * (MID1 - DB) + 0.035)  # door face at its foot


def arch(w, b, spring, n=24):
    pts = [(w, b), (w, spring)]
    pts += [(w * math.cos(math.pi * i / n), spring + w * math.sin(math.pi * i / n)) for i in range(1, n)]
    return pts + [(-w, spring), (-w, b)]


def slab(poly, y0, y1):
    """extrude an (x, z) polygon from depth y0 (front) to y1"""
    n = len(poly)
    verts = [Vector((x, y0, z)) for x, z in poly] + [Vector((x, y1, z)) for x, z in poly]
    faces = [tuple(range(n)), tuple(range(2 * n - 1, n - 1, -1))]
    faces += [(i, i + n, (i + 1) % n + n, (i + 1) % n) for i in range(n)]
    return verts, faces


door = part("DoorRecess", slab(arch(DW, DB, SPRING), DY, DY + 0.5), m_recess, parent=hive_root,
            origin=(0, DY, DB), smooth=False)


def plank_top(x):
    return SPRING + math.sqrt(max(0.0, (DW * 0.93) ** 2 - x * x))


pw = DW * 0.93 * 2 / 4
for i in range(4):
    x0, x1 = -DW * 0.93 + i * pw + 0.008, -DW * 0.93 + (i + 1) * pw - 0.008
    poly = [(x0, DB + 0.02), (x1, DB + 0.02)] + [(x, plank_top(x)) for x in (x1 + (x0 - x1) * j / 8 for j in range(9))]
    o = part(f"DoorPlank_{i + 1}", slab(poly, DY - 0.045, DY + 0.02), m_door if i % 2 == 0 else m_door2,
             parent=door, origin=((x0 + x1) / 2, DY, DB), smooth=False)
    if Q >= 1:
        b = o.modifiers.new("Bevel", "BEVEL")
        b.width, b.segments = 0.012, 2
part("DoorKnob", ellipsoid((-DW * 0.52, DY - 0.07, Z(384)), (0.05, 0.05, 0.05), seg=20, rings=14), m_gold,
     parent=door)
frame_path = [Vector((DW + 0.05, DY - 0.03, DB + (SPRING - DB) * i / 8)) for i in range(8)]
frame_path += [Vector(((DW + 0.05) * math.cos(math.pi * i / 32), DY - 0.03,
                       SPRING + (DW + 0.05) * math.sin(math.pi * i / 32))) for i in range(33)]
frame_path += [Vector((-DW - 0.05, DY - 0.03, SPRING + (DB - SPRING) * i / 8)) for i in range(1, 9)]
part("DoorFrame", tube(frame_path, lambda s: 0.095, seg=20), m_frame, parent=door)
# porch roof of the arch: ties the frame back into the hive
hood = []
for i in range(33):
    a = math.pi * i / 32
    hood.append(Vector(((DW + 0.07) * math.cos(a), DY + 0.17, SPRING + (DW + 0.07) * math.sin(a))))
part("DoorHood", tube(hood, lambda s: 0.115, seg=20), m_frame, parent=door)
part("DoorSill", tube([Vector((-DW - 0.02, DY - 0.03, DB - 0.02)), Vector((DW + 0.02, DY - 0.03, DB - 0.02))],
                      lambda s: 0.055, seg=14), m_door2, parent=door)

# lay the whole entrance back so it follows the taper of the hive
for o in [door] + list(door.children):
    for v in o.data.vertices:
        v.co.y += (v.co.z + o.location.z - DB) * SLOPE

# ---------------------------------------------------------------- feet
for side, tag in ((1, "L"), (-1, "R")):
    fc = Vector((side * 21 * S, -0.22, 0.145))
    shoe = ellipsoid(fc, (15 * S, 0.36, 0.145), seg=32, rings=20)
    ankle = tube([Vector((side * 20 * S, -0.02, 0.18)), Vector((side * 19 * S, 0.0, Z(420)))],
                 lambda s: 0.125, seg=18)
    part(f"Foot_{tag}", merge(shoe, ankle), m_foot, parent=root, origin=(side * 19 * S, 0, Z(424)))


# ---------------------------------------------------------------- honey dipper
def wood_texture():
    w, h = 256, 512
    U, V = np.meshgrid((np.arange(w) + 0.5) / w, (np.arange(h) + 0.5) / h)
    rng = np.random.default_rng(11)
    grain = np.zeros_like(U)
    for freq, amp in ((3, 0.5), (7, 0.3), (17, 0.2)):
        ph = rng.random() * 6.3
        grain += amp * np.sin(2 * np.pi * freq * U + ph + 1.6 * np.sin(2 * np.pi * (V * 1.5 + freq * 0.13)))
    t = np.clip(grain * 0.55 + 0.5, 0, 1)[..., None]
    c = np.array((196, 126, 56)) * (1 - t) + np.array((232, 170, 90)) * t
    c += ((rng.random(U.shape) - 0.5) * 12)[..., None]
    rgba = np.ones((h, w, 4))
    rgba[..., :3] = np.clip(c / 255, 0, 1)
    return save_image("wood", rgba)


wood_tex = wood_texture()
m_wood = material("Wood", (214, 148, 72), rough=0.42, tex=wood_tex, emit=0.05, coat=0.15)

D_HEAD = P(79, 74, 243)
D_END = P(163, 56, 326)
D_AX = (D_HEAD - D_END).normalized()


def cyl_uv(ob):
    me = ob.data
    layer = me.uv_layers.new(name="UVMap")
    q = D_AX.rotation_difference(Vector((0, 0, 1)))
    for poly in me.polygons:
        pts = []
        for li in poly.loop_indices:
            co = me.vertices[me.loops[li].vertex_index].co.copy()
            co.rotate(q)
            pts.append((math.atan2(co.y, co.x) / (2 * math.pi) + 0.5, co.z * 0.45 + 0.25, li))
        us = [p[0] for p in pts]
        wrap = max(us) - min(us) > 0.5
        for u, v_, li in pts:
            layer.data[li].uv = (u + 1 if wrap and u < 0.5 else u, v_)


handle_path = [D_END.lerp(D_HEAD, i / 20) for i in range(21)]
dipper = part("DipperHandle", tube(handle_path, lambda s: 5.0 * S, seg=24), m_wood, parent=torso_root, origin=D_END)
cyl_uv(dipper)
knob = part("DipperKnob", ellipsoid(D_END - D_AX * 0.06, (8.2 * S,) * 3, seg=28, rings=18, axis=D_AX), m_wood,
            parent=dipper, origin=D_END)
cyl_uv(knob)

LEN = 47 * S
DN = 160 if Q >= 1 else 50
prof = []
for i in range(DN + 1):
    t = i / DN
    env = 0.29 * (1 - 0.34 * abs(2 * t - 1) ** 2.4)
    ridge = abs(math.sin(math.pi * t * 5)) ** 0.35  # five rounded discs
    r = env * (0.66 + 0.34 * ridge)
    r *= min(1.0, math.sqrt(t / 0.03 + 0.15), math.sqrt((1 - t) / 0.03 + 0.15))
    prof.append((r, (t - 0.5) * LEN))
tip = part("DipperHead", lathe(prof, seg=48, center=D_HEAD, axis=D_AX), m_wood, parent=dipper, origin=D_HEAD)
cyl_uv(tip)


# ---------------------------------------------------------------- arms and hands
def hand(tag, grip, wrist, parent, turn):
    """palm plus four fingers and a thumb wrapped round the dipper handle at `grip`"""
    w = Vector(wrist)
    radial = (w - grip) - D_AX * (w - grip).dot(D_AX)
    a = radial.normalized()
    b = D_AX.cross(a).normalized() * turn
    R = 5.0 * S + 0.034
    pieces = [ellipsoid(grip + a * (R + 0.035), (0.105, 0.075, 0.125), seg=24, rings=16, axis=D_AX)]
    for i in range(4):
        off = (i - 1.5) * 0.068
        path = [grip + D_AX * off + (a * math.cos(t) + b * math.sin(t)) * R
                for t in (math.radians(20 + 235 * j / 14) for j in range(15))]
        pieces.append(tube(path, lambda s: 0.037 - 0.005 * s, seg=12))
    th = [grip + D_AX * (0.15 - 0.05 * j / 8) + (a * math.cos(t) - b * math.sin(t)) * (R + 0.01)
          for j, t in ((j, math.radians(30 + 140 * j / 8)) for j in range(9))]
    pieces.append(tube(th, lambda s: 0.044 - 0.008 * s, seg=12))
    pieces.append(tube([w, grip + a * (R + 0.05)], lambda s: 0.085 - 0.01 * s, seg=16))
    part(f"Hand_{tag}", merge(*pieces), m_skin, parent=parent, origin=w)


#      tag, side, elbow, wrist, handle position of the grip (0 = knob, 1 = head), finger turn
for tag, side, elbow, wrist, along, turn in (
        ("R", -1, P(108, 26, 272), P(106, 57, 268), 0.60, 1),
        ("L", 1, P(183, 30, 290), P(152, 62, 303), 0.27, -1)):
    shoulder = P(150 + side * 22, 3, 248)
    ball = ellipsoid(shoulder, (0.155,) * 3, seg=24, rings=16)
    upper = part(f"UpperArm_{tag}", merge(tube(catmull([shoulder, shoulder.lerp(elbow, 0.5), elbow], 8),
                                              lambda s: 0.150 - 0.030 * s, seg=20), ball),
                 m_skin, parent=torso_root, origin=shoulder)
    fore = part(f"Forearm_{tag}", merge(tube(catmull([elbow, elbow.lerp(wrist, 0.5), wrist], 8),
                                             lambda s: 0.125 - 0.032 * s, seg=20),
                                        ellipsoid(elbow, (0.128,) * 3, seg=24, rings=16)),
                m_skin, parent=upper, origin=elbow)
    hand(tag, D_END.lerp(D_HEAD, along), wrist, fore, turn)

exec(open(ROOT + "/work/wings.py", encoding="utf-8").read())

tris = {o.name: sum(len(p.vertices) - 2 for p in o.data.polygons) for o in col.objects if o.type == "MESH"}
result = {"objects": len(tris), "total_tris": sum(tris.values()), "max_part": max(tris.items(), key=lambda kv: kv[1])}
