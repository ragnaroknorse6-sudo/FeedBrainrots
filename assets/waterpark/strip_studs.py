"""Takes the studs off the stepping stones, water wheel and mini islands. Everything else keeps its exact shape and place.
  blender -b --python strip_studs.py            updates Master_Island and the single files, writes WATERPARK_NO_STUDS.fbx"""
import bpy, bmesh, sys, os, json, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import export_fbx as X
WHO = re.compile(r"STEPPING_STONE_V01|WATER_WHEEL_AFRAME_V01|MINI_ISLAND_V01")
BIG = 1.3                                                  # a stud is never wider than this

def islands(bm):
    seen = set()
    for v in bm.verts:
        if v in seen: continue
        todo, part = [v], []; seen.add(v)
        while todo:
            a = todo.pop(); part.append(a)
            for e in a.link_edges:
                b = e.other_vert(a)
                if b not in seen: seen.add(b); todo.append(b)
        yield part
def is_stud(p):
    """Two rings and a top point (6, 8 or 10 sides), open underneath."""
    if len(p) not in (13, 17, 21) or not any(e.is_boundary for v in p for e in v.link_edges): return False
    return max(max(v.co[i] for v in p) - min(v.co[i] for v in p) for i in range(3)) <= BIG
def strip(objs):
    out, done = {}, set()
    for o in objs:
        me = o.data
        if me.name in done: continue
        done.add(me.name); bm = bmesh.new(); bm.from_mesh(me); S = [p for p in islands(bm) if is_stud(p)]
        if S:
            bmesh.ops.delete(bm, geom=[v for p in S for v in p], context="VERTS"); bm.to_mesh(me); me.update(); out[o.name] = (len(S), len(me.polygons))
        bm.free()
    return out
mine = lambda: [o for o in bpy.data.objects if o.type == "MESH" and WHO.search(o.name) and "_COL" not in o.name]

if __name__ == "__main__":
    ASSETS = ("WATERPARK_OBBY_STEPPING_STONE_V01", "WATERPARK_OBBY_LOGS_STONES_V01", "WATERPARK_WATER_WHEEL_AFRAME_V01", "WATERPARK_ENV_MINI_ISLAND_V01")
    for n in ASSETS:
        f = os.path.join(X.BL, "Individual_Assets", n + ".blend"); bpy.ops.wm.open_mainfile(filepath=f); r = strip(mine())
        print("ONE", n, r); bpy.ops.wm.save_mainfile() if r else None
    f = os.path.join(X.BL, "Master_Island.blend"); bpy.ops.wm.open_mainfile(filepath=f); r = strip(mine()); print("MASTER", r); bpy.ops.wm.save_mainfile()
    J = json.load(open(X.SPOT)); X.CELLS, X.SOLO, X.DONE = J["cells"], {k[3:]: v for k, v in J["solo"].items()}, {}
    c = bpy.data.collections.new("EXPORT"); bpy.context.scene.collection.children.link(c); bpy.context.scene.frame_set(1)
    todo = [o for o in mine() if "MINI_ISLAND" not in o.name and o.name.startswith("WATERPARK")]
    X.write(os.path.join(X.FBX, "Environment", "Combined_Island", "WATERPARK_NO_STUDS.fbx"), [q for _, q in X.flat(todo, c)])
