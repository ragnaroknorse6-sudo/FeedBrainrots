import bpy, math, sys
from pathlib import Path
src = Path.home() / ".claude/skills/roblox-vfx/sim/meshes"
bpy.ops.wm.read_factory_settings(use_empty=True)
for i, n in enumerate("crater_rim dome plane rock_0 rock_1 rock_2 rock_3 rock_4 star5".split()):
    bpy.ops.object.select_all(action="DESELECT")
    bpy.ops.wm.obj_import(filepath=str(src / f"{n}.obj"), forward_axis="NEGATIVE_Z", up_axis="Y")
    o = bpy.context.selected_objects[0]
    bpy.context.view_layer.objects.active = o
    o.rotation_euler[2] += math.pi
    bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
    o.name = o.data.name = "SD_" + n
    o.data.materials.clear()
    o.location.x = i * 4
bpy.ops.export_scene.fbx(filepath=sys.argv[-1], object_types={"MESH"}, axis_forward="-Z", axis_up="Y", apply_unit_scale=True,
    apply_scale_options="FBX_SCALE_NONE", bake_space_transform=True, mesh_smooth_type="FACE", path_mode="STRIP")
print("OBJECTS", len(bpy.data.objects))
