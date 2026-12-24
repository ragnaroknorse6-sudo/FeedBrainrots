"""Shared setup for the duel arena: reuse of the waterpark toolkit, flat cartoon materials,
module registry, placements and the reference-camera maths. 1 unit = 1 Roblox stud, Z up."""
import sys, os, math, random
import bpy, bmesh
from mathutils import Vector, Matrix, Euler

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(HERE), "waterpark"))
sys.dont_write_bytecode = True                     # leave nothing behind in assets/waterpark
OUT = os.path.join(os.path.expanduser("~"), "Downloads", "Brainrot Models", "DuelArena")
TEXDIR = os.path.join(OUT, "04_Textures")

import wp_lib, wp_terrain, wp_timber      # build_slides is NOT imported: it rebuilds and saves waterpark files on import
for _m in (wp_lib, wp_terrain, wp_timber):
    _m.TEX = TEXDIR                                # nothing may be written into the waterpark project

from wp_lib import Part, lin, tris
from wp_terrain import boulder, grass_cap

V, T, R = Vector, Matrix.Translation, Matrix.Rotation

# name: (sRGB hex, roughness, alpha, emission)
PAL = {
    # sheet palette: Ocean Blue, Watermelon Red, Sunshine Orange, Grass Green, Stone Grey, Wood Brown, Accent Purple
    "Blue": ("#3296F2", .3, 1, 0), "Red": ("#FF6B6B", .3, 1, 0), "Orange": ("#FF9032", .35, 1, 0),
    "DeepBlue": ("#1A70D8", .3, 1, 0), "DeepRed": ("#E3414F", .3, 1, 0), "Purple": ("#30204F", .4, 1, 0),
    "SlideBlue": ("#2B9BF5", .22, 1, 0), "SlidePink": ("#F5567F", .22, 1, 0), "SlideRed": ("#F4505C", .22, 1, 0),
    "DarkBlue": ("#0A2350", .8, 1, 0), "DarkRed": ("#4A0F1C", .8, 1, 0), "PinkAwn": ("#F4659A", .45, 1, 0),
    "Rock": ("#9CA3AF", .75, 1, 0), "RockLight": ("#B3B9C3", .75, 1, 0), "RockDark": ("#848A97", .8, 1, 0),
    "Grass": ("#74CC4A", .7, 1, 0), "GrassDark": ("#55B23E", .75, 1, 0), "Dirt": ("#E8C88E", .85, 1, 0),
    "Stone": ("#B4BAC4", .7, 1, 0), "StoneDark": ("#878E9B", .75, 1, 0),
    "Wood": ("#AD7140", .55, 1, 0), "WoodDark": ("#8B5E3C", .6, 1, 0), "Roof": ("#A0602F", .6, 1, 0),
    "FloorBlue": ("#35A5F5", .3, 1, 0), "FloorRed": ("#FF6B6B", .3, 1, 0),
    "White": ("#F6FAFC", .4, 1, 0), "Light": ("#EFFCFF", .3, 1, 1.2), "Yellow": ("#FFC928", .35, 1, 0),
    "Green": ("#4FC94F", .35, 1, 0), "Pink": ("#F55C9C", .3, 1, 0), "Gold": ("#F0B537", .3, 1, 0),
    "Navy": ("#172C57", .35, 1, 0), "ScreenFace": ("#1D3A70", .3, 1, .12), "Metal": ("#737E90", .35, 1, 0),
    "PadGreen": ("#72D84A", .3, 1, 0), "PadLight": ("#A8E8FF", .25, 1, .2), "Grey": ("#CBD2D8", .45, 1, 0),
    "Leaf": ("#5FC043", .65, 1, 0), "LeafLight": ("#80D24C", .65, 1, 0), "Pine": ("#2C9A4A", .65, 1, 0),
    "PineLight": ("#3CB055", .65, 1, 0), "Trunk": ("#8B5E3C", .8, 1, 0),
    "Water": ("#27B5DD", .08, .80, 0), "Fall": ("#A8EAFB", .08, .86, .18), "FallDeep": ("#4CBDE4", .1, .88, .05),
    "Foam": ("#F4FDFF", .4, 1, .25), "PoolBed": ("#1C8FB4", .9, 1, 0), "Sea": ("#4CC6DE", .2, 1, 0),
    "UMB2": ("#FFF6DC", .5, 1, 0),
    "TEAM": ("#3296F2", .3, 1, 0),                  # swapped per placement
    "Far_Rock": ("#9CA3AF", .9, 1, 0), "Far_Grass": ("#74CC4A", .9, 1, 0), "Far_Water": ("#27B5DD", .3, 1, 0),
}
ALIAS = {"WP_Fall": "Fall", "WP_Foam": "Foam"}


def material(name):
    name = ALIAS.get(name, name)
    m = bpy.data.materials.get(name)
    if m:
        return m
    if name == "ScreenLogo":                       # the stage picture
        m = bpy.data.materials.new(name)
        m.use_nodes = True
        nt = m.node_tree
        t = nt.nodes.new("ShaderNodeTexImage")
        t.image = bpy.data.images.load(os.path.join(TEXDIR, "SCREEN_LOGO.png"))
        b = nt.nodes["Principled BSDF"]
        nt.links.new(t.outputs[0], b.inputs["Base Color"])
        nt.links.new(t.outputs[0], b.inputs["Emission Color"])
        b.inputs["Emission Strength"].default_value = .55
        b.inputs["Specular IOR Level"].default_value = 0
        b.inputs["Base Color"].default_value = (0, 0, 0, 1)
        return m
    hexcol, rough, alpha, emit = PAL[name]
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    col = (*lin(hexcol), 1)
    m.diffuse_color = col
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = col
    b.inputs["Roughness"].default_value = rough
    b.inputs["Specular IOR Level"].default_value = .3
    if alpha < 1:
        b.inputs["Alpha"].default_value = alpha
        m.surface_render_method = "BLENDED"
    if emit:
        b.inputs["Emission Color"].default_value = col
        b.inputs["Emission Strength"].default_value = emit
    return m


wp_lib.material = wp_terrain.material = material

# ---------------------------------------------------------------- reference camera
IMG_W, IMG_H = 1344, 756
CAM_PITCH, CAM_DIST, CAM_F, CAM_CY = math.radians(23.156), 310.13, 1141.18, 398.43
CAM_POS = V((0, -CAM_DIST * math.cos(CAM_PITCH), CAM_DIST * math.sin(CAM_PITCH)))


def _ray(px, py):
    a, b = (px - IMG_W / 2) / CAM_F, (CAM_CY - py) / CAM_F
    s, c = math.sin(CAM_PITCH), math.cos(CAM_PITCH)
    return V((a, c + b * s, -s + b * c))


def onz(px, py, z):
    """World point seen at picture pixel (px, py) on the level z."""
    r = _ray(px, py)
    return CAM_POS + r * ((z - CAM_POS.z) / r.z)


def ony(px, py, y):
    """World point seen at picture pixel (px, py) at depth y."""
    r = _ray(px, py)
    return CAM_POS + r * ((y - CAM_POS.y) / r.y)


# ---------------------------------------------------------------- modules and placements
MODULES = {}        # name -> mesh
PLACEMENTS = []     # dicts for the manifest
MARKERS = []


def coll(name):
    c = bpy.data.collections.get(name)
    if not c:
        c = bpy.data.collections.new(name)
        bpy.context.scene.collection.children.link(c)
    return c


def module(name, part, flat=False, smooth_angle=35):
    """Turn a Part into the shared mesh of a module (origin = the Part's origin)."""
    me = bpy.data.meshes.new(name)
    part.bm.normal_update()
    part.bm.to_mesh(me)
    part.bm.free()
    for m in part.mats:
        me.materials.append(material(m))
    if flat:
        me.polygons.foreach_set("use_smooth", [False] * len(me.polygons))
    else:
        me.set_sharp_from_angle(angle=math.radians(smooth_angle))
    MODULES[name] = me
    return me


def place(mod, loc, rz=0.0, rx=0.0, ry=0.0, scale=(1, 1, 1), team=None, name=None, group="ARENA"):
    """Linked copy of a module. Angles in degrees. team = material name put in the TEAM slot."""
    me = MODULES[mod]
    if isinstance(scale, (int, float)):
        scale = (scale,) * 3
    assert min(scale) > 0, mod
    n = sum(1 for p in PLACEMENTS if p["module"] == mod) + 1
    o = bpy.data.objects.new(name or f"{mod}_{n:03d}", me)
    o.location, o.scale = V(loc), scale
    o.rotation_euler = Euler([math.radians(a) for a in (rx, ry, rz)], "XYZ")
    coll(group).objects.link(o)
    if team:
        for s in o.material_slots:
            if s.material and s.material.name == "TEAM":
                s.link = "OBJECT"
                s.material = material(team)
    PLACEMENTS.append(dict(object=o.name, module=mod, position=[round(c, 3) for c in o.location],
                           rotation=[round(a, 3) for a in (rx, ry, rz)], scale=[round(c, 4) for c in scale],
                           team=team, collision=mod.endswith("_COL")))
    return o


def marker(name, loc, rz=0.0, rx=0.0, props=None):
    o = bpy.data.objects.new(name, None)
    o.location = V(loc)
    o.rotation_euler = (math.radians(rx), 0, math.radians(rz))
    o.empty_display_size = 3
    o.empty_display_type = "ARROWS"
    for k, val in (props or {}).items():
        o[k] = val
    coll("MARKERS").objects.link(o)
    MARKERS.append(dict(name=name, position=[round(c, 3) for c in o.location], rotation=[round(rx, 3), 0, round(rz, 3)],
                        **(props or {})))
    return o


def yaw_to(a, b):
    """Degrees about Z that turn local +Y from a towards b."""
    return math.degrees(math.atan2(-(b[0] - a[0]), b[1] - a[1]))


# ---------------------------------------------------------------- small geometry helpers
def prism(p, pts, z0, z1, mat, xf=Matrix(), cap=True):
    t = bmesh.new()
    lo = [t.verts.new((x, y, z0)) for x, y in pts]
    hi = [t.verts.new((x, y, z1)) for x, y in pts]
    n = len(pts)
    for i in range(n):
        j = (i + 1) % n
        t.faces.new((lo[i], lo[j], hi[j], hi[i]))
    if cap:
        t.faces.new(hi)
        t.faces.new(lo[::-1])
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    p._add(t, mat, xf, 0)


def circle(r, n, a0=0.0, ry=None):
    return [(r * math.cos(a0 + math.tau * i / n), (ry or r) * math.sin(a0 + math.tau * i / n)) for i in range(n)]


def sheet(p, rows, mat, two=True):
    """Thin surface through rows of points, seen from both sides."""
    for flip in ((False, True) if two else (False,)):
        t = bmesh.new()
        g = [[t.verts.new(q) for q in row] for row in rows]
        for a, b in zip(g, g[1:]):
            for i in range(len(a) - 1):
                f = (a[i], a[i + 1], b[i + 1], b[i])
                t.faces.new(f[::-1] if flip else f)
        p._add(t, mat, Matrix(), 0)


def sector(p, r0, r1, a0, a1, z, mat, n=24, cx=0, cy=0):
    """Flat ring segment facing up."""
    t = bmesh.new()
    A = [math.radians(a0 + (a1 - a0) * i / n) for i in range(n + 1)]
    out = [t.verts.new((cx + r1 * math.cos(a), cy + r1 * math.sin(a), z)) for a in A]
    if r0 > 0:
        inn = [t.verts.new((cx + r0 * math.cos(a), cy + r0 * math.sin(a), z)) for a in A]
        for i in range(n):
            t.faces.new((inn[i], out[i], out[i + 1], inn[i + 1]))
    else:
        c = t.verts.new((cx, cy, z))
        for i in range(n):
            t.faces.new((c, out[i], out[i + 1]))
    p._add(t, mat, Matrix(), 0)


def ico(p, c, r, mat, sub=1, sz=1.0, rng=None, jit=0.0):
    t = bmesh.new()
    bmesh.ops.create_icosphere(t, subdivisions=sub, radius=r)
    if rng:
        for v in t.verts:
            v.co *= 1 + rng.uniform(-jit, jit)
    bmesh.ops.scale(t, vec=(1, 1, sz), verts=t.verts)
    p._add(t, mat, T(c), 0)


def catmull(pts, n):
    """Smooth curve through the control points, resampled to n even steps."""
    P = [V(q) for q in pts]
    P = [P[0] * 2 - P[1]] + P + [P[-1] * 2 - P[-2]]
    out = []
    for i in range(1, len(P) - 2):
        a, b, c, d = P[i - 1:i + 3]
        for k in range(16):
            t = k / 16
            out.append(.5 * ((2 * b) + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t * t + (-a + 3 * b - 3 * c + d) * t ** 3))
    out.append(P[-2])
    L = [0.0]
    for a, b in zip(out, out[1:]):
        L.append(L[-1] + (b - a).length)
    res, j = [], 0
    for i in range(n + 1):
        s = L[-1] * i / n
        while j < len(L) - 2 and L[j + 1] < s:
            j += 1
        res.append(out[j].lerp(out[j + 1], (s - L[j]) / max(L[j + 1] - L[j], 1e-9)))
    return res
