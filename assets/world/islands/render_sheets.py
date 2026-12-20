# Renders a reference sheet per island (six ortho views, a three-quarter view
# and close-ups) into assets/world/islands/sheets. Run after build_islands.py in
# the same namespace (needs DIR and ISLES).

import bpy, math, os
import numpy as np
from mathutils import Vector

OUT = os.path.join(DIR, "sheets")
os.makedirs(OUT, exist_ok=True)
scene = bpy.data.scenes["SkyIslands"]

for o in [o for o in scene.collection.objects]:
    bpy.data.objects.remove(o)
cam = bpy.data.objects.new("SheetCamera", bpy.data.cameras.new("SheetCamera"))
cam.data.clip_end = 20000
scene.collection.objects.link(cam)
scene.camera = cam
for name, energy, rot in (("Sun", 3.6, (math.radians(48), 0, math.radians(35))),
                          ("Fill", 1.1, (math.radians(65), 0, math.radians(215))),
                          ("Under", 0.6, (math.radians(140), 0, math.radians(0)))):
    light = bpy.data.objects.new(name, bpy.data.lights.new(name, "SUN"))
    light.data.energy = energy
    light.rotation_euler = rot
    scene.collection.objects.link(light)
world = scene.world or bpy.data.worlds.new("SheetSky")
scene.world = world
world.use_nodes = True
bg = world.node_tree.nodes["Background"]
bg.inputs["Color"].default_value = (0.055, 0.07, 0.1, 1)
bg.inputs["Strength"].default_value = 1.0
scene.render.engine = "BLENDER_EEVEE"
scene.view_settings.view_transform = "Standard"
scene.render.resolution_x = scene.render.resolution_y = 640


def shoot(path, target, direction, ortho=None, distance=4000, lens=50):
    d = Vector(direction).normalized()
    cam.data.type = "ORTHO" if ortho else "PERSP"
    if ortho:
        cam.data.ortho_scale = ortho
    cam.data.lens = lens
    cam.location = Vector(target) + d * distance
    cam.rotation_euler = d.to_track_quat("Z", "Y").to_euler()
    scene.render.filepath = path
    bpy.ops.render.render(write_still=True, scene=scene.name)


def sheet(name):
    coll = bpy.data.collections[name]
    for other in scene.collection.children:
        other.hide_render = other != coll
    isl = ISLES[name]
    spec = isl.spec
    pts = [Vector(c) for o in coll.objects for c in o.bound_box]
    lo, hi = Vector(map(min, zip(*pts))), Vector(map(max, zip(*pts)))
    mid = (lo + hi) / 2
    size = max(hi - lo) * 1.06
    R = spec["radius"]
    a, w = spec["falls"][0]
    out = Vector((math.cos(a), math.sin(a), 0))
    shots = [
        ("front", mid, (0, -1, 0), dict(ortho=size)),
        ("back", mid, (0, 1, 0), dict(ortho=size)),
        ("left", mid, (-1, 0, 0), dict(ortho=size)),
        ("right", mid, (1, 0, 0), dict(ortho=size)),
        ("top", mid, (0, -0.0001, 1), dict(ortho=size)),
        ("bottom", mid, (0, -0.0001, -1), dict(ortho=size)),
        ("hero", mid, (0.7, -1, 0.45), dict(distance=size * 2.1)),
        ("cliff", isl.rim(a + 0.3, 0, -spec["depth"] * 0.25), (math.cos(a + 0.3), math.sin(a + 0.3), 0.12), dict(distance=spec["depth"] * 1.1)),
        ("grass", isl.rim(a + 0.45, 30), (0.3, -0.6, 0.6), dict(distance=75)),
        ("vegetation", isl.rim(a - 0.35, 20, 8), (math.cos(a - 0.6), math.sin(a - 0.6), 0.45), dict(distance=110)),
        ("waterfall", isl.rim(a, 0, -55), tuple(out + Vector((-out.y, out.x, 0)) * 0.45 + Vector((0, 0, 0.2))), dict(distance=230)),
        ("floaters", coll.objects[f"{name}_FloatRock1"].bound_box[0], (0.6, -1, 0.3), dict(distance=130)),
    ]
    tiles = []
    for label, target, direction, kw in shots:
        if label == "floaters":
            ob = coll.objects[f"{name}_FloatRock1"]
            target = sum((Vector(c) for c in ob.bound_box), Vector()) / 8
            d = max(ob.dimensions) * 4.5
            direction, kw = (math.cos(math.atan2(target.y, target.x) + 0.5), math.sin(math.atan2(target.y, target.x) + 0.5), 0.3), dict(distance=d)
        path = os.path.join(OUT, f"{name}_{label}.png")
        shoot(path, target, direction, **kw)
        img = bpy.data.images.load(path)
        px = np.empty(640 * 640 * 4, np.float32)
        img.pixels.foreach_get(px)
        tiles.append(px.reshape(640, 640, 4))
        bpy.data.images.remove(img)
        os.remove(path)
    rows = [np.concatenate(tiles[i:i + 4], 1) for i in (0, 4, 8)]
    full = np.concatenate(rows[::-1], 0)
    res = bpy.data.images.new("sheet", 2560, 1920, alpha=True)
    res.pixels.foreach_set(full.ravel())
    res.filepath_raw = os.path.join(OUT, f"{name}.png")
    res.file_format = "PNG"
    res.save()
    bpy.data.images.remove(res)
    for other in scene.collection.children:
        other.hide_render = False


for name in ISLES:
    sheet(name)
