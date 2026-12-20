"""Export the rig, its meshes and all six animations as one FBX, then re-import it to check it.

Run inside Blender after rig.py and anim.py. Saves the .blend too.
"""
import bpy

OUT = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/SunMoonKing"
PATH = f"{OUT}/SunMoonKing_Animated.fbx"
col = bpy.data.collections["COL_SunMoonKing_Rig"]
arm = bpy.data.objects["SunMoonKing_Rig"]
sc = bpy.data.scenes["Scene"]
bpy.context.window.scene = sc

# export from the bind pose
arm.animation_data.action = None
for pb in arm.pose.bones:
    pb.matrix_basis.identity()
sc.frame_set(0)

bpy.ops.object.select_all(action="DESELECT")
for o in col.objects:
    o.hide_set(False)
    o.select_set(True)
bpy.context.view_layer.objects.active = arm
bpy.ops.export_scene.fbx(
    filepath=PATH, use_selection=True, global_scale=0.01, apply_unit_scale=True,
    apply_scale_options="FBX_SCALE_ALL", object_types={"ARMATURE", "MESH"}, mesh_smooth_type="FACE",
    use_mesh_modifiers=True, add_leaf_bones=False, path_mode="COPY", embed_textures=True,
    bake_anim=True, bake_anim_use_all_actions=True, bake_anim_use_nla_strips=False,
    bake_anim_force_startend_keying=True, bake_anim_simplify_factor=0.0)
bpy.ops.object.select_all(action="DESELECT")

# ---- round trip: import into a throwaway scene and compare
before = {k: set(getattr(bpy.data, k).keys()) for k in ("objects", "meshes", "armatures", "actions", "materials")}
tmp = bpy.data.scenes.new("SMK_Check")
bpy.context.window.scene = tmp
bpy.ops.import_scene.fbx(filepath=PATH)
new_obs = [bpy.data.objects[n] for n in set(bpy.data.objects.keys()) - before["objects"]]
new_actions = sorted(set(bpy.data.actions.keys()) - before["actions"])
imp_arm = next(o for o in new_obs if o.type == "ARMATURE")
bpy.context.view_layer.update()
zs = [(o.matrix_world @ v.co).z for o in new_obs if o.type == "MESH" for v in o.data.vertices]
unit = 100.0   # the file is written in cm (1 cm = 1 stud in Roblox); Blender reads it back in metres
report = {"meshes": sum(o.type == "MESH" for o in new_obs), "bones": len(imp_arm.data.bones),
          "height": round((max(zs) - min(zs)) * unit, 2), "animations": {}}
for name in new_actions:
    action = bpy.data.actions[name]
    imp_arm.animation_data.action = action
    imp_arm.animation_data.action_slot = action.slots[0]
    lo, hi = action.frame_range
    peak = 0.0
    for f in range(int(lo), int(hi) + 1):
        tmp.frame_set(f)
        bpy.context.view_layer.update()
        peak = max(peak, (imp_arm.matrix_world @ imp_arm.pose.bones["Body"].head).z)
    report["animations"][name] = {"frames": int(hi - lo), "body_peak_studs": round(peak * unit, 2)}

bpy.context.window.scene = sc
bpy.data.scenes.remove(tmp)
for kind, names in before.items():
    data = getattr(bpy.data, kind)
    for n in set(data.keys()) - names:
        data.remove(data[n])

# ---- one animation per file, for Studio's Animation Editor (it imports one clip at a time)
import os
os.makedirs(f"{OUT}/anim", exist_ok=True)
bpy.ops.object.select_all(action="DESELECT")
arm.select_set(True)
bpy.context.view_layer.objects.active = arm
for clip in ("Idle", "Walk", "Run", "Eat", "Happy", "Jump"):
    action = bpy.data.actions[clip]
    arm.animation_data.action = action
    arm.animation_data.action_slot = action.slots[0]
    sc.frame_start, sc.frame_end = 0, int(action.frame_range[1])
    bpy.ops.export_scene.fbx(
        filepath=f"{OUT}/anim/SunMoonKing_{clip}.fbx", use_selection=True, global_scale=0.01,
        apply_unit_scale=True, apply_scale_options="FBX_SCALE_ALL", object_types={"ARMATURE"},
        add_leaf_bones=False, bake_anim=True, bake_anim_use_all_actions=False,
        bake_anim_use_nla_strips=False, bake_anim_force_startend_keying=True,
        bake_anim_simplify_factor=0.0)
bpy.ops.object.select_all(action="DESELECT")

# leave the file showing Idle on the rig
idle = bpy.data.actions["Idle"]
arm.animation_data.action = idle
arm.animation_data.action_slot = idle.slots[0]
sc.frame_start, sc.frame_end = 0, 120
sc.frame_set(0)
bpy.ops.wm.save_mainfile()
result = report
