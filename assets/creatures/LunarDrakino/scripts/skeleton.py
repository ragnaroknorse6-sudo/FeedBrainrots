"""Put the Master_Quadruped skeleton into a processed model and write the FBX UniRig skins.
blender -b <model.blend> --python skeleton.py -- baby|grown|apex"""

import os
import sys

import bpy
from mathutils import Vector

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib

STAGE = sys.argv[sys.argv.index("--") + 1]

# joint positions in studs (x = the dragon's left, -y = forward), read off the model's profile renders
J = {
    "baby": dict(root=(0, 0, 0), hip=(0, 0.20, 0.62), chest=(0, -0.12, 1.12), neck=(0, -0.20, 1.55), crown=(0, -0.35, 2.55),
                 jaw=(0, -0.28, 1.75), chin=(0, -0.85, 1.66), tail=(0, 0.45, 0.45), tailtip=(-0.90, 1.05, 0.50),
                 fs=(0.34, -0.30, 0.82), fa=(0.40, -0.48, 0.24), ft=(0.42, -0.78, 0.06),
                 bs=(0.42, 0.20, 0.60), ba=(0.55, 0.12, 0.22), bt=(0.60, -0.20, 0.06),
                 w0=(0.30, 0.02, 1.18), w1=(0.95, 0.02, 1.42), w2=(1.55, 0.02, 1.18)),
    "grown": dict(root=(0, 0, 0), hip=(0, -0.25, 1.55), chest=(0, -1.05, 2.15), neck=(0, -1.25, 2.75), crown=(0, -1.55, 3.90),
                  jaw=(0, -1.62, 3.48), chin=(0, -2.30, 3.25), tail=(0, 0.15, 1.35), tailtip=(-0.90, 1.95, 0.60),
                  fs=(0.52, -1.20, 1.80), fa=(0.62, -1.48, 0.55), ft=(0.66, -1.90, 0.10),
                  bs=(0.52, -0.20, 1.40), ba=(0.68, 0.18, 0.60), bt=(0.72, -0.45, 0.10),
                  w0=(0.40, -0.65, 2.55), w1=(1.55, -0.45, 3.30), w2=(2.65, -0.45, 2.10)),
    "apex": dict(root=(0, 0, 0), hip=(0, -0.25, 2.05), chest=(0, -1.35, 2.85), neck=(0, -1.65, 3.70), crown=(0, -2.10, 5.20),
                 jaw=(0, -2.20, 4.55), chin=(0, -3.00, 4.30), tail=(0, 0.25, 1.80), tailtip=(-1.30, 2.60, 0.60),
                 fs=(0.68, -1.55, 2.35), fa=(0.80, -1.90, 0.80), ft=(0.85, -2.45, 0.15),
                 bs=(0.68, -0.10, 1.90), ba=(0.88, 0.30, 0.85), bt=(0.95, -0.35, 0.15),
                 w0=(0.55, -0.80, 3.45), w1=(2.30, -0.40, 4.40), w2=(4.10, -0.30, 2.70)),
}[STAGE]

mesh = next(o for o in bpy.context.scene.objects if o.type == "MESH")
arm = bpy.data.armatures.new("Master_Quadruped")
rig = bpy.data.objects.new("Master_Quadruped", arm)
bpy.context.scene.collection.objects.link(rig)
bpy.context.view_layer.objects.active = rig
bpy.ops.object.mode_set(mode="EDIT")


def bone(name, head, tail, parent=None):
    b = arm.edit_bones.new(name)
    b.head, b.tail = head, tail
    if parent:
        b.parent = arm.edit_bones[parent]


def side(p, s):
    return (p[0] * s, p[1], p[2])


bone("RootBone", J["root"], (0, 0, J["hip"][2] * 0.4))
bone("HipBone", J["hip"], Vector(J["hip"]).lerp(Vector(J["chest"]), 0.5), "RootBone")
bone("SpineBone", Vector(J["hip"]).lerp(Vector(J["chest"]), 0.5), J["neck"], "HipBone")
bone("HeadBone", J["neck"], J["crown"], "SpineBone")
bone("JawBone", J["jaw"], J["chin"], "HeadBone")
bone("TailBone", J["tail"], J["tailtip"], "HipBone")
for label, s in (("Left", 1), ("Right", -1)):
    bone(label + "FrontLeg", side(J["fs"], s), side(J["fa"], s), "SpineBone")
    bone(label + "FrontFoot", side(J["fa"], s), side(J["ft"], s), label + "FrontLeg")
    bone(label + "BackLeg", side(J["bs"], s), side(J["ba"], s), "HipBone")
    bone(label + "BackFoot", side(J["ba"], s), side(J["bt"], s), label + "BackLeg")
    bone(label + "Wing1", side(J["w0"], s), side(J["w1"], s), "SpineBone")
    bone(label + "Wing2", side(J["w1"], s), side(J["w2"], s), label + "Wing1")
bpy.ops.object.mode_set(mode="OBJECT")
assert len(arm.bones) == 18

mesh.parent = rig
mesh.modifiers.new("Armature", "ARMATURE").object = rig
# UniRig's extractor wants vertex groups present; it replaces the weights
for b in arm.bones:
    mesh.vertex_groups.new(name=b.name)
mesh.vertex_groups["SpineBone"].add(range(len(mesh.data.vertices)), 1.0, "REPLACE")

folder = os.path.dirname(bpy.data.filepath)
os.makedirs(os.path.join(lib.ROOT, "raw"), exist_ok=True)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(folder, f"LunarDrakino_{STAGE.title()}.blend"))
bpy.ops.export_scene.fbx(filepath=os.path.join(lib.ROOT, "raw", f"{STAGE}_skeleton.fbx"), add_leaf_bones=False, bake_anim=False)
