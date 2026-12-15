# Builds the Base B decorative meshes (step 2.5a) in a Blender scene named "BaseB".
# Run inside Blender: exec(open(r"<repo>/assets/bases/BaseB_build.py").read())
#
# Units: 1 Blender unit = 1 stud. Positions below are written in Roblox axes
# (X right, Y up, front = -Z) and converted with B(); with FBX export
# -Z forward / Y up, Blender +Y becomes Roblox -Z, so the gate faces the plaza.
# One mesh object per colour group, one material each. The collection
# "BaseB_StudioPreview" only shows where the Studio gameplay parts go and is
# never exported.

import bpy, bmesh, math, random
from mathutils import Matrix, Vector

SCN = "BaseB"
scn = bpy.data.scenes.get(SCN) or bpy.data.scenes.new(SCN)
scn.unit_settings.system = 'METRIC'
scn.unit_settings.scale_length = 1.0


def fresh_collection(name):
    c = bpy.data.collections.get(name) or bpy.data.collections.new(name)
    if c.name not in scn.collection.children:
        scn.collection.children.link(c)
    for o in list(c.objects):
        d = o.data
        bpy.data.objects.remove(o, do_unlink=True)
        if isinstance(d, bpy.types.Mesh) and d.users == 0:
            bpy.data.meshes.remove(d)
    return c


coll = fresh_collection("BaseB_Meshes")
preview = fresh_collection("BaseB_StudioPreview")

PAL = {
    "Pink": (255, 143, 184), "Yellow": (255, 218, 88), "Blue": (112, 186, 245), "Mint": (128, 220, 150),
    "Lavender": (190, 152, 240), "Peach": (255, 176, 112), "Dirt": (138, 90, 56), "Wood": (176, 112, 58),
    "WoodLight": (236, 186, 120), "WoodDark": (108, 66, 36), "Metal": (96, 104, 124), "Cream": (255, 241, 214),
    "CartBody": (244, 205, 152), "Wheel": (92, 62, 44), "Bread": (222, 150, 70), "White": (255, 252, 246),
    "GreenDark": (46, 160, 76),
}
GROUP_COLOR = {}
G = {}


def B(p):
    x, y, z = p
    return Vector((x, -z, y))


def place(pos, yaw=0.0, local=None):
    M = Matrix.Translation(B(pos)) @ Matrix.Rotation(yaw, 4, 'Z')
    return M @ local if local is not None else M


def emit(group, color, bm, M):
    GROUP_COLOR[group] = color
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    g = G.setdefault(group, {"v": [], "f": []})
    off = len(g["v"])
    bm.verts.index_update()
    for v in bm.verts:
        g["v"].append(tuple(M @ v.co))
    for f in bm.faces:
        g["f"].append(tuple(off + v.index for v in f.verts))
    bm.free()


def box(group, color, size, pos, bevel=0.0, segs=1, yaw=0.0, mode="all", drop_bottom=False):
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    sx, sy, sz = size
    bmesh.ops.scale(bm, vec=Vector((sx, sz, sy)), verts=bm.verts)
    if bevel > 0:
        if mode == "all":
            edges = list(bm.edges)
        elif mode == "top":  # top ring + vertical edges
            edges = [e for e in bm.edges if not (e.verts[0].co.z < 0 and e.verts[1].co.z < 0)]
        else:  # "toponly": top ring
            edges = [e for e in bm.edges if e.verts[0].co.z > 0 and e.verts[1].co.z > 0]
        bmesh.ops.bevel(bm, geom=edges, offset=bevel, segments=segs, profile=0.5, affect='EDGES', clamp_overlap=True)
    if drop_bottom:
        bot = [f for f in bm.faces if all(v.co.z < -sy / 2 + 1e-4 for v in f.verts)]
        bmesh.ops.delete(bm, geom=bot, context='FACES')
    emit(group, color, bm, place(pos, yaw))


AXIS = {"Y": Matrix.Identity(4), "X": Matrix.Rotation(math.pi / 2, 4, 'Y'), "Z": Matrix.Rotation(math.pi / 2, 4, 'X')}


def cyl(group, color, r, h, pos, segs=16, axis="Y", yaw=0.0, bevel=0.0, bsegs=1, r2=None):
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, cap_ends=True, cap_tris=False, segments=segs, radius1=r,
                          radius2=(r if r2 is None else r2), depth=h)
    if bevel > 0:
        edges = [e for e in bm.edges if abs(e.verts[0].co.z - e.verts[1].co.z) < 1e-5]
        bmesh.ops.bevel(bm, geom=edges, offset=bevel, segments=bsegs, profile=0.5, affect='EDGES', clamp_overlap=True)
    emit(group, color, bm, place(pos, yaw, AXIS[axis]))


def sphere(group, color, r, pos, scale=(1, 1, 1), u=12, v=8, yaw=0.0, ico=None):
    bm = bmesh.new()
    if ico is not None:
        bmesh.ops.create_icosphere(bm, subdivisions=ico, radius=r)
    else:
        bmesh.ops.create_uvsphere(bm, u_segments=u, v_segments=v, radius=r)
    bmesh.ops.scale(bm, vec=Vector((scale[0], scale[2], scale[1])), verts=bm.verts)
    emit(group, color, bm, place(pos, yaw))


def lathe(group, color, profile, segs, pos, axis="Y", yaw=0.0):
    bm = bmesh.new()
    n = len(profile)
    rings = []
    for i in range(segs):
        a = 2 * math.pi * i / segs
        rings.append([bm.verts.new((r * math.cos(a), r * math.sin(a), h)) for (r, h) in profile])
    for i in range(segs):
        a, b = rings[i], rings[(i + 1) % segs]
        for j in range(n):
            bm.faces.new((a[j], b[j], b[(j + 1) % n], a[(j + 1) % n]))
    emit(group, color, bm, place(pos, yaw, AXIS[axis]))


def torus(group, color, R, rr, pos, segs=16, rsegs=6, axis="Y", yaw=0.0):
    prof = [(R + rr * math.cos(2 * math.pi * k / rsegs), rr * math.sin(2 * math.pi * k / rsegs)) for k in range(rsegs)]
    lathe(group, color, prof, segs, pos, axis, yaw)


def arc_stripe(group, color, x0, x1, cy, cz, ro, ri, steps):
    bm = bmesh.new()
    O0, O1, I0, I1 = [], [], [], []
    for k in range(steps + 1):
        p = math.pi * k / steps
        so, co = math.sin(p), math.cos(p)
        O0.append(bm.verts.new(B((x0, cy + ro * so, cz + ro * co))))
        O1.append(bm.verts.new(B((x1, cy + ro * so, cz + ro * co))))
        I0.append(bm.verts.new(B((x0, cy + ri * so, cz + ri * co))))
        I1.append(bm.verts.new(B((x1, cy + ri * so, cz + ri * co))))
    for k in range(steps):
        bm.faces.new((O0[k], O0[k + 1], O1[k + 1], O1[k]))
        bm.faces.new((I0[k], I1[k], I1[k + 1], I0[k + 1]))
        bm.faces.new((O0[k], I0[k], I0[k + 1], O0[k + 1]))
        bm.faces.new((O1[k], O1[k + 1], I1[k + 1], I1[k]))
    for k in (0, steps):
        bm.faces.new((O0[k], O1[k], I1[k], I0[k]))
    emit(group, color, bm, Matrix.Identity(4))


FLOOR = 1.0  # platform top (Roblox Y when the model pivot is at Y 0.5)
TILE_TOP = 1.3

# ---- Platform ---------------------------------------------------------------
box("Platform", "Dirt", (60, 3, 60), (0, -0.5, 0), bevel=0.7, segs=3, mode="top", drop_bottom=True)

# ---- Candy floor tiles ------------------------------------------------------
TILE_COLS = ["Pink", "Yellow", "Blue", "Mint", "Lavender", "Peach"]
rng = random.Random(3)
grid = {}
for i in range(10):
    for j in range(10):
        banned = {grid.get((i - 1, j)), grid.get((i, j - 1)), grid.get((i - 1, j - 1)), grid.get((i + 1, j - 1))}
        c = rng.choice([c for c in TILE_COLS if c not in banned])
        grid[(i, j)] = c
        box(f"Tiles_{c}", c, (5.5, 0.3, 5.5), (-26.1 + i * 5.8, FLOOR + 0.15, -26.1 + j * 5.8),
            bevel=0.14, segs=2, mode="toponly", drop_bottom=True)

# ---- Chunky fences ----------------------------------------------------------
E = 29.1
FENCE_COLS = ["Pink", "Yellow", "Blue"]
counter = [0]


def run(a, b, n):
    ax, az = a
    bx, bz = b
    for k in range(n):
        c = FENCE_COLS[counter[0] % 3]
        counter[0] += 1
        sx, sz = ax + (bx - ax) * k / n, az + (bz - az) * k / n
        ex, ez = ax + (bx - ax) * (k + 1) / n, az + (bz - az) * (k + 1) / n
        L = math.hypot(ex - sx, ez - sz)
        yaw = math.atan2(-(ez - sz), ex - sx)
        mx, mz = (sx + ex) / 2, (sz + ez) / 2
        grp = f"Fence_{c}"
        for y in (FLOOR + 1.4, FLOOR + 3.0):
            box(grp, c, (L, 0.6, 0.5), (mx, y, mz), bevel=0.18, segs=1, yaw=yaw)
        for t in (1 / 3, 2 / 3):
            box(grp, c, (1.0, 3.5, 0.4), (sx + (ex - sx) * t, FLOOR + 1.75, sz + (ez - sz) * t), bevel=0.2, segs=1, yaw=yaw)
        if k > 0:
            box(grp, c, (1.05, 4.2, 1.05), (sx, FLOOR + 2.1, sz), bevel=0.32, segs=2, yaw=yaw)


run((-E, E), (E, E), 7)
run((E, E), (E, -E), 7)
run((E, -E), (7.9, -E), 3)
run((-7.9, -E), (-E, -E), 3)
run((-E, -E), (-E, E), 7)

# ---- Corner decorations: corner posts + lollipops ---------------------------
for sx in (-1, 1):
    for sz in (-1, 1):
        box("Deco_Lavender", "Lavender", (1.5, 5.4, 1.5), (sx * E, FLOOR + 2.7, sz * E), bevel=0.42, segs=2)
        sphere("Deco_Pink", "Pink", 0.95, (sx * E, FLOOR + 5.4 + 0.7, sz * E))
        px, pz = sx * 26.3, sz * 26.3
        cyl("Deco_White", "White", 0.28, 7.0, (px, FLOOR + 3.5, pz), segs=8)
        d = Vector((-px, 0, -pz)).normalized()
        yaw = math.atan2(d.x, d.z)
        disc_grp, disc_col = ("Deco_Mint", "Mint") if sz > 0 else ("Deco_Pink", "Pink")
        cy = FLOOR + 7.0 + 1.8
        cyl(disc_grp, disc_col, 2.1, 0.7, (px, cy, pz), segs=24, axis="Z", yaw=yaw, bevel=0.26, bsegs=2)
        for s in (-1, 1):
            torus("Deco_White", "White", 1.2, 0.17, (px + d.x * 0.36 * s, cy, pz + d.z * 0.36 * s),
                  segs=16, rsegs=5, axis="Z", yaw=yaw)
            sphere("Deco_White", "White", 0.32, (px + d.x * 0.33 * s, cy, pz + d.z * 0.33 * s), u=8, v=5)

# ---- Gate arch + name sign --------------------------------------------------
for sx in (-1, 1):
    box("Gate_Wood", "Wood", (1.8, 14.2, 1.8), (sx * 7.0, FLOOR + 7.1, -E), bevel=0.35, segs=2)
    box("Gate_Wood", "Wood", (2.3, 0.7, 2.3), (sx * 7.0, FLOOR + 14.55, -E), bevel=0.28, segs=2)
    box("Gate_Metal", "Metal", (0.45, 8.2, 0.9), (sx * 5.875, FLOOR + 4.1, -E), bevel=0.12, segs=1)
box("Gate_Wood", "Wood", (12.4, 0.8, 1.2), (0, FLOOR + 8.3, -E), bevel=0.2, segs=1)
SIGN_Z = -30.35
box("Sign_Board", "WoodLight", (15, 4.8, 0.7), (0, FLOOR + 11.2, SIGN_Z), bevel=0.25, segs=2)
for y in (FLOOR + 8.8, FLOOR + 13.6):
    box("Sign_Frame", "WoodDark", (15.8, 0.6, 0.95), (0, y, SIGN_Z), bevel=0.2, segs=1)
for x in (-7.6, 7.6):
    box("Sign_Frame", "WoodDark", (0.6, 5.4, 0.95), (x, FLOOR + 11.2, SIGN_Z), bevel=0.2, segs=1)
# lock panel on the inner face of the fence, right of the gate (seen from the plaza: left)
box("Gate_Metal", "Metal", (2.2, 2.8, 0.5), (10.6, FLOOR + 2.4, -28.6), bevel=0.2, segs=2)

# ---- Collect pad rim ---------------------------------------------------------
rim = [(3.9, 0.0), (4.7, 0.0), (4.7, 0.7), (4.62, 0.88), (4.45, 0.98), (4.15, 0.98), (3.98, 0.88), (3.9, 0.7)]
lathe("CollectPad_Rim", "GreenDark", rim, 32, (-17, FLOOR, -23))

# ---- Food stand cart -----------------------------------------------------------
CX, CZ = 18.0, -23.0
for dx in (-2.1, 2.1):
    for dz in (-1.95, 1.95):
        cyl("Cart_Wheels", "Wheel", 1.0, 0.45, (CX + dx, TILE_TOP + 0.98, CZ + dz), segs=16, axis="Z", bevel=0.12)
        cyl("Cart_Cream", "Cream", 0.35, 0.6, (CX + dx, TILE_TOP + 0.98, CZ + dz), segs=8, axis="Z")
box("Cart_Body", "CartBody", (6.2, 2.4, 3.4), (CX, TILE_TOP + 2.2, CZ), bevel=0.35, segs=2)
box("Cart_Peach", "Peach", (6.35, 0.5, 3.55), (CX, TILE_TOP + 1.75, CZ), bevel=0.15, segs=1)
box("Cart_Cream", "Cream", (6.8, 0.4, 4.0), (CX, TILE_TOP + 3.6, CZ), bevel=0.15, segs=1)
for dx in (-2.95, 2.95):
    for dz in (-1.7, 1.7):
        cyl("Cart_Cream", "Cream", 0.16, 3.8, (CX + dx, TILE_TOP + 3.8 + 1.9, CZ + dz), segs=8)
canopy_y = TILE_TOP + 7.55
stripe_cols = [("Cart_Peach", "Peach"), ("Cart_Cream", "Cream"), ("Cart_Blue", "Blue")]
x0, w = CX - 3.7, 7.4 / 6
for k in range(6):
    g, c = stripe_cols[k % 3]
    arc_stripe(g, c, x0 + k * w, x0 + (k + 1) * w, canopy_y, CZ, 2.35, 2.12, 10)
for dz in (-1.2, 1.2):
    box("Cart_Cream", "Cream", (1.8, 0.25, 0.25), (CX - 3.9, TILE_TOP + 2.9, CZ + dz), bevel=0.06)
box("Cart_Cream", "Cream", (0.3, 0.3, 2.7), (CX - 4.0, TILE_TOP + 2.9, CZ), bevel=0.08)
ct = TILE_TOP + 3.8
for (x, z, yaw) in ((CX - 1.8, CZ - 0.7, 0.2), (CX - 0.1, CZ + 0.5, -0.3), (CX + 1.7, CZ - 0.6, 0.15)):
    sphere("Cart_Bread", "Bread", 1.0, (x, ct + 0.45, z), scale=(1.1, 0.55, 0.65), yaw=yaw)
sphere("Cart_Bread", "Bread", 1.0, (CX + 0.6, ct + 0.35, CZ - 1.3), scale=(1.9, 0.36, 0.36), yaw=0.25)
sphere("Cart_Bread", "Bread", 0.6, (CX + 3.9, TILE_TOP + 0.3, CZ + 2.6), scale=(1.0, 0.6, 0.7), yaw=0.6)
sphere("Cart_Bread", "Bread", 0.55, (CX - 3.4, TILE_TOP + 0.28, CZ + 3.1), scale=(1.0, 0.6, 0.7), yaw=-0.4)
rng = random.Random(7)
for _ in range(11):
    r = rng.uniform(0.16, 0.32)
    sphere("Cart_Bread", "Bread", r, (CX + rng.uniform(-3.8, 3.8), TILE_TOP + r * 0.5, CZ + rng.uniform(2.1, 4.2)),
           scale=(1, 0.7, 1), ico=1)


# ---- Build objects -----------------------------------------------------------------
def lin(c):
    c = c / 255.0
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4


def material(name, rgb, emit_strength=0.0):
    m = bpy.data.materials.get(name) or bpy.data.materials.new(name)
    col = (lin(rgb[0]), lin(rgb[1]), lin(rgb[2]), 1.0)
    m.diffuse_color = col
    if m.node_tree is None:
        m.use_nodes = True
    p = m.node_tree.nodes.get("Principled BSDF")
    if p:
        p.inputs["Base Color"].default_value = col
        p.inputs["Roughness"].default_value = 0.55
        p.inputs["Emission Color"].default_value = col
        p.inputs["Emission Strength"].default_value = emit_strength
    return m


def build(groups, colors, target, emit_strength=0.0, prefix="M_"):
    tris = {}
    for name, g in groups.items():
        vs = [Vector(v) for v in g["v"]]
        lo = Vector((min(v.x for v in vs), min(v.y for v in vs), min(v.z for v in vs)))
        hi = Vector((max(v.x for v in vs), max(v.y for v in vs), max(v.z for v in vs)))
        c = (lo + hi) / 2
        me = bpy.data.meshes.get(name)
        if me:
            bpy.data.meshes.remove(me)
        me = bpy.data.meshes.new(name)
        me.from_pydata([tuple(v - c) for v in vs], [], g["f"])
        me.validate()
        me.shade_smooth()
        me.set_sharp_from_angle(angle=math.radians(40))
        rgb = colors[name] if isinstance(colors[name], tuple) else PAL[colors[name]]
        me.materials.append(material(prefix + (colors[name] if isinstance(colors[name], str) else name), rgb, emit_strength))
        ob = bpy.data.objects.new(name, me)
        ob.location = c
        target.objects.link(ob)
        tris[name] = sum(len(p.vertices) - 2 for p in me.polygons)
    return tris


TRIS = build(G, GROUP_COLOR, coll)

# ---- Preview stand-ins for the Studio gameplay parts (not exported) ----------
G.clear()
GROUP_COLOR.clear()
PAD_COLS = [(255, 90, 140), (255, 200, 60), (90, 220, 120), (90, 170, 255), (180, 110, 255)]
for i in range(10):
    col = i % 5
    row = i // 5
    cyl(f"PV_Slot{i + 1}", "x", 3.0, 0.4, (-15 + col * 7.5, TILE_TOP + 0.2, 24 - row * 7.5), segs=32)
    GROUP_COLOR[f"PV_Slot{i + 1}"] = PAD_COLS[col]
cyl("PV_CollectPad", "x", 3.9, 0.6, (-17, TILE_TOP + 0.3, -23), segs=32)
GROUP_COLOR["PV_CollectPad"] = (70, 230, 100)
for k in range(6):  # the Studio LaserWall is one part; drawn as beams here
    box("PV_LaserWall", "x", (11.75, 0.15, 0.15), (0, FLOOR + 1.0 + k * 1.3, -E))
GROUP_COLOR["PV_LaserWall"] = (255, 40, 60)
cyl("PV_LockButton", "x", 0.7, 0.3, (10.6, FLOOR + 2.4, -28.2), segs=16, axis="Z")
GROUP_COLOR["PV_LockButton"] = (255, 40, 60)
build(G, GROUP_COLOR, preview, emit_strength=1.5, prefix="PVM_")

result = {"objects": len(TRIS), "total_tris": sum(TRIS.values()),
          "tris": dict(sorted(TRIS.items(), key=lambda kv: -kv[1]))}
