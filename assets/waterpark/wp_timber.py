"""Shared timber, rope, stone and animation helpers for built structures."""
from wp_terrain import *
V, T, R = Vector, Matrix.Translation, Matrix.Rotation
CM = "COLLISION_MESHES"
YF = lambda side: R(math.radians(-90 * side), 4, "X")       # local Z -> outwards on that Y side
# ---- shared timber helpers
def sweep(p, pts, h, d, mat, xf=Matrix(), drop=0):
    """Continuous squared timber along points in the XZ plane; h across the curve, d along Y; top sits `drop` under the points."""
    t = bmesh.new(); rings = []
    for i, q in enumerate(pts):
        q = V(q); a, b = V(pts[max(i - 1, 0)]), V(pts[min(i + 1, len(pts) - 1)]); g = (b - a).normalized(); n = V((-g.z, 0, g.x)); c = .14
        rings.append([t.verts.new(q + n * u + V((0, v, 0))) for u, v in ((-drop - h, -d / 2 + c), (-drop - h + c, -d / 2), (-drop - c, -d / 2), (-drop, -d / 2 + c), (-drop, d / 2 - c), (-drop - c, d / 2), (-drop - h + c, d / 2), (-drop - h, d / 2 - c))])
    for a, b in zip(rings, rings[1:]): [t.faces.new((a[i], a[(i + 1) % 8], b[(i + 1) % 8], b[i])) for i in range(8)]
    t.faces.new(rings[0]); t.faces.new(rings[-1]); bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, xf, 0)
def tube(p, pts, r, mat, xf=Matrix(), segs=6):
    for a, b in zip(pts, pts[1:]):
        a, b = V(a), V(b); d = b - a; p.lathe([(0, -r * .3), (r, 0), (r, d.length), (0, d.length + r * .3)], mat, xf @ T(a) @ d.to_track_quat("Z", "Y").to_matrix().to_4x4(), segs)
def ring(p, r, xf, mat="WP_Rope", n=3, w=.32, segs=12, th=.3):
    for i in range(n):
        z = (i - (n - 1) / 2) * w; p.lathe([(r - .05, z - w / 2), (r + th * .6, z - w / 2), (r + th, z), (r + th * .6, z + w / 2), (r - .05, z + w / 2)], mat, xf, segs)
def sag(a, b, s, n=6): a, b = V(a), V(b); return [a.lerp(b, i / n) - V((0, 0, 4 * s * (i / n) * (1 - i / n))) for i in range(n + 1)]
def plate(p, xf, w=2.4, h=2.4, mat="WP_Gold", k=2):
    """Square bracket plate facing local +Z, with rivets."""
    p.box((w, h, .4), mat, xf @ T((0, 0, .15)), .12)
    for x in (-1, 1):
        for y in ((-1, 1) if k == 2 else (0,)): p.stud(mat, xf @ T((x * w * .28, y * h * .28, .35)), .36, .26, 8)
def post(p, x, y, z0, z1, w=1.2, cap="WP_Gold", mat="WP_Wood"):
    p.box((w, w, z1 - z0), mat, T((x, y, (z0 + z1) / 2)))
    if cap: p.box((w + .5, w + .5, .7), cap, T((x, y, z1 + .2)), .14)
def hexa(p, lo, hi, th, mat, xf=Matrix()):
    """Board between a lower edge and an upper edge (two points each), th thick downwards."""
    t = bmesh.new(); a = [t.verts.new(q) for q in (*lo, *hi[::-1])]; b = [t.verts.new(V(q) - V((0, 0, th))) for q in (*lo, *hi[::-1])]
    t.faces.new(a); t.faces.new(b[::-1]); [t.faces.new((a[i], b[i], b[(i + 1) % 4], a[(i + 1) % 4])) for i in range(4)]
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, xf, 0)
def raw(p, name, parent=None):
    o = p.object(name + "_COL", CM, parent); o.data.materials.clear(); o.display_type = "WIRE"; o.hide_render = True; return o
def pier(p, h, xf=Matrix()):
    """Studded stone pillar standing on z = 0."""
    p.box((7, 6.2, 2), "WP_Stone", xf @ T((0, 0, 1)), .35)
    n = max(2, round((h - 3.4) / 3.2)); hh = (h - 3.4) / n
    for i in range(n): k = 5.6 - 1.1 * i / max(n - 1, 1); p.box((k, k * .92, hh + .1), "WP_Stone", xf @ T((0, 0, 2 + hh * (i + .5))), .4)
    p.box((5.6, 5.2, 1.4), "WP_Stone", xf @ T((0, 0, h - .7)), .3)
    for x in (-1, 1):
        for y in (-1, 1): p.stud("WP_Stone", xf @ T((x * 2.95, y * 2.6, 2)), .42, .32, 8)
    for i in range(n):
        for sd in (-1, 1):
            k = (5.6 - 1.1 * i / max(n - 1, 1)) * .46
            for x in (-1.1, 1.1) if i % 2 == 0 else (): p.stud("WP_Stone", xf @ T((x, sd * k, 2 + hh * (i + .5))) @ YF(sd), .42, .3, 8)
def sway(o, axis, deg, phase, cycles=3):
    """Gentle looping swing about one local axis, 360 frames."""
    base = o.rotation_euler[axis]
    for i in range(cycles * 4 + 1):
        o.rotation_euler[axis] = base + math.radians(deg) * math.sin(math.pi / 2 * i + phase); o.keyframe_insert("rotation_euler", index=axis, frame=1 + i * LOOP / (cycles * 4))
    o.animation_data.action.name = o.name + "_SWAY"
def link(o, name, coll, parent, loc, rot=(0, 0, 0)):
    c = bpy.data.objects.new(name, o.data); c.location, c.rotation_euler, c.parent = loc, rot, parent; bpy.data.collections[coll].objects.link(c); return c
def log(p, a, b, r, mat, segs=12):
    a, b = V(a), V(b); d = b - a; m = T(a) @ d.to_track_quat("Z", "Y").to_matrix().to_4x4(); L = d.length
    p.lathe([(r - .14, 0), (r, .14), (r, L - .14), (r - .14, L)], mat, m, segs)
    for z, rr in ((0, r - .14), (L, r - .14)): s = -1 if z == 0 else 1; p.lathe([(rr, z), (rr * .55, z + s * .05), (0, z + s * .05)], "WP_LogEnd", m, segs)
