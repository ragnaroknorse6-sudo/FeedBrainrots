"""Re-import every exported FBX and report bones, tris, height, attachments and clip lengths."""
import glob, os, bpy
root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
for path in sorted(glob.glob(os.path.join(root, "Stage*", "*.fbx")) + glob.glob(os.path.join(root, "Stage*", "animations", "*.fbx"))):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=path)
    objs = list(bpy.context.scene.objects)
    rig = next((o for o in objs if o.type == "ARMATURE"), None)
    meshes = [o for o in objs if o.type == "MESH"]
    name = os.path.basename(path)[:-4]
    if "animations" in path:
        a = rig.animation_data.action if rig and rig.animation_data else None
        print("CLIP", name, len(rig.data.bones), tuple(int(x) for x in a.frame_range) if a else None)
    else:
        bpy.context.view_layer.update()
        zs = [(o.matrix_world @ v.co).z for o in meshes if not o.name.startswith(("Head", "Orbit")) for v in o.data.vertices]
        print("MODEL", name, "bones", len(rig.data.bones), "tris", sum(len(p.vertices) - 2 for o in meshes for p in o.data.polygons),
              "height", round(max(zs) - min(zs), 3), "atts", sum("Attachment" in o.name for o in objs))
