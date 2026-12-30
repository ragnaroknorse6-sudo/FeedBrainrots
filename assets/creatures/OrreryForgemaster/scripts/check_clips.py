"""Import every animation FBX again and compare it with the .blend: bones, length and pose on every fifth frame."""
import glob
import os
import sys

import bpy

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib

total = bad = 0
for folder in sorted(glob.glob(os.path.join(lib.ROOT, "Stage*"))):
    blend = glob.glob(os.path.join(folder, "OrreryForgemaster_*.blend"))[0]
    bpy.ops.wm.open_mainfile(filepath=blend)
    rig = next(o for o in bpy.data.objects if o.type == "ARMATURE")
    for path in sorted(glob.glob(os.path.join(folder, "animations", "*.fbx"))):
        name = os.path.basename(path)[:-4]
        act = bpy.data.actions[name]
        old, acts = set(bpy.data.objects), set(bpy.data.actions)
        bpy.ops.import_scene.fbx(filepath=path, global_scale=100, anim_offset=0)
        new = next(o for o in bpy.data.objects if o not in old and o.type == "ARMATURE")
        rig.animation_data.action = act
        if rig.animation_data.action_slot is None:
            rig.animation_data.action_slot = act.slots[0]
        a, b = (int(x) for x in act.frame_range)
        c, d = new.animation_data.action.frame_range
        worst = 0
        for f in range(a, b + 1, 5):
            bpy.context.scene.frame_set(f)
            for pb in rig.pose.bones:
                p = new.matrix_world @ new.pose.bones[pb.name].head
                worst = max(worst, (p - pb.head).length)
        ok = worst < 0.01 and len(new.data.bones) == len(rig.data.bones) and round(d - c) == b - a
        total += 1
        bad += not ok
        if not ok:
            print("BAD", name, len(new.data.bones), (a, b), (c, d), round(worst, 3))
        bpy.data.objects.remove(new)
        for x in set(bpy.data.actions) - acts:
            bpy.data.actions.remove(x)
print("CHECKED", total, "BAD", bad)
