"""Shared render rig for the Cathedral Dragon. Import after opening CathedralDragon.blend."""
import fnmatch
import math

import bpy
from mathutils import Vector

sc = bpy.context.scene
model = bpy.data.collections["COL_CathedralDragon"]

studio = bpy.data.collections.new("COL_CathedralDragon_Studio")
sc.collection.children.link(studio)

sc.render.engine = "BLENDER_EEVEE"
sc.eevee.taa_render_samples = 48
for attr, val in (("use_raytracing", True), ("use_shadows", True), ("shadow_ray_count", 2), ("use_fast_gi", True)):
    if hasattr(sc.eevee, attr):
        setattr(sc.eevee, attr, val)
sc.render.image_settings.file_format = "PNG"
sc.render.image_settings.color_mode = "RGBA"
sc.render.film_transparent = True
sc.view_settings.view_transform = "Standard"
sc.view_settings.exposure = -0.12

world = bpy.data.worlds.new("CD_World")
sc.world = world
world.use_nodes = True
nt = world.node_tree
nt.nodes.clear()
out = nt.nodes.new("ShaderNodeOutputWorld")
bg = nt.nodes.new("ShaderNodeBackground")
tc = nt.nodes.new("ShaderNodeTexCoord")
sep = nt.nodes.new("ShaderNodeSeparateXYZ")
mr = nt.nodes.new("ShaderNodeMapRange")
mr.inputs["From Min"].default_value = -1.0
ramp = nt.nodes.new("ShaderNodeValToRGB")
el = ramp.color_ramp.elements
el[0].position, el[0].color = 0.0, (0.09, 0.07, 0.055, 1)
el[1].position, el[1].color = 1.0, (0.72, 0.72, 0.75, 1)
el.new(0.52).color = (0.27, 0.24, 0.22, 1)
nt.links.new(tc.outputs["Generated"], sep.inputs[0])
nt.links.new(sep.outputs["Z"], mr.inputs["Value"])
nt.links.new(mr.outputs["Result"], ramp.inputs["Fac"])
nt.links.new(ramp.outputs["Color"], bg.inputs["Color"])
bg.inputs["Strength"].default_value = 0.78
nt.links.new(bg.outputs[0], out.inputs[0])

cam_data = bpy.data.cameras.new("CD_Cam")
cam_data.type = "ORTHO"
cam_data.clip_end = 200
cam = bpy.data.objects.new("CD_Camera", cam_data)
studio.objects.link(cam)
sc.camera = cam

# lights ride on a rig that turns with the camera, so every view is lit the same way
rig = bpy.data.objects.new("CD_LightRig", None)
studio.objects.link(rig)


def sun(name, direction, energy, color, angle):
    light = bpy.data.lights.new(name, "SUN")
    light.energy, light.color, light.angle = energy, color, math.radians(angle)
    ob = bpy.data.objects.new(name, light)
    studio.objects.link(ob)
    ob.parent = rig
    ob.rotation_euler = Vector(direction).normalized().to_track_quat("Z", "Y").to_euler()


sun("CD_Key", (-0.65, -0.6, 0.62), 2.3, (1.0, 0.94, 0.85), 18)
sun("CD_Fill", (0.85, -0.5, 0.1), 0.55, (0.84, 0.89, 1.0), 40)
sun("CD_Rim", (0.4, 0.82, 0.5), 1.7, (1.0, 0.8, 0.52), 10)

VIEWS = {  # direction from the target to the camera (dragon faces -Y, its left is +X)
    "front": (0, -1, 0.04), "back": (0, 1, 0.04), "left": (1, 0, 0.03), "right": (-1, 0, 0.03),
    "top": (0, 0.001, 1), "hero": (0.62, -1, 0.26), "head34": (0.6, -1, 0.14), "headside": (1, -0.06, 0.04),
    "cath34": (0.7, -1, 0.42), "cathrear": (-0.35, 1, 0.34), "cathside": (1, 0, 0.1), "cathfront": (0, -1, 0.3),
    "wingout": (1, -0.62, 0.05), "wingin": (-0.72, 1, 0.06), "chest": (0, -1, 0.1), "tail": (0.85, 0.25, 0.75),
    "paw": (0.45, -1, 0.5), "pawrear": (1, -0.55, 0.45), "spine": (1, 0.45, 0.5), "horn": (0.8, -0.55, 0.25),
}


def shot(path, view, target, scale, res, only=None, hide=()):
    """Render an orthographic panel. only/hide are fnmatch patterns on the name after CD_."""
    d = Vector(VIEWS[view]).normalized()
    t = Vector(target)
    cam.location = t + d * 40
    cam.rotation_euler = d.to_track_quat("Z", "Y").to_euler()
    cam_data.ortho_scale = scale
    rig.rotation_euler = (0, 0, math.atan2(d.x, -d.y))
    sc.render.resolution_x, sc.render.resolution_y = res
    objects = [o for o in model.all_objects if o is not None]
    for ob in objects:
        name = ob.name[3:]
        want = only is None or any(fnmatch.fnmatch(name, p) for p in only)
        if any(fnmatch.fnmatch(name, p) for p in hide):
            want = False
        ob.hide_render = not want
    sc.render.filepath = str(path)
    bpy.ops.render.render(write_still=True)
    for ob in [o for o in model.all_objects if o is not None]:
        ob.hide_render = False
