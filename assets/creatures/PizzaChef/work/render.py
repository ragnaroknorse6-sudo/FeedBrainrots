# blender -b PizzaChef.blend -P work/render.py -- [panel names]   (no names = every panel)
import bpy, math, os, sys
from mathutils import Vector, Matrix

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PANELS = ROOT + "/work/panels"
os.makedirs(PANELS, exist_ok=True)
ONLY_NAMES = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []

scene = bpy.context.scene
model = bpy.data.collections["COL_PizzaChef"]
studio = bpy.data.collections.new("Studio")
scene.collection.children.link(studio)
rig = bpy.data.objects.new("Rig", None)
studio.objects.link(rig)


def sun(name, toward, strength, color, angle=45, shadow=True):
    d = bpy.data.lights.new(name, "SUN")
    d.energy, d.color, d.angle, d.use_shadow = strength, color, math.radians(angle), shadow
    o = bpy.data.objects.new(name, d)
    studio.objects.link(o)
    o.rotation_euler = Vector(toward).normalized().to_track_quat("Z", "Y").to_euler()
    o.parent = rig


sun("Key", (-0.6, -1.0, 0.9), 2.4, (1.0, 0.93, 0.85))
sun("Fill", (0.9, -0.8, 0.2), 0.8, (0.85, 0.9, 1.0), shadow=False)
sun("RimL", (-0.9, 0.7, 0.6), 1.8, (1.0, 0.85, 0.65), shadow=False)
sun("RimR", (0.9, 0.7, 0.6), 1.8, (1.0, 0.85, 0.65), shadow=False)
sun("Under", (0.0, -0.5, -1.0), 0.35, (1.0, 0.9, 0.8), shadow=False)

world = bpy.data.worlds.new("W")
scene.world = world
world.use_nodes = True
bg = world.node_tree.nodes["Background"]
bg.inputs["Color"].default_value = (0.11, 0.10, 0.10, 1)

cam_data = bpy.data.cameras.new("Cam")
cam_data.type = "ORTHO"
cam = bpy.data.objects.new("Cam", cam_data)
studio.objects.link(cam)
scene.camera = cam
scene.render.engine = "BLENDER_EEVEE"
scene.eevee.taa_render_samples = 64
scene.view_settings.view_transform = "Standard"
scene.render.film_transparent = True
scene.render.image_settings.file_format = "PNG"
scene.render.image_settings.color_mode = "RGBA"

def shot(name, az=0.0, elev=0.0, res=(800, 800), only=None, center=None, scale=None, margin=1.08):
    """az 0 = front, 90 = character's left (+X). only = object-name prefixes to show."""
    if ONLY_NAMES and name not in ONLY_NAMES:
        return
    a, e = math.radians(az), math.radians(elev)
    back = Vector((math.sin(a) * math.cos(e), -math.cos(a) * math.cos(e), math.sin(e)))
    rot = Matrix.Rotation(a, 3, "Z") @ Matrix.Rotation(math.radians(90) - e, 3, "X")
    right, up = rot.col[0], rot.col[1]
    shown = []
    for o in model.objects:
        o.hide_render = only is not None and not any(o.name.startswith(p) for p in only)
        if not o.hide_render:
            shown.append(o)
    if center is None:
        pts = [v.co for o in shown for v in o.data.vertices]
        us, vs, ds = [[p.dot(d) for p in pts] for d in (right, up, back)]
        center = right * ((min(us) + max(us)) / 2) + up * ((min(vs) + max(vs)) / 2) + back * ((min(ds) + max(ds)) / 2)
        w, h = max(us) - min(us), max(vs) - min(vs)
        aspect = res[0] / res[1]
        scale = (max(w, h * aspect) if aspect >= 1 else max(w / aspect, h)) * margin
    cam.location = Vector(center) + back * 30
    cam.rotation_euler = rot.to_euler()
    cam_data.ortho_scale = scale
    rig.rotation_euler = (-e * 0.6, 0, a)
    scene.render.resolution_x, scene.render.resolution_y = res
    scene.render.filepath = f"{PANELS}/{name}.png"
    bpy.ops.render.render(write_still=True)


S = 5.0 / 1260  # design units -> studs (approximate, for framing)


def at(px, py, y=0):
    return ((px - 390) * S, y * S, (1287 - py) * S)


for name, az, el in (("front", 0, 0), ("left", 90, 0), ("back", 180, 0), ("right", -90, 0)):
    shot(name, az=az, elev=el, res=(700, 900), margin=1.05)
shot("top", elev=90, res=(700, 700))
shot("hero", az=30, elev=8, res=(800, 1000))
FACE = ["Cheese", "Eye", "Iris", "Pupil", "Brows", "Nose", "Moustache", "Mouth", "Teeth", "Tongue", "Lips"]
shot("face_front", center=at(400, 510), scale=350 * S, res=(700, 600), only=FACE + ["Sauce", "Dough", "Pepperoni", "Basil"])
shot("face_side", az=62, center=at(400, 510, -60), scale=350 * S, res=(700, 600), only=FACE + ["Sauce", "Dough"])
HAT = ["Hat"]
shot("hat_front", only=HAT, res=(700, 700))
shot("hat_side", az=90, only=HAT, res=(700, 700))
shot("hat_top", elev=90, only=HAT, res=(700, 700))
shot("crust", az=28, elev=18, only=["Crust", "Cheese", "Sauce", "Dough"], center=at(560, 385), scale=300 * S, res=(700, 600))
shot("cheese", only=["Cheese", "Sauce", "Dough"], center=at(440, 880), scale=200 * S, res=(600, 600))
shot("pepperoni", az=12, only=["Pepperoni", "Cheese"], center=at(222, 482, -80), scale=130 * S, res=(600, 600))
shot("basil", only=["Basil"], center=at(250, 597, -90), scale=85 * S, res=(600, 600))
shot("scarf", az=8, only=["Scarf", "Cheese", "Sauce", "Dough"], center=at(400, 710, -110), scale=250 * S, res=(700, 600))
shot("hand_r", az=-16, elev=6, only=["ArmR", "PeelHandle"], center=at(215, 895, -100), scale=190 * S, res=(600, 600))
shot("hand_l", az=16, elev=6, only=["ArmL", "PeelHandle"], center=at(600, 735, -100), scale=190 * S, res=(600, 600))
shot("arms", only=["Arm", "Peel"], res=(800, 600))
shot("peel_front", only=["Peel"], res=(800, 600))
shot("peel_side", az=90, only=["Peel"], res=(500, 600))
shot("legs", only=["Leg", "Shoe"], res=(600, 700))
shot("shoe", az=90, elev=10, only=["LegL", "Shoes", "ShoeSoles", "ShoeCollars", "ShoeStitch"], center=at(490, 1235, -30),
     scale=230 * S, res=(600, 600))
shot("body_back", az=180, only=["Cheese", "Sauce", "Dough", "Pepperoni"], res=(600, 800))
