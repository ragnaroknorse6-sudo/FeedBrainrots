# Builds the parachute backpack in its own scene "ParachuteBackpack" of the open
# Blender file (other scenes are left alone). 1 unit = 1 stud. The origin is the
# centre of a 2 x 2 x 1 torso (R6 Torso, or R15 Upper + Lower torso); the
# character faces +Y, up is +Z, so the pack sits at -Y.
#
# Meshes are split by colour (one MeshPart each, all under 20k triangles). The
# canopy, seams and cords are skinned to ChuteRig so the game can open, sway and
# fold them; the pack and harness are rigid.

import bpy, bmesh, math
from mathutils import Vector

SCENE = "ParachuteBackpack"
GORES = 16
RADIUS = 5.6          # canopy radius at the rim
HEIGHT = 4.2          # canopy depth, apex to rim
RIM_Z = 9.4
APEX_Z = RIM_Z + HEIGHT
SPAN = math.radians(82)   # how far round the dome a panel reaches
THICK = 0.07
NU, NS = 22, 14       # panel grid: along the meridian, across the gore
VENT = 0.07

PALETTE = {
    "CanopyRed": (228, 42, 58), "CanopyBlue": (28, 146, 232),
    "CanopyYellow": (255, 202, 36), "CanopyWhite": (238, 238, 234),
    "CanopySeams": (205, 208, 214), "Cords": (232, 233, 236),
    "PackNavy": (34, 53, 90), "PackDark": (20, 31, 54),
    "PackOrange": (245, 148, 34), "PackMetal": (172, 178, 188),
    "PackClip": (214, 36, 46),
}
ORDER = ["CanopyRed", "CanopyBlue", "CanopyYellow", "CanopyWhite"]

old = bpy.data.scenes.get(SCENE)
if old:
    for o in list(old.collection.all_objects):
        bpy.data.objects.remove(o)
    bpy.data.scenes.remove(old)
for block in (bpy.data.meshes, bpy.data.armatures, bpy.data.materials):
    for item in list(block):
        if item.users == 0 and item.name.startswith(("PB_", "Canopy", "Cords", "Pack", "ChuteRig")):
            block.remove(item)
scene = bpy.data.scenes.new(SCENE)


def lin(c):
    return tuple((v / 255) ** 2.2 for v in c) + (1.0,)


# Each group collects vertices, faces and skin weights.
groups = {name: {"v": [], "f": [], "w": []} for name in PALETTE}


def add(name, verts, faces, weights=None, recalc=True):
    bm = bmesh.new()
    bv = [bm.verts.new(v) for v in verts]
    for f in faces:
        try:
            bm.faces.new([bv[i] for i in f])
        except ValueError:
            pass
    if recalc:
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.verts.index_update()
    g = groups[name]
    base = len(g["v"])
    g["v"] += [tuple(v.co) for v in bm.verts]
    g["f"] += [[base + v.index for v in f.verts] for f in bm.faces]
    g["w"] += weights if weights else [None] * len(bm.verts)
    bm.free()


def bm_add(name, bm):
    bm.verts.index_update()
    add(name, [v.co.copy() for v in bm.verts], [[v.index for v in f.verts] for f in bm.faces], recalc=False)
    bm.free()


def box(name, centre, size, radius=0.08, segments=3):
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1)
    for v in bm.verts:
        v.co = Vector((v.co.x * size[0], v.co.y * size[1], v.co.z * size[2]))
    radius = min(radius, min(size) * 0.45)
    bmesh.ops.bevel(bm, geom=bm.edges[:], offset=radius, segments=segments, profile=0.5, affect='EDGES')
    bmesh.ops.translate(bm, verts=bm.verts, vec=Vector(centre))
    bm_add(name, bm)


def catmull(points, steps):
    p = [Vector(q) for q in points]
    p = [p[0] * 2 - p[1]] + p + [p[-1] * 2 - p[-2]]
    out = []
    for i in range(1, len(p) - 2):
        for s in range(steps):
            t = s / steps
            a, b, c, d = p[i - 1], p[i], p[i + 1], p[i + 2]
            out.append(0.5 * ((2 * b) + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t
                              + (3 * b - a - 3 * c + d) * t ** 3))
    out.append(p[-2])
    return out


def sweep(name, path, section, side, weights=None):
    """Closed tube: `section` is a list of (across, out) around the path."""
    n = len(section)
    verts, faces, w = [], [], []
    side = Vector(side)
    for i, point in enumerate(path):
        tangent = (path[min(i + 1, len(path) - 1)] - path[max(i - 1, 0)]).normalized()
        across = (side - tangent * side.dot(tangent)).normalized()
        out = tangent.cross(across).normalized()
        for a, o in section:
            verts.append(point + across * a + out * o)
            if weights:
                w.append(weights(i / (len(path) - 1)))
    for i in range(len(path) - 1):
        for j in range(n):
            a, b = i * n + j, i * n + (j + 1) % n
            faces.append([a, b, b + n, a + n])
    faces.append(list(range(n - 1, -1, -1)))
    faces.append(list(range((len(path) - 1) * n, len(path) * n)))
    add(name, verts, faces, w or None)


def flat(width, thick):
    w, t = width / 2, thick / 2
    b = t * 0.6
    return [(-w + b, -t), (w - b, -t), (w, -t + b), (w, t - b), (w - b, t), (-w + b, t), (-w, t - b), (-w, -t + b)]


def round_section(r, n=8):
    return [(math.cos(2 * math.pi * i / n) * r, math.sin(2 * math.pi * i / n) * r) for i in range(n)]


def strap(name, points, width, thick, side, steps=8):
    sweep(name, catmull(points, steps), flat(width, thick), side)


def ring(name, centre, normal, major, minor, stretch=1.0, n=24):
    normal = Vector(normal).normalized()
    a = normal.orthogonal().normalized()
    b = normal.cross(a)
    verts, faces = [], []
    m = 8
    for i in range(n):
        t = 2 * math.pi * i / n
        d = a * math.cos(t) + b * math.sin(t) * stretch
        radial = d.normalized()
        for j in range(m):
            p = 2 * math.pi * j / m
            verts.append(Vector(centre) + d * major + radial * math.cos(p) * minor + normal * math.sin(p) * minor)
    for i in range(n):
        for j in range(m):
            q = lambda x, y: (x % n) * m + y % m
            faces.append([q(i, j), q(i + 1, j), q(i + 1, j + 1), q(i, j + 1)])
    add(name, verts, faces)


def stitches(name, path, offset, dash=0.05):
    """Little raised thread dashes along a path."""
    pts = catmull(path, 14)
    for i in range(0, len(pts) - 1, 2):
        a, b = pts[i] + Vector(offset), pts[i + 1] + Vector(offset)
        d = b - a
        if d.length < 1e-4:
            continue
        b = a + d.normalized() * min(dash, d.length)
        sweep(name, [a, b], round_section(0.008, 4), d.orthogonal())


# Canopy -----------------------------------------------------------------------

STEP = 2 * math.pi / GORES


def surface(gore, s, u):
    """Point on gore `gore`; s 0..1 across it, u 0..1 apex to rim."""
    theta = (gore + 0.5 + s) * STEP  # seams sit half a step off the front axis
    puff = math.sin(math.pi * s)
    swell = math.sin(math.pi * min(u * 0.62, 1))
    wrinkle = 0.028 * math.sin(s * math.pi * 7 + gore) * u ** 4 * puff
    r = RADIUS * math.sin(u * SPAN) / math.sin(SPAN) * (1 + 0.085 * puff * swell + wrinkle)
    z = APEX_Z - HEIGHT * (1 - math.cos(u * SPAN)) / (1 - math.cos(SPAN))
    z += 0.55 * puff * u ** 10  # scalloped lower edge
    return Vector((math.cos(theta) * r, math.sin(theta) * r, z))


def canopy_weights(gore, s, u):
    """Blend of the two seams' Mid/Rim bones and the Apex bone."""
    left, right = gore % GORES, (gore + 1) % GORES
    out = {}

    def put(bone, weight):
        if weight > 1e-4:
            out[bone] = out.get(bone, 0) + weight

    if u <= 0.55:
        k = max(u - VENT, 0) / (0.55 - VENT)
        put("Apex", 1 - k)
        put(f"Mid_{left}", k * (1 - s))
        put(f"Mid_{right}", k * s)
    else:
        k = (u - 0.55) / 0.45
        put(f"Mid_{left}", (1 - k) * (1 - s))
        put(f"Mid_{right}", (1 - k) * s)
        put(f"Rim_{left}", k * (1 - s))
        put(f"Rim_{right}", k * s)
    return out


for gore in range(GORES):
    verts, weights, faces = [], [], []
    for layer in (0, 1):
        for i in range(NU + 1):
            u = VENT + (1 - VENT) * i / NU
            for j in range(NS + 1):
                s = j / NS
                p = surface(gore, s, u)
                if layer:  # inner skin, straight toward the axis and down
                    inward = Vector((-p.x, -p.y, -0.6 * RADIUS * (1 - u)))
                    p = p + inward.normalized() * THICK
                verts.append(p)
                weights.append(canopy_weights(gore, s, u))
    row = NS + 1
    half = (NU + 1) * row
    for i in range(NU):
        for j in range(NS):
            a = i * row + j
            faces.append([a, a + row, a + row + 1, a + 1])
            faces.append([half + a, half + a + 1, half + a + row + 1, half + a + row])
    edge = ([j for j in range(NS + 1)] + [i * row + NS for i in range(1, NU + 1)]
            + [NU * row + j for j in range(NS - 1, -1, -1)] + [i * row for i in range(NU - 1, 0, -1)])
    for k in range(len(edge)):
        a, b = edge[k], edge[(k + 1) % len(edge)]
        faces.append([a, b, b + half, a + half])
    add(ORDER[gore % 4], verts, faces, weights)

    # Seam tapes (outer and inner), rim hem and a fold line on the underside.
    for offset, radius in ((0.012, 0.032), (-THICK - 0.012, 0.045)):
        path, ws = [], []
        for i in range(NU + 1):
            u = VENT + (1 - VENT) * i / NU
            p = surface(gore, 0, u)
            path.append(p + Vector((p.x, p.y, 0)).normalized() * offset)
            ws.append(canopy_weights(gore, 0, u))
        sweep("CanopySeams", path, round_section(radius, 6), (0, 0, 1) if False else
              (-math.sin((gore + 0.5) * STEP), math.cos((gore + 0.5) * STEP), 0),
              lambda t, ws=ws: ws[round(t * (len(ws) - 1))])
    path = [surface(gore, j / NS, 1) for j in range(NS + 1)]
    sweep("CanopySeams", path, round_section(0.05, 6), (0, 0, 1),
          lambda t, g=gore: canopy_weights(g, t, 1))

# Vent cap: a ring on top with spokes across the hole.
vent_r = RADIUS * math.sin(VENT * SPAN) / math.sin(SPAN)
vent_z = surface(0, 0, VENT).z
apex_weight = lambda t: {"Apex": 1.0}
circle = [Vector((math.cos(a) * vent_r, math.sin(a) * vent_r, vent_z + 0.03))
          for a in [2 * math.pi * i / 32 for i in range(33)]]
sweep("CanopySeams", circle, round_section(0.11, 8), (0, 0, 1), apex_weight)
for i in range(4):
    a = math.pi * i / 4
    d = Vector((math.cos(a), math.sin(a), 0)) * vent_r
    top = Vector((0, 0, vent_z + 0.14))
    centre = Vector((0, 0, vent_z + 0.03))
    sweep("CanopySeams", [centre + d, top, centre - d], flat(0.1, 0.04), d.cross(Vector((0, 0, 1))), apex_weight)

# Cords, rings and risers ------------------------------------------------------

RISER = {sign: Vector((sign * 0.66, -0.3, 1.62)) for sign in (-1, 1)}
for seam in range(GORES):
    rim = surface(seam, 0, 1)
    sign = 1 if rim.x > 0 else -1
    spread = Vector((rim.x * 0.022, rim.y * 0.022, 0))
    low = RISER[sign] + spread
    path = [low.lerp(rim, i / 20) for i in range(21)]
    sweep("Cords", path, round_section(0.035, 6), (0, 1, 0),
          lambda t, s=seam: {"Root": 1 - t, f"Rim_{s}": t})
    # Sleeve at the rim end.
    tip = rim.lerp(low, 0.025)
    sweep("Cords", [tip, rim], round_section(0.07, 6), (0, 1, 0), lambda t, s=seam: {f"Rim_{s}": 1.0})

for sign, hub in RISER.items():
    ring("PackMetal", hub + Vector((0, 0, -0.06)), (0, 1, 0), 0.2, 0.035, 0.75)
    for k in (-1, 0, 1):
        ring("PackMetal", hub + Vector((k * 0.12, k * 0.09, 0.02)), (1, k * 0.4, 0), 0.075, 0.022, 1.4, 14)
    # Riser webbing from the ring down to the shoulder strap.
    strap("PackNavy", [(sign * 0.6, -0.42, 1.02), (sign * 0.63, -0.33, 1.3), hub + Vector((0, 0, -0.2))],
          0.22, 0.07, (1, 0, 0))
    box("PackOrange", (sign * 0.625, -0.345, 1.27), (0.27, 0.13, 0.12), 0.03)

# Harness, around the 2 x 2 x 1 torso ------------------------------------------

for sign in (-1, 1):
    x = sign * 0.62
    shoulder = [(x, -0.6, 0.62), (x, -0.55, 0.98), (x, -0.3, 1.1), (x, 0.15, 1.11), (x, 0.48, 1.06),
                (x, 0.6, 0.82), (x, 0.6, 0.3), (x, 0.59, -0.15), (x, 0.58, -0.66)]
    # From the belt round the side to the pack: its own flat webbing.
    strap("PackNavy", [(sign * 0.68, 0.57, -0.69), (sign * 1.02, 0.51, -0.7), (sign * 1.085, 0.2, -0.7),
                       (sign * 1.085, -0.3, -0.69), (sign * 0.88, -0.66, -0.67)], 0.27, 0.09, (0, 0, 1))
    # Padded strap, then thinner webbing riding on it.
    strap("PackNavy", shoulder, 0.42, 0.13, (1, 0, 0))
    strap("PackDark", [(p[0], p[1] + (0.075 if p[1] > 0.45 else 0), p[2] + (0.075 if p[2] > 1.0 else 0))
                       for p in shoulder[1:9]], 0.2, 0.035, (1, 0, 0))
    for off in (-0.16, 0.16):
        stitches("PackMetal", [(x + off, 0.672, z) for z in (0.82, 0.55, 0.3, 0.05, -0.12)], (0, 0, 0))
    # Orange reinforcement bands.
    for z in (0.66, -0.12):
        box("PackOrange", (x, 0.645, z), (0.47, 0.11, 0.15), 0.035)
    box("PackOrange", (x, 0.05, 1.19), (0.47, 0.17, 0.09), 0.03)
    # D-ring and adjuster.
    ring("PackMetal", (x, 0.73, 0.48), (0, 1, 0), 0.11, 0.028, 1.15)
    box("PackDark", (x, 0.69, 0.57), (0.17, 0.07, 0.09), 0.02)
    z = -0.34
    for dz in (-0.075, 0.075):
        box("PackMetal", (sign * 0.67, 0.67, z + dz), (0.34, 0.07, 0.05), 0.018)
    for dx in (-0.145, 0.145):
        box("PackMetal", (sign * 0.67 + dx, 0.67, z), (0.05, 0.07, 0.19), 0.018)
    # Hanging strap end.
    strap("PackNavy", [(sign * 0.68, 0.66, -0.4), (sign * 0.71, 0.68, -0.72), (sign * 0.74, 0.62, -1.06)],
          0.17, 0.045, (1, 0, 0))
    box("PackDark", (sign * 0.74, 0.62, -1.08), (0.2, 0.07, 0.07), 0.02)
    box("PackOrange", (sign * 1.13, 0.05, -0.7), (0.09, 0.3, 0.27), 0.03)

# Red pull clip on the right shoulder.
ring("PackMetal", (0.79, 0.69, 0.66), (0, 1, 0), 0.08, 0.026)
box("PackClip", (0.82, 0.73, 0.43), (0.13, 0.09, 0.34), 0.035)
box("PackClip", (0.875, 0.73, 0.32), (0.13, 0.09, 0.11), 0.03)

# Chest strap and quick-release buckle.
for sign in (-1, 1):
    strap("PackNavy", [(sign * 0.6, 0.66, 0.2), (sign * 0.35, 0.675, 0.19), (sign * 0.14, 0.68, 0.19)],
          0.14, 0.05, (0, 0, 1))
    box("PackMetal", (sign * 0.34, 0.71, 0.19), (0.06, 0.05, 0.2), 0.015)
box("PackMetal", (-0.085, 0.72, 0.19), (0.2, 0.12, 0.24), 0.035)
box("PackMetal", (0.09, 0.72, 0.19), (0.14, 0.11, 0.2), 0.035)
for dz in (-0.075, 0.075):
    box("PackMetal", (0.02, 0.775, 0.19 + dz), (0.16, 0.04, 0.045), 0.012)
box("PackDark", (-0.09, 0.785, 0.19), (0.1, 0.025, 0.13), 0.01)

# Waist belt across the front.
strap("PackNavy", [(-1.0, 0.56, -0.7), (-0.5, 0.63, -0.72), (0, 0.64, -0.72), (0.5, 0.63, -0.72), (1.0, 0.56, -0.7)],
      0.3, 0.09, (0, 0, 1))
box("PackMetal", (-0.08, 0.72, -0.72), (0.22, 0.11, 0.27), 0.035)
box("PackMetal", (0.11, 0.72, -0.72), (0.14, 0.1, 0.22), 0.03)

# Backpack ---------------------------------------------------------------------

box("PackDark", (0, -0.6, 0.0), (1.55, 0.2, 1.95), 0.09)        # back plate
box("PackNavy", (0, -0.98, 0.0), (1.64, 0.68, 2.02), 0.3, 5)    # body
box("PackNavy", (0, -1.33, 0.2), (1.22, 0.18, 1.3), 0.085, 4)   # front flap
box("PackNavy", (0, -1.33, -0.68), (1.3, 0.24, 0.42), 0.11, 4)  # lower pocket
for x in (-0.33, 0.33):                                         # raised padding
    for z in (0.5, -0.02):
        box("PackDark", (x, -1.43, z), (0.46, 0.07, 0.42), 0.035)
# Carry handle.
strap("PackDark", [(-0.3, -0.92, 0.99), (-0.2, -0.92, 1.17), (0.2, -0.92, 1.17), (0.3, -0.92, 0.99)],
      0.13, 0.08, (0, 1, 0))
for x in (-0.3, 0.3):
    box("PackOrange", (x, -0.92, 1.0), (0.17, 0.2, 0.09), 0.025)
# Compression straps with orange bands and silver adjusters.
for x in (-0.55, 0.55):
    strap("PackDark", [(x, -0.98, 1.02), (x, -1.3, 0.86), (x, -1.45, 0.45), (x, -1.45, -0.2),
                       (x, -1.48, -0.66), (x, -1.3, -0.98), (x, -0.98, -1.035)], 0.15, 0.05, (1, 0, 0))
    box("PackOrange", (x, -1.45, 0.72), (0.2, 0.09, 0.13), 0.03)
    box("PackMetal", (x, -1.49, -0.3), (0.21, 0.06, 0.15), 0.02)
    box("PackDark", (x, -1.525, -0.3), (0.13, 0.03, 0.07), 0.01)
# Top buckle on the flap.
box("PackMetal", (0, -1.45, 0.76), (0.3, 0.09, 0.16), 0.03)
strap("PackDark", [(-0.55, -1.42, 0.76), (0, -1.43, 0.76), (0.55, -1.42, 0.76)], 0.09, 0.04, (0, 0, 1))
# Zips.
for z, y, half in ((0.9, -1.4, 0.5), (-0.53, -1.46, 0.55)):
    strap("PackDark", [(-half, y, z), (0, y - 0.015, z + 0.02), (half, y, z)], 0.07, 0.04, (0, 0, 1))
    stitches("PackMetal", [(-half, y - 0.03, z), (0, y - 0.045, z + 0.02), (half, y - 0.03, z)], (0, 0, 0), 0.03)
    box("PackMetal", (half - 0.02, y - 0.05, z - 0.05), (0.06, 0.05, 0.12), 0.015)

# Side pockets.
for sign in (-1, 1):
    box("PackNavy", (sign * 0.91, -0.98, -0.45), (0.3, 0.52, 0.86), 0.13, 4)
    box("PackDark", (sign * 0.95, -0.98, -0.05), (0.27, 0.48, 0.2), 0.08)   # pocket flap
    box("PackOrange", (sign * 1.07, -0.98, -0.4), (0.04, 0.55, 0.1), 0.015)
    box("PackMetal", (sign * 1.1, -0.98, -0.16), (0.04, 0.07, 0.13), 0.012)
    stitches("PackMetal", [(sign * 1.065, -1.17, z) for z in (-0.25, -0.5, -0.78)], (0, 0, 0))
    # Side compression straps and reinforced corners.
    for z in (0.3, 0.66):
        box("PackDark", (sign * 0.83, -0.98, z), (0.05, 0.62, 0.11), 0.02)
        box("PackMetal", (sign * 0.86, -1.1, z), (0.05, 0.14, 0.15), 0.015)
    box("PackOrange", (sign * 0.835, -0.98, 0.48), (0.05, 0.3, 0.09), 0.015)

# Base: panels, orange corners and bottom straps.
box("PackDark", (0, -0.98, -1.01), (1.3, 0.56, 0.14), 0.06)
for x in (-0.58, 0.58):
    box("PackOrange", (x, -1.2, -0.99), (0.24, 0.24, 0.17), 0.06)
    box("PackOrange", (x, -0.78, -0.99), (0.2, 0.2, 0.17), 0.05)
    box("PackNavy", (x * 0.55, -0.98, -1.085), (0.13, 0.62, 0.05), 0.02)

# Seam stitching on the flap and body.
for x in (-0.57, 0.57):
    stitches("PackMetal", [(x * 0.99, -1.425, z) for z in (0.68, 0.3, -0.05, -0.35)], (0, 0, 0))
stitches("PackMetal", [(x, -1.425, -0.4) for x in (-0.5, -0.25, 0, 0.25, 0.5)], (0, 0, 0))

# Meshes, rig and skinning -----------------------------------------------------

rig_data = bpy.data.armatures.new("ChuteRig")
rig = bpy.data.objects.new("ChuteRig", rig_data)
scene.collection.objects.link(rig)
window = bpy.context.window_manager.windows[0]
window.scene = scene
window.view_layer.objects.active = rig
rig.select_set(True)
bpy.ops.object.mode_set(mode='EDIT')


def bone(name, head, parent=None):
    b = rig_data.edit_bones.new(name)
    b.head = head
    b.tail = Vector(head) + Vector((0, 0, 0.4))
    b.parent = parent
    return b


root = bone("Root", (0, -0.3, 1.6))
bone("Apex", (0, 0, APEX_Z), root)
for seam in range(GORES):
    bone(f"Mid_{seam}", surface(seam, 0, 0.55), root)
    bone(f"Rim_{seam}", surface(seam, 0, 1), root)
bpy.ops.object.mode_set(mode='OBJECT')

report = {}
for name, g in groups.items():
    mesh = bpy.data.meshes.new(name)
    mesh.from_pydata(g["v"], [], g["f"])
    mesh.validate()
    for p in mesh.polygons:
        p.use_smooth = True
    mat = bpy.data.materials.new("PB_" + name)
    mat.use_nodes = True
    mat.diffuse_color = lin(PALETTE[name])
    bsdf = mat.node_tree.nodes.get("Principled BSDF")
    bsdf.inputs["Base Color"].default_value = lin(PALETTE[name])
    bsdf.inputs["Roughness"].default_value = 0.3 if name == "PackMetal" else 0.65
    bsdf.inputs["Metallic"].default_value = 0.85 if name == "PackMetal" else 0.0
    mesh.materials.append(mat)
    obj = bpy.data.objects.new(name, mesh)
    scene.collection.objects.link(obj)
    mesh.set_sharp_from_angle(angle=math.radians(50))
    if g["w"] and g["w"][0] is not None:
        vg = {}
        for index, weights in enumerate(g["w"]):
            for b, w in weights.items():
                if b not in vg:
                    vg[b] = obj.vertex_groups.new(name=b)
                vg[b].add([index], w, 'REPLACE')
        obj.modifiers.new("Rig", 'ARMATURE').object = rig
        obj.parent = rig
    report[name] = sum(len(p.vertices) - 2 for p in mesh.polygons)
