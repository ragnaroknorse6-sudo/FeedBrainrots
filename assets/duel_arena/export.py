"""One FBX per module, one material per mesh (<module>__<Material>), 1 unit = 1 stud.
Settings follow assets/waterpark/export_fbx.py. Adds each part's centre and size to manifest.json."""
import os, json, glob
import bpy, bmesh
from mathutils import Vector
from dlib import MODULES, OUT, HERE

FBX = os.path.join(OUT, "03_FBX")


def split(name):
    """Meshes of one module, one per material. One-sided water gets its back face here."""
    me = MODULES[name]
    both = name == "POOL_WATER" or name.startswith("SLIDE_") and name.endswith("_WATER")
    out = []
    for i, mat in enumerate(me.materials):
        bm = bmesh.new()
        bm.from_mesh(me)
        bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.material_index != i], context="FACES")
        if not bm.faces:
            bm.free()
            continue
        for f in bm.faces:
            f.material_index = 0
        if both:
            back = bmesh.ops.duplicate(bm, geom=bm.faces[:])["geom"]
            bmesh.ops.reverse_faces(bm, faces=[g for g in back if isinstance(g, bmesh.types.BMFace)])
        bmesh.ops.triangulate(bm, faces=bm.faces[:])
        m = bpy.data.meshes.new(f"{name}__{mat.name}")
        bm.to_mesh(m)
        bm.free()
        m.materials.append(mat)
        out.append(m)
    return out


def run(used):
    os.makedirs(FBX, exist_ok=True)
    for f in glob.glob(os.path.join(FBX, "*.fbx")):
        os.remove(f)
    col = bpy.data.collections.new("EXPORT")
    bpy.context.scene.collection.children.link(col)
    man = json.load(open(os.path.join(HERE, "manifest.json")))
    biggest, kit = ("", 0), []
    for name in used:
        objs, parts = [], {}
        for m in split(name):
            o = bpy.data.objects.new(m.name, m)
            col.objects.link(o)
            objs.append(o)
            lo = [min(v.co[i] for v in m.vertices) for i in range(3)]
            hi = [max(v.co[i] for v in m.vertices) for i in range(3)]
            n = len(m.polygons)
            assert n < 18000, (m.name, n)
            if n > biggest[1]:
                biggest = (m.name, n)
            parts[m.name] = dict(triangles=n, centre=[round((a + b) / 2, 3) for a, b in zip(lo, hi)],
                                 size=[round(b - a, 3) for a, b in zip(lo, hi)])
        bpy.context.view_layer.update()
        for o in bpy.context.view_layer.objects:
            o.select_set(False)
        for o in objs:
            o.select_set(True)
        bpy.ops.export_scene.fbx(filepath=os.path.join(FBX, name + ".fbx"), use_selection=True, object_types={"MESH"},
                                 apply_scale_options="FBX_SCALE_UNITS", axis_forward="Z", axis_up="Y",
                                 mesh_smooth_type="OFF", add_leaf_bones=False, bake_anim=False)
        man["modules"][name]["parts"] = parts
        kit += objs
    # Every piece in one file, for a single Studio import. No materials: studio/PlaceArena sets the colours.
    for o in bpy.context.view_layer.objects:
        o.select_set(o in kit)
    bpy.ops.export_scene.gltf(filepath=os.path.join(OUT, "03_FBX", "DUEL_KIT.glb"), export_format="GLB", use_selection=True,
                              export_materials="NONE", export_animations=False, export_yup=True)
    for o in kit:
        m = o.data
        bpy.data.objects.remove(o)
        bpy.data.meshes.remove(m)
    man["fbx"] = "03_FBX/<module>.fbx; axis_forward Z, axis_up Y; part 'centre' is in Blender axes relative to the module origin"
    json.dump(man, open(os.path.join(HERE, "manifest.json"), "w"), indent=1)
    print("EXPORT", len(used), "fbx, biggest part", biggest)
