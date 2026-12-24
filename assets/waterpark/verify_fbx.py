"""Reopens exported FBX files in an empty scene and compares them with what was written:  blender -b --python verify_fbx.py -- part parts"""
import bpy, sys, os, glob, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wp_lib import PROJECT
k, n = map(int, sys.argv[sys.argv.index("--") + 1:]); bad = tot = 0; F = sorted(glob.glob(PROJECT + "/03_FBX_Exports/**/*.fbx", recursive=True) + glob.glob(PROJECT + "/05_Animations/Roblox_Rigs/*.fbx"), key=os.path.getsize)
for f in F[k::n]:
    bpy.ops.wm.read_factory_settings(use_empty=True); bpy.ops.import_scene.fbx(filepath=f, axis_forward="Z", axis_up="Y", use_manual_orientation=True); bpy.context.scene.frame_set(1); bpy.context.view_layer.update()
    name = os.path.basename(f)[:-4]; W = json.load(open(PROJECT + "/03_FBX_Exports/_manifest/" + name + ".json")); O = {o.name: o for o in bpy.data.objects if o.type == "MESH"}; E = []; rig = "_RIG" in name; dg = bpy.context.evaluated_depsgraph_get()
    if set(O) != set(W): E.append(("names", sorted(set(W) ^ set(O))[:4]))
    for q, d in W.items():
        o = O.get(q)
        if not o: continue
        t = sum(len(p.vertices) - 2 for p in o.data.polygons); m = o.evaluated_get(dg).to_mesh() if rig else o.data; w = [o.matrix_world @ v.co for v in m.vertices]
        lo, hi = [min(v[i] for v in w) for i in range(3)], [max(v[i] for v in w) for i in range(3)]; e = max(abs(a - b) for a, b in zip(lo + hi, d["lo"] + d["hi"])); pv = max(abs(a - b) for a, b in zip(o.matrix_world.translation, d["pivot"]))
        if t != d["tris"]: E.append((q, "tris", t, d["tris"]))
        if t > 20000: E.append((q, "over limit", t))
        if e > .02 or (pv > .01 and not rig): E.append((q, "moved", round(e, 3), round(pv, 3)))
        if len(o.data.materials) > 1 or (len(o.data.materials) != len(d["mat"]) and "_COL" not in q): E.append((q, "materials", len(o.data.materials)))
        if not o.data.uv_layers: E.append((q, "no uv"))
    for i in bpy.data.images:
        if i.source == "FILE" and not i.size[0]: E.append(("image", i.name))
    A = [a for a in bpy.data.actions]
    if rig and len(A) != 1: E.append(("actions", len(A)))
    tot += len(W); bad += bool(E); print("VF", "OK " if not E else "BAD", name, len(W), len(bpy.data.images), E[:4], len(E), flush=True)
print("VF total files", len(F[k::n]), "bad", bad, "parts", tot)
