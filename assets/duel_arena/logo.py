"""Draws the default stage picture, 04_Textures/SCREEN_LOGO.png (1024 x 400), from text and simple shapes."""
import os, math
import bpy, bmesh
from mathutils import Vector
from dlib import TEXDIR, lin

W, H = 1024, 400
FONT = r"C:\Windows\Fonts\ariblk.ttf"


def _mat(hexcol):
    m = bpy.data.materials.new(hexcol)
    m.use_nodes = True
    nt = m.node_tree
    e = nt.nodes.new("ShaderNodeEmission")
    e.inputs[0].default_value = (*lin(hexcol), 1)
    nt.links.new(e.outputs[0], nt.nodes["Material Output"].inputs[0])
    return m


def _ellipse(x, y, rx, ry, hexcol, z, n=48, rot=0.0):
    me = bpy.data.meshes.new("e")
    pts = []
    for i in range(n):
        a = math.tau * i / n
        px, py = rx * math.cos(a), ry * math.sin(a)
        pts.append((x + px * math.cos(rot) - py * math.sin(rot), y + px * math.sin(rot) + py * math.cos(rot), z))
    me.from_pydata(pts, [], [list(range(n))])
    me.materials.append(_mat(hexcol))
    o = bpy.data.objects.new("e", me)
    bpy.context.scene.collection.objects.link(o)


def _text(body, size, x, y, hexcol, z, offset=0.0, font=None):
    c = bpy.data.curves.new(body, "FONT")
    c.body, c.size, c.align_x, c.align_y, c.offset = body, size, "CENTER", "CENTER", offset
    if font:
        c.font = font
    c.materials.append(_mat(hexcol))
    o = bpy.data.objects.new(body, c)
    o.location = (x, y, z)
    bpy.context.scene.collection.objects.link(o)


def _face(x, y, body, dark, ears):
    if ears:
        for s in (-1, 1):
            _ellipse(x + s * 46, y + 56, 24, 42, "#14122E", .1, rot=-s * .5)
            _ellipse(x + s * 46, y + 56, 18, 35, body, .2, rot=-s * .5)
            _ellipse(x + s * 46, y + 58, 8, 22, "#FFD3E6", .25, rot=-s * .5)
    _ellipse(x, y, 82, 72, "#14122E", .3)
    _ellipse(x, y, 74, 64, body, .4)
    _ellipse(x - 30, y + 36, 20, 9, "#FFFFFF" if not ears else "#FFE3F0", .45, rot=.45)
    for s in (-1, 1):
        _ellipse(x + s * 27, y + 4, 12, 16, dark, .5)
        _ellipse(x + s * 27 - 4, y + 10, 4, 5, "#FFFFFF", .6)
        _ellipse(x + s * 48, y - 18, 11, 7, "#FF9FB8", .5)
    _ellipse(x, y - 22, 17, 14, dark, .55)
    _ellipse(x, y - 27, 10, 7, "#FF7C8C", .6)
    _ellipse(x, y - 9, 20, 9, body, .65)


def draw():
    path = os.path.join(TEXDIR, "SCREEN_LOGO.png")
    os.makedirs(TEXDIR, exist_ok=True)
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.view_settings.view_transform = "Standard"
    s.render.engine = "BLENDER_EEVEE"
    s.render.resolution_x, s.render.resolution_y = W, H
    font = bpy.data.fonts.load(FONT) if os.path.exists(FONT) else None
    _ellipse(0, 0, 900, 700, "#172C57", -2)
    _ellipse(0, 0, 500, 230, "#1E3A72", -1)
    _face(-392, 84, "#7FD94A", "#14321C", False)
    _face(392, 84, "#FF86B4", "#4A1030", True)
    for body, size, y in (("FEED A", 122, 92), ("BRAINROT", 176, -84)):
        col = "#FFFFFF" if body == "FEED A" else "#FFD02B"
        _text(body, size, 0, y - 9, "#0A0F24", .7, 7, font)
        _text(body, size, 0, y, "#0A0F24", .8, 7, font)
        _text(body, size, 0, y, col, .9, .8, font)
    cam = bpy.data.cameras.new("c")
    cam.type, cam.ortho_scale = "ORTHO", W
    c = bpy.data.objects.new("c", cam)
    c.location = (0, 0, 1000)
    cam.clip_end = 3000
    s.collection.objects.link(c)
    s.camera = c
    s.render.filepath = path
    bpy.ops.render.render(write_still=True)
    return path
