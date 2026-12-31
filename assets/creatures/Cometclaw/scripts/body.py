"""Generated shape -> scaled mesh, and the sheet views fitted to its outline."""

import os

import bmesh
import bpy
import numpy as np
from mathutils import Matrix

import kit
import lib


def load_shape(stage, height):
    """Scale to height, match the sheet's width and depth, floor at 0."""
    bpy.ops.import_scene.gltf(filepath=os.path.join(lib.ROOT, "raw", stage + "_raw.glb"))
    ob = next(o for o in bpy.context.scene.objects if o.type == "MESH")
    w = ob.matrix_world.copy()
    ob.parent = None
    ob.matrix_world = Matrix.Identity(4)
    ob.data.transform(w)
    for o in list(bpy.context.scene.objects):
        if o != ob:
            bpy.data.objects.remove(o)
    co = np.array([v.co for v in ob.data.vertices])
    lo, hi = co.min(0), co.max(0)
    s = height / (hi[2] - lo[2])
    scale = [s, s, s]
    for ax, view in ((0, "front"), (1, "left")):
        a = kit.load(os.path.join(lib.ROOT, "refs", f"{stage}_{view}.png"))[..., 3] > 0.5
        ys, xs = np.nonzero(a)
        want = (xs.max() - xs.min()) / (ys.max() - ys.min()) * height
        scale[ax] = s * float(np.clip(want / ((hi[ax] - lo[ax]) * s), 0.9, 1.12))
    co = (co - [(lo[0] + hi[0]) / 2, (lo[1] + hi[1]) / 2, lo[2]]) * scale
    ob.data.vertices.foreach_set("co", co.ravel())
    ob.data.update()
    return ob


def reduce(ob, tris):
    bm = bmesh.new()
    bm.from_mesh(ob.data)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0008)
    bm.to_mesh(ob.data)
    bm.free()
    bpy.context.view_layer.objects.active = ob
    m = ob.modifiers.new("d", "DECIMATE")
    m.ratio = tris / lib.tris([ob])
    bpy.ops.object.modifier_apply(modifier="d")


def body_views(stage, objs, skip=None, by_feet=()):
    """Front, back, left and mirrored-left views fitted to the body's outline."""
    co = np.concatenate([kit.geometry(o)[0] for o in objs])
    views = {}
    for name, src in (("front", "front"), ("back", "back"), ("left", "left"), ("right", "left")):
        own = name == "right" and os.path.exists(os.path.join(lib.ROOT, "refs", f"{stage}_right.png"))
        src = "right" if own else src
        a = kit.load(os.path.join(lib.ROOT, "refs", f"{stage}_{src}.png"))[..., 3] > 0.5
        img = kit.load(os.path.join(lib.ROOT, "refs", f"{stage}_{src}_fill.png"))
        ys, xs = np.nonzero(a)
        d, r = kit.DIRS[name]
        if name == "right" and not own:
            r = (0, 1, 0)
        u = co @ np.array(r, float)
        ext, box, z1 = (u.min(), u.max()), (xs.min(), xs.max(), ys.min(), ys.max()), co[:, 2].max()

        if name in by_feet:  # the arms differ on this sheet: line it up by height and feet instead of width
            k = (box[3] - box[2]) / z1
            f = xs[ys < box[2] + 0.04 * (box[3] - box[2])]
            mid = (f.min() + f.max()) / 2
            ext, box = (-1.0, 1.0), (mid - k, mid + k, box[2], box[3])

        def to_px(x, z, ext=ext, box=box, z1=z1):
            return np.stack([box[0] + (x - ext[0]) / (ext[1] - ext[0]) * (box[1] - box[0]), box[2] + z / z1 * (box[3] - box[2])], -1)

        views[name] = kit.View(img, d, r, to_px)
        views[name].mirrored = name == "right" and not own
        views[name].skip = (skip or {}).get(name, ())
    return views
