# blender -b PagodaPanda.blend -P work/render.py -- [panel names]   (no names = every panel)
import bpy, math, os, sys
from mathutils import Vector, Matrix

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PANELS = ROOT + "/work/panels"
os.makedirs(PANELS, exist_ok=True)
ONLY_NAMES = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []

scene = bpy.context.scene
model = bpy.data.collections["COL_PagodaPanda"]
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

HAT = ["Roof", "Window", "Bells", "Finial"]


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


ALL = None
# orthographic turnaround
for name, az, el in (("front", 0, 0), ("left", 90, 0), ("back", 180, 0), ("right", -90, 0), ("top", 0, 90)):
    shot(name, az=az, elev=el, res=(600, 900) if name != "top" else (600, 600), margin=1.05)
shot("hero", az=32, elev=10, res=(900, 1100))
# close-ups
def one_side_pads():
    import bmesh
    src = bpy.data.objects["PawPads"]
    me = src.data.copy()
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if v.co.x < 0], context="VERTS")
    bm.to_mesh(me)
    bm.free()
    o = bpy.data.objects.new("LeftPads", me)
    model.objects.link(o)
    return o


S = 4.0 / 1285  # design units -> studs (approximate, for framing)


def at(x, y, z):
    return (x * S, y * S, z * S)


FACE = ["Head", "Ears", "Eye", "Iris", "Pupil", "Nose", "Mouth"]
shot("face_front", only=FACE, center=at(0, 0, 645), scale=610 * S, res=(700, 600))
shot("face_side", az=90, only=FACE, center=at(0, -40, 645), scale=600 * S, res=(700, 600))
shot("face_q", az=38, elev=6, only=FACE, center=at(0, -60, 640), scale=600 * S, res=(700, 600))
shot("eye_nose", az=0, only=FACE, center=at(0, -100, 610), scale=330 * S, res=(700, 500))
shot("hat_front", only=HAT, res=(700, 700))
shot("hat_under", az=20, elev=-38, only=HAT, res=(700, 700))
shot("hat_top", elev=90, only=HAT, res=(700, 700))
shot("roof_detail", az=20, elev=24, only=HAT, center=at(120, -180, 920), scale=330 * S, res=(700, 600))
shot("bell", az=15, elev=-8, only=["Bells", "RoofTrim", "RoofUnder", "RoofTiles"], center=at(-84, -314, 775), scale=150 * S, res=(500, 600))
shot("bamboo", only=["Bamboo", "Lea"], res=(600, 700))
shot("ear", az=28, only=["Head", "Ears"], center=at(225, 0, 775), scale=240 * S, res=(600, 600))
shot("body", az=55, elev=4, only=["Body", "Arm", "Leg", "PawPads", "Tail"], res=(700, 700))
shot("hand_r", az=-18, elev=4, only=["ArmR", "Bamboo"], center=at(-225, -270, 325), scale=300 * S, res=(600, 600))
shot("hand_l", az=12, elev=12, only=["ArmL", "BodyWhite", "BodyBlack"], center=at(170, -200, 270), scale=300 * S, res=(600, 600))
shot("paw_front", only=["LegL", "PawPads"], center=at(215, -200, 108), scale=250 * S, res=(600, 600))
pads = one_side_pads()
shot("paw_side", az=68, elev=10, only=["LegL", "LeftPads"], center=at(215, -150, 108), scale=330 * S, res=(600, 600))
shot("tail", az=155, elev=8, only=["Tail", "BodyWhite", "BodyBlack"], center=at(0, 250, 130), scale=340 * S, res=(600, 600))
bpy.data.objects.remove(pads)
