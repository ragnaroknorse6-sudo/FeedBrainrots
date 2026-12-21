# Builds the GILL-O-WATT from the Hunyuan3D shape and the sheet's left view.
# blender -b -P build.py
# Modelled with the barrel toward -X, then turned so it faces -Y.
# 1 unit = 1 stud. All 2D points are pixels of the raw mesh's side render.
import bpy, bmesh, math, os
import numpy as np
from mathutils import Vector, Matrix
from mathutils.bvhtree import BVHTree

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NAME = "GillOWatt"
LENGTH = 3.2  # studs, barrel tip to tail
TRIS = 16000

bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene

bpy.ops.import_scene.gltf(filepath=f"{ROOT}/{NAME}_raw.glb")
ob = next(o for o in scene.objects if o.type == "MESH")
bpy.context.view_layer.objects.active = ob
ob.select_set(True)
ob.parent = None
ob.data.transform(ob.matrix_world)
ob.matrix_world = Matrix.Identity(4)
for o in list(scene.objects):
    if o != ob:
        bpy.data.objects.remove(o)


def W(px, py):
    """side-render pixel -> (x, z) of the raw mesh"""
    return (-1 + (px - 46) / 606 * 1.976, 0.752 - (py - 115) / 468 * 1.525)


def PX(r):
    return r / 606 * 1.976


def active(o):
    bpy.ops.object.select_all(action="DESELECT")
    o.select_set(True)
    bpy.context.view_layer.objects.active = o


def apply_mod(o, m):
    active(o)
    bpy.ops.object.modifier_apply(modifier=m.name)


def link(name, bm, mat, smooth=True):
    me = bpy.data.meshes.new(name)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = smooth
    me.materials.append(mat)
    o = bpy.data.objects.new(name, me)
    scene.collection.objects.link(o)
    return o


def prism(name, pts, y0, y1, mat, bevel=0.0):
    bm = bmesh.new()
    lo = [bm.verts.new((*[W(*p)[0]], y0, W(*p)[1])) for p in pts]
    hi = [bm.verts.new((W(*p)[0], y1, W(*p)[1])) for p in pts]
    n = len(pts)
    bm.faces.new(lo)
    bm.faces.new(hi[::-1])
    for i in range(n):
        bm.faces.new((lo[i], lo[(i + 1) % n], hi[(i + 1) % n], hi[i]))
    o = link(name, bm, mat, smooth=False)
    if bevel:
        m = o.modifiers.new("b", "BEVEL")
        m.width, m.segments = bevel, 3
        apply_mod(o, m)
        for p in o.data.polygons:
            p.use_smooth = True
    return o


def lin(c):
    def f(v):
        v /= 255
        return v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4
    return (f(c[0]), f(c[1]), f(c[2]), 1.0)


def material(name, color, rough=0.35, emit=0.0, alpha=1.0, tex=None):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = lin(color)
    b.inputs["Roughness"].default_value = rough
    if emit:
        b.inputs["Emission Color"].default_value = lin(color)
        b.inputs["Emission Strength"].default_value = emit
    if alpha < 1:
        b.inputs["Alpha"].default_value = alpha
        m.surface_render_method = "BLENDED"
    if tex:
        t = m.node_tree.nodes.new("ShaderNodeTexImage")
        t.image, t.extension = tex, "EXTEND"
        m.node_tree.links.new(t.outputs["Color"], b.inputs["Base Color"])
        b.inputs["Emission Strength"].default_value = 0.12
        m.node_tree.links.new(t.outputs["Color"], b.inputs["Emission Color"])
    m.diffuse_color = (*lin(color)[:3], alpha)
    return m


# ------------------------------------------------------------ clean the shape
def boolean_cut(cutter):
    m = ob.modifiers.new("cut", "BOOLEAN")
    m.operation, m.object, m.solver = "DIFFERENCE", cutter, "EXACT"
    apply_mod(ob, m)
    bpy.data.objects.remove(cutter)


barrel_z = W(0, 318)[1]
front = [v.co for v in ob.data.vertices if v.co.x < -0.9]
barrel_y = (min(v.y for v in front) + max(v.y for v in front)) / 2

dummy = material("cut", (80, 20, 40))
# the generated barrel is replaced by separate meshes
bm = bmesh.new()
bmesh.ops.create_cone(bm, cap_ends=True, segments=48, radius1=0.172, radius2=0.172, depth=0.6)
bmesh.ops.transform(bm, verts=bm.verts, matrix=Matrix.Translation((-0.985, barrel_y, barrel_z))
                    @ Matrix.Rotation(math.pi / 2, 4, "Y"))
boolean_cut(link("c1", bm, dummy))
# the trigger hole came out filled
HOLE = [(317, 388), (345, 369), (398, 372), (430, 396), (424, 438), (394, 462), (346, 461), (320, 432)]
boolean_cut(prism("c2", HOLE, -1, 1, dummy))

tris = sum(len(p.vertices) - 2 for p in ob.data.polygons)
m = ob.modifiers.new("d", "DECIMATE")
m.ratio = TRIS / tris
apply_mod(ob, m)
bm = bmesh.new()
bm.from_mesh(ob.data)
bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
bm.to_mesh(ob.data)
bm.free()

# ------------------------------------------------------------ paint from the sheet
src = bpy.data.images.load(f"{ROOT}/side.png")
IW, IH = src.size
px = np.empty(IW * IH * 4, np.float32)
src.pixels.foreach_get(px)
rgb = px.reshape(IH, IW, 4)[::-1, :, :3].copy()  # row 0 = top
known = (rgb.max(2) > 0.36) & ((rgb.max(2) - rgb.min(2) > 0.12) | (rgb.max(2) > 0.6))
for _ in range(3):  # drop the soft glow at the outline
    known = known & np.roll(known, 1, 0) & np.roll(known, -1, 0) & np.roll(known, 1, 1) & np.roll(known, -1, 1)
# the eyes are separate meshes, so their art must not smear onto the face
yy, xx = np.mgrid[0:IH, 0:IW]
for cx, cy, rx, ry in ((362, 290, 68, 72), (266, 248, 26, 42)):
    known &= ((xx - cx) / rx) ** 2 + ((yy - cy) / ry) ** 2 > 1
for _ in range(120):  # bleed colour outward so edges never sample the background
    if known.all():
        break
    acc = np.zeros_like(rgb)
    cnt = np.zeros(known.shape, np.float32)
    for dy, dx in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        k = np.roll(known, (dy, dx), (0, 1))
        acc += np.roll(rgb, (dy, dx), (0, 1)) * k[..., None]
        cnt += k
    new = ~known & (cnt > 0)
    rgb[new] = acc[new] / cnt[new][:, None]
    known |= new
out = np.ones((IH, IW, 4), np.float32)
out[..., :3] = rgb[::-1]
tex = bpy.data.images.new(NAME + "_Color", IW, IH)
tex.pixels.foreach_set(out.ravel())
tex.filepath_raw, tex.file_format = f"{ROOT}/{NAME}_Color.png", "PNG"
tex.save()

# Thin-plate warp: the same landmarks on the mesh render and on the artwork.
MARKS = [
    ((188, 228), (362, 290)), ((211, 134), (388, 78)), ((606, 158), (1222, 105)),
    ((140, 320), (270, 460)), ((480, 578), (975, 1035)), ((575, 535), (1130, 935)),
    ((425, 245), (860, 320)), ((298, 484), (560, 825)), ((372, 415), (705, 650)),
    ((320, 292), (665, 400)), ((380, 120), (715, 18)), ((145, 380), (240, 575)),
    ((450, 440), (835, 715)), ((540, 290), (1045, 385)), ((250, 180), (445, 160)),
    ((515, 350), (975, 560)),
]
P = np.array([W(*a) for a, _ in MARKS])
Q = np.array([b for _, b in MARKS], float)


def U(r):
    return np.where(r > 0, r * r * np.log(r + 1e-12), 0)


n = len(P)
A = np.zeros((n + 3, n + 3))
A[:n, :n] = U(np.linalg.norm(P[:, None] - P[None], axis=2)) + np.eye(n) * 0.01
A[:n, n:] = np.c_[np.ones(n), P]
A[n:, :n] = A[:n, n:].T
coef = np.linalg.solve(A, np.r_[Q, np.zeros((3, 2))])


def paint_uv(o):
    me = o.data
    pts = np.array([(me.vertices[l.vertex_index].co.x, me.vertices[l.vertex_index].co.z) for l in me.loops])
    k = U(np.linalg.norm(pts[:, None] - P[None], axis=2))
    img = np.c_[k, np.ones(len(pts)), pts] @ coef
    uv = me.uv_layers.active or me.uv_layers.new(name="UVMap")
    flat = np.c_[img[:, 0] / IW, 1 - img[:, 1] / IH].astype(np.float32)
    uv.data.foreach_set("uv", flat.ravel())


skin = material("Skin", (255, 255, 255), tex=tex)
ob.data.materials.clear()
ob.data.materials.append(skin)
for p in ob.data.polygons:
    p.material_index = 0
    p.use_smooth = True
paint_uv(ob)

# ------------------------------------------------------------ split into parts
tree = BVHTree.FromPolygons([v.co.copy() for v in ob.data.vertices], [list(p.vertices) for p in ob.data.polygons])


def surface(px_, py_, side):
    """y of the outermost surface at a side-render pixel; side is -1 or 1"""
    x, z = W(px_, py_)
    hit = tree.ray_cast(Vector((x, side * 2, z)), Vector((0, -side, 0)))
    return hit[0].y if hit[0] else side * 0.2


def inside(pt, poly):
    x, z = pt
    c = False
    pts = [W(*p) for p in poly]
    for i in range(len(pts)):
        (x1, z1), (x2, z2) = pts[i], pts[i - 1]
        if (z1 > z) != (z2 > z) and x < (x2 - x1) * (z - z1) / (z2 - z1) + x1:
            c = not c
    return c


def ellipse(cx, cy, rx, ry, n=20):
    return [(cx + rx * math.cos(2 * math.pi * i / n), cy + ry * math.sin(2 * math.pi * i / n)) for i in range(n)]


REGIONS = {
    "SideOrgan": ellipse(425, 242, 74, 46),
    "Tail": [(524, 205), (560, 120), (660, 120), (660, 300), (560, 320), (530, 290)],
    "Appendages": [(250, 395), (300, 376), (320, 432), (346, 461), (394, 462), (440, 420), (465, 450),
                   (430, 480), (330, 500), (270, 495)],
    "DorsalPlates": [(232, 190), (250, 120), (400, 100), (520, 140), (590, 182), (548, 222), (505, 196),
                     (420, 196), (345, 205), (305, 252), (255, 248)],
}


def split(name, poly):
    active(ob)
    bpy.ops.object.mode_set(mode="EDIT")
    bm = bmesh.from_edit_mesh(ob.data)
    for f in bm.faces:
        f.select = False
    for e in bm.edges:
        e.select = False
    for v in bm.verts:
        v.select = False
    hit = 0
    for f in bm.faces:
        c = f.calc_center_median()
        ok = inside((c.x, c.z), poly)
        if ok and name == "SideOrgan":
            ok = abs(f.normal.y) > 0.45 and abs(c.y) > 0.12
        if ok:
            f.select_set(True)
            hit += 1
    bmesh.update_edit_mesh(ob.data)
    before = set(scene.objects)
    if hit:
        bpy.ops.mesh.separate(type="SELECTED")
    bpy.ops.object.mode_set(mode="OBJECT")
    for o in set(scene.objects) - before:
        o.name = o.data.name = name


for name, poly in REGIONS.items():
    split(name, poly)
ob.name = ob.data.name = "Body"

# glass shell over the organ
organ = scene.objects["SideOrgan"]
shell = organ.copy()
shell.data = organ.data.copy()
scene.collection.objects.link(shell)
shell.name = shell.data.name = "OrganShell"
shell.data.materials.clear()
shell.data.materials.append(material("Glass", (150, 255, 170), rough=0.05, alpha=0.18))
for v in shell.data.vertices:
    v.co += v.normal * 0.014

# ------------------------------------------------------------ new parts
glow = material("Glow", (110, 255, 120), emit=2.2)
core = material("Core", (210, 255, 190), emit=4.0)
dark = material("Nozzle", (52, 120, 100), rough=0.3)
barrel_mat = material("Barrel", (55, 215, 95), rough=0.15, emit=0.7)
white = material("EyeWhite", (245, 240, 205), rough=0.15, emit=0.1)
black = material("Pupil", (12, 10, 18), rough=0.1)
glint = material("Glint", (255, 255, 255), emit=1.5)
orange = material("Trigger", (235, 105, 45), rough=0.35)
ivory = material("Tooth", (240, 228, 188), rough=0.3, emit=0.08)


def tube(name, x0, x1, r, mat, hole=0.0, seg=28, bevel=0.012):
    bm = bmesh.new()
    rings = [(x0, hole), (x0, r), (x1, r), (x1, hole)] if hole else [(x0, r), (x1, r)]
    loops = []
    for x, rad in rings:
        loops.append([bm.verts.new((x, barrel_y + rad * math.cos(a), barrel_z + rad * math.sin(a)))
                      for a in (2 * math.pi * i / seg for i in range(seg))])
    pairs = list(zip(loops, loops[1:] + loops[:1])) if hole else [(loops[0], loops[1])]
    for a, b in pairs:
        for i in range(seg):
            bm.faces.new((a[i], a[(i + 1) % seg], b[(i + 1) % seg], b[i]))
    if not hole:
        bm.faces.new(loops[0])
        bm.faces.new(loops[1])
    o = link(name, bm, mat)
    if bevel:
        m = o.modifiers.new("b", "BEVEL")
        m.width, m.segments, m.limit_method = bevel, 2, "ANGLE"
        apply_mod(o, m)
    return o


def torus(name, x, major, minor, mat):
    bpy.ops.mesh.primitive_torus_add(major_radius=major, minor_radius=minor, major_segments=32,
                                     minor_segments=10, location=(x, barrel_y, barrel_z),
                                     rotation=(0, math.pi / 2, 0))
    o = bpy.context.object
    o.name = o.data.name = name
    o.data.materials.append(mat)
    bpy.ops.object.shade_smooth()
    return o


def ball(name, center, r, mat, scale=(1, 1, 1), sub=3, aim=None):
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=sub, radius=r)
    rot = Vector(aim).to_track_quat("Z", "Y").to_matrix().to_4x4() if aim else Matrix()
    bmesh.ops.transform(bm, verts=bm.verts,
                        matrix=Matrix.Translation(center) @ rot @ Matrix.Diagonal((*scale, 1)))
    return link(name, bm, mat)


tube("Barrel", -0.985, -0.6, 0.085, barrel_mat)
tube("Collar", -0.71, -0.63, 0.14, dark, hole=0.07)
tube("Nozzle", -1.02, -0.93, 0.115, dark, hole=0.062)
ball("GlowCore", (-0.985, barrel_y, barrel_z), 0.062, core, scale=(0.45, 1, 1))
torus("EnergyRing1", -0.855, 0.133, 0.019, glow)
torus("EnergyRing2", -0.765, 0.142, 0.019, glow)

EYE_R = PX(33)
for side, tag in ((-1, "L"), (1, "R")):
    ex, ez = W(188, 226)
    sy = surface(188, 226, side)
    c = Vector((ex, sy - side * EYE_R * 0.55, ez))
    look = Vector((-0.8, side, 0.05)).normalized()
    ball("Eye_" + tag, c, EYE_R, white)
    ball("Pupil_" + tag, c + look * EYE_R * 0.9, EYE_R * 0.42, black, scale=(1, 1, 0.4), aim=look)
    g = look + Vector((0, 0, 0.3))
    ball("Glint_" + tag, c + g.normalized() * EYE_R * 1.07, EYE_R * 0.11, glint, sub=2)

ax, az = W(211, 134)
tips = [v.co for o in (scene.objects["Body"], scene.objects.get("DorsalPlates")) if o
        for v in o.data.vertices if math.hypot(v.co.x - ax, v.co.z - az) < PX(18)]
for side, tag in ((-1, "L"), (1, "R")):
    ys = [v.y for v in tips if (v.y - barrel_y) * side > 0.01]
    y = sum(ys) / len(ys) if ys else barrel_y + side * 0.11
    ball("AntennaTip_" + tag, (ax, y, az), PX(16.5), glow)

TRIG = [(362, 366), (396, 368), (390, 402), (379, 428), (357, 441), (367, 416), (361, 392)]
prism("Trigger", TRIG, barrel_y - 0.055, barrel_y + 0.055, orange, bevel=0.022)

# teeth round the barrel, upper and lower jaw
def tooth(name, base, down, r, h):
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, cap_ends=True, segments=10, radius1=r, radius2=0.002, depth=h)
    d = Vector(down).normalized()
    bmesh.ops.transform(bm, verts=bm.verts, matrix=Matrix.Translation(Vector(base) + d * h / 2)
                        @ d.to_track_quat("Z", "Y").to_matrix().to_4x4())
    return link(name, bm, ivory)


teeth = []
skin_tree = BVHTree.FromPolygons([v.co.copy() for v in scene.objects["Body"].data.vertices],
                                 [list(p.vertices) for p in scene.objects["Body"].data.polygons])
for i, (ang, size) in enumerate([(-55, 1), (-30, .8), (30, .8), (55, 1), (125, .9), (155, .7), (205, .7), (235, .9)]):
    a = math.radians(ang)
    off = Vector((0, math.sin(a), math.cos(a)))
    start = Vector((-2, barrel_y, barrel_z)) + off * 0.185
    hit = skin_tree.ray_cast(start, Vector((1, 0, 0)))
    if hit[0] and hit[0].x < -0.45:
        teeth.append(tooth(f"T{i}", hit[0] + Vector((0.015, 0, 0)), -off + Vector((-0.25, 0, 0)),
                           0.028 * size, 0.085 * size))
if teeth:
    bpy.ops.object.select_all(action="DESELECT")
    for t in teeth:
        t.select_set(True)
    bpy.context.view_layer.objects.active = teeth[0]
    bpy.ops.object.join()
    teeth[0].name = teeth[0].data.name = "Teeth"

# ------------------------------------------------------------ scale and face -Y
meshes = [o for o in scene.objects if o.type == "MESH"]
for o in meshes:
    active(o)
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
s = LENGTH / 2.0
M = Matrix.Scale(s, 4) @ Matrix.Rotation(math.pi / 2, 4, "Z") @ Matrix.Translation((0, -barrel_y, 0))
for o in meshes:
    o.data.transform(M)
    active(o)
    bpy.ops.object.origin_set(type="ORIGIN_GEOMETRY", center="BOUNDS")

total = 0
for o in meshes:
    t = sum(len(p.vertices) - 2 for p in o.data.polygons)
    total += t
    lo = [min(o.matrix_world @ Vector(c) for c in o.bound_box)]
    print("PART", o.name, t, o.data.materials[0].name, tuple(round(v, 3) for v in o.location),
          tuple(round(v, 3) for v in o.dimensions))
gx, gz = W(490, 510)
print("TOTAL", total, "GRIP", tuple(round(v, 3) for v in (0, gx * s, gz * s)),
      "MUZZLE", (0, round(-1.02 * s, 3), round(barrel_z * s, 3)))

tex.pack()
bpy.ops.wm.save_as_mainfile(filepath=f"{ROOT}/{NAME}.blend")
bpy.ops.export_scene.fbx(filepath=f"{ROOT}/{NAME}.fbx", object_types={"MESH"}, apply_unit_scale=True,
                         apply_scale_options="FBX_SCALE_UNITS", axis_forward="-Z", axis_up="Y",
                         path_mode="COPY", embed_textures=True, mesh_smooth_type="FACE")

# ------------------------------------------------------------ preview renders
scene.render.engine = "BLENDER_EEVEE"
scene.view_settings.view_transform = "Standard"
scene.world = bpy.data.worlds.new("w")
scene.world.use_nodes = True
bg = scene.world.node_tree.nodes["Background"]
bg.inputs["Color"].default_value = (0.012, 0.012, 0.016, 1)
scene.render.resolution_x = scene.render.resolution_y = 700
for d, e in (((-1, -1, 2), 2.2), ((1, -0.3, 0.5), 1.2), ((0.3, 1, 1), 1.0), ((-1, 0.4, 0), 0.8)):
    l = bpy.data.lights.new("s", "SUN")
    l.energy = e
    lo = bpy.data.objects.new("s", l)
    scene.collection.objects.link(lo)
    lo.rotation_euler = Vector(d).to_track_quat("Z", "Y").to_euler()
cam = bpy.data.cameras.new("c")
cam.type, cam.ortho_scale = "ORTHO", LENGTH * 1.12
co = bpy.data.objects.new("c", cam)
scene.collection.objects.link(co)
scene.camera = co
os.makedirs(f"{ROOT}/preview", exist_ok=True)
for name, d in (("left", (1, 0, 0)), ("right", (-1, 0, 0)), ("front", (0, -1, 0)), ("back", (0, 1, 0)),
                ("top", (0.01, 0, 1)), ("quarter", (1, -1, 0.45))):
    d = Vector(d).normalized()
    co.location = d * 12
    co.rotation_euler = d.to_track_quat("Z", "Y").to_euler()
    scene.render.filepath = f"{ROOT}/preview/{name}.png"
    bpy.ops.render.render(write_still=True)
