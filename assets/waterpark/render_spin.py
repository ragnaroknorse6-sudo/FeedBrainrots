"""Seamless 3 s wheel preview: a quarter turn looks identical because the wheel has 8-fold symmetry."""
import bpy, sys, os, math
sys.argv += [] ; out = sys.argv[sys.argv.index("--") + 1]
from mathutils import Vector as V
s = bpy.context.scene; s.render.engine = "BLENDER_EEVEE"; s.eevee.taa_render_samples = 8; s.view_settings.view_transform = "Standard"
w = bpy.data.worlds.new("W"); s.world = w; w.use_nodes = True; w.node_tree.nodes["Background"].inputs[0].default_value = (.8, .84, .88, 1); w.node_tree.nodes["Background"].inputs[1].default_value = .75
l = bpy.data.lights.new("Sun", "SUN"); l.energy = 2.4; o = bpy.data.objects.new("Sun", l); o.rotation_euler = (.73, 0, -.66); s.collection.objects.link(o)
c = bpy.data.objects.new("Cam", bpy.data.cameras.new("Cam")); s.collection.objects.link(c); s.camera = c; c.data.lens = 40
c.location = (-14, -112, 30); c.rotation_euler = (V((34, -50, 9)) - c.location).to_track_quat("-Z", "Y").to_euler()
s.render.resolution_x, s.render.resolution_y = 960, 540; s.frame_start, s.frame_end = 1, 90
s.render.image_settings.media_type = "VIDEO"; s.render.image_settings.file_format = "FFMPEG"
s.render.ffmpeg.format = "MPEG4"; s.render.ffmpeg.codec = "H264"; s.render.ffmpeg.constant_rate_factor = "HIGH"
s.render.filepath = out; bpy.ops.render.render(animation=True)
