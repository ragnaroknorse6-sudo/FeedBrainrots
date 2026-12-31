"""Re-import every FBX, report the numbers, then bend the joints and render. blender -b --python check.py -- out_folder"""
import math, os, sys
import bpy, numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib
out = sys.argv[-1]
LIMIT = {"Egg": 1500, "Baby": 4500, "Grown": 4500, "Apex": 10000}
POSE = {"HeadBone": (10, 35, 0), "JawBone": (-14, 0, 0), "SpineBone": (0, 18, 0), "LeftArm": (-50, 0, 0), "LeftForearm": (-40, 0, 0), "RightArm": (30, 0, 0),
        "RightForearm": (-25, 0, 0), "LeftLeg": (-35, 0, 0), "LeftShin": (45, 0, 0), "RightLeg": (25, 0, 0), "RightShin": (20, 0, 0), "RightFoot": (-20, 0, 0), "TailBone": (15, 0, 0)}
for i, (label, h) in enumerate((("Egg", 3.0), ("Baby", 2.5), ("Grown", 4.0), ("Apex", 6.0)), 1):
    lib.reset()
    bpy.ops.import_scene.fbx(filepath=os.path.join(lib.ROOT, f"Stage{i}_{label}", f"OrreryForgemaster_{label}.fbx"), global_scale=100)  # undoes the locked 0.01 export scale
    objs = list(bpy.context.scene.objects)
    rig = next(o for o in objs if o.type == "ARMATURE")
    ms = [o for o in objs if o.type == "MESH"]
    bpy.context.view_layer.update()
    pts = np.array([o.matrix_world @ v.co for o in ms if o.name != "LooseBolt" for v in o.data.vertices])
    rigid = all(len([g for g in v.groups if g.weight > 0]) == 1 and max(g.weight for g in v.groups) > 0.999 for o in ms for v in o.data.vertices)
    n = lib.tris(ms)
    print("CHECK", label, "bones", len(rig.data.bones), "tris", n, "OK" if n <= LIMIT[label] else "OVER", "size", np.ptp(pts, axis=0).round(2), "floor", pts[:, 2].min().round(3),
          "rigid", rigid, "parts", [o.name for o in ms], "atts", sorted(o.name for o in objs if "Attachment" in o.name))
    if label == "Egg":
        continue
    # FBX carries no glow setup, so the pose pictures come from the .blend
    bpy.ops.wm.open_mainfile(filepath=os.path.join(lib.ROOT, f"Stage{i}_{label}", f"OrreryForgemaster_{label}.blend"))
    rig = next(o for o in bpy.context.scene.objects if o.type == "ARMATURE")
    # turn about the world axes, whatever the bone roll is
    from mathutils import Euler, Matrix
    for name in [b.name for b in rig.data.bones]:
        if name in POSE:
            pb = rig.pose.bones[name]
            r = Euler([math.radians(a) for a in (POSE[name][0], 0, POSE[name][1])]).to_matrix().to_4x4()
            base = pb.bone.matrix_local.to_3x3().to_4x4()
            pb.rotation_mode = "QUATERNION"
            pb.rotation_quaternion = (base.inverted() @ r @ base).to_quaternion()
    lib.preview(os.path.join(out, "pose_" + label), (0, 0, h / 2), h * 1.05, views=("front", "right", "iso"), res=640)
