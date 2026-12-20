# Preview scenes and screenshots for the world kit. Never exported.
# Run after WorldKit_build.py in the same namespace, with OUT set to a folder.

import bpy, math, os
from mathutils import Matrix, Vector


def make_scene(name):
    sc = bpy.data.scenes.new("WorldKit_" + name)
    coll = bpy.data.collections.new("WK_view_" + name)
    sc.collection.children.link(coll)
    world = bpy.data.worlds.get("WK_sky") or bpy.data.worlds.new("WK_sky")
    world.use_nodes = True
    bg = world.node_tree.nodes["Background"]
    bg.inputs["Color"].default_value = (lin(150), lin(212), lin(255), 1)
    bg.inputs["Strength"].default_value = 0.75
    sc.world = world
    sun = bpy.data.objects.new("WK_sun", bpy.data.lights.new("WK_sun", 'SUN'))
    sun.data.energy = 2.6
    sun.data.angle = math.radians(8)
    sun.rotation_euler = (math.radians(42), math.radians(18), math.radians(25 + 180))
    coll.objects.link(sun)
    sc.view_settings.view_transform = 'Standard'
    sc.render.engine = 'BLENDER_EEVEE'
    return sc, coll


def label(coll, text, pos, size, face):
    cu = bpy.data.curves.new("WK_lbl", 'FONT')
    cu.body, cu.size, cu.align_x = text, size, 'CENTER'
    m = bpy.data.materials.get("WK_label") or bpy.data.materials.new("WK_label")
    m.use_nodes = True
    nodes = m.node_tree.nodes
    em = nodes.get("Emission") or nodes.new("ShaderNodeEmission")
    em.inputs["Color"].default_value = (0.02, 0.01, 0.05, 1)
    m.node_tree.links.new(em.outputs[0], nodes["Material Output"].inputs["Surface"])
    cu.materials.append(m)
    o = bpy.data.objects.new("WK_lbl", cu)
    o.location, o.rotation_euler = pos, face
    coll.objects.link(o)


def shoot(sc, coll, fname, elev, azim, res=(1920, 1200), margin=1.04):
    """Orthographic camera fitted to everything in the collection."""
    cam = bpy.data.objects.new("WK_cam", bpy.data.cameras.new("WK_cam"))
    coll.objects.link(cam)
    d = Vector((math.cos(elev) * math.sin(azim), math.cos(elev) * math.cos(azim), math.sin(elev)))
    q = d.to_track_quat('Z', 'Y')
    inv = q.to_matrix().inverted()
    sc.view_layers[0].update()
    pts = [inv @ (o.matrix_world @ Vector(c)) for o in coll.objects if o.type in {'MESH', 'FONT'}
           for c in o.bound_box]
    lo = Vector(map(min, zip(*pts)))
    hi = Vector(map(max, zip(*pts)))
    w, h = hi.x - lo.x, hi.y - lo.y
    cam.data.type = 'ORTHO'
    cam.data.ortho_scale = max(w, h * res[0] / res[1]) * margin
    cam.data.clip_end = 20000
    cam.location = q.to_matrix() @ Vector(((lo.x + hi.x) / 2, (lo.y + hi.y) / 2, hi.z + 2000))
    cam.rotation_euler = q.to_euler()
    sc.camera = cam
    sc.render.resolution_x, sc.render.resolution_y = res
    sc.render.filepath = os.path.join(OUT, fname)
    bpy.ops.render.render(write_still=True, scene=sc.name)
    return q.to_euler()


def grid(name, rows, elev, label_size, gap):
    """rows: (z, label_drop, [(piece, x_width)]). Camera looks from the +Y (front) side."""
    sc, coll = make_scene(name)
    face = (math.pi / 2 - elev, 0, math.pi)
    for z, drop, row in rows:
        total = sum(w for _, w in row) + gap * (len(row) - 1)
        x = total / 2  # camera faces -Y, so +X is screen left
        for piece, w in row:
            cx = x - w / 2
            ox = cx
            if piece.startswith("Ridge"):  # ridge origin is the start connector
                ox = cx - {"Ridge_EndCap": CAP_LEN, "Ridge_Straight": STRAIGHT_LEN,
                           "Ridge_Curved": curve_path(CURVE_LEN)[0].x}[piece] / 2
            place(coll, piece, (ox, 0, z))
            label(coll, f"{piece}\n{tris(piece):,} tris", (cx, 0, z - drop), label_size, face)
            x -= w + gap
    shoot(sc, coll, name + ".png", elev, 0.0)


# 1: ridge segments on top, islands and hub base below
grid("kit_islands", [
    (0, 95, [("Ridge_Straight", 160), ("Ridge_Curved", 230), ("Ridge_EndCap", 70)]),
    (-210, 130, [("Island_S", 76), ("Island_M", 116), ("Island_L", 180), ("Hub_Base", 252)]),
], math.radians(22), 10, 26)

# 2: structures, effects and props
grid("kit_props", [
    (0, 5, [("Crystal_Pink", 20), ("Crystal_Cyan", 20), ("Flag_Red", 20), ("Flag_Blue", 20),
            ("FloatRock_A", 22), ("FloatRock_B", 16), ("FloatRock_C", 14)]),
    (-44, 18, [("Cloud_A", 36), ("Cloud_B", 36), ("Cloud_C", 40), ("Cloud_D", 24)]),
    (-112, 7, [("Treadmill_Slow", 22), ("Treadmill_Fast", 22), ("Treadmill_Turbo", 22),
               ("SpinStage", 44), ("LaunchPad", 22)]),
], math.radians(16), 2.6, 9)
grid("kit_arena", [
    (0, 165, [("Arena_Base", 900), ("Void_Swirl", 1160)]),
    (-420, 70, [("Plot_Pad", 90), ("Void_CloudSea", 300)]),
], math.radians(34), 26, 80)

# ---------------- arena: solid base, 8 plot pads, void below
sc, coll = make_scene("arena")
place(coll, "Arena_Base")
SOCKETS = []
for i in range(8):
    mid = math.radians(45 * i)
    p = Vector((math.cos(mid), math.sin(mid), 0)) * PLOT_RADIUS
    place(coll, "Plot_Pad", p + Vector((0, 0, 0.1)), mid + math.pi / 2)
    SOCKETS.append((p, mid + math.pi / 2))
for i in range(4):
    a = math.radians(90 * i + 45)
    place(coll, ("Crystal_Pink", "Crystal_Cyan")[i % 2], (math.cos(a) * 56, math.sin(a) * 56, 0), 0, 1.6)
place(coll, "Void_Swirl", (0, 0, -380), 0, 1.25)
for i in range(10):
    a = math.tau * i / 10
    place(coll, "Void_CloudSea", (math.cos(a) * 710, math.sin(a) * 710, -200 - 25 * (i % 2)), a)
for i in range(14):
    a = math.tau * i / 14 + 0.2
    place(coll, ("FloatRock_A", "FloatRock_B", "FloatRock_C")[i % 3],
          (math.cos(a) * (470 + 14 * (i % 4)), math.sin(a) * (470 + 14 * (i % 4)), -20 - 17 * (i % 5)), a, 2.2)

# generator placeholder (preview only, never exported)
gm = bpy.data.materials.get("WK_generator") or bpy.data.materials.new("WK_generator")
gm.use_nodes = True
gm.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (lin(64), lin(140), lin(255), 1)
bm = bmesh.new()
bmesh.ops.create_cone(bm, cap_ends=True, segments=16, radius1=16, radius2=8, depth=30)
bm.transform(Matrix.Translation((0, 0, 15)))
me = bpy.data.meshes.new("WK_generator")
bm.to_mesh(me)
bm.free()
me.materials.append(gm)
coll.objects.link(bpy.data.objects.new("WK_generator", me))
label(coll, "GENERATOR", Vector((0, -45, 32)), 16, (0, 0, math.pi))

zm = bpy.data.materials.get("WK_spot") or bpy.data.materials.new("WK_spot")
zm.use_nodes = True
zm.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (lin(255), lin(252), lin(244), 1)
for i in range(8):
    a = math.radians(45 * i + 22.5)
    at = Vector((math.cos(a) * 195, math.sin(a) * 195, 0.3))
    me = bpy.data.meshes.new("WK_spot")
    me.from_pydata([(math.cos(math.tau * k / 24) * 35, math.sin(math.tau * k / 24) * 35, 0) for k in range(24)],
                   [], [list(range(24))])
    me.materials.append(zm)
    o = bpy.data.objects.new("WK_spot", me)
    o.location = at
    coll.objects.link(o)
    label(coll, "YOUR\nMODEL", at + Vector((0, 5, 0.5)), 15, (0, 0, math.pi))
for i, (p, a) in enumerate(SOCKETS):
    label(coll, f"PLOT {i + 1}", p + Vector((0, 0, 2)), 13, (0, 0, math.pi))


def overlap(a, b):
    """Separating-axis test for two plot squares."""
    axes = [Vector((math.cos(t), math.sin(t))) for s in (a, b) for t in (s[1], s[1] + math.pi / 2)]
    corners = lambda s: [s[0].xy + Matrix.Rotation(s[1], 2) @ Vector((i, j)) * (PLOT / 2)
                         for i in (-1, 1) for j in (-1, 1)]
    for ax in axes:
        pa = [c.dot(ax) for c in corners(a)]
        pb = [c.dot(ax) for c in corners(b)]
        if max(pa) <= min(pb) or max(pb) <= min(pa):
            return False
    return True


OVERLAPS = [(i + 1, j + 1) for i in range(len(SOCKETS)) for j in range(i + 1, len(SOCKETS))
            if overlap(SOCKETS[i], SOCKETS[j])]
shoot(sc, coll, "arena_top.png", math.radians(89.9), 0.0, (1600, 1600), 0.66)
for o in [o for o in coll.objects if o.type == 'CAMERA']:
    bpy.data.objects.remove(o)
for o in [o for o in coll.objects if o.type == 'FONT']:
    bpy.data.objects.remove(o)
shoot(sc, coll, "arena_angle.png", math.radians(30), math.radians(20), (1920, 1200), 0.98)
RIDGE_TRIS = tris("Arena_Base") + 8 * tris("Plot_Pad") + 2 * tris("Crystal_Pink") + 2 * tris("Crystal_Cyan")


def corners(s):
    return [s[0].xy + Matrix.Rotation(s[1], 2) @ Vector((i, j)) * (PLOT / 2)
            for i, j in ((-1, -1), (1, -1), (1, 1), (-1, 1))]


def point_segment(p, a, b):
    t = max(0.0, min(1.0, (p - a).dot(b - a) / (b - a).length_squared))
    return (p - a - (b - a) * t).length


def gap(a, b):
    """Shortest edge-to-edge distance between two plot squares that do not overlap."""
    ca, cb = corners(a), corners(b)
    return min(point_segment(p, q[k], q[(k + 1) % 4])
               for ps, q in ((ca, cb), (cb, ca)) for p in ps for k in range(4))


MIN_GAP = min(gap(SOCKETS[i], SOCKETS[(i + 1) % 8]) for i in range(8))

# ---------------- assembled hub
sc, coll = make_scene("sample_hub")
HUB = [("Hub_Base", 0, 0, 0)]
HUB += [(n, x, -66, 0) for n, x in (("Treadmill_Slow", 18), ("Treadmill_Fast", 0), ("Treadmill_Turbo", -18))]
HUB += [("SpinStage", -66, 0, -90), ("LaunchPad", 16, 90, 0), ("LaunchPad", -16, 90, 0)]
HUB += [("Crystal_Pink", 45, 55, 0), ("Crystal_Cyan", -42, 58, 0), ("Crystal_Cyan", 38, -90, 0),
        ("Crystal_Pink", -36, -92, 0), ("Flag_Red", 9, 72, 0), ("Flag_Blue", -9, 72, 0),
        ("Flag_Red", 30, -46, 0), ("Flag_Blue", -30, -46, 0)]
for name, x, y, a in HUB:
    place(coll, name, (x, y, 0), math.radians(a))
HUB_TRIS = sum(tris(n) for n, *_ in HUB)
for name, x, y, z, k in (("Cloud_A", 150, 30, -55, 1.4), ("Cloud_C", -155, -20, -40, 1.2), ("Cloud_B", -110, 100, -70, 1.6),
                         ("Cloud_D", 120, -110, -20, 1.5), ("FloatRock_A", 135, -55, 0, 1), ("FloatRock_B", -138, 55, 10, 1),
                         ("FloatRock_C", 128, 70, 24, 1)):
    place(coll, name, (x, y, z), 0, k)
shoot(sc, coll, "sample_hub.png", math.radians(38), math.radians(22), (1920, 1200))

result = {
    "tris": {n: tris(n) for n in PIECES},
    "over_3000": [n for n in PIECES if tris(n) >= 3000],
    "hub_tris": HUB_TRIS, "arena_tris": RIDGE_TRIS, "min_plot_gap": MIN_GAP,
    "generator_to_plot_edge": PLOT_RADIUS - PLOT / 2,
}
