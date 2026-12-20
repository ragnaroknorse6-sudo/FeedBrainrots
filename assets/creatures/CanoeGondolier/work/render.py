# Runs INSIDE Blender: renders front/left/back/right/three-quarter views in a throwaway scene.
import bpy, math, os
from mathutils import Vector

OUT = os.path.dirname(os.path.dirname(__file__)) + "/preview"
os.makedirs(OUT, exist_ok=True)
col = bpy.data.collections["COL_CanoeGondolier"]
sc = bpy.data.scenes.new("CG_preview")
sc.collection.children.link(col)
cam_data = bpy.data.cameras.new("CG_cam"); cam_data.type = "ORTHO"; cam_data.ortho_scale = 3.5
cam = bpy.data.objects.new("CG_cam", cam_data); sc.collection.objects.link(cam); sc.camera = cam
sc.render.engine = "BLENDER_WORKBENCH"
sh = sc.display.shading
sh.light = "STUDIO"; sh.color_type = "MATERIAL"; sh.show_cavity = True
sc.world = bpy.data.worlds.new("CG_world"); sc.world.color = (0.09, 0.09, 0.1)
sc.view_settings.view_transform = "Standard"
sc.render.resolution_x = 600; sc.render.resolution_y = 600
for name, az in (("front", 0), ("left", 90), ("back", 180), ("right", -90), ("quarter", 35)):
    a = math.radians(az)
    target = Vector((0, 0, 1.5))
    cam.location = target + Vector((math.sin(a) * 10, -math.cos(a) * 10, 0.8 if name == "quarter" else 0))
    cam.rotation_euler = (target - cam.location).to_track_quat("-Z", "Y").to_euler()
    sc.render.filepath = f"{OUT}/{name}.png"
    bpy.ops.render.render(write_still=True, scene=sc.name)
bpy.data.scenes.remove(sc)
bpy.data.objects.remove(cam)
