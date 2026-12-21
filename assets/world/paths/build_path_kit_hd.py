"""High-detail, smooth path kit (replaces build_path_kit.py's pieces).

blender --background --python assets/world/paths/build_path_kit_hd.py

Writes PathKitHD.fbx, PathKitHD.blend and preview_hd.png beside this file. Names
match the first kit, plus Kerb, StepStone, NeonArrow and NeonStar. Studio sizes
and colours every piece (paths_setup.luau), so only the shapes matter.
"""

import math
import os
import random

import bmesh
import bpy
from mathutils import Matrix, Vector, noise

HERE = os.path.dirname(os.path.abspath(__file__))
rng = random.Random(11)
bpy.ops.wm.read_factory_settings(use_empty=True)
made = []


def finish(name, bm, smooth=True, fix_normals=True):
    if fix_normals:
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    bm.free()
    for face in mesh.polygons:
        face.use_smooth = smooth
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    made.append(obj)
    return obj


def chisel(bm, amount, scale, seed=0.0):
    """Pushes each vertex along its normal by 3D noise, so faces are not flat."""
    bm.normal_update()
    for v in bm.verts:
        n = noise.noise(v.co * scale + Vector((seed, seed, seed)))
        v.co += v.normal * n * amount


def rounded_block(size, bevel, segments, chip=0.0, chip_scale=2.0, subdivide=0):
    bm = bmesh.new()
    verts = bmesh.ops.create_cube(bm, size=1)["verts"]
    bmesh.ops.scale(bm, vec=size, verts=verts)
    bmesh.ops.bevel(
        bm, geom=list(bm.edges), offset=bevel, segments=segments, profile=0.7, affect="EDGES"
    )
    for _ in range(subdivide):
        bmesh.ops.subdivide_edges(bm, edges=list(bm.edges), cuts=1, use_grid_fill=True)
    if chip:
        chisel(bm, chip, chip_scale, rng.random() * 50)
    return bm


def lathe(profile, sides, wobble=0.0):
    """Spins (radius, height) points about Z."""
    bm = bmesh.new()
    rings = []
    for radius, height in profile:
        ring = []
        for i in range(sides):
            a = i / sides * math.tau
            r = radius * (1 + wobble * math.sin(a * 5 + height * 3))
            ring.append(bm.verts.new((r * math.cos(a), r * math.sin(a), height)))
        rings.append(ring)
    for k in range(len(rings) - 1):
        for i in range(sides):
            j = (i + 1) % sides
            bm.faces.new((rings[k][i], rings[k][j], rings[k + 1][j], rings[k + 1][i]))
    for ring, up in ((rings[0], False), (rings[-1], True)):
        if ring[0].co.xy.length > 1e-4:
            bm.faces.new(ring if up else ring[::-1])
    return bm


def blade(bm, base, length, width, turn, lean, bend, segments=5):
    """A curved, tapering blade seen from both sides."""
    rows = []
    for s in range(segments + 1):
        t = s / segments
        w = width * (1 - t) ** 0.8 / 2
        reach = lean * t + bend * t * t
        height = length * (1 - 0.35 * t * t)
        centre = Vector((reach, 0, height * t))
        rows.append((centre + Vector((0, w, 0)), centre + Vector((0, -w, 0))))
    place = Matrix.Translation(base) @ Matrix.Rotation(turn, 4, "Z")
    verts = [(bm.verts.new(place @ a), bm.verts.new(place @ b)) for a, b in rows]
    for s in range(segments):
        a0, b0 = verts[s]
        a1, b1 = verts[s + 1]
        for quad in ((a0, b0, b1, a1), (a1, b1, b0, a0)):
            try:
                bm.faces.new(quad)
            except ValueError:
                pass


def brick():
    return finish("Brick", rounded_block((5, 1.4, 5), 0.45, 4, 0.06, 0.8))


def kerb():
    return finish("Kerb", rounded_block((6, 1.5, 1.8), 0.5, 4, 0.04, 0.9))


def plank():
    bm = rounded_block((6, 1, 1), 0.2, 3, 0.01, 2)
    return finish("Plank", bm)


def step_stone():
    bm = bmesh.new()
    verts = bmesh.ops.create_icosphere(bm, subdivisions=3, radius=0.5)["verts"]
    for v in verts:
        v.co.z *= 0.22
        # A lumpy outline: neither round nor square.
        a = math.atan2(v.co.y, v.co.x)
        v.co.x *= 1 + 0.12 * math.sin(a * 3 + 1) + 0.07 * math.sin(a * 5)
        v.co.y *= 1 + 0.1 * math.cos(a * 2) + 0.06 * math.sin(a * 4)
        v.co.z = max(v.co.z, -0.02) if v.co.z < 0 else v.co.z
    chisel(bm, 0.03, 5, 7)
    return finish("StepStone", bm)


def grass_tuft():
    bm = bmesh.new()
    for i in range(28):
        a = i * 2.4 + rng.uniform(-0.2, 0.2)
        spread = rng.uniform(0.0, 0.16)
        base = Vector((math.cos(a) * spread, math.sin(a) * spread, 0))
        blade(
            bm, base, rng.uniform(0.75, 1.25), rng.uniform(0.11, 0.17), a,
            rng.uniform(0.15, 0.4), rng.uniform(0.1, 0.45),
        )
    return finish("GrassTuft", bm, True, False)


def leaf_clump():
    bm = bmesh.new()
    for i in range(16):
        a = i * 2.4
        high = i >= 10
        length = rng.uniform(0.5, 0.8) * (0.8 if high else 1)
        w = rng.uniform(0.3, 0.42)
        rows = []
        for s in range(7):
            t = s / 6
            half = w * math.sin(math.pi * min(t * 1.1, 1) ** 0.75) / 2
            lift = math.sin(t * 2.2) * 0.12 + (0.35 if high else 0.0) * t * t
            for side in (-1, 1):
                pass
            rows.append(
                (
                    Vector((t * length, half, lift + half * 0.35)),
                    Vector((t * length, 0, lift)),
                    Vector((t * length, -half, lift + half * 0.35)),
                )
            )
        place = Matrix.Rotation(a, 4, "Z") @ Matrix.Translation((0.04, 0, 0.05 if high else 0))
        grid = [[bm.verts.new(place @ p) for p in row] for row in rows]
        for s in range(6):
            for c in range(2):
                quad = (grid[s][c], grid[s][c + 1], grid[s + 1][c + 1], grid[s + 1][c])
                for q in (quad, quad[::-1]):
                    try:
                        bm.faces.new(q)
                    except ValueError:
                        pass
    return finish("LeafClump", bm, True, False)


def flower():
    petals = bmesh.new()
    for i in range(7):
        a = i * math.tau / 7
        ball = bmesh.ops.create_icosphere(petals, subdivisions=2, radius=0.5)["verts"]
        for v in ball:
            v.co.x *= 0.52
            v.co.y *= 0.34
            v.co.z *= 0.1
            v.co.z += 0.12 * (v.co.x + 0.26) ** 2  # a cupped petal
            v.co.x += 0.3
        bmesh.ops.rotate(petals, matrix=Matrix.Rotation(a, 3, "Z"), verts=ball)
    heart = bmesh.new()
    ball = bmesh.ops.create_icosphere(heart, subdivisions=2, radius=0.5)["verts"]
    for v in ball:
        v.co.x *= 0.34
        v.co.y *= 0.34
        v.co.z *= 0.24
        v.co.z += 0.08
    chisel(heart, 0.012, 14)
    return finish("FlowerPetals", petals), finish("FlowerHeart", heart)


def mushroom():
    cap = lathe(
        [(0.0, 0.02)] + [(0.5 * math.sin(t / 8 * math.pi / 2 + 0.0001), 0.02 + 0.42 * (1 - math.cos(t / 8 * math.pi / 2)) ** 0.0 * math.sin(t / 8 * math.pi / 2 + 0.2)) for t in range(1, 9)][::-1][::-1],
        28,
    )
    cap.free()
    cap = lathe(
        [(0.0, 0.46)]
        + [
            (
                0.5 * math.sin(a),
                0.46 * math.cos(a) * 0.9 + (0.0 if a < 1.5 else 0.0),
            )
            for a in [t / 10 * math.pi / 2 for t in range(1, 11)]
        ],
        28,
    )
    # A cap of radius .5: dome from the top down to its rim at z=0.
    bmesh.ops.reverse_faces(cap, faces=cap.faces)
    stem = lathe([(0.2, -0.45), (0.15, -0.3), (0.14, 0.0), (0.0, 0.0)], 20, 0.04)
    for v in stem.verts:
        pass
    return finish("MushroomCap", cap), finish("MushroomStem", stem)


def rock():
    bm = bmesh.new()
    verts = bmesh.ops.create_icosphere(bm, subdivisions=3, radius=0.5)["verts"]
    for v in verts:
        v.co *= Vector((1, 0.86, 0.7))
        v.co *= 1 + 0.18 * noise.noise(v.co * 2.2 + Vector((5, 5, 5)))
    chisel(bm, 0.03, 6, 3)
    return finish("Rock", bm)


def log():
    bm = lathe([(0.0, -0.5), (0.5, -0.5), (0.5, 0.5), (0.0, 0.5)], 24)
    for v in bm.verts:
        if abs(v.co.z) < 0.499:
            a = math.atan2(v.co.y, v.co.x)
            bark = 1 + 0.06 * math.sin(a * 11) + 0.03 * noise.noise(Vector((a * 2, v.co.z * 4, 0)))
            v.co.x *= bark
            v.co.y *= bark
    bmesh.ops.rotate(bm, matrix=Matrix.Rotation(math.pi / 2, 3, "Y"), verts=bm.verts)
    bmesh.ops.subdivide_edges(bm, edges=list(bm.edges), cuts=2)
    return finish("Log", bm)


def lily_pad():
    bm = bmesh.new()
    rings, sides = 3, 28
    notch = 0.16
    grid = []
    for r in range(rings + 1):
        row = []
        for i in range(sides + 1):
            a = notch + (math.tau - 2 * notch) * i / sides
            radius = 0.5 * r / rings
            z = 0.05 + 0.06 * (r / rings) ** 2 + 0.01 * math.sin(a * 9) * (r / rings)
            row.append(bm.verts.new((radius * math.cos(a), radius * math.sin(a), z)))
        grid.append(row)
    for r in range(rings):
        for i in range(sides):
            bm.faces.new((grid[r][i], grid[r][i + 1], grid[r + 1][i + 1], grid[r + 1][i]))
    out = bmesh.ops.extrude_face_region(bm, geom=list(bm.faces))["geom"]
    bmesh.ops.translate(
        bm, vec=(0, 0, -0.045), verts=[g for g in out if isinstance(g, bmesh.types.BMVert)]
    )
    return finish("LilyPad", bm)


def post():
    profile = [
        (0.0, -0.5), (0.38, -0.5), (0.4, -0.44), (0.4, 0.18), (0.44, 0.2), (0.44, 0.26),
        (0.4, 0.28), (0.4, 0.36), (0.5, 0.4), (0.52, 0.46), (0.3, 0.5), (0.0, 0.5),
    ]
    return finish("Post", lathe(profile, 28, 0.015))


def lantern():
    frame = bmesh.new()
    for x in (-0.3, 0.3):
        for y in (-0.3, 0.3):
            v = bmesh.ops.create_cube(frame, size=1)["verts"]
            bmesh.ops.scale(frame, vec=(0.08, 0.08, 0.72), verts=v)
            bmesh.ops.translate(frame, vec=(x, y, 0), verts=v)
    base = bmesh.ops.create_cube(frame, size=1)["verts"]
    bmesh.ops.scale(frame, vec=(0.8, 0.8, 0.1), verts=base)
    bmesh.ops.translate(frame, vec=(0, 0, -0.4), verts=base)
    cap = lathe([(0.62, 0.36), (0.5, 0.5), (0.2, 0.62), (0.08, 0.7), (0.0, 0.7)], 4)
    for v in cap.verts:
        frame.verts.new(v.co)
    cap.free()
    glass = bmesh.new()
    verts = bmesh.ops.create_icosphere(glass, subdivisions=2, radius=0.5)["verts"]
    for v in verts:
        v.co *= Vector((0.5, 0.5, 0.64)) * 1.05
    return finish("LanternFrame", frame, False), finish("LanternGlass", glass)


def star_ray():
    bm = bmesh.new()
    shape = [(0, 0), (0.22, 0.5), (1, 0), (0.22, -0.5)]
    low = [bm.verts.new((x - 0.5, y, 0)) for x, y in shape]
    peak = bm.verts.new((0.22 - 0.5 + 0.12, 0, 0.14))
    top = [bm.verts.new((x - 0.5, y, 0.06)) for x, y in shape]
    for i in range(4):
        j = (i + 1) % 4
        bm.faces.new((low[i], low[j], top[j], top[i]))
        bm.faces.new((top[i], top[j], peak))
    bm.faces.new(low[::-1])
    bmesh.ops.bevel(bm, geom=list(bm.edges), offset=0.01, segments=2, profile=0.6, affect="EDGES")
    return finish("StarRay", bm, False)


def inlay(name, outline, height=0.12):
    bm = bmesh.new()
    low = [bm.verts.new((x, y, 0)) for x, y in outline]
    top = [bm.verts.new((x, y, height)) for x, y in outline]
    bm.faces.new(top)
    bm.faces.new(low[::-1])
    for i in range(len(outline)):
        j = (i + 1) % len(outline)
        bm.faces.new((low[i], low[j], top[j], top[i]))
    bmesh.ops.bevel(bm, geom=list(bm.edges), offset=0.025, segments=3, profile=0.6, affect="EDGES")
    return finish(name, bm, True)


def neon_arrow():
    return inlay(
        "NeonArrow",
        [(-0.5, -0.12), (0.05, -0.12), (0.05, -0.4), (0.5, 0), (0.05, 0.4), (0.05, 0.12), (-0.5, 0.12)],
    )


def neon_star():
    pts = []
    for i in range(8):
        a = i * math.pi / 4 + math.pi / 8
        r = 0.5 if i % 2 == 0 else 0.2
        pts.append((r * math.cos(a), r * math.sin(a)))
    return inlay("NeonStar", pts)


for build in (brick, kerb, plank, step_stone, grass_tuft, leaf_clump, flower, mushroom, rock,
              log, lily_pad, post, lantern, star_ray, neon_arrow, neon_star):
    build()

for index, obj in enumerate(made):
    obj.location = ((index % 6) * 7.0, -(index // 6) * 7.0, 0)
colours = {"Brick": (0.8, 0.5, 0.3), "Kerb": (0.5, 0.48, 0.46), "Plank": (0.4, 0.22, 0.1),
           "StepStone": (0.5, 0.5, 0.48), "GrassTuft": (0.2, 0.55, 0.08), "LeafClump": (0.15, 0.45, 0.08),
           "FlowerPetals": (0.95, 0.5, 0.65), "FlowerHeart": (0.95, 0.7, 0.1), "MushroomCap": (0.75, 0.08, 0.05),
           "MushroomStem": (0.9, 0.85, 0.7), "Rock": (0.4, 0.38, 0.36), "Log": (0.3, 0.16, 0.07),
           "LilyPad": (0.1, 0.5, 0.15), "Post": (0.35, 0.18, 0.08), "LanternFrame": (0.06, 0.05, 0.05),
           "LanternGlass": (1.0, 0.75, 0.2), "StarRay": (0.95, 0.75, 0.25), "NeonArrow": (0.2, 0.9, 1.0),
           "NeonStar": (1.0, 0.85, 0.2)}
for obj in made:
    material = bpy.data.materials.new(obj.name)
    material.diffuse_color = (*colours[obj.name], 1)
    obj.data.materials.append(material)

bpy.ops.export_scene.fbx(
    filepath=os.path.join(HERE, "PathKitHD.fbx"),
    object_types={"MESH"},
    axis_forward="-Z",
    axis_up="Y",
    use_mesh_modifiers=True,
)

scene = bpy.context.scene
cam = bpy.data.objects.new("Cam", bpy.data.cameras.new("Cam"))
cam.data.type = "ORTHO"
cam.data.ortho_scale = 48
cam.location = (18, -34, 30)
cam.rotation_euler = (Vector((18, -8, 0)) - cam.location).to_track_quat("-Z", "Y").to_euler()
scene.collection.objects.link(cam)
scene.camera = cam
scene.render.engine = "BLENDER_WORKBENCH"
scene.display.shading.color_type = "MATERIAL"
scene.display.shading.show_specular_highlight = True
scene.render.resolution_x = 1600
scene.render.resolution_y = 1000
scene.render.filepath = os.path.join(HERE, "preview_hd.png")
bpy.ops.render.render(write_still=True)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "PathKitHD.blend"))
for obj in made:
    print("TRIS", obj.name, sum(len(p.vertices) - 2 for p in obj.data.polygons))
