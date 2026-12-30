"""Hard-part builder, sheet projection and painting for Cometclaw (kit started with 004 Orrery Forgemaster) (run inside Blender).
1 unit = 1 stud, front = -Y, z up. Every face carries a tone; tones without a sheet are painted from the palette."""

import math
import os

import bmesh
import bpy
import numpy as np
from mathutils import Matrix, Vector
from mathutils.kdtree import KDTree

import lib


def hexc(h):
    return np.array([int(h[i:i + 2], 16) / 255 for i in (0, 2, 4)])


# tone: (shadow, base, light, glow 0..1)
TONES = {
    "navy": ("0C1533", "1F2F66", "46609F", 0), "snow": ("8FB4D0", "D6EAF6", "FAFEFF", 0), "ice": ("2E86B8", "7FD6F2", "E4FBFF", 0.25),
    "tail": ("243350", "3A4F78", "6B84AA", 0), "claw": ("16224C", "2C3E7C", "5A72B4", 0), "stone": ("5C82A0", "A9CBE0", "E6F5FC", 0), "mouth": ("0A0E22", "141C3C", "26305A", 0), "seam": ("3FBCE0", "7FE3FF", "C8F6FF", 0.8),
}
NAMES = list(TONES)


class Part:
    """Collects faces, then becomes one mesh object bound to one bone."""

    def __init__(self, name, bone):
        self.name, self.bone, self.v, self.f, self.t = name, bone, [], [], []

    def add(self, pts):
        self.v += [Vector(p) for p in pts]
        return list(range(len(self.v) - len(pts), len(self.v)))

    def face(self, idx, tone):
        self.f.append(list(idx))
        self.t.append(tone)

    def loft(self, loops, tone, cap0=False, cap1=False, closed=True):
        """Skin between point loops of equal length. tone may be a list, one per strip."""
        ids = [self.add(l) for l in loops]
        n = len(loops[0])
        for i in range(len(ids) - 1):
            for k in range(n if closed else n - 1):
                j = (k + 1) % n
                self.face([ids[i][k], ids[i][j], ids[i + 1][j], ids[i + 1][k]], tone[i] if isinstance(tone, list) else tone)
        first, last = (tone[0], tone[-1]) if isinstance(tone, list) else (tone, tone)
        if cap0:
            self.face(ids[0][::-1], first)
        if cap1:
            self.face(ids[-1], last)
        return ids

    def lathe(self, profile, n, tone, base=(0, 0, 0), axis=(0, 0, 1), cap0=False, cap1=False, phase=0.0):
        """profile: (radius, height) pairs along the axis; radius 0 closes to a point."""
        base, axis = Vector(base), Vector(axis).normalized()
        u = Vector((1, 0, 0)) if abs(axis.x) < 0.9 else Vector((0, 1, 0))
        u = (u - axis * u.dot(axis)).normalized()
        w = axis.cross(u)
        loops = []
        for r, h in profile:
            loops.append([base + axis * h + (u * math.cos(2 * math.pi * k / n + phase) + w * math.sin(2 * math.pi * k / n + phase)) * r
                          for k in range(n)])
        return self.loft(loops, tone, cap0, cap1)

    def ball(self, centre, r, n, rows, tone, axis=(0, 0, 1)):
        a = [math.pi * i / rows for i in range(rows + 1)]
        self.lathe([(max(math.sin(x), 1e-4) * r, -math.cos(x) * r) for x in a], n, tone, centre, axis)

    def ring(self, centre, r0, r1, half, n, axis, tone, edge=None):
        """Flat band between two radii; the rims take the edge tone."""
        e = edge or tone
        self.lathe([(r0, -half), (r1, -half), (r1, half), (r0, half), (r0, -half)], n, [tone, e, tone, e], centre, axis)

    def plate(self, outline, holes, depth, tone, matrix, edge=None, bevel=0.0):
        """Extrude a 2D outline (x, z) with holes to +-depth/2; bevel shrinks the faces toward each hole-free edge."""
        bm = bmesh.new()
        for loop in [outline] + holes:
            vs = [bm.verts.new((x, 0, z)) for x, z in loop]
            for i in range(len(vs)):
                bm.edges.new((vs[i], vs[(i + 1) % len(vs)]))
        bmesh.ops.triangle_fill(bm, use_beauty=True, use_dissolve=False, edges=bm.edges[:], normal=(0, -1, 0))
        bm.verts.index_update()
        flat = [v.co.copy() for v in bm.verts]
        tri = [[v.index for v in f.verts] for f in bm.faces]
        bm.free()
        front = self.add([matrix @ Vector((p.x, -depth / 2, p.z)) for p in flat])
        back = self.add([matrix @ Vector((p.x, depth / 2, p.z)) for p in flat])
        for t in tri:
            self.face([front[i] for i in t], tone)
            self.face([back[i] for i in reversed(t)], tone)
        at = 0
        for loop in [outline] + holes:
            for i in range(len(loop)):
                a, b = at + i, at + (i + 1) % len(loop)
                self.face([front[a], front[b], back[b], back[a]], edge or tone)
            at += len(loop)

    def block(self, size, bevel, tone, matrix, end=None):
        """Box chamfered on all edges. end: tones of the low and high z faces."""
        e0, e1 = end or (tone, tone)
        x, y, z = (s / 2 for s in size)
        b = bevel
        o = lambda q: [(x - q, -y, 0), (x, -y + q, 0), (x, y - q, 0), (x - q, y, 0), (-x + q, y, 0), (-x, y - q, 0), (-x, -y + q, 0), (-x + q, -y, 0)]
        loops = []
        for h, k in ((-z, 1), (-z + b, 0), (z - b, 0), (z, 1)):
            s = (1 - b * k / x, 1 - b * k / y)
            loops.append([matrix @ Vector((px * s[0], py * s[1], h)) for px, py, _ in o(b)])
        self.loft(loops, [e0, tone, e1], True, True)

    def build(self, smooth_angle=40):
        me = bpy.data.meshes.new(self.name)
        me.from_pydata(self.v, [], self.f)
        at = me.attributes.new("tone", "INT", "FACE")
        at.data.foreach_set("value", [NAMES.index(t) for t in self.t])
        ob = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(ob)
        bm = bmesh.new()
        bm.from_mesh(me)
        bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0004)
        bmesh.ops.dissolve_degenerate(bm, edges=bm.edges, dist=0.0002)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        for e in bm.edges:
            e.smooth = len(e.link_faces) == 2 and e.calc_face_angle(0) < math.radians(smooth_angle)
        for f in bm.faces:
            f.smooth = True
        bmesh.ops.triangulate(bm, faces=bm.faces)
        bm.to_mesh(me)
        bm.free()
        ob["bone"] = self.bone
        return ob


# ---------------------------------------------------------------- unwrap and paint
def unwrap(objs, margin=0.003, angle=60, scale=None):
    """One shared atlas for all objects. scale: {name: factor} gives small, important parts more pixels."""
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs:
        if not o.data.uv_layers:
            o.data.uv_layers.new()
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.mode_set(mode="EDIT")
    bpy.ops.mesh.select_all(action="SELECT")
    bpy.ops.uv.smart_project(angle_limit=math.radians(angle), island_margin=margin)
    bpy.ops.object.mode_set(mode="OBJECT")
    if scale:
        for o in objs:
            k = scale.get(o.name, 1)
            for d in o.data.uv_layers.active.data:
                d.uv = d.uv * k
        bpy.ops.object.mode_set(mode="EDIT")
        bpy.ops.mesh.select_all(action="SELECT")
        bpy.ops.uv.select_all(action="SELECT")
        bpy.ops.uv.pack_islands(margin=margin, rotate=True, scale=True)
        bpy.ops.object.mode_set(mode="OBJECT")


def raster(p2, w, h):
    x0, y0 = np.floor(p2.min(0)).astype(int)
    x1, y1 = np.ceil(p2.max(0)).astype(int)
    x0, x1, y0, y1 = max(x0, 0), min(x1, w - 1), max(y0, 0), min(y1, h - 1)
    if x1 < x0 or y1 < y0:
        return None
    gx, gy = np.meshgrid(np.arange(x0, x1 + 1) + 0.5, np.arange(y0, y1 + 1) + 0.5)
    a, b, c = p2
    den = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1])
    if abs(den) < 1e-9:
        return None
    w0 = ((b[1] - c[1]) * (gx - c[0]) + (c[0] - b[0]) * (gy - c[1])) / den
    w1 = ((c[1] - a[1]) * (gx - c[0]) + (a[0] - c[0]) * (gy - c[1])) / den
    bar = np.stack([w0, w1, 1 - w0 - w1], -1)
    inside = bar.min(-1) >= -0.03
    if not inside.any():
        return None
    ys, xs = np.nonzero(inside)
    return ys + y0, xs + x0, bar[inside]


def noise(p, scale, seed):
    g = np.random.default_rng(seed).random((32, 32, 32))
    q = p * scale + 11.7
    i = np.floor(q).astype(int)
    f = q - i
    f = f * f * (3 - 2 * f)
    out = 0
    for dx in (0, 1):
        for dy in (0, 1):
            for dz in (0, 1):
                w = 1
                for ax, dd in enumerate((dx, dy, dz)):
                    w = w * (f[..., ax] if dd else 1 - f[..., ax])
                out = out + w * g[(i[..., 0] + dx) % 32, (i[..., 1] + dy) % 32, (i[..., 2] + dz) % 32]
    return out


def paint(P, N, tone, height):
    """Hand-painted look for faces no sheet shows: sky light, soft blotches, darker toward the floor."""
    out, glow = np.zeros((len(P), 3)), np.zeros(len(P))
    blot = noise(P, 5 / height * 3, 4) * 0.6 + noise(P, 14 / height * 3, 5) * 0.4
    lit = np.clip(0.42 + 0.34 * N[:, 2] - 0.16 * N[:, 1] + (blot - 0.5) * 1.3, 0, 1)
    for i, name in enumerate(NAMES):
        m = tone == i
        if m.any():
            lo, mid, hi, g = TONES[name]
            t = lit[m][:, None]
            out[m] = np.where(t < 0.5, hexc(lo) + (hexc(mid) - hexc(lo)) * t * 2, hexc(mid) + (hexc(hi) - hexc(mid)) * (t * 2 - 1))
            glow[m] = g
    return out, glow


class View:
    """A sheet view. d: direction to the camera, r: image right. to_px maps studs to pixels (row 0 = bottom)."""

    def __init__(self, img, d, r, to_px):
        self.img, self.d, self.r, self.to_px = img, np.array(d, float), np.array(r, float), to_px
        self.skip = ()

    def shadow(self, meshes):
        h, w = self.img.shape[:2]
        self.depth, self.ids = np.full((h, w), -1e9), np.full((h, w), -1)
        for k, (co, T, *_) in enumerate(meshes):
            px, along = self.to_px(co @ self.r, co[:, 2]), co @ self.d
            for tri in T:
                hit = raster(px[tri], w, h)
                if hit:
                    y, x, b = hit
                    z = b @ along[tri]
                    near = z > self.depth[y, x]
                    self.depth[y[near], x[near]], self.ids[y[near], x[near]] = z[near], k


DIRS = {"front": ((0, -1, 0), (1, 0, 0)), "back": ((0, 1, 0), (-1, 0, 0)), "right": ((-1, 0, 0), (0, -1, 0)), "left": ((1, 0, 0), (0, 1, 0))}


def geometry(ob):
    me = ob.data
    me.calc_loop_triangles()
    T = np.array([t.vertices for t in me.loop_triangles])
    L = np.array([t.loops for t in me.loop_triangles])
    co = np.array([ob.matrix_world @ v.co for v in me.vertices])
    cn = np.array([c.vector for c in me.corner_normals])
    uv = np.array([d.uv for d in me.uv_layers.active.data]) if me.uv_layers else None
    tone = np.zeros(len(me.polygons), int)
    if "tone" in me.attributes:
        me.attributes["tone"].data.foreach_get("value", tone)
    return co, T, L, cn, uv, tone[[t.polygon_index for t in me.loop_triangles]]


CUSTOM = {}  # object name -> function(points) giving (colour, mask) that replaces the sheet projection where mask is true

ONLY = []  # (function(points) -> mask, view names): those points are painted from these views alone
REPAIR = []  # function(points, colours) -> mask of stray paint; it takes the nearest colour that is not stray


def bake(jobs, size, height, glows, warm=None, tol=0.03, power=4):
    """jobs: list of (objects, {name: View} or None, painted tone names). Returns colour and emissive arrays.
    glows: (x, y, z, radius) spheres inside which bright, warm pixels light up."""
    colour, emis = np.zeros((size, size, 3)), np.zeros((size, size))
    used = np.zeros((size, size), bool)
    for objs, views, painted in jobs:
        geo = [geometry(o) for o in objs]
        for v in (views or {}).values():
            v.shadow(geo)
        # the right side is painted from the mirrored left sheet, so it must match the mirrored part there
        index = {o.name: i for i, o in enumerate(objs)}
        swap = lambda n: n.replace("Left", "#").replace("Right", "Left").replace("#", "Right")
        for me_i, (co, T, L, cn, uv, tone) in enumerate(geo):
            name = objs[me_i].name
            ys, xs, P, N, K = [], [], [], [], []
            for t, l, k in zip(T, L, tone):
                hit = raster(uv[l] * size, size, size)
                if hit:
                    y, x, b = hit
                    ys.append(y), xs.append(x), P.append(b @ co[t]), N.append(b @ cn[l]), K.append(np.full(len(y), k))
            ys, xs, P, N, K = (np.concatenate(a) for a in (ys, xs, P, N, K))
            N /= np.linalg.norm(N, axis=1, keepdims=True) + 1e-9
            rgb, glow = paint(P, N, K, height)
            if views:
                by_sheet = ~np.isin(K, [NAMES.index(n) for n in painted])
                p, n = P[by_sheet], N[by_sheet]
                total, weight = np.zeros((len(p), 3)), np.zeros((len(p), 1))
                spare, spare_w = np.zeros((len(p), 3)), np.zeros((len(p), 1))
                for key, v in views.items():
                    if any(q in name for q in v.skip):
                        continue
                    h, w = v.img.shape[:2]
                    px = v.to_px(p @ v.r, p[:, 2])
                    xi, yi = np.clip(px[:, 0], 0, w - 1).astype(int), np.clip(px[:, 1], 0, h - 1).astype(int)
                    c = v.img[yi, xi, :3]
                    seen = ((p @ v.d) >= v.depth[yi, xi] - tol * height)[:, None]
                    if getattr(v, "mirrored", False) and name.startswith("Body_"):
                        seen = seen & (views["left"].ids[yi, xi] == index.get(swap(name), -2))[:, None]
                    allow = np.ones((len(p), 1))
                    for test, names in ONLY:
                        if key not in names:
                            allow[test(p)] = 0
                    q = np.clip(n @ v.d, 0, 1)[:, None] ** power * seen * allow
                    total, weight = total + c * q, weight + q
                    q = (np.abs(n @ v.d)[:, None] ** power + 0.02) * (allow + 1e-4)
                    spare, spare_w = spare + c * q, spare_w + q
                col = np.where(weight > 0.02, total / np.maximum(weight, 1e-6), spare / spare_w)
                good, bad = np.nonzero(weight[:, 0] > 0.12)[0][::3], np.nonzero(weight[:, 0] <= 0.02)[0]
                if len(good) and len(bad):
                    tree = KDTree(len(good))
                    for k, i in enumerate(good):
                        tree.insert(p[i], k)
                    tree.balance()
                    for i in bad:
                        col[i] = col[good[tree.find(p[i])[1]]]
                for test in REPAIR:
                    bad = test(p, col)
                    good = np.nonzero(~bad)[0][::3]
                    tree = KDTree(len(good))
                    for k, i in enumerate(good):
                        tree.insert(p[i], k)
                    tree.balance()
                    for i in np.nonzero(bad)[0]:
                        col[i] = col[good[tree.find(p[i])[1]]]
                if name in CUSTOM:
                    c, m = CUSTOM[name](p)
                    col[m] = c[m]
                r, g, b = col[:, 0], col[:, 1], col[:, 2]
                cyan = np.clip((b - 0.74) * 6, 0, 1) * np.clip((b - r - 0.22) * 7, 0, 1)
                amber = np.clip((r - 0.62) * 5, 0, 1) * np.clip((r - b - 0.35) * 6, 0, 1)
                white = np.clip((np.minimum(r, g) - 0.72) * 5, 0, 1)
                lit = np.zeros(len(p))
                for x, y, z, rad, kind in glows:  # soft-edged spheres; kind says which pixels light up inside
                    near = np.clip((rad - np.linalg.norm(p - [x, y, z], axis=1)) / (0.25 * rad), 0, 1)
                    pick = {"ice": np.clip((b - 0.55) * 3, 0, 1), "cyan": cyan * 0.8, "amber": amber, "faint": cyan * 0.35}[kind]
                    lit = np.maximum(lit, pick * near)
                rgb[by_sheet], glow[by_sheet] = col, lit
            colour[ys, xs], emis[ys, xs], used[ys, xs] = rgb, glow, True
    for _ in range(8):
        for ax, st in ((0, 1), (0, -1), (1, 1), (1, -1)):
            src = np.roll(used, st, ax) & ~used
            colour[src], emis[src] = np.roll(colour, st, ax)[src], np.roll(emis, st, ax)[src]
            used |= src
    return colour, np.repeat(emis[..., None], 3, 2)


def load(path):
    img = bpy.data.images.load(path)
    w, h = img.size
    px = np.empty(w * h * 4, np.float32)
    img.pixels.foreach_get(px)
    bpy.data.images.remove(img)
    return px.reshape(h, w, 4)


# ---------------------------------------------------------------- rig
def armature(name, bones):
    """bones: (name, head, tail, parent) in order."""
    arm = bpy.data.armatures.new(name)
    rig = bpy.data.objects.new(name, arm)
    bpy.context.scene.collection.objects.link(rig)
    bpy.context.view_layer.objects.active = rig
    bpy.ops.object.mode_set(mode="EDIT")
    for n, h, t, p in bones:
        b = arm.edit_bones.new(n)
        b.head, b.tail = h, t
        if p:
            b.parent = arm.edit_bones[p]
    bpy.ops.object.mode_set(mode="OBJECT")
    for b in rig.pose.bones:
        b.rotation_mode = "XYZ"
    return rig


def bind(ob, rig, bone=None):
    if bone:
        ob.vertex_groups.clear()
        ob.vertex_groups.new(name=bone).add(range(len(ob.data.vertices)), 1.0, "REPLACE")
    ob.parent = rig
    ob.modifiers.new("Armature", "ARMATURE").object = rig
