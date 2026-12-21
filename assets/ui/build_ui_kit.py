"""3D-look Roblox UI kit for Feed a Brainrot. Renders every piece to a transparent PNG.

blender --background --python assets/ui/build_ui_kit.py [-- name1 name2 ...]

Writes assets/ui/png/<name>.png (and contact_sheet inputs). Dynamic text (cash, XP,
prices, tab names) is NOT baked in: overlay TextLabels in Studio. Static labels
(BUY, UPGRADE, SPIN!, FEED, SHOP...) are baked. States: _default, _hover, _pressed.
"""

import math
import os
import sys

import bmesh
import bpy
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "png")
os.makedirs(OUT, exist_ok=True)
PPU = 260  # pixels per unit
NAVY = "#1b2a4e"
CREAM = "#f0d9a4"


def lin(c):
    c = c.lstrip("#")
    v = [int(c[i : i + 2], 16) / 255 for i in (0, 2, 4)]
    return [x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in v] + [1]


def shade(c, f):
    c = c.lstrip("#")
    v = [int(c[i : i + 2], 16) for i in (0, 2, 4)]
    if f >= 0:
        v = [int(x + (255 - x) * f) for x in v]
    else:
        v = [int(x * (1 + f)) for x in v]
    return "#%02x%02x%02x" % tuple(v)


_mats = {}


def mat(color, rough=0.32, emit=0.0):
    key = (color, rough, emit)
    if key in _mats:
        return _mats[key]
    m = bpy.data.materials.new("m")
    m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = lin(color)
    b.inputs["Roughness"].default_value = rough
    for n in ("Coat Weight",):
        if n in b.inputs:
            b.inputs[n].default_value = 0.4
    if emit > 0:
        b.inputs["Emission Color"].default_value = lin(color)
        b.inputs["Emission Strength"].default_value = emit
    _mats[key] = m
    return m


def finish(o, color, bevel=0.025, rough=0.32, emit=0.0):
    o.data.materials.append(mat(color, rough, emit))
    for p in o.data.polygons:
        p.use_smooth = True
    if bevel > 0:
        m = o.modifiers.new("b", "BEVEL")
        m.width = bevel
        m.segments = 4
        m.limit_method = "ANGLE"
    return o


def poly_prism(pts, x, y, z0, d, color, bevel=0.025, rough=0.32, emit=0.0):
    n = len(pts)
    verts = [(x + px, y + py, z0) for px, py in pts] + [(x + px, y + py, z0 + d) for px, py in pts]
    faces = [list(range(n - 1, -1, -1)), list(range(n, 2 * n))]
    for i in range(n):
        j = (i + 1) % n
        faces.append([i, j, n + j, n + i])
    me = bpy.data.meshes.new("p")
    me.from_pydata(verts, [], faces)
    me.update()
    o = bpy.data.objects.new("p", me)
    bpy.context.collection.objects.link(o)
    return finish(o, color, bevel, rough, emit)


def rr_pts(w, h, r, n=8):
    r = min(r, w / 2, h / 2)
    pts = []
    for cx, cy, a0 in ((w / 2 - r, h / 2 - r, 0), (-w / 2 + r, h / 2 - r, 90), (-w / 2 + r, -h / 2 + r, 180), (w / 2 - r, -h / 2 + r, 270)):
        for i in range(n + 1):
            a = math.radians(a0 + 90 * i / n)
            pts.append((cx + r * math.cos(a), cy + r * math.sin(a)))
    return pts


def slab(x, y, w, h, r, z0, d, color, **kw):
    return poly_prism(rr_pts(w, h, r), x, y, z0, d, color, **kw)


def arc(x, y, r0, r1, a0, a1, z0, d, color, n=28, **kw):
    pts = [(r1 * math.cos(math.radians(a0 + (a1 - a0) * i / n)), r1 * math.sin(math.radians(a0 + (a1 - a0) * i / n))) for i in range(n + 1)]
    pts += [(r0 * math.cos(math.radians(a1 + (a0 - a1) * i / n)), r0 * math.sin(math.radians(a1 + (a0 - a1) * i / n))) for i in range(n + 1)]
    return poly_prism(pts, x, y, z0, d, color, **kw)


def star(x, y, ro, ri, pts_n, z0, d, color, rot=90, **kw):
    pts = []
    for i in range(pts_n * 2):
        a = math.radians(rot + 180 * i / pts_n)
        r = ro if i % 2 == 0 else ri
        pts.append((r * math.cos(a), r * math.sin(a)))
    return poly_prism(pts, x, y, z0, d, color, **kw)


def circ(x, y, r, z0, d, color, **kw):
    return poly_prism([(r * math.cos(math.radians(a * 7.5)), r * math.sin(math.radians(a * 7.5))) for a in range(48)], x, y, z0, d, color, **kw)


def text(s, x, y, z, size, color="#ffffff", outline=NAVY, ol=0.035, bold_d=0.06):
    def mk(c, off, zz):
        cu = bpy.data.curves.new("t", "FONT")
        cu.body = s
        cu.size = size
        cu.align_x = "CENTER"
        cu.align_y = "CENTER"
        cu.extrude = bold_d
        cu.offset = off
        cu.bevel_depth = 0.008
        o = bpy.data.objects.new("t", cu)
        o.location = (x, y, zz)
        bpy.context.collection.objects.link(o)
        o.data.materials.append(mat(c, 0.4))
        return o

    if outline:
        mk(outline, ol, z - 0.015)
    return mk(color, 0.0, z)


# ---------- composite parts ----------

def plate(w, h, r, color, state="default", lip=0.1, z=0.0, ol=0.07):
    """Chunky 3D button plate: navy outline, dark lip, coloured top, gloss. Returns top z."""
    c = color
    if state == "hover":
        c = shade(color, 0.2)
    drop = lip if state != "pressed" else lip * 0.25
    slab(0, 0, w + ol * 2, h + ol * 2, r + ol, z, 0.22, NAVY, bevel=0.03)
    slab(0, -(lip - drop) * 0 - lip * 0.5, w, h, r, z + 0.2, 0.08, shade(color, -0.45))
    top = z + 0.28
    yoff = -lip * 0.5 + (lip - drop)
    slab(0, yoff + lip * 0.5 - drop * 0.5 + 0.0, w, h - lip * 0.2, r, top, 0.1, c)
    slab(0, yoff + h * 0.22, w * 0.86, h * 0.34, r * 0.6, top + 0.1, 0.03, shade(c, 0.45), bevel=0.012, rough=0.15)
    return top + 0.12, yoff


def label_btn(txt, color, state, w=3.4, h=1.0, glyph=None, size=0.42):
    top, yo = plate(w, h, 0.28, color, state)
    gx = 0
    if glyph:
        gx = -w * 0.22
        glyph(gx, yo, top + 0.06)
    text(txt, w * 0.08 if glyph else 0, yo, top + 0.06, size)


def round_btn(color, state, glyph, txt=None, d=1.5):
    c = color if state != "hover" else shade(color, 0.2)
    lip = 0.1 if state != "pressed" else 0.025
    circ(0, 0, d / 2 + 0.09, 0, 0.22, NAVY)
    circ(0, -0.05, d / 2, 0.2, 0.08, shade(color, -0.45))
    circ(0, -0.05 + (0.1 - lip), d / 2 - 0.03, 0.28, 0.1, "#bfe9ef" if state != "pressed" else "#9fd4dc")
    circ(0, -0.05 + (0.1 - lip), d / 2 - 0.15, 0.36, 0.08, c)
    glyph(0, 0.1 if txt else 0, 0.48)
    if txt:
        text(txt, 0, -d * 0.3, 0.46, 0.2, outline=NAVY, ol=0.025)


# ---------- glyphs (x, y, z) ----------

def g_taco(x, y, z, s=1.0):
    arc(x, y - 0.12 * s, 0.0, 0.34 * s, 0, 180, z, 0.1, "#ffc94a", bevel=0.015)
    arc(x, y - 0.12 * s, 0.2 * s, 0.34 * s, 40, 140, z + 0.1, 0.05, "#7dd04a", bevel=0.01)


def g_wrench(x, y, z):
    o = slab(0, 0, 0.7, 0.14, 0.05, 0, 0.07, "#e8eef5", bevel=0.01)
    o.rotation_euler = (0, 0, math.radians(45))
    o.location = (x, y, z)
    circ(x + 0.22, y + 0.22, 0.17, z, 0.07, "#e8eef5", bevel=0.01)
    circ(x + 0.26, y + 0.26, 0.07, z + 0.07, 0.02, "#ffb52e", bevel=0.003)


def g_sparkle(x, y, z):
    star(x, y, 0.28, 0.07, 4, z, 0.08, "#ffffff", bevel=0.01)
    star(x + 0.3, y + 0.22, 0.12, 0.03, 4, z, 0.08, "#fff6a8", bevel=0.008)


def g_rocket(x, y, z):
    poly_prism([(0, 0.34), (0.11, 0.1), (0.11, -0.2), (-0.11, -0.2), (-0.11, 0.1)], x, y, z, 0.09, "#f4f7fb", bevel=0.012)
    poly_prism([(0, 0.34), (0.08, 0.17), (-0.08, 0.17)], x, y, z + 0.09, 0.03, "#ff5a5a", bevel=0.005)
    poly_prism([(0.11, -0.2), (0.24, -0.3), (0.11, -0.04)], x, y, z, 0.07, "#ff5a5a", bevel=0.008)
    poly_prism([(-0.11, -0.2), (-0.24, -0.3), (-0.11, -0.04)], x, y, z, 0.07, "#ff5a5a", bevel=0.008)
    circ(x, y + 0.08, 0.06, z + 0.09, 0.03, "#69d6ff", bevel=0.005)
    poly_prism([(-0.06, -0.2), (0.06, -0.2), (0, -0.4)], x, y, z, 0.05, "#ffb52e", bevel=0.005)


def g_lock(x, y, z, c="#ffd23f"):
    arc(x, y + 0.1, 0.1, 0.2, 0, 180, z, 0.08, "#dfe6ee", bevel=0.01)
    slab(x, y - 0.08, 0.48, 0.34, 0.06, z, 0.1, c, bevel=0.012)
    circ(x, y - 0.08, 0.04, z + 0.1, 0.03, NAVY, bevel=0.004)


def g_dash(x, y, z):
    g_rocket(x, y, z)


def g_throw(x, y, z):
    g_taco(x, y, z, 1.2)


def g_plus(x, y, z, c="#ffffff", s=1.0):
    slab(x, y, 0.4 * s, 0.1 * s, 0.03, z, 0.06, c, bevel=0.008)
    slab(x, y, 0.1 * s, 0.4 * s, 0.03, z, 0.06, c, bevel=0.008)


def g_x(x, y, z):
    for a in (45, -45):
        o = slab(0, 0, 0.5, 0.12, 0.05, 0, 0.07, "#ffffff", bevel=0.01)
        o.rotation_euler = (0, 0, math.radians(a))
        o.location = (x, y, z)


# ---------- assets ----------

def a_btn(txt, color, glyph=None, w=3.4):
    return lambda st: (label_btn(txt, color, st, w=w, glyph=glyph), (w + 0.3, 1.4))[1]


def a_round(color, glyph, txt):
    return lambda st: (round_btn(color, st, glyph, txt), (1.8, 1.8))[1]


def a_nav(txt):
    return lambda st: (label_btn(txt, "#7f93ad", st, w=2.0, h=0.62, size=0.24), (2.3, 1.0))[1]


def a_close(st):
    round_btn("#ff4d4d", st, g_x, None, d=1.1)
    return (1.4, 1.4)


def a_counter(color, glyph_fn, st=None):
    def f(st=None):
        w, h = 4.2, 0.95
        slab(0, 0, w + 0.14, h + 0.14, 0.3, 0, 0.2, NAVY)
        slab(0, 0, w, h, 0.26, 0.18, 0.1, "#3a4e73")
        slab(-0.2, 0, w - 1.2, h - 0.28, 0.2, 0.26, 0.06, "#1d2c4d")
        circ(w / 2 - 0.5, 0, 0.36, 0.3, 0.14, "#e9f3ff")
        circ(w / 2 - 0.5, 0, 0.3, 0.42, 0.1, color)
        g_plus(w / 2 - 0.5, 0, 0.55, s=0.8)
        glyph_fn(-w / 2 + 0.4, 0.0, 0.4)
        return (w + 0.4, h + 0.4)

    return f


def g_cash(x, y, z):
    for i, c in enumerate(("#3f9b3f", "#4db84d", "#6fd36f")):
        s = slab(x, y - 0.1 + i * 0.1, 0.7, 0.34, 0.05, z + i * 0.06, 0.06, c, bevel=0.01)
        s.rotation_euler = (0, 0, math.radians(-8 + i * 8))
    circ(x, y + 0.1, 0.09, z + 0.2, 0.03, "#d9ffd0", bevel=0.005)


def g_gem(x, y, z):
    star(x, y, 0.33, 0.33, 4, z, 0.14, "#4ec9ff", rot=90, bevel=0.03, rough=0.1)
    star(x, y + 0.05, 0.17, 0.17, 4, z + 0.14, 0.05, "#c9f2ff", rot=90, bevel=0.015, rough=0.1)


def a_xp(st=None):
    w, h = 5.0, 0.55
    slab(0, 0, w + 0.14, h + 0.14, 0.27, 0, 0.2, NAVY)
    slab(0, 0, w, h, 0.22, 0.18, 0.1, "#2c3c5e")
    return (w + 0.3, h + 0.4)


def a_xpfill(st=None):
    slab(0, 0, 4.6, 0.36, 0.17, 0, 0.1, "#b86bff", bevel=0.02)
    slab(0, 0.09, 4.4, 0.12, 0.05, 0.1, 0.03, "#e1bbff", bevel=0.01, rough=0.15)
    return (4.8, 0.6)


def a_level(st=None):
    star(0, 0, 0.95, 0.72, 5, 0, 0.2, NAVY, bevel=0.05)
    star(0, 0, 0.86, 0.64, 5, 0.18, 0.12, "#ffc83d", bevel=0.05)
    star(0, 0.1, 0.62, 0.46, 5, 0.3, 0.04, "#ffe487", bevel=0.03, rough=0.15)
    text("LVL", 0, 0.1, 0.36, 0.2, outline=NAVY, ol=0.02)
    return (2.1, 2.1)


def a_fuel(st=None):
    arc(0, -0.5, 1.15, 1.65, 10, 170, 0, 0.2, NAVY, bevel=0.03)
    arc(0, -0.5, 1.2, 1.6, 10, 170, 0.18, 0.1, "#2c3c5e")
    arc(0, -0.5, 1.28, 1.52, 14, 166, 0.28, 0.05, "#ffe9a8")
    arc(0, -0.5, 1.28, 1.52, 14, 70, 0.28, 0.07, "#ff9a3d")
    arc(0, -0.5, 1.28, 1.52, 70, 120, 0.28, 0.07, "#ffd23f", bevel=0.005)
    g_rocket(1.25, -0.5, 0.35)
    n = poly_prism([(-0.05, 0), (0.05, 0), (0, 1.1)], 0, -0.5, 0.4, 0.06, "#ff5a5a", bevel=0.01)
    n.rotation_euler = (0, 0, math.radians(-30))
    circ(0, -0.5, 0.16, 0.42, 0.1, "#dfe6ee")
    return (3.9, 2.7)


def a_tab(active):
    def f(st=None):
        c = "#fff3d6" if active else "#e0b98a"
        slab(0, 0, 2.2, 0.72, 0.2, 0, 0.2, NAVY)
        slab(0, 0.02, 2.1, 0.64, 0.17, 0.18, 0.1, c)
        slab(0, 0.2, 1.8, 0.14, 0.05, 0.28, 0.03, shade(c, 0.5), bevel=0.01)
        return (2.4, 0.9)

    return f


def a_frame(st=None):
    w, h = 7.2, 5.2
    slab(0, 0, w + 0.2, h + 0.2, 0.55, 0, 0.3, NAVY)
    slab(0, 0, w, h, 0.5, 0.25, 0.2, "#7ea3c7")
    slab(0, 0, w - 0.35, h - 0.35, 0.42, 0.42, 0.1, "#4fd1d9")
    slab(0, 0, w - 0.7, h - 0.7, 0.3, 0.5, 0.1, "#3b5b86")
    slab(0, -0.1, w - 1.0, h - 1.2, 0.22, 0.58, 0.06, CREAM, bevel=0.015)
    slab(w / 2 - 0.55, -0.1, 0.18, h - 1.5, 0.08, 0.66, 0.04, "#e6cf9d", bevel=0.01)
    slab(w / 2 - 0.55, 0.9, 0.14, 1.2, 0.07, 0.7, 0.05, "#b88f4a", bevel=0.01)
    for sx in (-1, 1):
        for sy in (-1, 1):
            cx, cy = sx * (w / 2 - 0.1), sy * (h / 2 - 0.1)
            circ(cx, cy, 0.62, 0.5, 0.2, "#f0b030", bevel=0.04)
            circ(cx, cy, 0.14, 0.72, 0.08, "#fff2b0", bevel=0.015)
    return (w + 0.5, h + 0.5)


def a_title(st=None):
    slab(0, 0, 3.6, 0.9, 0.22, 0, 0.2, NAVY)
    slab(0, 0.0, 3.5, 0.82, 0.2, 0.18, 0.1, "#ffc83d")
    slab(0, 0.2, 3.1, 0.22, 0.08, 0.28, 0.03, "#ffe8a0", bevel=0.01, rough=0.15)
    text("SHOP", 0, -0.02, 0.32, 0.5)
    return (3.9, 1.2)


def a_card(st=None):
    w, h = 3.3, 1.5
    slab(0, 0, w + 0.14, h + 0.14, 0.2, 0, 0.2, NAVY)
    slab(0, 0, w, h, 0.17, 0.18, 0.1, "#fff0c9")
    slab(-1.1, 0, 1.0, 1.0, 0.14, 0.28, 0.06, "#8a54c9", bevel=0.015)
    slab(0.55, 0.52, 1.1, 0.26, 0.1, 0.28, 0.05, "#b27df0", bevel=0.01)
    slab(0.55, 0.2, 1.7, 0.1, 0.04, 0.28, 0.03, "#e6d3a0", bevel=0.008)
    slab(0.15, -0.15, 0.9, 0.26, 0.08, 0.28, 0.04, "#e6d3a0", bevel=0.008)
    return (w + 0.4, h + 0.4)


def a_hotbar(st=None):
    w, h = 6.6, 1.5
    slab(0, 0, w + 0.18, h + 0.18, 0.4, 0, 0.25, NAVY)
    slab(0, 0, w, h, 0.36, 0.22, 0.1, "#3a5078")
    slab(0, 0, w - 0.3, h - 0.3, 0.3, 0.3, 0.06, "#1f3157")
    return (w + 0.4, h + 0.4)


def a_slot(active):
    def f(st=None):
        if active:
            slab(0, 0, 1.28, 1.28, 0.24, 0, 0.12, "#5fe8ff", bevel=0.03, emit=1.5)
        slab(0, 0, 1.16, 1.16, 0.2, 0.1, 0.12, NAVY)
        slab(0, 0, 1.06, 1.06, 0.17, 0.2, 0.08, "#f6e3b4")
        slab(0, 0.28, 0.9, 0.3, 0.08, 0.28, 0.03, "#fff4d4", bevel=0.01)
        return (1.5, 1.5)

    return f


def icon_base(c="#fff0c9"):
    slab(0, 0, 1.5, 1.5, 0.3, 0, 0.2, NAVY)
    slab(0, 0, 1.4, 1.4, 0.26, 0.18, 0.1, c)
    slab(0, 0.45, 1.2, 0.35, 0.12, 0.28, 0.03, "#ffffff", bevel=0.01, rough=0.2)


def a_icon(fn, c="#fff0c9"):
    def f(st=None):
        icon_base(c)
        fn(0, 0, 0.4)
        return (1.7, 1.7)

    return f


def i_bowl(x, y, z):
    arc(x, y + 0.05, 0.0, 0.5, 180, 360, z, 0.16, "#ff7aa8")
    slab(x, y + 0.08, 1.0, 0.1, 0.04, z + 0.16, 0.05, "#ffb0cb", bevel=0.01)
    for i in range(3):
        circ(x - 0.25 + i * 0.25, y + 0.2, 0.1, z + 0.2, 0.08, "#a0522d", bevel=0.01)


def i_cart(x, y, z):
    poly_prism([(-0.45, 0.25), (0.45, 0.25), (0.35, -0.12), (-0.3, -0.12)], x, y + 0.05, z, 0.1, "#3d9be9", bevel=0.015)
    arc(x - 0.5, y + 0.3, 0.05, 0.12, 100, 260, z, 0.08, "#8aa0b8", bevel=0.005)
    circ(x - 0.2, y - 0.3, 0.09, z, 0.1, "#1b2a4e", bevel=0.01)
    circ(x + 0.22, y - 0.3, 0.09, z, 0.1, "#1b2a4e", bevel=0.01)


def i_book(x, y, z):
    slab(x, y, 0.8, 0.9, 0.06, z, 0.12, "#a8553a", bevel=0.02)
    slab(x + 0.04, y, 0.66, 0.78, 0.04, z + 0.12, 0.04, "#fff6df", bevel=0.01)
    slab(x - 0.3, y, 0.1, 0.9, 0.02, z + 0.12, 0.05, "#7a3a26", bevel=0.01)


def i_gift(x, y, z):
    slab(x, y - 0.05, 0.8, 0.6, 0.05, z, 0.15, "#ff5f7e", bevel=0.02)
    slab(x, y + 0.3, 0.9, 0.2, 0.04, z, 0.18, "#ff8aa0", bevel=0.02)
    slab(x, y, 0.12, 0.85, 0.02, z + 0.18, 0.03, "#ffe45e", bevel=0.005)
    arc(x - 0.14, y + 0.46, 0.04, 0.16, 0, 360, z + 0.15, 0.05, "#ffe45e", bevel=0.01)
    arc(x + 0.14, y + 0.46, 0.04, 0.16, 0, 360, z + 0.15, 0.05, "#ffe45e", bevel=0.01)


def i_wheel(x, y, z):
    cols = ("#ff5f7e", "#ffd23f", "#4ec9ff", "#7dd04a", "#b27df0", "#ff9a3d")
    for i, c in enumerate(cols):
        arc(x, y, 0.0, 0.5, i * 60, (i + 1) * 60, z, 0.1, c, bevel=0.01, n=6)
    circ(x, y, 0.1, z + 0.1, 0.06, "#ffffff", bevel=0.01)


def i_lock(x, y, z):
    g_lock(x, y, z)


def i_refresh(x, y, z):
    arc(x, y, 0.28, 0.46, 20, 300, z, 0.1, "#3dd1b0", bevel=0.015)
    poly_prism([(0.1, 0.0), (0.6, 0.0), (0.35, -0.3)], x, y + 0.1, z, 0.1, "#3dd1b0", bevel=0.01)


def i_gear(x, y, z):
    circ(x, y, 0.36, z, 0.12, "#8aa0b8", bevel=0.02)
    for i in range(8):
        o = slab(0, 0, 0.18, 0.26, 0.03, 0, 0.12, "#8aa0b8", bevel=0.01)
        a = math.radians(i * 45)
        o.location = (x + 0.42 * math.cos(a), y + 0.42 * math.sin(a), z)
        o.rotation_euler = (0, 0, a + math.pi / 2)
    circ(x, y, 0.14, z + 0.12, 0.04, "#1b2a4e", bevel=0.005)


def i_trophy(x, y, z):
    arc(x, y + 0.1, 0.0, 0.38, 180, 360, z, 0.14, "#ffc83d", bevel=0.02)
    slab(x, y + 0.14, 0.76, 0.12, 0.03, z, 0.14, "#ffc83d", bevel=0.01)
    slab(x, y - 0.2, 0.12, 0.3, 0.02, z, 0.12, "#e9a81d", bevel=0.01)
    slab(x, y - 0.4, 0.5, 0.12, 0.03, z, 0.14, "#e9a81d", bevel=0.01)


def i_bell(x, y, z):
    arc(x, y - 0.05, 0.0, 0.4, 0, 180, z, 0.14, "#ffc83d", bevel=0.02)
    slab(x, y - 0.17, 0.84, 0.18, 0.05, z, 0.14, "#ffc83d", bevel=0.02)
    circ(x, y - 0.38, 0.1, z, 0.12, "#e9a81d", bevel=0.01)


def i_heart(x, y, z):
    circ(x - 0.17, y + 0.12, 0.22, z, 0.14, "#ff4d6d", bevel=0.03)
    circ(x + 0.17, y + 0.12, 0.22, z, 0.14, "#ff4d6d", bevel=0.03)
    poly_prism([(-0.37, 0.05), (0.37, 0.05), (0, -0.42)], x, y, z, 0.14, "#ff4d6d", bevel=0.03)


def i_star(x, y, z):
    star(x, y, 0.5, 0.22, 5, z, 0.14, "#ffd23f", bevel=0.03)


def i_blaster(x, y, z):
    slab(x - 0.05, y + 0.1, 0.8, 0.28, 0.08, z, 0.14, "#3d9be9", bevel=0.02)
    slab(x - 0.25, y - 0.15, 0.22, 0.4, 0.05, z, 0.12, "#2a78bf", bevel=0.015)
    circ(x + 0.4, y + 0.1, 0.12, z, 0.14, "#ffd23f", bevel=0.015)


def i_jetpack(x, y, z):
    slab(x - 0.17, y, 0.3, 0.7, 0.1, z, 0.14, "#ff6b4a", bevel=0.02)
    slab(x + 0.17, y, 0.3, 0.7, 0.1, z, 0.14, "#ff6b4a", bevel=0.02)
    poly_prism([(-0.1, 0), (0.1, 0), (0, -0.24)], x - 0.17, y - 0.35, z, 0.08, "#ffb52e", bevel=0.005)
    poly_prism([(-0.1, 0), (0.1, 0), (0, -0.24)], x + 0.17, y - 0.35, z, 0.08, "#ffb52e", bevel=0.005)


def i_food(kind):
    def f(x, y, z):
        if kind == "bread":
            slab(x, y, 0.8, 0.5, 0.2, z, 0.14, "#e0a050", bevel=0.03)
        elif kind == "taco":
            g_taco(x, y, z, 1.6)
        elif kind == "ice":
            poly_prism([(-0.2, 0.0), (0.2, 0.0), (0, -0.5)], x, y, z, 0.1, "#e0a050", bevel=0.01)
            circ(x, y + 0.15, 0.26, z, 0.14, "#ffb7d5", bevel=0.03)
        elif kind == "bottle":
            slab(x, y - 0.1, 0.3, 0.6, 0.1, z, 0.14, "#e8392f", bevel=0.02)
            slab(x, y + 0.3, 0.12, 0.25, 0.04, z, 0.12, "#e8392f", bevel=0.01)
            circ(x, y + 0.45, 0.07, z, 0.14, "#ffe45e", bevel=0.01)
        elif kind == "burger":
            arc(x, y + 0.05, 0.0, 0.4, 0, 180, z, 0.14, "#e0a050", bevel=0.02)
            slab(x, y - 0.02, 0.84, 0.1, 0.03, z, 0.15, "#7dd04a", bevel=0.01)
            slab(x, y - 0.12, 0.8, 0.12, 0.04, z, 0.15, "#7a3a26", bevel=0.01)
            slab(x, y - 0.26, 0.8, 0.1, 0.04, z, 0.14, "#e0a050", bevel=0.01)

    return f


def a_levelup(st=None):
    poly_prism([(-2.6, 0.7), (2.6, 0.7), (2.3, 0.0), (2.6, -0.7), (-2.6, -0.7), (-2.3, 0.0)], 0, 0, 0, 0.2, NAVY, bevel=0.04)
    poly_prism([(-2.5, 0.6), (2.5, 0.6), (2.2, 0.0), (2.5, -0.6), (-2.5, -0.6), (-2.2, 0.0)], 0, 0, 0.18, 0.1, "#ffc83d", bevel=0.04)
    slab(0, 0.35, 4.2, 0.2, 0.08, 0.3, 0.03, "#ffe8a0", bevel=0.01, rough=0.15)
    text("LEVEL UP!", 0, -0.02, 0.34, 0.62)
    rng = (("#ff5f7e", -2.9, 0.9), ("#4ec9ff", 2.8, 1.0), ("#7dd04a", -2.4, -1.0), ("#b27df0", 2.5, -0.9), ("#ffd23f", 0.5, 1.1))
    for c, x, y in rng:
        s = slab(x, y, 0.22, 0.1, 0.02, 0.3, 0.04, c, bevel=0.005)
        s.rotation_euler = (0, 0, math.radians(x * 30))
    return (6.4, 2.8)


def a_locked(st=None):
    slab(0, 0, 3.6, 0.8, 0.14, 0, 0.2, NAVY)
    slab(0, 0, 3.5, 0.72, 0.1, 0.18, 0.08, "#ffd23f")
    for i in range(-8, 9):
        o = slab(i * 0.22, 0, 0.1, 1.2, 0.0, 0.26, 0.04, "#2a2a2a", bevel=0.005)
        o.rotation_euler = (0, 0, math.radians(30))
    slab(0, 0, 3.0, 0.52, 0.1, 0.3, 0.06, "#fff3d6")
    g_lock(-1.3, 0, 0.38, "#e9a81d")
    text("BASE LOCKED!", 0.2, 0, 0.42, 0.28, color="#e8392f", outline=None)
    return (3.9, 1.1)


ASSETS = {}
for st in ("default", "hover", "pressed"):
    pass
STATE_ASSETS = {
    "btn_buy_claim": a_btn("BUY / CLAIM", "#4ec24e"),
    "btn_upgrade": a_btn("UPGRADE", "#ffb52e", g_wrench),
    "btn_spin": a_btn("SPIN!", "#8b6cf0", g_sparkle),
    "btn_feed": a_btn("FEED", "#ff6fa5", g_taco, ),
    "act_throw": a_round("#3fb5c9", g_throw, "THROW"),
    "act_dash": a_round("#ff8a3d", g_dash, "DASH"),
    "act_lockdoor": a_round("#e8483f", g_lock, "LOCK DOOR"),
    "nav_shop": a_nav("SHOP"),
    "nav_creatures": a_nav("CREATURES"),
    "nav_rebirth": a_nav("REBIRTH"),
    "btn_close": a_close,
}
STATIC_ASSETS = {
    "hud_cash_counter": a_counter("#43c443", g_cash),
    "hud_gem_counter": a_counter("#3d9be9", g_gem),
    "hud_xp_bar": a_xp,
    "hud_xp_fill": a_xpfill,
    "hud_level_badge": a_level,
    "hud_fuel_gauge": a_fuel,
    "tab_active": a_tab(True),
    "tab_inactive": a_tab(False),
    "shop_frame": a_frame,
    "shop_title_plate": a_title,
    "item_card": a_card,
    "hotbar": a_hotbar,
    "slot": a_slot(False),
    "slot_active": a_slot(True),
    "popup_level_up": a_levelup,
    "popup_base_locked": a_locked,
}
ICONS = {
    "cash": g_cash, "diamond": g_gem, "food_bowl": i_bowl, "cart": i_cart, "book": i_book, "gift": i_gift,
    "lucky_wheel": i_wheel, "lock": i_lock, "refresh": i_refresh, "gear": i_gear, "trophy": i_trophy,
    "bell": i_bell, "heart": i_heart, "star": i_star, "blaster": i_blaster, "jetpack": i_jetpack,
    "food_bread": i_food("bread"), "food_taco": i_food("taco"), "food_icecream": i_food("ice"),
    "food_bottle": i_food("bottle"), "food_burger": i_food("burger"),
}
for k, fn in ICONS.items():
    STATIC_ASSETS["icon_" + k] = a_icon(fn)


# ---------- render ----------

def setup_scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    try:
        sc.render.engine = "BLENDER_EEVEE"
    except TypeError:
        sc.render.engine = "BLENDER_EEVEE_NEXT"
    sc.render.film_transparent = True
    sc.render.image_settings.file_format = "PNG"
    sc.render.image_settings.color_mode = "RGBA"
    try:
        sc.view_settings.view_transform = "Standard"
    except Exception:
        pass
    w = bpy.data.worlds.new("w")
    w.use_nodes = True
    w.node_tree.nodes["Background"].inputs[0].default_value = (0.75, 0.75, 0.8, 1)
    w.node_tree.nodes["Background"].inputs[1].default_value = 0.9
    sc.world = w
    cam = bpy.data.cameras.new("c")
    cam.type = "ORTHO"
    co = bpy.data.objects.new("c", cam)
    bpy.context.collection.objects.link(co)
    co.rotation_euler = (0, 0, 0)
    sc.camera = co
    sun = bpy.data.lights.new("s", "SUN")
    sun.energy = 2.2
    so = bpy.data.objects.new("s", sun)
    bpy.context.collection.objects.link(so)
    so.rotation_euler = (math.radians(35), math.radians(-25), math.radians(-20))
    fill = bpy.data.lights.new("f", "SUN")
    fill.energy = 1.0
    fo = bpy.data.objects.new("f", fill)
    bpy.context.collection.objects.link(fo)
    fo.rotation_euler = (math.radians(-30), math.radians(30), 0)
    return sc, co


def clear():
    for o in list(bpy.data.objects):
        if o.type in ("MESH", "FONT"):
            bpy.data.objects.remove(o, do_unlink=True)


def render(sc, co, name, fn, st=None):
    clear()
    size = fn(st) if st is not None else fn()
    w, h = size
    rx, ry = int(w * PPU), int(h * PPU)
    sc.render.resolution_x, sc.render.resolution_y = rx, ry
    sc.render.resolution_percentage = 100
    co.data.ortho_scale = max(rx, ry) / PPU
    co.location = (0, 0, 8)
    sc.render.filepath = os.path.join(OUT, name + ".png")
    bpy.ops.render.render(write_still=True)
    print("rendered", name, rx, ry)


def main():
    only = sys.argv[sys.argv.index("--") + 1 :] if "--" in sys.argv else []
    sc, co = setup_scene()
    for name, fn in STATE_ASSETS.items():
        for st in ("default", "hover", "pressed"):
            n = f"{name}_{st}"
            if only and name not in only:
                continue
            render(sc, co, n, fn, st)
    for name, fn in STATIC_ASSETS.items():
        if only and name not in only:
            continue
        render(sc, co, name, fn)
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "UiKit.blend"))


main()
