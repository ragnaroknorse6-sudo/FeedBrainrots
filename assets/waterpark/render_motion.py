"""Stage 9: one looping preview per moving part. blender -b --python render_motion.py -- outdir [CLIP ...]
Every second frame is rendered and played at 15 fps, so the speed is real and loops close."""
import bpy, sys, os, re, math, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mathutils import Vector as V
from wp_lib import PROJECT
F, SIDE, HIGH = (-.45, -1, .35), (.9, -.8, .3), (-.4, -1, .75)
# clip: (folder, asset, parts to frame, view direction, last frame, zoom)
CLIPS = {
    "WATER_WHEEL_SPIN": ("WaterWheel", "WATER_WHEEL_V01", ".", (-.6, -1, .3), 360, 1), "WATER_WHEEL_AFRAME_SPIN": ("WaterWheel", "WATER_WHEEL_AFRAME_V01", ".", (-.6, -1, .3), 360, 1),
    "WATERFALL_MIST": ("Water", "ENV_WATERFALL_MODULE_V01", "MIST|DROPS", (-.35, -1, .3), 360, 1), "RIVER_FLOW": ("Water", "WATER_RIVER_SURFACE_V01", ".", HIGH, 360, 1),
    "RAPIDS_FLOW": ("Water", "WATER_RAPIDS_V01", ".", HIGH, 360, 1), "EDGE_FALL_FLOW": ("Water", "WATER_EDGE_FALL_V01", ".", (-.5, -1, .3), 360, 1),
    "BRIDGE_LANTERN_SWAY": ("Bridges", "BRIDGE_LANTERN_V01", ".", F, 360, 1), "BRIDGE_BUNTING_SWAY": ("Bridges", "BRIDGE_BUNTING_V01", ".", (-.3, -1, .2), 360, 1),
    "SLIDE_FLUME_WATER": ("Slides", "SLIDE_FLUME_V01", ".", (-.3, -1, .5), 360, 1.15), "SLIDE_STRAIGHT_WATER": ("Slides", "SLIDE_STRAIGHT_V01", ".", (-.35, -1, .6), 360, 1.15), "SLIDE_SPIRAL_WATER": ("Slides", "SLIDE_SPIRAL_OPEN_V01", ".", (-.4, -1, .8), 360, 1.2),
    "DIVING_BOARDS_FLEX": ("Slides", "DIVING_PLATFORM_V01", "BOARD", (1, -.25, .08), 360, 1),
    "TUBE_BOB": ("Obby", "OBBY_INFLATABLE_TUBE_V01", ".", HIGH, 360, 1), "FLOATING_LOG_BOB": ("Obby", "OBBY_FLOATING_LOG_V01", ".", F, 360, 1), "LILY_PAD_BOB": ("Obby", "OBBY_LILY_PAD_V01", ".", F, 360, 1),
    "TRAMPOLINE_CIRCULAR_BOB": ("Trampoline", "OBBY_TRAMPOLINE_CIRCULAR_V01", ".", HIGH, 360, 1), "TRAMPOLINE_OCTAGONAL_BOB": ("Trampoline", "OBBY_TRAMPOLINE_OCTAGONAL_V01", ".", HIGH, 360, 1), "JUMP_MATS_COMPRESS": ("Trampoline", "OBBY_JUMP_MAT_V01", ".", (-.2, -1, .7), 360, 1.25),
    "FISHING_REEL_TURN": ("Dock", "DOCK_FISHING_ROD_V01", "REEL", (.9, -.6, .2), 60, .7), "FISHING_BOBBER_SWING": ("Dock", "DOCK_FISHING_ROD_V01", "BOBBER", (.8, -1, .15), 360, 1), "FISH_BUCKET_WIGGLE": ("Dock", "DOCK_FISH_BUCKET_V01", ".", F, 360, 1), "TACKLE_BOX_LID": ("Dock", "DOCK_TACKLE_BOX_V01", ".", F, 90, 1), "CRATE_LID": ("Dock", "DOCK_CRATE_V01", ".", F, 90, 1),
    "SHOP_DOORS": ("Shop", "SHOP_SNACKS_V01", "DOOR_FRONT|COUNTER", (.35, -1, .2), 90, .9), "SHOP_BACK_DOOR": ("Shop", "SHOP_SNACKS_V01", "DOOR_BACK", (-.5, 1, .15), 90, 1.5), "SHOP_AIRCON_FAN": ("Shop", "SHOP_SNACKS_AIRCON_V01", "FAN", (-.4, -1, 1), 360, .8), "SHOP_SIGN_BULBS": ("Shop", "SHOP_SNACKS_SIGN_V01", ".", (-.2, -1, .1), 360, 1),
    "CAMPFIRE_FLAME": ("Social", "CAMPFIRE_SET_V01", "FLAME|EMBER", (-.3, -1, .4), 360, 1.3),
    "CANNON_AIM": ("BubbleCannon", "BUBBLE_CANNON_TARGET_V01", "BARREL|PEDESTAL", (-.8, -1, .3), 150, 1), "TARGET_BOB": ("BubbleCannon", "BUBBLE_TARGET_RING_V01", ".", F, 360, 1), "BUBBLE_FLIGHT": ("BubbleCannon", "BUBBLE_PROJECTILE_V01", ".", (-.45, -1, .12), 90, 1.3),
    "ARM_SERVES_JETPACK": ("Jetpack", "TECH_JETPACK_STATION_V01", ".", (-.4, -1, .4), 170, .95), "LAUNCH_PAD_PULSE": ("Jetpack", "TECH_LAUNCH_PAD_V01", ".", HIGH, 360, 1), "CONSOLE_SCREEN": ("Jetpack", "TECH_FUEL_CONSOLE_V01", ".", (-.3, -1, .3), 360, 1), "FUEL_LEVEL": ("Jetpack", "TECH_FUEL_INDICATOR_V01", ".", F, 360, 1.2),
    "LANTERN_POST_SWAY": ("Nature", "ENV_LANTERN_POST_V01", "LAMP", (1, -.15, .1), 360, 1), "LILY_FLOWER_BOB": ("Nature", "ENV_LILY_FLOWER_V01", ".", F, 360, 1), "MINI_ISLAND_DRIFT": ("Nature", "ENV_MINI_ISLAND_V01", ".", (-.3, -1, .15), 360, 1), "CLOUD_DRIFT": ("Nature", "ENV_CLOUD_V01", ".", (-.2, -1, .1), 360, 1),
}
def shoot(name, out):
    folder, asset, rx, d, last, zoom = CLIPS[name]; t0 = time.time(); bpy.ops.wm.open_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", f"WATERPARK_{asset}.blend")); s = bpy.context.scene
    for o in s.objects:
        if "_COL" in o.name: o.hide_render = True
    P = [o for o in s.objects if o.type == "MESH" and not o.hide_render and re.search(rx, o.name[10:].replace(asset, "") if rx != "." else "x")]; q = []
    for f in range(1, last + 1, max(1, last // 12)): s.frame_set(f); q += [o.matrix_world @ V(c) for o in P for c in o.bound_box if max(o.matrix_world.to_scale()) > .05]
    d = V(d).normalized(); r = (-d).to_track_quat("-Z", "Y"); m = r.to_matrix(); L = [m.inverted() @ v for v in q]; lo, hi = [min(v[i] for v in L) for i in range(3)], [max(v[i] for v in L) for i in range(3)]
    fl = 50; tx = 36 / 2 / fl; ty = tx * 9 / 16; dist = max((hi[0] - lo[0]) / 2 / tx, (hi[1] - lo[1]) / 2 / ty) * 1.12 / zoom + (hi[2] - lo[2]) / 2; c = bpy.data.objects.new("Cam", bpy.data.cameras.new("Cam")); s.collection.objects.link(c); s.camera = c; c.data.lens = fl; c.data.clip_end = 5000
    c.rotation_mode = "QUATERNION"; c.rotation_quaternion = r; c.location = m @ V([(lo[i] + hi[i]) / 2 for i in range(3)]) + d * dist
    s.render.engine = "BLENDER_EEVEE"; s.eevee.taa_render_samples = 8; s.view_settings.view_transform = "Standard"; w = bpy.data.worlds.new("W"); s.world = w; w.use_nodes = True; b = w.node_tree.nodes["Background"].inputs; b[0].default_value = (.35, .66, .95, 1); b[1].default_value = .75
    l = bpy.data.lights.new("Sun", "SUN"); l.energy = 2.4; o = bpy.data.objects.new("Sun", l); o.rotation_euler = (.73, 0, -.66 if d.y < 0 else 2.5); s.collection.objects.link(o)
    s.render.resolution_x, s.render.resolution_y, s.render.resolution_percentage = 640, 360, 100; s.render.fps = 15; s.frame_start, s.frame_end, s.frame_step = 1, last, 2
    s.render.image_settings.media_type = "VIDEO"; s.render.image_settings.file_format = "FFMPEG"; s.render.ffmpeg.format = "MPEG4"; s.render.ffmpeg.codec = "H264"; s.render.ffmpeg.constant_rate_factor = "HIGH"
    p = os.path.join(out, folder); os.makedirs(p, exist_ok=True); s.render.use_file_extension = False; s.render.filepath = os.path.join(p, name + ".mp4"); bpy.ops.render.render(animation=True); print("CLIP", name, round(time.time() - t0), "s", flush=True)
if __name__ == "__main__":
    a = sys.argv[sys.argv.index("--") + 1:]
    for n in a[1:] or CLIPS: shoot(n, a[0])
