"""Render studio for the Sun & Moon King. Run inside Blender after build.py.

Uses its own scene (SMK_Sheet) so the user's default scene settings stay untouched.
shot(path, view, target, scale, res, only=None)
"""
import bpy, math, fnmatch
from mathutils import Vector

SCENE = "SMK_Sheet"
model = bpy.data.collections["COL_SunMoonKing"]

sc = bpy.data.scenes.get(SCENE)
if sc is None:
    sc = bpy.data.scenes.new(SCENE)
if model.name not in [c.name for c in sc.collection.children]:
    sc.collection.children.link(model)
studio = bpy.data.collections.get("COL_SunMoonKing_Studio")
if studio is None:
    studio = bpy.data.collections.new("COL_SunMoonKing_Studio")
if studio.name not in [c.name for c in sc.collection.children]:
    sc.collection.children.link(studio)
for ob in list(studio.objects):
    bpy.data.objects.remove(ob, do_unlink=True)

sc.render.engine = "BLENDER_EEVEE"
sc.eevee.taa_render_samples = 64
for attr, val in (("use_raytracing", True), ("use_shadows", True), ("shadow_ray_count", 2), ("use_fast_gi", True)):
    if hasattr(sc.eevee, attr):
        setattr(sc.eevee, attr, val)
sc.render.image_settings.file_format = "PNG"
sc.render.image_settings.color_mode = "RGBA"
sc.render.film_transparent = True
sc.view_settings.view_transform = "Standard"
sc.view_settings.look = "None"
sc.view_settings.exposure = -0.1

world = bpy.data.worlds.get("SMK_World") or bpy.data.worlds.new("SMK_World")
world.use_nodes = True
nt = world.node_tree
nt.nodes.clear()
out = nt.nodes.new("ShaderNodeOutputWorld")
bg = nt.nodes.new("ShaderNodeBackground")
tc = nt.nodes.new("ShaderNodeTexCoord")
sep = nt.nodes.new("ShaderNodeSeparateXYZ")
ramp = nt.nodes.new("ShaderNodeValToRGB")
el = ramp.color_ramp.elements
el[0].position, el[0].color = 0.0, (0.10, 0.08, 0.07, 1)
el[1].position, el[1].color = 1.0, (0.75, 0.73, 0.72, 1)
el2 = ramp.color_ramp.elements.new(0.52)
el2.color = (0.30, 0.27, 0.25, 1)
mr = nt.nodes.new("ShaderNodeMapRange")
mr.inputs["From Min"].default_value = -1.0
mr.inputs["From Max"].default_value = 1.0
nt.links.new(tc.outputs["Generated"], sep.inputs[0])
nt.links.new(sep.outputs["Z"], mr.inputs["Value"])
nt.links.new(mr.outputs["Result"], ramp.inputs["Fac"])
nt.links.new(ramp.outputs["Color"], bg.inputs["Color"])
bg.inputs["Strength"].default_value = 0.85
nt.links.new(bg.outputs[0], out.inputs[0])
sc.world = world

cam_data = bpy.data.cameras.get("SMK_Cam") or bpy.data.cameras.new("SMK_Cam")
cam_data.type = "ORTHO"
cam = bpy.data.objects.new("SMK_Camera", cam_data)
studio.objects.link(cam)
sc.camera = cam

# lights ride on a rig that turns with the camera, so every view is lit the same way
rig = bpy.data.objects.new("SMK_LightRig", None)
studio.objects.link(rig)


def sun(name, direction, energy, color, angle):
    l = bpy.data.lights.get(name) or bpy.data.lights.new(name, "SUN")
    l.energy, l.color, l.angle = energy, color, math.radians(angle)
    o = bpy.data.objects.new(name, l)
    studio.objects.link(o)
    o.parent = rig
    o.rotation_euler = Vector(direction).normalized().to_track_quat("Z", "Y").to_euler()
    return o


sun("SMK_Key", (-0.55, -0.75, 0.6), 2.0, (1.0, 0.95, 0.88), 25)
sun("SMK_Fill", (0.8, -0.6, 0.15), 0.7, (0.85, 0.89, 1.0), 40)
sun("SMK_Rim", (0.35, 0.85, 0.55), 2.2, (1.0, 0.82, 0.55), 10)

VIEWS = {  # direction from the target to the camera
    "front": (0, -1, 0), "back": (0, 1, 0), "left": (-1, 0, 0), "right": (1, 0, 0),
    "top": (0, -0.001, 1), "hero": (-0.45, -1, 0.22), "heroR": (0.5, -1, 0.3),
    "high_front": (0, -1, 0.45), "sunhand": (-0.3, -1, 0.2), "moonhand": (0.3, -1, 0.24),
    "crown": (0.3, -1, 0.3), "crown_under": (0.25, -0.75, -0.8), "feet": (-0.2, -1, 0.35),
    "sunrobe": (-0.62, -0.8, 0.05), "moonrobe": (0.62, -0.8, 0.05), "backq": (0.3, 1, 0.15),
}

# soft glow on the emissive parts
tree = bpy.data.node_groups.get("SMK_Glow")
if tree:
    bpy.data.node_groups.remove(tree)


def shot(path, view, target, scale, res, only=None, include_hidden=False, hide=(), skinned=False):
    d = Vector(VIEWS[view]).normalized()
    t = Vector(target)
    cam.location = t + d * 20
    cam.rotation_euler = d.to_track_quat("Z", "Y").to_euler()
    cam_data.ortho_scale = scale
    cam_data.clip_end = 100
    rig.rotation_euler = (0, 0, math.atan2(d.x, -d.y))
    sc.render.resolution_x, sc.render.resolution_y = res
    changed = []
    dg_objects = list(bpy.data.collections["COL_SunMoonKing"].all_objects)
    for ob in [o for o in dg_objects if o is not None]:
        hidden_body = ob.name.startswith("SMK_Hidden")
        if only is None:
            want = include_hidden or not hidden_body
        else:
            want = any(fnmatch.fnmatch(ob.name, "SMK_" + p) for p in only)
        if any(fnmatch.fnmatch(ob.name, "SMK_" + p) for p in hide):
            want = False
        if not ob.name.startswith("SMK_"):      # skinned Roblox meshes and armature
            want = skinned
        elif skinned:
            want = False
        changed.append((ob.name, ob.hide_render))
        ob.hide_render = not want
    sc.render.filepath = path
    bpy.ops.render.render(write_still=True, scene=sc.name)
    for name, was in changed:
        bpy.data.objects[name].hide_render = was
    return path
