"""Stage 11: Roblox-ready FBX files. The .blend files are only read, never changed.
  blender -b --python export_fbx.py -- textures            shared palette and water textures (run first)
  blender -b --python export_fbx.py -- assets [ID ...]     one FBX per asset, plus a rigged FBX for each one that moves
  blender -b --python export_fbx.py -- island              the placed island, one FBX per collection
Roblox takes one material per mesh, so every object is split by material and all plain colours share one palette texture.
Part names: <object name>__<Material>. Collision shapes: <object name>_COL."""
import bpy, sys, os, glob, json, re, math
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mathutils import Matrix, Vector as V
from wp_lib import PROJECT
import wp_terrain, wp_lib
TEX, FBX, BL = os.path.join(PROJECT, "04_Textures"), os.path.join(PROJECT, "03_FBX_Exports"), os.path.join(PROJECT, "02_Blender_Project")
ANIM = os.path.join(PROJECT, "05_Animations", "Roblox_Rigs"); MAN = os.path.join(FBX, "_manifest")
CELL, GRID = 16, 16                                      # palette: 16 x 16 swatches of 16 px
TILED = ("WP_Wood", "WP_WoodDark", "WP_Rock", "WP_RockLight", "WP_RockDark", "WP_RockBrown", "WP_RockBrownDark", "WP_Stone", "WP_Grass", "WP_GrassHigh", "WP_Water", "WP_Fall", "WP_FallFade")
ALONE = lambda n: n in TILED or n.startswith("WP_Glow") or n in ("WP_Glass", "WP_Mist")       # keeps its own part
SPOT = os.path.join(TEX, "palette_cells.json")
srgb = lambda c: 12.92 * c if c <= .0031308 else 1.055 * c ** (1 / 2.4) - .055
def bsdf(m): return next(n for n in m.node_tree.nodes if n.type == "BSDF_PRINCIPLED")

def save(name, folder, a):
    h, w = a.shape[:2]; i = bpy.data.images.new(name, w, h, alpha=a.shape[2] == 4); i.colorspace_settings.name = "Non-Color"; px = np.ones((h, w, 4), np.float32); px[..., :a.shape[2]] = a
    i.pixels.foreach_set(px.ravel()); i.file_format = "PNG"; i.filepath_raw = os.path.join(TEX, folder, name + ".png"); i.save(); bpy.data.images.remove(i)
def textures():
    seen = {}
    for f in sorted(glob.glob(os.path.join(BL, "Individual_Assets", "*.blend"))) + [os.path.join(BL, "Master_Island.blend")]:
        bpy.ops.wm.open_mainfile(filepath=f)
        for m in bpy.data.materials:
            if m.name.startswith("WP_") and m.name not in seen and m.users and m.node_tree:
                b = bsdf(m); seen[m.name] = ([srgb(c) for c in b.inputs["Base Color"].default_value[:3]], b.inputs["Roughness"].default_value, b.inputs["Emission Strength"].default_value)
    solid = sorted(n for n in seen if not ALONE(n)); assert len(solid) <= GRID * GRID
    col, rough, glow = [np.zeros((GRID * CELL, GRID * CELL, 3), np.float32) for _ in range(3)]; rough[:] = .7; cells = {}
    for i, n in enumerate(solid):
        x, y = i % GRID, i // GRID; q = (slice(y * CELL, (y + 1) * CELL), slice(x * CELL, (x + 1) * CELL)); c, r, e = seen[n]
        col[q], rough[q], glow[q] = c, r, min(e, 1); cells[n] = ((x + .5) / GRID, (y + .5) / GRID)
    save("WP_Palette_BaseColor", "BaseColor", col); save("WP_Palette_Roughness", "Roughness", rough); save("WP_Palette_EmissiveMask", "BaseColor", glow); save("WP_Palette_Metallic", "Metallic", np.zeros((16, 16, 3), np.float32))
    for n in TILED:
        if n in seen and "Wood" not in n: save(n + "_Roughness", "Roughness", np.full((16, 16, 3), seen[n][1], np.float32))
    def px(n): i = bpy.data.images.load(os.path.join(TEX, "BaseColor", n + "_BaseColor.png")); i.colorspace_settings.name = "Non-Color"; a = np.empty(i.size[0] * i.size[1] * 4, np.float32); i.pixels.foreach_get(a); return a.reshape(i.size[1], i.size[0], 4)
    fall, fade = px("WP_Fall"), px("WP_FallFade"); h, k = 1024, 2.4166667                      # fading end of the edge falls: colour and see-through in one picture
    v = ((np.arange(h) + .5) / h * k - k) % 1; out = fall[(v * fall.shape[0]).astype(int)]; out[..., 3] = fade[((np.arange(h) + .5) / h * fade.shape[0]).astype(int)][..., 3]
    save("WP_FallFadeRoblox_BaseColor", "BaseColor", out)
    json.dump({"cells": cells, "solo": {n: dict(color=[round(c * 255) for c in seen[n][0]], roughness=round(seen[n][1], 2)) for n in seen if ALONE(n)}, "colors": {n: [round(c * 255) for c in seen[n][0]] for n in solid}}, open(SPOT, "w"), indent=1)
    print("TEX", len(solid), "palette colours", len(seen) - len(solid), "own materials", [n for n in seen if ALONE(n)])

def rb_material(short):
    """Plain material that the FBX format can carry."""
    m = bpy.data.materials.get("RB_" + short)
    if m: return m
    m = bpy.data.materials.new("RB_" + short); m.use_nodes = True; nt = m.node_tree; b = bsdf(m); src = "WP_" + short
    def tex(sock, folder, kind, data):
        p = os.path.join(TEX, folder, f"{src}_{kind}.png")
        if not os.path.exists(p): return
        t = nt.nodes.new("ShaderNodeTexImage"); t.image = bpy.data.images.load(p, check_existing=True)
        if data: t.image.colorspace_settings.name = "Non-Color"
        if sock == "Normal": n = nt.nodes.new("ShaderNodeNormalMap"); nt.links.new(t.outputs[0], n.inputs["Color"]); nt.links.new(n.outputs[0], b.inputs["Normal"])
        else: nt.links.new(t.outputs[0], b.inputs[sock])
        if short == "FallFade" and sock == "Base Color": nt.links.new(t.outputs[1], b.inputs["Alpha"])
    if short in SOLO and src not in TILED: b.inputs["Base Color"].default_value = (*[wp_lib.lin("#%02X%02X%02X" % tuple(SOLO[short]["color"]))[i] for i in range(3)], 1); b.inputs["Roughness"].default_value = SOLO[short]["roughness"]; return m
    if short == "FallFade": src = "WP_FallFadeRoblox"
    tex("Base Color", "BaseColor", "BaseColor", False); src = "WP_" + short; tex("Roughness", "Roughness", "Roughness", True); tex("Normal", "Normal", "Normal", True); return m

def pieces(me, scale, colour=True):
    """[(material, mesh)] with the object's scale applied; shared between copies."""
    key = (me.name, tuple(round(c, 4) for c in scale), colour)
    if key in DONE: return DONE[key]
    X = Matrix.Diagonal((*scale, 1)); N = X.to_3x3().inverted().transposed(); G = {}; uv = me.uv_layers.active.data if me.uv_layers else None; cn = me.corner_normals
    for p in me.polygons:
        n = me.materials[p.material_index].name.split(".")[0] if colour else "COL"; G.setdefault((n if ALONE(n) else "WP_Palette") if colour else "COL", []).append((p, n))
    out = []
    for g, F in G.items():
        vid, vs, fs, uvs, nor = {}, [], [], [], []
        for p, n in F:
            f = []
            for li in p.loop_indices:
                v = me.loops[li].vertex_index
                if v not in vid: vid[v] = len(vs); vs.append(X @ me.vertices[v].co)
                f.append(vid[v]); uvs.append(CELLS[n] if g == "WP_Palette" else tuple(uv[li].uv) if uv and colour else (0, 0)); nor.append((N @ cn[li].vector).normalized())
            fs.append(f)
        m = bpy.data.meshes.new(me.name + "_" + g); m.from_pydata(vs, [], fs); l = m.uv_layers.new(name="UVMap"); l.data.foreach_set("uv", [c for q in uvs for c in q]); m.polygons.foreach_set("use_smooth", [True] * len(fs))
        if colour: m.normals_split_custom_set(nor); m.materials.append(rb_material(g[3:]))
        m["vids"] = list(vid); out.append((g[3:] if colour else "COL", m))
    DONE[key] = out; return out
clean = lambda n: re.sub(r"\.(\d+)$", r"_\1", n)
def flat(objs, coll):
    """Unparented parts at their place on the island (or in the asset), pivots kept. Returns [(source, part)]."""
    R, used = [], set()
    def cname(o):                                          # a collider is named after the part it belongs to
        n = clean(o.parent.name) + "_COL" if o.parent and o.parent.type == "MESH" else clean(o.name)
        k = 2; b = n
        while n in used: n = f"{b}_{k}"; k += 1
        used.add(n); return n
    names = {o: cname(o) for o in objs if "_COL" in o.name}
    for i, o in enumerate(names): o.name = f"SRC{i}_COL"       # frees the names; the .blend on disk is not saved
    for o in objs:
        if o.type != "MESH" or not o.data.polygons: continue
        loc, rot, sc = o.matrix_world.decompose(); col = "_COL" in o.name
        for g, m in pieces(o.data, sc, not col):
            q = bpy.data.objects.new(names[o] if col else clean(o.name) + "__" + g, m); q.rotation_mode = "QUATERNION"; q.matrix_world = Matrix.LocRotScale(loc, rot, None); coll.objects.link(q); R.append((o, q))
    return R
def write(path, objs, anim=False, end=None):
    os.makedirs(os.path.dirname(path), exist_ok=True); s = bpy.context.scene; bpy.context.view_layer.update()
    for o in bpy.context.view_layer.objects: o.select_set(False)
    for o in objs: o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=path, use_selection=True, object_types={"MESH", "ARMATURE"}, apply_scale_options="FBX_SCALE_UNITS", axis_forward="Z", axis_up="Y", mesh_smooth_type="OFF", add_leaf_bones=False, path_mode="COPY", embed_textures=True,
        bake_anim=anim, bake_anim_use_all_actions=False, bake_anim_use_nla_strips=False, bake_anim_simplify_factor=0, use_armature_deform_only=False)
    P = {}
    for o in objs:
        if o.type != "MESH": continue
        w = [o.matrix_world @ v.co for v in o.data.vertices]; P[o.name] = dict(tris=sum(len(p.vertices) - 2 for p in o.data.polygons), lo=[round(min(v[i] for v in w), 3) for i in range(3)], hi=[round(max(v[i] for v in w), 3) for i in range(3)], pivot=[round(c, 3) for c in o.matrix_world.translation], mat=[m.name[3:] for m in o.data.materials])
    os.makedirs(MAN, exist_ok=True); json.dump(P, open(os.path.join(MAN, os.path.basename(path)[:-4] + ".json"), "w")); vis = [k for k in P if "_COL" not in k]
    print("FBX", os.path.relpath(path, PROJECT), "parts", len(vis), "colliders", len(P) - len(vis), "tris", sum(P[k]["tris"] for k in vis), "biggest", max([d["tris"] for d in P.values()] or [0]), "KB", os.path.getsize(path) // 1024, flush=True)

def folder(ID):
    k = ID.split("_")[1]
    return {"BRIDGE": "Bridges", "SLIDE": "Water_Activities", "DIVING": "Water_Activities", "DOCK": "Social_Zones", "SHOP": "Social_Zones", "SOCIAL": "Social_Zones", "CAMPFIRE": "Social_Zones", "BUBBLE": "Interactive_Assets", "TECH": "Interactive_Assets", "ENV": "Environment"}.get(k) or \
        ("Water_Activities" if "WHEEL" in ID or "INFLATABLE" in ID else "Obby" if k == "OBBY" else "Environment")
def curves(o):
    a = o.animation_data and o.animation_data.action
    return [c for l in a.layers for st in l.strips for b in st.channelbags for c in b.fcurves if len(c.keyframe_points) > 1 and max(k.co[1] for k in c.keyframe_points) - min(k.co[1] for k in c.keyframe_points) > 1e-5] if a else []
def asset(f):
    ID = os.path.basename(f)[:-6]; bpy.ops.wm.open_mainfile(filepath=f); DONE.clear(); s = bpy.context.scene; s.frame_set(1); s.render.fps = 30; src = [o for o in s.objects if o.name.startswith("WATERPARK")]
    c = bpy.data.collections.new("EXPORT"); s.collection.children.link(c); vis = [o for o in src if o.type == "MESH"]
    for o in vis: o.name = o.name.replace("WATERPARK_PART", ID)
    parts = flat(vis, c); write(os.path.join(FBX, folder(ID), ID + ".fbx"), [q for _, q in parts])
    mv = [o for o in src if curves(o)]; rows = []
    for o in mv:
        for k in curves(o):
            p = k.keyframe_points; ys = [k.evaluate(x) for x in range(int(p[0].co[0]), int(p[-1].co[0]) + 1)]; ang = "rotation_euler" in k.data_path; u = math.degrees(1) if ang else 1
            rows.append(dict(asset=ID, object=clean(o.name).replace("WATERPARK_PART", ID), moves_with=clean(o.parent.name).replace("WATERPARK_PART", ID) if o.parent else "", what=k.data_path.split('"')[1] + " bone " + k.data_path.split(".")[-1] if "pose.bones" in k.data_path else k.data_path, blender_axis="WXYZ"[k.array_index] if "quaternion" in k.data_path else "XYZ"[k.array_index],
                start=round(ys[0] * u, 3), lowest=round(min(ys) * u, 3), highest=round(max(ys) * u, 3), unit="degrees" if ang else "times size" if "scale" in k.data_path else "studs", seconds=round((p[-1].co[0] - p[0].co[0]) / 30, 2), plays="on use" if o.get("oneshot") else "loop"))
    json.dump(rows, open(os.path.join(MAN, ID + ".motion.json"), "w"))
    arm = [o for o in src if o.type == "ARMATURE"]
    solid = [o for o in mv if o.type != "ARMATURE" and any(("location" in k.data_path or "rotation" in k.data_path) for k in curves(o))]
    if not (arm or solid): return
    # one bone per moving part, parts pinned to bones: the form Roblox animations need
    def carrier(o):
        while o and o not in solid: o = o.parent
        return o
    ad = bpy.data.armatures.new(ID + "_RIG"); rig = bpy.data.objects.new(ID + "_RIG", ad); c.objects.link(rig); bpy.context.view_layer.objects.active = rig; bpy.ops.object.mode_set(mode="EDIT"); rest = {}
    rb = ad.edit_bones.new("Root"); rb.head, rb.tail = (0, 0, 0), (0, 0, 1); names = {}
    for o in solid: l, r, _ = o.matrix_world.decompose(); rest[o] = Matrix.LocRotScale(l, r, None); b = ad.edit_bones.new(clean(o.name).replace("WATERPARK_PART", ID)[:60]); b.head, b.tail = (0, 0, 0), (0, 1, 0); b.matrix = rest[o]; b.parent = rb; names[o] = b.name
    owner = {}                                              # mats that already bend keep their own bones
    for a in arm:
        for b0 in a.data.bones:
            b = ad.edit_bones.new(b0.name if len(arm) == 1 else a.name.split("_")[-2] + "_" + b0.name); b.head, b.tail = (0, 0, 0), (0, b0.length, 0); b.matrix = (a.matrix_world @ b0.matrix_local).normalized(); b.parent = rb; owner[(a, b0.name)] = (b.name, b.matrix.copy())
    bpy.ops.object.mode_set(mode="OBJECT"); end = min(361, max(round(k.keyframe_points[-1].co[0]) for o in mv for k in curves(o))); prev = {}
    for fr in [*range(1, end, 2), end]:
        s.frame_set(fr)
        T = [(names[o], rest[o], o.matrix_world) for o in solid] + [(n, m, a.matrix_world @ a.pose.bones[b].matrix) for (a, b), (n, m) in owner.items()]
        for n, r0, w in T:
            l, q, _ = w.decompose(); B = r0.inverted() @ Matrix.LocRotScale(l, q, None); pb = rig.pose.bones[n]; pb.rotation_mode = "QUATERNION"; pb.location, qq = B.to_translation(), B.to_quaternion()
            if n in prev: qq.make_compatible(prev[n])
            pb.rotation_quaternion = prev[n] = qq; pb.keyframe_insert("location", frame=fr); pb.keyframe_insert("rotation_quaternion", frame=fr)
    s.frame_set(1); E = [rig]
    for o, q in parts:
        if "_COL" in q.name: continue
        k = q.copy(); k.data = q.data.copy(); k.name = q.name + "_R"; c.objects.link(k); k.data.transform(q.matrix_world); k.matrix_world = Matrix(); am = next((m.object for m in o.modifiers if m.type == "ARMATURE"), None)
        if am:
            for g in o.vertex_groups:
                if (am, g.name) not in owner: continue
                vg = k.vertex_groups.new(name=owner[(am, g.name)][0])
                for i, v in enumerate(q.data["vids"]):
                    for e in o.data.vertices[v].groups:
                        if e.group == g.index and e.weight > 0: vg.add([i], e.weight, "REPLACE")
        else: h = carrier(o); k.vertex_groups.new(name=names[h] if h else "Root").add(range(len(k.data.vertices)), 1, "REPLACE")
        k.parent = rig; m = k.modifiers.new("Rig", "ARMATURE"); m.object = rig; E.append(k)
    s.frame_start, s.frame_end = 1, end; write(os.path.join(ANIM, ID + "_RIG.fbx"), E, True, end)

if __name__ == "__main__":
    A = sys.argv[sys.argv.index("--") + 1:]
    if A[0] == "textures": textures(); sys.exit()
    J = json.load(open(SPOT)); CELLS, SOLO, DONE = J["cells"], {k[3:]: v for k, v in J["solo"].items()}, {}
    if A[0] == "assets":
        for f in sorted(glob.glob(os.path.join(BL, "Individual_Assets", "*.blend"))):
            if len(A) == 1 or os.path.basename(f)[:-6] in A: asset(f)
    if A[0] == "island":
        bpy.ops.wm.open_mainfile(filepath=os.path.join(BL, "Master_Island.blend")); s = bpy.context.scene; s.frame_set(1); c = bpy.data.collections.new("EXPORT"); s.collection.children.link(c); home = {}
        for n in ("ENVIRONMENT", "BRIDGES", "WATER_SYSTEM", "WATER_ACTIVITIES", "OBBY", "SOCIAL_ZONES", "INTERACTIVE_OBJECTS", "DECORATION"):
            for o in bpy.data.collections[n].objects:
                if o.name.startswith("WATERPARK") and o.type == "MESH": home[o] = n
        ids = lambda o: re.match(r"(.+?_V01)", o.name)[1]; by = {ids(o): n for o, n in home.items()}
        for o in bpy.data.collections["COLLISION_MESHES"].objects: home[o] = home.get(o.parent) or by.get(ids(o)) or "ENVIRONMENT"
        for n in dict.fromkeys(home.values()): write(os.path.join(FBX, "Environment", "Combined_Island", f"WATERPARK_ISLAND_{n}.fbx"), [q for _, q in flat([o for o in home if home[o] == n], c)])
