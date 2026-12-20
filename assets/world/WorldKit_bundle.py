# Exports the pieces the Studio world uses as one FBX (WorldKit_bundle.fbx), so
# Studio imports them in one go. Every piece keeps its own origin and its mesh
# names "<Piece>_<Colour>", which the Studio assembly groups by.
#
#   blender --background WorldKit.blend --python WorldKit_bundle.py

import bpy
import os

DIR = os.path.dirname(bpy.data.filepath)
PIECES = (
    "Hub_Base", "Arena_Base", "Plot_Pad", "Treadmill_Slow", "Treadmill_Fast", "Treadmill_Turbo",
    "SpinStage", "LaunchPad", "Void_Swirl", "Void_CloudSea", "Cloud_A", "Cloud_B", "Cloud_C",
    "Cloud_D", "FloatRock_A", "FloatRock_B", "FloatRock_C", "Crystal_Pink", "Crystal_Cyan",
    "Flag_Red", "Flag_Blue",
)

kit = bpy.data.scenes["WorldKit"]
window = bpy.context.window_manager.windows[0]
window.scene = kit

selected = 0
for o in kit.collection.all_objects:
    o.select_set(False)
for name in PIECES:
    for o in bpy.data.collections["WK_" + name].objects:
        o.select_set(True)
        window.view_layer.objects.active = o
        selected += 1

bpy.ops.export_scene.fbx(
    filepath=os.path.join(DIR, "WorldKit_bundle.fbx"), use_selection=True, object_types={'MESH'},
    apply_unit_scale=True, apply_scale_options="FBX_SCALE_UNITS", axis_forward="-Z", axis_up="Y",
    bake_space_transform=True, mesh_smooth_type="FACE", add_leaf_bones=False, bake_anim=False)
print("BUNDLE_MESHES", selected)
