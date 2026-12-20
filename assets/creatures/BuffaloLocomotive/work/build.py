# Builds BuffaloLocomotive (front = -Y, ground = Z 0) and saves the .blend and FBX.
# Run: blender --background --factory-startup --python build.py
import bpy, bmesh, math, os, random
from mathutils import Vector, Matrix

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
NAME = "BuffaloLocomotive"
TAU = math.tau
random.seed(7)
LOW = globals().get("LOW", False)  # True: light Roblox meshes (see game.py)

for o in list(bpy.data.objects):
    bpy.data.objects.remove(o, do_unlink=True)
model = bpy.data.collections.new("COL_" + NAME)
bpy.context.scene.collection.children.link(model)

X, Y, Z = Vector((1, 0, 0)), Vector((0, 1, 0)), Vector((0, 0, 1))
S = 0.006  # studs per pixel of the left side view enlarged 3x


def P(px, py, x=0.0):
    return Vector((x, (px - 640) * S, (1295 - py) * S))


def V(x, y, z):
    return Vector((x, y, z))


# ---------------------------------------------------------------- materials
def lin(c):
    def f(v):
        v /= 255
        return v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4
    return (f(c[0]), f(c[1]), f(c[2]), 1.0)


def material(name, color, rough=0.5, metal=0.0, coat=0.0, vary=None, vscale=3.0, bump=0.0, bscale=30, emit=0.0):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    b = nt.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = lin(color)
    m.diffuse_color = lin(color)
    m["srgb"] = color
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    b.inputs["Coat Weight"].default_value = coat
    if emit:
        b.inputs["Emission Color"].default_value = lin(color)
        b.inputs["Emission Strength"].default_value = emit
    tc = nt.nodes.new("ShaderNodeTexCoord")
    if vary:
        noise = nt.nodes.new("ShaderNodeTexNoise")
        noise.inputs["Scale"].default_value = vscale
        noise.inputs["Detail"].default_value = 6
        ramp = nt.nodes.new("ShaderNodeValToRGB")
        ramp.color_ramp.elements[0].position, ramp.color_ramp.elements[0].color = 0.36, lin(vary)
        ramp.color_ramp.elements[1].position, ramp.color_ramp.elements[1].color = 0.62, lin(color)
        nt.links.new(tc.outputs["Object"], noise.inputs["Vector"])
        nt.links.new(noise.outputs["Fac"], ramp.inputs["Fac"])
        nt.links.new(ramp.outputs["Color"], b.inputs["Base Color"])
    if bump:
        noise = nt.nodes.new("ShaderNodeTexNoise")
        noise.inputs["Scale"].default_value = bscale
        nt.links.new(tc.outputs["Object"], noise.inputs["Vector"])
        bn = nt.nodes.new("ShaderNodeBump")
        bn.inputs["Strength"].default_value = bump
        bn.inputs["Distance"].default_value = 0.02
        nt.links.new(noise.outputs["Fac"], bn.inputs["Height"])
        nt.links.new(bn.outputs["Normal"], b.inputs["Normal"])
    return m


FUR = [material("Fur_%d" % i, c, 0.78, vary=d, vscale=7, bump=0.35, bscale=45) for i, (c, d) in enumerate((
    ((140, 74, 38), (110, 54, 28)), ((160, 88, 44), (132, 68, 34)),
    ((120, 60, 32), (96, 46, 26)), ((178, 104, 54), (148, 82, 42))))]
SKIN = material("Face_Fur", (180, 108, 60), 0.7, vary=(150, 84, 46), vscale=4, bump=0.3, bscale=60)
MUZZLE = material("Muzzle", (132, 100, 90), 0.38, coat=0.3, vary=(108, 80, 72), bump=0.15)
DARK = material("Nostril_Mouth", (44, 22, 16), 0.55)
BROW = material("Brow", (74, 38, 22), 0.65)
IVORY = material("Ivory_Horn", (240, 226, 190), 0.3, coat=0.3, vary=(214, 192, 150), vscale=2.5, bump=0.1)
EYEWHITE = material("Eye_White", (248, 244, 236), 0.1, coat=1.0)
IRIS = material("Eye_Brown", (128, 62, 22), 0.06, coat=1.0)
PUPIL = material("Eye_Pupil", (22, 10, 6), 0.03, coat=1.0)
SHINE = material("Eye_Highlight", (255, 255, 255), 0.1, emit=1.0)
GREEN = material("Green_Paint", (52, 134, 82), 0.27, metal=0.25, coat=0.5, vary=(44, 118, 72), vscale=2.2, bump=0.04)
SEAM = material("Green_Seam", (30, 78, 52), 0.45, metal=0.2)
CREAM = material("Cream_Rim", (222, 204, 164), 0.32, metal=0.35, coat=0.3)
GOLD = material("Gold_Metal", (226, 172, 72), 0.24, metal=0.95)
RED = material("Red_Wheel", (202, 66, 48), 0.42, coat=0.2, vary=(180, 54, 40), bump=0.08)
HUB = material("Hub_Cream", (226, 206, 160), 0.4)
GUN = material("Gunmetal", (96, 94, 98), 0.36, metal=0.85)
SILVER = material("Silver_Rod", (176, 174, 176), 0.28, metal=0.9)
CHASSIS = material("Dark_Chassis", (52, 46, 44), 0.55, metal=0.5)
BLACK = material("Chimney_Black", (46, 42, 42), 0.34, metal=0.7)
ROOF = material("Roof_Grey", (118, 122, 126), 0.34, metal=0.6)
GLASS = material("Window_Glass", (20, 34, 28), 0.05, coat=1.0)
SMOKE = material("White_Smoke", (232, 230, 228), 1.0, emit=0.12, bump=0.2, bscale=9)


# ---------------------------------------------------------------- mesh helpers
def add(name, verts, faces, mats, face_mats=None, smooth=True, bevel=0.0):
    me = bpy.data.meshes.new(name)
    me.from_pydata([tuple(v) for v in verts], [], faces)
    for m in (mats if isinstance(mats, list) else [mats]):
        me.materials.append(m)
    if face_mats:
        me.polygons.foreach_set("material_index", face_mats)
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(me)
    bm.free()
    if smooth:
        me.shade_smooth()
        me.set_sharp_from_angle(angle=math.radians(42))
    o = bpy.data.objects.new(name, me)
    model.objects.link(o)
    if bevel and not LOW:
        m = o.modifiers.new("Bevel", "BEVEL")
        m.width, m.segments, m.limit_method = bevel, 3, "ANGLE"
    return o


def join(name, objs):
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    if len(objs) > 1:
        bpy.ops.object.join()
    objs[0].name = objs[0].data.name = name
    return objs[0]


def ellipsoid(name, c, r, mat, axes=None, segs=40, rings=24, full=False):
    if LOW and not full:
        segs, rings = (14, 8) if max(r) > 0.15 else (8, 5) if max(r) > 0.06 else (6, 3)
    ax = axes or (X, Y, Z)
    verts, faces = [], []
    for j in range(rings + 1):
        t = math.pi * j / rings
        for k in range(segs):
            a = TAU * k / segs
            verts.append(c + ax[0] * math.sin(t) * math.cos(a) * r[0] + ax[1] * math.sin(t) * math.sin(a) * r[1]
                         + ax[2] * math.cos(t) * r[2])
    for j in range(rings):
        for k in range(segs):
            a, b = j * segs + k, j * segs + (k + 1) % segs
            faces.append((a, a + segs, b + segs, b))
    return add(name, verts, faces, mat)


def catmull(pts, t):
    i = min(int(t), len(pts) - 2)
    u = t - i
    p0, p1 = pts[max(i - 1, 0)], pts[i]
    p2, p3 = pts[i + 1], pts[min(i + 2, len(pts) - 1)]
    return tuple(0.5 * (2 * b + (c - a) * u + (2 * a - 5 * b + 4 * c - d) * u * u
                        + (3 * b - a - 3 * c + d) * u ** 3) for a, b, c, d in zip(p0, p1, p2, p3))


def tube(name, pts, radii, mat, sides=12, steps=10, smooth_path=True):
    if isinstance(radii, (int, float)):
        radii = [radii] * len(pts)
    if LOW:
        sides, steps = min(max(sides // 3, 4), 12), max(steps // 4, 1)
    data = [(*p, r) for p, r in zip(pts, radii)]
    if smooth_path:
        n = (len(data) - 1) * steps
        rows = [catmull(data, i / steps) for i in range(n + 1)]
    else:
        rows = data
        n = len(rows) - 1
    cs = [Vector(r[:3]) for r in rows]
    verts, faces, side = [], [], None
    for i, c in enumerate(cs):
        t = (cs[min(i + 1, n)] - cs[max(i - 1, 0)]).normalized()
        if side is None:
            side = t.orthogonal().normalized()
        side = (side - t * side.dot(t)).normalized()
        other = t.cross(side)
        for k in range(sides):
            a = TAU * k / sides
            verts.append(c + (side * math.cos(a) + other * math.sin(a)) * rows[i][3])
    for i in range(n):
        for k in range(sides):
            a, b = i * sides + k, i * sides + (k + 1) % sides
            faces.append((a, b, b + sides, a + sides))
    faces.append(tuple(range(sides))[::-1])
    faces.append(tuple(range(n * sides, n * sides + sides)))
    return add(name, verts, faces, mat)


def lathe(name, profile, mats, center, axis="Z", segs=64, band_mats=None, bevel=0.012):
    """profile of (radius, along-axis) points spun around an axis, closed at the radius 0 ends"""
    if LOW:
        segs = max(segs // 3, 14)
    ax = {"X": (Y, Z, X), "Y": (Z, X, Y), "Z": (X, Y, Z)}[axis]
    n = len(profile)
    verts, faces, fm = [], [], []
    for k in range(segs):
        a = TAU * k / segs
        for r, h in profile:
            verts.append(center + (ax[0] * math.cos(a) + ax[1] * math.sin(a)) * r + ax[2] * h)
    for k in range(segs):
        for i in range(n):
            a, b = k * n + i, k * n + (i + 1) % n
            c, d = ((k + 1) % segs) * n + (i + 1) % n, ((k + 1) % segs) * n + i
            faces.append((a, b, c, d))
            fm.append(band_mats[i] if band_mats else 0)
    return add(name, verts, faces, mats, fm, bevel=bevel)


def prism(name, outline, axis, lo, hi, mat, bevel=0.03):
    """extrude a 2D outline; axis X: (y, z), axis Y: (x, z), axis Z: (x, y)"""
    put = {"X": lambda u, v, w: V(w, u, v), "Y": lambda u, v, w: V(u, w, v), "Z": lambda u, v, w: V(u, v, w)}[axis]
    n = len(outline)
    verts = [put(u, v, lo) for u, v in outline] + [put(u, v, hi) for u, v in outline]
    faces = [tuple(range(n)), tuple(range(n, 2 * n))]
    faces += [(i, (i + 1) % n, (i + 1) % n + n, i + n) for i in range(n)]
    return add(name, verts, faces, mat, bevel=bevel)


def box(name, x, y, z, mat, bevel=0.04):
    return prism(name, [(y[0], z[0]), (y[1], z[0]), (y[1], z[1]), (y[0], z[1])], "X", x[0], x[1], mat, bevel)


def rounded_rect(u0, v0, u1, v1, r, n=6, notch=False):
    """outline points; notch=True curves the corners inwards like the cab panels"""
    if LOW:
        n = 2
    pts = []
    for cu, cv, a0 in ((u1 - r, v1 - r, 0), (u0 + r, v1 - r, 90), (u0 + r, v0 + r, 180), (u1 - r, v0 + r, 270)):
        for i in range(n + 1):
            a = math.radians(a0 + 90 * i / n)
            if notch:
                ku, kv = (u1 if cu > (u0 + u1) / 2 else u0), (v1 if cv > (v0 + v1) / 2 else v0)
                a = math.radians(a0 + 270 - 90 * i / n)
                pts.append((ku + math.cos(a) * r, kv + math.sin(a) * r))
            else:
                pts.append((cu + math.cos(a) * r, cv + math.sin(a) * r))
    return pts


def loop_tube(name, pts, r, mat):
    if LOW and len(pts) > 60:
        pts = pts[::3]
    return tube(name, pts + [pts[0], pts[1]], r, mat, sides=8, smooth_path=False)


def bolt(name, p, n, r=0.035, mat=None):
    n = n.normalized()
    s = n.orthogonal().normalized()
    return ellipsoid(name, p, (r, r, r * 0.6), mat or GOLD, axes=(s, n.cross(s), n), segs=12, rings=8)


# ---------------------------------------------------------------- boiler
BZ, BR = 3.60, 1.17
lathe("Boiler", [(0, -0.95), (BR + 0.02, -0.95), (BR + 0.02, -0.55), (BR, -0.53), (BR, 1.9), (0, 1.9)],
      GREEN, V(0, 0, BZ), axis="Y", segs=96)
lathe("Boiler_FrontCasing_Rim", [(1.0, -1.02), (1.27, -1.02), (1.30, -0.96), (1.30, -0.74), (1.27, -0.70),
                                 (1.0, -0.70)], CREAM, V(0, 0, BZ), axis="Y", segs=96)


def boiler_pt(a, y, r=BR):
    return V(math.sin(a) * r, y, BZ + math.cos(a) * r)


def ring(name, y, r, thick, mat):
    return loop_tube(name, [boiler_pt(TAU * i / 96, y, r) for i in range(96)], thick, mat)


rivets = [bolt("r", boiler_pt(TAU * (i + 0.5) / 24, -0.85, 1.305), boiler_pt(TAU * (i + 0.5) / 24, 0, 1) - V(0, 0, BZ),
               0.05) for i in range(24)]
join("Bolts_FrontRim", rivets)
ring("Boiler_Ring_Green", -0.55, BR + 0.015, 0.035, GREEN)
ring("Gold_BoilerStrip_Mid", 0.54, BR + 0.012, 0.042, GOLD)
ring("Gold_BoilerStrip_Rear", 1.82, BR + 0.012, 0.042, GOLD)
join("Boiler_Seams", [ring("s%d" % i, y, BR + 0.001, 0.009, SEAM) for i, y in enumerate((-0.45, 0.05, 1.18, 1.45))]
     + [tube("h%d" % i, [boiler_pt(a, -0.55, BR + 0.001), boiler_pt(a, 1.82, BR + 0.001)], 0.009, SEAM,
             sides=6, smooth_path=False) for i, a in enumerate((-2.0, -1.15, -0.45, 0.45, 1.15, 2.0))])
join("Bolts_Boiler", [bolt("b", boiler_pt(a, y, BR + 0.008), boiler_pt(a, y) - V(0, y, BZ), 0.027, GREEN)
                      for a in (-2.08, -1.22, 1.22, 2.08) for y in (-0.36, 0.18, 0.40, 0.70, 1.05, 1.32, 1.66)])
for side, tag in ((1, "L"), (-1, "R")):
    x = side * 1.30
    parts = [tube("a", [V(x, -0.62, 3.76), V(x, 1.90, 3.76)], 0.043, GOLD, smooth_path=False)]
    for y in (-0.45, 1.75):
        parts.append(tube("b", [V(side * 1.12, y, 3.76), V(x, y, 3.76)], 0.035, GOLD, smooth_path=False))
        parts.append(ellipsoid("c", V(x, y, 3.76), (0.07, 0.07, 0.07), GOLD, segs=16, rings=10))
    for y in (-0.62, 1.90):
        parts.append(ellipsoid("d", V(x, y, 3.76), (0.065, 0.05, 0.065), GOLD, segs=16, rings=10))
    join("Gold_Handrail_" + tag, parts)

# steam dome
dome_y = P(762, 0).y
lathe("Steam_Dome", [(0, 4.55), (0.62, 4.55), (0.64, 4.74), (0.56, 4.82), (0.49, 4.88), (0.49, 5.12), (0.47, 5.24),
                     (0.41, 5.36), (0.30, 5.45), (0.16, 5.50), (0, 5.52)], GREEN, V(0, dome_y, 0))

# chimney
cy = P(435, 0).y
lathe("Chimney", [(0, 4.55), (0.48, 4.55), (0.46, 4.82), (0.36, 4.90), (0.34, 5.52), (0.37, 5.56), (0.37, 5.62),
                  (0.34, 5.66), (0.36, 5.70), (0.48, 5.82), (0.51, 5.86), (0.45, 5.90), (0.45, 6.00), (0.42, 6.04),
                  (0.30, 6.04), (0.28, 5.55), (0, 5.55)], BLACK, V(0, cy, 0))

# bell
bx, by = 0.60, P(597, 0).y
lathe("Bell_Body", [(0, 5.55), (0.14, 5.54), (0.20, 5.46), (0.22, 5.28), (0.27, 5.12), (0.34, 5.03), (0.34, 4.97),
                    (0.29, 4.97), (0.23, 5.05), (0.17, 5.25), (0.13, 5.42), (0, 5.44)], GOLD, V(bx, by, 0))
lathe("Bell_Cap", [(0, 5.54), (0.08, 5.54), (0.07, 5.62), (0.04, 5.64), (0.08, 5.70), (0.05, 5.76), (0, 5.77)],
      GOLD, V(bx, by, 0), segs=32)
tube("Bell_ClapperStem", [V(bx, by, 5.42), V(bx, by, 4.94)], 0.022, GUN, smooth_path=False)
ellipsoid("Bell_Clapper", V(bx, by, 4.90), (0.085, 0.085, 0.085), GOLD)
arch = [(-0.34, 4.45), (-0.44, 4.72), (-0.34, 4.98), (-0.37, 5.34), (-0.24, 5.58), (0, 5.66),
        (0.24, 5.58), (0.37, 5.34), (0.34, 4.98), (0.44, 4.72), (0.34, 4.45)]
parts = [tube("a", [V(bx, by + u, v) for u, v in arch], 0.045, BLACK)]
for u in (-0.36, 0.36):
    parts.append(ellipsoid("b", V(bx, by + u, 5.30), (0.085, 0.07, 0.085), BLACK, segs=20, rings=12))
    parts.append(bolt("c", V(bx + 0.085, by + u, 5.30), X, 0.035, GUN))
    parts.append(box("d", (bx - 0.09, bx + 0.09), (by + u - 0.09, by + u + 0.09), (4.38, 4.54), BLACK, 0.02))
join("Bell_Bracket", parts)

# ---------------------------------------------------------------- cabin
CW, CY0, CY1, CZ = 1.29, P(850, 0).y, 3.24, 4.56
EAVE = lambda x: CZ + 0.02 + 0.30 * max(0.0, 1 - (x / 1.42) ** 2)
prism("Cab_Body", [(-CW, 2.35), (CW, 2.35)] + [(CW - 2 * CW * i / 16, EAVE(CW - 2 * CW * i / 16) - 0.04)
                                               for i in range(17)], "Y", CY0, CY1, GREEN, 0.05)
box("Cab_RearApron", (-1.22, 1.22), (2.7, 3.22), (1.68, 2.4), GREEN)
xs = [-1.45 + 2.9 * i / 32 for i in range(33)]
prism("Cab_Roof", [(x, EAVE(x) - 0.04) for x in xs] + [(x, EAVE(x) + 0.13) for x in xs[::-1]], "Y",
      CY0 - 0.08, CY1 + 0.16, ROOF, 0.045)
for tag, y in (("Front", CY0 - 0.08), ("Rear", CY1 + 0.16)):
    tube("Cab_Roof_Fascia_" + tag, [V(x, y, EAVE(x) + 0.0) for x in xs], 0.055, GREEN, smooth_path=False)


def face_out(o, out):
    """Roblox culls back faces, so single-sided panes must point outwards"""
    if o.data.polygons[0].normal.dot(out) < 0:
        o.data.flip_normals()


def window(name, to3d, rect, r, depth_axis):
    pts = rounded_rect(*rect, r)
    n = len(pts)
    verts = [to3d(u, v, 0.012) for u, v in pts]
    face_out(add("Glass_" + name, verts, [tuple(range(n))], GLASS, smooth=False),
             to3d(0, 0, 1) - to3d(0, 0, 0))
    loop_tube("Gold_WindowTrim_" + name, [to3d(u, v, 0.028) for u, v in pts], 0.040, GOLD)


def outline(name, to3d, rect, r):
    loop_tube("Gold_Outline_" + name, [to3d(u, v, 0.014) for u, v in rounded_rect(*rect, r, notch=True)], 0.018, GOLD)


for side, tag in ((1, "L"), (-1, "R")):
    def on_side(y, z, d, side=side):
        return V(side * (CW + d), y, z)
    for i, px in enumerate((1018, 1102)):
        window("Side%d_%s" % (i + 1, tag), on_side, (P(px, 0).y, 3.46, P(px + 68, 0).y, 4.38), 0.11, "X")
    pts = [(1.42, 4.60), (1.62, 4.48), (1.66, 3.98), (1.56, 3.90), (1.42, 4.06)]
    face_out(add("Glass_Porthole_" + tag, [on_side(y, z, 0.012) for y, z in pts], [tuple(range(5))], GLASS,
                 smooth=False), side * X)
    loop_tube("Gold_WindowTrim_Porthole_" + tag, [on_side(y, z, 0.028) for y, z in pts], 0.035, GOLD)
    outline("Side_" + tag, on_side, (P(1002, 0).y, 2.54, P(1166, 0).y, 3.24), 0.12)
    box("Cab_Belt_" + tag, sorted((side * CW, side * (CW + 0.06))), (1.95, CY1), (3.31, 3.39), GREEN, 0.02)
    join("Bolts_Cab_" + tag, [bolt("b", on_side(y, z, 0.01), side * X, 0.035)
                              for y in (2.08, 3.16) for z in (2.5, 3.27, 4.46)])


def on_rear(x, z, d):
    return V(x, CY1 + d, z)


for i, x in enumerate((-0.74, 0.0, 0.74)):
    window("Rear%d" % (i + 1), on_rear, (x - 0.30, 3.50, x + 0.30, 4.34), 0.11, "Y")
box("Cab_Belt_Rear", (-CW - 0.04, CW + 0.04), (CY1 - 0.02, CY1 + 0.07), (3.20, 3.30), GREEN, 0.02)
outline("Rear", on_rear, (-1.08, 2.18, 1.08, 3.07), 0.13)
tube("Cab_RearSeam", [on_rear(0, 2.2, 0.004), on_rear(0, 3.05, 0.004)], 0.010, SEAM, smooth_path=False)
box("Cab_RearSill", (-1.30, 1.30), (3.16, 3.34), (1.62, 1.76), GREEN, 0.03)
for side, tag in ((1, "L"), (-1, "R")):
    lathe("Gold_Buffer_" + tag, [(0, 0), (0.19, 0), (0.19, 0.07), (0.15, 0.09), (0.12, 0.13), (0, 0.15)], GOLD,
          V(side * 0.90, CY1 - 0.01, 1.98), axis="Y", segs=40)
    ellipsoid("Gold_BeltKnob_" + tag, V(side * (CW + 0.09), CY1 - 0.1, 3.25), (0.10, 0.08, 0.08), GOLD)
lathe("Coupler_Socket", [(0, 0), (0.21, 0), (0.21, 0.1), (0.13, 0.12), (0.12, 0.2), (0, 0.2)], CHASSIS,
      V(0, CY1 - 0.01, 2.0), axis="Y", segs=40)

# ---------------------------------------------------------------- running boards and undercarriage
TOP = [(420, 988), (500, 985), (548, 975), (578, 935), (608, 898), (650, 884), (900, 884), (1030, 886),
       (1068, 902), (1100, 955), (1132, 984), (1215, 984)]
for side, tag in ((1, "L"), (-1, "R")):
    top = [(P(px, py).y, P(px, py).z) for px, py in TOP]
    low = [(y, z - 0.17) for y, z in top]
    prism("RunningBoard_" + tag, top + low[::-1], "X", *sorted((side * 1.02, side * 1.54)), GREEN, 0.04)
    tube("Gold_BoardTrim_" + tag, [V(side * 1.545, y, z - 0.085) for y, z in top[6:]], 0.014, GOLD, smooth_path=False)
box("Deck_Front", (-1.54, 1.54), (-1.32, -0.92), (1.71, 1.87), GREEN)
box("Saddle", (-0.92, 0.92), (-0.85, 1.9), (2.28, 2.62), GREEN, 0.08)
box("Chassis_Frame", (-0.62, 0.62), (-1.25, 3.05), (1.30, 2.32), CHASSIS)
box("Coupler_Block", (-0.36, 0.36), (2.9, 3.22), (0.66, 1.34), CHASSIS, 0.05)
bolt("Coupler_Pin", V(0, 3.225, 0.95), Y, 0.07, SILVER)
FRONT_Y, REAR_Y, WZ, WR, WX = P(645, 0).y, P(1005, 0).y, 0.90, 0.90, 1.30
for tag, y in (("Front", FRONT_Y), ("Rear", REAR_Y)):
    tube("Axle_" + tag, [V(-1.45, y, WZ), V(1.45, y, WZ)], 0.13, CHASSIS, sides=24, smooth_path=False)
    join("AxleSupports_" + tag, [box("s", (s * 0.56 - 0.1, s * 0.56 + 0.1), (y - 0.2, y + 0.2), (0.72, 1.4),
                                     CHASSIS) for s in (-1, 1)]
         + [lathe("c", [(0, -0.13), (0.22, -0.13), (0.22, 0.13), (0, 0.13)], GUN, V(s * 0.56, y, WZ), axis="X")
            for s in (-1, 1)])
tube("Chassis_Stretcher", [V(0, FRONT_Y, 1.25), V(0, REAR_Y, 1.25)], 0.11, GUN, smooth_path=False)
join("Chassis_Brackets", [box("k", sorted((s * 0.6, s * 0.95)), (y - 0.07, y + 0.07), (1.82, 2.0), GUN, 0.02)
                          for s in (-1, 1) for y in (0.75, 1.55)]
     + [box("x", (-0.62, 0.62), (y - 0.08, y + 0.08), (1.12, 1.32), CHASSIS) for y in (-0.55, 1.15, 2.85)])
for side, tag in ((1, "L"), (-1, "R")):
    lathe("Cylinder_" + tag, [(0, 0.48), (0.25, 0.48), (0.25, 0.56), (0.31, 0.58), (0.31, 0.72), (0.28, 0.74),
                              (0.28, 1.36), (0.31, 1.38), (0.31, 1.50), (0.25, 1.54), (0, 1.54)], GUN,
          V(side * 1.0, 0, 1.92), axis="Y", segs=40)
    tube("PistonRod_" + tag, [V(side * 1.0, -0.62, 1.92), V(side * 1.0, 0.5, 1.92)], 0.075, CHASSIS,
         smooth_path=False)


# ---------------------------------------------------------------- wheels and rods
CRANK = 0.34  # pin height above the hub (game version)
def set_origin(o, p):
    o.data.transform(Matrix.Translation(-p))
    o.location = p


for side, stag in ((1, "L"), (-1, "R")):
    for tag, y in (("Front", FRONT_Y), ("Rear", REAR_Y)):
        c = V(side * WX, y, WZ)

        def prof(pts, side=side):
            return [(r, side * h) for r, h in pts]

        parts = [lathe("t", [(r, side * h * 1.22 if abs(h) > 0.15 or r > 0.8 else side * h) for r, h in ((0, -0.22), (0.30, -0.22), (0.36, -0.15), (0.74, -0.15), (0.78, -0.24),
                                  (0.86, -0.24), (WR, -0.19), (WR, -0.045), (0.855, -0.02), (0.855, 0.02),
                                  (WR, 0.045), (WR, 0.19), (0.86, 0.24), (0.72, 0.24), (0.69, 0.17), (0.64, 0.17),
                                  (0.61, 0.21), (0.46, 0.21), (0.43, 0.15), (0, 0.15))], RED, c, axis="X", segs=96),
                 lathe("h", prof([(0, 0.14), (0.36, 0.14), (0.36, 0.24), (0.33, 0.27), (0, 0.27)]), HUB, c,
                       axis="X", segs=64),
                 lathe("i", prof([(0, 0.26), (0.19, 0.26), (0.19, 0.31), (0.15, 0.33), (0.11, 0.33), (0.10, 0.36),
                                  (0, 0.37)]), GUN, c, axis="X", segs=48),
                 lathe("j", prof([(0.36, -0.17), (0.70, -0.17), (0.70, -0.14), (0.36, -0.14)]), CHASSIS, c,
                       axis="X", segs=64, bevel=0)]
        for p in parts:
            bpy.context.view_layer.objects.active = p
            for m in list(p.modifiers):
                bpy.ops.object.modifier_apply(modifier=m.name)
        set_origin(join("Wheel_%s_%s" % (tag, stag), parts), c)

    # connecting rod: front pin on the hub, rear pin high on the wheel, as drawn in the reference
    a = V(side * 1.76, FRONT_Y + 0.02, WZ)
    b = V(side * 1.76, REAR_Y + 0.10, WZ + 0.47)
    if LOW:  # equal crank offsets, so the rod stays on both wheels while they spin
        a, b = V(side * 1.76, FRONT_Y, WZ + CRANK), V(side * 1.76, REAR_Y, WZ + CRANK)
    d = (b - a).normalized()
    up = d.cross(X).normalized()
    parts = []
    for off in (-0.075, 0.075):
        parts.append(tube("a", [a + up * off, b + up * off], 0.048, SILVER, smooth_path=False))
    parts.append(tube("w", [a - V(side * 0.035, 0, 0), b - V(side * 0.035, 0, 0)], 0.055, GUN, smooth_path=False))
    for p in (a, b):
        parts.append(lathe("e", [(0, -0.07), (0.215, -0.07), (0.215, 0.05), (0.18, 0.08), (0.12, 0.08), (0.11, 0.05),
                                 (0, 0.05)], SILVER, p, axis="X") if side > 0 else
                     lathe("e", [(0, 0.07), (0.215, 0.07), (0.215, -0.05), (0.18, -0.08), (0.12, -0.08),
                                 (0.11, -0.05), (0, -0.05)], SILVER, p, axis="X"))
        parts.append(ellipsoid("f", p + V(side * 0.07, 0, 0), (0.07, 0.11, 0.11), GUN))
        parts.append(tube("g", [p - V(side * 0.32, 0, 0), p], 0.075, GUN, smooth_path=False))
    for p in parts:
        bpy.context.view_layer.objects.active = p
        for m in list(p.modifiers):
            bpy.ops.object.modifier_apply(modifier=m.name)
    set_origin(join("ConnectingRod_" + stag, parts), a)


# ---------------------------------------------------------------- buffalo face
def blob(name, shapes, mat, voxel=0.035, smooth=12):
    objs = [ellipsoid("m", V(*c), r, mat, full=True) for c, r in shapes]
    o = join(name, objs)
    rm = o.modifiers.new("Remesh", "REMESH")
    rm.mode, rm.voxel_size = "VOXEL", voxel
    sm = o.modifiers.new("Smooth", "SMOOTH")
    sm.iterations, sm.factor = smooth, 0.6
    bpy.context.view_layer.objects.active = o
    bpy.ops.object.modifier_apply(modifier=rm.name)
    bpy.ops.object.modifier_apply(modifier=sm.name)
    o.data.shade_smooth()
    return o


mane = blob("Mane_Base", [((0, -1.55, 3.35), (1.36, 0.80, 1.42)), ((0, -1.75, 4.05), (1.0, 0.75, 0.82)),
                          ((0, -1.75, 2.45), (1.05, 0.72, 1.0))], FUR[2], 0.05)
face = blob("Face", [((0, -2.20, 3.38), (1.04, 0.70, 0.92)), ((0.45, -2.30, 2.92), (0.62, 0.55, 0.55)),
                     ((-0.45, -2.30, 2.92), (0.62, 0.55, 0.55)), ((0, -2.68, 2.98), (0.60, 0.55, 0.58)),
                     ((0, -2.55, 2.42), (0.62, 0.50, 0.38))], SKIN, 0.025, 20)
muzzle = blob("Muzzle", [((0, -3.08, 2.74), (0.54, 0.36, 0.34)), ((0.25, -3.12, 2.68), (0.34, 0.30, 0.30)),
                         ((-0.25, -3.12, 2.68), (0.34, 0.30, 0.30))], MUZZLE, 0.02, 8)
bpy.context.view_layer.update()


def cast(obj, x, z):
    hit, loc, nrm, _ = obj.ray_cast(V(x, -9, z), Y)
    assert hit, (obj.name, x, z)
    return loc.copy(), nrm.copy()


def frame(n):
    right = Z.cross(n).normalized()
    return right, n.cross(right), n


for side, tag in ((1, "L"), (-1, "R")):
    # nostrils
    hit, n = cast(muzzle, side * 0.29, 2.76)
    ax = frame(n)
    tilt = Matrix.Rotation(side * 0.5, 3, n)
    ellipsoid("Nostril_" + tag, hit - n * 0.012, (0.085, 0.135, 0.04), DARK, axes=(tilt @ ax[0], tilt @ ax[1], n))
    tube("Nostril_Rim_" + tag, [hit + tilt @ (ax[0] * 0.105 * math.cos(a) + ax[1] * 0.155 * math.sin(a)) - n * 0.02
                                for a in [TAU * i / 12 for i in range(14)]], 0.035, MUZZLE)
    # eyes
    hit, n = cast(face, side * 0.54, 3.42)
    n = (n + V(0, -1.4, 0)).normalized()
    right, up, _ = ax = frame(n)
    ellipsoid("Eye_White_" + tag, hit - n * 0.055, (0.30, 0.345, 0.13), EYEWHITE, axes=ax)
    look = hit - right * side * 0.03 - up * 0.005
    ellipsoid("Eye_Iris_" + tag, look + n * 0.052, (0.200, 0.237, 0.055), IRIS, axes=ax)
    ellipsoid("Eye_Pupil_" + tag, look + n * 0.090, (0.120, 0.150, 0.030), PUPIL, axes=ax)
    ellipsoid("Eye_Shine_" + tag, look + n * 0.120 + up * 0.075 + right * 0.055, (0.046, 0.050, 0.014), SHINE, axes=ax)
    ellipsoid("Eye_Shine2_" + tag, look + n * 0.120 - up * 0.07 - right * 0.05, (0.020, 0.020, 0.010), SHINE, axes=ax)
    tube("Eyelid_" + tag, [hit + right * 0.31 * math.cos(a) + up * 0.355 * math.sin(a) + n * 0.035
                           for a in [math.radians(d) for d in (8, 40, 70, 90, 110, 140, 172)]],
         [0.02, 0.045, 0.055, 0.06, 0.055, 0.045, 0.02], SKIN)
    pts = []
    for x, z in ((0.20, 3.76), (0.36, 3.91), (0.58, 3.94), (0.80, 3.80)):
        hit, n = cast(face, side * x, z)
        pts.append(hit + n * 0.075)
    tube("Eyebrow_" + tag, pts, [0.035, 0.085, 0.08, 0.035], BROW)

# mouth
keys = [(x, z) for x, z in ((-0.66, 2.62), (-0.55, 2.47), (-0.32, 2.34), (0, 2.29), (0.32, 2.34), (0.55, 2.47),
                            (0.66, 2.62))]
pts = []
for i in range(37):
    x, z = catmull(keys, i / 6)
    hit, n = cast(face, x, z)
    pts.append(hit + n * 0.016)
tube("Mouth_Smile", pts, [0.008 + 0.016 * math.sin(math.pi * i / 36) for i in range(37)], DARK, steps=2)
for side, tag in ((1, "L"), (-1, "R")):
    hit, n = cast(face, side * 0.66, 2.62)
    tube("Mouth_Dimple_" + tag, [hit + V(-side * 0.02, -0.02, 0.09), hit + n * 0.02, hit + V(side * 0.04, 0, -0.04)],
         [0.008, 0.022, 0.008], DARK)
tube("LowerLip", [cast(face, x, z)[0] + V(0, -0.02, 0) for x, z in ((-0.27, 2.21), (0, 2.14), (0.27, 2.21))],
     [0.02, 0.07, 0.02], SKIN)

# horns
for side, tag in ((1, "L"), (-1, "R")):
    pts = [V(side * 0.92, -1.85, 3.98), V(side * 1.38, -1.90, 3.92), V(side * 1.72, -1.92, 4.14),
           V(side * 1.82, -1.92, 4.55), V(side * 1.64, -1.90, 5.02)]
    horn = tube("Horn_" + tag, pts, [0.29, 0.27, 0.22, 0.13, 0.012], IVORY, sides=40, steps=20)
    for i, v in enumerate([] if LOW else horn.data.vertices):
        row = i // 40
        if row < 55:  # shallow growth ridges near the base
            c = sum((horn.data.vertices[row * 40 + k].co.copy() for k in (0, 10, 20, 30)), Vector()) / 4
            v.co += (v.co - c) * 0.022 * max(0, math.sin(row * TAU / 9)) if i % 40 not in (0, 10, 20, 30) else Vector()
    tube("Horn_Collar_" + tag, [V(side * 0.90, -1.85, 3.99), V(side * 1.02, -1.86, 3.96)], 0.335, FUR[2], sides=24)

    # ears
    base, tip = V(side * 1.08, -1.90, 3.45), V(side * 1.98, -2.02, 3.55)
    d = (tip - base).normalized()
    wide = d.cross(Y).normalized()
    nrm = d.cross(wide).normalized()
    if nrm.y > 0:
        nrm.negate()
    for name, sw, th, lift, mat in (("Ear_", 1.0, 0.10, 0.0, FUR[1]), ("Ear_Inner_", 0.56, 0.04, 0.085, FUR[3])):
        verts, faces = [], []
        N, K = (7, 10) if LOW else (20, 24)
        for j in range(N + 1):
            h = j / N
            w = max(math.sin(math.pi * min(0.12 + h * 0.88, 1)) ** 0.8, 0.03) * 0.34 * sw
            c = base + d * (h * 0.9 * (1 if sw == 1 else 0.8) + (0 if sw == 1 else 0.12)) + nrm * lift
            for k in range(K):
                a = TAU * k / K
                verts.append(c + wide * math.cos(a) * w + nrm * math.sin(a) * th * max(1 - h * h, 0.15))
        for j in range(N):
            for k in range(K):
                p, q = j * K + k, j * K + (k + 1) % K
                faces.append((p, q, q + K, p + K))
        faces += [tuple(range(K)), tuple(range(N * K, N * K + K))]
        add(name + tag, verts, faces, mat)


# ---------------------------------------------------------------- fur clumps
def clump(store, root, down, out, length, width, mat, curl=0.30):
    """pointed, slightly curved hair lock starting at root, flowing along `down`, lifting off along `out`"""
    verts, faces, fm = store
    d = down.normalized()
    n = (out - d * out.dot(d)).normalized()
    s = d.cross(n)
    base, R, K = len(verts), 4 if LOW else 7, 4 if LOW else 8
    if LOW:
        width, length = width * 1.35, length * 1.06
    for j in range(R):
        h = j / R
        w = width * (math.sin(math.pi * (0.18 + 0.82 * h)) ** 0.7)
        c = root + d * (h * length) + n * (curl * length * math.sin(h * math.pi * 0.85) * 0.55)
        for k in range(K):
            a = TAU * k / K
            ridge = 1 + 0.16 * math.cos(3 * a)
            verts.append(c + s * math.cos(a) * w + n * math.sin(a) * w * 0.34 * ridge)
    verts.append(root + d * length + n * curl * length * 0.20)
    for j in range(R - 1):
        for k in range(K):
            a, b = base + j * K + k, base + j * K + (k + 1) % K
            faces.append((a, b, b + K, a + K))
            fm.append(mat)
    for k in range(K):
        faces.append((base + (R - 1) * K + k, base + (R - 1) * K + (k + 1) % K, len(verts) - 1))
        fm.append(mat)
    faces.append(tuple(range(base, base + K))[::-1])
    fm.append(mat)


def shade():
    return random.choices((0, 1, 2, 3), (5, 3, 2, 1))[0]


def surface_points(obj, spacing):
    """evenly spaced points on a mesh (random order, minimum distance)"""
    pts = [(v.co.copy(), v.normal.copy()) for v in obj.data.vertices]
    random.shuffle(pts)
    grid, out = {}, []
    for p, n in pts:
        key = tuple(int(math.floor(c / spacing)) for c in p)
        near = (q for i in (-1, 0, 1) for j in (-1, 0, 1) for k in (-1, 0, 1)
                for q in grid.get((key[0] + i, key[1] + j, key[2] + k), ()))
        if all((p - q).length >= spacing for q in near):
            grid.setdefault(key, []).append(p)
            out.append((p, n))
    return out


FACE_C = V(0, -2.3, 3.25)


def in_face(p, grow=1.0):
    return p.y < -1.80 and (p.x / (1.02 * grow)) ** 2 + ((p.z - 3.10) / (1.05 * grow)) ** 2 < 1


sections = {k: ([], [], []) for k in ("Mane_Neck", "Mane_Cheek_L", "Mane_Cheek_R", "Mane_Forehead", "Forelock",
                                      "Beard")}
for p, n in surface_points(mane, 0.26 if LOW else 0.165):
    if in_face(p) or p.y > -0.98:
        continue
    flow = (p - FACE_C).normalized() * 0.55 + V(0, 0.45, -0.85)
    if p.z > 4.45:
        key, L, W = "Mane_Forehead", 0.42, 0.125
    elif p.z < 2.35 and p.y < -1.55:
        key, L, W = "Beard", 0.62, 0.135
    elif abs(p.x) > 0.72 and p.y < -1.55:
        key, L, W = "Mane_Cheek_L" if p.x > 0 else "Mane_Cheek_R", 0.55, 0.135
    else:
        key, L, W = "Mane_Neck", 0.46, 0.14
    if p.y > -1.25:
        L *= 0.7
    clump(sections[key], p - n * 0.02, flow, n, L * random.uniform(0.8, 1.2), W * random.uniform(0.85, 1.15), shade())

# fringe framing the face
for i in range(58):
    a = math.radians(-180 + 360 * i / 58) + random.uniform(-0.03, 0.03)
    x, z = math.sin(a) * 1.10, 3.10 - math.cos(a) * 1.08
    if z > 3.3 or (abs(x) < 0.35 and z > 2.0):
        continue
    out = V(x, 0, z - 3.1).normalized()
    clump(sections["Mane_Cheek_L" if x > 0 else "Mane_Cheek_R"], V(x * 0.93, -2.20, z), out * 0.5 + V(0, -0.05, -1),
          V(0, -1, 0), random.uniform(0.34, 0.55), 0.11, shade(), 0.15)

# forelock: rows of locks falling over the forehead
for row, (y, z, n_, half, L) in enumerate(((-1.95, 4.86, 8, 0.72, 0.44), (-2.27, 4.76, 8, 0.80, 0.42),
                                           (-2.52, 4.64, 7, 0.68, 0.42), (-2.70, 4.50, 5, 0.46, 0.42))):
    for i in range(n_):
        u = (i + 0.5) / n_ * 2 - 1
        root = V(u * half + random.uniform(-0.04, 0.04), y + 0.22 * u * u, z - 0.20 * u * u + random.uniform(-0.03, 0.03))
        clump(sections["Forelock"], root, V(u * 0.45, -0.38, -0.9), V(0, -0.8, 0.6), L * random.uniform(0.85, 1.15),
              0.135, shade(), 0.28)
for i in range(24 if LOW else 70):  # crown tuft
    a, r = random.uniform(0, TAU), math.sqrt(random.random())
    root = V(math.cos(a) * r * 0.62, -2.02 + math.sin(a) * r * 0.45, 4.72 - 0.22 * r * r)
    clump(sections["Forelock"], root, V(math.cos(a) * 0.7, math.sin(a) * 0.5 - 0.45, -0.25), Z, random.uniform(0.3, 0.46),
          0.10, shade(), 0.45)

# chin beard
for row, (z, n_, half, y) in enumerate(((2.12, 9, 0.80, -2.62), (1.90, 8, 0.68, -2.58), (1.66, 6, 0.50, -2.48),
                                        (1.45, 4, 0.30, -2.36), (1.28, 2, 0.12, -2.28))):
    for i in range(n_):
        u = (i + 0.5) / n_ * 2 - 1
        root = V(u * half + random.uniform(-0.03, 0.03), y + 0.28 * u * u, z + 0.18 * u * u)
        clump(sections["Beard"], root, V(-u * 0.22, -0.06, -1), V(u * 0.4, -1, 0), random.uniform(0.46, 0.6), 0.14,
              shade(), 0.18)

for key, (verts, faces, fm) in sections.items():
    add(key, verts, faces, FUR, fm)

# short face tufts on forehead and cheeks
store = ([], [], [])
for p, n in surface_points(face, 0.21 if LOW else 0.10):
    if p.y > -1.95 or n.y > 0.1:
        continue
    edge = (p.x / 0.98) ** 2 + ((p.z - 3.15) / 0.95) ** 2
    bridge = abs(p.x) < 0.22 and 3.2 < p.z < 4.3
    if edge > 0.62 or (bridge and p.z > 3.6):
        clump(store, p - n * 0.02, V(p.x * 0.7, 0, -1) if p.z < 3.9 else V(p.x, 0, 0.6), n,
              random.uniform(0.11, 0.2), 0.042, 3 if random.random() < 0.3 else 1, 0.1)
add("Face_Tufts", store[0], store[1], FUR, store[2])

# ---------------------------------------------------------------- smoke: separate puffs
PUFFS = [(415, 250, 45), (445, 195, 70), (525, 150, 72), (610, 135, 80), (715, 90, 92), (820, 135, 85),
         (880, 200, 62), (945, 205, 45), (925, 72, 36), (1035, 165, 34), (955, 302, 32), (1066, 277, 20)]
for i, (px, py, r) in enumerate(PUFFS):
    c, r = P(px, py, ((-1) ** i) * 0.22 * min(i, 3) / 3), r * S
    if i == 0:
        c.y = cy
    shapes = [(tuple(c), (r * 0.72,) * 3)]
    for k in range(13):
        v = V(*(random.gauss(0, 1) for _ in range(3))).normalized()
        rr = r * random.uniform(0.34, 0.52)
        shapes.append((tuple(c + v * r * 0.62), (rr, rr, rr)))
    blob("Smoke_Puff_%02d" % (i + 1), shapes, SMOKE, 0.028, 3)

# ---------------------------------------------------------------- finish, save, export
bpy.context.view_layer.update()
tris = 0
for o in model.objects:
    o.data.calc_loop_triangles()
    tris += len(o.data.loop_triangles)
lo = min((o.matrix_world @ v.co).z for o in model.objects for v in o.data.vertices)
print("STATS parts=%d tris=%d lowest=%.3f" % (len(model.objects), tris, lo))
if not LOW:
    bpy.ops.wm.save_as_mainfile(filepath=f"{ROOT}/{NAME}.blend")
    bpy.ops.object.select_all(action="DESELECT")
    for o in model.objects:
        o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=f"{ROOT}/{NAME}_Parts.fbx", use_selection=True, object_types={"MESH"},
                             axis_forward="-Z", axis_up="Y", use_mesh_modifiers=True)
