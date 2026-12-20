# Saves QueenBee.blend and QueenBee_Parts.fbx. Exec in Blender after build.py and studio.py.
import bpy

ROOT = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/QueenBee"
scene = bpy.data.scenes["QueenBee"]
bpy.context.window.scene = scene
for o in scene.objects:
    o.hide_render = False
    o.select_set(o.name in bpy.data.collections["COL_QueenBee"].objects)
bpy.ops.export_scene.fbx(filepath=ROOT + "/QueenBee_Parts.fbx", use_selection=True,
                         object_types={"MESH", "EMPTY"}, path_mode="COPY", embed_textures=True,
                         mesh_smooth_type="FACE", add_leaf_bones=False, bake_anim=False)
# writes this scene only, so anything else open in Blender stays out of the file
bpy.data.libraries.write(ROOT + "/QueenBee.blend", {scene}, fake_user=True)
result = {"saved": ROOT}
