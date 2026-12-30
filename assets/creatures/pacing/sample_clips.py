"""Sample every clip as per-bone local transforms for Roblox KeyframeSequences.

Studio's importer keeps Blender's bone axes, so a pose bone's matrix_basis is the Bone.Transform.
Run: blender -b -P sample_clips.py -- <Creature> <out.json>   (60 FPS clips; the _30 originals are skipped)
"""
import json
import os
import sys
from pathlib import Path

import bpy

WHO, OUT = sys.argv[sys.argv.index("--") + 1:]
ROOT = Path(__file__).resolve().parent.parent / WHO
LOOPED = {"Idle", "Walk", "Run", "Happy", "Egg_Idle"}
out = {}
for folder, label in (("Stage1_Egg", "Egg"), ("Stage2_Baby", "Baby"), ("Stage3_Grown", "Grown"), ("Stage4_Apex", "Apex")):
    name = f"{WHO}_{label}"
    bpy.ops.wm.open_mainfile(filepath=str(ROOT / folder / f"{name}.blend"))
    rig = next(o for o in bpy.data.objects if o.type == "ARMATURE")

    def flat(m):
        q = m.to_quaternion()
        return [round(v, 5) for v in (*m.to_translation(), q.x, q.y, q.z, q.w)]

    stage = {"rest": {}, "parent": {}, "atts": {}, "clips": {}}
    for b in rig.data.bones:
        stage["rest"][b.name] = flat(b.parent.matrix_local.inverted() @ b.matrix_local if b.parent else b.matrix_local)
        stage["parent"][b.name] = b.parent.name if b.parent else None
    rig.animation_data.action = None
    for pb in rig.pose.bones:
        pb.matrix_basis.identity()
    bpy.context.view_layer.update()
    for o in bpy.data.objects:
        if o.type == "EMPTY" and "Attachment" in o.name:
            bone = o.parent_bone or "RootBone"
            rest = rig.matrix_world @ rig.data.bones[bone].matrix_local
            stage["atts"][o.name] = {"bone": bone, "cf": flat(rest.inverted() @ o.matrix_world)}
    for action in bpy.data.actions:
        if not action.name.startswith(name + "_") or action.name.endswith("_30"):
            continue
        clip = action.name[len(name) + 1:]
        rig.animation_data.action = action
        if getattr(rig.animation_data, "action_slot", 1) is None:
            rig.animation_data.action_slot = action.slots[0]
        first, last = (int(v) for v in action.frame_range)
        frames = []
        for f in range(first, last + 1):
            bpy.context.scene.frame_set(f)
            frames.append({pb.name: flat(pb.matrix_basis) for pb in rig.pose.bones})
        stage["clips"][clip] = {"loop": clip in LOOPED, "frames": frames, "first": first,
                                "markers": {m.name: m.frame for m in action.pose_markers}}
    out[label] = stage
    print("STAGE", label, len(stage["rest"]), "bones", len(stage["clips"]), "clips", list(stage["atts"]),
          {k: (len(c["frames"]), c["markers"]) for k, c in stage["clips"].items()})
json.dump(out, open(OUT, "w"))
