"""Render every clip as frames. The Apex rings are turned here the way the game script will turn them.
blender -b <Stage>.blend --python video.py -- stage outdir [every nth frame] [size] [front|iso|side] [clip,clip]"""
import math
import os
import sys

import bpy
from mathutils import Matrix, Vector

args = sys.argv[sys.argv.index("--") + 1:] + [None] * 4
stage, out, nth, size, view, only = args[0], args[1], int(args[2] or 1), int(args[3] or 540), args[4] or "iso", args[5]
H = {"egg": 3.0, "baby": 2.5, "grown": 4.0, "apex": 6.0}[stage]
os.makedirs(out, exist_ok=True)
scene = bpy.context.scene
rig = next(o for o in scene.objects if o.type == "ARMATURE")
scene.render.engine = "BLENDER_EEVEE"
scene.eevee.taa_render_samples = 16
scene.render.resolution_x = scene.render.resolution_y = size
scene.view_settings.view_transform = "Standard"
world = bpy.data.worlds.new("v")
scene.world = world
world.use_nodes = True
world.node_tree.nodes["Background"].inputs["Color"].default_value = (0.05, 0.05, 0.065, 1)
for energy, rot in ((2.8, (50, 0, -30)), (1.6, (65, 0, 130)), (1.4, (75, 0, 60))):
    lamp = bpy.data.objects.new("s", bpy.data.lights.new("s", "SUN"))
    lamp.data.energy = energy
    lamp.rotation_euler = [math.radians(a) for a in rot]
    scene.collection.objects.link(lamp)
bpy.ops.mesh.primitive_plane_add(size=60, location=(0, 0, -0.003))
floor = bpy.context.object
mat = bpy.data.materials.new("floor")
mat.use_nodes = True
mat.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (0.10, 0.10, 0.12, 1)
mat.node_tree.nodes["Principled BSDF"].inputs["Roughness"].default_value = 1
floor.data.materials.append(mat)
cam = bpy.data.objects.new("c", bpy.data.cameras.new("c"))
cam.data.type = "ORTHO"
cam.data.ortho_scale = H * {"egg": 1.4, "baby": 1.75, "grown": 1.75, "apex": 1.75}[stage]
scene.collection.objects.link(cam)
scene.camera = cam
d = Vector({"iso": (-0.75, -1, 0.35), "front": (0, -1, 0.12), "side": (-1, 0, 0.12)}[view]).normalized()
cam.location = Vector((0, -0.08 * H, H * 0.58)) + d * 30
cam.rotation_euler = (-d).to_track_quat("-Z", "Y").to_euler()
R = lambda a, x: Matrix.Rotation(math.radians(a), 3, x)
RINGS = {"OrreryRing_Outer": (R(-15, "X") @ Vector((0, 1, 0)), 1.5), "OrreryRing_Middle": (R(-15, "X") @ Vector((0, 1, 0)), -2.5),
         "OrreryRing_Inner": (R(30, "Y") @ R(28, "X") @ Vector((0, 1, 0)), 4.0)}
order = ["Egg_Idle", "Egg_Wobble", "Egg_Hatch"] if stage == "egg" else ["Idle", "Walk", "Run", "Happy", "Eat", "Ability_Free", "Ability_Melee", "Ability_Ranged", "Ability_AoE", "Ability_Ultimate"]
n = 0
for clip in order:
    if only and clip not in only.split(","):
        continue
    rig.animation_data_create()
    a = bpy.data.actions[f"OrreryForgemaster_{stage.title()}_{clip}"]
    rig.animation_data.action = a
    if rig.animation_data.action_slot is None:
        rig.animation_data.action_slot = a.slots[0]
    for f in range(1, int(a.frame_range[1]) + 1, nth):
        scene.frame_set(f)
        for name, (axis, rate) in RINGS.items():
            if name in bpy.data.objects:
                o = bpy.data.objects[name]
                o.rotation_mode = "QUATERNION"
                o.rotation_quaternion = Matrix.Rotation(math.radians(rate * n * nth * 30 / scene.render.fps), 3, axis).to_quaternion()
        scene.render.filepath = os.path.join(out, f"{n:05d}__{clip}__{f:02d}.png")
        bpy.ops.render.render(write_still=True)
        n += 1
