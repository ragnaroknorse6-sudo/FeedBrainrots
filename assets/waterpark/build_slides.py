"""Stage 4: slide towers and slides (PDF page 7), donut tube (page 8), diving platform (page 9). Fronts face -Y; z = 0 is the lawn, water is at -4."""
import sys, os, math, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wp_timber import *
WA = "WATER_ACTIVITIES"; Z1 = V((0, 0, 1)); D = 32.0; WATER = -4.0; BEDZ = -11.0
SR, TH = 3.4, .38                                      # chute inner radius and wall


# ---- chutes
def frames(pts, bank):
    out = []
    for i, q in enumerate(pts):
        t = (pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized(); s = t.cross(Z1).normalized(); u = s.cross(t); b = bank[i]
        out.append((q, t, s * math.cos(b) - u * math.sin(b), u * math.cos(b) + s * math.sin(b)))
    return out
def profile(r, th, a, n):
    A = [math.radians(-a + 2 * a * i / n) for i in range(n + 1)]
    return [(r * math.sin(x), r - r * math.cos(x)) for x in A] + [((r + th) * math.sin(x), r - (r + th) * math.cos(x)) for x in A[::-1]]
def loft(p, F, prof, mat):
    t = bmesh.new(); L = [[t.verts.new(q + s * a + u * b) for a, b in prof] for q, _, s, u in F]; n = len(prof)
    for a, b in zip(L, L[1:]): [t.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i])) for i in range(n)]
    h = n // 2
    for r in (L[0], L[-1]): [t.faces.new((r[i], r[i + 1], r[n - 2 - i], r[n - 1 - i])) for i in range(h - 1)]
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, Matrix(), 0)
def water_strip(p, F, a=46, n=6):
    """Thin sheet of water in the bottom of a chute; V runs down the flow so it scrolls downhill."""
    uv = p.uv; mat = "WP_Fall"; p.mats.append(mat); mi = p.mats.index(mat); s_ = 0; rows = []
    for i, (q, t, s, u) in enumerate(F):
        if i: s_ += (q - F[i - 1][0]).length
        rows.append((s_, [p.bm.verts.new(q + s * ((SR - .12) * math.sin(x)) + u * (SR - (SR - .12) * math.cos(x))) for x in [math.radians(-a + 2 * a * k / n) for k in range(n + 1)]]))
    for (sa, A), (sb, B_) in zip(rows, rows[1:]):
        for k in range(n):
            f = p.bm.faces.new((A[k], A[k + 1], B_[k + 1], B_[k])); f.smooth, f.material_index = True, mi
            for l, (kk, ss) in zip(f.loops, ((k, sa), (k + 1, sa), (k + 1, sb), (k, sb))): l[uv].uv = (kk / n * .34, -ss / VREP)
def slide(ID, F, root, tube=False, plain=False, per=5):
    """Sections in alternating colours, bolted together at raised flanges; open lip at the end."""
    p = Part(); op, full = profile(SR, TH, 97, 10), profile(SR, TH, 180, 20); n = len(F); k = 0; last = n - 1 - (4 if tube else 0)
    cuts = list(range(0, last, per)); cuts = cuts[:-1] if last - cuts[-1] < 3 else cuts; cuts += [last] + ([n - 1] if tube else [])
    for a, b in zip(cuts, cuts[1:]):
        closed = tube and b <= last; loft(p, F[a:b + 1], full if closed else op, "WP_SlideTeal" if plain or k % 2 == 0 else "WP_Yellow"); k += 1
    for c in cuts:
        q, t, s, u = F[c]; closed = tube and c <= last; e = [(q - t * .28, t, s, u), (q + t * .28, t, s, u)]
        r = profile(SR + TH - .05, .42, 180 if closed else 97, 20 if closed else 10); d = TH - .05       # same centre as the chute
        loft(p, e, [(x, y - d) for x, y in r], "WP_SlideTeal" if plain or tube else "WP_Yellow")
        if 0 < c < n - 1:
            for g in (-78, -40, 40, 78): x = math.radians(g); w = (s * math.sin(x) - u * math.cos(x)); p.stud("WP_Steel", T(q + u * SR + w * (SR + TH + .3)) @ w.to_track_quat("Z", "Y").to_matrix().to_4x4(), .26, .2, 6)
    o = p.object(ID, WA, root)
    p = Part(); water_strip(p, F); p.object(ID + "_WATER", WA, root)
    p = Part(); G = F[::2] + ([F[-1]] if (n - 1) % 2 else []); loft(p, G, profile(SR, .5, 97 if not tube else 180, 6 if not tube else 10), "WP_Steel"); raw(p, ID, root)
    return o
smooth = lambda k: k * k * (3 - 2 * k)
def ease(k, e=.1):                                      # constant slope with soft ends
    v = 1 / (1 - e); return v * k * k / (2 * e) if k < e else 1 - v * (1 - k) ** 2 / (2 * e) if k > 1 - e else v * (k - e / 2)
def straight_path():
    n = 24; pts = [V((0, -7.4, D + .3))] + [V((0, -9.5 - 32.5 * k / n, D + .3 - (D + .3 - WATER - .45) * smooth(k / n))) for k in range(n + 1)]; return frames(pts, [0] * len(pts))
SC, SRAD = V((23, -6, 0)), 9.0                          # spiral centre and radius
def spiral_xy(sx):
    q = [(x, 3.0, 0) for x in (7.4, 11, 15, 19)]; n = 50
    q += [(SC.x + SRAD * math.sin(math.radians(a)), SC.y + SRAD * math.cos(math.radians(a)), 1 if 20 < a < 430 else .5) for a in np.linspace(0, 450, n + 1)]
    q += [(SC.x + SRAD, SC.y - d, 0) for d in (4, 8, 12, 16, 20, 24, 28, 32, 36)]
    return [(sx * a, b, c) for a, b, c in q]
def spiral_path(sx=1):
    q = spiral_xy(sx); s = [0.0]
    for a, b in zip(q, q[1:]): s.append(s[-1] + math.dist(a[:2], b[:2]))
    pts = [V((a, b, D + .3 - (D + .3 - WATER - .45) * ease(k / s[-1]))) for (a, b, _), k in zip(q, s)]; w = np.convolve(np.pad([c for *_, c in q], 3, mode="edge"), np.ones(7) / 7, "valid")
    return frames(pts, [sx * math.radians(26) * float(x) for x in w])
def foot(p, x, y, z=0.0, w=3.2):
    p.box((w, w, 1.9), "WP_Stone", T((x, y, z + .75)), .3); [p.stud("WP_Stone", T((x + a, y + b, z + 1.7)), .34, .28, 8) for a in (-w * .36, w * .36) for b in (-w * .36, w * .36)]
def spiral_supports(ID, F, sx, root):
    """Posts stand outside the coil and reach in under every pass, so nothing crosses the ride."""
    p = Part(); xy = [(f[0].x, f[0].y) for f in F]; c = Part()
    for ang in (45, -90, -150, 135):
        d = V((sx * math.cos(math.radians(ang)), math.sin(math.radians(ang)), 0)); C = V((sx * SC.x, SC.y, 0)); b = C + d * (SRAD + 5.2); hits = []
        for i, f in enumerate(F[4:55], 4):
            v = V((f[0].x, f[0].y, 0)) - C
            if v.normalized().dot(d) > .994 and (not hits or i - hits[-1] > 8): hits.append(i)
        top = max(F[i][0].z for i in hits) - .6; foot(p, b.x, b.y); p.box((1.5, 1.5, top), "WP_Wood", T((b.x, b.y, top / 2 + .4))); p.box((2, 2, .7), "WP_Gold", T((b.x, b.y, top + .6)), .12); c.box((1.7, 1.7, top), "WP_Wood", T((b.x, b.y, top / 2)), 0)
        for i in hits:
            q = F[i][0]; z = q.z - TH - 1.0; e = C + d * (SRAD + .3); p.beam((b.x, b.y, z), (e.x, e.y, z), 1.0, 1.0, "WP_Wood", up=V((-d.y, d.x, 0))); p.beam((b.x, b.y, z - 3.6), (b.x - d.x * 3.6, b.y - d.y * 3.6, z - .3), .7, .7, "WP_WoodDark", up=V((-d.y, d.x, 0)))
            p.box((2.6, 2.0, .8), "WP_Steel", T((e.x, e.y, z + .55)) @ R(math.atan2(d.y, d.x), 4, "Z"), .12)
    under(p, c, F, [(sx * (SC.x + SRAD), -14.0, 0), (sx * (SC.x + SRAD), -31.0, BEDZ)], (1, 0)); p.object(ID + "_SUPPORTS", WA, root); raw(c, ID + "_SUPPORTS", root)
def under(p, c, F, spots, across):
    """Two-legged trestles straight below a chute."""
    for x, y, z0 in spots:
        run = [f[0] for f in F if abs(f[0].x - x) < .5]; q1, q2 = next((a, b) for a, b in zip(run, run[1:]) if a.y >= y >= b.y)      # straight part right above
        g = (q1.z - q2.z) / (q1.y - q2.y); top = q2.z + g * (y - q2.y) - TH * math.sqrt(1 + g * g) - .7 * g - .62
        for s in (-1, 1):
            a = V((x + across[0] * s * 3.0, y + across[1] * s * 3.0, z0)); foot(p, a.x, a.y, z0, 2.8); p.beam(a + V((0, 0, 1)), (x + across[0] * s * 2.2, y + across[1] * s * 2.2, top), 1.2, 1.2, "WP_Wood", up=V((-across[1], across[0], 0))); c.box((1.4, 1.4, top - z0), "WP_Wood", T((a.x, a.y, (top + z0) / 2)), 0)
        p.box((6.4 if across[0] else 1.3, 1.3 if across[0] else 6.4, 1.1), "WP_WoodDark", T((x, y, top)), .14)
        if top - z0 > 9:
            for s in (-1, 1): p.beam((x - s * across[0] * 2.8, y - s * across[1] * 2.8, z0 + 3), (x + s * across[0] * 2.3, y + s * across[1] * 2.3, top - 2), .8, .8, "WP_WoodDark", up=V((-across[1], across[0], 0)))
def straight_supports(ID, F, root):
    p, c = Part(), Part(); under(p, c, F, [(0, -17.5, 0), (0, -25, 0), (0, -37, BEDZ)], (1, 0)); p.object(ID + "_SUPPORTS", WA, root); raw(c, ID + "_SUPPORTS", root)


# ---- timber towers
def deck(p, c, x0, x1, y0, y1, z, hatch=None, w=2.0):
    """Planks along X on two edge beams; top surface at z + .25."""
    n = round((y1 - y0) / w)
    for i in range(n):
        a, b = y0 + (y1 - y0) * i / n, y0 + (y1 - y0) * (i + 1) / n; m = (a + b) / 2; mat = "WP_WoodDark" if i % 4 == 2 else "WP_Wood"
        runs = [(x0, x1)] if not hatch or b <= hatch[2] + .01 or a >= hatch[3] - .01 else [(x0, hatch[0]), (hatch[1], x1)]
        for u, v in runs:
            if v - u > .3: p.box((v - u, b - a - .12, .7), mat, T(((u + v) / 2, m, z - .1)), .1); c.box((v - u, b - a, 1), mat, T(((u + v) / 2, m, z - .25)), 0)
    for y in (y0 + .6, y1 - .6): p.box((x1 - x0, 1.2, 1.5), "WP_Wood", T(((x0 + x1) / 2, y, z - 1.15)))
    for x in (x0 + .6, x1 - .6): p.box((1.2, y1 - y0 - .4, 1.3), "WP_Wood", T((x, (y0 + y1) / 2, z - 1.2)))
def rail(p, c, a, b, mat, h=4.4, ends=(True, True)):
    """Railing between two deck points, level or along a stair."""
    a, b = V(a), V(b); d = b - a; L = V((d.x, d.y, 0)).length; f = V((-d.y, d.x, 0)).normalized()
    for z, t in ((h, .8), (1.2, .5)): p.beam(a + Z1 * (z - t / 2), b + Z1 * (z - t / 2), t, .8, mat, up=f, bevel=.1)
    n = max(1, round(L / 1.9))
    for i in range(1, n): q = a + d * i / n; p.box((.42, .42, h - 1.4), mat, T(q + Z1 * (h / 2 + .4)), 0)
    for q, k in ((a, ends[0]), (b, ends[1])):
        if k: post(p, q.x, q.y, q.z - .4, q.z + h + .2, 1.1, "WP_Gold")
    c.beam(a + Z1 * h / 2, b + Z1 * h / 2, h + .6, .9, mat, up=f, bevel=0)
def stairs(p, c, lo, hi, w, mat):
    """Closed-string stair: studded treads between two side boards, with railings."""
    lo, hi = V(lo), V(hi); d = hi - lo; f = V((d.x, d.y, 0)); L = f.length; f.normalize(); s = V((-f.y, f.x, 0)); n = round(d.z / 1.34); yaw = math.atan2(f.y, f.x)
    for i in range(n):
        q = lo + V((d.x, d.y, 0)) * (i + .5) / n + Z1 * (d.z * (i + 1) / n - .28); p.box((L / n + .5, w - .8, .56), "WP_WoodDark" if i % 4 == 2 else "WP_Wood", T(q) @ R(yaw, 4, "Z"), .1)
        for k in (-1, 1): p.stud("WP_Wood", T(q + s * k * (w / 2 - 1.3) + Z1 * .28) @ R(yaw, 4, "Z"), .34, .22, 8)
    for k in (-1, 1): p.beam(lo + s * k * (w / 2 - .3) + Z1 * .1, hi + s * k * (w / 2 - .3) - Z1 * .7, 2.0, .7, "WP_Wood", up=s); rail(p, c, lo + s * k * (w / 2 - .3) + Z1 * .5 + f * .6, hi + s * k * (w / 2 - .3) + Z1 * .3 - f * .2, mat, ends=(True, False))
    g = d.normalized().cross(s); g = g if g.z < 0 else -g; c.beam(lo + g * .5 + Z1 * .3, hi + g * .5 + Z1 * .3, 1, w, "WP_Wood", up=s, bevel=0)
def cross_brace(p, a, b, z0, z1, up):
    a, b = V(a), V(b); p.beam(a + Z1 * z0, b + Z1 * z1, .95, .8, "WP_Wood", up=up); p.beam(b + Z1 * z0, a + Z1 * z1, .95, .8, "WP_WoodDark", up=up)
def gable(p, hx, hy, Z, UP, trim, m0, c=None):
    """Gable roof with the ridge along local X; hx, hy are half sizes of the post frame."""
    OV, EX = hy + 3.6, hx + 3.4
    for y in (-hy, hy): p.box((2 * EX - 1, 1.4, 1.4), "WP_Wood", m0 @ T((0, y, Z)))
    for x in (-hx, hx):
        p.box((1.4, 2 * hy + 2, 1.4), "WP_Wood", m0 @ T((x, 0, Z + .1))); p.box((1.1, 1.1, UP - 1.6), "WP_Wood", m0 @ T((x, 0, Z + UP / 2 - .8)))
        for sy in (-1, 1): p.beam(m0 @ V((x, 0, Z + 1)), m0 @ V((x, sy * hy * .55, Z + UP * .42)), .8, .8, "WP_WoodDark", up=(m0.to_3x3() @ V((1, 0, 0))))
    e = 1.6 * UP / OV * 1.0
    for sd in (0, 1):
        m = m0 @ R(sd * math.pi, 4, "Z")
        if c: hexa(c, [(-EX, -OV, Z - e + .25), (EX, -OV, Z - e + .25)], [(-EX, 0, Z + UP - e), (EX, 0, Z + UP - e)], .6, "WP_Wood", m)
        for i in range(6): a, b = i / 6, min((i + 1.12) / 6, 1); hexa(p, [(-EX, -OV * (1 - a), Z + UP * a - e + .25), (EX, -OV * (1 - a), Z + UP * a - e + .25)], [(-EX, -OV * (1 - b), Z + UP * b - e - .1), (EX, -OV * (1 - b), Z + UP * b - e - .1)], .6, "WP_WoodDark" if i % 3 == 1 else "WP_Wood", m)
        for x in (-EX, EX): p.beam(m @ V((x, -OV - .5, Z - e - .5)), m @ V((x, .3, Z + UP - e + .3)), 1.4, 1.1, trim, up=(m.to_3x3() @ V((1, 0, 0))))
    p.box((2 * EX + 1.2, 1.7, .9), trim, m0 @ T((0, 0, Z + UP - e + .65)), .2); [p.stud(trim, m0 @ T((x, 0, Z + UP - e + 1.1)), .42, .34, 8) for x in np.arange(-EX + 1.5, EX, 3.9)]
def tower(ID, root, sx, front, railmat, trim):
    """Launch tower. sx = side the spiral leaves from; stairs climb on the other side. front = opening for the straight chute."""
    p, c = Part(2), Part(); H = 8.0
    for x in (-H, H):
        for y in (-H, H):
            foot(p, x, y, 0, 3.8); p.box((1.8, 1.8, D + 12.4), "WP_Wood", T((x, y, (D + 12.4) / 2 + .4))); c.box((1.8, 1.8, D + 12), "WP_Wood", T((x, y, D / 2 + 6)), 0)
            for z in (D / 2 - .4, D - 1.1): p.box((2.4, 2.4, 1.1), "WP_Gold", T((x, y, z)), .14)
    for z0, z1 in ((3, D / 2 - 1.6), (D / 2 + .8, D - 2.4)):
        for k in (-H, H): cross_brace(p, (-H, k, 0), (H, k, 0), z0, z1, V((0, 1, 0))); cross_brace(p, (k, -H, 0), (k, H, 0), z0, z1, V((1, 0, 0)))
    for k in (-H, H): p.box((2 * H, 1.2, 1.3), "WP_Wood", T((0, k, D / 2))); p.box((1.2, 2 * H, 1.3), "WP_Wood", T((k, 0, D / 2)))
    deck(p, c, -9.2, 9.2, -9.2, 9.2, D); gable(p, H, H, D + 13, 7.4, trim, R(math.pi / 2, 4, "Z"), c)
    q, z = Part(3), D + .25; o = 4.1
    if front: rail(q, c, (-H, -H, z), (-o, -H, z), railmat, ends=(False, True)); rail(q, c, (o, -H, z), (H, -H, z), railmat, ends=(True, False))
    else: rail(q, c, (-H, -H, z), (H, -H, z), railmat, ends=(False, False))
    rail(q, c, (-H, H, z), (H, H, z), railmat, ends=(False, False))
    rail(q, c, (sx * H, -H, z), (sx * H, 3 - o, z), railmat, ends=(False, True)); rail(q, c, (-sx * H, -H, z), (-sx * H, -.2, z), railmat, ends=(False, True))
    lx = -sx * 29.2; hz = D / 2                          # half-way landing, then a second flight up to the deck
    deck(p, c, lx - 4.2, lx + 4.2, -.2, 8.2, hz)
    for x in (lx - 3.4, lx + 3.4):
        for y in (.6, 7.4): foot(p, x, y, 0, 3); p.box((1.5, 1.5, hz - 1), "WP_Wood", T((x, y, hz / 2 + .2))); c.box((1.5, 1.5, hz - 1), "WP_Wood", T((x, y, hz / 2)), 0)
    cross_brace(p, (lx - 3.4, 7.4, 0), (lx + 3.4, 7.4, 0), 3, hz - 2.4, V((0, 1, 0))); e = -sx * 4.0
    rail(q, c, (lx + e, -.0, hz + .25), (lx + e, 7.8, hz + .25), railmat); rail(q, c, (lx + e, 7.8, hz + .25), (lx - e, 7.8, hz + .25), railmat, ends=(False, True))
    stairs(q, c, (lx, -16.4, 0), (lx, -.2, hz), 7.4, railmat); stairs(q, c, (lx + sx * 4.2, 4.0, hz), (-sx * 9.2, 4.0, D), 7.4, railmat)
    p.box((8.6, 3, 1.2), "WP_Stone", T((lx, -17.0, -.1)), .25)
    p.object(ID, WA, root); q.object(ID + "_STAIRS_RAILS", WA, root); raw(c, ID, root)
def new_root(ID, F=()):
    r = bpy.data.objects.new(ID + "_ROOT", None); r.empty_display_size = 5; bpy.data.collections[WA].objects.link(r)
    if F: r["rides"] = json.dumps({n: [list(f[0]) for f in G] for n, G in F.items()})
    return r
def dual():
    ID = "WATERPARK_SLIDE_TOWER_DUAL_V01"; A, S_ = straight_path(), spiral_path(1); I1, I2 = "WATERPARK_SLIDE_STRAIGHT_V01", "WATERPARK_SLIDE_SPIRAL_OPEN_V01"; r = new_root(ID, {I1: A, I2: S_})
    tower(ID, r, 1, True, "WP_Wood", "WP_Teal"); slide(I1, A, r, plain=True, per=6); straight_supports(I1, A, r); slide(I2, S_, r); spiral_supports(I2, S_, 1, r)
    return ({"Gable roof, teal trim": (-3, -10, D + 15), "Launch deck": (-6, -9.4, D), "Straight chute": (0, -24, 19), "Spiral slide": (32, -10, 26), "Landing": (-29, -.4, 15.4), "Cross brace": (-5, -8.5, 8), "Stone footing": (8, -10, 1), "Stairs": (-29, -9, 8)},
            {"Launch deck and railings": ((-2, -8, D + 3), (-.4, -1, .5), 24), "Chute, flange and bolts": ((32, -12, 21), (.2, -1, .5), 18), "Stairs and studs": ((-29, -10, 8), (-.6, -1, .5), 17), "Footing and post": ((-8, -9, 2), (-.5, -1, .4), 9), "Moving part: water": ((0, -20, 24), (-.3, -1, .8), 20), "Roof trim": ((-6, -11, D + 15), (-.5, -1, .3), 16)}, [ID, ID + "_STAIRS_RAILS", I1, I2])
def single():
    ID = "WATERPARK_SLIDE_TOWER_V01"; F = spiral_path(-1); I = "WATERPARK_SLIDE_FLUME_V01"; r = new_root(ID, {I: F}); tower(ID, r, -1, False, "WP_Teal", "WP_Wood"); slide(I, F, r, tube=True); spiral_supports(I, F, -1, r)
    return ({"Timber roof": (3, -10, D + 15), "Teal railing": (0, -8.5, D + 3), "Enclosed tube": (-32, -10, 27), "Landing": (29, -.4, 15.4), "Open exit": (-32, -40, -1), "Stairs": (29, -9, 8)}, {"Tube, flange and bolts": ((-32, -8, 21), (-.2, -1, .4), 18), "Tube entrance": ((-9, 0, D + 3), (-.6, -1, .5), 18), "Teal stair railing": ((29, -10, 9), (.5, -1, .4), 18)}, [ID, ID + "_STAIRS_RAILS", I])
def solo(ID, kind):
    def f():
        F = straight_path() if kind == "S" else spiral_path(-1 if kind == "F" else 1); r = new_root(ID, {ID: F}); slide(ID, F, r, tube=kind == "F", plain=kind == "S", per=6 if kind == "S" else 5)
        straight_supports(ID, F, r) if kind == "S" else spiral_supports(ID, F, -1 if kind == "F" else 1, r); q = F[len(F) // 2][0]
        return {"Flange": tuple(q), "Start": tuple(F[0][0] + Z1), "Exit": tuple(F[-1][0])}, {"Flange and bolts": (tuple(q), (-.4, -1, .5), 16), "Exit lip": (tuple(F[-2][0]), (-.5, -1, .6), 14)}, [ID, ID + "_WATER", ID + "_SUPPORTS"]
    return f


# ---- donut tube, floats with its origin on the waterline
def donut():
    ID = "WATERPARK_OBBY_INFLATABLE_TUBE_V01"; R0, r0 = 2.75, 1.35; p = Part(); n, m = 32, 12
    pt = lambda i, j, k=r0: V(((R0 + k * math.cos(2 * math.pi * j / m)) * math.cos(2 * math.pi * i / n), (R0 + k * math.cos(2 * math.pi * j / m)) * math.sin(2 * math.pi * i / n), k * .88 * math.sin(2 * math.pi * j / m) + .35))
    for g in range(8):
        t = bmesh.new(); G = [[t.verts.new(pt(g * 4 + i - 2, j)) for j in range(m)] for i in range(5)]
        for a, b in zip(G, G[1:]): [t.faces.new((a[j], b[j], b[(j + 1) % m], a[(j + 1) % m])) for j in range(m)]
        bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
        if t.faces[0].normal.dot(t.faces[0].calc_center_median() - V((R0 * math.cos(math.pi * g / 4), R0 * math.sin(math.pi * g / 4), .35))) < 0: bmesh.ops.reverse_faces(t, faces=t.faces[:])
        p._add(t, "WP_Blue" if g % 2 == 0 else "WP_White", Matrix(), 0)
    p.lathe([(R0 + r0 - .06, .27), (R0 + r0 + .16, .3), (R0 + r0 + .16, .4), (R0 + r0 - .06, .43)], "WP_Blue", Matrix(), 32)   # welded seam
    for s in (-1, 1):                                   # grab handles on both sides
        q = [(s * (R0 + a), b, c) for a, b, c in ((.95, -.85, 1.15), (1.5, -.8, 1.65), (1.6, -.45, 1.8), (1.6, .45, 1.8), (1.5, .8, 1.65), (.95, .85, 1.15))]; tube(p, q, .17, "WP_Orange", segs=6)
        for b in (-.85, .85): p.box((.7, .6, .3), "WP_Orange", T((s * (R0 + .85), b, 1.22)) @ R(s * .7, 4, "Y"), .08)
    a = math.radians(-45); d = V((math.cos(a), math.sin(a), 0)); p.lathe([(.36, 0), (.36, .25), (.24, .3), (.24, .55), (.34, .6), (.34, .8), (0, .86)], "WP_Orange", T(d * (R0 + .15) + Z1 * 1.5), 10)
    p.box((1.9, 1.15, .22), "WP_Yellow", T((0, -R0 - .1, 1.56)), .08); [p.stud("WP_Yellow", T((x, -R0 - .1 + y, 1.66)), .17, .15, 8) for x in (-.66, -.22, .22, .66) for y in (-.27, .27)]
    o = p.object(ID, WA); c = Part(); c.lathe([(R0 + r0 * math.cos(x), .35 + r0 * .88 * math.sin(x)) for x in [2 * math.pi * i / 6 for i in range(6)]], "WP_Blue", Matrix(), 12, True); raw(c, ID, o)
    for i in range(13):
        k = math.pi / 2 * i; f = 1 + i * LOOP / 12; o.location.z = .16 * math.sin(k); o.rotation_euler = (math.radians(2.5) * math.sin(k + 1), math.radians(2) * math.sin(k + 2.4), 0); o.keyframe_insert("location", index=2, frame=f); o.keyframe_insert("rotation_euler", index=0, frame=f); o.keyframe_insert("rotation_euler", index=1, frame=f)
    o.animation_data.action.name = ID + "_BOB"
    return {"Grab handle": (-R0 - 1.6, 0, 1.8), "Air valve": (2.05, -2.05, 2.2), "Studded seat patch": (0, -R0 - .3, 1.8), "Welded seam": (-1.6, -3.9, .35)}, {"Handle": ((R0 + 1.2, 0, 1.4), (.8, -1, .7), 4), "Studded patch and valve": ((1, -2.7, 1.4), (.1, -1, .9), 5)}, []


# ---- diving platform: stairs to the middle deck, ladder through a hatch to the top deck
M1, M2, FY = 16.0, 31.0, -8.4                             # deck heights, fulcrum position
def board(ID, root, z, coll_root=None):
    p = Part(); p.box((3.4, 5.2, .5), "WP_Gold", T((0, FY + 2.9, z + 1.25)), .1)                     # fixed tail bolted to the deck
    for y in (FY + 1.4, FY + 4.6): p.box((4.2, .8, .7), "WP_Steel", T((0, y, z + .7)), .1); [p.stud("WP_Steel", T((x, y, z + 1.5)), .28, .2, 8) for x in (-1.3, 1.3)]
    p.cyl(.55, 4.6, "WP_Steel", T((0, FY, z + .55)) @ R(math.pi / 2, 4, "Y"), 12); p.box((4.6, 1.8, .6), "WP_Steel", T((0, FY + .3, z + .1)), .1)
    for x in (-2.7, 2.7):                                 # bent steel hand rails
        tube(p, [(x, FY + 5.4, z + .2), (x, FY + 5.4, z + 4.2), (x, FY + 4.7, z + 4.9), (x, FY + .2, z + 4.9), (x, FY - .5, z + 4.2), (x, FY - .5, z + 1.4), (x, FY + .3, z + .3)], .3, "WP_Steel", segs=8)
    for x in (-1.6, 1.6): p.beam((x, -6.4, z - 5.4), (x, FY - .1, z - .3), 1, .9, "WP_Wood", up=V((1, 0, 0)))
    p.object(ID + "_BOARD_MOUNT", WA, root)
    b = Part(); L = 11.6; b.box((3.4, L, .5), "WP_Gold", T((0, -L / 2 + .3, 0)), .1)
    o = b.object(ID + "_BOARD", WA, root, (0, FY, z + 1.25)); c = Part(); c.box((3.4, L, .5), "WP_Gold", T((0, -L / 2 + .3, 0)), 0); raw(c, ID + "_BOARD", o)
    sway(o, 0, 3.2, 0, 6); return o
def high(root, ID="WATERPARK_DIVING_HIGH_BOARD_V01"):
    p, c = Part(4), Part(); hat = (1.0, 5.6, .4, 5.2); H = 6.0; z = M2 + .25; deck(p, c, -7, 7, -7, 7, M2, hat)
    for x in (-H, H): rail(p, c, (x, -H, z), (x, H, z), "WP_Teal", ends=(False, False))
    rail(p, c, (-H, H, z), (H, H, z), "WP_Teal", ends=(False, False))
    for a, b in ((-H, -3.4), (3.4, H)): rail(p, c, (a, -H, z), (b, -H, z), "WP_Teal", ends=(a > 0, a < 0))
    c.box((3.4, 5.2, .5), "WP_Gold", T((0, FY + 2.9, M2 + 1.25)), 0); p.object(ID, WA, root); raw(c, ID, root); board(ID, root, M2)
def diving():
    ID = "WATERPARK_DIVING_PLATFORM_V01"; r = new_root(ID); p, c = Part(5), Part(); H = 6.0; z = M1 + .25
    for x in (-H, H):
        for y in (-H, H):
            foot(p, x, y, 0, 3.6); p.box((1.7, 1.7, M2 + 5.4), "WP_Wood", T((x, y, (M2 + 5.4) / 2 + .4))); p.box((2.1, 2.1, .7), "WP_Gold", T((x, y, M2 + 6)), .12); c.box((1.7, 1.7, M2 + 5), "WP_Wood", T((x, y, M2 / 2 + 2.5)), 0)
            for k in (M1 - 1.1, M2 - 1.1): p.box((2.3, 2.3, 1), "WP_Gold", T((x, y, k)), .14)
    for k in (-H, H): cross_brace(p, (k, -H, 0), (k, H, 0), 3, M1 - 2.6, V((1, 0, 0))); cross_brace(p, (-H, k, 0), (H, k, 0), 3, M1 - 2.6, V((0, 1, 0)))
    cross_brace(p, (H, -H, 0), (H, H, 0), M1 + 5.4, M2 - 2.4, V((1, 0, 0))); cross_brace(p, (-H, H, 0), (H, H, 0), M1 + 5.4, M2 - 2.4, V((0, 1, 0)))
    deck(p, c, -7, 7, -7, 7, M1)
    q = Part(6); rail(q, c, (H, -H, z), (H, H, z), "WP_Teal", ends=(False, False)); rail(q, c, (-H, H, z), (H, H, z), "WP_Teal", ends=(False, False)); rail(q, c, (-H, -H, z), (-H, .2, z), "WP_Teal", ends=(False, True))
    for a, b in ((-H, -3.4), (3.4, H)): rail(q, c, (a, -H, z), (b, -H, z), "WP_Teal", ends=(a > 0, a < 0))
    lx = -11.2; deck(p, c, lx - 4, lx + 4.1, .4, 8.4, M1)     # side landing
    for x, y in ((lx - 3.3, 1.2), (lx - 3.3, 7.6), (lx + 2.6, 7.6)): foot(p, x, y, 0, 2.8); p.box((1.4, 1.4, M1 - 1), "WP_Wood", T((x, y, M1 / 2 + .2))); c.box((1.4, 1.4, M1 - 1), "WP_Wood", T((x, y, M1 / 2)), 0)
    rail(q, c, (lx - 3.6, .8, z), (lx - 3.6, 8, z), "WP_Teal"); rail(q, c, (lx - 3.6, 8, z), (lx + 3.8, 8, z), "WP_Teal", ends=(False, True))
    stairs(q, c, (lx, -11.6, 0), (lx, .4, M1), 7.0, "WP_Teal"); p.box((8, 2.8, 1.2), "WP_Stone", T((lx, -12.2, -.1)), .25)
    for x in (1.7, 4.9): p.box((.5, .5, M2 - M1 + 4), "WP_Steel", T((x, 5.35, (M1 + M2) / 2 + 2)), .08)      # ladder
    for k in np.arange(M1 + 1.4, M2 + 3.6, 1.35): p.box((3.4, .45, .45), "WP_Steel", T((3.3, 5.35, k)), .06)
    c.box((3.6, .6, M2 - M1), "WP_Steel", T((3.3, 5.45, (M1 + M2) / 2)), 0); c.box((3.4, 5.2, .5), "WP_Gold", T((0, FY + 2.9, M1 + 1.25)), 0)
    p.object(ID, WA, r); q.object(ID + "_STAIRS_RAILS", WA, r); raw(c, ID, r); board(ID, r, M1); high(r)
    return ({"High board": (0, -17, M2 + 1.4), "Middle board": (0, -17, M1 + 1.4), "Steel hand rail": (2.7, -6, M2 + 4.9), "Teal railing": (6, -2, M2 + 4), "Ladder": (3.3, 5, 25), "Stairs": (-11, -6, 7), "Stone footing": (6, -7.8, 1)}, {"Board, roller and rails": ((0, -8, M2 + 2), (-.7, -1, .5), 15), "Studded board tip": ((0, -17, M1 + 1.4), (-.4, -1, .8), 9), "Stairs and railing": ((-11, -6, 9), (-.6, -1, .4), 17), "Ladder and hatch": ((3.3, 3, M2 + 1), (-.3, -.7, 1), 13)}, [ID, ID + "_STAIRS_RAILS", ID + "_BOARD", "WATERPARK_DIVING_HIGH_BOARD_V01"])
def high_solo(): r = new_root("WATERPARK_DIVING_HIGH_BOARD_V01"); high(r); return {"Hatch": (3.3, 2.8, M2), "Board": (0, -16, M2 + 1.5), "Roller": (2.2, FY, M2 + .6)}, {"Roller and mount": ((0, FY, M2 + 1), (-.9, -1, .2), 9)}, ["WATERPARK_DIVING_HIGH_BOARD_V01", "WATERPARK_DIVING_HIGH_BOARD_V01_BOARD", "WATERPARK_DIVING_HIGH_BOARD_V01_BOARD_MOUNT"]


ALL = {"WATERPARK_SLIDE_TOWER_DUAL_V01": dual, "WATERPARK_SLIDE_TOWER_V01": single, "WATERPARK_OBBY_INFLATABLE_TUBE_V01": donut, "WATERPARK_DIVING_PLATFORM_V01": diving, "WATERPARK_DIVING_HIGH_BOARD_V01": high_solo}
ALL.update({i: solo(i, k) for i, k in (("WATERPARK_SLIDE_STRAIGHT_V01", "S"), ("WATERPARK_SLIDE_SPIRAL_OPEN_V01", "O"), ("WATERPARK_SLIDE_FLUME_V01", "F"))})
for ID, f in ALL.items():
    new_scene(); lab, cu, det = f(); s = bpy.context.scene; s["labels"], s["closeups"], s["detached"] = json.dumps(lab), json.dumps(cu), json.dumps(det); s.frame_start, s.frame_end = 1, LOOP; s.frame_set(1)
    m = [o for o in s.objects if o.type == "MESH" and not o.hide_render]; assert all(o.data.uv_layers for o in m)
    print("ASSET", ID, "tris", sum(tris(o) for o in m), {o.name[len("WATERPARK_"):]: tris(o) for o in m} if len(m) > 1 else "")
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", ID + ".blend"))
