# Renders every panel from the saved .blend and lays out LighthouseSeahorse_ReferenceSheet.png.
# Run: blender --background LighthouseSeahorse.blend --python sheet.py [-- preview]
import bpy, bmesh, math, os, sys
import numpy as np
from mathutils import Vector, Matrix

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
NAME = "LighthouseSeahorse"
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
    d.energy, d.color, d.angle = strength, color, math.radians(50)
    d.use_shadow = shadow
    o = bpy.data.objects.new(name, d)
    studio.objects.link(o)
    o.rotation_euler = Vector(toward).normalized().to_track_quat("Z", "Y").to_euler()
    o.parent = rig


sun("Key", (-0.55, -1.0, 0.75), 2.3, (1.0, 0.94, 0.86))
sun("Fill", (0.9, -0.8, 0.1), 0.6, (0.88, 0.90, 1.0), shadow=False)
sun("RimL", (-0.9, 0.7, 0.5), 1.3, (1.0, 0.85, 0.65), shadow=False)
sun("RimR", (0.9, 0.7, 0.5), 1.3, (1.0, 0.90, 0.75), shadow=False)

light = bpy.data.objects["Lantern_Light"]
lamp = sum((light.matrix_world @ v.co for v in light.data.vertices), Vector()) / len(light.data.vertices)
pl = bpy.data.lights.new("LanternSpill", "POINT")
pl.energy, pl.color, pl.shadow_soft_size, pl.use_shadow = 45, (1.0, 0.72, 0.28), 0.4, False
spill = bpy.data.objects.new("LanternSpill", pl)
spill.location = lamp + Vector((0, -0.5, -0.1))
studio.objects.link(spill)

world = scene.world or bpy.data.worlds.new("World")
scene.world = world
world.use_nodes = True
bg = world.node_tree.nodes["Background"]
bg.inputs["Color"].default_value = (0.09, 0.075, 0.065, 1)

cam_data = bpy.data.cameras.new("Camera")
cam_data.type = "ORTHO"
cam = bpy.data.objects.new("Camera", cam_data)
studio.objects.link(cam)
scene.camera = cam

scene.render.engine = "BLENDER_EEVEE"
scene.eevee.taa_render_samples = 16 if PREVIEW else 96
scene.view_settings.view_transform = "Standard"
scene.render.film_transparent = True
scene.render.image_settings.file_format = "PNG"
scene.render.image_settings.color_mode = "RGBA"


BEAMS = {}  # png path -> (lamp x, lamp y, pixels per stud)


def shot(name, az=0.0, elev=0.0, res=(800, 800), only=None, center=None, scale=None, margin=1.08, beams=False):
    """az 0 = front, 90 = character's left, 180 = back. only = object-name prefixes to show."""
    a, e = math.radians(az), math.radians(elev)
    back = Vector((math.sin(a) * math.cos(e), -math.cos(a) * math.cos(e), math.sin(e)))
    rot = Matrix.Rotation(a, 3, "Z") @ Matrix.Rotation(math.radians(90) - e, 3, "X")
    right, up = rot.col[0], rot.col[1]
    shown = []
    for o in model.objects:
        hide = only is not None and not any(o.name.startswith(p) for p in only)
        o.hide_render = hide
        if not hide:
            shown.append(o)
    spill.hide_render = only is not None and "Head" not in only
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
    if beams:
        ppu = max(res) / scale
        d = lamp - Vector(center)
        BEAMS[scene.render.filepath] = (res[0] / 2 + d.dot(right) * ppu, res[1] / 2 - d.dot(up) * ppu, ppu)
    return scene.render.filepath


W, H = 3200, 2500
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


full = dict(beams=True, margin=1.04)
row(24, 860, [
    ("FRONT VIEW", 500, view("front", az=0, **full)),
    ("LEFT SIDE VIEW", 560, view("left", az=90, **full)),
    ("BACK VIEW", 500, view("back", az=180, **full)),
    ("RIGHT SIDE VIEW", 560, view("right", az=-90, **full)),
    ("TOP VIEW", 560, view("top", az=0, elev=90, margin=1.1)),
    ("THREE-QUARTER VIEW", 520, view("quarter", az=38, elev=6, **full)),
])

FACE = ["Head", "Eye", "Brow", "Smile", "Snout"]
HAT = ["Lantern"]
row(898, 540, [
    ("FACE - FRONT", 1, view("face_front", az=0, only=FACE)),
    ("FACE - SIDE", 1, view("face_side", az=90, only=FACE)),
    ("FACE - THREE-QUARTER", 1, view("face_q", az=38, elev=6, only=FACE)),
    ("LANTERN - FRONT", 1, view("lan_front", az=0, only=HAT)),
    ("LANTERN - SIDE", 1, view("lan_side", az=90, only=HAT)),
    ("LANTERN - TOP", 1, view("lan_top", elev=90, only=HAT)),
    ("GLASS + METAL SUPPORTS", 1, view("lan_glass", az=12, elev=14, only=["Lantern_Glass", "Lantern_Strut",
                                       "Lantern_Light", "Lantern_LampBase", "Lantern_Gallery", "Lantern_Rail"])),
])

row(1452, 560, [
    ("BODY STRIPES", 420, view("stripes", az=38, only=["Body"], center=(0, -0.15, 3.0), scale=2.9)),
    ("BACK SPINES", 340, view("spines", az=108, only=["Body", "Spine", "Back"], center=(0, 0.75, 3.25), scale=2.5)),
    ("LEFT FIN", 420, view("fin_l", az=52, only=["Fin_L"])),
    ("RIGHT FIN", 420, view("fin_r", az=-52, only=["Fin_R"])),
    ("CURLED TAIL - SIDE", 440, view("tail_side", az=90, only=["Body", "Spine", "Back"],
                                     center=(0, 0.05, 0.95), scale=2.45)),
    ("CURLED TAIL - FRONT", 300, view("tail_front", az=0, only=["Body"], center=(0, 0, 0.95), scale=2.45)),
    ("SEPARATE MESH PARTS", 760, spread([
        ("Lantern_Roof", (0, 0, 1.15)), ("Lantern_Finial", (0, 0, 1.45)), ("Lantern_TopCollar", (0, 0, 0.95)),
        ("Lantern_Glass", (0, -2.6, 0.6)), ("Lantern_Strut", (0, 2.6, 0.6)), ("Lantern", (0, 0, 0.55)),
        ("Eye", (0, -2.2, 0.1)), ("Brow", (0, -1.9, 0.5)), ("Smile", (0, -2.0, -0.45)),
        ("Snout", (0, -1.6, -0.2)), ("Fin_L", (0, -2.8, -0.9)), ("Fin_R", (0, -2.8, -0.9)),
        ("Spine", (0, 2.3, 0)), ("Back", (0, 1.3, 0)),
    ], view("parts", az=90, margin=1.05))),
])


# ---------------------------------------------------------------- material swatches
def swatch(mat_name):
    bm = bmesh.new()
    bmesh.ops.create_uvsphere(bm, u_segments=64, v_segments=40, radius=0.5)
    me = bpy.data.meshes.new("sw")
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(bpy.data.materials[mat_name])
    o = bpy.data.objects.new("Swatch", me)
    model.objects.link(o)
    png = shot("mat_" + mat_name, res=(190, 190), only=["Swatch"], center=(0, 0, 0), scale=1.08)
    bpy.data.objects.remove(o, do_unlink=True)
    bpy.data.meshes.remove(me)
    return png


MATERIALS = [("Ivory skin", "#FAE4C2", "matte", "Ivory_Skin"), ("Red stripe", "#DE3428", "gloss", "Red_Stripe"),
             ("Teal metal", "#3E8680", "metallic", "Teal_Metal"), ("Gold metal", "#DEA646", "metallic", "Gold_Metal"),
             ("Lantern glass", "#FFD66E", "transparent", "Lantern_Glass"),
             ("Glow light", "#FFE06E", "emissive", "Glow_Light"), ("Eye brown", "#703816", "gloss", "Eye_Brown"),
             ("Brow brown", "#7C4822", "matte", "Brow_Brown")]
swatches = [swatch(m[3]) for m in MATERIALS]

fx_box = (2244, 2026, 932, 450)
glow_on = shot("fx_on", az=25, elev=4, res=(456, 390), only=None, center=(0, 0, 6.3), scale=4.8, beams=True)
glow_off = shot("fx_off", az=25, elev=4, res=(456, 390), only=None, center=(0, 0, 6.3), scale=4.8, beams=False)


# ---------------------------------------------------------------- composition
def load(path):
    img = bpy.data.images.load(path, check_existing=False)
    w, h = img.size
    a = np.empty(w * h * 4, dtype=np.float32)
    img.pixels.foreach_get(a)
    bpy.data.images.remove(img)
    return a.reshape(h, w, 4)[::-1].copy()


def beam_layer(rgba, info):
    """warm side beams and halo drawn behind the render, kept apart from the model"""
    h, w, _ = rgba.shape
    lx, ly, ppu = info
    py, px = np.mgrid[0:h, 0:w].astype(np.float32)
    dx, dy = np.abs(px - lx) / ppu, np.abs(py - ly) / ppu
    half = 0.16 + 0.34 * dx
    wedge = np.clip(1 - (dy / half) ** 2, 0, 1) * np.clip(1 - dx / 2.6, 0, 1) * np.clip((dx - 0.3) / 0.3, 0, 1)
    halo = np.exp(-((dx ** 2 + dy ** 2) / 0.8))
    a = np.clip(wedge * 0.62 + halo * 0.45, 0, 0.8) * (1 - rgba[..., 3])
    total = a + rgba[..., 3]
    out = rgba.copy()
    warm = np.array((1.0, 0.76, 0.32), dtype=np.float32)
    out[..., :3] = (rgba[..., :3] * rgba[..., 3:4] + warm * a[..., None]) / np.maximum(total, 1e-5)[..., None]
    out[..., 3] = total
    return out


def panel_image(png):
    img = load(png)
    return beam_layer(img, BEAMS[png]) if png in BEAMS else img


def rgb(c):
    return np.array(c, dtype=np.float32) / 255


canvas = np.zeros((H, W, 3), dtype=np.float32) + rgb((17, 15, 15))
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


PANEL, EDGE, TAB, INK, DIM = (31, 27, 26), (150, 118, 62), (48, 39, 27), (255, 232, 176), (188, 176, 156)
texts = []


def box(label, x, y, w, h):
    rounded(x, y, w, h, 14, fill=PANEL, border=EDGE)
    size = min(24, int((w - 30) / (len(label) * 0.66)))
    pill = min(w - 16, int(len(label) * size * 0.68 + 36))
    rounded(x + (w - pill) // 2, y + 10, pill, 36, 10, fill=TAB, border=EDGE)
    texts.append((label, x + w / 2, y + 28, size, INK))


for label, x, y, w, h, png in panels:
    box(label, x, y, w, h)
    over(panel_image(png), x + 4, y + LABEL)

box("MATERIAL + COLOR PALETTE", 24, 2026, 1610, 450)
for i, ((name, hexv, finish, _), png) in enumerate(zip(MATERIALS, swatches)):
    x = 40 + i * 198
    over(load(png), x, 2110)
    texts.append((name, x + 95, 2334, 23, (240, 232, 218)))
    texts.append((hexv, x + 95, 2372, 20, DIM))
    texts.append((finish, x + 95, 2406, 20, DIM))

box("BUILD NOTES", 1648, 2026, 582, 450)
for i, note in enumerate(("Lantern hat: separate teal, glass and gold parts",
                          "Body and curled tail: one mesh, 2 materials",
                          "Each back spine is its own mesh",
                          "Two fins, four rounded lobes each",
                          "Eyes, brows and smile: separate meshes",
                          "Snout opening is the only nostril detail",
                          "Beams and glow: render effect, not geometry")):
    texts.append((note, 1939, 2118 + i * 50, 23, (240, 232, 218)))

box("LIGHTING FX  (LEFT: BEAMS ON / RIGHT: OFF)", *fx_box)
over(panel_image(glow_on), fx_box[0] + 6, fx_box[1] + LABEL)
over(load(glow_off), fx_box[0] + 470, fx_box[1] + LABEL)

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
tc_data.type, tc_data.ortho_scale, tc_data.clip_end = "ORTHO", W, 5000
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
