"""Raw generated body, scaled to its height, with a stud grid. blender -b --python look_raw.py -- stage out.png"""
import os, sys
import bpy, numpy as np
from mathutils import Matrix
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib
stage, out = sys.argv[-2:]
H = {"baby": 2.5, "grown": 3.5, "apex": 5.0}[stage]
lib.reset()
bpy.ops.import_scene.gltf(filepath=os.path.join(lib.ROOT, "raw", stage + "_raw.glb"))
ob = next(o for o in bpy.context.scene.objects if o.type == "MESH")
w = ob.matrix_world.copy(); ob.parent = None; ob.matrix_world = Matrix.Identity(4); ob.data.transform(w)
co = np.array([v.co for v in ob.data.vertices]); lo, hi = co.min(0), co.max(0); s = H / (hi[2] - lo[2])
co = (co - [(lo[0] + hi[0]) / 2, (lo[1] + hi[1]) / 2, lo[2]]) * s
ob.data.vertices.foreach_set("co", co.ravel()); print("DIMS", (hi - lo) * s)
m = bpy.data.materials.new("m"); m.use_nodes = True; m.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (.6, .45, .2, 1)
ob.data.materials.clear(); ob.data.materials.append(m)
lib.preview(out[:-4], (0, 0, H / 2), H, views=("front", "left", "back", "iso"), res=700)
