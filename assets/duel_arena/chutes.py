"""Chute lofting (first taken from assets/waterpark/build_slides.py, which saves waterpark files when imported)."""
import math
import bmesh
from mathutils import Vector, Matrix

Z1 = Vector((0, 0, 1))
VREP = 24.0


def frames(pts, bank):
    out = []
    for i, q in enumerate(pts):
        t = (pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized()
        s = t.cross(Z1).normalized()
        u = s.cross(t)
        b = bank[i]
        out.append((q, t, s * math.cos(b) - u * math.sin(b), u * math.cos(b) + s * math.sin(b)))
    return out


def profile(r, th, a, n):
    """Chute cross-section (across, up): inner surface then outer, bottom of the inside at (0, 0)."""
    A = [math.radians(-a + 2 * a * i / n) for i in range(n + 1)]
    return [(r * math.sin(x), r - r * math.cos(x)) for x in A] + [((r + th) * math.sin(x), r - (r + th) * math.cos(x)) for x in A[::-1]]


def loft(p, F, prof, mat, flare=None):
    """Sweep the cross-section along the frames; flare[i] widens the section of frame i."""
    t = bmesh.new()
    flare = flare or [1.0] * len(F)
    L = [[t.verts.new(q + s * (a * k) + u * (b * k)) for a, b in prof] for (q, _, s, u), k in zip(F, flare)]
    n = len(prof)
    for a, b in zip(L, L[1:]):
        for i in range(n):
            t.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
    h = n // 2
    for r in (L[0], L[-1]):
        for i in range(h - 1):
            t.faces.new((r[i], r[i + 1], r[n - 2 - i], r[n - 1 - i]))
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    p._add(t, mat, Matrix(), 0)


def water_strip(p, F, r, angles, flare=None, gap=.35, mat="Fall"):
    """Sheet of water over the chute bottom, a fixed gap above it, on the same frames and angles as the chute."""
    uv = p.uv
    if mat not in p.mats:
        p.mats.append(mat)
    mi = p.mats.index(mat)
    flare = flare or [1.0] * len(F)
    s_, rows = 0, []
    for i, (q, t, s, u) in enumerate(F):
        if i:
            s_ += (q - F[i - 1][0]).length
        k = flare[i]
        rows.append((s_, [p.bm.verts.new(q + s * (k * (r - gap) * math.sin(x)) + u * (k * r - k * (r - gap) * math.cos(x))) for x in angles]))
    n = len(angles) - 1
    for (sa, A), (sb, B) in zip(rows, rows[1:]):
        for k in range(n):
            f = p.bm.faces.new((A[k], A[k + 1], B[k + 1], B[k]))
            f.smooth, f.material_index = True, mi
            for l, (kk, ss) in zip(f.loops, ((k, sa), (k + 1, sa), (k + 1, sb), (k, sb))):
                l[uv].uv = (kk / n * .34, -ss / VREP)
