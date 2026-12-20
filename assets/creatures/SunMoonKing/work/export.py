"""Make Roblox parts (one mesh per colour) from the detailed model, export FBX, save the .blend.

Run inside Blender after build.py. The detailed model is left as it is.
"""
import bpy, bmesh, os
from mathutils import Vector

OUT = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/SunMoonKing"
NAME = "SunMoonKing"

# material -> Roblox part name
PART_OF = {
    "Gold": "Gold", "GoldSoft": "Gold", "GoldOrnament": "Gold",
    "SunFabric": "SunFabric", "MoonVelvet": "MoonFabric", "CreamFabric": "CreamFabric",
    "SunSkin": "SunSkin", "SunFace": "SunFace", "IvorySkin": "IvorySkin", "MoonHood": "MoonHood",
    "IvoryOrnament": "IvoryTrim", "EyeWhite": "EyeWhite", "Teeth": "EyeWhite", "Glint": "EyeWhite",
    "Iris": "Iris", "Pupil": "Dark", "FaceLine": "Dark", "BrowSun": "BrowSun", "BrowMoon": "BrowMoon",
    "BlushSun": "BlushSun", "BlushMoon": "BlushMoon", "MouthDark": "Mouth", "Tongue": "Tongue",
    "SunCore": "SunCore", "SunRay": "SunRays", "MoonGlow": "MoonOrb",
}
# triangle budget per part (Roblox allows 20,000 per mesh); parts not listed are kept whole up to 800
BUDGET = {"Gold": 14000, "SunFabric": 3200, "MoonFabric": 3200, "IvoryTrim": 3000, "CreamFabric": 700,
          "SunSkin": 2400, "SunFace": 2400, "IvorySkin": 2400, "MoonHood": 1800, "Dark": 1400,
          "EyeWhite": 600, "Iris": 250, "SunCore": 700, "SunRays": 600, "MoonOrb": 700}

old = bpy.data.collections.get("COL_SunMoonKing_Export")
if old:
    for o in list(old.objects):
        me = o.data
        bpy.data.objects.remove(o, do_unlink=True)
        bpy.data.meshes.remove(me)
    bpy.data.collections.remove(old)
col = bpy.data.collections.new("COL_SunMoonKing_Export")
bpy.context.scene.collection.children.link(col)

bpy.context.view_layer.update()
dg = bpy.context.evaluated_depsgraph_get()
buckets = {}
for ob in list(bpy.data.collections["COL_SunMoonKing"].all_objects):
    if ob is None or ob.type != "MESH" or not ob.name.startswith("SMK_") or ob.name.startswith("SMK_Hidden"):
        continue
    ev = ob.evaluated_get(dg)
    me = ev.to_mesh()
    remap = {}
    for poly in me.polygons:
        mat = me.materials[poly.material_index].name.replace("SMK_", "")
        verts, faces, index = buckets.setdefault(PART_OF[mat], ([], [], {}))
        face = []
        for vi in poly.vertices:
            key = (ob.name, vi)
            if key not in index:
                index[key] = len(verts)
                verts.append(ob.matrix_world @ me.vertices[vi].co)
            face.append(index[key])
        faces.append(face)
    ev.to_mesh_clear()

parts = []
for part, (verts, faces, _) in sorted(buckets.items()):
    src = bpy.data.materials["SMK_" + next(k for k, v in PART_OF.items() if v == part)]
    me = bpy.data.meshes.new(f"{NAME}_{part}")
    me.from_pydata([tuple(v) for v in verts], [], faces)
    me.update()
    me.materials.append(src)
    ob = bpy.data.objects.new(f"{NAME}_{part}", me)
    col.objects.link(ob)
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.triangulate(bm, faces=bm.faces)
    bm.to_mesh(me)
    bm.free()
    budget = BUDGET.get(part, 800)
    if len(me.polygons) > budget:
        mod = ob.modifiers.new("Decimate", "DECIMATE")
        mod.ratio = budget / len(me.polygons)
        dg = bpy.context.evaluated_depsgraph_get()
        low = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
        ob.modifiers.clear()
        ob.data = low
        bpy.data.meshes.remove(me)
        low.name = f"{NAME}_{part}"
    # smooth, but keep the hard edges of spikes, stars and rays
    ob.data.shade_smooth()
    ob.data.set_sharp_from_angle(angle=0.75)
    parts.append(ob)

stats = {o.name: len(o.data.polygons) for o in parts}

bpy.ops.object.select_all(action="DESELECT")
for o in parts:
    o.select_set(True)
bpy.context.view_layer.objects.active = parts[0]
bpy.ops.export_scene.fbx(filepath=f"{OUT}/{NAME}_Parts.fbx", use_selection=True, global_scale=0.01,
                         apply_unit_scale=True, apply_scale_options="FBX_SCALE_ALL", object_types={"MESH"},
                         mesh_smooth_type="FACE", use_mesh_modifiers=True, add_leaf_bones=False,
                         path_mode="COPY", embed_textures=True)
bpy.ops.object.select_all(action="DESELECT")

result = {"parts": stats, "total_tris": sum(stats.values())}
