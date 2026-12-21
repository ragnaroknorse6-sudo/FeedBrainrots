"""Models the path, plaza, pond and bridge pieces.

blender --background --python assets/world/paths/build_path_kit.py

Writes PathKit.fbx, PathKit.blend and preview.png beside this file. Studio sizes
and colours each piece itself (paths_setup.luau), so only the shapes matter.
"""

import math
import os
import random

import bmesh
import bpy
from mathutils import Matrix, Vector

HERE = os.path.dirname(os.path.abspath(__file__))
rng = random.Random(3)

bpy.ops.wm.read_factory_settings(use_empty=True)


def finish(name, bm, smooth=False):
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    bm.free()
    for face in mesh.polygons:
        face.use_smooth = smooth
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    return obj


def bevel(bm, width, segments):
    bmesh.ops.bevel(
        bm, geom=list(bm.edges), offset=width, segments=segments, profile=0.5, affect="EDGES"
    )


def box(bm, size, at=(0, 0, 0)):
    made = bmesh.ops.create_cube(bm, size=1)["verts"]
    bmesh.ops.scale(bm, vec=size, verts=made)
    bmesh.ops.translate(bm, vec=at, verts=made)


def ball(bm, size, at=(0, 0, 0), detail=2):
    made = bmesh.ops.create_icosphere(bm, subdivisions=detail, radius=0.5)["verts"]
    bmesh.ops.scale(bm, vec=size, verts=made)
    bmesh.ops.translate(bm, vec=at, verts=made)


def tube(bm, radius, height, at=(0, 0, 0), top=None, sides=10):
    made = bmesh.ops.create_cone(
        bm,
        cap_ends=True,
        segments=sides,
        radius1=radius,
        radius2=radius if top is None else top,
        depth=height,
    )["verts"]
    bmesh.ops.translate(bm, vec=at, verts=made)


def leaf(bm, length, width, turn, tilt, root=(0, 0, 0)):
    """A pointed, folded leaf, seen from both sides."""
    spine = [(0, 0), (length * 0.4, length * 0.1), (length, 0)]
    a = Vector((0, 0, spine[0][1]))
    mid = Vector((spine[1][0], 0, spine[1][1]))
    tip = Vector((length, 0, 0))
    left = Vector((spine[1][0], width / 2, spine[1][1] + width * 0.18))
    right = Vector((spine[1][0], -width / 2, spine[1][1] + width * 0.18))
    place = Matrix.Translation(root) @ Matrix.Rotation(turn, 4, "Z") @ Matrix.Rotation(-tilt, 4, "Y")
    for tri in ((a, mid, left), (mid, tip, left), (a, right, mid), (mid, right, tip)):
        for order, lift in ((tri, 0), (tri[::-1], -0.02)):
            bm.faces.new([bm.verts.new(place @ (p + Vector((0, 0, lift)))) for p in order])


def brick():
    bm = bmesh.new()
    box(bm, (1, 1, 1))
    bevel(bm, 0.16, 3)
    return finish("Brick", bm, smooth=True)


def grass_tuft():
    bm = bmesh.new()
    for i in range(11):
        leaf(bm, rng.uniform(0.7, 1.2), 0.2, i * 2.4, rng.uniform(0.7, 1.35))
    return finish_raw("GrassTuft", bm)


def leaf_clump():
    bm = bmesh.new()
    for i in range(14):
        high = i >= 9
        leaf(
            bm,
            rng.uniform(0.55, 0.85) * (0.8 if high else 1),
            rng.uniform(0.4, 0.55),
            i * 2.4,
            rng.uniform(0.55, 0.9) if high else rng.uniform(0.1, 0.45),
            (0, 0, 0.12 if high else 0),
        )
    return finish_raw("LeafClump", bm)


def finish_raw(name, bm):
    # Leaves keep both windings, so their normals must not be recalculated.
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    bm.free()
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    return obj


def flower():
    petals = bmesh.new()
    for i in range(5):
        a = i * math.tau / 5
        made = bmesh.ops.create_icosphere(petals, subdivisions=2, radius=0.5)["verts"]
        bmesh.ops.scale(petals, vec=(0.55, 0.4, 0.14), verts=made)
        bmesh.ops.translate(petals, vec=(0.3, 0, 0), verts=made)
        bmesh.ops.rotate(petals, matrix=Matrix.Rotation(a, 3, "Z"), verts=made)
    heart = bmesh.new()
    ball(heart, (0.32, 0.32, 0.22), (0, 0, 0.08))
    return finish("FlowerPetals", petals, True), finish("FlowerHeart", heart, True)


def mushroom():
    cap = bmesh.new()
    ball(cap, (1, 1, 0.8), detail=3)
    bmesh.ops.bisect_plane(
        cap,
        geom=cap.verts[:] + cap.edges[:] + cap.faces[:],
        plane_co=(0, 0, -0.05),
        plane_no=(0, 0, 1),
        clear_inner=True,
    )
    bmesh.ops.holes_fill(cap, edges=cap.edges)
    stem = bmesh.new()
    tube(stem, 0.2, 0.6, (0, 0, -0.3), top=0.15)
    return finish("MushroomCap", cap, True), finish("MushroomStem", stem, True)


def rock():
    bm = bmesh.new()
    ball(bm, (1, 0.85, 0.7))
    for v in bm.verts:
        v.co *= rng.uniform(0.82, 1.14)
    bevel(bm, 0.05, 1)
    return finish("Rock", bm)


def log():
    bm = bmesh.new()
    tube(bm, 0.5, 1, sides=12)
    bevel(bm, 0.07, 2)
    bmesh.ops.rotate(bm, matrix=Matrix.Rotation(math.pi / 2, 3, "Y"), verts=bm.verts)
    return finish("Log", bm, True)


def lily_pad():
    bm = bmesh.new()
    centre = bm.verts.new((0, 0, 0.03))
    rim = []
    for i in range(17):
        a = 0.35 + (math.tau - 0.7) * i / 16
        rim.append(bm.verts.new((0.5 * math.cos(a), 0.5 * math.sin(a), 0)))
    faces = [bm.faces.new((centre, rim[i], rim[i + 1])) for i in range(16)]
    out = bmesh.ops.extrude_face_region(bm, geom=faces)["geom"]
    bmesh.ops.translate(
        bm, vec=(0, 0, 0.05), verts=[g for g in out if isinstance(g, bmesh.types.BMVert)]
    )
    return finish("LilyPad", bm)


def plank():
    bm = bmesh.new()
    box(bm, (1, 1, 1))
    bevel(bm, 0.09, 2)
    return finish("Plank", bm, True)


def post():
    bm = bmesh.new()
    tube(bm, 0.4, 0.86, (0, 0, -0.07), sides=12)
    tube(bm, 0.5, 0.14, (0, 0, 0.43), top=0.3, sides=12)
    tube(bm, 0.46, 0.1, (0, 0, 0.2), sides=12)
    bevel(bm, 0.025, 1)
    return finish("Post", bm, True)


def lantern():
    frame = bmesh.new()
    for x in (-0.3, 0.3):
        for y in (-0.3, 0.3):
            box(frame, (0.09, 0.09, 0.7), (x, y, 0))
    box(frame, (0.8, 0.8, 0.1), (0, 0, -0.38))
    tube(frame, 0.62, 0.3, (0, 0, 0.5), top=0.08, sides=4)
    bmesh.ops.rotate(frame, matrix=Matrix.Rotation(0, 3, "Z"), verts=frame.verts)
    glass = bmesh.new()
    box(glass, (0.5, 0.5, 0.62))
    bevel(glass, 0.08, 2)
    return finish("LanternFrame", frame), finish("LanternGlass", glass, True)


def star_ray():
    """One point of the compass star: a flat kite from the middle along +X."""
    bm = bmesh.new()
    shape = [(0, 0), (0.22, 0.5), (1, 0), (0.22, -0.5)]
    low = [bm.verts.new((x - 0.5, y, 0)) for x, y in shape]
    high = [bm.verts.new((x - 0.5, y, 0.1)) for x, y in shape]
    bm.faces.new(high)
    bm.faces.new(low[::-1])
    for i in range(4):
        bm.faces.new((low[i], low[(i + 1) % 4], high[(i + 1) % 4], high[i]))
    return finish("StarRay", bm)


brick()
grass_tuft()
leaf_clump()
flower()
mushroom()
rock()
log()
lily_pad()
plank()
post()
lantern()
star_ray()

pieces = list(bpy.context.collection.objects)
for index, obj in enumerate(pieces):
    obj.location = ((index % 5) * 2.0, -(index // 5) * 2.0, 0)

colours = {
    "Brick": (0.85, 0.62, 0.3), "GrassTuft": (0.18, 0.45, 0.05), "LeafClump": (0.12, 0.38, 0.06),
    "FlowerPetals": (0.9, 0.85, 0.8), "FlowerHeart": (0.95, 0.6, 0.05), "MushroomCap": (0.7, 0.06, 0.04),
    "MushroomStem": (0.85, 0.75, 0.6), "Rock": (0.35, 0.33, 0.3), "Log": (0.25, 0.12, 0.04),
    "LilyPad": (0.1, 0.4, 0.12), "Plank": (0.35, 0.18, 0.07), "Post": (0.28, 0.13, 0.05),
    "LanternFrame": (0.05, 0.04, 0.04), "LanternGlass": (1.0, 0.7, 0.15), "StarRay": (0.9, 0.7, 0.3),
}
for obj in pieces:
    material = bpy.data.materials.new(obj.name)
    material.diffuse_color = (*colours[obj.name], 1)
    obj.data.materials.append(material)

bpy.ops.export_scene.fbx(
    filepath=os.path.join(HERE, "PathKit.fbx"),
    object_types={"MESH"},
    axis_forward="-Z",
    axis_up="Y",
)

scene = bpy.context.scene
camera = bpy.data.objects.new("Camera", bpy.data.cameras.new("Camera"))
camera.data.type = "ORTHO"
camera.data.ortho_scale = 10.5
camera.location = (4, -10, 8)
camera.rotation_euler = (Vector((4, -2, 0)) - camera.location).to_track_quat("-Z", "Y").to_euler()
scene.collection.objects.link(camera)
scene.camera = camera
scene.render.engine = "BLENDER_WORKBENCH"
scene.display.shading.color_type = "MATERIAL"
scene.display.shading.show_shadows = True
scene.render.resolution_x = 1400
scene.render.resolution_y = 900
scene.render.filepath = os.path.join(HERE, "preview.png")
bpy.ops.render.render(write_still=True)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "PathKit.blend"))

for obj in pieces:
    print("TRIS", obj.name, sum(len(p.vertices) - 2 for p in obj.data.polygons))
