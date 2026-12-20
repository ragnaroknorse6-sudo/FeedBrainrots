# Builds the light Roblox version of QueenBee. Run headless, never in the artist's open session:
#   blender.exe --background --factory-startup --python work/game.py
# Writes QueenBee_Game.blend/.fbx, textures/QueenBee_atlas.png and work/game_parts.json.
import bpy, bmesh, json
import numpy as np
from mathutils import Vector

ROOT = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/QueenBee"
NAME = "QueenBee"

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.context.scene.name = NAME
ns = {"Q": 0.45}
exec(open(ROOT + "/work/build.py", encoding="utf-8").read(), ns)
col = ns["col"]
bpy.context.view_layer.update()


def pixels(name):
    img = bpy.data.images["QB_" + name]
    w, h = img.size
    a = np.empty(w * h * 4, dtype=np.float32)
    img.pixels.foreach_get(a)
    return a.reshape(h, w, 4)  # row 0 = bottom


def srgb(c):
    return [12.92 * v if v <= 0.0031308 else 1.055 * v ** (1 / 2.4) - 0.055 for v in c[:3]]


# ---------------------------------------------------------------- one 1024 atlas for the whole creature
atlas = np.ones((1024, 1024, 4), dtype=np.float32)


def place(img, x, y, w, h):
    ys = (np.arange(h) * img.shape[0] / h).astype(int)
    xs = (np.arange(w) * img.shape[1] / w).astype(int)
    atlas[y:y + h, x:x + w, :3] = img[ys][:, xs, :3]
    return (x / 1024, y / 1024, w / 1024, h / 1024)


REGION = {"QB_HeadSkin": place(pixels("head"), 0, 0, 1024, 512),
          "QB_EyeGloss": place(pixels("eye"), 896, 512, 128, 128),
          "QB_Wood": place(pixels("wood"), 896, 640, 128, 256)}
for kind, x in (("upper", 0), ("lower", 448)):
    img = pixels("wing_" + kind)
    REGION["QB_Wing_" + kind] = place(img, x, 512, 448, int(448 * img.shape[0] / img.shape[1]))
swatches = {}
for o in col.objects:
    if o.type != "MESH":
        continue
    m = o.data.materials[0]
    if m.name in REGION or m.name in swatches:
        continue
    i = len(swatches)
    x, y = (i % 14) * 64, 776 + (i // 14) * 64
    assert y + 64 <= 1024, "atlas is out of swatch cells"
    rgb = srgb(m.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value)
    atlas[y:y + 64, x:x + 64, :3] = np.array(rgb, dtype=np.float32)
    swatches[m.name] = ((x + 32) / 1024, (y + 32) / 1024)
out = bpy.data.images.new(NAME + "_atlas", 1024, 1024, alpha=False)
out.pixels.foreach_set(atlas.ravel())
out.filepath_raw, out.file_format = f"{ROOT}/textures/{NAME}_atlas.png", "PNG"
out.save()
out.pack()
mat = ns["material"]("Game_Atlas", (255, 255, 255), rough=0.45, tex=out, emit=0.06)


def atlas_uvs(name, src, count):
    if name in swatches:
        return [swatches[name]] * count
    x, y, w, h = REGION[name]
    if name == "QB_Wood":  # the wood UVs run past 1 at the seam and along the handle
        src = [(min(u, 1.0), min(v * 0.8, 1.0)) for u, v in src]
    return [(x + u * w, y + v * h) for u, v in src]


# ---------------------------------------------------------------- merge into rigid parts
FACE = [f"{n}_{s}" for n in ("EyeWhite", "Eye", "EyeHighlights", "Eyelashes", "Eyebrow") for s in "LR"]
names = [o.name for o in col.objects if o.type == "MESH"]


def starting(*prefixes):
    return [n for n in names if n.startswith(prefixes)]


GROUPS = {"Head": ["Head", "Mouth"] + FACE, "Crown": starting("Crown"), "Torso": starting("Torso_", "Neck", "Wing" "Joint", "WingClasp"),
          "HiveDress": starting("HiveRing"), "Door": starting("Door"), "Dipper": starting("Dipper")}
for s in "LR":
    GROUPS.update({f"Antenna_{s}": [f"Antenna_{s}", f"AntennaTip_{s}"], f"Foot_{s}": [f"Foot_{s}"],
                   f"Arm_{s}": [f"UpperArm_{s}", f"Forearm_{s}", f"Hand_{s}"],
                   f"WingUpper_{s}": [f"WingUpper_{s}", f"WingUpper_{s}_Border"],
                   f"WingLower_{s}": [f"WingLower_{s}", f"WingLower_{s}_Border"]})
used = [n for group in GROUPS.values() for n in group]
assert sorted(used) == sorted(names), f"ungrouped or doubled: {set(names) ^ set(used)}"
FRONT_FACING = ("EyeWhite", "Eye_", "EyeHighlights")  # open discs on the face

built = {}
for group, members in GROUPS.items():
    verts, faces, uvs = [], [], []
    for n in members:
        ob = bpy.data.objects[n]
        me, mw = ob.data, ob.matrix_world
        base = len(verts)
        verts += [mw @ v.co for v in me.vertices]
        layer = me.uv_layers.active.data if me.uv_layers else None
        for p in me.polygons:
            face = [base + i for i in p.vertices]
            src = [tuple(layer[i].uv) for i in p.loop_indices] if layer else None
            uv = atlas_uvs(me.materials[0].name, src, len(face))
            if n.startswith(FRONT_FACING) and p.normal.y > 0:
                face.reverse()
                uv.reverse()
            faces.append(face)
            uvs.append(uv)
    built[group] = (verts, faces, uvs, bpy.data.objects[members[0]].matrix_world.translation.copy())

for o in list(col.objects):
    bpy.data.objects.remove(o, do_unlink=True)

made = {}
for group, (verts, faces, uvs, origin) in built.items():
    # make_object recalculates normals, which would flip the face discs, so build these directly
    me = bpy.data.meshes.new(f"{NAME}_{group}")
    me.from_pydata([tuple(v - origin) for v in verts], [], faces)
    me.uv_layers.new(name="UVMap").data.foreach_set("uv", [c for f in uvs for uv in f for c in uv])
    for p in me.polygons:
        p.use_smooth = True
    me.set_sharp_from_angle(angle=0.9)
    me.materials.append(mat)
    ob = bpy.data.objects.new(f"{NAME}_{group}", me)
    ob.location = origin
    col.objects.link(ob)
    made[group] = ob
bpy.context.view_layer.update()

# ---------------------------------------------------------------- report, save, export
parts = {}
for group, ob in made.items():
    pts = [ob.matrix_world @ v.co for v in ob.data.vertices]
    parts[ob.name] = {"tris": sum(len(p.vertices) - 2 for p in ob.data.polygons),
                      "pivot": list(ob.matrix_world.translation),
                      "min": [min(p[i] for p in pts) for i in range(3)],
                      "max": [max(p[i] for p in pts) for i in range(3)]}
with open(ROOT + "/work/game_parts.json", "w") as fh:
    json.dump(parts, fh, indent=1)

sn = {}
exec(open(ROOT + "/work/studio.py", encoding="utf-8").read(), sn)
sn["scene"].render.engine = "BLENDER_EEVEE"
sn["shot"]("game_front", 0, res=(700, 800), center=(0, 0, 3.05), scale=6.9)
sn["shot"]("game_34", 35, 10, res=(700, 800), center=(0, 0, 3.05), scale=6.9)
sn["shot"]("game_back", 180, res=(700, 800), center=(0, 0, 3.05), scale=6.9)
bpy.ops.wm.save_as_mainfile(filepath=f"{ROOT}/{NAME}_Game.blend")

# no emission in the FBX: Roblox would blend it into the colour map
bsdf = mat.node_tree.nodes["Principled BSDF"]
for link in list(bsdf.inputs["Emission Color"].links):
    mat.node_tree.links.remove(link)
bsdf.inputs["Emission Strength"].default_value = 0.0
bpy.ops.object.select_all(action="DESELECT")
for o in made.values():
    o.select_set(True)
bpy.ops.export_scene.fbx(filepath=f"{ROOT}/{NAME}_Game.fbx", use_selection=True, global_scale=0.01,
                         apply_unit_scale=True, apply_scale_options="FBX_SCALE_ALL", object_types={"MESH"},
                         mesh_smooth_type="FACE", add_leaf_bones=False, bake_anim=False,
                         path_mode="COPY", embed_textures=True)
print("GAME parts", len(parts), "tris", sum(p["tris"] for p in parts.values()),
      "max", max((p["tris"], n) for n, p in parts.items()))
