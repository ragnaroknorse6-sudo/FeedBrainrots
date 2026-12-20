# Builds the light, coloured Roblox version of LighthouseSeahorse.
# Run: blender --background --factory-startup --python game.py
# Writes LighthouseSeahorse_Game.blend/.fbx and textures/LighthouseSeahorse_palette.png.
import bpy, os
import numpy as np
from mathutils import Vector, Matrix

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
NAME = "LighthouseSeahorse"
os.makedirs(ROOT + "/textures", exist_ok=True)

ns = {"LOW": True, "__file__": HERE + "/build.py"}
exec(open(HERE + "/build.py", encoding="utf-8").read(), ns)
model = ns["model"]
bpy.context.view_layer.update()

# one palette texture: a 32 px block per material, every face's UVs sit in the middle of its block
used = []
for o in model.objects:
    for m in o.data.materials:
        if m not in used:
            used.append(m)
CELL = 32
pix = np.ones((CELL, CELL * len(used), 4), dtype=np.float32)
for i, m in enumerate(used):
    pix[:, i * CELL:(i + 1) * CELL, :3] = np.array(m["srgb"][:3], dtype=np.float32) / 255
img = bpy.data.images.new(NAME + "_palette", CELL * len(used), CELL, alpha=True)
img.pixels.foreach_set(pix.ravel())
img.filepath_raw, img.file_format = f"{ROOT}/textures/{NAME}_palette.png", "PNG"
img.save()
img.pack()

# rigid groups; anything not listed here belongs to the hat's metalwork
GROUPS = {"Head": ("Head", "Brow", "Smile", "Snout", "Eye"), "Body": ("Body", "Back", "Spine"),
          "Fin_L": ("Fin_L",), "Fin_R": ("Fin_R",), "Glass": ("Lantern_Glass",), "Light": ("Lantern_Light",),
          "Lantern": ("Lantern",)}
members = {g: [] for g in GROUPS}
for o in model.objects:
    members[next(g for g, pre in GROUPS.items() if o.name.startswith(pre))].append(o)


def palette_material(name, m_like=None):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    tex = nt.nodes.new("ShaderNodeTexImage")
    tex.image, tex.interpolation = img, "Closest"
    nt.links.new(tex.outputs["Color"], nt.nodes["Principled BSDF"].inputs["Base Color"])
    nt.nodes["Principled BSDF"].inputs["Roughness"].default_value = 0.45
    if m_like:
        m.diffuse_color = m_like.diffuse_color
    return m


shared = palette_material("Game_Palette")
made = []
for group, objs in members.items():
    verts, faces, uvs, smooth = [], [], [], []
    for o in objs:
        base = len(verts)
        verts += [o.matrix_world @ v.co for v in o.data.vertices]
        for p in o.data.polygons:
            faces.append([base + i for i in p.vertices])
            u = (used.index(o.data.materials[p.material_index]) + 0.5) / len(used)
            uvs.extend([(u, 0.5)] * len(p.vertices))
    lo = Vector([min(v[i] for v in verts) for i in range(3)])
    hi = Vector([max(v[i] for v in verts) for i in range(3)])
    origin = (lo + hi) / 2
    me = bpy.data.meshes.new(f"{NAME}_{group}")
    me.from_pydata([tuple(v - origin) for v in verts], [], faces)
    me.uv_layers.new(name="UVMap").data.foreach_set("uv", [c for uv in uvs for c in uv])
    me.materials.append(shared)
    for p in me.polygons:
        p.use_smooth = True
    me.set_sharp_from_angle(angle=0.8)
    o = bpy.data.objects.new(f"{NAME}_{group}", me)
    o.location = origin
    made.append(o)

for o in list(model.objects):
    bpy.data.objects.remove(o, do_unlink=True)
for o in made:
    model.objects.link(o)
bpy.context.view_layer.update()
for o in made:
    print("PART", o.name, sum(len(p.vertices) - 2 for p in o.data.polygons))

bpy.ops.wm.save_as_mainfile(filepath=f"{ROOT}/{NAME}_Game.blend")
bpy.ops.object.select_all(action="DESELECT")
for o in made:
    o.select_set(True)
bpy.ops.export_scene.fbx(filepath=f"{ROOT}/{NAME}_Game.fbx", use_selection=True, global_scale=0.01,
                         apply_unit_scale=True, apply_scale_options="FBX_SCALE_ALL", object_types={"MESH"},
                         mesh_smooth_type="FACE", add_leaf_bones=False, path_mode="COPY", embed_textures=True)
