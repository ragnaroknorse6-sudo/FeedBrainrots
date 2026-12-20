"""Ivory Cathedral Dragon: procedural model builder for Blender 5.x.

blender --background --factory-startup --python build.py

1 BU = 1 stud, front = -Y, dragon's left = +X, origin at floor centre.
Saves ../CathedralDragon.blend with meshes named CD_<Part>_<Material>.
"""
import math
import random
import sys
from pathlib import Path

import bmesh
import bpy
from mathutils import Matrix, Quaternion, Vector
from mathutils.bvhtree import BVHTree

random.seed(7)
TAU = math.tau
V = Vector
LOW = "--low" in sys.argv          # game-ready build for Roblox
OUT = Path(__file__).resolve().parent.parent / ("CathedralDragon_Game.blend" if LOW else "CathedralDragon.blend")

for ob in list(bpy.data.objects):
    bpy.data.objects.remove(ob, do_unlink=True)

ROOT = bpy.data.collections.new("COL_CathedralDragon")
bpy.context.scene.collection.children.link(ROOT)
PARTS = []  # (object, part, material key)


# ------------------------------------------------------------------ materials
def srgb(h):
    h = h.lstrip("#")
    out = []
    for i in (0, 2, 4):
        c = int(h[i:i + 2], 16) / 255
        out.append(c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4)
    return (out[0], out[1], out[2], 1.0)


def material(name, hexcode, rough=0.5, metal=0.0, mottle=0.0, cracks=0.0, scales=0.0,
             grain=0.0, coat=0.0, emit=0.0):
    mat = bpy.data.materials.new("CDM_" + name)
    mat.use_nodes = True
    nt = mat.node_tree
    nt.nodes.clear()
    new = nt.nodes.new
    link = nt.links.new
    out = new("ShaderNodeOutputMaterial")
    bsdf = new("ShaderNodeBsdfPrincipled")
    link(bsdf.outputs[0], out.inputs[0])
    col = srgb(hexcode)
    bsdf.inputs["Base Color"].default_value = col
    bsdf.inputs["Roughness"].default_value = rough
    bsdf.inputs["Metallic"].default_value = metal
    if coat:
        bsdf.inputs["Coat Weight"].default_value = coat
        bsdf.inputs["Coat Roughness"].default_value = 0.12
    if emit:
        bsdf.inputs["Emission Color"].default_value = col
        bsdf.inputs["Emission Strength"].default_value = emit
    geo = new("ShaderNodeNewGeometry")
    colour_out = None

    def noise(scale, detail=5.0):
        n = new("ShaderNodeTexNoise")
        n.inputs["Scale"].default_value = scale
        n.inputs["Detail"].default_value = detail
        link(geo.outputs["Position"], n.inputs["Vector"])
        return n.outputs["Fac"]

    def ramp(src, stops):
        r = new("ShaderNodeValToRGB")
        els = r.color_ramp.elements
        els[0].position, els[0].color = stops[0]
        els[1].position, els[1].color = stops[-1]
        for pos, c in stops[1:-1]:
            els.new(pos).color = c
        link(src, r.inputs["Fac"])
        return r.outputs["Color"]

    def scaled(c, k):
        return (min(1, c[0] * k), min(1, c[1] * k), min(1, c[2] * k), 1)

    if mottle:
        colour_out = ramp(noise(1.7, 7.0), [(0.32, scaled(col, 1 - mottle)), (0.68, scaled(col, 1 + mottle * 0.5))])
    if cracks:
        warp = new("ShaderNodeTexNoise")
        warp.inputs["Scale"].default_value = 2.6
        warp.inputs["Detail"].default_value = 4.0
        link(geo.outputs["Position"], warp.inputs["Vector"])
        add = new("ShaderNodeVectorMath")
        add.operation = "MULTIPLY_ADD"
        link(warp.outputs["Color"], add.inputs[0])
        add.inputs[1].default_value = (0.45, 0.45, 0.45)
        link(geo.outputs["Position"], add.inputs[2])
        vor = new("ShaderNodeTexVoronoi")
        vor.feature = "DISTANCE_TO_EDGE"
        vor.inputs["Scale"].default_value = 1.35
        link(add.outputs[0], vor.inputs["Vector"])
        line = ramp(vor.outputs["Distance"], [(0.0, (1, 1, 1, 1)), (0.014, (0, 0, 0, 1))])
        mask = ramp(noise(0.9, 3.0), [(0.46, (0, 0, 0, 1)), (0.6, (1, 1, 1, 1))])
        both = new("ShaderNodeMath")
        both.operation = "MULTIPLY"
        link(line, both.inputs[0])
        link(mask, both.inputs[1])
        amount = new("ShaderNodeMath")
        amount.operation = "MULTIPLY"
        amount.inputs[1].default_value = cracks
        link(both.outputs[0], amount.inputs[0])
        mix = new("ShaderNodeMix")
        mix.data_type = "RGBA"
        link(amount.outputs[0], mix.inputs["Factor"])
        if colour_out:
            link(colour_out, mix.inputs["A"])
        else:
            mix.inputs["A"].default_value = col
        mix.inputs["B"].default_value = scaled(col, 0.42)
        colour_out = mix.outputs["Result"]
    if colour_out:
        link(colour_out, bsdf.inputs["Base Color"])

    normal_out = None
    if scales:
        vor = new("ShaderNodeTexVoronoi")
        vor.feature = "DISTANCE_TO_EDGE"
        vor.inputs["Scale"].default_value = 6.5
        link(geo.outputs["Position"], vor.inputs["Vector"])
        height = ramp(vor.outputs["Distance"], [(0.0, (0, 0, 0, 1)), (0.09, (1, 1, 1, 1))])
        bump = new("ShaderNodeBump")
        bump.inputs["Strength"].default_value = scales
        bump.inputs["Distance"].default_value = 0.018
        link(height, bump.inputs["Height"])
        normal_out = bump.outputs["Normal"]
    if grain:
        bump = new("ShaderNodeBump")
        bump.inputs["Strength"].default_value = grain
        bump.inputs["Distance"].default_value = 0.03
        link(noise(11.0, 3.0), bump.inputs["Height"])
        if normal_out:
            link(normal_out, bump.inputs["Normal"])
        normal_out = bump.outputs["Normal"]
    if normal_out:
        link(normal_out, bsdf.inputs["Normal"])
    mat.diffuse_color = col
    mat.metallic = metal
    mat.roughness = rough
    return mat


HEX = {
    "Ivory": "#E6D9C0", "IvoryPolish": "#EDE2CB", "Stone": "#DCCBAA", "Gold": "#EBB448",
    "Membrane": "#4C6488", "Vein": "#35476A", "Terracotta": "#B65C3C", "TerraDark": "#8C4129",
    "SlateRoof": "#6C7C95", "WindowGlass": "#2A2E3C", "GlassBlue": "#4A6FB4", "GlassViolet": "#7866A8",
    "EyeGold": "#E3A52A", "Pupil": "#170D06", "Glint": "#FFFFFF", "Line": "#7A5A40",
}
M = {
    "Ivory": material("Ivory", HEX["Ivory"], rough=0.36, mottle=0.09, cracks=0.75, scales=0.22, grain=0.08, coat=0.25),
    "IvoryPolish": material("IvoryPolish", HEX["IvoryPolish"], rough=0.24, mottle=0.06, cracks=0.45, coat=0.5),
    "Stone": material("Stone", HEX["Stone"], rough=0.6, mottle=0.13, cracks=0.55, grain=0.28),
    "Gold": material("Gold", HEX["Gold"], rough=0.3, metal=0.92, mottle=0.06, emit=0.04),
    "Membrane": material("Membrane", HEX["Membrane"], rough=0.8, mottle=0.2, grain=0.35),
    "Vein": material("Vein", HEX["Vein"], rough=0.75),
    "Terracotta": material("Terracotta", HEX["Terracotta"], rough=0.55, mottle=0.2, grain=0.25),
    "TerraDark": material("TerraDark", HEX["TerraDark"], rough=0.6),
    "SlateRoof": material("SlateRoof", HEX["SlateRoof"], rough=0.45, mottle=0.12),
    "WindowGlass": material("WindowGlass", HEX["WindowGlass"], rough=0.15, coat=1.0),
    "GlassBlue": material("GlassBlue", HEX["GlassBlue"], rough=0.1, mottle=0.45, coat=1.0, emit=0.18),
    "GlassViolet": material("GlassViolet", HEX["GlassViolet"], rough=0.1, mottle=0.45, coat=1.0, emit=0.18),
    "EyeGold": material("EyeGold", HEX["EyeGold"], rough=0.12, coat=1.0, emit=0.08),
    "Pupil": material("Pupil", HEX["Pupil"], rough=0.3),
    "Glint": material("Glint", HEX["Glint"], rough=0.1, emit=1.5),
    "Line": material("Line", HEX["Line"], rough=0.6),
}


# ------------------------------------------------------------------ geometry
def add(part, mat, geo, smooth=True, solidify=0.0, bevel=0.0):
    if LOW:
        bevel = 0.0
        if mat in ("Vein", "TerraDark") or (mat == "Line" and part != "Head"):
            return None
    verts, faces = geo
    me = bpy.data.meshes.new("tmp")
    me.from_pydata([tuple(v) for v in verts], [], faces)
    me.materials.append(M[mat])
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0008)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(me)
    bm.free()
    if smooth:
        me.shade_smooth()
        me.set_sharp_from_angle(angle=math.radians(42))
    ob = bpy.data.objects.new("tmp", me)
    ROOT.objects.link(ob)
    if solidify:
        mod = ob.modifiers.new("Solidify", "SOLIDIFY")
        mod.thickness = solidify
        mod.offset = 0.0
    if bevel:
        mod = ob.modifiers.new("Bevel", "BEVEL")
        mod.width = bevel
        mod.segments = 2
        mod.limit_method = "ANGLE"
    PARTS.append((ob, part, mat))
    return ob


def ellipsoid(c, r, rot=None, seg=24, rings=14):
    if not isinstance(r, (tuple, list, Vector)):
        r = (r, r, r)
    c = V(c)
    q = rot or Quaternion()
    if LOW and max(r) < 0.3:
        seg, rings = (6, 4) if max(r) < 0.075 else (8, 5) if max(r) < 0.13 else (12, 8)
    elif max(r) < 0.075:
        seg, rings = min(seg, 10), min(rings, 6)
    elif max(r) < 0.13:
        seg, rings = min(seg, 16), min(rings, 10)
    verts = [c + q @ V((0, 0, r[2]))]
    faces = []
    for i in range(1, rings):
        ph = math.pi * i / rings
        for j in range(seg):
            th = TAU * j / seg
            verts.append(c + q @ V((r[0] * math.sin(ph) * math.cos(th),
                                    r[1] * math.sin(ph) * math.sin(th),
                                    r[2] * math.cos(ph))))
    verts.append(c + q @ V((0, 0, -r[2])))
    for j in range(seg):
        faces.append((0, 1 + j, 1 + (j + 1) % seg))
    for i in range(rings - 2):
        a, b = 1 + i * seg, 1 + (i + 1) * seg
        for j in range(seg):
            faces.append((a + j, b + j, b + (j + 1) % seg, a + (j + 1) % seg))
    last = len(verts) - 1
    a = 1 + (rings - 2) * seg
    for j in range(seg):
        faces.append((a + j, last, a + (j + 1) % seg))
    return verts, faces


def lerp_list(values, t):
    if not isinstance(values, (list, tuple)):
        return values
    x = t * (len(values) - 1)
    i = min(int(x), len(values) - 2)
    return values[i] + (values[i + 1] - values[i]) * (x - i)


def spline(ctrl, per=8):
    """Catmull-Rom through the control points."""
    p = [V(c) for c in ctrl]
    p = [p[0] * 2 - p[1]] + p + [p[-1] * 2 - p[-2]]
    out = []
    for i in range(1, len(p) - 2):
        a, b, c, d = p[i - 1], p[i], p[i + 1], p[i + 2]
        for k in range(per):
            t = k / per
            out.append(0.5 * ((2 * b) + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t
                              + (3 * b - 3 * c + d - a) * t ** 3))
    out.append(p[-2])
    return out


def simplify(pts, tol):
    """Ramer-Douglas-Peucker: indices of the points that keep the shape within tol."""
    keep = {0, len(pts) - 1}
    stack = [(0, len(pts) - 1)]
    while stack:
        a, b = stack.pop()
        ab = pts[b] - pts[a]
        best, far = tol, None
        for i in range(a + 1, b):
            ap = pts[i] - pts[a]
            d = (ap - ab * max(0.0, min(1.0, ap.dot(ab) / ab.length_squared))).length if ab.length_squared > 1e-12 else ap.length
            if d > best:
                best, far = d, i
        if far is not None:
            keep.add(far)
            stack += [(a, far), (far, b)]
    return sorted(keep)


def tube(pts, radius, sides=10, closed=False, caps=True, raw=False):
    pts = [V(p) for p in pts]
    n = len(pts)
    index = list(range(n))
    total = n
    if LOW and not raw:
        widest = max(radius) if isinstance(radius, (list, tuple)) else radius
        sides = min(sides, 3 if widest < 0.05 else 4 if widest < 0.11 else 5 if widest < 0.2 else 7)
        tol = min(0.07, 0.022 + widest * 0.28)
        if closed:
            loop = pts + [pts[0]]
            index = simplify(loop, tol)[:-1]
            if len(index) < 6:
                index = list(range(0, n, max(1, n // 6)))
        else:
            index = simplify(pts, tol)
        pts = [pts[i] for i in index]
        n = len(pts)
    tangents = []
    for i in range(n):
        a = pts[(i - 1) % n] if (closed or i > 0) else pts[i]
        b = pts[(i + 1) % n] if (closed or i < n - 1) else pts[i]
        tangents.append((b - a).normalized())
    normal = tangents[0].orthogonal().normalized()
    verts, faces = [], []
    for i in range(n):
        t = tangents[i]
        normal = normal - t * normal.dot(t)
        if normal.length < 1e-6:
            normal = t.orthogonal()
        normal.normalize()
        side = t.cross(normal)
        r = lerp_list(radius, index[i] / max(1, total - 1))
        for s in range(sides):
            a = TAU * s / sides
            verts.append(pts[i] + (normal * math.cos(a) + side * math.sin(a)) * r)
    for i in range(n if closed else n - 1):
        a, b = i * sides, ((i + 1) % n) * sides
        for s in range(sides):
            faces.append((a + s, a + (s + 1) % sides, b + (s + 1) % sides, b + s))
    if caps and not closed:
        faces.append(tuple(range(sides))[::-1])
        faces.append(tuple(range((n - 1) * sides, n * sides)))
    return verts, faces


def lathe(base, axis, profile, sides=8, phase=None):
    """profile = [(radius, height along axis), ...]"""
    base = V(base)
    axis = V(axis).normalized()
    if LOW:
        sides = min(sides, 6)
    q = axis.to_track_quat("Z", "Y")
    phase = math.pi / sides if phase is None else phase
    verts, faces = [], []
    for r, h in profile:
        for s in range(sides):
            a = phase + TAU * s / sides
            verts.append(base + q @ V((r * math.cos(a), r * math.sin(a), h)))
    for i in range(len(profile) - 1):
        a, b = i * sides, (i + 1) * sides
        for s in range(sides):
            faces.append((a + s, a + (s + 1) % sides, b + (s + 1) % sides, b + s))
    faces.append(tuple(range(sides))[::-1])
    faces.append(tuple(range((len(profile) - 1) * sides, len(profile) * sides)))
    return verts, faces


def box(c, size, rot=None):
    c = V(c)
    q = rot or Quaternion()
    hx, hy, hz = (s / 2 for s in size)
    pts = [(-hx, -hy, -hz), (hx, -hy, -hz), (hx, hy, -hz), (-hx, hy, -hz),
           (-hx, -hy, hz), (hx, -hy, hz), (hx, hy, hz), (-hx, hy, hz)]
    faces = [(0, 3, 2, 1), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)]
    return [c + q @ V(p) for p in pts], faces


def prism(outline, place, d0, d1):
    """Extrude a 2D outline. place(u, v, d) maps to world space."""
    n = len(outline)
    verts = [place(u, v, d0) for u, v in outline] + [place(u, v, d1) for u, v in outline]
    faces = [tuple(range(n))[::-1], tuple(range(n, 2 * n))]
    for i in range(n):
        j = (i + 1) % n
        faces.append((i, j, n + j, n + i))
    return verts, faces


def ring(center, axis, radius, thick, part, mat, sides=8, seg=32):
    q = V(axis).normalized().to_track_quat("Z", "Y")
    pts = [V(center) + q @ V((radius * math.cos(TAU * i / seg), radius * math.sin(TAU * i / seg), 0))
           for i in range(seg)]
    return add(part, mat, tube(pts, thick, sides, closed=True, raw=not LOW))


# ------------------------------------------------------------------ sculpted (voxel-merged) forms
def chain(nodes, sides=20):
    """Tapered capsules through [(point, radius), ...]."""
    out = [ellipsoid(p, r) for p, r in nodes]
    for (p0, r0), (p1, r1) in zip(nodes, nodes[1:]):
        out.append(tube([V(p0).lerp(V(p1), i / 6) for i in range(7)], [r0, r1], sides, raw=True))
    return out


def sculpt(part, mat, geos, voxel, tris, smooth_iters=6):
    verts, faces = [], []
    for vs, fs in geos:
        o = len(verts)
        verts += vs
        faces += [tuple(i + o for i in f) for f in fs]
    me = bpy.data.meshes.new("tmp")
    me.from_pydata([tuple(v) for v in verts], [], faces)
    ob = bpy.data.objects.new("tmp", me)
    ROOT.objects.link(ob)
    rem = ob.modifiers.new("Remesh", "REMESH")
    rem.mode = "VOXEL"
    rem.voxel_size = voxel
    sm = ob.modifiers.new("Smooth", "SMOOTH")
    sm.factor = 0.6
    sm.iterations = smooth_iters
    dg = bpy.context.evaluated_depsgraph_get()
    mid = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
    ob.modifiers.clear()
    ob.data = mid
    if LOW:
        tris = int(tris * 0.17)
    count = sum(len(p.vertices) - 2 for p in mid.polygons)
    if count > tris:
        dec = ob.modifiers.new("Decimate", "DECIMATE")
        dec.ratio = tris / count
        dg = bpy.context.evaluated_depsgraph_get()
        ob.data = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
        ob.modifiers.clear()
    ob.data.materials.clear()
    ob.data.materials.append(M[mat])
    ob.data.shade_smooth()
    PARTS.append((ob, part, mat))
    return ob


class Surface:
    def __init__(self, *obs):
        bm = bmesh.new()
        for ob in obs:
            bm.from_mesh(ob.data)
        bm.normal_update()
        self.tree = BVHTree.FromBMesh(bm)
        bm.free()

    def snap(self, p, lift=0.0):
        co, nor, _, _ = self.tree.find_nearest(V(p))
        return co + nor * lift

    def normal(self, p):
        return self.tree.find_nearest(V(p))[1]

    def cast(self, origin, direction):
        co, nor, _, _ = self.tree.ray_cast(V(origin), V(direction).normalized())
        return co, nor

    def line(self, ctrl, radius, part, mat, lift=0.004, per=10, relax=0):
        pts = [self.snap(p, lift) for p in spline(ctrl, per)]
        for _ in range(relax):
            pts = [pts[0]] + [(a + b * 2 + c) / 4 for a, b, c in zip(pts, pts[1:], pts[2:])] + [pts[-1]]
        return add(part, mat, tube(pts, radius, 6))


def spike(part, base, direction, length, radius, bend=(0, 0, 0), gold=0.38):
    """Curved ivory spike with a gold tip."""
    base, d = V(base), V(direction).normalized()
    pts = [base + d * length * t + V(bend) * t * t for t in (0, 0.25, 0.5, 0.75, 1.0)]
    pts = spline(pts, 3)
    n = len(pts)
    cut = int((n - 1) * (1 - gold))
    rad = lambda i: radius * (1 - i / (n - 1)) * 0.96 + 0.006
    add(part, "IvoryPolish", tube(pts[:cut + 1], [rad(i) for i in range(cut + 1)], 8))
    if gold:
        add(part, "Gold", tube(pts[cut:], [rad(i) * 1.08 for i in range(cut, n)], 8))


# ------------------------------------------------------------------ head
def build_head():
    geos = [ellipsoid((0, -2.2, 8.3), (0.62, 0.62, 0.55))]
    geos += chain([((0, -2.4, 8.08), 0.46), ((0, -2.95, 7.93), 0.31), ((0, -3.32, 7.87), 0.265)])
    geos += chain([((0, -2.15, 8.02), 0.32), ((0, -2.7, 7.81), 0.19), ((0, -3.1, 7.76), 0.13)])
    for s in (1, -1):
        geos.append(ellipsoid((s * 0.14, -3.4, 7.95), (0.15, 0.17, 0.13)))
        geos.append(ellipsoid((s * 0.36, -2.3, 7.99), (0.32, 0.42, 0.28)))
        geos += chain([((s * 0.22, -2.8, 8.66), 0.08), ((s * 0.46, -2.62, 8.73), 0.12),
                       ((s * 0.63, -2.24, 8.55), 0.11)])
        geos.append(ellipsoid((s * 0.35, -2.17, 8.7), 0.24))
    head = sculpt("Head", "Ivory", geos, 0.028, 11000, 5)
    surf = Surface(head)

    for s in (1, -1):
        # eyes
        d = V((s * 0.72, -0.69, 0.02)).normalized()
        target = V((s * 0.3, -2.42, 8.3))
        hit, _ = surf.cast(target + d * 3, -d)
        gaze = V((s * 0.52, -0.85, 0.0)).normalized()
        centre = hit - d * 0.115
        add("Eyes", "IvoryPolish", ellipsoid(centre, 0.235))
        q = gaze.to_track_quat("Z", "Y")
        add("Eyes", "EyeGold", ellipsoid(centre + gaze * 0.192, (0.182, 0.195, 0.048), q))
        add("Eyes", "Pupil", ellipsoid(centre + gaze * 0.228, (0.094, 0.128, 0.024), q))
        add("Eyes", "Glint", ellipsoid(centre + gaze * 0.248 + q @ V((0.048, 0.062, 0)), 0.028))
        ring(centre + gaze * 0.19, gaze, 0.19, 0.014, "Eyes", "Line")
        ring(centre + gaze * 0.13, gaze, 0.232, 0.048, "Head", "IvoryPolish", 10, 40)
        # upper lid and brow ridge
        lid = [centre + q @ V((0.255 * math.cos(a), 0.255 * math.sin(a) + 0.05, 0.165))
               for a in [math.radians(x) for x in range(15, 166, 15)]]
        add("Head", "IvoryPolish", tube(lid, [0.025, 0.062, 0.025], 10))
        # nostril
        p = surf.snap((s * 0.17, -3.56, 8.0))
        n = surf.normal(p)
        add("Head", "Line", ellipsoid(p + n * 0.004, (0.055, 0.08, 0.02), n.to_track_quat("Z", "Y")))
        ring(p + n * 0.01, n, 0.082, 0.026, "Head", "IvoryPolish", 8, 20)
        # regal closed smile: one long sweep with a moulded upper lip and a gold curl at the corner
        lip = [(0.0, -3.62, 7.69), (s * 0.2, -3.47, 7.69), (s * 0.34, -3.08, 7.72), (s * 0.5, -2.72, 7.80),
               (s * 0.63, -2.46, 7.93), (s * 0.69, -2.3, 8.10)]
        surf.line(lip, [0.013, 0.02, 0.016, 0.005], "Head", "Line", 0.008, 14, 8)
        surf.line([(x, y, z + 0.075) for x, y, z in lip[:-1]], [0.016, 0.032, 0.032, 0.006],
                  "Head", "IvoryPolish", -0.006, 14, 8)
        surf.line([(s * 0.65, -2.4, 7.97), (s * 0.71, -2.24, 8.03), (s * 0.72, -2.17, 8.15), (s * 0.71, -2.25, 8.22),
                   (s * 0.69, -2.31, 8.17)], [0.026, 0.019, 0.007], "Head", "Gold", 0.022, 10, 3)
        # raised facial scales
        for k, (y, z) in enumerate([(-2.04, 8.1), (-1.93, 7.95), (-1.95, 8.3), (-2.8, 8.08)]):
            p = surf.snap((s * 0.95, y, z))
            n = surf.normal(p)
            add("Head", "IvoryPolish", ellipsoid(p - n * 0.012, (0.072, 0.072, 0.022), n.to_track_quat("Z", "Y")))
        # ear frill
        hub = V((s * 0.42, -2.04, 8.22))
        edge = [(0.45, -2.12, 8.68), (1.02, -1.62, 9.04), (0.96, -1.66, 8.74), (1.3, -1.38, 8.52),
                (1.08, -1.58, 8.25), (1.22, -1.42, 7.97), (0.96, -1.66, 7.92), (0.88, -1.68, 7.6),
                (0.4, -2.1, 7.74)]
        edge = [V((s * (x if x < 0.5 else 0.5 + (x - 0.5) * 0.85), y, z)) for x, y, z in edge]
        verts = [hub] + edge
        add("Frill", "Ivory", (verts, [(0, i, i + 1) for i in range(1, len(edge))]), False, solidify=0.05,
            bevel=0.012)
        for i in (1, 3, 5, 7):
            add("Frill", "IvoryPolish", tube(spline([hub, hub.lerp(edge[i], 0.55) + V((s * 0.04, 0, 0.03)), edge[i]], 8),
                                             [0.085, 0.055, 0.006], 8))
        # cheek spikes
        for y, z, ln in ((-1.98, 7.9, 0.32), (-2.12, 7.78, 0.24)):
            p = surf.snap((s * 0.7, y, z))
            spike("Frill", p - surf.normal(p) * 0.05, (s * 0.55, 0.75, -0.25), ln, 0.085, gold=0)
    surf.line([(0, -3.55, 8.02), (0, -3.0, 8.3), (0, -2.75, 8.6), (0, -2.55, 8.85)], 0.008, "Head", "Line")


def gothic_outline(w, h_spring, h_apex, n=8):
    """Pointed arch window outline, bottom at v=0."""
    n = 2 if LOW else n
    pts = [(-w / 2, 0.0)]
    rise = h_apex - h_spring
    for i in range(n + 1):
        t = i / n
        pts.append((-w / 2 + w / 2 * (1 - math.cos(t * math.pi / 2)) ** 0.8, h_spring + rise * math.sin(t * math.pi / 2)))
    for u, v in reversed(pts[1:-1]):
        pts.append((-u, v))
    pts.append((w / 2, 0.0))
    return pts


def window(part, origin, normal, w, h, frame=0.022, mullion=True):
    """Recessed gothic window on a wall. origin = bottom centre on the wall surface."""
    n = V(normal).normalized()
    side = V((0, 0, 1)).cross(n).normalized()
    up = n.cross(side)
    place = lambda u, v, d: V(origin) + side * u + up * v + n * d
    outline = gothic_outline(w, h * 0.62, h, 5)
    add(part, "WindowGlass", prism(outline, place, -0.02, 0.008), False)
    add(part, "IvoryPolish", tube([place(u, v, 0.02) for u, v in outline], frame, 6, closed=True))
    if mullion and not LOW:
        add(part, "IvoryPolish", tube([place(0, 0, 0.018), place(0, h * 0.72, 0.018)], frame * 0.6, 5))
        add(part, "IvoryPolish", tube([place(-w / 2, h * 0.5, 0.018), place(-w / 4, h * 0.7, 0.018), place(0, h * 0.5, 0.018),
                                       place(w / 4, h * 0.7, 0.018), place(w / 2, h * 0.5, 0.018)], frame * 0.55, 5))


def pinnacle(part, base, h, r, gold=True):
    b = V(base)
    add(part, "Stone", lathe(b, (0, 0, 1), [(r, 0), (r, h * 0.35), (r * 1.35, h * 0.37), (r * 1.35, h * 0.43),
                                            (r * 0.8, h * 0.45), (r * 0.12, h * 0.92)], 6), False)
    add(part, "Gold" if gold else "Stone", ellipsoid(b + V((0, 0, h * 0.95)), r * 0.45, seg=10, rings=6))


def build_horns():
    for s in (1, -1):
        base = V((s * 0.36, -2.16, 8.66))
        axis = V((s * 0.24, 0.6, 1.0)).normalized()
        add("Horns", "IvoryPolish", lathe(base, axis, [
            (0.23, 0), (0.23, 0.12), (0.18, 0.15), (0.17, 0.6), (0.225, 0.63), (0.225, 0.72), (0.165, 0.75),
            (0.125, 1.15), (0.17, 1.18), (0.17, 1.25), (0.12, 1.27)], 8), False, bevel=0.012)
        add("Horns", "Gold", lathe(base, axis, [(0.13, 1.24), (0.155, 1.29), (0.12, 1.33), (0.11, 1.4),
                                                (0.05, 1.68), (0.004, 1.9)], 16))
        q = axis.to_track_quat("Z", "Y")
        for k in range(8):
            a = TAU * k / 8
            radial = q @ V((math.cos(a), math.sin(a), 0))
            side = axis.cross(radial)
            for h0, h1, rr, w in ((0.2, 0.55, 0.162, 0.072), (0.8, 1.08, 0.131, 0.05)):
                place = lambda u, v, d: base + axis * (h0 + v) + radial * (rr + d) + side * u
                outline = gothic_outline(w, (h1 - h0) * 0.65, h1 - h0, 4)
                add("Horns", "Stone", prism(outline, place, -0.015, 0.004), False)
                add("Horns", "IvoryPolish", tube([place(u, v, 0.012) for u, v in outline], 0.012, 5, closed=True))
        # short gothic spurs at the horn root
        for dx, dy, dz, ln in ((0.2, 0.1, 0.0, 0.42), (-0.14, 0.2, 0.0, 0.34)):
            spike("Horns", base + V((s * dx, dy, dz)), (s * dx * 1.2, 0.75, 0.7), ln, 0.09, gold=0.3)
    # central crest horn
    base = V((0, -2.5, 8.7))
    axis = V((0, 0.14, 1)).normalized()
    add("Horns", "IvoryPolish", lathe(base, axis, [(0.17, 0), (0.17, 0.14), (0.13, 0.18), (0.11, 0.55),
                                                   (0.15, 0.58), (0.14, 0.64), (0.07, 1.0)], 6, 0.0), False,
        bevel=0.01)
    add("Horns", "Gold", lathe(base, axis, [(0.08, 0.98), (0.095, 1.03), (0.07, 1.07), (0.004, 1.45)], 12))
    for h in (0.2, 0.34):
        for s in (1, -1):
            spike("Horns", base + axis * h + V((s * 0.1, 0, 0)), (s * 0.35, 0.1, 1), 0.34, 0.06, gold=0)


# ------------------------------------------------------------------ neck, body, legs, tail
NECK = [(0, -2.15, 8.05), (0, -1.9, 7.35), (0, -1.85, 6.45), (0, -1.74, 5.65), (0, -1.42, 4.8), (0, -0.95, 4.05)]
NECK_R = [0.42, 0.44, 0.5, 0.6, 0.76, 0.92]
TAIL = [(0, 1.7, 3.45), (0.04, 2.6, 2.74), (0.2, 3.55, 1.96), (0.38, 4.5, 1.3), (0.32, 5.35, 0.92), (0.16, 6.0, 0.82)]
TAIL_R = [0.82, 0.62, 0.45, 0.31, 0.2, 0.14]


class Path3:
    def __init__(self, ctrl, radii, per=16):
        self.p = spline(ctrl, per)
        self.radii = radii

    def at(self, t):
        x = max(0.0, min(0.9999, t)) * (len(self.p) - 1)
        i = int(x)
        return self.p[i].lerp(self.p[i + 1], x - i)

    def frame(self, t):
        tan = (self.at(t + 0.01) - self.at(t - 0.01)).normalized()
        side = V((1, 0, 0))
        side = (side - tan * side.dot(tan)).normalized()
        return tan, side, lerp_list(self.radii, t)


def scutes(part, path, t0, t1, count, under_sign, half_angle):
    """Overlapping segmented plates on the throat / underside."""
    step = (t1 - t0) / count
    for k in range(count):
        verts, faces = [], []
        na, nt = (6, 2) if LOW else (16, 6)
        for j in range(nt + 1):
            f = j / nt
            for i in range(na + 1):
                a = -1 + 2 * i / na
                t = t0 + step * (k + f * 1.12) + step * 0.28 * (1 - abs(a)) * f
                tan, side, r = path.frame(t)
                under = tan.cross(side).normalized()
                if (under_sign == "front" and under.y > 0) or (under_sign == "down" and under.z > 0):
                    under = -under
                ang = a * half_angle * (1 - 0.12 * f * abs(a))
                lift = 1.012 + 0.075 * f ** 1.6
                verts.append(path.at(t) + (under * math.cos(ang) + side * math.sin(ang)) * r * lift)
        for j in range(nt):
            for i in range(na):
                v = j * (na + 1) + i
                faces.append((v, v + 1, v + na + 2, v + na + 1))
        add(part, "IvoryPolish", (verts, faces), True, solidify=0.028)


def build_neck():
    path = Path3(NECK, NECK_R)
    n = 22 if LOW else 70
    add("Neck", "Ivory", tube([path.at(i / n) for i in range(n + 1)], [path.frame(i / n)[2] for i in range(n + 1)],
                              14 if LOW else 40, raw=True))
    scutes("NeckPlates", path, 0.085, 0.84, 15, "front", math.radians(56))
    for k in range(13):
        t = 0.05 + k * 0.062
        tan, side, r = path.frame(t)
        back = tan.cross(side).normalized()
        if back.y < 0:
            back = -back
        ln = 0.34 + 0.1 * math.sin(k / 12 * math.pi) - 0.008 * k
        spike("Spines", path.at(t) + back * r * 0.92, back + V((0, 0, 0.45)), ln, 0.11, (0, 0, 0.1), gold=0.3)
        for s in (1, -1):  # side neck creases
            pts = []
            for i in range(9):
                a = math.radians(62 + i * 11)
                front = -back
                tt = t + 0.014 * math.sin(i / 8 * math.pi)
                pts.append(path.at(tt) + (front * math.cos(a) + side * s * math.sin(a)) * path.frame(tt)[2] * 1.004)
            add("Neck", "Line", tube(pts, [0.003, 0.009, 0.003], 5))


def build_body():
    geos = [ellipsoid((0, -1.1, 3.55), (1.14, 1.12, 1.2)), ellipsoid((0, 1.4, 3.45), (1.12, 0.98, 1.04))]
    geos += chain([((0, -0.7, 3.65), 1.08), ((0, 0.4, 3.52), 0.96), ((0, 1.4, 3.48), 0.98)])
    geos += chain([((0, -0.95, 4.05), 0.93), ((0, -1.42, 4.8), 0.72)])
    geos += chain([((0, 1.6, 3.45), 0.86), ((0, 2.35, 2.95), 0.66)])
    for s in (1, -1):
        geos.append(ellipsoid((s * 0.62, -1.2, 3.9), (0.62, 0.75, 0.8)))   # shoulder muscle
        geos.append(ellipsoid((s * 0.6, -0.35, 4.4), (0.5, 0.6, 0.45)))    # wing root
    body = sculpt("Body", "Ivory", geos, 0.05, 14000, 8)
    surf = Surface(body)
    for s in (1, -1):
        for ctrl in ([(1.2, -1.75, 4.5), (1.45, -0.9, 4.2), (1.3, -0.2, 3.9), (1.1, 0.2, 3.0)],
                     [(0.8, 0.3, 4.6), (1.1, 0.75, 4.0), (1.15, 0.8, 3.1), (0.9, 0.5, 2.5)],
                     [(1.0, -0.5, 2.6), (1.0, 0.1, 2.5), (0.9, 0.7, 2.55)]):
            surf.line([(s * x, y, z) for x, y, z in ctrl], 0.011, "Body", "Line")
    for k, y in enumerate((0.95, 1.3, 1.65, 1.98)):
        p, n = surf.cast((0, y, 9), (0, 0, -1))
        spike("Spines", p - V((0, 0, 0.08)), (0, 0.55, 1), 0.5 - 0.03 * k, 0.14, (0, 0.1, 0), gold=0.4)


def toes(paw, s, part):
    geos = [ellipsoid(paw, (0.47, 0.52, 0.31))]
    tips = []
    for i in (-1.5, -0.5, 0.5, 1.5):
        base = V((paw[0] + i * 0.23, paw[1] - 0.1, 0.3))
        mid = V((paw[0] + i * 0.31, paw[1] - 0.42 + 0.04 * abs(i), 0.27))
        tip = V((paw[0] + i * 0.35, paw[1] - 0.66 + 0.09 * abs(i), 0.17))
        geos += chain([(base, 0.19), (mid, 0.165), (tip, 0.12)], 14)
        tips.append((tip, i))
    for tip, i in tips:
        pts = spline([tip + V((0, -0.02, 0.02)), tip + V((i * 0.01, -0.2, 0.01)), tip + V((i * 0.02, -0.34, -0.14))], 8)
        add(part + "Claws", "IvoryPolish", tube(pts, [0.1, 0.062, 0.004], 12))
        ring(tip + V((0, -0.04, 0.015)), (0, -1, -0.05), 0.104, 0.018, part + "Claws", "Stone", 6, 20)
    return geos, tips


def build_legs():
    for s, tag in ((1, "L"), (-1, "R")):
        # front
        paw = (s * 1.22, -1.32, 0.32)
        geos = [ellipsoid((s * 1.08, -0.98, 3.38), (0.6, 0.76, 1.0), Quaternion((1, 0, 0), math.radians(18)))]
        geos += chain([((s * 1.12, -0.92, 3.25), 0.62), ((s * 1.22, -0.55, 2.38), 0.46), ((s * 1.22, -0.82, 1.6), 0.39),
                       ((s * 1.23, -1.02, 0.95), 0.31), ((s * 1.23, -1.15, 0.52), 0.35)])
        geos.append(ellipsoid((s * 1.2, -0.42, 2.36), (0.24, 0.3, 0.27)))
        geos.append(ellipsoid((s * 1.22, -0.95, 1.72), (0.3, 0.34, 0.5), Quaternion((1, 0, 0), math.radians(-12))))
        g, _ = toes(paw, s, "PawF" + tag)
        leg = sculpt("LegF" + tag, "Ivory", geos + g, 0.032, 11000, 5)
        leg_detail(leg, s, "LegF" + tag, paw, front=True)
        # rear
        paw = (s * 1.45, 1.22, 0.32)
        geos = [ellipsoid((s * 1.1, 1.28, 3.0), (0.62, 0.9, 1.1), Quaternion((1, 0, 0), math.radians(-20)))]
        geos += chain([((s * 1.14, 1.32, 3.25), 0.66), ((s * 1.34, 0.95, 2.25), 0.5), ((s * 1.42, 1.82, 1.45), 0.34),
                       ((s * 1.45, 1.55, 0.68), 0.3), ((s * 1.45, 1.36, 0.45), 0.34)])
        geos.append(ellipsoid((s * 1.42, 1.9, 1.46), (0.28, 0.3, 0.33)))
        g, _ = toes(paw, s, "PawR" + tag)
        leg = sculpt("LegR" + tag, "Ivory", geos + g, 0.032, 11000, 5)
        leg_detail(leg, s, "LegR" + tag, paw, front=False)


def leg_detail(leg, s, part, paw, front):
    surf = Surface(leg)
    px, py = paw[0], paw[1]
    # knuckle and ankle wrinkles
    for i in (-1.5, -0.5, 0.5, 1.5):
        for dy, z in ((-0.36, 0.5), (-0.5, 0.45)):
            x = px + i * 0.31
            surf.line([(x - 0.12, py + dy, z - 0.12), (x, py + dy - 0.03, z), (x + 0.12, py + dy, z - 0.12)],
                      0.008, part, "Line")
    for k, z in enumerate((0.62, 0.76)):
        y = -1.45 if front else 1.05
        surf.line([(px - 0.3, y + 0.1, z), (px, y - 0.05, z - 0.04 + 0.02 * k), (px + 0.3, y + 0.1, z)],
                  0.007, part, "Line")
    # outer-leg creases and raised scales
    x = s * 2.2
    if front:
        lines = [[(x, -1.45, 3.7), (x, -0.95, 3.0), (x, -0.55, 2.75)], [(x, -0.75, 2.2), (x, -0.45, 2.05), (x, -0.3, 2.3)]]
        spots = [(-1.15, 3.55), (-0.92, 3.68), (-0.75, 3.42), (-1.0, 3.3), (-0.62, 3.14), (-0.86, 3.04)]
        elbow = (s * 1.2, -0.2, 2.4)
    else:
        lines = [[(x, 0.75, 3.4), (x, 0.95, 2.65), (x, 1.45, 2.3), (x, 1.9, 2.5)], [(x, 1.5, 1.6), (x, 1.85, 1.3), (x, 2.0, 1.7)]]
        spots = [(1.25, 3.4), (1.5, 3.28), (1.35, 3.1), (1.6, 3.0), (1.18, 3.0), (1.45, 2.82)]
        elbow = (s * 1.42, 2.22, 1.55)
    for ctrl in lines:
        surf.line(ctrl, 0.01, part, "Line")
    for y, z in spots:
        surf.line([(x, y - 0.11, z + 0.03), (x, y - 0.06, z - 0.07), (x, y, z - 0.1), (x, y + 0.06, z - 0.07),
                   (x, y + 0.11, z + 0.03)], 0.01, part, "Line", 0.002, 5)
    p = surf.snap(elbow)
    for k in range(2):
        spike(part, p + V((0, -0.05, -0.16 * k)), (0, 0.9, 0.35 - 0.3 * k), 0.3 - 0.07 * k, 0.085, gold=0)


def build_tail():
    path = Path3(TAIL, TAIL_R)
    n = 26 if LOW else 80
    add("Tail", "Ivory", tube([path.at(i / n) for i in range(n + 1)], [path.frame(i / n)[2] for i in range(n + 1)],
                              12 if LOW else 40, raw=True))
    scutes("TailPlates", path, 0.02, 0.88, 17, "down", math.radians(54))
    for k in range(12):
        t = 0.06 + k * 0.067
        tan, side, r = path.frame(t)
        up = tan.cross(side).normalized()
        if up.z < 0:
            up = -up
        spike("Spines", path.at(t) + up * r * 0.9, up + tan * 0.55, 0.42 - 0.022 * k, 0.12 - 0.006 * k, gold=0.45)
    # gold collar and spear
    end = path.at(1.0)
    tan = (path.at(1.0) - path.at(0.93)).normalized()
    side = V((1, 0, 0))
    side = (side - tan * side.dot(tan)).normalized()
    up = tan.cross(side).normalized()
    ring(end - tan * 0.42, tan, 0.19, 0.04, "TailTip", "Gold")
    ring(end - tan * 0.05, tan, 0.175, 0.055, "TailTip", "Gold")
    ring(end + tan * 0.08, tan, 0.13, 0.04, "TailTip", "Gold")
    for k in range(4):
        a = TAU * k / 4 + math.pi / 4
        radial = side * math.cos(a) + up * math.sin(a)
        sw = tan.cross(radial)
        pts = [end - tan * 0.46 + radial * 0.19]
        for i in range(1, 17):
            f = i / 16
            pts.append(end - tan * 0.46 + tan * 0.46 * f + radial * (0.2 + 0.13 * math.sin(f * math.pi))
                       + sw * 0.11 * math.sin(f * TAU))
        add("TailTip", "Gold", tube(pts, 0.032, 8))
        add("TailTip", "Gold", ellipsoid(end - tan * 0.5 + radial * 0.19, 0.06))
    add("TailTip", "Gold", lathe(end, tan, [(0.1, 0.0), (0.12, 0.14), (0.34, 0.34), (0.004, 1.06)], 4, 0.0), False,
        bevel=0.018)


# ------------------------------------------------------------------ wings
def resample(pts, n):
    d = [0.0]
    for a, b in zip(pts, pts[1:]):
        d.append(d[-1] + (b - a).length)
    out, j = [], 0
    for i in range(n + 1):
        want = d[-1] * i / n
        while j < len(pts) - 2 and d[j + 1] < want:
            j += 1
        out.append(pts[j].lerp(pts[j + 1], (want - d[j]) / max(1e-9, d[j + 1] - d[j])))
    return out


WING_SPREAD, WING_SWEEP = 1.5, 0.85


def build_wings():
    for s, tag in ((1, "L"), (-1, "R")):
        mv = lambda p: V((s * p[0], p[1], p[2]))

        def spread(p):
            x, y, z = p
            return mv((0.92 + (x - 0.92) * WING_SPREAD, -0.45 + (y + 0.45) * WING_SWEEP, z))

        bone, mem = "WingBones" + tag, "Membrane" + tag
        shoulder, elbow, wrist = mv((0.92, -0.45, 4.55)), spread((1.78, 0.92, 5.5)), spread((2.22, 1.4, 8.3))
        inner = mv((0.72, 0.55, 4.25))
        fingers = [
            [(2.22, 1.4, 8.3), (3.55, 2.4, 7.92), (4.45, 3.6, 6.45), (4.78, 4.45, 4.5), (4.62, 4.75, 2.85), (4.35, 4.7, 2.3)],
            [(2.22, 1.4, 8.3), (3.05, 2.25, 6.6), (3.45, 3.0, 4.85), (3.48, 3.35, 3.65), (3.35, 3.34, 3.18)],
            [(2.22, 1.4, 8.3), (2.4, 1.82, 6.5), (2.36, 2.2, 4.95), (2.28, 2.28, 3.95), (2.2, 2.24, 3.55)],
        ]
        paths = [spline([spread(p) for p in f], 12) for f in fingers]
        arm = [wrist, wrist.lerp(elbow, 0.5) + mv((0.06, 0.05, 0)), elbow, elbow.lerp(inner, 0.55) + V((0, 0.1, -0.25)), inner]
        lines = [resample(p, 40) for p in paths] + [resample(spline(arm, 10), 40)]

        def sample(line, t):
            x = max(0.0, min(1.0, t)) * (len(line) - 1)
            i = min(int(x), len(line) - 2)
            return line[i].lerp(line[i + 1], x - i)

        for k in range(3):
            a, b = lines[k], lines[k + 1]
            depth = 0.17 if k < 2 else 0.12

            def surface(t, u, a=a, b=b, depth=depth):
                tm = 1 - depth * math.sin(math.pi * u) ** 0.8
                pa, pb = sample(a, t * tm), sample(b, t * tm)
                p = pa.lerp(pb, u)
                across = (pb - pa)
                nor = across.cross(sample(a, min(1, t * tm + 0.05)) - sample(a, max(0, t * tm - 0.05)))
                if nor.length > 1e-6:
                    p = p + nor.normalized() * s * 0.16 * math.sin(math.pi * u) * t * min(1, across.length)
                return p

            def normal(t, u, surface=surface):
                e = 0.02
                du = surface(t, min(1, u + e)) - surface(t, max(0, u - e))
                dt = surface(min(1, t + e), u) - surface(max(0, t - e), u)
                return du.cross(dt).normalized()

            nu, nt = (8, 12) if LOW else (24, 34)
            verts = [surface(j / nt, i / nu) for j in range(nt + 1) for i in range(nu + 1)]
            faces = []
            for j in range(nt):
                for i in range(nu):
                    v = j * (nu + 1) + i
                    faces.append((v, v + 1, v + nu + 2, v + nu + 1))
            add(mem, "Membrane", (verts, faces), solidify=0.035)
            # hem, veins and seams on both faces
            add(mem, "Vein", tube([surface(1.0, i / 24) for i in range(25)], 0.028, 6))
            for face in (1, -1):
                lay = lambda t, u: surface(t, u) + normal(t, u) * face * 0.03
                for u0, u1, t1 in ((0.5, 0.5, 0.97), (0.3, 0.18, 0.86), (0.7, 0.84, 0.9)):
                    pts = [lay(0.3 + (t1 - 0.3) * i / 14, u0 + (u1 - u0) * (i / 14) ** 1.4) for i in range(15)]
                    add(mem, "Vein", tube(pts, [0.02, 0.012, 0.003], 5))
                for u0, t0, du in ((0.5, 0.66, 0.2), (0.45, 0.75, -0.18), (0.62, 0.55, 0.16)):
                    pts = [lay(t0 + 0.17 * i / 8, u0 + du * (i / 8) ** 0.8) for i in range(9)]
                    add(mem, "Vein", tube(pts, [0.011, 0.002], 5))
            # gothic arch support spanning the panel
            t0, h = (0.5, 0.17) if k < 2 else (0.56, 0.15)

            def arch(u, t_base, height):
                m = min(u, 1 - u)
                y = math.sqrt(max(0.0, 0.5625 - (m - 0.75) ** 2)) / 0.7071
                return max(0.02, t_base - height * y)

            for face in (1, -1):
                lay = lambda t, u: surface(t, u) + normal(t, u) * face * 0.045
                us = [0.015 + 0.97 * i / 40 for i in range(41)]
                add(bone, "IvoryPolish", tube([lay(arch(u, t0, h), u) for u in us], 0.046, 8))
                cusp = [lay(arch(u, t0, h) + 0.045 + 0.035 * abs(math.sin(u * math.pi * 4)), u) for u in us]
                if not LOW:
                    add(bone, "IvoryPolish", tube(cusp, 0.022, 6))
                add(bone, "Gold", tube([lay(arch(u, t0, h) - 0.02, u) for u in us], 0.014, 6))
                add(bone, "Gold", ellipsoid(lay(arch(0.5, t0, h) - 0.045, 0.5), 0.05))

        # arm bones
        add(bone, "Ivory", tube(spline([shoulder, shoulder.lerp(elbow, 0.5) + mv((0.05, 0, 0.1)), elbow], 10),
                                [0.27, 0.18, 0.19], 16))
        add(bone, "Ivory", tube(spline([elbow, elbow.lerp(wrist, 0.5) + mv((0.08, 0.05, 0)), wrist], 10),
                                [0.2, 0.15, 0.19], 16))
        add(bone, "Ivory", ellipsoid(shoulder, (0.34, 0.4, 0.36)))
        add(bone, "IvoryPolish", ellipsoid(elbow, 0.24))
        add(bone, "IvoryPolish", ellipsoid(wrist, (0.24, 0.24, 0.28)))
        for c, axis, r in ((shoulder.lerp(elbow, 0.82), elbow - shoulder, 0.2), (elbow.lerp(wrist, 0.14), wrist - elbow, 0.19),
                           (elbow.lerp(wrist, 0.86), wrist - elbow, 0.18)):
            ring(c, axis, r, 0.045, bone, "IvoryPolish")
        # fingers
        for k, line in enumerate(lines[:3]):
            add(bone, "IvoryPolish", tube(line, [0.15, 0.105, 0.085, 0.065] if k == 0 else [0.13, 0.085, 0.07, 0.055], 12))
            for t in ((0.5 if k < 2 else 0.56), 0.93):
                p = sample(line, t)
                tan = sample(line, t + 0.02) - sample(line, t - 0.02)
                rr = 0.11 if t < 0.9 else 0.085
                ring(p, tan, rr, 0.035, bone, "IvoryPolish", 8, 24)
                if not LOW:
                    ring(p + tan.normalized() * 0.09, tan, rr * 0.86, 0.022, bone, "Stone", 6, 24)
            tip = line[-1]
            d = (tip - sample(line, 0.93)).normalized()
            claw = spline([tip - d * 0.05, tip + d * 0.26, tip + d * 0.46 + V((0, -0.14, -0.04))], 8)
            add(bone, "Gold", tube(claw, [0.09, 0.06, 0.004], 10))
        # thumb claw above the wrist
        claw = spline([wrist + V((0, 0, 0.14)), wrist + mv((0.0, -0.04, 0.55)), wrist + mv((0.02, -0.26, 0.92)),
                       wrist + mv((0.03, -0.48, 1.02))], 8)
        add(bone, "Gold", tube(claw, [0.15, 0.11, 0.055, 0.004], 14))
        ring(wrist + V((0, 0, 0.24)), (0, -0.05, 1), 0.15, 0.04, bone, "IvoryPolish")
        spike(bone, wrist + mv((0.05, 0.12, 0.1)), mv((0.2, 0.55, 0.8)), 0.55, 0.11, gold=0.35)


# ------------------------------------------------------------------ cathedral
def cornice(part, c, z, r, sides, thick=0.07, phase=None):
    add(part, "IvoryPolish", lathe((c[0], c[1], z), (0, 0, 1),
                                   [(r * 0.94, 0), (r * 1.05, thick * 0.35), (r * 1.08, thick * 0.7), (r * 0.98, thick)],
                                   sides, phase), False, bevel=0.008)


def tower(part, x, y, half, z0, levels, spire_top, roof="Stone"):
    r = half * math.sqrt(2)
    add(part, "Stone", lathe((x, y, z0), (0, 0, 1), [(r, 0), (r, levels[-1] - z0)], 4), False, bevel=0.012)
    for z in levels:
        cornice(part, (x, y), z - 0.02, r, 4, 0.1)
    for za, zb in zip(levels, levels[1:]):
        for nx, ny in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            h = (zb - za) * 0.68
            window(part, (x + nx * half, y + ny * half, za + (zb - za) * 0.17), (nx, ny, 0), half * 0.9, h,
                   0.02, half > 0.2)
    top = levels[-1]
    for sx in (1, -1):
        for sy in (1, -1):
            cx, cy = x + sx * half, y + sy * half
            add(part, "IvoryPolish", tube([(cx, cy, z0), (cx, cy, top)], half * 0.14, 6))
            pinnacle(part, (cx, cy, top), half * 2.4, half * 0.2)
    for nx, ny in ((1, 0), (-1, 0), (0, 1), (0, -1)):   # gables over each face
        side = V((-ny, nx, 0))
        place = lambda u, v, d: V((x + nx * (half + d), y + ny * (half + d), top + 0.07 + v)) + side * u
        tri = [(-half * 0.82, 0), (half * 0.82, 0), (0, half * 1.7)]
        add(part, "Stone", prism(tri, place, -0.05, 0.02), False, bevel=0.008)
        add(part, "IvoryPolish", tube([place(u, v, 0.035) for u, v in tri], 0.02, 5, closed=True))
        add(part, "WindowGlass", ellipsoid(place(0, half * 0.55, 0.024), half * 0.17))
    sz = top + 0.1
    h = spire_top - sz
    add(part, roof, lathe((x, y, sz), (0, 0, 1), [(half * 0.92, 0), (half * 0.62, h * 0.3), (half * 0.12, h * 0.97)], 8), False)
    q = [math.pi / 8 + TAU * k / 8 for k in range(8)]
    for a in () if LOW else q:
        add(part, "IvoryPolish", tube([(x + half * 0.92 * math.cos(a), y + half * 0.92 * math.sin(a), sz),
                                       (x + half * 0.62 * math.cos(a), y + half * 0.62 * math.sin(a), sz + h * 0.3),
                                       (x + half * 0.12 * math.cos(a), y + half * 0.12 * math.sin(a), sz + h * 0.97)],
                                      0.014, 5))
    for f in () if LOW else (0.14, 0.3, 0.46, 0.62, 0.78):
        rr = half * (0.92 - f) if f < 0.3 else half * (0.62 - (f - 0.3) * 0.75)
        add(part, "IvoryPolish", lathe((x, y, sz + h * f), (0, 0, 1), [(rr * 1.02, 0), (rr * 1.07, 0.018), (rr * 0.98, 0.036)], 8),
            False)
    add(part, "Gold", lathe((x, y, spire_top - 0.05), (0, 0, 1), [(half * 0.2, 0), (half * 0.3, 0.07), (half * 0.12, 0.14),
                                                                (half * 0.24, 0.2), (0.01, 0.27), (0.012, 0.5),
                                                                (0.002, 0.56)], 12))


def build_cathedral():
    part = "Cathedral"
    c = (0.0, -0.02)
    at = lambda r, a, z: V((c[0] + r * math.cos(a), c[1] + r * math.sin(a), z))
    # saddle plinth on the back
    add(part, "Stone", lathe((0, 0, 4.2), (0, 0, 1), [(0.9, 0), (1.06, 0.45), (1.06, 0.68), (0.98, 0.72)], 8), False,
        bevel=0.02)
    add(part, "Stone", box((0, 0.75, 4.55), (2.0, 0.85, 0.75)), False, bevel=0.05)
    cornice(part, c, 4.86, 1.04, 8, 0.11)
    # drum
    R = 0.92
    face = R * math.cos(math.pi / 8)
    add(part, "Stone", lathe((c[0], c[1], 4.9), (0, 0, 1), [(R, 0), (R, 1.12)], 8), False, bevel=0.012)
    for z in (4.95, 5.88):
        cornice(part, c, z, R, 8, 0.09)
    cornice(part, c, 6.0, R * 1.02, 8, 0.1)
    for k in range(8):
        a = TAU * k / 8
        n = V((math.cos(a), math.sin(a), 0))
        window(part, at(face, a, 5.1), n, 0.36, 0.7, 0.028)
        side = V((-n.y, n.x, 0))
        gable = [at(face + 0.035, a, 5.55) + side * 0.25, at(face + 0.035, a, 5.93), at(face + 0.035, a, 5.55) - side * 0.25]
        add(part, "IvoryPolish", tube(gable, 0.022, 6))
        add(part, "WindowGlass", ellipsoid(at(face + 0.005, a, 5.83), 0.035))
        va = a + math.pi / 8
        add(part, "IvoryPolish", tube([at(R, va, 4.9), at(R, va, 6.02)], 0.052, 8))
        pinnacle(part, at(R * 1.03, va, 6.06), 0.52, 0.055)
        for j in () if LOW else (-1, 0, 1):      # balustrade
            base = at(face + 0.02, a, 6.1) + side * j * 0.21
            pts = [base + side * u + V((0, 0, v)) for u, v in gothic_outline(0.14, 0.1, 0.2, 4)]
            add(part, "IvoryPolish", tube(pts, 0.017, 5))
        add(part, "IvoryPolish", tube([at(R, a - math.pi / 8, 6.31), at(R, va, 6.31)], 0.028, 6))
    # dome: eight ribbed terracotta segments with tile courses
    prof = [(0.84, 6.12), (0.86, 6.36), (0.82, 6.62), (0.71, 6.88), (0.54, 7.1), (0.36, 7.24), (0.24, 7.32)]
    add(part, "Terracotta", lathe((c[0], c[1], 0), (0, 0, 1), prof, 8), False, bevel=0.01)
    for k in range(8):
        va = math.pi / 8 + TAU * k / 8
        rib = spline([at(r + 0.012, va, z) for r, z in prof], 6)
        add(part, "IvoryPolish", tube(rib, [0.055, 0.045, 0.034], 8))

    def dome_r(z):
        for (r0, z0), (r1, z1) in zip(prof, prof[1:]):
            if z0 <= z <= z1:
                return r0 + (r1 - r0) * (z - z0) / (z1 - z0)
        return prof[-1][0]

    rows = [] if LOW else [6.24, 6.37, 6.5, 6.63, 6.75, 6.87, 6.98, 7.08, 7.17]
    for i, z in enumerate(rows):
        add(part, "TerraDark", tube([at(dome_r(z) + 0.004, math.pi / 8 + TAU * k / 8, z) for k in range(8)], 0.01, 4,
                                    closed=True))
        nxt = rows[i + 1] if i + 1 < len(rows) else 7.25
        for k in range(8):
            a0, a1 = math.pi / 8 + TAU * k / 8, math.pi / 8 + TAU * (k + 1) / 8
            for j in range(1, 4):
                f = (j + (0.5 if i % 2 else 0.0)) / 4.3
                p0 = at(dome_r(z) + 0.004, a0, z).lerp(at(dome_r(z) + 0.004, a1, z), f)
                p1 = at(dome_r(nxt) + 0.004, a0, nxt).lerp(at(dome_r(nxt) + 0.004, a1, nxt), f)
                add(part, "TerraDark", tube([p0, p1], 0.008, 4))
    # lantern
    cornice(part, c, 7.29, 0.33, 8, 0.09)
    add(part, "Stone", lathe((c[0], c[1], 7.36), (0, 0, 1), [(0.2, 0), (0.2, 0.36)], 8), False)
    for k in range(8):
        a = TAU * k / 8
        window(part, at(0.2 * math.cos(math.pi / 8), a, 7.4), (math.cos(a), math.sin(a), 0), 0.09, 0.27, 0.014, False)
        add(part, "IvoryPolish", tube([at(0.25, a + math.pi / 8, 7.36), at(0.25, a + math.pi / 8, 7.72)], 0.024, 6))
    cornice(part, c, 7.7, 0.29, 8, 0.08)
    add(part, "Terracotta", lathe((c[0], c[1], 7.77), (0, 0, 1), [(0.28, 0), (0.17, 0.2), (0.03, 0.5)], 8), False)
    for k in range(8):
        va = math.pi / 8 + TAU * k / 8
        add(part, "IvoryPolish", tube([at(0.285, va, 7.78), at(0.175, va, 7.97), at(0.035, va, 8.27)], 0.013, 5))
    add(part, "Gold", lathe((c[0], c[1], 8.24), (0, 0, 1), [(0.04, 0), (0.085, 0.08), (0.03, 0.15), (0.015, 0.2),
                                                           (0.012, 0.42), (0.002, 0.5)], 12))
    # bell towers, rear spire, front turrets
    for s in (1, -1):
        tower("Towers", s * 1.08, 0.5, 0.23, 4.45, [5.5, 6.55, 7.55], 9.3)
        tower("Towers", s * 0.76, -0.74, 0.14, 4.45, [5.1, 5.72], 6.75)
        tower("Towers", s * 0.66, 1.08, 0.11, 4.5, [5.05, 5.5], 6.25)
    tower("Towers", 0.0, -0.98, 0.15, 4.7, [5.9, 7.0, 7.9], 9.3, "SlateRoof")
    # nave walls with lancets on the flanks and rear
    for s in (1, -1):
        add(part, "Stone", box((s * 0.82, -0.05, 5.02), (0.3, 0.9, 0.6)), False, bevel=0.015)
        add(part, "Terracotta", prism([(-0.19, 0), (0.19, 0), (0, 0.24)],
                                      lambda u, v, d: V((s * 0.82 + u, d, 5.32 + v)), -0.5, 0.4), False, bevel=0.008)
        for y in (-0.33, -0.05, 0.23):
            window(part, (s * 0.97, y, 4.82), (s, 0, 0), 0.15, 0.42, 0.016, False)
    for x in (-0.62, -0.36, 0.36, 0.62):
        window(part, (x, 1.175, 4.42), (0, 1, 0), 0.16, 0.48, 0.016, False)


# ------------------------------------------------------------------ chest ornament
CHEST_C = V((0, -2.4, 3.95))
CHEST_Q = Quaternion((1, 0, 0), math.radians(-8))


def cp(u, v, d=0.0):
    return CHEST_C + CHEST_Q @ V((u, -d, v))


def circle(r, n=40):
    n = min(n, 16) if LOW else n
    return [(r * math.cos(TAU * i / n), r * math.sin(TAU * i / n)) for i in range(n)]


def build_chest():
    part = "ChestFrame"
    right = [(0.0, 1.72), (0.16, 1.45), (0.44, 1.2), (0.82, 0.96), (1.1, 0.55), (1.17, 0.0), (1.08, -0.5),
             (0.8, -0.93), (0.4, -1.24), (0.0, -1.55)]
    shield = right + [(-u, v) for u, v in right[-2:0:-1]]
    add(part, "Stone", prism(shield, cp, -0.42, 0.0), False, bevel=0.07)
    add(part, "Stone", prism([(u * 0.8, v * 0.8) for u, v in shield], cp, -0.82, -0.36), False, bevel=0.14)
    rim = [cp(u, v, 0.03) for u, v in shield]
    add(part, "IvoryPolish", tube(rim + rim[:1], 0.075, 10))
    add(part, "IvoryPolish", tube([cp(u * 0.87, v * 0.87, 0.03) for u, v in shield] + [cp(0, 1.72 * 0.87, 0.03)], 0.03, 8))
    add(part, "IvoryPolish", tube([cp(u, v, 0.09) for u, v in circle(0.95, 56)], 0.085, 12, closed=True))
    add(part, "IvoryPolish", tube([cp(u, v, 0.14) for u, v in circle(0.875, 56)], 0.032, 8, closed=True))
    for s in (1, -1):
        yoke = spline([cp(s * 0.98, -0.55, -0.12), V((s * 1.16, -1.82, 3.35)), V((s * 1.1, -1.45, 3.05))], 8)
        add(part, "IvoryPolish", tube(yoke, [0.11, 0.08, 0.03], 10))
        add(part, "Stone", ellipsoid(cp(s * 0.86, 0.05, -0.36), (0.34, 0.5, 0.95), CHEST_Q))
    # glass
    add("ChestGlass", "WindowGlass", prism(circle(0.88, 56), cp, -0.02, 0.03), False)
    n = 16
    for k in range(n):
        a = TAU * k / n
        ca, sa = math.cos(a), math.sin(a)
        rot = lambda r, w: (r * ca - w * sa, r * sa + w * ca)
        petal = [rot(0.19, -0.022), rot(0.42, -0.082), rot(0.56, -0.098), rot(0.66, -0.066), rot(0.73, 0.0),
                 rot(0.66, 0.066), rot(0.56, 0.098), rot(0.42, 0.082), rot(0.19, 0.022)]
        add("ChestGlass", "GlassViolet" if k % 2 else "GlassBlue", prism(petal, cp, 0.02, 0.055), False)
        add("ChestTracery", "Gold", tube([cp(u, v, 0.068) for u, v in petal], 0.017, 6, closed=True))
        add("ChestTracery", "Gold", tube([cp(*rot(0.19, 0), 0.07), cp(*rot(0.5, 0), 0.07)], 0.01, 5))
        b = a + math.pi / n
        cb, sb = math.cos(b), math.sin(b)
        rotb = lambda r, w: (r * cb - w * sb, r * sb + w * cb)
        outer = [rotb(0.66, -0.092), rotb(0.77, -0.082), rotb(0.84, 0.0), rotb(0.77, 0.082), rotb(0.66, 0.092),
                 rotb(0.71, 0.0)]
        add("ChestGlass", "GlassBlue" if k % 2 else "GlassViolet", prism(outer, cp, 0.02, 0.05), False)
        add("ChestTracery", "Gold", tube([cp(u, v, 0.064) for u, v in outer], 0.013, 6, closed=True))
        add("ChestTracery", "Gold", ellipsoid(cp(*rotb(0.865, 0), 0.07), 0.022, seg=8, rings=6))
    for r, t in ((0.19, 0.032), (0.12, 0.022), (0.855, 0.024)):
        add("ChestTracery", "Gold", tube([cp(u, v, 0.078) for u, v in circle(r, 48)], t, 8, closed=True))
    add("ChestGlass", "GlassBlue", ellipsoid(cp(0, 0, 0.07), (0.095, 0.06, 0.095), CHEST_Q))
    for k in range(12):
        a = TAU * k / 12
        add("ChestTracery", "Gold", ellipsoid(cp(0.155 * math.cos(a), 0.155 * math.sin(a), 0.07), 0.019, seg=8, rings=6))
    # medallions, scrolls, turrets
    for v in (1.24, -1.19):
        add(part, "IvoryPolish", prism([(u, v + w) for u, w in circle(0.14, 24)], cp, 0.0, 0.08), False, bevel=0.012)
        add(part, "Stone", tube([cp(u, v + w, 0.085) for u, w in circle(0.08, 24)], 0.014, 6, closed=True))
        for k in range(4):
            a = TAU * k / 4 + math.pi / 4
            add(part, "Stone", tube([cp(0, v, 0.085), cp(0.07 * math.cos(a), v + 0.07 * math.sin(a), 0.085)], 0.011, 5))
    for s in (1, -1):
        for v0, flip in ((0.1, 1), (-0.22, -1)):
            pts = []
            for i in range(40):
                f = i / 39
                ang = f * TAU * 1.5
                rr = 0.15 * (1 - 0.8 * f)
                pts.append(cp(s * (1.14 + 0.02 + rr * math.cos(ang)), v0 + flip * rr * math.sin(ang), 0.1))
            add(part, "IvoryPolish", tube(pts, [0.062, 0.022], 8))
        x = s * 1.08
        add(part, "Stone", box(cp(x, 0.52, -0.05), (0.25, 0.22, 0.86), CHEST_Q), False, bevel=0.015)
        for v in (0.14, 0.52, 0.95):
            add(part, "IvoryPolish", box(cp(x, v, -0.05), (0.32, 0.29, 0.07), CHEST_Q), False, bevel=0.012)
        for v in (0.2, 0.6):
            nrm = CHEST_Q @ V((0, -1, 0))
            window(part, cp(x, v, 0.06), nrm, 0.11, 0.27, 0.014, False)
        add(part, "Stone", lathe(cp(x, 0.98, -0.05), CHEST_Q @ V((0, 0, 1)), [(0.15, 0), (0.02, 0.62)], 4), False)
        for du in (-0.11, 0.11):
            add(part, "Stone", lathe(cp(x + du, 0.98, 0.04), CHEST_Q @ V((0, 0, 1)), [(0.04, 0), (0.004, 0.27)], 6), False)
        add(part, "Gold", lathe(cp(x, 1.56, -0.05), CHEST_Q @ V((0, 0, 1)), [(0.02, 0), (0.065, 0.07), (0.02, 0.13),
                                                                            (0.002, 0.24)], 12))
        # harness straps back to the wing root
        strap = spline([cp(s * 0.8, 0.93, -0.2), V((s * 1.0, -1.85, 4.9)), V((s * 1.14, -1.2, 4.78)),
                        V((s * 1.12, -0.6, 4.62))], 10)
        add(part, "Stone", tube(strap, 0.085, 10))
        add(part, "Gold", tube([p + V((s * 0.075, 0, 0.055)) for p in strap], 0.016, 6))


build_head()
build_horns()
build_neck()
build_body()
build_legs()
build_tail()
build_wings()
build_cathedral()
build_chest()

GAME_GROUP = {"Neck": "Body", "NeckPlates": "Body", "Spines": "Body", "Eyes": "Head", "Frill": "Head", "Horns": "Head",
              "TailPlates": "Tail", "TailTip": "Tail", "Towers": "Cathedral", "ChestFrame": "Chest",
              "ChestGlass": "Chest", "ChestTracery": "Chest", "WingBonesL": "WingL", "MembraneL": "WingL",
              "WingBonesR": "WingR", "MembraneR": "WingR", "PawFLClaws": "LegFL", "PawFRClaws": "LegFR",
              "PawRLClaws": "LegRL", "PawRRClaws": "LegRR"}
if LOW:
    PARTS = [(ob, GAME_GROUP.get(part, part), "Ivory" if mat == "IvoryPolish" else mat) for ob, part, mat in PARTS]
    for name, mat in M.items():   # flat colours export cleanly
        nt = mat.node_tree
        bsdf = next(n for n in nt.nodes if n.type == "BSDF_PRINCIPLED")
        for link in list(nt.links):
            if link.to_node == bsdf:
                nt.links.remove(link)
        bsdf.inputs["Base Color"].default_value = srgb(HEX[name])

# ------------------------------------------------------------------ merge into one mesh per part and material
dg = bpy.context.evaluated_depsgraph_get()
buckets = {}
for ob, part, mat in PARTS:
    buckets.setdefault((part, mat), []).append(ob)
baked = {}
for key, obs in buckets.items():
    bm = bmesh.new()
    for ob in obs:
        me = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
        bm.from_mesh(me)
        bpy.data.meshes.remove(me)
    out = bpy.data.meshes.new(f"CD_{key[0]}_{key[1]}")
    bm.to_mesh(out)
    bm.free()
    out.materials.clear()
    out.materials.append(M[key[1]])
    for p in out.polygons:
        p.material_index = 0
    baked[key] = out
for ob, _, _ in PARTS:
    bpy.data.objects.remove(ob, do_unlink=True)
for me in list(bpy.data.meshes):
    if me.users == 0 and me not in baked.values():
        bpy.data.meshes.remove(me)

GROUP = {"Head": "Head", "Eyes": "Head", "Frill": "Head", "Horns": "Head", "Neck": "Body", "NeckPlates": "Body",
         "Body": "Body", "Spines": "Body", "Tail": "Tail", "TailPlates": "Tail", "TailTip": "Tail",
         "Cathedral": "Cathedral", "Towers": "Cathedral", "ChestFrame": "Chest", "ChestGlass": "Chest", "ChestTracery": "Chest",
         "WingBonesL": "Wings", "WingBonesR": "Wings", "MembraneL": "Wings", "MembraneR": "Wings"}
cols = {}
report = []
for (part, mat), me in baked.items():
    name = GROUP.get(part, "Legs")
    if name not in cols:
        cols[name] = bpy.data.collections.new("CD_" + name)
        ROOT.children.link(cols[name])
    ob = bpy.data.objects.new(f"CD_{part}_{mat}", me)
    cols[name].objects.link(ob)
    if LOW:
        me.name = ob.name
    report.append((ob.name, sum(len(p.vertices) - 2 for p in me.polygons)))

lo = V((1e9, 1e9, 1e9))
hi = -lo
for ob in ROOT.all_objects:
    for v in ob.data.vertices:
        for i in range(3):
            lo[i] = min(lo[i], v.co[i])
            hi[i] = max(hi[i], v.co[i])
print("BOUNDS", [round(x, 2) for x in lo], [round(x, 2) for x in hi])
print("MESHES", len(report), "TRIS", sum(t for _, t in report))
print("OVER20K", [r for r in report if r[1] > 20000])
for name, t in sorted(report, key=lambda r: -r[1]):
    print(f"TRI {t:7d} {name}")
for screen in bpy.data.screens:
    for area in screen.areas:
        if area.type == "VIEW_3D":
            space = area.spaces.active
            space.shading.type = "MATERIAL"
            space.overlay.show_floor = True
            space.region_3d.view_location = (0, 1.2, 5)
            space.region_3d.view_distance = 32
            space.region_3d.view_rotation = Vector((0.62, -1, 0.26)).to_track_quat("Z", "Y")
bpy.ops.wm.save_as_mainfile(filepath=str(OUT))
print("SAVED", OUT)
if LOW:
    glb = OUT.with_suffix(".glb")
    bpy.ops.export_scene.gltf(filepath=str(glb), export_format="GLB", export_apply=True, export_yup=True,
                              export_cameras=False, export_lights=False)
    print("GLB", glb, glb.stat().st_size)
