"""Shared body builder: generated shape -> rigid plates per bone, ball joints, paint, 22-bone Master_Biped."""

import math
import os

import bmesh
import bpy
import numpy as np
from mathutils import Matrix, Vector

import kit
import lib


def load_shape(stage, height, centre_y=False):
    """Scale to height, match the sheet's width and depth, centre the feet on the origin."""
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
    feet = co[co[:, 2] < 0.04 * height]
    co[:, 0] -= (feet[:, 0].min() + feet[:, 0].max()) / 2
    if centre_y:
        co[:, 1] -= (feet[:, 1].min() + feet[:, 1].max()) / 2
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


def split(ob, cuts, label, balls, tris, weight=None):
    """cuts: (point, normal, test) planes; only faces whose centre passes test are cut.
    label(centre) names the bone of a face. tris: triangles shared by area, times weight[bone]. Returns one closed object per bone, with cut faces in bronze."""
    bm = bmesh.new()
    bm.from_mesh(ob.data)
    for p, n, test in cuts:
        fs = [f for f in bm.faces if test(f.calc_center_median())]
        geom = fs + list({e for f in fs for e in f.edges}) + list({v for f in fs for v in f.verts})
        bmesh.ops.bisect_plane(bm, geom=geom, plane_co=p, plane_no=n, dist=0.0005)
    bmesh.ops.triangulate(bm, faces=bm.faces)
    bm.faces.ensure_lookup_table()
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0004)
    bm.faces.ensure_lookup_table()
    groups = {}
    for f in bm.faces:
        groups.setdefault(label(f.calc_center_median()), []).append(f.index)
    out = []
    share = {b: sum(bm.faces[i].calc_area() for i in idx) * (weight or {}).get(b, 1) for b, idx in groups.items()}
    whole = sum(share.values())
    for bone, idx in groups.items():
        b2 = bm.copy()
        b2.faces.ensure_lookup_table()
        keep = set(idx)
        bmesh.ops.delete(b2, geom=[f for f in b2.faces if f.index not in keep], context="FACES")
        # drop crumbs, then close the cut ends
        seen, parts = set(), []
        for f in b2.faces:
            if f in seen:
                continue
            stack, part = [f], []
            seen.add(f)
            while stack:
                g = stack.pop()
                part.append(g)
                for e in g.edges:
                    for h in e.link_faces:
                        if h not in seen:
                            seen.add(h)
                            stack.append(h)
            parts.append(part)
        big = max(sum(f.calc_area() for f in p) for p in parts)
        crumbs = [f for p in parts if sum(f.calc_area() for f in p) < 0.03 * big for f in p]
        bmesh.ops.delete(b2, geom=crumbs, context="FACES")
        me = bpy.data.meshes.new(bone)
        b2.to_mesh(me)
        b2.free()
        o = bpy.data.objects.new("Body_" + bone, me)
        bpy.context.scene.collection.objects.link(o)
        bpy.context.view_layer.objects.active = o
        mod = o.modifiers.new("d", "DECIMATE")
        mod.ratio = min(1, tris * share[bone] / whole / lib.tris([o]))
        bpy.ops.object.modifier_apply(modifier="d")
        b2 = bmesh.new()
        b2.from_mesh(me)
        layer = b2.faces.layers.int.new("tone")
        old = set(b2.faces)
        edges = [e for e in b2.edges if e.is_boundary]
        if edges:
            bmesh.ops.holes_fill(b2, edges=edges, sides=0)
            for f in b2.faces:
                if f not in old:
                    f[layer] = kit.NAMES.index("bronze")
        bmesh.ops.triangulate(b2, faces=[f for f in b2.faces if len(f.verts) > 3])
        bmesh.ops.recalc_face_normals(b2, faces=b2.faces)
        for f in b2.faces:
            f.smooth = True
        for e in b2.edges:
            e.smooth = len(e.link_faces) == 2 and e.calc_face_angle(0) < math.radians(48)
        b2.to_mesh(me)
        b2.free()
        o["bone"] = bone
        out.append(o)
    bm.free()
    bpy.data.objects.remove(ob)
    for i, (bone, c, r) in enumerate(balls):
        p = kit.Part(f"Joint_{bone}_{i}", bone)
        p.ball(c, r, 7, 4, "bronze", (1, 0, 0))
        out.append(p.build(80))
    return out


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


BONES = ["RootBone", "HipBone", "SpineBone", "HeadBone", "JawBone", "LeftArm", "LeftForearm", "LeftHand", "RightArm", "RightForearm", "RightHand",
         "LeftWing1", "LeftWing2", "RightWing1", "RightWing2", "TailBone", "LeftLeg", "LeftShin", "LeftFoot", "RightLeg", "RightShin", "RightFoot"]


def biped(j):
    """j: joint positions in studs; names below. Wings are unused spares on the back (locked rig)."""
    b = [("RootBone", (0, 0, 0), (0, 0, j["hip"][2] * 0.4), None), ("HipBone", j["hip"], j["spine"], "RootBone"),
         ("SpineBone", j["spine"], j["head"], "HipBone"), ("HeadBone", j["head"], j["crown"], "SpineBone"), ("JawBone", j["jaw"], j["chin"], "HeadBone")]
    for s in ("Left", "Right"):
        k = s[0]
        b += [(s + "Arm", j[k + "shoulder"], j[k + "elbow"], "SpineBone"), (s + "Forearm", j[k + "elbow"], j[k + "wrist"], s + "Arm"),
              (s + "Hand", j[k + "wrist"], j[k + "tip"], s + "Forearm")]
    x, y, z = j["back"]
    for s, q in (("Left", 1), ("Right", -1)):
        b += [(s + "Wing1", (q * x, y, z), (q * x * 2, y + x, z + x), "SpineBone"), (s + "Wing2", (q * x * 2, y + x, z + x), (q * x * 3, y + x * 2, z), s + "Wing1")]
    b.append(("TailBone", j["tail"], j["tailtip"], "HipBone"))
    for s, q in (("Left", 1), ("Right", -1)):
        f = lambda p: (p[0] * q, p[1], p[2])
        b += [(s + "Leg", f(j["leg"]), f(j["knee"]), "HipBone"), (s + "Shin", f(j["knee"]), f(j["ankle"]), s + "Leg"), (s + "Foot", f(j["ankle"]), f(j["toe"]), s + "Shin")]
    assert [x[0] for x in b] == BONES
    return kit.armature("Master_Biped", b)


def finish(name, folder, label, body, extras, rig, atts, height, jobs, glows, size=1024, scale=None, budget=4500):
    """Unwrap, paint, join the body plates into one mesh, bind, save, export, preview."""
    everything = body + extras
    kit.unwrap(everything, scale=scale)
    col, emi = kit.bake(jobs, size, height, glows)
    mat = lib.material("OF_" + label, lib.image(name + "_Color", col, folder), lib.image(name + "_Emissive", emi, folder))
    for o in everything:
        o.data.materials.clear()
        o.data.materials.append(mat)
        kit.bind(o, rig, o["bone"])
    bpy.ops.object.select_all(action="DESELECT")
    for o in body:
        o.select_set(True)
    bpy.context.view_layer.objects.active = body[0]
    bpy.ops.object.join()
    main = body[0]
    main.name = main.data.name = name
    parts = [main] + extras
    empties = [lib.empty(n, p, rig, b) for n, p, b in atts]
    pts = np.array([o.matrix_world @ v.co for o in parts for v in o.data.vertices])
    for o in parts:
        print("PART", o.name, lib.tris([o]))
    print("TOTAL", lib.tris(parts), "of", budget, "SIZE", np.ptp(pts, axis=0).round(3), "LOW", pts.min(0).round(3), "BONES", len(rig.data.bones))
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(lib.ROOT, folder, name + ".blend"))
    lib.export_fbx(os.path.join(lib.ROOT, folder, name + ".fbx"), [rig] + parts + empties)
    c = (pts.min(0) + pts.max(0)) / 2
    lib.preview(os.path.join(lib.ROOT, folder, "preview"), (c[0], c[1], height / 2), max(height, float(np.ptp(pts, axis=0)[:2].max())),
                views=("front", "right", "back", "left", "iso"), res=700)


def sheet_views(sheet, scale, floor, centres, shift=(0, 0)):
    """Views straight on a sheet for tools: centres = {direction: (sheet column of x or y = 0)}, in sheet pixels.
    A pair (column, -1) reads the picture mirrored. shift: how far the part was moved from its place on the sheet (y, z)."""
    img = kit.load(os.path.join(lib.ROOT, "refs", sheet + ".jpg"))
    rows = img.shape[0]
    out = {}
    for k, cx in centres.items():
        cx, sign = cx if isinstance(cx, tuple) else (cx, 1)
        d, r = kit.DIRS[k]
        off = shift[0] * r[1]
        out[k] = kit.View(img, d, r, lambda x, z, cx=cx, sign=sign, off=off: np.stack(
            [cx + (x - off) * scale * sign, rows - floor + (z - shift[1]) * scale], -1))
    return out
