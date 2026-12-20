# Turns the low-poly build into the game model and exports the FBX.
# Run: blender -b --factory-startup -P BubbleGenerator_build.py -P BubbleGenerator_export.py -- --low
# One mesh per (moving part, material), named <Group>__<Material>.
import bpy, bmesh, os, json, math
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
HEIGHT_STUDS = 60.0  # at least 10 Roblox characters tall
MAX_TRIS = 20000
scene = bpy.context.scene

# Parts that are hidden or only for the reference renders.
SKIP = ("Under_", "Mech_Floor", "Tank_Liquid", "Funnel_InnerSeam", "Funnel_FloorSeam",
        "Tank_Bubble_Glint", "Nameplate_ScrewSlot", "Base_DeckLip")


def group_of(o):
    n = o.name
    if n.startswith("Funnel_"):
        return "Lid"
    if n.startswith("Tank_Glass"):
        return "Dome"
    mat = o.material_slots[0].material.name  # the gauge is recoloured, so one part
    if n.startswith(("Mech_Shaft", "Mech_AirTube", "Mech_Hub")) and mat == "Tank_Mechanism":
        return "Gauge"
    if n.startswith("Tank_Bubble"):
        return "Bubbles"
    return "Body"


groups = {}
bpy.context.view_layer.update()
dg = bpy.context.evaluated_depsgraph_get()
for o in list(scene.objects):
    if o.type != "MESH" or o.name.startswith(SKIP) or "_Glint" in o.name:
        continue
    me = bpy.data.meshes.new_from_object(o.evaluated_get(dg))
    me.transform(o.matrix_world)
    groups.setdefault((group_of(o), o.material_slots[0].material.name), []).append(me)

zs = [v.co.z for ms in groups.values() for me in ms for v in me.vertices]
scale = HEIGHT_STUDS / (max(zs) - min(zs))
floor = min(zs)

for o in list(scene.objects):
    bpy.data.objects.remove(o)

manifest = {"height": HEIGHT_STUDS, "parts": {}}


def srgb(m):
    c = m.diffuse_color
    return [round(255 * (12.92 * v if v <= 0.0031308 else 1.055 * v ** (1 / 2.4) - 0.055)) for v in c[:3]]


# Roblox rejects a mesh over the triangle limit: split those into pieces.
pieces = []
for (group, mat), meshes in sorted(groups.items()):
    buckets, count = [[]], 0
    for me in meshes:
        n = sum(len(p.vertices) - 2 for p in me.polygons)
        if count + n > MAX_TRIS * 0.9 and buckets[-1]:
            buckets.append([])
            count = 0
        buckets[-1].append(me)
        count += n
    for i, bucket in enumerate(buckets):
        pieces.append((group, mat, f"_{i + 1}" if len(buckets) > 1 else "", bucket))

for group, mat, suffix, meshes in pieces:
    bm = bmesh.new()
    for me in meshes:
        bm.from_mesh(me)
    for v in bm.verts:
        v.co = Vector((v.co.x, v.co.y, v.co.z - floor)) * scale
    bmesh.ops.triangulate(bm, faces=bm.faces)
    name = f"{group}__{mat}{suffix}"
    out = bpy.data.meshes.new(name)
    bm.to_mesh(out)
    tris = len(bm.faces)
    bm.free()
    material = bpy.data.materials[mat]
    out.materials.clear()
    out.materials.append(material)
    out.set_sharp_from_angle(angle=math.radians(40))
    for p in out.polygons:
        p.use_smooth = True
    o = bpy.data.objects.new(name, out)
    scene.collection.objects.link(o)
    pts = [v.co for v in out.vertices]
    lo = Vector([min(p[i] for p in pts) for i in range(3)])
    hi = Vector([max(p[i] for p in pts) for i in range(3)])
    c = (lo + hi) / 2
    out.transform(__import__("mathutils").Matrix.Translation(-c))
    o.location = c
    size = hi - lo
    # Roblox axes: x = x, y = z, z = -y
    manifest["parts"][name] = {
        "tris": tris, "color": srgb(material),
        "center": [round(c.x, 3), round(c.z, 3), round(-c.y, 3)],
        "size": [round(size.x, 3), round(size.z, 3), round(size.y, 3)],
    }
    print("PART", name, tris, "OVER" if tris > MAX_TRIS else "")

manifest["tris"] = sum(p["tris"] for p in manifest["parts"].values())
with open(os.path.join(HERE, "BubbleGenerator_game.json"), "w") as f:
    json.dump(manifest, f, indent=1)
bpy.ops.export_scene.fbx(
    filepath=os.path.join(HERE, "BubbleGenerator_game.fbx"), object_types={"MESH"},
    apply_scale_options="FBX_SCALE_UNITS", axis_forward="-Z", axis_up="Y", mesh_smooth_type="FACE",
)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "BubbleGenerator_game.blend"))
print("TOTAL", len(manifest["parts"]), manifest["tris"], "scale", scale)
