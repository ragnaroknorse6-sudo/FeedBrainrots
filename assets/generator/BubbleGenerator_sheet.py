# Renders views of BubbleGenerator.blend and assembles the reference sheet.
# Run: blender -b BubbleGenerator.blend -P BubbleGenerator_sheet.py -- <work dir> [panel ids...]
# With panel ids, only those are rendered again; the sheet is always rebuilt.
import bpy, math, os, sys
from mathutils import Vector, Matrix

HERE = os.path.dirname(os.path.abspath(__file__))
args = sys.argv[sys.argv.index("--") + 1:]
WORK, ONLY = args[0], args[1:]
os.makedirs(WORK, exist_ok=True)

scene = bpy.context.scene
COLS = {c.name[3:]: c for c in scene.collection.children}

# Render setup ----------------------------------------------------------------
scene.render.engine = "CYCLES"
prefs = bpy.context.preferences.addons["cycles"].preferences
for kind in ("OPTIX", "CUDA", "HIP", "ONEAPI"):
    try:
        prefs.compute_device_type = kind
        prefs.get_devices()
    except TypeError:
        continue
    if any(d.type == kind for d in prefs.devices):
        for d in prefs.devices:
            d.use = d.type == kind
        scene.cycles.device = "GPU"
        break
print("DEVICE", scene.cycles.device)
scene.cycles.samples = 48
scene.cycles.use_denoising = True
scene.cycles.transparent_max_bounces = 32
scene.render.film_transparent = True
scene.view_settings.view_transform = "Standard"
scene.view_settings.look = "None"

world = bpy.data.worlds.new("Studio")
scene.world = world
world.use_nodes = True
nt = world.node_tree
tc = nt.nodes.new("ShaderNodeTexCoord")
sep = nt.nodes.new("ShaderNodeSeparateXYZ")
ramp = nt.nodes.new("ShaderNodeValToRGB")
nt.links.new(tc.outputs["Generated"], sep.inputs[0])
nt.links.new(sep.outputs["Z"], ramp.inputs["Fac"])
els = ramp.color_ramp.elements
els[0].position, els[0].color = 0.0, (0.16, 0.14, 0.12, 1)
els[1].position, els[1].color = 1.0, (0.55, 0.62, 0.75, 1)
els.new(0.12).color = (0.8, 0.72, 0.62, 1)
els.new(0.3).color = (0.2, 0.22, 0.27, 1)
nt.links.new(ramp.outputs["Color"], nt.nodes["Background"].inputs["Color"])

cam = bpy.data.objects.new("SheetCam", bpy.data.cameras.new("SheetCam"))
scene.collection.objects.link(cam)
scene.camera = cam
cam.data.type = "ORTHO"

# Sun lights follow the camera so every view is lit the same way.
suns = []
for name, az, el, power, color in (
    ("Key", -38, 40, 2.6, (1.0, 0.95, 0.86)),
    ("Fill", 55, 12, 0.9, (0.75, 0.85, 1.0)),
    ("Rim", 160, 45, 2.2, (0.8, 0.9, 1.0)),
):
    l = bpy.data.lights.new(name, "SUN")
    l.energy, l.color, l.angle = power, color, math.radians(20)
    o = bpy.data.objects.new(name, l)
    scene.collection.objects.link(o)
    suns.append((o, az, el))


def direction(az, el):
    """Unit vector from the target towards the camera. az 0 = front (-Y), +90 = +X."""
    a, e = math.radians(az), math.radians(el)
    return Vector((math.sin(a) * math.cos(e), -math.cos(a) * math.cos(e), math.sin(e)))


def bounds(objs):
    pts = []
    for o in objs:
        if o.type == "MESH":
            pts += [o.matrix_world @ Vector(c) for c in o.bound_box]
    return pts


def shoot(pid, az, el, size, cols=None, names=None, hide=(), only_objs=None, margin=1.08, focus=None, span=None):
    """cols: collections to show (None = all). names: name prefixes to keep."""
    path = os.path.join(WORK, pid + ".png")
    if ONLY and pid not in ONLY and os.path.exists(path):
        return path
    visible = []
    for cname, col in COLS.items():
        for o in col.objects:
            show = cols is None or cname in cols
            if show and names:
                show = o.name.startswith(tuple(names))
            if show and hide:
                show = not o.name.startswith(tuple(hide))
            o.hide_render = not show
            if show:
                visible.append(o)
    w, h = size
    scene.render.resolution_x, scene.render.resolution_y = w, h
    d = direction(az, el)
    rot = d.to_track_quat("Z", "Y")
    right, up = rot @ Vector((1, 0, 0)), rot @ Vector((0, 1, 0))
    if focus is None:
        pts = bounds(visible)
        xs = [p.dot(right) for p in pts]
        ys = [p.dot(up) for p in pts]
        zs = [p.dot(d) for p in pts]
        centre = right * (min(xs) + max(xs)) / 2 + up * (min(ys) + max(ys)) / 2 + d * (min(zs) + max(zs)) / 2
        need = max((max(xs) - min(xs)) / w, (max(ys) - min(ys)) / h) * max(w, h) * margin
    else:
        centre, need = Vector(focus), span
    cam.location = centre + d * 40
    cam.rotation_euler = rot.to_euler()
    cam.data.ortho_scale = span if span and focus is None else need
    for o, az_off, el_l in suns:
        o.rotation_euler = direction(az + az_off, el_l if el > -30 else -el_l - 10).to_track_quat("Z", "Y").to_euler()
    scene.render.filepath = path
    bpy.ops.render.render(write_still=True)
    return path


# Panels ------------------------------------------------------------------------
V = (500, 640)
C = (500, 430)
views = [
    ("v_hero", "THREE-QUARTER VIEW", dict(az=-32, el=18, size=V)),
    ("v_front", "FRONT VIEW", dict(az=0, el=0, size=V, span=12.6)),
    ("v_left", "LEFT SIDE VIEW", dict(az=-90, el=0, size=V, span=12.6)),
    ("v_back", "BACK VIEW", dict(az=180, el=0, size=V, span=12.6)),
    ("v_right", "RIGHT SIDE VIEW", dict(az=90, el=0, size=V, span=12.6)),
    ("v_top", "TOP VIEW", dict(az=0, el=89.9, size=V)),
]
BUB = ["Tank_Bubble", "Mech_", "Tank_Lower"]
close = [
    ("f_front", "FUNNEL - FRONT", dict(az=0, el=0, size=C, cols=["Funnel"])),
    ("f_side", "FUNNEL - SIDE 3/4", dict(az=60, el=24, size=C, cols=["Funnel"])),
    ("f_under", "FUNNEL - UNDERSIDE", dict(az=0, el=-55, size=C, cols=["Funnel"])),
    ("f_in", "FUNNEL - INTERIOR (TOP)", dict(az=0, el=70, size=C, cols=["Funnel"])),
    ("t_glass", "BUBBLE TANK", dict(az=-20, el=10, size=C, cols=["Tank", "Collar"])),
    ("t_inner", "TANK INTERIOR - BUBBLES + MECHANISM", dict(az=0, el=16, size=C, cols=["Tank"], names=BUB)),
    ("col", "UPPER METAL COLLAR", dict(az=-18, el=24, size=C, cols=["Collar"])),
    ("b_front", "BODY - FRONT PANELS", dict(az=0, el=8, size=C, cols=["Body"])),
    ("b_side", "BODY - SIDE PANELS", dict(az=90, el=12, size=C, cols=["Body"])),
    ("b_rear", "BODY - REAR HATCH", dict(az=180, el=12, size=C, cols=["Body"])),
    ("name", "NAMEPLATE", dict(az=0, el=6, size=C, cols=["Nameplate"])),
    ("s_pets", "PETS PLAQUE + CHUTE", dict(az=-38, el=10, size=C, cols=["Plaques"], names=["Sign_PETS", "Chute_PETS"])),
    ("s_brain", "BRAINROT PLAQUE + CHUTE", dict(az=0, el=10, size=C, cols=["Plaques"], names=["Sign_BRAINROT", "Chute_BRAINROT"])),
    ("s_rare", "RARE DROPS PLAQUE + CHUTE", dict(az=38, el=10, size=C, cols=["Plaques"], names=["Sign_RAREDROPS", "Chute_RAREDROPS"])),
    ("g_main", "MAIN GEAR", dict(az=0, el=0, size=C, cols=["Gears"], names=["Gear_Right"], _az=90)),
    ("g_drive", "GEAR + PINION + SHAFTS", dict(az=62, el=14, size=C, cols=["Gears"], names=["Gear_Right", "Pinion_Right"])),
    ("p_all", "PIPING - FULL SYSTEM", dict(az=-35, el=22, size=C, cols=["Pipes"])),
    ("p_rear", "PIPING - REAR ARRANGEMENT", dict(az=180, el=14, size=C, cols=["Pipes"])),
    ("c_front", "CONTROL PANEL - FACE", dict(az=0, el=24, size=C, cols=["Console"])),
    ("c_angle", "CONTROL PANEL - 3/4", dict(az=52, el=26, size=C, cols=["Console"])),
    ("va_red", "RED VALVE - FACE", dict(az=90, el=0, size=C, cols=["Valves"], names=["Valve_Red"])),
    ("va_side", "VALVE STEM + BRACKET", dict(az=25, el=18, size=C, cols=["Valves"], names=["Valve_Gold"])),
    ("ba_top", "LOWER BASE", dict(az=-20, el=34, size=C, cols=["Base"], hide=["Under_"])),
    ("ba_under", "BASE - UNDERSIDE", dict(az=0, el=-90 + 0.1, size=C, cols=["Base"])),
]
for pid, _, kw in views + close:
    if "_az" in kw:
        kw["az"] = kw.pop("_az")
    shoot(pid, **kw)
    print("DONE", pid)

# Material swatches ---------------------------------------------------------------
MATS = [
    ("Gold_Polished", "Polished gold", "#E8AC34"), ("Navy_Paint", "Navy paint", "#203A60"),
    ("Blue_Enamel", "Blue enamel", "#1E76BE"), ("Cyan_Enamel", "Cyan enamel", "#34ACD6"),
    ("Glass_Cyan", "Blue glass", "#6EE1FA"), ("Gunmetal", "Dark gunmetal", "#3A4456"),
    ("Toggle_Steel", "Toggle steel", "#BEC6D0"), ("Plastic_Red", "Red plastic", "#DE2824"),
    ("Plastic_Green", "Green plastic", "#3CC83C"), ("Plastic_Yellow", "Yellow plastic", "#FAC41E"),
    ("Sign_Inset", "Sign inset", "#122838"),
]
swatch_objs = []
for col in COLS.values():
    for o in col.objects:
        o.hide_render = True
for i, (mname, _, _) in enumerate(MATS):
    import bmesh
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=5, radius=0.45)
    me = bpy.data.meshes.new("Swatch")
    bm.to_mesh(me)
    bm.free()
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(bpy.data.materials[mname])
    o = bpy.data.objects.new("Swatch", me)
    scene.collection.objects.link(o)
    o.location = (i * 1.2, -60, 0)
    swatch_objs.append(o)
SW = (len(MATS) * 180, 180)
scene.render.resolution_x, scene.render.resolution_y = SW
cam.location = ((len(MATS) - 1) * 0.6, -100, 0)
cam.rotation_euler = (math.radians(90), 0, 0)
cam.data.ortho_scale = len(MATS) * 1.2
for o, az_off, el in suns:
    o.rotation_euler = direction(az_off, el).to_track_quat("Z", "Y").to_euler()
scene.render.filepath = os.path.join(WORK, "swatches.png")
bpy.ops.render.render(write_still=True)

# Sheet ------------------------------------------------------------------------
sheet = bpy.data.scenes.new("Sheet")
W = 3060
TITLE, GAP = 110, 10
H = TITLE + 690 + 4 * 480 + 340
PW = 510


def srgb_lin(c):
    return tuple(((v / 255) / 12.92 if v / 255 <= 0.04045 else (((v / 255) + 0.055) / 1.055) ** 2.4) for v in c)


def flat(name, rgb=None, image=None):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    nt.nodes.clear()
    out = nt.nodes.new("ShaderNodeOutputMaterial")
    em = nt.nodes.new("ShaderNodeEmission")
    if image:
        tex = nt.nodes.new("ShaderNodeTexImage")
        tex.image = bpy.data.images.load(image, check_existing=False)
        nt.links.new(tex.outputs["Color"], em.inputs["Color"])
        mix = nt.nodes.new("ShaderNodeMixShader")
        tr = nt.nodes.new("ShaderNodeBsdfTransparent")
        nt.links.new(tex.outputs["Alpha"], mix.inputs["Fac"])
        nt.links.new(tr.outputs[0], mix.inputs[1])
        nt.links.new(em.outputs[0], mix.inputs[2])
        nt.links.new(mix.outputs[0], out.inputs["Surface"])
        m.surface_render_method = "BLENDED"
    else:
        em.inputs["Color"].default_value = (*srgb_lin(rgb), 1)
        nt.links.new(em.outputs[0], out.inputs["Surface"])
    return m


def quad(x, y, w, h, mat, z):
    """x, y = top-left corner in sheet pixels."""
    me = bpy.data.meshes.new("q")
    me.from_pydata([(x, -y - h, z), (x + w, -y - h, z), (x + w, -y, z), (x, -y, z)], [], [(0, 1, 2, 3)])
    uv = me.uv_layers.new()
    for i, c in enumerate(((0, 0), (1, 0), (1, 1), (0, 1))):
        uv.data[i].uv = c
    me.materials.append(mat)
    sheet.collection.objects.link(bpy.data.objects.new("q", me))


FONT = bpy.data.fonts.load("C:/Windows/Fonts/arialbd.ttf", check_existing=True)
BG = flat("bg", (22, 23, 27))
PANEL = flat("panel", (34, 36, 43))
EDGE = flat("edge", (170, 128, 44))
TAB = flat("tab", (14, 15, 19))
YEL = flat("yel", (255, 210, 80))
WHITE = flat("white", (225, 228, 235))


def label(s, x, y, size, mat=YEL, z=5, maxw=None, align="CENTER"):
    cu = bpy.data.curves.new("t", "FONT")
    cu.body, cu.size, cu.font = s, size, FONT
    cu.align_x, cu.align_y = align, "CENTER"
    o = bpy.data.objects.new("t", cu)
    cu.materials.append(mat)
    sheet.collection.objects.link(o)
    o.location = (x, -y, z)
    if maxw:
        sheet_dg = sheet.view_layers[0]
        sheet_dg.update()
        if o.dimensions.x > maxw:
            o.scale.x = maxw / o.dimensions.x


def panel(x, y, w, h, title, image=None, ih=None):
    quad(x, y, w, h, EDGE, 0)
    quad(x + 3, y + 3, w - 6, h - 6, PANEL, 1)
    quad(x + 30, y + 10, w - 60, 34, TAB, 2)
    label(title, x + w / 2, y + 28, 21, maxw=w - 80)
    if image:
        iw = w - 10
        quad(x + 5, y + 46, iw, ih, flat("img", image=image), 3)


quad(0, 0, W, H, BG, -1)
label("BUBBLE GENERATOR  -  3D MODELLING + TEXTURING REFERENCE", W / 2, 44, 52)
label("Every panel is rendered from the same Blender model (BubbleGenerator.blend)", W / 2, 90, 23, WHITE)
y = TITLE
for i, (pid, title, kw) in enumerate(views):
    w, h = kw["size"]
    panel(i * PW + GAP / 2, y, PW - GAP, 690, title, os.path.join(WORK, pid + ".png"), (PW - GAP - 10) * h / w)
y += 690 + GAP
for i, (pid, title, kw) in enumerate(close):
    w, h = kw["size"]
    panel((i % 6) * PW + GAP / 2, y + (i // 6) * 480, PW - GAP, 480 - GAP, title,
          os.path.join(WORK, pid + ".png"), (PW - GAP - 10) * h / w)
y += 4 * 480
panel(GAP / 2, y, 2160, 320, "MATERIAL + COLOUR PALETTE")
quad(100, y + 55, len(MATS) * 180, 180, flat("sw", image=os.path.join(WORK, "swatches.png")), 3)
for i, (_, nice, hexv) in enumerate(MATS):
    label(nice, 190 + i * 180, y + 255, 20, WHITE)
    label(hexv, 190 + i * 180, y + 283, 18)
panel(2170 + GAP, y, W - 2170 - GAP - GAP / 2, 320, "SEPARATE MESHES / NOTES")
notes = [
    "Collections 01-11 match the parts on this sheet",
    "Bubbles: Tank_Bubble_01..26, one mesh each",
    "Gears spin on their *_Pivot empty (local Z)",
    "Buttons, toggles, lever: cap and housing apart",
    "Glass alpha 0.2  |  gold metallic 0.85, rough 0.3",
    "Paint: faint noise for wear and roughness variation",
]
for i, s in enumerate(notes):
    label(s, 2215, y + 82 + i * 38, 24, WHITE, maxw=W - 2260, align="LEFT")

sc = bpy.data.objects.new("c", bpy.data.cameras.new("c"))
sheet.collection.objects.link(sc)
sheet.camera = sc
sc.data.type = "ORTHO"
sc.data.ortho_scale = max(W, H)
sc.data.clip_end = 10000
sc.location = (W / 2, -H / 2, 2000)
sheet.render.engine = "BLENDER_EEVEE"
sheet.render.resolution_x, sheet.render.resolution_y = W, H
sheet.view_settings.view_transform = "Standard"
sheet.render.image_settings.file_format = "PNG"
sheet.render.filepath = os.path.join(HERE, "BubbleGenerator_reference_sheet.png")
bpy.ops.render.render(write_still=True, scene="Sheet")
print("SHEET", sheet.render.filepath, W, H)
