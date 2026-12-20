# Quick check renders: side, front, three-quarter.
# Run: blender --background BuffaloLocomotive.blend --python preview.py -- <outdir>
import bpy, math, sys
from mathutils import Vector, Matrix

out = sys.argv[-1]
scene = bpy.context.scene
for name, toward, e, col in (("key", (-0.55, -1, 0.75), 3.6, (1, .94, .86)), ("fill", (0.9, -0.8, 0.1), 1.5, (.88, .9, 1)),
                             ("rim", (0.9, 0.7, 0.5), 1.4, (1, .88, .7))):
    d = bpy.data.lights.new(name, "SUN")
    d.energy, d.color, d.angle = e, col, math.radians(40)
    o = bpy.data.objects.new(name, d)
    scene.collection.objects.link(o)
    o.rotation_euler = Vector(toward).normalized().to_track_quat("Z", "Y").to_euler()
w = bpy.data.worlds.new("w")
scene.world = w
w.use_nodes = True
w.node_tree.nodes["Background"].inputs["Color"].default_value = (0.16, 0.14, 0.13, 1)
cd = bpy.data.cameras.new("c")
cd.type, cd.ortho_scale = "ORTHO", 8.4
cam = bpy.data.objects.new("c", cd)
scene.collection.objects.link(cam)
scene.camera = cam
scene.render.engine = "BLENDER_EEVEE"
scene.view_settings.view_transform = "Standard"
scene.render.resolution_x = scene.render.resolution_y = 1100
for name, az, el in (("p_side", 90, 0), ("p_front", 0, 0), ("p_quarter", 42, 10)):
    a, e = math.radians(az), math.radians(el)
    back = Vector((math.sin(a) * math.cos(e), -math.cos(a) * math.cos(e), math.sin(e)))
    cam.location = Vector((0, 0, 3.9)) + back * 30
    cam.rotation_euler = (Matrix.Rotation(a, 3, "Z") @ Matrix.Rotation(math.radians(90) - e, 3, "X")).to_euler()
    scene.render.filepath = f"{out}/{name}.png"
    bpy.ops.render.render(write_still=True)
