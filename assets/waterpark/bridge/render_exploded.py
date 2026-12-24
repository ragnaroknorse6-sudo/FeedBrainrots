"""blender -b WATERPARK_BRIDGE.blend --python render_exploded.py -- <outdir>. Never saves the file."""
import bpy, sys, os, math
from mathutils import Vector
out = sys.argv[-1]; s = bpy.context.scene
UP = dict(FOUNDATIONS=-22, MAIN_STRUCTURE=-8, ARCH_SUPPORTS=0, DECORATION=0, DECK_PLANKS=14, RAILINGS=26, GAZEBO_STRUCTURE=42, BUNTING=42, LANTERNS=42, ROOF=66)
SIDEWAYS = dict(ARCH_SUPPORTS=8, DECORATION=14, RAILINGS=8, LANTERNS=10)
for c in bpy.data.collections:
    for o in c.objects:
        if o.type == "MESH" and c.name in UP:
            o.location.z += UP[c.name]; o.location.y += math.copysign(SIDEWAYS.get(c.name, 0), o.location.y)
            if c.name in ("DECK_PLANKS", "ROOF", "RAILINGS"): o.location.x *= 1.12
s.render.engine = "BLENDER_EEVEE"; s.render.film_transparent = True; s.view_settings.view_transform = "Standard"
w = bpy.data.worlds.new("W"); s.world = w; w.use_nodes = True
w.node_tree.nodes["Background"].inputs[0].default_value = (.8, .88, 1, 1); w.node_tree.nodes["Background"].inputs[1].default_value = .62
for rot, e in (((50, 0, -35), 2.6), ((60, 0, 140), .8)):
    l = bpy.data.lights.new("S", "SUN"); l.energy = e; o = bpy.data.objects.new("S", l); o.rotation_euler = [math.radians(r) for r in rot]; s.collection.objects.link(o)
cam = bpy.data.objects.new("C", bpy.data.cameras.new("C")); s.collection.objects.link(cam); s.camera = cam
cam.data.type = "ORTHO"; cam.data.clip_end = 5000; cam.data.ortho_scale = 210
d = Vector((-.6, -1, .4)).normalized(); cam.location = Vector((0, 0, 42)) + d * 600; cam.rotation_euler = (-d).to_track_quat("-Z", "Y").to_euler()
s.render.resolution_x = s.render.resolution_y = 1400; s.render.filepath = os.path.join(out, "EXPLODED.png"); bpy.ops.render.render(write_still=True)
