"""blender -b Master.blend --python render_island.py -- <outdir> <view> . Views: HERO, TOP, LOW, WHEEL"""
import bpy, sys, os, math, json
from mathutils import Vector as V
from bpy_extras.object_utils import world_to_camera_view as w2c
out, view = sys.argv[sys.argv.index("--") + 1:][:2]; os.makedirs(out, exist_ok=True)
s = bpy.context.scene; s.render.engine = "BLENDER_EEVEE"; s.eevee.taa_render_samples = 32
s.view_settings.view_transform = "Standard"
w = bpy.data.worlds.new("Sky"); s.world = w; w.use_nodes = True
w.node_tree.nodes["Background"].inputs[0].default_value = ((.35, .66, .95, 1) if "BLOCKOUT" not in bpy.data.filepath else (.80, .84, .88, 1)); w.node_tree.nodes["Background"].inputs[1].default_value = .75
l = bpy.data.lights.new("Sun", "SUN"); l.energy = 2.4; l.angle = .05; o = bpy.data.objects.new("Sun", l); o.rotation_euler = (math.radians(42), 0, math.radians(-38)); s.collection.objects.link(o)
c = bpy.data.objects.new("Cam", bpy.data.cameras.new("Cam")); s.collection.objects.link(c); s.camera = c; c.data.clip_end = 3000
loc, tgt, lens = dict(HERO=((0, -560, 370), (0, -8, -34), 38), LOW=((-330, -350, 90), (-20, 0, 0), 38), CAVE=((-112, 62, 24), (-62, 112, 16), 28), POOL=((-60, -150, 48), (10, -50, 2), 32), UNDER=((-250, -400, -70), (0, 0, -30), 38), EYE=((-46, -78, 12), (-10, -60, 7), 24), WESTEDGE=((-360, 60, 70), (-150, 70, 0), 40), WHEEL=((-22, -122, 34), (32, -44, 10), 40), BRIDGE=((-52, -76, 30), (8, -15, 14), 30), CAVEPATH=((-34, 84, 13), (-62, 106, 8), 24), GEAR=((-20, -72, 13), (-6, -84, 6), 34), SIGN=((-66, -78, 13), (-46, -50, 9), 32), CRYSTAL=((112, -62, 15), (84, -56, 8), 34), CLIFFVINE=((-20, 66, 36), (-52, 112, 30), 30), GARDEN=((74, 74, 24), (106, 104, 12), 28), CANNON=((138, 62, 21), (161, 82, 16), 32), TARGETS=((74, 60, 14), (33, 72, 6), 34), JET=((122, -12, 24), (163, 14, 10), 32), DOCK=((38, -122, 26), (-4, -80, 4), 32), SHOP=((86, 88, 24), (112, 130, 18), 26), FIRE=((112, 66, 24), (139, 90, 11), 34), OBBY=((-96, -92, 46), (-72, 18, 0), 28), NET=((-108, 30, 20), (-62, 56, 6), 32), COURSE=((-22, -22, 24), (-44, 22, 0), 28), SLIDES=((-62, -28, 52), (-124, 66, 16), 32), TOWER=((-215, -20, 40), (-138, 58, 20), 34), DIVE=((-38, 50, 34), (4, 120, 20), 34), DECK=((-32, -40, 13.5), (9, -15, 19), 22), LOGS=((-30, -168, 22), (4, -122, 5), 35), TOP=((0, 0, 900), (0, 0, 0), 50))[view]
c.location = loc; c.rotation_euler = (V(tgt) - V(loc)).to_track_quat("-Z", "Y").to_euler(); c.data.lens = lens
s.render.resolution_x, s.render.resolution_y = 1920, 1080
if view == "TOP":
    c.data.type = "ORTHO"; c.data.ortho_scale = 455; s.render.resolution_x = s.render.resolution_y = 1500
    c.rotation_euler = (0, 0, 0)
    for ob in s.objects:
        if "CLOUD" in ob.name or "MINI" in ob.name: ob.hide_render = True
bpy.context.view_layer.update()
json.dump({o.name: list(w2c(s, c, o.matrix_world.translation))[:2] for o in s.objects if o.type == "MESH"}, open(os.path.join(out, view + ".json"), "w"))
s.render.filepath = os.path.join(out, view + ".png"); bpy.ops.render.render(write_still=True)
