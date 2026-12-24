"""Shared toolkit for the Floating Waterpark Island (run inside Blender). 1 unit = 1 Roblox stud."""
import bpy, bmesh, math, os, random
import numpy as np
from mathutils import Vector, Matrix

PROJECT = os.path.join(os.path.expanduser("~"), "Downloads", "Brainrot Models", "Floating_Waterpark_Project")
TEX = os.path.join(PROJECT, "04_Textures")
COLLECTIONS = ["ENVIRONMENT", "BRIDGES", "WATER_SYSTEM", "WATER_ACTIVITIES", "OBBY", "SOCIAL_ZONES",
               "INTERACTIVE_OBJECTS", "DECORATION", "ANIMATION_RIGS", "COLLISION_MESHES"]
# name: (sRGB hex, roughness, metallic)
PALETTE = {
    "WP_Wood": ("#B0733F", 0.60, 0.0), "WP_WoodDark": ("#7E4E2C", 0.65, 0.0),
    "WP_Teal": ("#3FA3AD", 0.42, 0.0), "WP_Gold": ("#E0A93B", 0.35, 0.0),
    "WP_Steel": ("#8F959A", 0.38, 0.0), "WP_Stone": ("#9A9892", 0.80, 0.0),
}
UV_STUDS = 8.0          # one texture repeat covers this many studs
STUD_R, STUD_H = 0.45, 0.36   # shared prop stud


def lin(hexcol):
    c = [int(hexcol[i:i + 2], 16) / 255 for i in (1, 3, 5)]
    return [x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in c]


def new_scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.unit_settings.system = "NONE"
    s.render.fps = 30
    s.view_settings.view_transform = "Standard"
    for n in COLLECTIONS:
        s.collection.children.link(bpy.data.collections.new(n))
    return s


def _save(name, arr, folder, data):
    h, w = arr.shape[:2]
    img = bpy.data.images.new(name, w, h)
    if data:
        img.colorspace_settings.name = "Non-Color"
    px = np.ones((h, w, 4), np.float32)
    px[..., :3] = arr if arr.ndim == 3 else arr[..., None]
    img.pixels.foreach_set(px.ravel())
    img.filepath_raw = os.path.join(TEX, folder, name + ".png")
    img.file_format = "PNG"
    img.save()
    return img


def wood_maps(name, hexcol, seed):
    """Tileable stylised planks: soft grain running along U."""
    n, rng = 512, np.random.default_rng(seed)
    v, u = np.mgrid[0:n, 0:n] / n
    tau = 2 * np.pi
    warp = sum(rng.uniform(.004, .014) * np.sin(tau * (k * u + rng.integers(1, 4) * v) + rng.uniform(0, tau)) for k in (1, 2, 3))
    g = sum(a * np.sin(tau * f * (v + warp) + rng.uniform(0, tau)) for f, a in ((5, .30), (11, .30), (23, .24), (41, .16)))
    line = np.clip((g - .38) * 3.2, 0, 1)
    height = .5 + .22 * g - .30 * line
    base = np.array([int(hexcol[i:i + 2], 16) / 255 for i in (1, 3, 5)])
    col = np.clip(base * (1 + .09 * g - .24 * line)[..., None], 0, 1)
    dx = (np.roll(height, -1, 1) - np.roll(height, 1, 1)) * 5
    dy = (np.roll(height, -1, 0) - np.roll(height, 1, 0)) * 5
    nrm = np.dstack([-dx, -dy, np.ones_like(dx)])
    nrm = nrm / np.linalg.norm(nrm, axis=2, keepdims=True) * .5 + .5
    return (_save(name + "_BaseColor", col, "BaseColor", False), _save(name + "_Normal", nrm, "Normal", True),
            _save(name + "_Roughness", np.clip(.56 + .14 * line, 0, 1), "Roughness", True))


def material(name):
    m = bpy.data.materials.get(name)
    if m:
        return m
    hexcol, rough, metal = PALETTE[name]
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    m.diffuse_color = (*lin(hexcol), 1)
    nt = m.node_tree
    b = nt.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*lin(hexcol), 1)
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    if name.startswith("WP_Wood"):
        c, nr, r = wood_maps(name, hexcol, len(name))
        for img, sock in ((c, "Base Color"), (r, "Roughness"), (nr, None)):
            t = nt.nodes.new("ShaderNodeTexImage")
            t.image = img
            if sock:
                nt.links.new(t.outputs[0], b.inputs[sock])
            else:
                nm = nt.nodes.new("ShaderNodeNormalMap")
                nm.inputs["Strength"].default_value = .6
                nt.links.new(t.outputs[0], nm.inputs["Color"])
                nt.links.new(nm.outputs[0], b.inputs["Normal"])
    return m


TOY_STUDS = {"WP_Stone", "WP_Wood", "WP_WoodDark", "WP_Teal", "WP_Yellow", "WP_GrassStud", "WP_GrassStudHigh", "WP_RockLight"}

class Part:
    """Collects bevelled primitives into one mesh with clean UVs."""

    def __init__(self, seed=1):
        self.bm = bmesh.new()
        self.uv = self.bm.loops.layers.uv.new("UVMap")
        self.mats = []
        self.rng = random.Random(seed)

    def _add(self, tmp, mat, xf, long_axis):
        if mat not in self.mats:
            self.mats.append(mat)
        mi = self.mats.index(mat)
        tmp.normal_update()
        off = (self.rng.random(), self.rng.random())
        vm = {v: self.bm.verts.new(xf @ v.co) for v in tmp.verts}
        for f in tmp.faces:
            nf = self.bm.faces.new([vm[v] for v in f.verts])
            nf.material_index, nf.smooth = mi, True
            drop = max(range(3), key=lambda i: abs(f.normal[i]))
            ax = [i for i in range(3) if i != drop]
            if long_axis in ax:
                ax = [long_axis] + [i for i in ax if i != long_axis]
            for l, sl in zip(nf.loops, f.loops):
                l[self.uv].uv = (sl.vert.co[ax[0]] / UV_STUDS + off[0], sl.vert.co[ax[1]] / UV_STUDS + off[1])
        tmp.free()

    def box(self, size, mat, xf=Matrix(), bevel=.16):
        t = bmesh.new()
        bmesh.ops.create_cube(t, size=1)
        bmesh.ops.scale(t, vec=size, verts=t.verts)
        if bevel:
            bmesh.ops.bevel(t, geom=t.edges[:], offset=min(bevel, min(size) * .3), segments=1, affect="EDGES")
        self._add(t, mat, xf, max(range(3), key=lambda i: size[i]))

    def beam(self, a, b, w, d, mat, up=Vector((0, 1, 0)), bevel=.16):
        """Square timber from a to b; d is its depth along `up`."""
        a, b = Vector(a), Vector(b)
        z = (b - a).normalized()
        x = up.cross(z).normalized()
        y = z.cross(x)
        xf = Matrix.Translation((a + b) / 2) @ Matrix((x, y, z)).transposed().to_4x4()
        self.box((w, d, (b - a).length), mat, xf, bevel)

    def lathe(self, prof, mat, xf=Matrix(), segs=24, closed=False):
        """Revolve (radius, z) points around local Z."""
        t = bmesh.new()
        rings = []
        for r, z in prof:
            rings.append([t.verts.new((0, 0, z))] if r < 1e-6 else
                         [t.verts.new((r * math.cos(2 * math.pi * i / segs), r * math.sin(2 * math.pi * i / segs), z)) for i in range(segs)])
        pairs = list(zip(rings, rings[1:])) + ([(rings[-1], rings[0])] if closed else [])
        for a, b in pairs:
            for i in range(segs):
                j = (i + 1) % segs
                vs = [a[0], b[j], b[i]] if len(a) == 1 else [a[i], a[j], b[0]] if len(b) == 1 else [a[i], a[j], b[j], b[i]]
                t.faces.new(vs)
        bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
        self._add(t, mat, xf, 0)

    def cyl(self, r, h, mat, xf=Matrix(), segs=16, bevel=.12):
        b = min(bevel, r * .4, h * .4)
        t = [(0, -h / 2), (r - b, -h / 2), (r, -h / 2 + b), (r, h / 2 - b), (r - b, h / 2), (0, h / 2)]
        self.lathe(t, mat, xf, segs)

    def stud(self, mat, xf, r=STUD_R, h=STUD_H, segs=10):
        """Stud standing on local z = 0. The hidden underside is left open."""
        if mat in TOY_STUDS: return             # no toy-brick studs on the island; metal bolts stay
        self.lathe([(r, -.03), (r * .9, h), (0, h)], mat, xf, segs)

    def object(self, name, coll, parent=None, loc=(0, 0, 0)):
        me = bpy.data.meshes.new(name)
        self.bm.normal_update()
        self.bm.to_mesh(me)
        self.bm.free()
        for m in self.mats:
            me.materials.append(material(m))
        me.set_sharp_from_angle(angle=math.radians(32))
        o = bpy.data.objects.new(name, me)
        o.location = loc
        bpy.data.collections[coll].objects.link(o)
        o.parent = parent
        return o


def tris(o):
    o.data.calc_loop_triangles()
    return len(o.data.loop_triangles)
