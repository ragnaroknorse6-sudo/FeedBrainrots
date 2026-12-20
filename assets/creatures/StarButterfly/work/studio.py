# Camera, lights and the shot() helper used for the reference renders. Exec inside Blender after build.py.
import bpy, math, os
from mathutils import Vector, Matrix

NAME = "StarButterfly"
ROOT = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/StarButterfly"
PANELS = ROOT + "/work/panels"
os.makedirs(PANELS, exist_ok=True)

scene = bpy.context.scene
model = bpy.data.collections["COL_" + NAME]
studio = bpy.data.collections.get("COL_" + NAME + "_Studio")
if studio:
    for o in list(studio.objects):
        bpy.data.objects.remove(o, do_unlink=True)
else:
    studio = bpy.data.collections.new("COL_" + NAME + "_Studio")
    scene.collection.children.link(studio)

# the default cube-scene light would double up with the studio lights
if "Light" in bpy.data.objects:
    bpy.data.objects["Light"].hide_render = True
    bpy.data.objects["Light"].hide_viewport = True

rig = bpy.data.objects.new("SB_LightRig", None)
studio.objects.link(rig)


def sun(name, toward, strength, color, angle=40, shadow=True):
    d = bpy.data.lights.new("SB_" + name, "SUN")
    d.energy, d.color, d.angle = strength, color, math.radians(angle)
    d.use_shadow = shadow
    o = bpy.data.objects.new("SB_" + name, d)
    studio.objects.link(o)
    o.rotation_euler = Vector(toward).normalized().to_track_quat("Z", "Y").to_euler()
    o.parent = rig


sun("Key", (-0.55, -1.0, 0.75), 2.1, (1.0, 0.94, 0.90))
sun("Fill", (0.9, -0.8, 0.1), 0.55, (0.80, 0.72, 1.0), shadow=False)
sun("RimL", (-0.9, 0.7, 0.5), 1.6, (0.85, 0.50, 1.0), shadow=False)
sun("RimR", (0.9, 0.7, 0.5), 1.6, (1.0, 0.55, 0.75), shadow=False)

for side, tag in ((1, "L"), (-1, "R")):  # warm spill from the stars
    d = bpy.data.lights.new(f"SB_StarGlow_{tag}", "POINT")
    d.energy, d.color, d.shadow_soft_size = 9, (1.0, 0.72, 0.30), 0.25
    d.use_shadow = False
    o = bpy.data.objects.new(f"SB_StarGlow_{tag}", d)
    studio.objects.link(o)
    o.location = (side * 1.01, -0.40, 5.73)

world = scene.world or bpy.data.worlds.new("World")
scene.world = world
world.use_nodes = True
bg = world.node_tree.nodes["Background"]
bg.inputs["Color"].default_value = (0.075, 0.052, 0.095, 1)
bg.inputs["Strength"].default_value = 1.0

cam_data = bpy.data.cameras.new("SB_Camera")
cam_data.type = "ORTHO"
cam = bpy.data.objects.new("SB_Camera", cam_data)
studio.objects.link(cam)
scene.camera = cam

scene.render.engine = "BLENDER_EEVEE"
scene.eevee.taa_render_samples = 96
scene.view_settings.view_transform = "Standard"
scene.view_settings.look = "None"
scene.render.film_transparent = True
scene.render.image_settings.file_format = "PNG"
scene.render.image_settings.color_mode = "RGBA"


def shot(name, az=0.0, elev=0.0, res=(800, 800), only=None, center=None, scale=None, margin=1.08):
    """az 0 = front, 90 = character's left, 180 = back. only = object-name prefixes to show."""
    a, e = math.radians(az), math.radians(elev)
    back = Vector((math.sin(a) * math.cos(e), -math.cos(a) * math.cos(e), math.sin(e)))
    rot = Matrix.Rotation(a, 3, "Z") @ Matrix.Rotation(math.radians(90) - e, 3, "X")
    right, up = rot.col[0], rot.col[1]
    shown = []
    for o in model.objects:
        hide = only is not None and not any(o.name.startswith(p) for p in only)
        o.hide_render = hide
        if not hide and o.type == "MESH":
            shown.append(o)
    bpy.context.view_layer.update()
    aspect = res[0] / res[1]
    if center is None or scale is None:
        pts = [o.matrix_world @ v.co for o in shown for v in o.data.vertices]
        us, vs = [p.dot(right) for p in pts], [p.dot(up) for p in pts]
        ds = [p.dot(back) for p in pts]
        c = right * ((min(us) + max(us)) / 2) + up * ((min(vs) + max(vs)) / 2) + back * ((min(ds) + max(ds)) / 2)
        w, h = max(us) - min(us), max(vs) - min(vs)
        fit = max(w, h * aspect) if aspect >= 1 else max(w / aspect, h)
        center, scale = center or c, scale or fit * margin
    cam.location = Vector(center) + back * 30
    cam.rotation_euler = rot.to_euler()
    cam_data.ortho_scale = scale
    rig.rotation_euler = (-e, 0, a)
    scene.render.resolution_x, scene.render.resolution_y = res
    scene.render.filepath = f"{PANELS}/{name}.png"
    bpy.ops.render.render(write_still=True)
    for o in model.objects:
        o.hide_render = False
    return scene.render.filepath
