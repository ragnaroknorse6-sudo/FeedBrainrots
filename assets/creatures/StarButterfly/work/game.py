# Builds the light Roblox version of StarButterfly. Run headless, never in the artist's open session:
#   blender.exe --background --factory-startup --python work/game.py
# Writes StarButterfly_Game.blend/.fbx, textures/game/*.png, work/game_parts.json and a preview render.
import bpy, json, os
import numpy as np
from mathutils import Vector

ROOT = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/StarButterfly"
NAME = "StarButterfly"
GTEX = ROOT + "/textures/game"
os.makedirs(GTEX, exist_ok=True)

bpy.ops.wm.read_factory_settings(use_empty=True)
ns = {"Q": 0.5}
exec(open(ROOT + "/work/build.py", encoding="utf-8").read(), ns)
col = ns["col"]
bpy.context.view_layer.update()


def pixels(path):
    img = bpy.data.images.load(path, check_existing=False)
    w, h = img.size
    a = np.empty(w * h * 4, dtype=np.float32)
    img.pixels.foreach_get(a)
    bpy.data.images.remove(img)
    return a.reshape(h, w, 4)  # row 0 = bottom


def write(name, rgba):
    h, w, _ = rgba.shape
    img = bpy.data.images.new(f"{NAME}_{name}", w, h, alpha=True)
    img.pixels.foreach_set(np.ascontiguousarray(rgba, dtype=np.float32).ravel())
    img.filepath_raw, img.file_format = f"{GTEX}/{NAME}_{name}.png", "PNG"
    img.save()
    img.pack()
    return img


# ---------------------------------------------------------------- textures
# one head atlas so the face survives as a single textured part: skin below, eye and flat colours above
atlas = np.ones((1024, 1024, 4), dtype=np.float32)
atlas[:512] = pixels(f"{ROOT}/textures/{NAME}_head.png")
atlas[512:, :512] = pixels(f"{ROOT}/textures/{NAME}_eye.png")
SWATCH = {"SB_EyeWhite": (0, (245, 232, 240)), "SB_EyeGlint": (1, (255, 255, 255)), "SB_Mouth": (2, (70, 20, 50)),
          "SB_EyeWhite_fill": (3, (245, 232, 240))}
for i, rgb in SWATCH.values():
    atlas[512:, 512 + i * 128: 640 + i * 128, :3] = np.array(rgb, dtype=np.float32) / 255
head_img = write("head", atlas)

# wings: front face only (full resolution), opaque, plus a grey glow mask for Roblox emissives
wing_img = {}
for tag in ("upper", "lower"):
    front = pixels(f"{ROOT}/textures/{NAME}_wing_{tag}.png")[:, :1024].copy()
    emit = pixels(f"{ROOT}/textures/{NAME}_wing_{tag}_emit.png")[:, :512]
    front[..., 3] = 1
    wing_img[tag] = write(f"wing_{tag}", front)
    mask = np.ones((512, 512, 4), dtype=np.float32)
    lum = lambda c: c[..., :3].mean(axis=-1)
    mask[..., :3] = np.clip((lum(emit) / np.maximum(lum(front[::2, ::2]), 0.05) - 0.55) / 0.45, 0, 1)[..., None]
    write(f"wing_{tag}_glow", mask)


def tex_material(name, img):
    return ns["material"](name, color=(255, 255, 255), rough=0.55, tex=img, emit_tex=img, emit_strength=0.12)


# ---------------------------------------------------------------- merge into rigid groups
GROUPS = {
    "Head": ["Head", "EyeWhite_L", "EyeWhite_R", "Eye_L", "Eye_R", "EyeHighlights_L", "EyeHighlights_R", "Mouth"],
    "Thorax": ["Thorax", "Neck", "Waist", "WingSocketUpper_L", "WingSocketUpper_R",
               "WingSocketLower_L", "WingSocketLower_R"],
    "Abdomen": ["Abdomen"],
}
PARENT = {"Thorax": None, "Head": "Thorax", "Abdomen": "Thorax"}
for s in ("L", "R"):
    GROUPS.update({f"Antenna_{s}": [f"Antenna_{s}"], f"Star_{s}": [f"Star_{s}"],
                   f"UpperArm_{s}": [f"UpperArm_{s}"], f"Forearm_{s}": [f"Forearm_{s}", f"Hand_{s}"],
                   f"Thigh_{s}": [f"Thigh_{s}"], f"Shin_{s}": [f"Shin_{s}", f"Foot_{s}"],
                   f"WingUpper_{s}": [f"WingUpper_{s}"], f"WingLower_{s}": [f"WingLower_{s}"]})
    PARENT.update({f"Antenna_{s}": "Head", f"Star_{s}": f"Antenna_{s}", f"UpperArm_{s}": "Thorax",
                   f"Forearm_{s}": f"UpperArm_{s}", f"Thigh_{s}": "Thorax", f"Shin_{s}": f"Thigh_{s}",
                   f"WingUpper_{s}": "Thorax", f"WingLower_{s}": "Thorax"})

# Roblox parts carry one colour each (sRGB)
FLAT = {"Thorax": (176, 87, 138), "Abdomen": (162, 80, 150), "Antenna": (130, 58, 130), "Star": (255, 205, 100),
        "UpperArm": (160, 78, 135), "Forearm": (160, 78, 135), "Thigh": (160, 78, 135), "Shin": (163, 80, 137)}

mats = {"Head": tex_material("Game_Head", head_img)}
for tag, key in (("upper", "WingUpper"), ("lower", "WingLower")):
    mats[key] = tex_material(f"Game_Wing_{tag}", wing_img[tag])

built = {}
for group, names in GROUPS.items():
    kind = group.split("_")[0]
    verts, faces, uvs = [], [], []
    for n in names:
        ob = bpy.data.objects[n]
        me, mw = ob.data, ob.matrix_world
        base = len(verts)
        verts += [mw @ v.co for v in me.vertices]
        layer = me.uv_layers.active.data if me.uv_layers else None
        mat = me.materials[0].name.split(".")[0]
        for p in me.polygons:
            faces.append([base + i for i in p.vertices])
            src = [layer[i].uv.copy() for i in p.loop_indices] if layer else None
            if kind == "Head":
                if mat == "SB_HeadSkin":
                    uvs.append([(u.x, u.y * 0.5) for u in src])
                elif mat == "SB_EyeGloss":
                    uvs.append([(u.x * 0.5, 0.5 + u.y * 0.5) for u in src])
                else:
                    i = SWATCH[mat][0]
                    uvs.append([(0.5625 + i * 0.125, 0.75)] * len(p.loop_indices))
            elif kind.startswith("Wing"):
                uvs.append([((u.x - 0.5 if u.x > 0.5 else u.x) * 2, u.y) for u in src])
    origin = bpy.data.objects[names[0]].matrix_world.translation.copy()
    mat = mats.get(kind) or ns["material"](f"Game_{group}", FLAT[kind], rough=0.5, emit=FLAT[kind],
                                           emit_strength=0.9 if kind == "Star" else 0.08)
    built[group] = (verts, faces, uvs or None, mat, origin)

for o in list(col.objects):
    bpy.data.objects.remove(o, do_unlink=True)

made = {}
for group, (verts, faces, uvs, mat, origin) in built.items():
    made[group] = ns["make_object"](f"{NAME}_{group}", verts, faces, mat, uvs=uvs, origin=origin)
bpy.context.view_layer.update()
for group, ob in made.items():
    if PARENT[group]:
        ns["set_parent"](ob, made[PARENT[group]])
bpy.context.view_layer.update()

# ---------------------------------------------------------------- report, export, save
parts = {}
for group, ob in made.items():
    pts = [ob.matrix_world @ v.co for v in ob.data.vertices]
    lo = [min(p[i] for p in pts) for i in range(3)]
    hi = [max(p[i] for p in pts) for i in range(3)]
    parts[ob.name] = {
        "tris": sum(len(p.vertices) - 2 for p in ob.data.polygons),
        "pivot": list(ob.matrix_world.translation), "min": lo, "max": hi,
        "parent": f"{NAME}_{PARENT[group]}" if PARENT[group] else None,
        "color": list(FLAT.get(group.split("_")[0], (255, 255, 255))),
    }
with open(ROOT + "/work/game_parts.json", "w") as fh:
    json.dump(parts, fh, indent=1)

studio = open(ROOT + "/work/studio.py", encoding="utf-8").read()
sn = {}
exec(studio, sn)
sn["shot"]("game_front", 0, res=(900, 900), center=(0, 0.3, 3.05), scale=6.7)
sn["shot"]("game_34", 35, 8, res=(900, 900))
bpy.ops.wm.save_as_mainfile(filepath=f"{ROOT}/{NAME}_Game.blend")
# No emission textures in the FBX: Roblox would blend them into the colour map. The two glow masks travel as
# the colour textures of two throwaway planes instead, so Studio uploads them and they can be wired up as
# SurfaceAppearance emissive masks. Done after saving, so the .blend keeps its look and has no extra parts.
for m in {o.data.materials[0] for o in made.values()}:
    bsdf = m.node_tree.nodes["Principled BSDF"]
    for link in list(bsdf.inputs["Emission Color"].links):
        m.node_tree.links.remove(link)
    bsdf.inputs["Emission Color"].default_value = (0, 0, 0, 1)
    bsdf.inputs["Emission Strength"].default_value = 0.0
for i, tag in enumerate(("upper", "lower")):
    img = bpy.data.images.load(f"{GTEX}/{NAME}_wing_{tag}_glow.png")
    x = -0.3 + 0.4 * i
    verts = [Vector((x, 0.3, 2.9)), Vector((x + 0.2, 0.3, 2.9)), Vector((x + 0.2, 0.3, 3.1)), Vector((x, 0.3, 3.1))]
    mat = ns["material"](f"Mask_{tag}", (255, 255, 255), tex=img)
    made[f"Mask_{tag}"] = ns["make_object"](f"{NAME}_Mask_{tag}", verts, [(0, 1, 2, 3)], mat,
                                            uvs=[[(0, 0), (1, 0), (1, 1), (0, 1)]], origin=verts[0])

bpy.ops.object.select_all(action="DESELECT")
for o in made.values():
    o.select_set(True)
bpy.ops.export_scene.fbx(filepath=f"{ROOT}/{NAME}_Game.fbx", use_selection=True, global_scale=0.01,
                         apply_unit_scale=True, apply_scale_options="FBX_SCALE_ALL", object_types={"MESH"},
                         mesh_smooth_type="FACE", use_mesh_modifiers=True, add_leaf_bones=False,
                         path_mode="COPY", embed_textures=True)

print("GAME parts", len(parts), "tris", sum(p["tris"] for p in parts.values()),
      "max", max((p["tris"], n) for n, p in parts.items()))
