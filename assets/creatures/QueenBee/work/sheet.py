# Renders every panel and lays them out as QueenBee_ReferenceSheet.png. Exec in Blender after build.py.
import bpy, bmesh, math, os
import numpy as np
from mathutils import Vector

_here = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/QueenBee/work"
exec(open(_here + "/studio.py", encoding="utf-8").read())

W, H = 3200, 2900
LABEL = 56
panels = []  # (label, x, y, w, h, png)


def row(y, h, specs):
    x = 24
    for label, w, kw in specs:
        png = shot(f"p{len(panels):02d}", res=(w - 8, h - LABEL - 6), **kw)
        panels.append((label, x, y, w, h, png))
        x += w + 20


def at(px, fwd, py):
    return ((px - 150) * 0.016, -fwd * 0.016, (455 - py) * 0.016)


def v(az=0, only=None, elev=0, **kw):
    return dict(az=az, only=only, elev=elev, **kw)


FRONT = (0, -0.1, 3.05)
row(24, 760, [
    ("FRONT VIEW", 700, v(0, center=FRONT, scale=6.5)),
    ("LEFT SIDE VIEW", 540, v(90, center=(0, -0.15, 3.05), scale=6.5)),
    ("BACK VIEW", 700, v(180, center=FRONT, scale=6.5)),
    ("RIGHT SIDE VIEW", 540, v(-90, center=(0, -0.15, 3.05), scale=6.5)),
    ("TOP VIEW", 592, v(0, elev=90, center=(0, -0.2, 3.0), scale=5.0)),
])

FACE = ["Head", "Eye", "Mouth"]
HEADC = (0, -0.05, at(0, 0, 163)[2])
CRC = (0, 0, at(0, 0, 101)[2])
S7 = 433
row(804, 520, [
    ("HEAD - FRONT", S7, v(0, FACE, center=HEADC, scale=2.25)),
    ("HEAD - 3/4 VIEW", S7, v(38, FACE, elev=4, center=HEADC, scale=2.25)),
    ("HEAD - SIDE", S7, v(90, FACE, center=HEADC, scale=2.25)),
    ("CROWN - FRONT", S7, v(0, ["Crown"], margin=1.16)),
    ("CROWN - SIDE", S7, v(45, ["Crown"], margin=1.16)),
    ("CROWN - TOP", S7, v(0, ["Crown"], elev=90, margin=1.16)),
    ("ANTENNAE + ATTACHMENTS", 434, v(-20, ["Head", "Eye", "Mouth", "Antenna"], elev=12,
                                      center=(0, 0, at(0, 0, 140)[2]), scale=2.75)),
])
row(1344, 520, [
    ("UPPER WING - FRONT", S7, v(20, ["WingUpper_L"], margin=1.1)),
    ("UPPER WING - BACK", S7, v(200, ["WingUpper_L"], margin=1.1)),
    ("LOWER WING - FRONT", S7, v(26, ["WingLower_L"], margin=1.1)),
    ("LOWER WING - BACK", S7, v(206, ["WingLower_L"], margin=1.1)),
    ("VEIN + MEMBRANE CLOSE-UP", S7, v(20, ["WingUpper_L"], center=at(216, -34, 214), scale=1.15)),
    ("WING ROOTS + JOINTS", S7, v(180, ["Wing", "Torso"], center=at(150, -26, 260), scale=2.1)),
    ("SEGMENTED TORSO", 434, v(28, ["Torso", "Neck"], elev=8, margin=1.25)),
])
row(1884, 560, [
    ("HIVE DRESS", S7, v(24, ["HiveRing", "Door"], elev=10, margin=1.12)),
    ("ENTRANCE + WOODEN DOOR", S7, v(0, ["HiveRing", "Door"], elev=4, center=at(150, 60, 379), scale=1.45)),
    ("ARMS + SHOULDERS", S7, v(30, ["Torso", "Neck", "UpperArm", "Forearm", "Hand", "Dipper"], elev=8,
                               margin=1.08)),
    ("HAND + FINGER GRIP", S7, v(-22, ["Forearm", "Hand", "Dipper"], elev=8, center=at(128, 60, 284), scale=1.8)),
    ("HONEY DIPPER - FRONT", S7, v(0, ["Dipper"], margin=1.1)),
    ("HONEY DIPPER - ANGLED", S7, v(-55, ["Dipper"], elev=25, margin=1.1)),
    ("FEET + GROUND CONTACT", 434, v(32, ["Foot", "HiveRing_1"], elev=6, center=(0, -0.2, 0.55), scale=2.1)),
])


# ------------------------------------------------ material swatches
def swatch(name, mat_name):
    me = bpy.data.meshes.new("QB_sw")
    bm = bmesh.new()
    bmesh.ops.create_uvsphere(bm, u_segments=64, v_segments=40, radius=0.5, calc_uvs=True)
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(bpy.data.materials["QB_" + mat_name])
    o = bpy.data.objects.new("Swatch", me)
    model.objects.link(o)
    png = shot("mat_" + name, res=(200, 200), only=["Swatch"], center=(0, 0, 0), scale=1.06)
    bpy.data.objects.remove(o, do_unlink=True)
    bpy.data.meshes.remove(me)
    return png


MATERIALS = [
    ("Golden skin", "#FDD670", swatch("skin", "Skin")),
    ("Honey gold", "#FAB020", swatch("honey", "HoneyGold")),
    ("Amber", "#DB8012", swatch("amber", "Amber")),
    ("Dipper wood", "#D69448", swatch("wood", "Wood")),
    ("Door wood", "#7A421C", swatch("door", "DoorWood")),
    ("Wing blue", "#B8D8F4", swatch("wing", "WingBorder")),
    ("Crown gold", "#FFC126", swatch("gold", "CrownGold")),
    ("Foot brown", "#703E1A", swatch("foot", "Foot")),
    ("Eye brown", "#421E0C", swatch("eye", "Brow")),
]


# ------------------------------------------------ composition
def load(path):
    img = bpy.data.images.load(path, check_existing=False)
    w, h = img.size
    a = np.empty(w * h * 4, dtype=np.float32)
    img.pixels.foreach_get(a)
    bpy.data.images.remove(img)
    return a.reshape(h, w, 4)[::-1].copy()  # row 0 = top


BG, CARD, EDGE, PILL, GOLD = (20, 19, 19), (33, 31, 30), (128, 102, 40), (48, 39, 20), (255, 214, 96)
canvas = np.zeros((H, W, 3), dtype=np.float32) + np.array(BG, dtype=np.float32) / 255
yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
texts = []  # (string, x, y, size, colour, align)


def rounded(x, y, w, h, r, fill=None, border=None, bw=2.0):
    sl = (slice(y, y + h), slice(x, x + w))
    px, py = xx[sl] - x + 0.5, yy[sl] - y + 0.5
    qx = np.abs(px - w / 2) - (w / 2 - r)
    qy = np.abs(py - h / 2) - (h / 2 - r)
    d = np.hypot(np.maximum(qx, 0), np.maximum(qy, 0)) + np.minimum(np.maximum(qx, qy), 0) - r
    for color, a in ((fill, np.clip(0.5 - d, 0, 1)), (border, np.clip(bw / 2 + 0.5 - np.abs(d + bw / 2), 0, 1))):
        if color is not None:
            a = a[..., None]
            canvas[sl] = canvas[sl] * (1 - a) + np.array(color, dtype=np.float32) / 255 * a


def over(rgba, x, y):
    h, w, _ = rgba.shape
    sl = (slice(y, y + h), slice(x, x + w))
    a = rgba[..., 3:4]
    canvas[sl] = canvas[sl] * (1 - a) + rgba[..., :3] * a


def card(label, x, y, w, h):
    rounded(x, y, w, h, 16, fill=CARD, border=EDGE)
    pill = min(w - 24, int(len(label) * 16 + 48))
    rounded(x + (w - pill) // 2, y + 10, pill, 38, 12, fill=PILL, border=(186, 150, 60))
    texts.append((label, x + w / 2, y + 29, 23, GOLD, "CENTER"))


for label, x, y, w, h, png in panels:
    card(label, x, y, w, h)
    over(load(png), x + 4, y + LABEL)

card("MATERIAL + COLOR PALETTE", 24, 2464, 2250, 412)
for i, (name, hexv, png) in enumerate(MATERIALS):
    x = 60 + i * 246
    over(load(png), x, 2545)
    texts.append((name, x + 100, 2785, 25, (232, 228, 220), "CENTER"))
    texts.append((hexv, x + 100, 2825, 21, (160, 152, 136), "CENTER"))
card("SURFACE FINISH + PARTS", 2294, 2464, 882, 412)
for i, line in enumerate(("Skin: smooth matte, soft blush painted on",
                          "Hive + torso rings: glossy, one mesh per ring",
                          "Wings: translucent blue, veins in the texture",
                          "Crown + antenna tips: polished metallic gold",
                          "Dipper: wood grain, five grooved discs",
                          "Door: separate planks, knob, frame and sill",
                          "4 wings, 2 arms, 2 feet, all separate meshes")):
    texts.append((line, 2334, 2550 + i * 44, 27, (232, 228, 220), "LEFT"))

ts = bpy.data.scenes.new("QB_Text")
font = bpy.data.fonts.load("C:/Windows/Fonts/segoeuib.ttf", check_existing=True)
mats, made = {}, []
for s, cx, cy, size, color, align in texts:
    if color not in mats:
        m = bpy.data.materials.new("QB_txt")
        m.use_nodes = True
        nt = m.node_tree
        e = nt.nodes.new("ShaderNodeEmission")
        e.inputs["Color"].default_value = tuple((c / 255) ** 2.2 for c in color) + (1,)
        nt.links.new(e.outputs[0], nt.nodes["Material Output"].inputs["Surface"])
        mats[color] = m
    cu = bpy.data.curves.new("QB_txt", "FONT")
    cu.body, cu.size, cu.font = s, size, font
    cu.align_x, cu.align_y = align, "CENTER"
    cu.materials.append(mats[color])
    o = bpy.data.objects.new("QB_txt", cu)
    o.location = (cx - W / 2, H / 2 - cy, 0)
    ts.collection.objects.link(o)
    made.append(o)
tc_data = bpy.data.cameras.new("QB_TextCam")
tc_data.type, tc_data.ortho_scale = "ORTHO", W
tc_data.clip_end = 5000
tc = bpy.data.objects.new("QB_TextCam", tc_data)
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
for o in made + [tc]:
    data = o.data
    bpy.data.objects.remove(o, do_unlink=True)
    (bpy.data.cameras if isinstance(data, bpy.types.Camera) else bpy.data.curves).remove(data)
bpy.data.scenes.remove(ts)
for m in mats.values():
    bpy.data.materials.remove(m)
over(load(PANELS + "/labels.png"), 0, 0)

out = bpy.data.images.new("QB_sheet_out", W, H, alpha=True)
rgba = np.ones((H, W, 4), dtype=np.float32)
rgba[..., :3] = np.clip(canvas, 0, 1)
out.pixels.foreach_set(np.ascontiguousarray(rgba[::-1]).ravel())
SHEET = f"{ROOT}/{NAME}_ReferenceSheet.png"
out.filepath_raw, out.file_format = SHEET, "PNG"
out.save()
bpy.data.images.remove(out)
result = {"sheet": SHEET, "panels": len(panels)}
