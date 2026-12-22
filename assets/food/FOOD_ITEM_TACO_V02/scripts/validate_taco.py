"""Re-imports every FBX into an empty scene, measures it, writes validation.json.  blender -b -P validate_taco.py"""
import bpy, bmesh, json, os
import numpy as np
from mathutils import Vector as V
OUT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EXPECT = ["TACO_SHELL","TACO_LETTUCE","TACO_MEAT_FILLING","TACO_SAUCE","TACO_DECORATION","TACO_COLLISION"]

def load(rel):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=os.path.join(OUT, rel))
    bpy.context.view_layer.update()
    return list(bpy.context.scene.objects)

def stats(o):
    me = o.data; me.calc_loop_triangles()
    bm = bmesh.new(); bm.from_mesh(me)
    loose_v = sum(not v.link_edges for v in bm.verts); loose_e = sum(not e.link_faces for e in bm.edges)
    nonman = sum(not e.is_manifold for e in bm.edges); zero = sum(f.calc_area() < 1e-9 for f in bm.faces)
    dup = len(bmesh.ops.find_doubles(bm, verts=bm.verts, dist=1e-5)["targetmap"])
    # signed volume of every connected shell: negative means inward normals
    seen = set(); shells = 0; inward = 0
    for f0 in bm.faces:
        if f0 in seen: continue
        stack = [f0]; seen.add(f0); vol = 0.0
        while stack:
            f = stack.pop(); vs = [v.co for v in f.verts]
            for i in range(1, len(vs) - 1): vol += vs[0].dot(vs[i].cross(vs[i+1])) / 6
            for e in f.edges:
                for g in e.link_faces:
                    if g not in seen: seen.add(g); stack.append(g)
        shells += 1; inward += vol <= 0
    bm.free()
    w = [o.matrix_world @ v.co for v in me.vertices]
    r = {"triangles": len(me.loop_triangles), "dimensions_studs": [round(max(p[i] for p in w) - min(p[i] for p in w), 4) for i in range(3)],
         "world_location": [round(c, 5) for c in o.matrix_world.translation], "world_scale": [round(c, 5) for c in o.matrix_world.to_scale()],
         "world_rotation_deg": [round(float(np.degrees(c)), 3) for c in o.matrix_world.to_euler()],
         "loose_vertices": loose_v, "loose_edges": loose_e, "non_manifold_edges": nonman, "zero_area_faces": zero,
         "duplicate_vertices": dup, "mesh_shells": shells, "inward_shells": inward, "materials": [m.name for m in me.materials],
         "has_uv": bool(me.uv_layers)}
    if me.uv_layers:
        uv = np.array([d.vector for d in me.uv_layers[0].uv])
        r["uv_in_0_1"] = bool(uv.min() >= -1e-5 and uv.max() <= 1 + 1e-5)
    return r, w

def uv_overlap(objs, N=2048):
    cnt = np.zeros((N, N), np.int32)
    for o in objs:
        me = o.data; me.calc_loop_triangles(); uv = me.uv_layers[0].uv
        for t in me.loop_triangles:
            p = np.array([uv[i].vector for i in t.loops]) * N
            lo = np.floor(p.min(0)).astype(int); hi = np.ceil(p.max(0)).astype(int)
            X, Y = np.meshgrid(np.arange(lo[0], hi[0]) + .5, np.arange(lo[1], hi[1]) + .5)
            a, b, c = p
            d = (b[0]-a[0])*(c[1]-a[1]) - (b[1]-a[1])*(c[0]-a[0])
            if abs(d) < 1e-9 or X.size == 0: continue
            l1 = ((b[0]-X)*(c[1]-Y) - (b[1]-Y)*(c[0]-X)) / d
            l2 = ((c[0]-X)*(a[1]-Y) - (c[1]-Y)*(a[0]-X)) / d
            m = (l1 > .02) & (l2 > .02) & (1 - l1 - l2 > .02)
            np.add.at(cnt, (Y[m].astype(int).clip(0, N-1), X[m].astype(int).clip(0, N-1)), 1)
    return int((cnt > 1).sum()), int((cnt > 0).sum())

rep = {"method": "FBX files re-imported into an empty Blender scene", "full_fbx": {}, "component_fbx": {}}
objs = load("FOOD_ITEM_TACO_V02.fbx")
names = [o.name for o in objs]
rep["full_fbx"]["objects"] = names
rep["full_fbx"]["all_expected_present"] = all(n in names for n in EXPECT + ["FOOD_TACO_V02_MAIN"])
pts = []; coll = None
for o in objs:
    if o.type != 'MESH': continue
    r, w = stats(o); rep["full_fbx"][o.name] = r
    if o.name == "TACO_COLLISION": coll = o
    else: pts += w
vis = [o for o in objs if o.type == 'MESH' and o.name != "TACO_COLLISION"]
d = [round(max(p[i] for p in pts) - min(p[i] for p in pts), 4) for i in range(3)]
o_px, used = uv_overlap(vis)
rep["full_fbx"].update({"overall_dimensions_studs": d, "min_z": round(min(p.z for p in pts), 5),
    "visible_triangles": sum(rep["full_fbx"][o.name]["triangles"] for o in vis),
    "uv_overlapping_pixels_at_2048": o_px, "uv_used_pixels_at_2048": used,
    "embedded_images": [i.name for i in bpy.data.images if i.size[0]]})
# collision encloses the model
M = coll.matrix_world; R = M.to_3x3().normalized()
planes = [(M @ coll.data.vertices[p.vertices[0]].co, R @ p.normal) for p in coll.data.polygons]
rep["full_fbx"]["collision_max_point_outside_studs"] = round(max((p - c).dot(n) for p in pts for c, n in planes), 5)
rep["full_fbx"]["collision_convex"] = all((M @ v.co - c).dot(n) < 1e-4 for v in coll.data.vertices for c, n in planes)
for n in EXPECT:
    rel = ("collision/" if n == "TACO_COLLISION" else "components/") + n + ".fbx"
    os_ = load(rel)
    r, _ = stats(next(o for o in os_ if o.type == 'MESH')); r["object_count"] = len(os_)
    rep["component_fbx"][rel] = r
json.dump(rep, open(os.path.join(OUT, "validation.json"), "w"), indent=2)
for k, v in rep["full_fbx"].items(): print("V", k, v)
