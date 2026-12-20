# Exports every kit piece to assets/world/<name>.fbx, writes the layout numbers
# for step W2 and saves WorldKit.blend. Run after WorldKit_build.py in the same
# namespace, with DIR set to this folder.

import bpy, json, math, os
from mathutils import Vector


def roblox(v):
    """Blender (x, y, z) to Roblox axes."""
    return [round(v[0], 3), round(v[2], 3), round(-v[1], 3)]


kit = bpy.data.scenes["WorldKit"]
for piece in PIECES.values():
    if piece.coll.name not in kit.collection.children:
        kit.collection.children.link(piece.coll)

window = bpy.context.window_manager.windows[0]
window.scene = kit
layer = window.view_layer

pieces = {}
for name, piece in PIECES.items():
    for o in kit.collection.all_objects:
        o.select_set(False)
    objs = list(piece.coll.objects)
    for o in objs:
        o.select_set(True)
    layer.objects.active = objs[0]
    bpy.ops.export_scene.fbx(
        filepath=os.path.join(DIR, name + ".fbx"), use_selection=True, object_types={'MESH'},
        apply_unit_scale=True, apply_scale_options="FBX_SCALE_UNITS", axis_forward="-Z", axis_up="Y",
        bake_space_transform=True, mesh_smooth_type="FACE", add_leaf_bones=False, bake_anim=False)
    pts = [Vector(c) for o in objs for c in o.bound_box]
    lo, hi = Vector(map(min, zip(*pts))), Vector(map(max, zip(*pts)))
    pieces[name] = {
        # Studio centres imported models, so place the bounding-box centre at origin + centre.
        "centre": roblox((lo + hi) / 2),
        "size": [round(hi.x - lo.x, 3), round(hi.z - lo.z, 3), round(hi.y - lo.y, 3)],
        "triangles": sum(len(p.vertices) - 2 for o in objs for p in o.data.polygons),
        "colors": {o.name: list(PAL[o.name[len(name) + 1:]]) for o in objs},
    }

plots = []
for i in range(8):
    a = math.radians(45 * i)
    pos = (math.cos(a) * PLOT_RADIUS, math.sin(a) * PLOT_RADIUS, 0.1)
    # front (+Y in the piece) faces the generator
    plots.append({"position": roblox(pos), "yawDegrees": (45 * i + 90) % 360})

with open(os.path.join(DIR, "WorldKit_layout.json"), "w", encoding="utf-8", newline="\n") as f:
    json.dump({"plotRadius": PLOT_RADIUS, "plots": plots, "pieces": pieces}, f, indent=1)

bpy.ops.wm.save_as_mainfile(filepath=os.path.join(DIR, "WorldKit.blend"), compress=True)
