# Preview render of a refined island: blender -b <file.blend> --python preview_island.py -- <far|edge|top>
import bpy, os, sys
from mathutils import Vector

WANT = sys.argv[sys.argv.index("--") + 1:]
OUT = os.path.dirname(bpy.data.filepath)
scene = bpy.context.scene
scene.render.engine = "CYCLES"
scene.cycles.samples = 12
scene.cycles.use_denoising = True
scene.render.resolution_x, scene.render.resolution_y = 960, 540
world = bpy.data.worlds.new("Sky")
scene.world = world
world.use_nodes = True
world.node_tree.nodes["Background"].inputs[0].default_value = (0.62, 0.74, 0.9, 1)
world.node_tree.nodes["Background"].inputs[1].default_value = 0.8
sun = bpy.data.objects.new("Sun", bpy.data.lights.new("Sun", "SUN"))
sun.data.energy, sun.data.angle = 3.2, 0.03
sun.rotation_euler = (0.8, 0.15, 0.7)
scene.collection.objects.link(sun)
cam = bpy.data.objects.new("Cam", bpy.data.cameras.new("Cam"))
cam.data.lens = 28
scene.collection.objects.link(cam)
scene.camera = cam
scene.view_settings.view_transform = "Standard"
for name, at, to in (("far", (190, -190, 40), (0, 0, -45)), ("edge", (118, -78, 9), (72, -40, -10)), ("top", (30, -58, 10), (0, 40, 8))):
    if name not in WANT:
        continue
    cam.location = at
    cam.rotation_euler = (Vector(to) - Vector(at)).to_track_quat("-Z", "Y").to_euler()
    scene.render.filepath = os.path.join(OUT, "render_" + name + ".png")
    bpy.ops.render.render(write_still=True)
