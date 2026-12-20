# Renders every panel from the saved .blend and lays out BuffaloLocomotive_ReferenceSheet.png.
# Run: blender --background BuffaloLocomotive.blend --python sheet.py [-- preview]
import bpy, bmesh, math, os, sys
import numpy as np
from mathutils import Vector, Matrix

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
NAME = "BuffaloLocomotive"
PANELS = HERE + "/panels"
os.makedirs(PANELS, exist_ok=True)
PREVIEW = "preview" in sys.argv

scene = bpy.context.scene
model = bpy.data.collections["COL_" + NAME]
studio = bpy.data.collections.new("Studio")
scene.collection.children.link(studio)

rig = bpy.data.objects.new("LightRig", None)
studio.objects.link(rig)


def sun(name, toward, strength, color, shadow=True):
    d = bpy.data.lights.new(name, "SUN")
    d.energy, d.color, d.angle = strength, color, math.radians(45)
    d.use_shadow = shadow
    o = bpy.data.objects.new(name, d)
    studio.objects.link(o)
    o.rotation_euler = Vector(toward).normalized().to_track_quat("Z", "Y").to_euler()
    o.parent = rig


sun("Key", (-0.55, -1.0, 0.75), 3.3, (1.0, 0.94, 0.86))
sun("Fill", (0.9, -0.8, 0.1), 1.3, (0.88, 0.90, 1.0), shadow=False)
sun("RimL", (-0.9, 0.7, 0.5), 1.3, (1.0, 0.85, 0.65), shadow=False)
sun("RimR", (0.9, 0.7, 0.5), 1.3, (1.0, 0.90, 0.75), shadow=False)

world = scene.world or bpy.data.worlds.new("World")
scene.world = world
world.use_nodes = True
world.node_tree.nodes["Background"].inputs["Color"].default_value = (0.14, 0.125, 0.115, 1)

cam_data = bpy.data.cameras.new("Camera")
cam_data.type = "ORTHO"
cam = bpy.data.objects.new("Camera", cam_data)
studio.objects.link(cam)
scene.camera = cam

scene.render.engine = "BLENDER_EEVEE"
scene.eevee.taa_render_samples = 16 if PREVIEW else 64
scene.view_settings.view_transform = "Standard"
scene.render.film_transparent = True
scene.render.image_settings.file_format = "PNG"
scene.render.image_settings.color_mode = "RGBA"

SMOKE = ["Smoke"]


def shot(name, az=0.0, elev=0.0, res=(800, 800), only=None, skip=(), center=None, scale=None, margin=1.07):
    """az 0 = front, 90 = character's left, 180 = back. only / skip = object-name prefixes."""
    a, e = math.radians(az), math.radians(elev)
    back = Vector((math.sin(a) * math.cos(e), -math.cos(a) * math.cos(e), math.sin(e)))
    rot = Matrix.Rotation(a, 3, "Z") @ Matrix.Rotation(math.radians(90) - e, 3, "X")
    right, up = rot.col[0], rot.col[1]
    shown = []
    for o in model.objects:
        hide = (only is not None and not any(o.name.startswith(p) for p in only)) or any(
            o.name.startswith(p) for p in skip)
        o.hide_render = hide
        if not hide:
            shown.append(o)
    assert shown, name
    bpy.context.view_layer.update()
    aspect = res[0] / res[1]
    if center is None or scale is None:
        pts = [o.matrix_world @ v.co + o.delta_location for o in shown for v in o.data.vertices]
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
    return scene.render.filepath


W, H = 3200, 3300
LABEL = 54
panels = []


def row(y, h, specs):
    total = sum(w for _, w, _ in specs)
    gap = 14
    k = (W - 24 * 2 - gap * (len(specs) - 1)) / total
    x = 24.0
    for label, w, fn in specs:
        pw = round(w * k)
        panels.append((label, round(x), y, pw, h, fn((pw - 8, h - LABEL - 6))))
        x += pw + gap


def view(name, **kw):
    return lambda res: shot(name, res=res, **kw)


def spread(offsets, fn):
    def run(res):
        for o in model.objects:
            for prefix, d in offsets:
                if o.name.startswith(prefix):
                    o.delta_location = d
                    break
        try:
            return fn(res)
        finally:
            for o in model.objects:
                o.delta_location = (0, 0, 0)
    return run


# orthographic views share one scale so parts line up across them
ORTHO = 7.9
row(24, 900, [
    ("FRONT VIEW", 500, view("front", az=0, center=(0, 0, 3.85), scale=ORTHO)),
    ("LEFT SIDE VIEW", 700, view("left", az=90, center=(0, 0, 3.85), scale=ORTHO)),
    ("BACK VIEW", 500, view("back", az=180, center=(0, 0, 3.85), scale=ORTHO)),
    ("RIGHT SIDE VIEW", 700, view("right", az=-90, center=(0, 0, 3.85), scale=ORTHO)),
    ("TOP VIEW", 420, view("top", az=0, elev=90, margin=1.05)),
])

HEAD = ["Face", "Muzzle", "Nostril", "Eye", "Mouth", "LowerLip", "Horn", "Ear", "Mane", "Forelock", "Beard"]
HORN = ["Horn_L", "Horn_Collar_L"]
row(938, 640, [
    ("HEAD - FRONT", 1, view("head_front", az=0, only=HEAD)),
    ("HEAD - SIDE", 1, view("head_side", az=90, only=HEAD)),
    ("HEAD - THREE-QUARTER", 1, view("head_q", az=36, elev=6, only=HEAD)),
    ("EYES + MUZZLE", 1, view("eyes", az=14, elev=2, only=HEAD, center=(0, -2.9, 3.12), scale=2.15)),
    ("FUR CLUMPS", 1, view("fur", az=55, elev=8, only=HEAD, center=(0.9, -1.6, 2.6), scale=1.55)),
    ("HORN + ATTACHMENT", 0.8, view("horn", az=8, elev=4, only=HORN + ["Mane_Base"],
                                    center=(1.42, -1.87, 4.3), scale=1.75)),
])

CHIM = ["Chimney"]
BELL = ["Bell"]
CAB = ["Cab", "Glass", "Gold_WindowTrim", "Gold_Outline", "Bolts_Cab", "Gold_Buffer", "Gold_BeltKnob", "Coupler_Socket"]
BOILER = ["Boiler", "Gold_Boiler", "Gold_Handrail", "Bolts_Boiler", "Bolts_FrontRim", "Steam_Dome"]
row(1592, 560, [
    ("BOILER", 1.45, view("boiler", az=58, elev=10, only=BOILER)),
    ("CHIMNEY", 0.7, view("chimney", az=30, elev=24, only=CHIM)),
    ("GOLD BELL", 0.8, view("bell", az=62, elev=6, only=BELL)),
    ("CABIN - SIDE", 1.0, view("cab_side", az=90, only=CAB)),
    ("CABIN - REAR", 1.0, view("cab_rear", az=180, only=CAB)),
    ("SMOKE PUFFS (SEPARATE MESHES)", 1.5, spread(
        [("Smoke_Puff_%02d" % (i + 1), ((0, (i % 4) * 0.45, -(i // 4) * 0.55))) for i in range(12)],
        view("smoke", az=90, only=SMOKE, margin=1.05))),
])

UNDER = ["Chassis", "Axle", "Wheel", "Cylinder", "PistonRod", "ConnectingRod", "Coupler", "RunningBoard", "Deck",
         "Saddle"]
row(2166, 470, [
    ("WHEEL - FACE", 0.85, view("wheel_face", az=90, only=["Wheel_Front_L"])),
    ("WHEEL - RIM PROFILE", 0.85, view("wheel_q", az=38, elev=10, only=["Wheel_Rear_L"])),
    ("CONNECTING ROD + PIVOTS", 1.4, view("rod", az=66, elev=10, only=["ConnectingRod_L"])),
    ("AXLES, CYLINDERS + CHASSIS", 1.3, view("chassis", az=50, elev=16, only=UNDER, skip=("RunningBoard", "Saddle", "Deck"))),
    ("UNDERSIDE", 0.9, view("under", az=0, elev=-90, only=UNDER)),
    ("GOLD TRIM + BOLTS", 1.0, view("gold", az=62, elev=10, only=["Gold", "Bolts", "Bell_Body", "Bell_Cap"])),
])


# ---------------------------------------------------------------- material swatches
def swatch(mat_name):
    bm = bmesh.new()
    bmesh.ops.create_uvsphere(bm, u_segments=64, v_segments=40, radius=0.5)
    me = bpy.data.meshes.new("sw")
    bm.to_mesh(me)
    bm.free()
    me.shade_smooth()
    me.materials.append(bpy.data.materials[mat_name])
    o = bpy.data.objects.new("Swatch", me)
    model.objects.link(o)
    png = shot("mat_" + mat_name, res=(180, 180), only=["Swatch"], center=(0, 0, 0), scale=1.08)
    bpy.data.objects.remove(o, do_unlink=True)
    bpy.data.meshes.remove(me)
    return png


MATERIALS = [("Brown fur", "Fur_1", "matte, layered"), ("Face fur", "Face_Fur", "matte"),
             ("Muzzle", "Muzzle", "soft gloss"), ("Ivory horn", "Ivory_Horn", "smooth"),
             ("Green paint", "Green_Paint", "gloss metal"), ("Cream rim", "Cream_Rim", "satin"),
             ("Red wheel", "Red_Wheel", "painted"), ("Gold", "Gold_Metal", "polished"),
             ("Silver rod", "Silver_Rod", "metal"), ("Gunmetal", "Gunmetal", "metal"),
             ("Black metal", "Chimney_Black", "chimney"), ("Roof grey", "Roof_Grey", "metal"),
             ("Glass", "Window_Glass", "glossy"), ("Smoke", "White_Smoke", "soft white")]


def hexof(name):
    c = bpy.data.materials[name].diffuse_color
    return "#%02X%02X%02X" % tuple(round(255 * (12.92 * v if v <= 0.0031308 else 1.055 * v ** (1 / 2.4) - 0.055))
                                   for v in c[:3])


swatches = [swatch(m[1]) for m in MATERIALS]

# parts overview
EXPLODE = [("Horn", (0, -1.6, 1.0)), ("Ear", (0, -1.7, 0.6)), ("Eye", (0, -2.0, 1.5)), ("Muzzle", (0, -2.1, -0.4)),
           ("Nostril", (0, -2.6, -0.4)), ("Mouth", (0, -2.2, -1.4)), ("LowerLip", (0, -2.2, -1.6)),
           ("Face", (0, -2.0, 0)), ("Forelock", (0, -1.1, 1.3)), ("Beard", (0, -1.0, -1.2)), ("Mane", (0, -0.7, 0)),
           ("Bell", (0, 0, 1.4)), ("Chimney", (0, -0.2, 1.5)), ("Steam_Dome", (0, 0.2, 1.1)),
           ("Cab_Roof", (0, 2.0, 1.2)), ("Cab", (0, 2.0, 0)), ("Glass", (0, 2.0, 0)), ("Gold_WindowTrim", (0, 2.0, 0)),
           ("Gold_Outline", (0, 2.0, 0)), ("Bolts_Cab", (0, 2.0, 0)), ("Gold_Buffer", (0, 2.6, 0)),
           ("Gold_BeltKnob", (0, 2.0, 0)), ("Coupler_Socket", (0, 2.6, 0)), ("Wheel", (0, 0, -1.3)),
           ("ConnectingRod", (0, 0, -2.5)), ("Cylinder", (0, 0, -0.5)), ("PistonRod", (0, -0.4, -0.5))]
parts_png = spread(EXPLODE, view("parts", az=90, skip=SMOKE, margin=1.03))((1262, 564))


# ---------------------------------------------------------------- composition
def load(path):
    img = bpy.data.images.load(path, check_existing=False)
    w, h = img.size
    a = np.empty(w * h * 4, dtype=np.float32)
    img.pixels.foreach_get(a)
    bpy.data.images.remove(img)
    return a.reshape(h, w, 4)[::-1].copy()


def rgb(c):
    return np.array(c, dtype=np.float32) / 255


canvas = np.zeros((H, W, 3), dtype=np.float32) + rgb((24, 23, 24))
yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)


def rounded(x, y, w, h, r, fill=None, border=None, bw=2.0):
    sl = (slice(y, y + h), slice(x, x + w))
    px, py = xx[sl] - x + 0.5, yy[sl] - y + 0.5
    qx = np.abs(px - w / 2) - (w / 2 - r)
    qy = np.abs(py - h / 2) - (h / 2 - r)
    d = np.hypot(np.maximum(qx, 0), np.maximum(qy, 0)) + np.minimum(np.maximum(qx, qy), 0) - r
    for color, a in ((fill, np.clip(0.5 - d, 0, 1)), (border, np.clip(bw / 2 + 0.5 - np.abs(d + bw / 2), 0, 1))):
        if color is not None:
            a = a[..., None]
            canvas[sl] = canvas[sl] * (1 - a) + rgb(color) * a


def over(rgba, x, y):
    h, w, _ = rgba.shape
    sl = (slice(y, y + h), slice(x, x + w))
    a = rgba[..., 3:4]
    canvas[sl] = canvas[sl] * (1 - a) + rgba[..., :3] * a


PANEL, EDGE, TAB, INK, DIM = (36, 34, 35), (168, 134, 66), (48, 41, 30), (255, 232, 176), (188, 180, 168)
texts = []


def box(label, x, y, w, h):
    rounded(x, y, w, h, 14, fill=PANEL, border=EDGE)
    size = min(24, int((w - 30) / (len(label) * 0.66)))
    pill = min(w - 16, int(len(label) * size * 0.68 + 36))
    rounded(x + (w - pill) // 2, y + 10, pill, 36, 10, fill=TAB, border=EDGE)
    texts.append((label, x + w / 2, y + 28, size, INK))


for label, x, y, w, h, png in panels:
    box(label, x, y, w, h)
    over(load(png), x + 4, y + LABEL)

BY, BH = 2650, 626
box("MESH PARTS (EXPLODED SIDE)", 24, BY - 0, 1270, BH)
EX = load(parts_png)
over(EX, 24 + (1270 - EX.shape[1]) // 2, BY + 56)

box("MATERIAL + COLOR PALETTE", 1308, BY, 1868, BH)
for i, ((label, mat, finish), png) in enumerate(zip(MATERIALS, swatches)):
    cx, cy = 1326 + (i % 7) * 262, BY + 120 + (i // 7) * 230
    img = load(png)
    img = img.reshape(90, 2, 90, 2, 4).mean((1, 3))
    over(img, cx, cy + 14)
    texts.append((label, cx + 174, cy + 34, 22, (240, 232, 218)))
    texts.append((hexof(mat), cx + 174, cy + 64, 19, DIM))
    texts.append((finish, cx + 174, cy + 92, 18, DIM))

# text is rendered in a throwaway scene and laid on top
ts = bpy.data.scenes.new("Text")
font = bpy.data.fonts.load("C:/Windows/Fonts/segoeuib.ttf", check_existing=True)
mats = {}
for s, cx, cy, size, color in texts:
    if color not in mats:
        m = bpy.data.materials.new("txt")
        m.use_nodes = True
        nt = m.node_tree
        e = nt.nodes.new("ShaderNodeEmission")
        e.inputs["Color"].default_value = tuple((v / 255) ** 2.2 for v in color) + (1,)
        nt.links.new(e.outputs[0], nt.nodes["Material Output"].inputs["Surface"])
        mats[color] = m
    cu = bpy.data.curves.new("txt", "FONT")
    cu.body, cu.size, cu.font = s, size, font
    cu.align_x, cu.align_y = "CENTER", "CENTER"
    cu.materials.append(mats[color])
    o = bpy.data.objects.new("txt", cu)
    o.location = (cx - W / 2, H / 2 - cy, 0)
    ts.collection.objects.link(o)
tc_data = bpy.data.cameras.new("TextCam")
tc_data.type, tc_data.ortho_scale, tc_data.clip_end = "ORTHO", max(W, H), 5000
tc = bpy.data.objects.new("TextCam", tc_data)
tc.location = (0, 0, 1000)
ts.collection.objects.link(tc)
ts.camera = tc
ts.render.engine = "BLENDER_EEVEE"
ts.render.resolution_x, ts.render.resolution_y = W, H
ts.render.film_transparent = True
ts.view_settings.view_transform = "Standard"
ts.render.image_settings.file_format = "PNG"
ts.render.image_settings.color_mode = "RGBA"
ts.render.filepath = PANELS + "/labels.png"
bpy.ops.render.render(write_still=True, scene=ts.name)
over(load(PANELS + "/labels.png"), 0, 0)

out = bpy.data.images.new("sheet", W, H, alpha=True)
rgba = np.ones((H, W, 4), dtype=np.float32)
rgba[..., :3] = np.clip(canvas, 0, 1)
out.pixels.foreach_set(np.ascontiguousarray(rgba[::-1]).ravel())
out.filepath_raw, out.file_format = f"{ROOT}/{NAME}_ReferenceSheet.png", "PNG"
out.save()
print("SHEET", out.filepath_raw)
