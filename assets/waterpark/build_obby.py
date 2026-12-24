"""Stage 5: trampolines (PDF pages 10, 12), logs, stones and lily pads (page 13), cargo net (page 14). z = 0 is the waterline; the river bed is at -7."""
import sys, os, math, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wp_timber import *
OB = "OBBY"; BEDZ = -7.0; Z1 = V((0, 0, 1)); Q = "WATERPARK_OBBY_"
pol = lambda a, r=1.0, z=0.0: V((r * math.cos(a), r * math.sin(a), z))
face = lambda a, r, z=0.0: T(pol(a, r, z)) @ pol(a).to_track_quat("Z", "Y").to_matrix().to_4x4()      # local Z points outwards, local Y up
def bob(o, amp, rx, ry, ph=0.0, turns=3):
    """Floating motion around the rest pose; closes after 360 frames."""
    z0, b = o.location.z, o.rotation_euler.copy()
    for i in range(turns * 4 + 1):
        k, f = math.pi / 2 * i + ph, 1 + i * LOOP / (turns * 4); o.location.z = z0 + amp * math.sin(k); o.rotation_euler = (b.x + math.radians(rx) * math.sin(k + 1), b.y + math.radians(ry) * math.sin(k + 2.4), b.z)
        o.keyframe_insert("location", index=2, frame=f); o.keyframe_insert("rotation_euler", frame=f)
    o.animation_data.action.name = o.name + "_BOB"
def empty(name): r = bpy.data.objects.new(name + "_ROOT", None); r.empty_display_size = 3; bpy.data.collections[OB].objects.link(r); return r


# ---- jump mat with springs; the middle dips on a two-bone rig
RM, ZM = 6.0, 1.5
def octk(a, oct_): return 1 / math.cos((a + math.pi / 8) % (math.pi / 4) - math.pi / 8) if oct_ else 1.0        # flat sides face the axes
def jump_mat(name, oct_, parent=None, loc=(0, 0, 0)):
    p = Part(); n = 32; A = [2 * math.pi * i / n + (math.pi / 8 if oct_ else 0) for i in range(n)]; t = bmesh.new(); top = []; bot = []
    for r in (1.4, 2.8, 4.2, 5.4): top.append([t.verts.new(pol(a, r * octk(a, oct_), .08)) for a in A]); bot.append([t.verts.new(pol(a, r * octk(a, oct_), -.08)) for a in A])
    for R_, s in ((top, 1), (bot, -1)):
        c = t.verts.new((0, 0, .08 * s))
        for i in range(n):
            j = (i + 1) % n; t.faces.new((c, R_[0][i], R_[0][j])[::s])
            for u, v in zip(R_, R_[1:]): t.faces.new((u[i], v[i], v[j], u[j])[::s])
    p._add(t, "WP_JumpMat", Matrix(), 0)
    t = bmesh.new(); prof = ((5.35, .14), (5.9, .2), (RM, .05), (RM, -.12), (5.85, -.22), (5.35, -.14)); G = [[t.verts.new(pol(a, r * octk(a, oct_), z)) for r, z in prof] for a in A]
    for u, v in zip(G, G[1:] + G[:1]): [t.faces.new((u[k], u[(k + 1) % 6], v[(k + 1) % 6], v[k])) for k in range(6)]
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, "WP_JumpMat", Matrix(), 0)              # stitched edge band
    for i in range(16):
        a = 2 * math.pi * (i + .5) / 16; r = RM * octk(a, oct_); m = face(a, r - .3, .06); p.box((.6, .5, .5), "WP_Steel", m @ T((0, 0, .1)), .08)
        zz = [.3 + .13 * k for k in range(9)]; p.lathe([(0, .3)] + [(.21 if k % 2 else .11, z) for k, z in enumerate(zz)] + [(0, zz[-1])], "WP_Steel", m, 6); p.box((.5, .5, .2), "WP_Steel", m @ T((0, 0, 1.4)), .06)
    o = p.object(name, OB, parent, loc); c = Part(); c.cyl(RM, .4, "WP_JumpMat", R(math.pi / 8, 4, "Z"), 8 if oct_ else 16, 0); col = raw(c, name, parent); col.location = loc
    ad = bpy.data.armatures.new(name + "_RIG"); rig = bpy.data.objects.new(name + "_RIG", ad); bpy.data.collections["ANIMATION_RIGS"].objects.link(rig); rig.parent, rig.location = parent, loc
    bpy.context.view_layer.objects.active = rig; bpy.ops.object.mode_set(mode="EDIT")
    for b, z in (("Rim", -1.0), ("Centre", 0.0)): e = ad.edit_bones.new(b); e.head, e.tail = (0, 0, z), (0, 0, z + .8)
    ad.edit_bones["Centre"].parent = ad.edit_bones["Rim"]; bpy.ops.object.mode_set(mode="OBJECT")
    g, h = o.vertex_groups.new(name="Centre"), o.vertex_groups.new(name="Rim")
    for v in o.data.vertices:
        r = math.hypot(v.co.x, v.co.y) / (5.4 * octk(math.atan2(v.co.y, v.co.x), oct_)); w = max(0, 1 - r * r) if r < .99 else 0; g.add([v.index], w, "REPLACE"); h.add([v.index], 1 - w, "REPLACE")
    o.modifiers.new("Rig", "ARMATURE").object = rig; b = rig.pose.bones["Centre"]
    for f, d in ((1, 0), (5, -1.25), (10, .55), (15, -.28), (20, .12), (26, 0), (LOOP + 1, 0)): b.location = (0, d, 0); b.keyframe_insert("location", frame=f)     # bone Y is up
    rig.animation_data.action.name = name + "_COMPRESS"; rig.animation_data.action.use_fake_user = True; return o
def mats():
    a = jump_mat(Q + "JUMP_MAT_V01_ROUND", False, None, (-8.4, 0, 0)); b = jump_mat(Q + "JUMP_MAT_V01_OCTAGONAL", True, None, (8.4, 0, 0)); bpy.context.scene["still"] = 5
    return {"Round mat": (-8.4, -2, .1), "Octagonal mat": (8.4, -2, .1), "Spring clip": (-8.4 + 5.6, -2.3, .2)}, {"Springs and clips": ((-3.2, -2.6, 0), (.3, -1, .8), 5)}, [a.name, b.name]


# ---- trampolines
RC, RX, RZ, ZC = 8.7, 1.72, 1.85, .75                       # collar centre radius, tube half sizes, centre height
def handle(p, m, w=1.5, h=.95):
    tube(p, [(-w, 0, -.15), (-w, 0, h * .7), (-w + .35, 0, h), (w - .35, 0, h), (w, 0, h * .7), (w, 0, -.15)], .27, "WP_Orange", m, 8)
    for s in (-1, 1): p.cyl(.52, .24, "WP_Orange", m @ T((s * w, 0, .02)), 8, .08)
def chain(p, a, b):
    a, b = V(a), V(b); d = b - a; n = round(d.length / .98); q = d.to_track_quat("Z", "Y").to_matrix().to_4x4(); c = d.length / n
    for i in range(n): p.lathe([(.4 + .13 * math.cos(x), .13 * math.sin(x)) for x in (math.pi / 4, 3 * math.pi / 4, 5 * math.pi / 4, 7 * math.pi / 4)], "WP_Steel", T(a + d * (i + .5) / n) @ q @ R(math.pi / 2 * (i % 2), 4, "Z") @ Matrix.Diagonal((1, 1, c / .8 * 1.02, 1)) @ R(math.pi / 2, 4, "Y"), 8, True)
def trampoline(oct_):
    ID = Q + ("TRAMPOLINE_OCTAGONAL_V01" if oct_ else "TRAMPOLINE_CIRCULAR_V01"); p = Part(); m = 8 if oct_ else 12; sub = 1 if oct_ else 4; off = math.pi / m if oct_ else 0
    for g in range(8):                                        # eight welded panels; blue faces the ladder
        t = bmesh.new(); a0 = -math.pi / 2 + (g - .5) * math.pi / 4
        rg = [[t.verts.new(pol(a, (RC + RX * math.cos(x)) * (1 / math.cos(math.pi / 8) if oct_ else 1), ZC + RZ * math.sin(x))) for x in [2 * math.pi * j / m + off for j in range(m)]] for a in [a0 + math.pi / 4 * i / sub for i in range(sub + 1)]]
        for u, v in zip(rg, rg[1:]): [t.faces.new((u[j], v[j], v[(j + 1) % m], u[(j + 1) % m])) for j in range(m)]
        t.normal_update(); t.faces.ensure_lookup_table(); f = t.faces[0]; c = f.calc_center_median(); k = pol(math.atan2(c.y, c.x), RC, ZC)
        if f.normal.dot(c - k) < 0: bmesh.ops.reverse_faces(t, faces=t.faces[:])
        p._add(t, "WP_Blue" if g % 2 == 0 else "WP_Yellow", Matrix(), 0)
    RO = RC + RX
    for a in (math.pi / 4, 3 * math.pi / 4, 5 * math.pi / 4, 7 * math.pi / 4):
        f = face(a, RO - .08, ZC); p.box((2.1, 2.1, .34), "WP_Orange", f @ T((0, 0, .1)), .1); [p.stud("WP_Steel", f @ T((x, y, .26)), .2, .14, 6) for x in (-.72, .72) for y in (-.72, .72)]
        p.box((.34, .9, .8), "WP_Orange", f @ T((0, -.1, .55)), .1)
    for a in (0, math.pi):
        handle(p, face(a, RO - .05, ZC))
        if oct_: handle(p, T(pol(a, RC, ZC + RZ - .15)) @ R(a - math.pi / 2, 4, "Z"), 1.7, 1.0)
    f = face(math.pi / 2, RO - .05, ZC)
    if oct_: p.box((1.3, 1.3, .3), "WP_Steel", f @ T((0, .3, .1)), .1); p.lathe([(.62 + .15 * math.cos(x), .15 * math.sin(x)) for x in (0, 1.57, 3.14, 4.71)], "WP_Steel", f @ T((0, -.4, .42)), 10, True)
    else: handle(p, f)
    for i in range(8): a = math.pi / 8 + math.pi / 4 * i + (math.pi / 8 if oct_ else 0); k = octk(a, oct_); u, v = pol(a, (RC - RX * .6) * k, ZC - RZ * .72), pol(a, (RM - .25) * k, ZM - .15); p.beam(u, v, .22, .22, "WP_Steel", up=pol(a + math.pi / 2), bevel=0); p.box((.9, .9, .2), "WP_Steel", face(a, (RC - RX * .62) * k, ZC - RZ * .72) @ R(math.radians(52), 4, "X"), .06)
    o = p.object(ID, OB)
    c = Part(); [c.lathe([((RC + RX * x) * (1.05 if oct_ else 1), ZC + RZ * z) for x, z in ((1, -.4), (1, .4), (.5, .95), (-.5, .95), (-1, .4), (-1, -.4), (0, -1))], "WP_Blue", R(math.pi / 8, 4, "Z") if oct_ else Matrix(), 8 if oct_ else 16, True)]; raw(c, ID, o)
    jump_mat(Q + "JUMP_MAT_V01_" + ("OCTAGONAL" if oct_ else "ROUND"), oct_, o, (0, 0, ZM))
    p = Part(); tz = ZC + RZ; L0, L1 = V((0, -RO - .55, tz - .3)), V((0, -RO - 1.5, -3.6))     # ladder hooked over the collar, down into the water
    for s in (-1, 1):
        x = V((s * 1.55, 0, 0)); tube(p, [x + V(q) for q in ((0, -RC + .5, tz - .3), (0, -RC + .4, tz + .9), (0, -RC - .1, tz + 1.35), (0, -RC - .9, tz + 1.3), (0, L0.y + .15, tz + .6), L0, L1)], .25, "WP_Steel", segs=8); p.box((.8, .8, .6), "WP_Blue", T(x + L1), .12); p.cyl(.5, .22, "WP_Blue", T(x + V((0, -RC + .5, tz - .1))), 8, .06)
    for k in (.1, .35, .6, .85): p.box((3.1, .62, .36), "WP_Yellow", T(L0.lerp(L1, k)), .1)
    p.object(ID + "_LADDER", OB, o); c = Part(); c.beam(L0 + Z1 * 1.2, L1, 3.6, .7, "WP_Steel", up=V((0, 1, 0)), bevel=0); raw(c, ID + "_LADDER_CLIMB", o)
    p = Part()                                                # four mooring chains to the river bed
    for a in (math.pi / 4, 3 * math.pi / 4, 5 * math.pi / 4, 7 * math.pi / 4): e = pol(a, RO + 2.6, BEDZ + .2); chain(p, pol(a, RO + .62, ZC - .5), e); p.box((1.8, 1.8, .5), "WP_Steel", T(e) @ R(a, 4, "Z"), .1)
    p.object(ID + "_CHAINS", OB, o); bob(o, .14, .7, .8, 1.3 if oct_ else 0, 2)
    return ({"Boarding ladder": (0, -RO - 1.2, 0), "Jump mat": (0, 1, ZM), "Mooring plate": (-RO * .71, -RO * .71, ZC), "Mooring chain": (-RO * .8, -RO * .8, -4), "Grab handle": (-RO - .8, 0, ZC), "Springs": (3.6, -5.4, ZM), "Inflatable collar": (RC * .7, -RC * .7, tz)},
            {"Springs and mat edge": ((3, -6, 1.6), (.25, -.8, 1), 6), "Plate and chain": ((-7.8, -7.8, 0), (-1, -.8, .3), 6), "Ladder": ((0, -11, .6), (-.7, -1, .5), 9), "Handle": ((RO, 0, 1.6), (1, -.8, .6), 6)}, [ID, ID + "_LADDER", ID + "_CHAINS", Q + "JUMP_MAT_V01_" + ("OCTAGONAL" if oct_ else "ROUND")])


# ---- logs, stones, pads
def flog(name, L, r, big, parent=None, loc=(0, 0, .3), ph=0.0, turn=0.0):
    """Floating log along local X with rope wraps; the big one has steel bands and shackles."""
    p = Part(int(L + ph * 7)); X = R(math.pi / 2, 4, "Y"); log(p, (-L / 2, 0, 0), (L / 2, 0, 0), r, "WP_Wood"); [p.lathe([(r * .62, 0), (r * .62, .06), (r * .5, .06)], "WP_WoodDark", T((s * (L / 2 + .02), 0, 0)) @ R(s * math.pi / 2, 4, "Y"), 12) for s in (-1, 1)]
    for s in (-1, 1):
        ring(p, r, T((s * 4.3, 0, 0)) @ X, n=3, th=.26)
        if big:
            p.lathe([(r - .05, -.6), (r + .16, -.6), (r + .16, .6), (r - .05, .6)], "WP_Steel", T((s * (L / 2 - 1.1), 0, 0)) @ X, 12)
            for a in range(6): u = math.radians(60 * a + 30); p.stud("WP_Gold", T((s * (L / 2 - 1.1), (r + .14) * math.cos(u), (r + .14) * math.sin(u))) @ V((0, math.cos(u), math.sin(u))).to_track_quat("Z", "Y").to_matrix().to_4x4(), .26, .16, 6)
            p.cyl(.4, .5, "WP_Steel", T((s * (L / 2 + .2), 0, 0)) @ X, 8, .08); p.lathe([(.55 + .16 * math.cos(x), .16 * math.sin(x)) for x in (0, 1.57, 3.14, 4.71)], "WP_Steel", T((s * (L / 2 + .55), 0, -.45)) @ R(math.pi / 2, 4, "X"), 10, True)
    o = p.object(name, OB, parent, loc); o.rotation_euler.z = turn; c = Part(); c.cyl(r, L, "WP_Wood", X, 8, 0); raw(c, name, o); bob(o, .16, 3.0, .9, ph); return o
SH = {"A": (8, 3.0, 1, 1, .9), "B": (7, 3.0, 1.18, .88, 1.2), "C": (6, 2.5, 1, .95, .6)}      # sides, radius, stretch x, y, height above water
def stone(name, k, parent=None, loc=(0, 0, 0), turn=0.0, size=1.0):
    n, r, sx, sy, h = SH[k]; r *= size; p = Part(ord(k)); G = Matrix.Diagonal((sx, sy, 1, 1)); rg = random.Random(ord(k)); t = bmesh.new(); J = [(rg.uniform(.93, 1.06), rg.uniform(-.09, .09)) for _ in range(n)]
    L = [[t.verts.new(pol(2 * math.pi * i / n + J[i][1], q * r * J[i][0], z)) for i in range(n)] for q, z in ((.8, h), (.98, h - .45), (1.04, h - 1.6), (1.0, -2.8), (1.16, -3.2), (1.24, BEDZ - .4))]
    t.faces.new(L[0]); [t.faces.new((a[i], b[i], b[(i + 1) % n], a[(i + 1) % n])) for a, b in zip(L, L[1:]) for i in range(n)]; bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    t.faces.ensure_lookup_table()
    if t.faces[0].normal.z < 0: bmesh.ops.reverse_faces(t, faces=t.faces[:])
    p._add(t, "WP_Stone", G, 0)
    o = p.object(name, OB, parent, loc); o.rotation_euler.z = turn; c = Part(); c.lathe([(0, BEDZ), (r * 1.05, BEDZ), (r * .95, h), (0, h)], "WP_Stone", G, 8); raw(c, name, o); return o
def pad(name, parent=None, loc=(0, 0, .12), ph=0.0, turn=0.0, k=1.0):
    p = Part(); n = 20; g = math.radians(17); A = [g + (2 * math.pi - 2 * g) * i / n for i in range(n + 1)]; t = bmesh.new(); r = 3.1 * k
    E = [[t.verts.new(pol(a, r * q, z)) for a in A] for q, z in ((.86, .14), (.97, .34), (1, .26), (.95, -.12))]; c, d = t.verts.new((.5 * k, 0, .14)), t.verts.new((.5 * k, 0, -.12))
    for i in range(n): t.faces.new((c, E[0][i], E[0][i + 1])); t.faces.new((d, E[3][i + 1], E[3][i])); [t.faces.new((a[i], b[i], b[i + 1], a[i + 1])) for a, b in zip(E, E[1:])]
    t.faces.new([c, d] + [e[0] for e in E[::-1]]); t.faces.new([d, c] + [e[-1] for e in E]); bmesh.ops.recalc_face_normals(t, faces=t.faces[:]); p._add(t, "WP_Lily", Matrix(), 0)
    for i in range(7): a = A[0] + (A[-1] - A[0]) * (i + .5) / 7; u, v = V((.5 * k, 0, .15)) + pol(a, .15), pol(a, r * .84, .15); p.beam(u, v, .16, .14, "WP_LilyVein", up=pol(a + math.pi / 2), bevel=0)
    o = p.object(name, OB, parent, loc); o.rotation_euler.z = turn; c = Part(); c.cyl(r * .97, .4, "WP_Lily", Matrix(), 10, 0); raw(c, name, o); bob(o, .09, 1.6, 1.4, ph, 2); return o
def rope(p, a, b, s, r=.2, n=6): tube(p, sag(a, b, s, n), r, "WP_Rope", segs=6)
def course():
    """Two pairs of rope-tied logs with stones between them; the route runs along local Y."""
    ID = Q + "LOGS_STONES_V01"; r = empty(ID)
    for i, (y, L, q, big) in enumerate(((-14.5, 13, 1.6, 1), (-9.5, 10.4, 1.4, 0), (9.5, 10.4, 1.4, 0), (14.5, 13, 1.6, 1))): flog(Q + f"FLOATING_LOG_V01_{'ABCD'[i]}", L, q, big, r, (0, y, .3), i * 1.4)
    for i, (k, x, y, a) in enumerate((("A", -.8, -4.9, 0), ("B", .9, 0, 0), ("A", -.7, 5.0, .4), ("C", -8.0, -.6, .3), ("B", 8.6, -2.2, 1.2))): stone(Q + f"STEPPING_STONE_V01_{k}{i + 1}", k, r, (x, y, 0), a, .76 if i < 3 else 1)
    for i, (x, y, a, k) in enumerate(((-8.6, -6.6, 2.6, .85), (9.6, -8.6, .3, .8), (-8.2, 6, 3.4, .85), (8, 5.6, -.4, .9), (2.7, 2.9, 1.9, .4))): pad(Q + f"LILY_PAD_V01_{i + 1}", r, (x, y, .12), i * 1.1, a, k)
    p = Part()
    for s in (-1, 1): [rope(p, (s * 4.3, a, .3 + ra * .8), (s * 4.3, b, .3 + rb * .8), d, n=k) for a, b, ra, rb, d, k in ((-13.1, -10.6, 1.4, 1.2, .1, 3), (-8.3, 8.3, 1.2, 1.2, .85, 10), (10.6, 13.1, 1.2, 1.4, .1, 3))]
    p.object(ID + "_ROPES", OB, r)
    return {"Floating log": (0, -14.5, 1.8), "Steel band": (-5.4, -14.5, 1.8), "Shackle": (-7.1, -14.5, 0), "Rope tie": (4.3, 0, .6), "Stepping stone": (.3, .3, 1.2), "Lily pad": (8, 5.6, .3)}, {"Band, bolts and shackle": ((-5.6, -14.5, .6), (-.7, -1, .5), 5.5), "Rope wraps": ((4.1, -12, 1), (.6, -1, .7), 7), "Stone": ((.3, .3, .6), (-.3, -1, .8), 7.5), "Lily pad": ((8, 5.6, .2), (.3, -1, .9), 7)}, [Q + "FLOATING_LOG_V01_A", Q + "FLOATING_LOG_V01_B", Q + "STEPPING_STONE_V01_A1", Q + "LILY_PAD_V01_1"]
def logs(): o = flog(Q + "FLOATING_LOG_V01", 13, 1.6, True); return {"Rope wraps": (-4.1, 0, 2), "Steel band, gold bolts": (5.4, -1, 1), "Shackle": (-7.1, 0, -.2), "Cut end": (-6.5, 0, .8)}, {"Band and shackle": ((-5.7, 0, .3), (-1, -1, .4), 5), "Rope wraps": ((4.1, 0, 1), (.2, -1, .5), 4.5)}, [o.name]
def stones(): N = [stone(Q + "STEPPING_STONE_V01_" + k, k, None, (x, 0, 0)).name for k, x in (("A", -9), ("B", 0), ("C", 8.4))]; return {"Shape A": (-9, 0, .9), "Shape B": (0, 0, 1.2), "Shape C": (8.4, 0, .6), "Wide base on river bed": (0, -3, -6)}, {"Top and bevel": ((0, 0, .8), (-.3, -1, .8), 8)}, N
def pads(): o = pad(Q + "LILY_PAD_V01"); return {"Raised rim": (0, -3, .4), "Leaf notch": (2.2, 0, .1), "Veins": (-1.4, .5, .3)}, {"Rim and veins": ((1, -.6, .2), (.6, -1, .9), 4)}, [o.name]


# ---- cargo net
def net():
    ID = Q + "CARGO_NET_V01"; r = empty(ID); p, q, c, cl = Part(7), Part(), Part(), Part(); HX, FY, ZX, Z0 = 7.8, 7.6, 13.2, .6; yl = lambda z: FY * (1 - (z - Z0) / (ZX - Z0)); TB = V((0, 0, ZX + 1.75)); UX = V((1, 0, 0)); lb = 2.4
    for x in (-HX, HX):
        for s in (-1, 1):                                     # stone bases stand on the river bed; crossed legs sit side by side
            p.box((4.2, 4.2, 5), "WP_Stone", T((x, s * FY, BEDZ + 2.2)), .4); p.box((3.7, 3.7, 3.4), "WP_Stone", T((x, s * FY, -.9)), .5); [p.stud("WP_Stone", T((x + a, s * FY + b * s, .75)), .36, .26, 8) for a in (-1.25, 1.25) for b in (1.25,)]; c.box((3.8, 3.8, 7.6), "WP_Stone", T((x, s * FY, -3)), 0)
            xx = x + s * .03; zt = ZX + 3.2; a, b = V((xx, s * yl(.2), .2)), V((xx, s * yl(zt), zt)); p.beam(a, b, 1.5, 1.42, "WP_Wood", up=UX); c.beam(a, b, 1.5, 1.42, "WP_Wood", up=UX, bevel=0)
            d = (b - a).normalized(); o = 1 if x > 0 else -1; nx = V((o, 0, 0)); m = Matrix((d.cross(nx) * -1, d, nx)).transposed().to_4x4(); m = m if m.determinant() > 0 else Matrix((d.cross(nx), d, nx)).transposed().to_4x4()
            for z, h in ((ZX - 1.2, 3), (2.2, 2.2)):         # teal gusset plates with gold bolts, both faces
                k = V((x + o * .82, s * yl(z), z)); p.box((1.8, h, .3), "WP_Teal", T(k) @ m, .08); [p.stud("WP_Gold", T(k + d * e + nx * .13) @ m, .27, .18, 8) for e in (-h * .3, h * .3)]
                p.box((1.8, h, .3), "WP_Teal", T((x - o * .82, k.y, z)) @ m, .08)
        p.box((1.0, 2 * yl(4.2) + 2.2, 1.2), "WP_Wood", T((x + (1 if x > 0 else -1) * 1.45, 0, 4.4)), .14); [p.stud("WP_Gold", T((x + (1 if x > 0 else -1) * 1.93, s * yl(4.4), 4.4)) @ R((1 if x > 0 else -1) * math.pi / 2, 4, "Y"), .3, .2, 8) for s in (-1, 1)]
    p.box((20.4, 1.5, 1.5), "WP_Wood", T(TB)); c.box((20.4, 1.5, 1.5), "WP_Wood", T(TB), 0); LB = {}
    for s in (-1, 1): LB[s] = V((0, s * (yl(lb) + 1.15), lb)); p.beam(LB[s] - UX * 10.2, LB[s] + UX * 10.2, 1.1, 1.1, "WP_Wood"); c.beam(LB[s] - UX * 10.2, LB[s] + UX * 10.2, 1.1, 1.1, "WP_Wood", bevel=0)
    X = R(math.pi / 2, 4, "Y"); xs = [-5.4 + 1.8 * i for i in range(7)]
    for s in (-1, 1):
        a, b = LB[s] + V((0, s * .1, .6)), TB + V((0, s * .85, -.2)); d = b - a; n = d.normalized().cross(UX); n = n if n.y * s > 0 else -n; rows = [a + d * k for k in (.1, .26, .42, .58, .74, .9)]
        for x in xs:
            tube(q, [a + UX * x, b + UX * x], .2, "WP_Rope", segs=6); ring(q, .82, T(LB[s] + UX * x) @ X @ R(math.pi / 4, 4, "Z"), n=2, segs=4, th=.24, w=.34)
            for k in rows: q.lathe([(0, -.36), (.34, -.2), (.34, .2), (0, .36)], "WP_Rope", T(k + UX * x) @ n.to_track_quat("Z", "Y").to_matrix().to_4x4() @ R(math.pi / 2, 4, "Y") @ R(.6, 4, "X"), 6)
        for k in rows: tube(q, [k - UX * 6.5, k + UX * 6.5], .2, "WP_Rope", segs=6); [ring(q, .3, T(k + UX * e * 6.4) @ X, n=2, segs=6, th=.16, w=.24) for e in (-1, 1)]
        cl.beam(a - Z1 * 3.2 - V((0, -s * 1.6, 0)), b + Z1 * .6, 13, .5, "WP_Rope", up=n, bevel=0)
    for x in xs: ring(q, 1.08, T(TB + UX * x) @ X @ R(math.pi / 4, 4, "Z"), n=2, segs=4, th=.24, w=.34)
    p.object(ID, OB, r); q.object(ID + "_NET", OB, r); raw(c, ID, r); raw(cl, ID + "_CLIMB", r)
    return {"Top beam": (0, 0, ZX + 2.4), "Crossed legs": (-HX, -.6, ZX + 2.6), "Teal gusset": (-HX, -1.3, ZX - 1.2), "Rope net": (1, -4.6, 7.6), "Side tie": (9.8, 0, 4.4), "Lower beam": (4, -8, lb), "Stone base": (-HX, -FY - 1.8, -1)}, {"Gusset, bolts and top beam": ((-8, -1, 13.4), (-1, -.9, .4), 8), "Net knots": ((0, -4, 8), (-.3, -1, .5), 6), "Rope wraps on beam": ((2, 0, 15), (-.4, -1, .7), 6), "Foot and base": ((-8, -7.6, 1.4), (-.8, -1, .5), 8)}, [ID, ID + "_NET"]


ALL = {"TRAMPOLINE_CIRCULAR_V01": lambda: trampoline(False), "TRAMPOLINE_OCTAGONAL_V01": lambda: trampoline(True), "JUMP_MAT_V01": mats, "LOGS_STONES_V01": course, "FLOATING_LOG_V01": logs, "STEPPING_STONE_V01": stones, "LILY_PAD_V01": pads, "CARGO_NET_V01": net}
for k, f in ALL.items():
    ID = Q + k; new_scene(); lab, cu, det = f(); s = bpy.context.scene; s["labels"], s["closeups"], s["detached"] = json.dumps(lab), json.dumps(cu), json.dumps(det); s.frame_start, s.frame_end = 1, LOOP; s.frame_set(1)
    m = [o for o in s.objects if o.type == "MESH" and not o.hide_render]; assert all(o.data.uv_layers for o in m)
    print("ASSET", ID, "tris", sum(tris(o) for o in m), {o.name[15:]: tris(o) for o in m} if 1 < len(m) < 8 else "")
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", ID + ".blend"))
