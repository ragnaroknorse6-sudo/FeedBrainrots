"""Stage 6: fishing dock and gear (PDF pages 15, 16), snacks shop (page 18), picnic table (page 19), bench and campfire (page 20). Fronts face -Y; z = 0 is the ground."""
import sys, os, math, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wp_timber import *
SZ, RIGS = "SOCIAL_ZONES", None; Z1 = V((0, 0, 1)); XF = R(math.pi / 2, 4, "X"); W_ = "WATERPARK_"
def empty(name, parent=None, loc=(0, 0, 0), turn=0.0):
    r = bpy.data.objects.new(name + "_ROOT", None); r.empty_display_size = 2; bpy.data.collections[SZ].objects.link(r); r.parent, r.location, r.rotation_euler.z = parent, loc, turn; return r
def slab(p, pts, th, mat, xf=Matrix()):
    """Flat outline in local XY, th thick along local Z."""
    t = bmesh.new(); a, b = [t.verts.new((x, y, 0)) for x, y in pts], [t.verts.new((x, y, th)) for x, y in pts]; n = len(pts)
    t.faces.new(a[::-1]); t.faces.new(b); [t.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i])) for i in range(n)]; bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, xf, 0)
def bolts(p, m, pts, r=.2, mat="WP_Steel", h=.14): [p.stud(mat, m @ T((x, y, 0)), r, h, 6) for x, y in pts]
def keys(o, path, frames, index=-1):
    for f, v in frames: setattr(o, path, v) if index < 0 else getattr(o, path).__setitem__(index, v); o.keyframe_insert(path, index=index, frame=f)
def swing(o, axis, deg):
    """Opens and closes once when used; stays closed on the island until a script plays it."""
    keys(o, "rotation_euler", [(1, 0), (20, math.radians(deg)), (70, math.radians(deg)), (90, 0)], axis); o.animation_data.action.name = o.name + "_OPEN"; o.animation_data.action.use_fake_user = True; o["oneshot"] = 1
def spin(o, axis, turns, name):
    e = bpy.context.preferences.edit; old = e.keyframe_new_interpolation_type; e.keyframe_new_interpolation_type = "LINEAR"; b = o.rotation_euler[axis]
    keys(o, "rotation_euler", [(1, b), (1 + LOOP, b + 2 * math.pi * turns)], axis); e.keyframe_new_interpolation_type = old; o.animation_data.action.name = o.name + name
def col(name, parent, boxes, loc=(0, 0, 0)):
    c = Part()
    for b in boxes: c.box(b[1], "WP_Wood", T(b[0]) @ (b[2] if len(b) > 2 else Matrix()), 0)
    o = raw(c, name, parent); o.location = loc; return o


# ---- fishing gear
def crate(parent=None, loc=(0, 0, 0), turn=0.0, k=1.0, tag="", opens=True):
    ID = W_ + "DOCK_CRATE_V01"; r = empty(ID + tag, parent, loc, turn); r.scale = (k,) * 3; p = Part(4); S_, h = 2.0, 3.45
    p.box((3.7, 3.7, .3), "WP_WoodDark", T((0, 0, .25)), 0)
    for a in range(4):
        m = R(a * math.pi / 2, 4, "Z") @ T((0, -S_, 0)) @ XF          # face frame: x along, y up, z outwards
        for i in range(5): p.box((.62, h - .7, .2), "WP_Wood" if i % 2 else "WP_WoodDark", m @ T((-1.28 + .64 * i, h / 2 + .05, -.28)), 0)
        for y in (.36, h - .33): p.box((3.96, .62, .36), "WP_Wood", m @ T((0, y, -.13)), .08)
        for x in (-1.68, 1.68): p.box((.62, h - 1.2, .36), "WP_Wood", m @ T((x, h / 2, -.13)), .08)
        p.beam(m @ V((-1.35, .7, -.14)), m @ V((1.35, h - .7, -.14)), .5, .26, "WP_Wood", up=(m.to_3x3() @ V((0, 0, 1))), bevel=.06)
        for x in (-1, 1):
            for y, hh in ((.5, 1.0), (h - .4, .8)): p.box((.95, hh, .12), "WP_Steel", m @ T((x * 1.6, y, .1)), 0); bolts(p, m @ T((0, 0, .15)), [(x * 1.35, y), (x * 1.85, y)], .14)
    p.object(ID + tag, SZ, r); l = Part(5); z = .28
    for i in range(5): l.box((3.5, .66, .22), "WP_Wood" if i % 2 else "WP_WoodDark", T((0, -2 + .66 * (i - 2), z - .04)), 0)
    for s in (-1, 1): l.box((3.96, .6, .5), "WP_Wood", T((0, -2 + s * 1.7, z)), .08); l.box((.6, 2.8, .5), "WP_Wood", T((s * 1.7, -2, z)), .08)
    for x in (-1, 1):
        for y in (-1, 1): l.box((1.05, 1.05, .62), "WP_Steel", T((x * 1.62, -2 + y * 1.62, z + .02)), .07); bolts(l, T((0, -2, z + .33)), [(x * 1.4, y * 1.4), (x * 1.85, y * 1.85)], .14)
    o = l.object(ID + tag + "_LID", SZ, r, (0, 2, h - .05)); opens and swing(o, 0, -75); col(ID + tag, r, [((0, 0, 2), (4.1, 4.1, 4))]); return r
def tackle(parent=None, loc=(0, 0, 0), turn=0.0):
    ID = W_ + "DOCK_TACKLE_BOX_V01"; r = empty(ID, parent, loc, turn); p = Part(); p.box((3.2, 1.7, 1.25), "WP_Red", T((0, 0, .66)), .1); p.box((3.3, 1.8, .16), "WP_Steel", T((0, 0, 1.24)), .04)
    cap = lambda q, z, h: [q.box((.42, .42, h), "WP_Steel", T((x * 1.46, y * .71 + (0 if q is p else -.85), z)), .06) for x in (-1, 1) for y in (-1, 1)]
    cap(p, .28, .5); p.object(ID, SZ, r); l = Part(); l.box((3.2, 1.7, .55), "WP_Red", T((0, -.85, .3)), .12); cap(l, .38, .46)
    for x in (-.95, 0, .95): l.box((.5, .16, .62), "WP_Steel", T((x, -1.76, .06)), .05); l.box((.3, .1, .22), "WP_Dark", T((x, -1.86, -.08)), .03)
    for x in (-.7, .7): l.box((.22, .3, .5), "WP_Dark", T((x, -.85, .75)), .05)
    l.box((1.75, .34, .26), "WP_Dark", T((0, -.85, 1.08)), .08); o = l.object(ID + "_LID", SZ, r, (0, .85, 1.32)); swing(o, 0, -80); col(ID, r, [((0, 0, .95), (3.3, 1.8, 1.9))]); return r
def bucket(parent=None, loc=(0, 0, 0), turn=0.0):
    ID = W_ + "DOCK_FISH_BUCKET_V01"; r = empty(ID, parent, loc, turn); p = Part(); p.lathe([(0, .02), (.95, .02), (1.0, .2), (1.36, 2.3), (1.48, 2.32), (1.48, 2.5), (1.3, 2.5), (.92, .3), (0, .3)], "WP_Steel", Matrix(), 16)
    for z, q in ((.5, 1.07), (1.75, 1.28)): p.lathe([(q - .03, z - .1), (q + .08, z - .06), (q + .08, z + .06), (q - .01, z + .1)], "WP_Steel", Matrix(), 16)
    for s in (-1, 1): p.cyl(.26, .2, "WP_Steel", T((s * 1.45, 0, 2.15)) @ R(math.pi / 2, 4, "Y"), 8, .04)
    tube(p, [(-1.55, 0, 2.15), (-1.45, -.95, 1.65), (-.8, -1.6, 1.25), (.8, -1.6, 1.25), (1.45, -.95, 1.65), (1.55, 0, 2.15)], .13, "WP_Rope", segs=6); p.lathe([(0, 1.85), (1.24, 1.85)], "WP_Water", Matrix(), 16); p.object(ID, SZ, r)
    for i, (x, y, ln, tw) in enumerate(((-.5, .2, -16, .3), (.5, .25, 14, -.4), (0, -.45, -3, 1.2))):       # tails up, noses in the water
        f = Part(); f.lathe([(0, -1.5), (.3, -1.1), (.43, -.5), (.34, .2), (.14, .72), (0, .8)], "WP_Blue", Matrix.Diagonal((1, .62, 1, 1)), 8); slab(f, [(-.1, .55), (.1, .55), (.58, 1.4), (.2, 1.22), (0, 1.02), (-.2, 1.22), (-.58, 1.4)], .1, "WP_Blue", XF @ T((0, 0, -.05))); slab(f, [(.32, -.5), (.62, .05), (.3, .12)], .08, "WP_Blue", XF @ T((0, 0, -.04)))
        for s in (-1, 1): f.stud("WP_White", T((.13, s * .19, -1.05)) @ R(-s * math.pi / 2, 4, "X"), .09, .06, 6)
        o = f.object(ID + f"_FISH_{i + 1}", SZ, r, (x, y, 2.3)); o.rotation_euler = (math.radians(-6 if y > 0 else 10), math.radians(ln), tw); sway(o, 1, 5, i * 2.1, 6)
    col(ID, r, [((0, 0, 1.25), (2.7, 2.7, 2.5))]); return r
def rod(parent=None, loc=(0, 0, 0), turn=0.0, lean=0.0):
    ID = W_ + "DOCK_FISHING_ROD_V01"; r = empty(ID, parent, loc, turn); r.rotation_euler.y = lean; p = Part()
    P = [V((x, 0, z)) for x, z in ((0, 0), (.1, 1.5), (.2, 2.6), (.42, 4.2), (.85, 5.9), (1.55, 7.5), (2.5, 8.7), (3.3, 9.3))]; rad = (.27, .27, .2, .17, .145, .12, .095, .07)
    for a, b, q, w in zip(P, P[1:], rad, rad[1:]): d = b - a; p.lathe([(0, -q * .2), (q, 0), (w, d.length), (0, d.length + w * .3)], "WP_WoodDark" if a.z < 1.4 else "WP_Wood", T(a) @ d.to_track_quat("Z", "Y").to_matrix().to_4x4(), 8)
    ax = lambda a, b: T(a) @ (b - a).to_track_quat("Z", "Y").to_matrix().to_4x4(); m = ax(P[1], P[2])
    for z in (.0, .95): p.lathe([(.18, z - .1), (.34, z - .08), (.34, z + .08), (.18, z + .1)], "WP_Gold", m, 8)
    p.lathe([(.2, .1), (.3, .12), (.3, .84), (.2, .86)], "WP_Teal", m, 8); p.lathe([(0, -.1), (.33, -.06), (.33, .1), (0, .12)], "WP_Dark", Matrix(), 8); G = []
    for i in (3, 4, 5, 6): m2 = ax(P[i], P[min(i + 1, 7)]); g = m2 @ V((0, 0, 0)) + m2.to_3x3() @ V((0, -.32, 0)); n = m2.to_3x3() @ V((0, 0, 1)); p.lathe([(.15 + .05 * math.cos(x), .05 * math.sin(x)) for x in (0, 2.1, 4.2)], "WP_Steel", T(g) @ n.to_track_quat("Z", "Y").to_matrix().to_4x4(), 8, True); p.lathe([(.05, -.12), (.2, -.12), (.2, .12), (.05, .12)], "WP_Steel", m2, 8); G.append(g)
    tube(p, [V((.16, -.62, 2.0))] + G + [P[-1] + V((0, -.02, 0))], .025, "WP_White", segs=4); p.beam(P[1].lerp(P[2], .45), V((.16, -.72, 2.0)), .16, .2, "WP_Steel", up=V((1, 0, 0)), bevel=0); p.object(ID, SZ, r)
    q = Part(); Y = R(math.pi / 2, 4, "Y"); q.lathe([(0, -.34), (.55, -.34), (.55, -.22), (.32, -.2), (.32, .2), (.55, .22), (.55, .34), (0, .34)], "WP_Teal", Y, 12); bolts(q, Y @ T((0, 0, .33)), [(.3 * math.cos(a), .3 * math.sin(a)) for a in (0, 2.1, 4.2)], .09)
    q.box((.12, .8, .16), "WP_Steel", T((.44, -.3, 0)), .03); q.cyl(.12, .5, "WP_Dark", T((.68, -.6, 0)) @ Y, 6, .03); o = q.object(ID + "_REEL", SZ, r, (.16, -.75, 2.0)); keys(o, "rotation_euler", [(1, 0), (60, -4 * math.pi)], 0); o.animation_data.action.name = o.name + "_WIND"; o.animation_data.action.use_fake_user = True; o["oneshot"] = 1
    b = Part(); b.cyl(.025, 1.9, "WP_White", T((0, 0, -.95)), 4, 0); b.lathe([(0, -2.75), (.2, -2.65), (.36, -2.3)], "WP_White", Matrix(), 10); b.lathe([(.36, -2.3), (.3, -2.0), (.12, -1.85), (.07, -1.6), (0, -1.6)], "WP_Red", Matrix(), 10); tube(b, [(0, 0, -2.7), (0, 0, -3.2), (.08, 0, -3.42), (.26, 0, -3.42), (.33, 0, -3.2)], .045, "WP_Steel", segs=5)
    o = b.object(ID + "_BOBBER", SZ, r, P[-1]); o.rotation_euler.y = -lean; sway(o, 1, 5, 0, 4); return r
def gear(parent=None, loc=(0, 0, 0), turn=0.0):
    r = empty(W_ + "DOCK_FISHING_GEAR_V01", parent, loc, turn); crate(r); tackle(r, (1.1, -4.4, 0)); bucket(r, (3.7, -.4, 0), .5); rod(r, (-4.3, -1.0, .2), .12, math.radians(13)); return r
GEARL = {"Bent rod": (-1.6, -.8, 7), "Bobber": (.6, -.8, 6.4), "Teal reel": (-3.7, -1.8, 2), "Crate": (-1, -2.1, 2.6), "Tackle box": (1.1, -5.3, 1), "Fish bucket": (3.7, -1.8, 1.4)}


# ---- dock: deck top at .7 above the bank, piles stand on the river bed at -11
DT, DB = .7, -11.0; DX, DY = 10.0, 9.0
def dock_ladder(parent=None, loc=(0, 0, 0)):
    ID = W_ + "DOCK_LADDER_V01"; r = empty(ID, parent, loc); p = Part()
    for s in (-1, 1):
        x = s * 1.45; tube(p, [(x, 1.4, .1), (x, 1.4, 2.7), (x, 1.0, 3.3), (x, .3, 3.3), (x, 0, 2.8), (x, 0, -8.2)], .3, "WP_Wood", segs=8)
        for k in range(7): p.lathe([(.28, -.22), (.4, -.2), (.44, 0), (.4, .2), (.28, .22)], "WP_Rope", T((x, 0, .35 - 1.3 * k)), 8)
    for k in range(7): p.cyl(.24, 3.7, "WP_WoodDark", T((0, -.12, .35 - 1.3 * k)) @ R(math.pi / 2, 4, "Y"), 8, .05)
    p.object(ID, SZ, r); col(ID + "_CLIMB", r, [((0, -.1, -3.2), (3.4, .7, 10.4))]); return r
def dock():
    ID = W_ + "DOCK_FISHING_PLATFORM_V01"; r = empty(ID); p, q, c = Part(8), Part(9), []; n = 11; w = 2 * (DY + 1.1) / n
    for i in range(n):
        y = -DY - 1.1 + w * (i + .5); cut = (-3.2, 4.1, -7.1)[i % 3]
        for a, b in ((-DX - 1.1, cut), (cut, DX + 1.1)): p.box((b - a - .08, w - .14, .7), "WP_WoodDark" if (i * 5 + (b > 5)) % 4 == 1 else "WP_Wood", T(((a + b) / 2, y, DT - .35)), .1)
        bolts(p, T((0, y, DT)), [(-DX + .3, 0), (DX - .3, 0)], .15)
    c.append(((0, 0, DT - .5), (2 * DX + 2.2, 2 * DY + 2.2, 1)))
    for s in (-1, 1):
        p.box((2 * DX + 2.6, .7, 1.5), "WP_Teal", T((0, s * (DY + 1.15), DT - 1.35)), .12); bolts(p, T((0, s * (DY + 1.5), DT - 1.35)) @ YF(s), [(x, 0) for x in (-DX, 0, DX)], .34); p.box((.8, 2 * DY + 1.6, 1.4), "WP_WoodDark", T((s * (DX + .9), 0, DT - 1.4)), .1)
    for x in (-5, 0, 5): p.box((1.1, 2 * DY + 1.4, 1.1), "WP_Wood", T((x, 0, DT - 1.3)), 0)
    top = DT + 5.0
    for x in (-DX, 0, DX):
        for y in (-DY, 0, DY):
            if x == 0 == y: continue
            tall = not (x == 0 and y == DY)                  # the bank-side middle pile stops under the deck: that is the way in
            z1 = top if tall else DT - .6; p.box((1.7, 1.7, z1 - DB - 3), "WP_Wood", T((x, y, (z1 + DB + 3) / 2)), .16); p.box((3.2, 3.2, 2.6), "WP_Stone", T((x, y, DB + 1.1)), .3); p.box((2.7, 2.7, 1.6), "WP_Stone", T((x, y, DB + 3)), .3); bolts(p, T((x, y, DB + 3.8)), [(a, b) for a in (-1.05, 1.05) for b in (-1.05, 1.05)], .22, "WP_Stone", .2)
            if tall: p.box((2.1, 2.1, .6), "WP_Wood", T((x, y, top + .1)), .16); p.stud("WP_Wood", T((x, y, top + .4)), .5, .3, 10); [q.box((1.96, 1.96, .3), "WP_Rope", T((x, y, DT + 3.35 + .3 * k)), .12) for k in range(3)]; c.append(((x, y, DT + 2.6), (1.8, 1.8, 5.2)))
            c.append(((x, y, (DB + DT) / 2), (1.8, 1.8, DT - DB)))
            for d in ((1, 0), (-1, 0), (0, 1), (0, -1)):         # knee braces under the edge beams
                if abs(x + d[0] * 5) > DX or abs(y + d[1] * 5) > DY or (d[0] and y == 0) or (d[1] and x == 0): continue
                e = V((x + d[0] * 3.9, y + d[1] * 3.9, DT - 2)); p.beam((x + d[0] * .5, y + d[1] * .5, DT - 6), e, .75, .75, "WP_Wood", up=V((-d[1], d[0], 0)), bevel=.1)
    z = DT + 3.65; S_ = lambda a, b: tube(q, sag((*a, z), (*b, z), .32, 7), .2, "WP_Rope", segs=6)
    for a, b in (((-DX, -DY), (0, -DY)), ((-DX, -DY), (-DX, 0)), ((-DX, 0), (-DX, DY)), ((DX, -DY), (DX, 0)), ((DX, 0), (DX, DY))): S_(a, b); c.append((((a[0] + b[0]) / 2, (a[1] + b[1]) / 2, DT + 2), (abs(a[0] - b[0]) + .5, abs(a[1] - b[1]) + .5, 4)))
    for x, y in ((8.4, -5.2), (8.4, 5.4)):                   # mooring cleats
        q.box((.9, 1.6, .22), "WP_Steel", T((x, y, DT + .1)), .06); [q.cyl(.2, .6, "WP_Steel", T((x, y + s * .4, DT + .45)), 8, .04) for s in (-1, 1)]; tube(q, [(x, y - 1.3, DT + .95), (x, y - .7, DT + .75), (x, y + .7, DT + .75), (x, y + 1.3, DT + .95)], .2, "WP_Steel", segs=6)
    bx, by = -3.9, 6.6; q.lathe([(0, 0), (1.15, 0), (1.45, .9), (1.5, 1.7), (1.45, 2.5), (1.15, 3.4), (1.0, 3.4), (1.0, 3.25), (0, 3.25)], "WP_Wood", T((bx, by, DT)), 14); [q.lathe([(k - .02, z0 - .16), (k + .1, z0 - .16), (k + .1, z0 + .16), (k - .02, z0 + .16)], "WP_Steel", T((bx, by, DT)), 14) for z0, k in ((.55, 1.36), (1.25, 1.49), (2.15, 1.49), (2.85, 1.36))]; c.append(((bx, by, DT + 1.7), (2.7, 2.7, 3.4)))
    p.object(ID, SZ, r); q.object(ID + "_ROPES_FITTINGS", SZ, r); col(ID, r, c); crate(r, (-7.4, 6.4, DT), .1, .95, "_A", False); crate(r, (-7.2, 6.7, DT + 3.78), .5, .6, "_B"); crate(r, (-7.7, 2.6, DT), -.2, .66, "_C", False); dock_ladder(r, (5, -DY - 1.95, DT)); return r
DOCKL = {"Rope guard rail": (-5, -DY, 3.3), "Post cap": (DX, -DY, 6), "Teal edge beam": (-3, -DY - 1.5, -.7), "Ladder": (5, -DY - 2, -3), "Mooring cleat": (8.4, -5.2, 1.5), "Barrel": (-3.9, 6.6, 3.6), "Stone footing": (-DX, -DY - 1.5, -9.5)}


# ---- snacks shop
HX, HY, FL = 11.0, 9.0, .6; rz = lambda x: 20.6 - .442 * abs(x); SF = lambda x, y, z: T((x, y, z)) @ XF     # frame on a front wall
def door(name, parent, loc, w, h, glass, face, hinge):
    """Hinged at local x = 0, opens outwards; face is the outward Y direction."""
    p = Part(); s = hinge; X = lambda x: s * x; p.box((.42, .3, h), "WP_Steel", T((X(.21), 0, h / 2)), .05); p.box((.42, .3, h), "WP_Steel", T((X(w - .21), 0, h / 2)), .05)
    for z, d in ((.35, .7), (h * .45, .4), (h - .22, .44)): p.box((w - .8, .3, d), "WP_Steel", T((X(w / 2), 0, z)), .05)
    if not glass: p.box((w - .8, .2, h - 1), "WP_Steel", T((X(w / 2), 0, h / 2)), 0); p.box((w - 1.3, .28, h * .38), "WP_Panel", T((X(w / 2), 0, h * .72)), .05)
    for y in (-1, 1): p.box((.2, .22, 1.5), "WP_Dark", T((X(w - .3), y * .3, h * .47)), .05)
    o = p.object(name, SZ, parent, loc)
    if glass: g = Part(); g.box((w - .84, .08, h - 1.1), "WP_Glass", T((X(w / 2), 0, h / 2 + .1)), 0); g.object(name + "_GLASS", SZ, o)
    col(name, o, [((X(w / 2), 0, h / 2), (w, .4, h))]); swing(o, 2, 85 * face * s); return o
def ribs(p, y0, y1, sx, mat, pitch=.62):
    """Corrugated roof sheet, ribs running down the slope, with a flat underside."""
    n = round((y1 - y0) / pitch); ys = []
    for i in range(n): a = y0 + (y1 - y0) * i / n; d = (y1 - y0) / n; ys += [(a, 0), (a + d * .25, .2), (a + d * .5, .2), (a + d * .75, 0)]
    ys.append((y1, 0)); xs = (.0, 13.2); t = bmesh.new(); a, b = [[t.verts.new((sx * x, y, rz(x) + h + .1)) for y, h in ys] for x in xs]; c, d = [[t.verts.new((sx * x, y, rz(x) - .12)) for y in (y0, y1)] for x in xs]
    for i in range(len(ys) - 1): t.faces.new((a[i], a[i + 1], b[i + 1], b[i]))
    t.faces.new((c[0], c[1], d[1], d[0])); t.faces.new(b + d[::-1]); t.faces.new([a[0], b[0], d[0], c[0]]); t.faces.new([a[-1], b[-1], d[1], c[1]]); t.normal_update()
    for f in t.faces:
        k = f.calc_center_median(); out = f.normal.z * (1 if len(f.verts) == 4 and f.verts[0] in a or f.verts[0] in b and abs(f.normal.x) < .9 else -1)
        want = V((sx, 0, 0)) if len(f.verts) > 4 else V((0, 0, -1)) if f.verts[0] is c[0] or f.verts[0] is c[1] else V((0, -1, 0)) if all(abs(v.co.y - y0) < 1e-4 for v in f.verts) else V((0, 1, 0)) if all(abs(v.co.y - y1) < 1e-4 for v in f.verts) else V((0, 0, 1))
        if f.normal.dot(want) < 0: f.normal_flip()
    p._add(t, mat, Matrix(), 0)
def vent(p, m, w=1.9, h=1.9): p.box((w, h, .22), "WP_Steel", m @ T((0, 0, .1)), .06); [p.box((w - .4, .16, .14), "WP_Dark", m @ T((0, -h / 2 + .4 + k * .32, .24)), 0) for k in range(int((h - .5) / .32))]
def shop_body(r):
    ID = W_ + "SHOP_SNACKS_V01"; p, q, c = Part(11), Part(12), []; tl = "WP_Teal"
    p.box((23.4, 19.4, FL), "WP_Stone", T((0, 0, FL / 2)), .1); c.append(((0, 0, FL / 2), (23.4, 19.4, FL))); [p.box((3.8, 3.8, 1.0), "WP_Stone", T((x * HX, y * HY, .5)), .16) for x in (-1, 1) for y in (-1, 1)]
    wall_ = lambda x0, x1, y0, y1, z0, z1: ((((x0 + x1) / 2, (y0 + y1) / 2, (z0 + z1) / 2), (x1 - x0, y1 - y0, z1 - z0)))
    WL = [wall_(s * 10.3 - .2, s * 10.3 + .2, -8.5, 8.5, FL, 14.2) for s in (-1, 1)] + [wall_(-10.3, -9.4, -8.5, -8.1, FL, 14.2), wall_(3.4, 4.2, -8.5, -8.1, FL, 14.2), wall_(8.6, 10.3, -8.5, -8.1, FL, 14.2), wall_(-9.4, 3.4, -8.5, -8.1, 10.9, 14.2), wall_(4.2, 8.6, -8.5, -8.1, 9.4, 14.2),
        wall_(-10.3, 4.2, 8.1, 8.5, FL, 14.2), wall_(8.2, 10.3, 8.1, 8.5, FL, 14.2), wall_(4.2, 8.2, 8.1, 8.5, 9.0, 14.2)]
    for b in WL: p.box(b[1], "WP_Panel", T(b[0]), 0); c.append(b)
    for s in (-1, 1): slab(p, [(-10.4, 14.1), (10.4, 14.1), (10.4, rz(10.4) - .3), (0, rz(0) - .3), (-10.4, rz(10.4) - .3)], .4, "WP_Panel", T((0, s * 8.3 + .2, 0)) @ XF)
    for s in (-1, 1):                                        # tread-plate skirting and panel seams
        p.box((.16, 16.6, 2.7), "WP_Steel", T((s * 10.55, 0, FL + 1.35)), .04); [p.box((.12, .16, 10.8), "WP_Steel", T((s * 10.52, y, 8.7)), 0) for y in (-4.2, 0, 4.2)]; [bolts(p, T((s * 10.62, 0, 0)) @ R(s * math.pi / 2, 4, "Y"), [(-s * z, y) for z in (4, 7.4, 10.8)], .11, h=.08) for y in (-3.8, .4, 4.6)]
    p.box((14.2, .16, 2.7), "WP_Steel", T((-3.1, 8.55, FL + 1.35)), .04); [p.box((.16, .12, 10.8), "WP_Steel", T((x, 8.52, 8.7)), 0) for x in (-6.4, -2.2, 2)]
    for x in (-1, 1):                                        # corner posts: I-sections with bolted plates
        for y in (-1, 1):
            X, Y = x * HX, y * HY; [p.box((1.7, .3, 13.2), tl, T((X, Y + k * .7, 7.4)), .06) for k in (-1, 1)]; p.box((.5, 1.2, 13.2), tl, T((X, Y, 7.4)), 0)
            for z, h in ((2, 2.2), (13.5, 2.6)): p.box((2.1, 2.05, h), tl, T((X, Y, z)), .1); [bolts(p, SF(X, Y + y * 1.02, z) @ (R(math.pi, 4, "Y") if y > 0 else Matrix()), [(a, b) for a in (-.7, .7) for b in (-h * .32, h * .32)], .17, "WP_Steel"), bolts(p, T((X + x * 1.05, Y, z)) @ R(x * math.pi / 2, 4, "Y"), [(a, b) for a in (-h * .32, h * .32) for b in (-.7, .7)], .17, "WP_Steel")]
            c.append(((X, Y, 7.4), (2, 2, 14.8)))
    def ib(a, b, up, w=1.1, d=1.4): a, b, up = V(a), V(b), V(up); [p.beam(a + up * k * (d / 2 - .14), b + up * k * (d / 2 - .14), w, .28, tl, up=up, bevel=.05) for k in (-1, 1)]; p.beam(a, b, .36, d - .5, tl, up=up, bevel=0)
    for s in (-1, 1): ib((-HX + 1, s * HY, 13.7), (HX - 1, s * HY, 13.7), (0, 0, 1)); ib((s * HX, -HY + 1, 13.7), (s * HX, HY - 1, 13.7), (0, 0, 1))
    for s in (-1, 1):                                        # gable trusses front and back
        y = s * HY; e = lambda x: V((x, y, rz(x) - .72)); b_ = lambda x: V((x, y, 14.5)); f = V((0, 1, 0))
        for k in (-1, 1): p.beam(e(k * 12.4), e(0) + V((k * .1, 0, 0)), 1.0, 1.0, tl, up=f, bevel=.08)
        for x in (0, -4.4, 4.4): p.beam(b_(x), e(x), .7, .6, tl, up=f, bevel=.05)
        for a, d in ((0, 3.9), (0, -3.9), (4.4, 7.9), (-4.4, -7.9)): p.beam(b_(a), e(d), .6, .5, tl, up=f, bevel=.05)
        p.box((1.9, 1.15, 1.5), tl, T((0, y, rz(0) - 1.2)), .08); bolts(p, SF(0, y + s * .58, rz(0) - 1.2) @ (R(math.pi, 4, "Y") if s > 0 else Matrix()), [(-.55, -.3), (.55, -.3), (0, .4)], .16)
    for s in (-1, 1):                                        # cross braces on both sides
        x = s * 10.98; [p.beam((x, -k * 7.9, 2.6), (x, k * 7.9, 12.6), .95, .5, tl, up=V((1, 0, 0)), bevel=.06) for k in (-1, 1)]; p.box((.75, 2.3, 2.3), tl, T((x, 0, 7.6)), .1); bolts(p, T((x + s * .38, 0, 7.6)) @ R(s * math.pi / 2, 4, "Y"), [(a, b) for a in (-.7, .7) for b in (-.7, .7)], .17)
        for (yy, zz) in ((s * 4.8, 10.9), (-s * 5.2, 4.9))[: 1 if s < 0 else 2]: vent(p, T((s * 10.5, yy, zz)) @ R(s * math.pi / 2, 4, "Y") @ R(s * math.pi / 2, 4, "Z"))
    y = 8.98; ctr = V((-1.2, y, 7.6)); f = V((0, 1, 0))      # rear brace, trimmed where the service door stands
    for e in ((-9.9, 2.6), (-9.9, 12.6), (9.9, 12.9), (3.7, 4.9)): p.beam(ctr, (e[0], y, e[1]), .95, .5, tl, up=f, bevel=.06)
    p.box((2.3, .75, 2.3), tl, T(ctr), .1); bolts(p, SF(ctr.x, y + .38, 7.6) @ R(math.pi, 4, "Y"), [(a, b) for a in (-.7, .7) for b in (-.7, .7)], .17); RB = lambda x, z: SF(x, 8.52, z) @ R(math.pi, 4, "Y")
    vent(p, RB(-4.6, 11.4)); p.box((1.6, .9, 1.9), "WP_Steel", T((-2.0, 8.95, 11.4)), .1); p.box((1.2, .7, 1.8), "WP_Steel", T((9.0, 8.85, 5.4)), .1); p.stud("WP_Red", RB(9.0, 5.6) @ T((0, 0, .7)), .16, .12, 8)
    for pts in ([(-1.3, 8.95, 11.2), (3.0, 8.95, 11.2), (3.4, 8.95, 11.6), (3.4, 8.95, 13)], [(-1.3, 8.95, 11.8), (2.4, 8.95, 11.8), (2.6, 8.95, 12.1), (2.6, 8.95, 13)], [(9.0, 8.9, 6.3), (9.0, 8.9, 9.6), (8.6, 8.9, 10), (5.2, 8.9, 10), (4.9, 8.9, 10.4), (4.9, 8.9, 13)]): tube(p, pts, .17, "WP_Steel", segs=6)
    for x0, x1, h, yy in ((4.2, 8.6, 9.4, -8.3), (4.2, 8.2, 9.0, 8.3)): [p.box(b, "WP_Steel", T(l), .05) for b, l in (((.3, .7, h - FL), (x0, yy, (h + FL) / 2)), ((.3, .7, h - FL), (x1, yy, (h + FL) / 2)), ((x1 - x0 + .3, .7, .35), ((x0 + x1) / 2, yy, h)))]
    # roof: teal middle, coral ends, ridge truss, gutters and downpipes
    for sx in (-1, 1):
        for y0, y1, m in ((-10.6, -5.6, "WP_Coral"), (-5.6, 5.6, "WP_SlideTeal"), (5.6, 10.6, "WP_Coral")): ribs(q, y0, y1, sx, m)
        a = math.atan(.442); L = 13.2 / math.cos(a); c.append(((sx * 6.6, 0, rz(6.6)), (L, 21.2, .4), R(sx * a, 4, "Y"))); q.box((.8, 21.4, .7), "WP_Steel", T((sx * 13.35, 0, rz(13.2) - .35)), .12)
        for y in (-9.6, 9.6): tube(q, [(sx * 13.35, y, 14.3), (sx * 13.35, y, 13.4), (sx * 12.5, y, 12.4), (sx * 12.5, y, 2.2), (sx * 13.2, y, 1.2)], .32, "WP_Steel", segs=8); [q.box((1.1, .8, .25), "WP_Steel", T((sx * 12.2, y, z)), .05) for z in (4.5, 10.5)]
    for sx in (-1, 1): q.box((1.6, 21.2, .16), "WP_Coral", T((sx * .72, 0, rz(.72) + .36)) @ R(sx * math.atan(.442), 4, "Y"), .04)
    for z in (21.35, 23.0): [q.box((.35, 17.6, .35), tl, T((x, .6, z)), .05) for x in (-.55, .55)]
    for i in range(8):
        a, b = -8.0 + 2.2 * i, -5.8 + 2.2 * i
        if b < 9.7: [q.beam((x, a if i % 2 else b, 21.4), (x, b if i % 2 else a, 22.95), .26, .26, tl, up=V((1, 0, 0)), bevel=0) for x in (-.55, .55)]
        q.box((1.2, .26, .26), tl, T((0, a, 23.0)), 0)
    for y in (-7, 0, 7): q.box((1.6, .5, .7), tl, T((0, y, 20.95)), .05)
    x = -7.2                                                   # rear service ladder
    for s in (-1, 1): tube(q, [(x + s * 1.0, 10.9, .1), (x + s * 1.0, 10.9, 20.2), (x + s * 1.0, 10.5, 21.0), (x + s * 1.0, 9.7, 21.0), (x + s * 1.0, 9.2, 20.2), (x + s * 1.0, 9.2, rz(7.2) + .1)], .17, "WP_Steel", segs=6)
    for k in range(17): q.cyl(.12, 2.0, "WP_Steel", T((x, 10.9, 1.2 + 1.08 * k)) @ R(math.pi / 2, 4, "Y"), 6, 0)
    for z in (4, 12): [q.beam((x + s, 10.9, z), (x + s, 8.5, z), .2, .2, "WP_Steel", up=Z1, bevel=0) for s in (-1, 1)]
    p.object(ID, SZ, r); q.object(ID + "_ROOF", SZ, r); col(ID, r, c); col(ID + "_LADDER_CLIMB", r, [((x, 10.9, 9.6), (2.4, .6, 19))])
    door(ID + "_DOOR_FRONT", r, (8.45, -8.35, FL), 4.1, 8.65, True, -1, -1); door(ID + "_DOOR_BACK", r, (4.35, 8.4, FL), 3.7, 8.25, False, 1, 1)
def aircon(r):
    ID = W_ + "SHOP_SNACKS_AIRCON_V01"; p = Part(); x, y, z = 6.6, 3.4, 19.9; [p.box((.3, .3, z - 1.2 - rz(x + a)), "WP_Dark", T((x + a, y + b, (z - 1.2 + rz(x + a)) / 2)), 0) for a in (-1.7, 1.7) for b in (-1.1, 1.1)]
    p.box((4.2, 3.0, 2.4), "WP_Panel", T((x, y, z)), .14); vent(p, T((x + 2.1, y, z)) @ R(math.pi / 2, 4, "Y") @ R(math.pi / 2, 4, "Z"), 2.4, 1.9); vent(p, SF(x + .6, y - 1.5, z), 2.4, 1.8)
    p.lathe([(1.0, 1.15), (1.0, 1.5), (1.2, 1.5), (1.25, 1.15)], "WP_Dark", T((x + .4, y, z)), 14); p.lathe([(0, 1.22), (1.0, 1.22)], "WP_Dark", T((x + .4, y, z)), 14); [p.box((2.1, .1, .1), "WP_Dark", T((x + .4, y, z + 1.5)) @ R(k * math.pi / 3, 4, "Z"), 0) for k in range(3)]
    e = x - 3.5; g = rz(e); tube(p, [(x - 2, y, z + .45), (x - 2.9, y, z + .45), (x - 3.3, y, z + .3), (e, y, z - .05), (e, y, g)], .5, "WP_Steel", segs=10); p.lathe([(.48, 0), (.85, .05), (.85, .3), (.48, .35)], "WP_Steel", T((e, y, g + .1)), 10); p.object(ID, SZ, r)
    f = Part(); [f.box((.8, .28, .07), "WP_Steel", R(k * math.pi / 2, 4, "Z") @ T((.48, 0, 0)) @ R(.5, 4, "X"), 0) for k in range(4)]; f.cyl(.2, .16, "WP_Steel", Matrix(), 8, .03); o = f.object(ID + "_FAN", SZ, r, (x + .4, y, z + 1.35)); spin(o, 2, 12, "_SPIN"); col(ID, r, [((x, y, z), (4.2, 3, 2.4))])
def letters(p, text, size, mat, xf, off=0.0, depth=.2, plain=False):
    cu = bpy.data.curves.new("t", "FONT"); f = "C:/Windows/Fonts/ARLRDBD.TTF"; cu.font = bpy.data.fonts.load(f if os.path.exists(f) and not plain else "C:/Windows/Fonts/arialbd.ttf"); cu.body, cu.size, cu.align_x, cu.align_y, cu.extrude, cu.offset, cu.resolution_u, cu.space_character = text, size, "CENTER", "CENTER", depth / 2, off, 2, 1.08
    o = bpy.data.objects.new("t", cu); bpy.context.scene.collection.objects.link(o); bpy.context.view_layer.update(); me = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get())); t = bmesh.new(); t.from_mesh(me); bmesh.ops.remove_doubles(t, verts=t.verts, dist=1e-4); bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, xf, 0)
    fo = cu.font; bpy.data.objects.remove(o); bpy.data.curves.remove(cu); bpy.data.meshes.remove(me); bpy.data.fonts.remove(fo)
def rrect(w, h, r, n=4): return [(sx * (w / 2 - r) + r * math.cos(a), sy * (h / 2 - r) + r * math.sin(a)) for sx, sy, a0 in ((1, 1, 0), (-1, 1, 90), (-1, -1, 180), (1, -1, 270)) for a in [math.radians(a0 + 90 * i / n) for i in range(n + 1)]]
def sign(r):
    ID = W_ + "SHOP_SNACKS_SIGN_V01"; p = Part(); m = SF(0, -11.3, 20.6)      # local z points to the viewer
    slab(p, rrect(13.8, 5.2, .8), .7, "WP_Yellow", m @ T((0, 0, -.35))); slab(p, rrect(12.9, 4.3, .5), .3, "WP_Steel", m @ T((0, 0, -.5))); slab(p, rrect(11.9, 3.5, .4), .16, "WP_Coral", m @ T((0, 0, .3))); slab(p, rrect(11.5, 3.1, .3), .16, "WP_Cream", m @ T((0, 0, .36)))
    letters(p, "SNACKS", 3.0, "WP_Red", m @ T((0, -.05, .56)), .09, .16); letters(p, "SNACKS", 3.0, "WP_Orange", m @ T((0, -.05, .72)), -.01, .24)
    for s in (-1, 1):
        tube(p, [(s * 4.6, -10.8, 22.2), (s * .55, -6.4, 23.0)], .16, "WP_Steel"); tube(p, [(s * 5.6, -10.8, 21.6), (s * 8.6, -8.6, rz(8.6) + .3)], .16, "WP_Steel"); tube(p, [(s * 4.6, -10.8, 19.2), (s * 4.6, -9.4, 19.0 - .4)], .16, "WP_Steel")
        p.box((.9, .5, .9), "WP_Dark", T((s * 4.6, -10.75, 22.2)), .08); p.box((.9, .5, .9), "WP_Dark", T((s * 5.6, -10.75, 21.6)), .08); p.box((1, .9, .4), "WP_Dark", T((s * 8.6, -8.6, rz(8.6) + .3)) @ R(s * math.atan(.442), 4, "Y"), .06)
    p.object(ID, SZ, r); b = Part(); P = [(-6.45 + 12.9 * i / 13, y) for y in (-2.17, 2.17) for i in range(14)] + [(x, -1.1 + 1.1 * i) for x in (-6.45, 6.45) for i in range(3)]
    for i, (x, y) in enumerate(P): b.lathe([(.21, 0), (.19, .13), (.1, .22), (0, .24)], "WP_GlowBulb" + "AB"[(i + (i > 13)) % 2], m @ T((x, y, .35)), 8)
    b.object(ID + "_BULBS", SZ, r)
    for k, n in enumerate("AB"):                             # the two sets of bulbs take turns
        e = material("WP_GlowBulb" + n).node_tree.nodes["Principled BSDF"].inputs["Emission Strength"]
        for i in range(25): e.default_value = 1.5 if (i + k) % 2 else .25; e.keyframe_insert("default_value", frame=1 + i * 15)
    col(ID, r, [((0, -11.3, 20.6), (13.8, .9, 5.2))])
def awning(r):
    ID = W_ + "SHOP_SNACKS_AWNING_V01"; p = Part(); n = 15; W = 20.4; w = W / n; a, b = V((0, -9.75, 12.9)), V((0, -14.0, 10.9)); d = b - a; m = Matrix((V((1, 0, 0)), d.normalized(), V((1, 0, 0)).cross(d.normalized()))).transposed().to_4x4()
    for i in range(n):
        x = -W / 2 + w * (i + .5); c = ("WP_Mint", "WP_Yellow", "WP_Coral", "WP_Yellow")[i % 4]; q = T((x, a.y, a.z)) @ m
        slab(p, [(-w / 2, 0), (w / 2, 0), (w / 2, d.length), (-w / 2, d.length)], .16, c, q @ T((0, 0, -.16)) ); slab(p, [(-w / 2, .5), (-w / 2, 0)] + [(w / 2 * math.cos(t), -abs(w * .55 * math.sin(t))) for t in [math.pi + math.pi * k / 6 for k in range(1, 6)]] + [(w / 2, 0), (w / 2, .5)], .16, c, SF(x, b.y + .08, b.z - .42))
    p.box((W + .3, .3, .3), "WP_Steel", T((0, b.y + .2, b.z - .1)), .05); p.box((W + .3, .35, .5), "WP_Steel", T((0, a.y + .1, a.z)), .05)
    for x in (-9.9, 9.9): tube(p, [(x, b.y + .3, b.z - .15), (x, -9.6, 10.6)], .14, "WP_Steel"); tube(p, [(x, -9.7, 12.7), (x, -9.7, 10.5)], .14, "WP_Steel")
    p.object(ID, SZ, r); c = Part(); c.box((W, (b - a).length, .3), "WP_White", T((a + b) / 2) @ m, 0); raw(c, ID, r)
def burger(p, m): p.lathe([(0, 0), (.42, 0), (.48, .1), (.44, .2), (0, .2)], "WP_Bun", m, 12); p.lathe([(0, .2), (.54, .2), (.56, .27), (0, .28)], "WP_Lily", m, 9); p.lathe([(0, .27), (.48, .28), (.48, .42), (0, .42)], "WP_Patty", m, 12); p.box((.8, .8, .06), "WP_Yellow", m @ T((0, 0, .45)) @ R(.5, 4, "Z"), 0); p.lathe([(0, .47), (.5, .48), (.46, .64), (.28, .8), (0, .86)], "WP_Bun", m, 12)
def taco(p, m):
    A = [math.pi * k / 8 for k in range(9)]; [slab(p, [(.6 * math.cos(a), .58 * math.sin(a)) for a in A], .07, "WP_Yellow", m @ T((0, s * .14, .02)) @ R(s * -.2, 4, "X") @ XF @ T((0, 0, -.03))) for s in (-1, 1)]; slab(p, [(.52 * math.cos(a), .5 * math.sin(a)) for a in A], .2, "WP_Patty", m @ T((0, .1, .04)) @ XF); [p.box((.2, .26, .16), c, m @ T((.52 * math.cos(a), 0, .1 + .5 * math.sin(a))), .04) for a, c in ((.5, "WP_Lily"), (1.0, "WP_Red"), (1.5, "WP_Lily"), (2.1, "WP_Red"), (2.6, "WP_Lily"))]
def drink(p, m, c="WP_Red"): p.lathe([(0, 0), (.26, 0), (.36, .8), (0, .8)], c, m, 12); p.lathe([(0, .8), (.4, .8), (.4, .9), (0, .92)], "WP_White", m, 12); p.cyl(.05, .7, "WP_Yellow", m @ T((.08, 0, 1.2)) @ R(.15, 4, "Y"), 6, 0)
def counter(r):
    ID = W_ + "SHOP_SNACKS_COUNTER_V01"; p, g = Part(13), Part(); z = 3.9; p.box((12.8, 1.5, z - FL - .3), "WP_Steel", T((-3, -8.2, (z + FL - .3) / 2)), .05); [p.box((3.0, .16, 2.3), "WP_Dark", T((-7.75 + 3.17 * i, -8.98, 2.05)), .05) for i in range(4)]; [bolts(p, SF(-7.75 + 3.17 * i, -9.05, 2.05), [(a, b) for a in (-1.3, 1.3) for b in (-.95, .95)], .1, h=.08) for i in range(4)]
    p.box((13.4, 3.1, .35), "WP_Panel", T((-3, -8.4, z - .17)), .1); K = lambda x, y=-8.1: T((x, y, z))
    x = -7.4; p.box((3.3, 1.7, .3), "WP_Steel", K(x) @ T((0, 0, .15)), .05); p.box((3.3, 1.7, .16), "WP_Steel", K(x) @ T((0, 0, 2.3)), .05); p.box((3.1, 1.4, .08), "WP_Steel", K(x) @ T((0, 0, 1.25)), 0); [p.box((.14, .14, 2), "WP_Steel", K(x) @ T((a, b, 1.25)), 0) for a in (-1.55, 1.55) for b in (-.75, .75)]
    for zz in (.32, 1.3): [p.lathe([(0, 0), (.32, 0), (.36, .14), (.22, .32), (0, .36)], "WP_Bun", K(x) @ T((-1.1 + .73 * k, -.15 + .2 * (k % 2), zz)), 8) for k in range(4)]
    g.box((3.1, .06, 1.95), "WP_Glass", K(x) @ T((0, -.8, 1.25)), 0); [g.box((.06, 1.5, 1.95), "WP_Glass", K(x) @ T((s * 1.6, 0, 1.25)), 0) for s in (-1, 1)]
    x = -4.1; p.box((1.3, 1.1, .4), "WP_Dark", K(x) @ T((0, 0, .2)), .08); p.box((.25, .25, .8), "WP_Dark", K(x) @ T((0, .1, .7)), 0); p.box((1.5, .22, 1.05), "WP_Dark", K(x) @ T((0, 0, 1.4)) @ R(-.15, 4, "X"), .06); p.box((1.25, .06, .8), "WP_Mint", K(x) @ T((0, .14, 1.42)) @ R(-.15, 4, "X"), 0)
    for x, c in ((-2.75, "WP_Yellow"), (-2.2, "WP_Red")): p.lathe([(0, 0), (.21, 0), (.21, .72), (.12, .86), (.05, 1.15), (0, 1.15)], c, K(x, -9.0), 8)
    p.box((2.5, 1.3, .7), "WP_Steel", K(-.4) @ T((0, 0, .35)), .08); p.box((2.5, .5, 1.0), "WP_Steel", K(-.4) @ T((0, .4, 1.1)), .05)
    for x, c in ((-1.0, "WP_Pink"), (.2, "WP_Yellow")): p.lathe([(0, .7), (.48, .7), (.5, 1.9), (0, 1.9)], c, K(x), 12); p.lathe([(.5, 1.9), (.56, 1.95), (.5, 2.15), (0, 2.3)], "WP_White", K(x), 12); p.box((.2, .4, .3), "WP_Dark", K(x) @ T((0, -.6, .8)), .04)
    x = 2.2; p.box((2.0, 1.2, .3), "WP_Dark", K(x) @ T((0, 0, .15)), .05); p.box((2.0, .7, 2.0), "WP_Steel", K(x) @ T((0, .3, 1.2)), .08); p.box((2.1, 1.25, .8), "WP_Red", K(x) @ T((0, 0, 2.45)), .1); p.box((1.5, .08, .3), "WP_White", K(x) @ T((0, -.64, 2.5)), 0); [p.box((.22, .3, .5), c, K(x) @ T((-.66 + .44 * k, -.25, 1.75)), .05) for k, c in enumerate(("WP_Dark", "WP_Blue", "WP_Dark", "WP_Orange"))]
    for i, c in enumerate(("WP_Cream", "WP_Yellow", "WP_White", "WP_Cream")):                                  # menu boards
        m = SF(-7.75 + 3.17 * i, -7.4, 9.55) @ R(.12, 4, "X"); p.box((3.05, 2.4, .2), "WP_Dark", m, .05); p.box((2.75, 2.1, .1), c, m @ T((0, 0, .1)), 0); [p.box((1.1 if k % 2 else 1.5, .13, .06), "WP_Coral" if k == 0 else "WP_Dark", m @ T((-.45, .75 - .36 * k, .17)), 0) for k in range(5)]; [p.box((.5, .5, .06), q, m @ T((.95, yy, .17)), .02) for yy, q in ((.45, "WP_Bun"), (-.4, "WP_Red"))]
    for x in (-9, 3): p.box((.16, .16, 1.2), "WP_Steel", T((x, -7.5, 11.2)), 0)
    p.box((3.0, 1.2, .1), "WP_Coral", K(1.6, -9.3) @ T((0, 0, .05)), .03); p.object(ID, SZ, r); g.object(ID + "_GLASS", SZ, r)
    for n, f, x in (("TACO", taco, .7), ("BURGER", burger, 1.7), ("DRINK", drink, 2.6)): q = Part(); f(q, Matrix()); q.object(ID + "_" + n, SZ, r, (x, -9.3, z + .1))
    col(ID, r, [((-3, -8.4, (z + FL) / 2), (13.2, 3, z - FL)), ((-3, -8.1, z + 1), (12.4, 1.4, 2))])
def shop(): r = empty(W_ + "SHOP_SNACKS_V01"); shop_body(r); sign(r); awning(r); aircon(r); counter(r); return r


# ---- picnic, bench, campfire
def picnic(parent=None):
    ID = W_ + "SOCIAL_PICNIC_BENCH_V01"; r = empty(ID, parent); p, q = Part(21), Part(); TZ, BZ = 3.7, 2.1; X1 = V((1, 0, 0))
    for i in range(5): p.box((10.6, .92, .42), "WP_WoodDark" if i == 1 else "WP_Wood", T((0, -1.92 + .96 * i, TZ - .21)), .09); bolts(p, T((0, -1.92 + .96 * i, TZ)), [(-3.7, 0), (3.7, 0)], .11, "WP_Steel", .05)
    for s in (-1, 1): [p.box((10.6, .86, .42), "WP_Wood" if k else "WP_WoodDark", T((0, s * (4.05 + .9 * k), BZ - .21)), .09) for k in (0, 1)]; [bolts(p, T((0, s * (4.05 + .9 * k), BZ)), [(-3.7, 0), (3.7, 0)], .11, "WP_Steel", .05) for k in (0, 1)]
    for x in (-3.7, 3.7):
        for s in (-1, 1): p.beam((x, s * 3.3, .0), (x, s * 1.2, TZ - .45), .85, .6, "WP_Wood", up=X1, bevel=.08); o = 1 if x > 0 else -1; bolts(p, T((x + o * .3, s * 2.35, BZ - .72)) @ R(o * math.pi / 2, 4, "Y"), [(0, -.18), (0, .18)], .15); p.box((.7, .12, .7), "WP_Teal", T((x - o * .5, s * 3.2, BZ - .7)), .03)
        p.box((.55, 10.2, .7), "WP_Wood", T((x + (.5 if x > 0 else -.5), 0, BZ - .76)), .09); p.box((.55, 4.6, .6), "WP_Wood", T((x + (.5 if x > 0 else -.5), 0, TZ - .72)), .09); p.beam((x * .86, 0, BZ - .7), (x * .3, 0, TZ - .6), .5, .5, "WP_WoodDark", up=V((0, 1, 0)), bevel=.06)
    p.box((.5, 4.6, .5), "WP_Wood", T((0, 0, TZ - .66)), .06); p.box((2 * 3.7, .5, .45), "WP_WoodDark", T((0, 0, BZ - .85)), .06); p.object(ID, SZ, r)
    for i, (x, y) in enumerate(((-2.6, -1.35), (2.6, -1.35), (-2.6, 1.35), (2.6, 1.35))):
        c, d = (("WP_Mint", "WP_Pink"), ("WP_Pink", "WP_Mint"))[i in (1, 2)]; m = T((x, y, TZ)); q.lathe([(0, .03), (.4, .03), (.62, .12), (.64, .17), (.42, .09), (0, .08)], c, m, 12); [q.box((.09, .75, .05), "WP_Steel", m @ T((k * .85, 0, .03)), 0) for k in (-1, 1)]; q.lathe([(0, 0), (.2, 0), (.28, .75), (.22, .75), (.18, .2), (0, .2)], d, m @ T((1.25, .35 if y < 0 else -.35, 0)), 10)
    m = T((0, 0, TZ)); q.lathe([(0, .04), (.5, .04), (.75, .2), (.7, .22), (.45, .12), (0, .12)], "WP_White", m, 12); [q.lathe([(0, .1), (.22, .12), (.24, .24), (.12, .36), (0, .38)], "WP_Bun", m @ T((.26 * math.cos(a), .26 * math.sin(a), 0)), 8) for a in (0, 2.1, 4.2)]; burger(q, m @ T((-1.25, .1, .02))); [q.lathe([(0, 0), (.2, .06), (.22, .22), (0, .36)], "WP_Red", m @ T((1.1 + a, b, 0)), 8) for a, b in ((0, 0), (.38, .2), (.3, -.25))]
    q.object(ID + "_TABLEWARE", SZ, r); col(ID, r, [((0, 0, TZ - .3), (10.6, 4.8, .6)), ((0, -4.5, BZ / 2), (10.6, 1.8, BZ)), ((0, 4.5, BZ / 2), (10.6, 1.8, BZ))]); return r
def bench(parent=None, loc=(0, 0, 0), turn=0.0):
    ID = W_ + "SOCIAL_BENCH_V01"; r = empty(ID, parent, loc, turn); p = Part(22); X1 = V((1, 0, 0))
    for i in range(3): p.box((8.2, .78, .4), "WP_WoodDark" if i == 1 else "WP_Wood", T((0, -1.05 + .84 * i, 2.0)), .09); bolts(p, T((0, -1.05 + .84 * i, 2.2)), [(-3, 0), (3, 0)], .13, "WP_Gold", .06)
    B0, B1 = V((0, .75, 0)), V((0, 1.95, 5.3)); d = (B1 - B0).normalized(); m = lambda z: T(B0 + d * z) @ R(-math.atan2(1.2, 5.3), 4, "X")
    for x in (-3, 3): p.beam(B0 + X1 * x, B1 + X1 * x, .62, .7, "WP_Wood", up=X1, bevel=.08); p.box((.7, .62, 1.85), "WP_Wood", T((x, -1.0, .93)), .08); p.box((.6, 2.4, .5), "WP_Wood", T((x, -.1, 1.58)), .07)
    for i, z in enumerate((3.1, 4.05, 5.0)): p.box((8.2, .36, .78), "WP_Wood" if i != 1 else "WP_WoodDark", m(z) @ T((0, -.48, 0)), .09); [p.stud("WP_Gold", m(z) @ T((x, -.66, 0)) @ XF, .13, .08, 6) for x in (-3, 3)]
    p.object(ID, SZ, r); col(ID, r, [((0, -.1, 1.1), (8.2, 2.7, 2.2)), ((0, 1.4, 3.6), (8.2, .5, 3.6), R(-math.atan2(1.2, 5.3), 4, "X"))]); return r
def stump(parent=None, loc=(0, 0, 0), turn=0.0, tag=""):
    ID = W_ + "CAMPFIRE_SEAT_LOG_V01"; p = Part(23 + len(tag)); n = 12; rg = random.Random(3); J = [rg.uniform(.94, 1.06) for _ in range(n)]; t = bmesh.new(); L = [[t.verts.new((r_ * J[i] * math.cos(2 * math.pi * i / n), r_ * J[i] * math.sin(2 * math.pi * i / n), z)) for i in range(n)] for r_, z in ((1.95, -.1), (1.66, .5), (1.55, 1.9), (1.62, 2.1), (1.5, 2.2))]
    [t.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i])) for a, b in zip(L, L[1:]) for i in range(n)]; bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, "WP_WoodDark", Matrix(), 2); p.lathe([(1.5, 2.17), (1.4, 2.24), (0, 2.26)], "WP_LogEnd", Matrix(), n); [p.lathe([(k, 2.24), (k, 2.29), (k - .1, 2.29), (k - .1, 2.24)], "WP_Wood", Matrix(), n) for k in (1.05, .55)]
    for a in (.4, 2.3, 4.4): p.beam((1.45 * math.cos(a), 1.45 * math.sin(a), .4), (2.4 * math.cos(a), 2.4 * math.sin(a), -.1), .7, .5, "WP_WoodDark", up=V((-math.sin(a), math.cos(a), 0)), bevel=.12)
    o = p.object(ID + tag, SZ, parent, loc); o.rotation_euler.z = turn; c = Part(); c.cyl(1.6, 2.25, "WP_Wood", T((0, 0, 1.12)), 8, 0); raw(c, ID + tag, o); return o
def tongue(p, x, y, h, r, bend, mat, n=7):
    t = bmesh.new(); L = []; pr = ((0, .55), (.14, .95), (.3, 1.0), (.5, .72), (.7, .42), (.87, .17))
    for z, k in pr: c = V((x + bend[0] * z * z, y + bend[1] * z * z, z * h)); L.append([t.verts.new(c + V((r * k * math.cos(2 * math.pi * i / n + z * 1.6), r * k * math.sin(2 * math.pi * i / n + z * 1.6), 0))) for i in range(n)])
    e, b = t.verts.new((x + bend[0] * 1.1, y + bend[1] * 1.1, h)), t.verts.new((x, y, -.05)); [t.faces.new((a[i], a[(i + 1) % n], c[(i + 1) % n], c[i])) for a, c in zip(L, L[1:]) for i in range(n)]; [(t.faces.new((L[-1][i], L[-1][(i + 1) % n], e)), t.faces.new((L[0][(i + 1) % n], L[0][i], b))) for i in range(n)]
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, mat, Matrix(), 0)
def mallow(p, a, b): tube(p, [a, b], .09, "WP_WoodDark", segs=6); d = (V(b) - V(a)).normalized(); m = T(V(b) - d * .35) @ d.to_track_quat("Z", "Y").to_matrix().to_4x4(); p.cyl(.3, .55, "WP_White", m, 10, .08); p.cyl(.27, .45, "WP_White", m @ T((0, 0, -.62)), 10, .08)
def campfire():
    ID = W_ + "CAMPFIRE_SET_V01"; r = empty(ID); p = Part(24); rg = random.Random(5); n = 14
    slab(p, [((10.6 + rg.uniform(-.7, .7)) * math.cos(a), (10.6 + rg.uniform(-.7, .7)) * math.sin(a)) for a in [2 * math.pi * i / 22 for i in range(22)]], .12, "WP_Dirt"); [slab(p, [(k * math.cos(a + 1), k * math.sin(a + 1)) for a in [2 * math.pi * i / 7 for i in range(7)]], .14, "WP_PathStone", T((x, y, .08))) for x, y, k in ((-6.6, .8, 1.0), (-8.9, -.7, 1.1), (6.7, -.6, 1.05), (9.0, .7, 1.0), (.4, -6.4, .9), (-1.5, -8.6, 1.0), (2.2, -8.8, .8))]
    for c in range(2):                                        # two courses of cut stone, joints staggered
        for i in range(n): a = 2 * math.pi * (i + .5 * c) / n; p.box((1.3, 1.62 - .06 * c, .98), "WP_Stone", T(((3.9 - .05 * c) * math.cos(a), (3.9 - .05 * c) * math.sin(a), .6 + .98 * c)) @ R(a, 4, "Z") @ R(rg.uniform(-.03, .03), 4, "X"), .16)
    p.lathe([(3.35, .2), (3.35, .9), (0, 1.05)], "WP_Dark", Matrix(), 14); [p.lathe([(0, 0), (.34, .05), (.3, .25), (0, .34)], "WP_GlowFlame" if i % 2 else "WP_Dark", T((k * math.cos(a), k * math.sin(a), .95)), 6) for i, (a, k) in enumerate((2.4 * j, .8 + .22 * j) for j in range(9))]
    for i in range(6): a = 2 * math.pi * i / 6 + .2; log(p, (2.7 * math.cos(a), 2.7 * math.sin(a), 1.15), (.25 * math.cos(a + .5), .25 * math.sin(a + .5), 2.75), .36, "WP_WoodDark", 8)
    mallow(p, (6.3, -4.6, 2.5), (2.6, -1.7, 3.9)); mallow(p, (4.2, -7.4, .3), (.6, -6.4, .32)); p.object(ID, SZ, r)
    F = lambda nm, L, m: (lambda q: ([tongue(q, *l, m) for l in L], q.object(ID + nm, SZ, r, (0, 0, 1.3)))[1])(Part())
    fl = [F("_FLAME_OUTER", [(0, 0, 6.2, 1.5, (.5, 0)), (1.0, .5, 4.2, .95, (.6, .3)), (-1.0, .4, 4.6, 1.0, (-.5, .3)), (.3, -1.1, 3.9, .95, (.2, -.5)), (-.6, -.9, 3.4, .8, (-.5, -.3)), (-.2, 1.2, 3.6, .85, (0, .5))], "WP_GlowFlame"), F("_FLAME_MID", [(.1, -.75, 4.4, 1.0, (.35, -.5)), (-.8, -.35, 3.3, .85, (-.5, -.4)), (.9, -.3, 3.1, .85, (.6, -.3)), (0, .95, 3.5, .9, (.1, .5))], "WP_GlowFlameMid"), F("_FLAME_CORE", [(.1, -1.15, 2.7, .72, (.2, -.45)), (-.95, -.75, 1.9, .5, (-.3, -.35)), (1.05, -.7, 1.9, .5, (.35, -.3)), (0, 1.35, 2.2, .6, (0, .4))], "WP_GlowFlameCore")]
    for k, o in enumerate(fl):                               # flicker: uneven stretch and twist, closing after 360 frames
        N = 30 + 6 * k; a = [(rg.uniform(.92, 1.06), rg.uniform(.84, 1.16), rg.uniform(-.14, .14)) for _ in range(N)]; a.append(a[0])
        for i, (w, h, tw) in enumerate(a): f = 1 + i * LOOP / N; o.scale = (w, w, h); o.rotation_euler.z = tw; o.keyframe_insert("scale", frame=f); o.keyframe_insert("rotation_euler", index=2, frame=f)
        o.animation_data.action.name = o.name + "_FLICKER"
    for k in range(5):                                       # embers rise, shrink and start again
        q = Part(); q.lathe([(0, -.22), (.15, 0), (0, .3)], "WP_GlowFlameMid", Matrix(), 5); a = 2.5 * k; o = q.object(ID + f"_EMBER_{k + 1}", SZ, r, (0, 0, 5)); P = 90; off = 18 * k
        for c in range(-1, 5):
            for u in (0, .15, .5, .85, 1 - 1e-3): f = 1 + c * P + off + u * P; sc = max(.01, math.sin(math.pi * min(1, u)) ** .5); o.location = (.9 * math.cos(a) + .5 * math.sin(3 * u + a), .9 * math.sin(a) + .4 * math.cos(3 * u), 4.5 + 6 * u); o.scale = (sc,) * 3; o.keyframe_insert("location", frame=f); o.keyframe_insert("scale", frame=f)
        o.animation_data.action.name = o.name + "_RISE"
    for i, a in enumerate((38, -36, -68, 142, 216, 248)): u = math.radians(a); stump(r, (8.4 * math.cos(u), 8.4 * math.sin(u), .1), a * .1, f"_{'ABCDEF'[i]}")
    bench(r, (0, 8.3, .1)); col(ID, r, [((3.9 * math.cos(a), 3.9 * math.sin(a), 1), (1.4, 1.8, 2.1), R(a, 4, "Z")) for a in [2 * math.pi * i / n for i in range(n)]]); return r


D_ = "DOCK_"; X_ = "SHOP_SNACKS_"
def one(f, lab, cu, det=()): return lambda: (f(empty(W_ + X_ + {sign: "SIGN_V01", awning: "AWNING_V01", aircon: "AIRCON_V01", counter: "COUNTER_V01"}[f])) if f in (sign, awning, aircon, counter) else f(), lab, cu, [W_ + d for d in det])[1:]
ALL = {
    D_ + "FISHING_PLATFORM_V01": one(dock, DOCKL, {"Rope wraps and post": ((-DX, -DY, 3.6), (-.7, -1, .5), 7), "Cleat": ((8.4, -5.2, 1), (.4, -1, .8), 4), "Crates and barrel": ((-6, 6, 3), (.5, -1, .7), 11), "Beam, bolt and brace": ((0, -10, -2), (-.4, -1, .1), 11), "Ladder top": ((5, -10, 1), (.5, -1, .5), 9)}, (D_ + "FISHING_PLATFORM_V01", D_ + "FISHING_PLATFORM_V01_ROPES_FITTINGS", D_ + "LADDER_V01", D_ + "CRATE_V01_A")),
    D_ + "LADDER_V01": one(dock_ladder, {"Hook over deck": (1.45, .7, 3.4), "Rope lashing": (-1.45, 0, -.95), "Round rung": (0, 0, -3.5)}, {"Lashing": ((-1.45, 0, -1), (-.4, -1, .4), 3)}),
    D_ + "FISHING_GEAR_V01": one(gear, GEARL, {"Reel": ((-3.7, -1.8, 2), (.3, -1, .3), 2.8), "Tackle box latches": ((1.1, -5.3, 1), (-.3, -1, .5), 4), "Fish bucket": ((3.7, -.4, 1.8), (.3, -1, .6), 5), "Bobber and hook": ((.4, -.8, 7), (0, -1, .1), 4)}, (D_ + "FISHING_ROD_V01", D_ + "TACKLE_BOX_V01", D_ + "FISH_BUCKET_V01", D_ + "CRATE_V01")),
    D_ + "FISHING_ROD_V01": one(rod, {"Grip": (0, 0, .8), "Teal reel": (.16, -1.2, 2), "Line guide": (.85, -.3, 5.9), "Bobber": (3.3, 0, 7)}, {"Reel and crank": ((.2, -.7, 2), (.8, -1, .3), 2.6), "Bobber and hook": ((3.3, 0, 6.6), (0, -1, .1), 2.6)}, (D_ + "FISHING_ROD_V01", D_ + "FISHING_ROD_V01_REEL", D_ + "FISHING_ROD_V01_BOBBER")),
    D_ + "TACKLE_BOX_V01": one(tackle, {"Handle": (0, 0, 2.4), "Latch": (-.95, -.95, 1.4), "Metal corner": (1.5, -.8, .3)}, {"Latches": ((0, -1, 1.2), (-.3, -1, .4), 2.6)}, (D_ + "TACKLE_BOX_V01", D_ + "TACKLE_BOX_V01_LID")),
    D_ + "FISH_BUCKET_V01": one(bucket, {"Fish": (-.6, 0, 3.4), "Rope handle": (0, -1.6, 1.25), "Metal bucket": (1.1, -.6, .8)}, {"Fish and rim": ((0, 0, 2.6), (-.3, -1, .8), 3.6)}, (D_ + "FISH_BUCKET_V01", D_ + "FISH_BUCKET_V01_FISH_1")),
    D_ + "CRATE_V01": one(crate, {"Lid": (0, -.5, 4), "Metal corner": (-1.9, -2.1, 3), "Diagonal brace": (0, -2, 1.7)}, {"Corner and rivets": ((-1.8, -2, 3.2), (-.7, -1, .6), 2.6)}, (D_ + "CRATE_V01", D_ + "CRATE_V01_LID")),
    "SHOP_SNACKS_V01": one(shop, {"Bulb sign": (4, -11.6, 21), "Striped awning": (-6, -13.5, 11.4), "Glass door": (6.4, -8.5, 6), "Counter": (-7, -9.8, 3.8), "Cross brace": (-11.2, 2, 6.4), "Corrugated roof": (-7, 0, 17.7), "Bolted post": (-11, -10, 2)}, {"Counter and machines": ((-3, -9, 6), (-.15, -1, .12), 13), "Sign and bulbs": ((0, -11.5, 20.6), (-.4, -1, .2), 14), "Post plates and brace": ((-11, -8, 3), (-.9, -.8, .3), 8), "Roof truss and fan": ((4, 3, 20), (.7, 1, .9), 14), "Rear door and pipes": ((4, 9, 7), (.35, 1, .2), 15), "Rear ladder": ((-7, 11, 17), (-.5, 1, .5), 10)}, ("SHOP_SNACKS_V01", "SHOP_SNACKS_V01_ROOF", X_ + "COUNTER_V01", X_ + "AWNING_V01")),
    X_ + "SIGN_V01": one(sign, {"Letters": (0, -11.9, 20.6), "Bulbs": (-6.4, -11.7, 22), "Roof struts": (3, -9, 22.6)}, {"Bulbs and letters": ((-4.5, -11.7, 21.5), (-.3, -1, .2), 5)}, (X_ + "SIGN_V01", X_ + "SIGN_V01_BULBS")),
    X_ + "AWNING_V01": one(awning, {"Scallops": (-4, -14, 10.2), "Stripes": (3, -12, 12), "Strut": (9.9, -11, 10.7)}, {"Scallops": ((-8, -14, 10.6), (-.4, -1, .4), 5)}),
    X_ + "AIRCON_V01": one(aircon, {"Fan": (7, 3.4, 21.4), "Side grille": (8.7, 3, 19.9), "Duct": (3.4, 3.4, 20.2)}, {"Fan": ((7, 3.4, 21.3), (.4, -1, 1.2), 4), "Duct": ((3.4, 3.4, 20), (-.6, -1, .5), 4)}, (X_ + "AIRCON_V01", X_ + "AIRCON_V01_FAN")),
    X_ + "COUNTER_V01": one(counter, {"Food case": (-7.4, -9, 5.4), "Till": (-4.1, -8.3, 5.4), "Drinks machines": (.2, -8.6, 5.4), "Menu boards": (-2, -7.6, 10), "Food tray": (1.7, -9.8, 4.2)}, {"Food tray": ((1.7, -9.3, 4.4), (-.3, -1, .6), 3.6), "Case, till and sauces": ((-5.6, -8.6, 4.9), (-.2, -1, .4), 7), "Drinks machines": ((.9, -8.3, 5.2), (.2, -1, .3), 5.5)}, (X_ + "COUNTER_V01", X_ + "COUNTER_V01_TACO", X_ + "COUNTER_V01_BURGER", X_ + "COUNTER_V01_DRINK")),
    "SOCIAL_PICNIC_BENCH_V01": one(picnic, {"Tableware": (2.6, -1.3, 3.9), "Bench seat": (-4, -4.6, 2.1), "Splayed leg": (-3.7, -2.9, .7), "Table brace": (2, 0, 2.4)}, {"Plates and food": ((0, 0, 3.9), (-.3, -1, .9), 6.5), "Leg joint": ((-4, -3, 1.6), (-1, -.5, .2), 4.5)}, ("SOCIAL_PICNIC_BENCH_V01", "SOCIAL_PICNIC_BENCH_V01_TABLEWARE")),
    "SOCIAL_BENCH_V01": one(bench, {"Back boards": (2, 1.2, 4.6), "Seat": (-2, -1, 2.2), "Gold bolts": (-3, -1.1, 2.3)}, {"Seat joint": ((-3, 0, 2.6), (-.8, -1, .4), 4)}),
    "CAMPFIRE_SET_V01": one(campfire, {"Flame": (0, 0, 5.5), "Stone ring": (-3.2, -3.4, 1.8), "Seat log": (-6.6, -5, 2.2), "Bench": (3, 9, 4.6), "Marshmallow stick": (4, -2.8, 3.4), "Embers": (.6, 0, 8.6)}, {"Fire and stone ring": ((0, 0, 2.6), (-.3, -1, .6), 10), "Marshmallows": ((3, -2, 3.7), (.2, -1, .5), 3), "Seat log": ((-6.8, -4.9, 1.2), (-.4, -1, .7), 5)}, ("CAMPFIRE_SET_V01", "CAMPFIRE_SET_V01_FLAME_OUTER", "CAMPFIRE_SEAT_LOG_V01_A", "SOCIAL_BENCH_V01")),
    "CAMPFIRE_SEAT_LOG_V01": one(stump, {"Cut top": (0, 0, 2.3), "Bark": (-1.4, -.9, 1), "Root": (-1.6, -1.6, .1)}, {"Rings": ((0, 0, 2.2), (-.3, -1, 1), 3.6)}),
}
if __name__ == "__main__":
    want = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    for k, f in ALL.items():
        if want and k not in want: continue
        ID = W_ + k; new_scene(); lab, cu, det = f(); s = bpy.context.scene; s["labels"], s["closeups"], s["detached"] = json.dumps(lab), json.dumps(cu), json.dumps(det); s.frame_start, s.frame_end = 1, LOOP; s.frame_set(1)
        m = [o for o in s.objects if o.type == "MESH" and not o.hide_render]; assert all(o.data.uv_layers for o in m); miss = [d for d in det if d not in s.objects]; assert not miss, miss
        print("ASSET", ID, "tris", sum(tris(o) for o in m), {o.name[10:]: tris(o) for o in m if tris(o) > 3000})
        bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", ID + ".blend"))
