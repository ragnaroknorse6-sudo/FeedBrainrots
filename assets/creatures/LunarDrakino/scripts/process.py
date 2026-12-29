"""Raw Hunyuan mesh -> game mesh painted from the four sheet views.
blender -b --factory-startup --python process.py -- baby|grown|apex [flip]"""

import math
import os
import sys

import bmesh
import bpy
import numpy as np
from mathutils import Matrix
from mathutils.kdtree import KDTree

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib

STAGE = sys.argv[sys.argv.index("--") + 1]
FLIP = "flip" in sys.argv
# folder, label, height, width, depth, triangle budget (studs, from the modelling prompt)
CFG = {
    "baby": ("Stage2_Baby", "Baby", 3.0, 3.2, 2.35, 4450),
    "grown": ("Stage3_Grown", "Grown", 4.5, 5.4, 4.8, 4450),
    "apex": ("Stage4_Apex", "Apex", 6.0, 8.4, 6.2, 9900),
}
FOLDER, LABEL, H, W, D, BUDGET = CFG[STAGE]
NAME = f"LunarDrakino_{LABEL}"
SIZE = 1024

lib.reset()
bpy.ops.import_scene.gltf(filepath=os.path.join(lib.ROOT, "raw", f"{STAGE}_raw.glb"))
meshes = [o for o in bpy.context.scene.objects if o.type == "MESH"]
ob = meshes[0]
world = ob.matrix_world.copy()
ob.parent = None
ob.matrix_world = Matrix.Identity(4)
ob.data.transform(world)
for o in list(bpy.context.scene.objects):
    if o != ob:
        bpy.data.objects.remove(o)
ob.name = ob.data.name = NAME
me = ob.data
if FLIP:
    me.transform(Matrix.Rotation(math.pi, 4, "Z"))

# floor, centre, scale to the sheet's dimensions (width and depth may differ by up to 15% from uniform)
co = np.array([v.co for v in me.vertices])
lo, hi = co.min(0), co.max(0)
s = H / (hi[2] - lo[2])
sx = np.clip(W / ((hi[0] - lo[0]) * s), 0.85, 1.15) * s
sy = np.clip(D / ((hi[1] - lo[1]) * s), 0.85, 1.15) * s
co = (co - [(lo[0] + hi[0]) / 2, (lo[1] + hi[1]) / 2, lo[2]]) * [sx, sy, s]
me.vertices.foreach_set("co", co.ravel())

bm = bmesh.new()
bm.from_mesh(me)
bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.001)
bm.to_mesh(me)
bm.free()
bpy.context.view_layer.objects.active = ob
ob.select_set(True)
mod = ob.modifiers.new("d", "DECIMATE")
mod.ratio = BUDGET / lib.tris([ob])
bpy.ops.object.modifier_apply(modifier="d")
bpy.ops.object.mode_set(mode="EDIT")
bpy.ops.mesh.select_all(action="SELECT")
bpy.ops.mesh.quads_convert_to_tris()
bpy.ops.mesh.normals_make_consistent(inside=False)
bpy.ops.uv.smart_project(angle_limit=math.radians(66), island_margin=0.004)
bpy.ops.object.mode_set(mode="OBJECT")
bpy.ops.object.shade_smooth()
print("tris", lib.tris([ob]), "dims", [round(d, 2) for d in ob.dimensions])

# ---------------------------------------------------------------- projection bake
me.calc_loop_triangles()
T = np.array([t.vertices for t in me.loop_triangles])
L = np.array([t.loops for t in me.loop_triangles])
co = np.array([v.co for v in me.vertices])
vn = np.array([v.normal for v in me.vertices])
uv = np.array([d.uv for d in me.uv_layers.active.data])

# view: direction towards the camera, image "right" axis
VIEWS = {"front": ((0, -1, 0), (1, 0, 0)), "back": ((0, 1, 0), (-1, 0, 0)),
         "right": ((-1, 0, 0), (0, -1, 0)), "left": ((1, 0, 0), (0, 1, 0))}


def raster(p2, size):
    """Pixels (ys, xs, barycentrics) covered by a triangle given in pixel coordinates."""
    x0, y0 = np.floor(p2.min(0)).astype(int).clip(0, size - 1)
    x1, y1 = np.ceil(p2.max(0)).astype(int).clip(0, size - 1)
    gx, gy = np.meshgrid(np.arange(x0, x1 + 1) + 0.5, np.arange(y0, y1 + 1) + 0.5)
    a, b, c = p2
    den = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1])
    if abs(den) < 1e-9:
        return None
    w0 = ((b[1] - c[1]) * (gx - c[0]) + (c[0] - b[0]) * (gy - c[1])) / den
    w1 = ((c[1] - a[1]) * (gx - c[0]) + (a[0] - c[0]) * (gy - c[1])) / den
    w = np.stack([w0, w1, 1 - w0 - w1], -1)
    inside = w.min(-1) >= -0.02
    if not inside.any():
        return None
    ys, xs = np.nonzero(inside)
    return ys + y0, xs + x0, w[inside]


def load(path):
    img = bpy.data.images.load(path)
    w, h = img.size
    px = np.empty(w * h * 4, np.float32)
    img.pixels.foreach_get(px)
    return px.reshape(h, w, 4)  # row 0 = bottom


views = {}
for key, (d, r) in VIEWS.items():
    d, r = np.array(d, float), np.array(r, float)
    suffix = "_body" if STAGE == "apex" else ""
    alpha = load(os.path.join(lib.ROOT, "refs", f"{STAGE}_{key}{suffix}.png"))[..., 3] > 0.5
    fill = load(os.path.join(lib.ROOT, "refs", f"{STAGE}_{key}_fill.png"))
    ys, xs = np.nonzero(alpha)
    box = (xs.min(), xs.max(), ys.min(), ys.max())
    sx_, sz_ = co @ r, co[:, 2]
    ext = (sx_.min(), sx_.max(), sz_.min(), sz_.max())

    def to_px(p, r=r, box=box, ext=ext):
        u = box[0] + (p @ r - ext[0]) / (ext[1] - ext[0]) * (box[1] - box[0])
        v = box[2] + (p[..., 2] - ext[2]) / (ext[3] - ext[2]) * (box[3] - box[2])
        return np.stack([u, v], -1)

    res = fill.shape[0]
    depth = np.full((res, res), -1e9)
    pix = to_px(co)
    along = co @ d
    for tri in T:
        hit = raster(pix[tri], res)
        if hit:
            y, x, w = hit
            np.maximum.at(depth, (y, x), w @ along[tri])
    views[key] = (d, to_px, fill, depth)

pos = np.zeros((SIZE, SIZE, 3))
nor = np.zeros((SIZE, SIZE, 3))
used = np.zeros((SIZE, SIZE), bool)
for t, loops in zip(T, L):
    hit = raster(uv[loops] * SIZE, SIZE)
    if hit:
        y, x, w = hit
        pos[y, x] = w @ co[t]
        nor[y, x] = w @ vn[t]
        used[y, x] = True

P, N = pos[used], nor[used]
N /= np.linalg.norm(N, axis=1, keepdims=True) + 1e-9
total = np.zeros((len(P), 3))
weight = np.zeros((len(P), 1))
spare = np.zeros((len(P), 3))
spare_w = np.zeros((len(P), 1))
for key, (d, to_px, fill, depth) in views.items():
    px = np.clip(to_px(P), 0, fill.shape[0] - 1).astype(int)
    colour = fill[px[:, 1], px[:, 0], :3]
    facing = np.clip(N @ d, 0, 1)[:, None]
    seen = ((P @ d) >= depth[px[:, 1], px[:, 0]] - 0.035 * H)[:, None]
    w = facing**4 * seen
    total += colour * w
    weight += w
    w2 = (np.abs(N @ d)[:, None]) ** 4 + 0.02
    spare += colour * w2
    spare_w += w2
rgb = np.where(weight > 0.02, total / np.maximum(weight, 1e-6), spare / spare_w)
# texels no view can see take the colour of the nearest texel that one can
good = np.nonzero(weight[:, 0] > 0.15)[0]
tree = KDTree(len(good[::4]))
for k, i in enumerate(good[::4]):
    tree.insert(P[i], k)
tree.balance()
source = rgb[good[::4]]
for i in np.nonzero(weight[:, 0] <= 0.02)[0]:
    rgb[i] = source[tree.find(P[i])[1]]

atlas = np.zeros((SIZE, SIZE, 3))
atlas[used] = rgb
filled = used.copy()
for _ in range(8):  # pad island borders
    for axis, step in ((0, 1), (0, -1), (1, 1), (1, -1)):
        src = np.roll(filled, step, axis) & ~filled
        atlas[src] = np.roll(atlas, step, axis)[src]
        filled |= src

r, g, b = atlas[..., 0], atlas[..., 1], atlas[..., 2]
ice = np.clip((b - 0.82) * 8, 0, 1) * np.clip((g - 0.62) * 6, 0, 1) * ((b - r > 0.06) | (np.minimum(r, g) > 0.93))
tex = lib.image(NAME + "_Color", atlas, FOLDER)
emi = lib.image(NAME + "_Emissive", np.repeat(ice[..., None], 3, 2), FOLDER)
# open the wings out to the sheet's span: only what sits above the legs and beyond the body moves
co = np.array([v.co for v in me.vertices])
half, root = np.abs(co[:, 0]).max(), 0.17 * H
if half < W / 2 - 0.05:
    k = np.clip((co[:, 2] / H - 0.30) / 0.12, 0, 1)
    out = np.maximum(np.abs(co[:, 0]) - root, 0)
    co[:, 0] += np.sign(co[:, 0]) * out * k * ((W / 2 - root) / (half - root) - 1)
    me.vertices.foreach_set("co", co.ravel())
    me.update()
print("span", round(ob.dimensions[0], 2))
me.materials.clear()
me.materials.append(lib.material("LD_" + LABEL, tex, emi))

bpy.ops.wm.save_as_mainfile(filepath=os.path.join(lib.ROOT, FOLDER, NAME + "_model.blend"))
lib.preview(os.path.join(lib.ROOT, FOLDER, "preview"), (0, 0, H / 2), max(H, W * 0.95, D * 1.05),
            views=("front", "right", "back", "left", "iso"), res=500)
