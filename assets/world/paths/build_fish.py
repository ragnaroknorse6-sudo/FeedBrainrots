"""Models the pond fish, nose towards +X.

blender --background --python assets/world/paths/build_fish.py
"""

import math
import os

import bmesh
import bpy

HERE = os.path.dirname(os.path.abspath(__file__))
bpy.ops.wm.read_factory_settings(use_empty=True)

bm = bmesh.new()
# Body: a ball drawn out, fat behind the head and thin at the tail.
for v in bmesh.ops.create_icosphere(bm, subdivisions=3, radius=0.5)["verts"]:
    along = v.co.x * 2  # -1 tail .. 1 nose
    taper = 1 if along > 0.1 else max(0.22, 1 - (0.1 - along) * 0.72)
    v.co.x *= 0.78
    v.co.y *= 0.34 * taper
    v.co.z *= 0.36 * taper
    v.co.x += 0.11


def fin(outline, thick, axis):
    """A flat fin from a 2D outline, extruded `thick` along `axis` (1 = Y, 2 = Z)."""
    def point(a, b, side):
        return (a, side * thick / 2, b) if axis == 1 else (a, b, side * thick / 2)

    low = [bm.verts.new(point(a, b, -1)) for a, b in outline]
    high = [bm.verts.new(point(a, b, 1)) for a, b in outline]
    bm.faces.new(low)
    bm.faces.new(high[::-1])
    for i in range(len(outline)):
        j = (i + 1) % len(outline)
        bm.faces.new((low[i], high[i], high[j], low[j]))


fin([(-0.22, 0), (-0.5, 0.22), (-0.42, 0), (-0.5, -0.22)], 0.04, 1)  # forked tail
fin([(0.22, 0.14), (-0.02, 0.27), (-0.12, 0.12)], 0.03, 1)  # back fin
for side in (1, -1):
    fin([(0.22, side * 0.13), (0.02, side * 0.3), (0.06, side * 0.11)], 0.025, 2)

bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
mesh = bpy.data.meshes.new("Fish")
bm.to_mesh(mesh)
bm.free()
for face in mesh.polygons:
    face.use_smooth = len(face.vertices) == 3
fish = bpy.data.objects.new("Fish", mesh)
bpy.context.collection.objects.link(fish)

bpy.ops.export_scene.fbx(
    filepath=os.path.join(HERE, "Fish.fbx"), object_types={"MESH"}, axis_forward="-Z", axis_up="Y"
)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "Fish.blend"))
print("DIM", tuple(round(d, 3) for d in fish.dimensions))
