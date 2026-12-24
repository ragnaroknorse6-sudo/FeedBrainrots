"""Takes the toy-brick studs off everything else on the island: stone, wood, teal, yellow and grass ones, and the knob on each railing post.
Metal bolts stay. Run after strip_studs.py.
  blender -b --python strip_toy_studs.py        updates Master_Island and the single files, writes WATERPARK_NO_TOY_STUDS.fbx"""
import bpy, bmesh, sys, os, json, re, glob
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import export_fbx as X, strip_studs as K
TOY = {"WP_Stone", "WP_Wood", "WP_WoodDark", "WP_Teal", "WP_Yellow", "WP_GrassStud", "WP_GrassStudHigh", "WP_RockLight"}
NOT = re.compile(r"FISHING_ROD|WATER_WHEEL_V01|_COL")       # a rod handle has the same shape; the old wheel is not used
KNOB = re.compile(r"BRIDGE_MAIN_V01|SLIDE_TOWER_DUAL_V01|DIVING_PLATFORM_V01_STAIRS_RAILS|DIVING_HIGH_BOARD_V01$")
mat = lambda me, p: me.materials[p[0].link_faces[0].material_index].name.split(".")[0]
wide = lambda p: max(max(v.co[i] for v in p) - min(v.co[i] for v in p) for i in range(3))
def strip(objs):
    """{mesh name: materials that changed}"""
    out, n, done = {}, {}, set()
    for o in objs:
        me = o.data
        if o.type != "MESH" or NOT.search(o.name) or me.name in done or not me.materials: continue
        done.add(me.name); bm = bmesh.new(); bm.from_mesh(me)
        S = [(mat(me, p), p) for p in K.islands(bm) if K.is_stud(p)]
        S = [(m, p) for m, p in S if m in TOY or (m == "WP_Gold" and KNOB.search(o.name) and abs(wide(p) - .8) < .01)]
        if S:
            out[me.name] = {m if X.ALONE(m) else "WP_Palette" for m, _ in S}; n[o.name] = len(S)
            bmesh.ops.delete(bm, geom=[v for _, p in S for v in p], context="VERTS"); bm.to_mesh(me); me.update()
        bm.free()
    return out, n
def extra(objs):
    """The square studs up the lantern posts and the rows on the diving boards."""
    out, n, done = {}, {}, set()
    for o in objs:
        me = o.data; post, board = "LANTERN_POST_V01" in o.name, o.name.split(".")[0].endswith("_BOARD")
        if o.type != "MESH" or not (post or board) or "_COL" in o.name or me.name in done: continue
        done.add(me.name); bm = bmesh.new(); bm.from_mesh(me)
        S = [p for p in K.islands(bm) if (post and mat(me, p) == "WP_WoodDark" and wide(p) < .5) or (board and "DIVING" in o.name and K.is_stud(p) and mat(me, p) == "WP_Gold")]
        if S:
            out[me.name] = {"WP_WoodDark" if post else "WP_Palette"}; n[o.name] = len(S); bmesh.ops.delete(bm, geom=[v for p in S for v in p], context="VERTS"); bm.to_mesh(me); me.update()
            n[o.name + " left"] = sum(me.materials[f.material_index].name.startswith("WP_WoodDark") for f in me.polygons)
        bm.free()
    return out, n

if __name__ == "__main__":
    for f in sorted(glob.glob(os.path.join(X.BL, "Individual_Assets", "WATERPARK_*.blend"))):
        if NOT.search(os.path.basename(f)[:-6]): continue
        bpy.ops.wm.open_mainfile(filepath=f); _, n = strip(list(bpy.data.objects)); n.update(extra(list(bpy.data.objects))[1])
        if n: print("ONE", os.path.basename(f), n); bpy.ops.wm.save_mainfile()
    bpy.ops.wm.open_mainfile(filepath=os.path.join(X.BL, "Master_Island.blend"))
    ch, n = strip([o for o in bpy.data.objects if o.name.startswith("WATERPARK")])
    c2, n2 = extra([o for o in bpy.data.objects if o.name.startswith("WATERPARK")]); n.update(n2)
    for k, v in c2.items(): ch[k] = ch.get(k, set()) | v
    print("MASTER", n); bpy.ops.wm.save_mainfile()
    J = json.load(open(X.SPOT)); X.CELLS, X.SOLO, X.DONE = J["cells"], {k[3:]: v for k, v in J["solo"].items()}, {}
    c = bpy.data.collections.new("EXPORT"); bpy.context.scene.collection.children.link(c); bpy.context.scene.frame_set(1)
    src = [o for o in bpy.data.objects if o.type == "MESH" and o.name.startswith("WATERPARK") and o.data.name in ch and "PATH_STONE" not in o.name]
    keep = [q for o, q in X.flat(src, c) if any(q.name.endswith("__" + g[3:]) for g in ch[o.data.name])]
    X.write(os.path.join(X.FBX, "Environment", "Combined_Island", "WATERPARK_NO_TOY_STUDS.fbx"), keep)
