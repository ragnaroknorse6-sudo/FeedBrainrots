"""Render still frames of an animation for checking. Run inside Blender.

frames(action, [frame, ...], view, out_dir)
"""
import bpy

W = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/SunMoonKing/work"
ST = {}
exec(compile(open(f"{W}/studio.py", encoding="utf-8").read(), "studio.py", "exec"), ST)


def frames(action, numbers, view, out, scale=7.6, target=(0, 0, 3.4), res=(480, 560)):
    arm = bpy.data.objects["SunMoonKing_Rig"]
    arm.animation_data.action = bpy.data.actions[action] if action else None
    if action:      # Blender 5 actions are slotted: pick the slot explicitly
        arm.animation_data.action_slot = bpy.data.actions[action].slots[0]
    else:
        for pb in arm.pose.bones:
            pb.matrix_basis.identity()
    paths = []
    for n in numbers:
        path = f"{out}/{action or 'rest'}_{view}_{n:03d}.png"
        # The sheet scene's render can reuse a stale pose, so evaluate the frame in the main
        # scene and render that pose with the action detached.
        ad = arm.animation_data
        if action:
            ad.action = bpy.data.actions[action]
            ad.action_slot = ad.action.slots[0]
            bpy.data.scenes["Scene"].frame_set(n)
            bpy.context.view_layer.update()
            pose = [(pb, pb.location.copy(), pb.rotation_quaternion.copy()) for pb in arm.pose.bones]
            ad.action = None
            for pb, loc, rot in pose:
                pb.location, pb.rotation_quaternion = loc, rot
        ST["shot"](path, view, target, scale, res, skinned=True)
        paths.append(path)
    return paths
