# Renders every panel and lays them out as StarButterfly_ReferenceSheet.png. Exec in Blender after build.py.
import bpy, math, os
import numpy as np
from mathutils import Vector

_here = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/StarButterfly/work"
exec(open(_here + "/studio.py", encoding="utf-8").read())

W, H = 3200, 2360
panels = []  # (label, x, y, w, h, png)
LABEL = 56


def row(y, h, specs):
    x = 24
    for label, w, fn in specs:
        res = (w - 8, h - LABEL - 6)
        panels.append((label, x, y, w, h, fn(res)))
        x += w + 20


def view(name, **kw):
    return lambda res: shot(name, res=res, **kw)


def obj(name):
    return bpy.data.objects[name]


def moved(offsets, fn):
    """render with parts temporarily displaced (exploded views)"""
    def run(res):
        for n, d in offsets.items():
            obj(n).delta_location = d
        try:
            return fn(res)
        finally:
            for n in offsets:
                obj(n).delta_location = (0, 0, 0)
    return run


# ------------------------------------------------ row 1: orthographic views
row(24, 760, [
    ("FRONT VIEW", 732, view("front", az=0, center=(0, 0.3, 3.03), scale=6.7)),
    ("LEFT SIDE VIEW", 480, view("left", az=90, center=(0, 0.75, 3.03), scale=6.44)),
    ("BACK VIEW", 732, view("back", az=180, center=(0, 0.3, 3.03), scale=6.7)),
    ("RIGHT SIDE VIEW", 480, view("right", az=-90, center=(0, 0.75, 3.03), scale=6.44)),
    ("TOP VIEW", 648, view("top", az=0, elev=90, center=(0, 0.75, 3.0), scale=7.3)),
])

# ------------------------------------------------ row 2: head, antennae, wing surfaces
FACE = ["Head", "Eye", "Mouth", "Antenna"]
row(804, 520, [
    ("HEAD - FRONT", 433, view("head_front", az=0, only=FACE, center=(0, 0, 3.86), scale=1.72)),
    ("HEAD - SIDE", 433, view("head_side", az=90, only=FACE, center=(0, -0.05, 3.86), scale=1.72)),
    ("ANTENNAE + STARS", 433, view("antennae", az=-18, elev=4, only=["Head", "Eye", "Mouth", "Antenna", "Star"],
                                   center=(0, 0, 4.75), scale=3.05)),
    ("UPPER WING - FRONT", 433, view("up_front", az=30, only=["WingUpper_L"], margin=1.1)),
    ("UPPER WING - BACK", 433, view("up_back", az=210, only=["WingUpper_L"], margin=1.1)),
    ("LOWER WING - FRONT", 433, view("low_front", az=30, only=["WingLower_L"], margin=1.1)),
    ("LOWER WING - BACK", 434, view("low_back", az=210, only=["WingLower_L"], margin=1.1)),
])

# ------------------------------------------------ row 3: body, joints, attachments, parts
pivots = []
for n in ("WingUpper_L", "WingUpper_R", "WingLower_L", "WingLower_R"):
    me = bpy.data.meshes.new("SB_pivot")
    import bmesh
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=3, radius=0.055)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(bpy.data.materials["SB_StarGold"])
    p = bpy.data.objects.new("Pivot_" + n, me)
    model.objects.link(p)
    p.location = obj(n).matrix_world.translation + Vector((0, 0.11, 0))
    p.hide_render = True
    pivots.append(p)

ALL = [o.name for o in model.objects if not o.name.startswith("Pivot_")]
spread = {"WingUpper_L": (0.55, 0.15, 0.22), "WingUpper_R": (-0.55, 0.15, 0.22),
          "WingLower_L": (0.55, 0.15, -0.22), "WingLower_R": (-0.55, 0.15, -0.22),
          "WingSocketUpper_L": (0.2, 0.18, 0.1), "WingSocketUpper_R": (-0.2, 0.18, 0.1),
          "WingSocketLower_L": (0.2, 0.18, -0.1), "WingSocketLower_R": (-0.2, 0.18, -0.1)}
explode = {"Neck": (0, 0, 0.22), "Head": (0, 0, 0.3), "Antenna_L": (0.12, 0, 0.3), "Antenna_R": (-0.12, 0, 0.3),
           "Star_L": (0.08, 0, 0.22), "Star_R": (-0.08, 0, 0.22),
           "EyeWhite_L": (0.72, -0.5, 0.05), "EyeWhite_R": (-0.72, -0.5, 0.05), "Eye_L": (0.52, -0.6, 0),
           "Eye_R": (-0.52, -0.6, 0), "Mouth": (0, -0.8, -0.14),
           "Waist": (0, 0, -0.18), "Abdomen": (0, 0.1, -0.5),
           "UpperArm_L": (0.42, 0, 0), "UpperArm_R": (-0.42, 0, 0), "Forearm_L": (0.18, 0, -0.14),
           "Forearm_R": (-0.18, 0, -0.14), "Hand_L": (0.1, 0, -0.18), "Hand_R": (-0.1, 0, -0.18),
           "Thigh_L": (0.55, -0.1, -0.35), "Thigh_R": (-0.55, -0.1, -0.35), "Shin_L": (0.07, 0, -0.24),
           "Shin_R": (-0.07, 0, -0.24), "Foot_L": (0.04, 0, -0.24), "Foot_R": (-0.04, 0, -0.24),
           "WingUpper_L": (2.4, 0, 0.45), "WingUpper_R": (-2.4, 0, 0.45),
           "WingLower_L": (2.4, 0, -0.55), "WingLower_R": (-2.4, 0, -0.55),
           "WingSocketUpper_L": (1.35, 0, 0.15), "WingSocketUpper_R": (-1.35, 0, 0.15),
           "WingSocketLower_L": (1.35, 0, -0.3), "WingSocketLower_R": (-1.35, 0, -0.3)}


def attach_shot(res):
    moves = dict(spread)
    for p in pivots:
        p.delta_location = spread[p.name[6:]]
    return moved(moves, view("attach", az=157, elev=6, only=["Thorax", "Wing", "Pivot_", "Neck", "Waist"],
                             center=(0, 0.55, 2.82), scale=4.1))(res)


row(1344, 560, [
    ("BODY + ABDOMEN", 520, view("body", az=58, elev=4, only=["Thorax", "Neck", "Waist", "Abdomen"], margin=1.12)),
    ("ARM JOINTS", 460, view("arm", az=12, only=["Thorax", "UpperArm_L", "Forearm_L", "Hand_L"], margin=1.12)),
    ("LEG JOINTS", 460, view("leg", az=62, only=["Thigh_L", "Shin_L", "Foot_L"], margin=1.12)),
    ("WING ATTACHMENTS + PIVOTS", 740, attach_shot),
    ("SEPARATE MESH PARTS", 892, moved(explode, view("parts", az=0, elev=0, only=ALL, margin=1.05))),
])
for p in pivots:
    bpy.data.objects.remove(p, do_unlink=True)


# ------------------------------------------------ swatches
def swatch_sphere(name, color, rough, metal=0.0, emit=None, strength=0.0, coat=0.0):
    m = bpy.data.materials.new("SB_sw_" + name)
    m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]

    def lin(c):
        return tuple((v / 255 / 12.92) if v / 255 <= 0.04045 else (((v / 255) + 0.055) / 1.055) ** 2.4 for v in c) + (1,)

    b.inputs["Base Color"].default_value = lin(color)
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    b.inputs["Coat Weight"].default_value = coat
    if emit:
        b.inputs["Emission Color"].default_value = lin(emit)
        b.inputs["Emission Strength"].default_value = strength
    me = bpy.data.meshes.new("SB_sw")
    import bmesh
    bm = bmesh.new()
    bmesh.ops.create_uvsphere(bm, u_segments=64, v_segments=40, radius=0.5)
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(m)
    o = bpy.data.objects.new("Swatch", me)
    model.objects.link(o)
    png = shot("mat_" + name, az=0, res=(170, 170), only=["Swatch"], center=(0, 0, 0), scale=1.08)
    bpy.data.objects.remove(o, do_unlink=True)
    bpy.data.meshes.remove(me)
    bpy.data.materials.remove(m)
    return png


MATERIALS = [
    ("Mauve skin", "#B85C8E", swatch_sphere("skin", (184, 92, 142), 0.5)),
    ("Matte body", "#A6529A", swatch_sphere("body", (166, 82, 154), 0.6)),
    ("Wing border", "#522A96", swatch_sphere("border", (82, 42, 150), 0.18, coat=0.6)),
    ("Magenta", "#EC66B2", swatch_sphere("magenta", (236, 102, 178), 0.25, coat=0.5)),
    ("Peach orange", "#FFAC70", swatch_sphere("peach", (255, 172, 112), 0.25, coat=0.5, emit=(255, 150, 90), strength=0.15)),
    ("Gold glow", "#FFF2A2", swatch_sphere("glow", (255, 222, 130), 0.4, emit=(255, 214, 120), strength=0.8)),
    ("Metallic gold", "#FFC454", swatch_sphere("gold", (255, 196, 84), 0.22, metal=0.85, emit=(255, 180, 70), strength=0.2)),
    ("Eye gloss", "#2A0E36", swatch_sphere("eye", (42, 14, 54), 0.04, coat=1.0)),
]
star_png = shot("sw_star", az=0, res=(200, 200), only=["Star_L"], margin=1.25)


# ------------------------------------------------ composition
def load(path):
    img = bpy.data.images.load(path, check_existing=False)
    w, h = img.size
    a = np.empty(w * h * 4, dtype=np.float32)
    img.pixels.foreach_get(a)
    bpy.data.images.remove(img)
    return a.reshape(h, w, 4)[::-1].copy()  # row 0 = top


canvas = np.zeros((H, W, 3), dtype=np.float32) + np.array((15, 12, 21), dtype=np.float32) / 255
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
            canvas[sl] = canvas[sl] * (1 - a) + np.array(color, dtype=np.float32) / 255 * a


def box_blur(a, r):
    for axis in (0, 1):
        pad = [(0, 0)] * a.ndim
        pad[axis] = (r + 1, r)
        c = np.cumsum(np.pad(a, pad), axis=axis, dtype=np.float64)
        n = a.shape[axis]
        a = ((np.take(c, np.arange(2 * r + 1, 2 * r + 1 + n), axis=axis)
              - np.take(c, np.arange(0, n), axis=axis)) / (2 * r + 1)).astype(np.float32)
    return a


def bloom(rgba, strength):
    r, g, b, a = [rgba[..., i] for i in range(4)]
    mask = ((r > 0.93) & (g > 0.72) & (b < 0.66) & (a > 0.5)).astype(np.float32)
    glow = box_blur(box_blur(box_blur(mask, 7), 7), 7)
    return glow[..., None] * np.array((1.0, 0.70, 0.30), dtype=np.float32) * strength


def over(rgba, x, y, glow=0.0):
    h, w, _ = rgba.shape
    sl = (slice(y, y + h), slice(x, x + w))
    a = rgba[..., 3:4]
    canvas[sl] = canvas[sl] * (1 - a) + rgba[..., :3] * a
    if glow:
        canvas[sl] = 1 - (1 - canvas[sl]) * (1 - np.clip(bloom(rgba, glow), 0, 1))


texts = []  # (string, centre x, centre y, size, colour)

for label, x, y, w, h, png in panels:
    rounded(x, y, w, h, 16, fill=(27, 21, 37), border=(104, 66, 140))
    pill = min(w - 24, int(len(label) * 17 + 44))
    rounded(x + (w - pill) // 2, y + 10, pill, 38, 12, fill=(66, 38, 92), border=(150, 100, 196))
    texts.append((label, x + w / 2, y + 29, 24, (242, 232, 255)))
    over(load(png), x + 4, y + LABEL, glow=0.55)

# texture reference
rounded(24, 1924, 1366, 412, 16, fill=(27, 21, 37), border=(104, 66, 140))
rounded(1410, 1924, 1766, 412, 16, fill=(27, 21, 37), border=(104, 66, 140))
for title, cx in (("TEXTURE REFERENCE", 707), ("MATERIAL + COLOR PALETTE", 2293)):
    rounded(cx - 230, 1938, 460, 40, 12, fill=(66, 38, 92), border=(150, 100, 196))
    texts.append((title, cx, 1958, 26, (242, 232, 255)))

tex_dir = ROOT + "/textures/" + NAME + "_"
wing = load(tex_dir + "wing_upper.png")[:, :1024]
head_tex = load(tex_dir + "head.png")
eye_tex = load(tex_dir + "eye.png")


def fit(img, size):
    ys = (np.arange(size) * img.shape[0] / size).astype(int)
    xs = (np.arange(size) * img.shape[1] / size).astype(int)
    return img[ys][:, xs]


def tile(img, i, name):
    x, y = 46 + i * 221, 2015
    img = fit(img, 200).copy()
    img[..., 3] = 1.0
    rounded(x - 4, y - 4, 208, 208, 14, fill=(14, 10, 20), border=(150, 100, 196))
    over(img, x, y)
    texts.append((name, x + 100, y + 236, 24, (225, 214, 240)))


def flat(img, color):
    a = img[..., 3:4]
    out = img.copy()
    out[..., :3] = img[..., :3] * a + np.array(color, dtype=np.float32) / 255 * (1 - a)
    return out


tile(wing[300:780, 300:780], 0, "Wing gradient")
tile(wing[430:700, 620:890], 1, "Wing veins")
tile(head_tex[190:300, 330:440], 2, "Matte skin")
border_patch = wing[20:300, 20:300]
tile(flat(border_patch, (82, 42, 150)), 3, "Glossy wing edge")
tile(flat(load(star_png), (20, 14, 28)), 4, "Star emissive")
tile(flat(eye_tex, (20, 14, 28)), 5, "Glossy eye")

for i, (name, hexv, png) in enumerate(MATERIALS):
    x = 1434 + i * 216
    over(load(png), x + 14, 2025, glow=0.6 if "Gold" in name else 0.0)
    texts.append((name, x + 99, 2232, 23, (225, 214, 240)))
    texts.append((hexv, x + 99, 2272, 20, (165, 150, 190)))

# labels: rendered as Blender text in a throwaway scene, then laid on top
ts = bpy.data.scenes.new("SB_Text")
font = bpy.data.fonts.load("C:/Windows/Fonts/segoeuib.ttf", check_existing=True)
mats = {}
made = []
for s, cx, cy, size, color in texts:
    if color not in mats:
        m = bpy.data.materials.new("SB_txt")
        m.use_nodes = True
        nt = m.node_tree
        e = nt.nodes.new("ShaderNodeEmission")
        e.inputs["Color"].default_value = tuple((v / 255) ** 2.2 for v in color) + (1,)
        nt.links.new(e.outputs[0], nt.nodes["Material Output"].inputs["Surface"])
        mats[color] = m
    cu = bpy.data.curves.new("SB_txt", "FONT")
    cu.body, cu.size, cu.font = s, size, font
    cu.align_x, cu.align_y = "CENTER", "CENTER"
    cu.materials.append(mats[color])
    o = bpy.data.objects.new("SB_txt", cu)
    o.location = (cx - W / 2, H / 2 - cy, 0)
    ts.collection.objects.link(o)
    made.append(o)
tc_data = bpy.data.cameras.new("SB_TextCam")
tc_data.type, tc_data.ortho_scale = "ORTHO", W
tc = bpy.data.objects.new("SB_TextCam", tc_data)
tc.location = (0, 0, 1000)
tc_data.clip_end = 5000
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
bpy.data.scenes.remove(ts)
over(load(PANELS + "/labels.png"), 0, 0)

out = bpy.data.images.new("SB_sheet_out", W, H, alpha=True)
rgba = np.ones((H, W, 4), dtype=np.float32)
rgba[..., :3] = np.clip(canvas, 0, 1)
out.pixels.foreach_set(np.ascontiguousarray(rgba[::-1]).ravel())
SHEET = f"{ROOT}/{NAME}_ReferenceSheet.png"
out.filepath_raw, out.file_format = SHEET, "PNG"
out.save()
bpy.data.images.remove(out)
result = {"sheet": SHEET, "panels": len(panels)}
