"""Render every clip of a rigged stage as frames: blender -b <Stage>.blend --python video.py -- stage outdir"""
import os, sys, bpy
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib
from mathutils import Vector
import math
stage, out = sys.argv[sys.argv.index("--") + 1:]
H = {"egg": 3.0, "baby": 3.0, "grown": 4.5, "apex": 6.0}[stage]
scene = bpy.context.scene
rig = next(o for o in scene.objects if o.type == "ARMATURE")
scene.render.engine = "BLENDER_EEVEE"
scene.eevee.taa_render_samples = 16
scene.render.resolution_x = scene.render.resolution_y = 540
scene.view_settings.view_transform = "Standard"
world = bpy.data.worlds.new("v"); scene.world = world; world.use_nodes = True
world.node_tree.nodes["Background"].inputs["Color"].default_value = (0.035, 0.035, 0.055, 1)
for energy, rot in ((2.8, (50, 0, -30)), (1.5, (65, 0, 130)), (1.2, (75, 0, 60))):
    d = bpy.data.lights.new("s", "SUN"); d.energy = energy
    l = bpy.data.objects.new("s", d); l.rotation_euler = [math.radians(a) for a in rot]; scene.collection.objects.link(l)
cd = bpy.data.cameras.new("c"); cd.type = "ORTHO"; cd.ortho_scale = H * (1.35 if stage == "egg" else 1.8)
cam = bpy.data.objects.new("c", cd); scene.collection.objects.link(cam); scene.camera = cam
d = Vector((-0.75, -1, 0.35)).normalized()
cam.location = Vector((0, 0, H * 0.55)) + d * 30
cam.rotation_euler = (-d).to_track_quat("-Z", "Y").to_euler()
order = ["Egg_Idle", "Egg_Wobble", "Egg_Hatch"] if stage == "egg" else ["Idle", "Walk", "Run", "Happy", "Eat", "Ability_Free", "Ability_Melee", "Ability_Ranged", "Ability_AoE", "Ability_Ultimate"]
prefix = f"LunarDrakino_{stage.title()}_"
n = 0
for clip in order:
    a = bpy.data.actions[prefix + clip]
    rig.animation_data_create(); rig.animation_data.action = a
    last = int(a.frame_range[1])
    for f in range(1, last + 1):
        scene.frame_set(f)
        scene.render.filepath = os.path.join(out, f"{n:05d}__{clip}.png")
        bpy.ops.render.render(write_still=True)
        n += 1
