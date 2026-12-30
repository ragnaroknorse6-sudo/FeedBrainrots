"""Re-import every FBX, report the numbers, then bend the joints and render. blender -b --python check.py -- out_folder"""
import math, os, sys
import bpy, numpy as np
from mathutils import Euler, Vector
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib
out = sys.argv[-1]
LIMIT = {"Egg": 1500, "Baby": 4500, "Grown": 4500, "Apex": 10000}
POSE = {"HeadBone": (10, 25), "JawBone": (14, 0), "SpineBone": (0, 14), "LeftFrontLeg": (-60, 0), "LeftFrontFoot": (-25, 0), "RightFrontLeg": (30, 0),
        "RightFrontFoot": (-25, 0), "LeftBackLeg": (-30, 0), "LeftBackFoot": (15, 0), "RightBackLeg": (25, 0), "RightBackFoot": (-15, 0), "TailBone": (0, 25)}
for i, (label, h) in enumerate((("Egg", 3.0), ("Baby", 2.5), ("Grown", 3.5), ("Apex", 5.0)), 1):
    lib.reset()
    bpy.ops.import_scene.fbx(filepath=os.path.join(lib.ROOT, f"Stage{i}_{label}", f"Cometclaw_{label}.fbx"), global_scale=100)  # undoes the locked 0.01 export scale
    objs = list(bpy.context.scene.objects)
    rig = next(o for o in objs if o.type == "ARMATURE")
    ms = [o for o in objs if o.type == "MESH"]
    bpy.context.view_layer.update()
    pts = np.array([o.matrix_world @ v.co for o in ms for v in o.data.vertices])
    most = max(len([g for g in v.groups if g.weight > 0]) for o in ms for v in o.data.vertices)
    least = min(sum(g.weight for g in v.groups) for o in ms for v in o.data.vertices)
    n = lib.tris(ms)
    print("CHECK", label, "bones", len(rig.data.bones), "tris", n, "OK" if n <= LIMIT[label] else "OVER", "size", np.ptp(pts, axis=0).round(2), "floor", pts[:, 2].min().round(3),
          "weights", most, round(least, 3), "atts", {o.name: tuple(round(c, 2) for c in o.matrix_world.translation) for o in objs if "Attachment" in o.name})
    if label == "Egg":
        continue
    bpy.ops.wm.open_mainfile(filepath=os.path.join(lib.ROOT, f"Stage{i}_{label}", f"Cometclaw_{label}.blend"))
    rig = next(o for o in bpy.context.scene.objects if o.type == "ARMATURE")
    face = next(o for o in bpy.context.scene.objects if o.name == "MouthAttachment").matrix_world.translation.copy()
    lib.preview(os.path.join(out, "face_" + label), face + Vector((0, 0, 0.05 * h)), h * 0.26, views=("front", "iso"), res=500)
    for name, (rx, rz) in POSE.items():  # turn about the world axes, whatever the bone roll is
        pb = rig.pose.bones[name]
        r = Euler((math.radians(rx), 0, math.radians(rz))).to_matrix().to_4x4()
        base = pb.bone.matrix_local.to_3x3().to_4x4()
        pb.rotation_mode = "QUATERNION"
        pb.rotation_quaternion = (base.inverted() @ r @ base).to_quaternion()
    lib.preview(os.path.join(out, "pose_" + label), (0, 0, h / 2), h * 1.05, views=("front", "right", "iso"), res=500)
