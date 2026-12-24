"""Stage 9 films. -- island OUT.mp4 (open Master_Island.blend first)  |  -- reel FRAMEDIR OUT.mp4 (joins labelled frames)."""
import bpy, sys, os, math
from mathutils import Vector as V
a = sys.argv[sys.argv.index("--") + 1:]; s = bpy.context.scene
def movie(out, w, h): s.render.resolution_x, s.render.resolution_y, s.render.resolution_percentage = w, h, 100; s.render.fps = 15; i = s.render.image_settings; i.media_type = "VIDEO"; i.file_format = "FFMPEG"; f = s.render.ffmpeg; f.format = "MPEG4"; f.codec = "H264"; f.constant_rate_factor = "HIGH"; s.render.use_file_extension = False; s.render.filepath = out; s.view_settings.view_transform = "Standard"
if a[0] == "island":
    for o in s.objects:
        if "REF_" in o.name or "_COL" in o.name: o.hide_render = True
    s.render.engine = "BLENDER_EEVEE"; s.eevee.taa_render_samples = 8; w = bpy.data.worlds.new("W"); s.world = w; w.use_nodes = True; b = w.node_tree.nodes["Background"].inputs; b[0].default_value = (.35, .66, .95, 1); b[1].default_value = .75
    l = bpy.data.lights.new("Sun", "SUN"); l.energy = 2.4; o = bpy.data.objects.new("Sun", l); o.rotation_euler = (.73, 0, -.66); s.collection.objects.link(o)
    c = bpy.data.objects.new("Cam", bpy.data.cameras.new("Cam")); s.collection.objects.link(c); s.camera = c; c.data.lens = 30; c.data.clip_end = 5000; c.rotation_mode = "QUATERNION"
    for f in range(1, 362, 15): u = 2 * math.pi * (f - 1) / 360; k = -.5 * math.pi + .45 * math.sin(u); c.location = (20 + 185 * math.cos(k), 20 + 185 * math.sin(k), 78 + 10 * math.cos(u)); c.rotation_quaternion = (V((-15, 25, 6)) - c.location).to_track_quat("-Z", "Y"); c.keyframe_insert("location", frame=f); c.keyframe_insert("rotation_quaternion", frame=f)
    movie(a[1], 960, 540); s.frame_start, s.frame_end, s.frame_step = 1, 360, 2
else:
    F = sorted(os.listdir(a[1])); e = s.sequence_editor_create(); q = e.strips.new_image("R", os.path.join(a[1], F[0]), 1, 1); [q.elements.append(f) for f in F[1:]]; q.frame_final_duration = len(F); movie(a[2], 640, 360); s.frame_start, s.frame_end = 1, len(F)
bpy.ops.render.render(animation=True); print("FILM", a[0], "done")
