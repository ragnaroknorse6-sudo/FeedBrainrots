# Runs INSIDE Blender (headless is fine). Builds PagodaPanda from its reference image and exports the FBX.
# Design units are pixels of the 3x front-view crop (work/ref_front.png): X right, Z up, front = -Y.
# Everything is scaled to HEIGHT studs at the end.
import bpy, bmesh, math, os
from mathutils import Vector, Matrix, noise
from mathutils.bvhtree import BVHTree

HEIGHT = 4.0  # studs
NAME = "PagodaPanda"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

for o in list(bpy.data.objects):
    bpy.data.objects.remove(o, do_unlink=True)
col = bpy.data.collections.new("COL_" + NAME)
bpy.context.scene.collection.children.link(col)

# key: (hex, roughness, metallic, fur bump, coat)
PALETTE = {
    "FurBlack": ("272424", 0.85, 0.0, 1.0, 0.0), "FurWhite": ("F2ECE1", 0.8, 0.0, 1.0, 0.0),
    "Patch": ("211E1E", 0.8, 0.0, 0.7, 0.0), "Lid": ("35302F", 0.6, 0.0, 0.3, 0.0),
    "Sclera": ("E9E2D8", 0.25, 0.0, 0.0, 0.5), "Iris": ("3B2317", 0.08, 0.0, 0.0, 1.0),
    "Gloss": ("0E0C0C", 0.12, 0.0, 0.0, 0.6), "Shine": ("FFFFFF", 0.1, 0.0, 0.0, 0.0),
    "Pad": ("4B352D", 0.55, 0.0, 0.2, 0.0), "RoofRed": ("C22A1D", 0.48, 0.0, 0.0, 0.05),
    "RoofDark": ("7A1F18", 0.55, 0.0, 0.0, 0.0), "Trim": ("49606E", 0.35, 0.0, 0.0, 0.2),
    "Window": ("F1CBA6", 0.5, 0.0, 0.0, 0.0), "Wood": ("43261F", 0.6, 0.0, 0.0, 0.0),
    "Gold": ("EDB133", 0.24, 1.0, 0.0, 0.0), "Bamboo": ("72A62B", 0.35, 0.0, 0.0, 0.1),
    "Node": ("BDB33A", 0.4, 0.0, 0.0, 0.0), "Leaf": ("528C24", 0.45, 0.0, 0.0, 0.0),
    "Vein": ("8DBA48", 0.5, 0.0, 0.0, 0.0),
}


def lin(c):
    return ((c + 0.055) / 1.055) ** 2.4 if c > 0.04045 else c / 12.92


def material(key):
    name = "PP_" + key
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    hx, rough, metal, fur, coat = PALETTE[key]
    m = bpy.data.materials.new(name)
    rgba = tuple(lin(int(hx[i:i + 2], 16) / 255) for i in (0, 2, 4)) + (1.0,)
    m.diffuse_color = rgba
    m.use_nodes = True
    nt = m.node_tree
    b = nt.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = rgba
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    b.inputs["Coat Weight"].default_value = coat
    if fur:
        tc = nt.nodes.new("ShaderNodeTexCoord")
        no = nt.nodes.new("ShaderNodeTexNoise")
        no.inputs["Scale"].default_value = 75.0  # studs space
        no.inputs["Detail"].default_value = 3.0
        bu = nt.nodes.new("ShaderNodeBump")
        bu.inputs["Strength"].default_value = 0.28 * fur
        bu.inputs["Distance"].default_value = 0.05
        nt.links.new(tc.outputs["Object"], no.inputs["Vector"])
        nt.links.new(no.outputs["Fac"], bu.inputs["Height"])
        nt.links.new(bu.outputs["Normal"], b.inputs["Normal"])
    return m


parts = {}  # part name -> list of objects, joined at the end


def make(name, verts, faces, key, smooth=True, part=True, recalc=True):
    me = bpy.data.meshes.new(name)
    me.from_pydata([tuple(v) for v in verts], [], faces)
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.05)
    if recalc:
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(material(key))
    for p in me.polygons:
        p.use_smooth = smooth
    o = bpy.data.objects.new(name, me)
    col.objects.link(o)
    if part:
        parts.setdefault(name, []).append(o)
    return o


def rows_mesh(name, key, rows, wrap=False, caps=False, **kw):
    n = len(rows[0])
    verts = [p for r in rows for p in r]
    faces = []
    for i in range(len(rows) - 1):
        for j in range(n if wrap else n - 1):
            k = (j + 1) % n
            faces.append((i * n + j, i * n + k, (i + 1) * n + k, (i + 1) * n + j))
    if caps:
        faces.append(tuple(range(n - 1, -1, -1)))
        faces.append(tuple((len(rows) - 1) * n + j for j in range(n)))
    return make(name, verts, faces, key, **kw)


def spline(pts, steps):
    P = [Vector(p) for p in pts]
    P = [P[0]] + P + [P[-1]]
    out = []
    for i in range(1, len(P) - 2):
        for s in range(steps):
            t = s / steps
            a, b, c, d = P[i - 1], P[i], P[i + 1], P[i + 2]
            out.append(0.5 * (2 * b + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t * t
                              + (-a + 3 * b - 3 * c + d) * t ** 3))
    out.append(P[-2])
    return out


def tube(name, key, pts, radii, sides=10, steps=5, round_ends=True, **kw):
    path = spline(pts, steps) if steps else [Vector(p) for p in pts]
    n = len(path)

    def radius(i):
        f = i / (n - 1) * (len(radii) - 1)
        a = int(min(f, len(radii) - 2))
        return radii[a] + (radii[a + 1] - radii[a]) * (f - a)

    frames = []
    normal = None
    for i, p in enumerate(path):
        t = (path[min(i + 1, n - 1)] - path[max(i - 1, 0)]).normalized()
        if normal is None:
            normal = t.orthogonal().normalized()
        normal = (normal - t * normal.dot(t)).normalized()
        frames.append((p, t, normal, t.cross(normal), radius(i)))

    def ring(p, nm, side, r):
        return [p + (nm * math.cos(q) + side * math.sin(q)) * r for q in (2 * math.pi * k / sides for k in range(sides))]

    rows = [ring(p, nm, sd, r) for p, t, nm, sd, r in frames]
    if round_ends:
        for end, sign, at in ((frames[0], -1, 0), (frames[-1], 1, None)):
            p, t, nm, sd, r = end
            cap = [ring(p + t * sign * r * math.sin(a), nm, sd, r * math.cos(a)) for a in (0.5, 1.0, 1.4)]
            rows = cap[::-1] + rows if at == 0 else rows + cap
    return rows_mesh(name, key, rows, wrap=True, caps=True, **kw)


def ellipsoid(name, key, c, r, seg=32, rings=20, rot=None, **kw):
    c = Vector(c)
    M = rot or Matrix.Identity(3)
    rows = []
    for i in range(rings + 1):
        phi = -math.pi / 2 + math.pi * i / rings
        cp = max(math.cos(phi), 0.002)
        rows.append([c + M @ Vector((r[0] * cp * math.cos(2 * math.pi * j / seg),
                                     r[1] * cp * math.sin(2 * math.pi * j / seg),
                                     r[2] * math.sin(phi))) for j in range(seg)])
    return rows_mesh(name, key, rows, wrap=True, caps=True, **kw)


def torus(name, key, c, major, minor, axis=(0, 0, 1), seg=16, sides=8, **kw):
    q = Vector(axis).normalized().to_track_quat("Z", "Y")
    rows = []
    for i in range(seg + 1):
        a = 2 * math.pi * i / seg
        rows.append([Vector(c) + q @ Vector(((major + minor * math.cos(b)) * math.cos(a),
                                             (major + minor * math.cos(b)) * math.sin(a), minor * math.sin(b)))
                     for b in (2 * math.pi * k / sides for k in range(sides))])
    return rows_mesh(name, key, rows, wrap=True, **kw)


def lathe(name, key, c, profile, seg=14, **kw):
    """profile: list of (radius, z offset), bottom to top."""
    rows = [[Vector(c) + Vector((r * math.cos(2 * math.pi * j / seg), r * math.sin(2 * math.pi * j / seg), z))
             for j in range(seg)] for r, z in profile]
    return rows_mesh(name, key, rows, wrap=True, caps=True, **kw)


def apply_modifiers(o):
    dg = bpy.context.evaluated_depsgraph_get()
    me = bpy.data.meshes.new_from_object(o.evaluated_get(dg))
    old = o.data
    o.modifiers.clear()
    o.data = me
    bpy.data.meshes.remove(old)


def tri_count(me):
    me.calc_loop_triangles()
    return len(me.loop_triangles)


def blob(name, key, pieces, voxel, tris, smooth_iters=6, part=True):
    """Fuse overlapping primitives into one soft organic surface."""
    bm = bmesh.new()
    for o in pieces:
        bm.from_mesh(o.data)
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(material(key))
    for o in pieces:
        bpy.data.meshes.remove(o.data)
    o = bpy.data.objects.new(name, me)
    col.objects.link(o)
    r = o.modifiers.new("remesh", "REMESH")
    r.mode, r.voxel_size = "VOXEL", voxel
    s = o.modifiers.new("smooth", "SMOOTH")
    s.factor, s.iterations = 0.6, smooth_iters
    apply_modifiers(o)
    d = o.modifiers.new("decimate", "DECIMATE")
    d.ratio = min(1.0, tris / tri_count(o.data))
    apply_modifiers(o)
    for p in o.data.polygons:
        p.use_smooth = True
    if part:
        parts.setdefault(name, []).append(o)
    return o


def bvh(o):
    return BVHTree.FromPolygons([v.co.copy() for v in o.data.vertices], [list(p.vertices) for p in o.data.polygons])


def surf(tree, x, z):
    hit, nm, _, _ = tree.ray_cast(Vector((x, -2000, z)), Vector((0, 1, 0)))
    if hit is None:
        hit, nm, _, _ = tree.find_nearest(Vector((x, -200, z)))
    if nm.y > 0:
        nm = -nm
    return hit, nm


def decal(name, key, tree, centre, a, b, angle=0.0, lift=3.0, dome=0.0, floor=None, rings=4, segs=22):
    """Ellipse (x, z) wrapped onto a surface seen from the front. floor(x) clips the bottom edge."""
    cx, cz = centre
    ca, sa = math.cos(angle), math.sin(angle)
    rows = []
    for i in range(rings + 1):
        f = max(i / rings, 0.01)
        row = []
        for j in range(segs):
            q = 2 * math.pi * j / segs
            u, v = a * f * math.cos(q), b * f * math.sin(q)
            x, z = cx + u * ca - v * sa, cz + u * sa + v * ca
            if floor:
                z = max(z, floor(x))
            p, nm = surf(tree, x, z)
            row.append(p + nm * (lift + dome * (1 - f * f)))
        rows.append(row)
    o = rows_mesh(name, key, rows, wrap=True, recalc=False)
    bm = bmesh.new()
    bm.from_mesh(o.data)
    bm.normal_update()
    if sum(f.normal.y for f in bm.faces) > 0:
        bmesh.ops.reverse_faces(bm, faces=bm.faces)
    bm.to_mesh(o.data)
    bm.free()
    return o


def stroke(name, key, tree, xz, radius, lift, taper=0.45, sides=5):
    pts = []
    for p in spline([Vector((x, 0, z)) for x, z in xz], 3):
        hit, nm = surf(tree, p.x, p.z)
        pts.append(hit + nm * lift)
    return tube(name, key, pts, [radius * taper, radius, radius, radius * taper], sides=sides, steps=0)


def tmp(o):
    """Primitive destined for blob(): take it out of the part list."""
    parts[o.name.split(".")[0]].remove(o)
    return o


def E(c, r, **kw):
    return ellipsoid("tmp", "FurBlack", c, r, part=False, **kw)


def T(pts, radii, **kw):
    return tube("tmp", "FurBlack", pts, radii, part=False, **kw)


# ---------------------------------------------------------------- head
head = blob("Head", "FurWhite", [
    E((0, -5, 636), (250, 220, 188)),
    E((-90, -38, 598), (142, 138, 124)), E((90, -38, 598), (142, 138, 124)),
    E((0, -158, 563), (125, 102, 90)), E((0, -62, 545), (150, 142, 94)),
], voxel=7, tris=5200, smooth_iters=30)
H = bvh(head)

for s in (-1, 1):
    ear = ellipsoid("Ears", "FurBlack", (s * 224, 45, 766), (80, 52, 80), seg=22, rings=16)
    for v in ear.data.vertices:
        dy = v.co.y - 45
        if dy < 0:
            d = math.hypot(v.co.x - s * 222, v.co.z - 766)
            v.co.y += 34 * math.exp(-(d / 40) ** 4)

    # the tops of the patches lean toward the nose
    decal("EyePatches", "Patch", H, (s * 126, 646), 66, 94, angle=s * math.radians(36), lift=3, dome=3,
          rings=6, segs=30)
    ex, ez = s * 100, 640
    decal("EyeWhites", "Sclera", H, (ex, ez - 3), 38, 27, lift=8, dome=3)
    decal("Irises", "Iris", H, (ex - s * 3, ez - 2), 22, 22, lift=11.5, dome=3)
    decal("Pupils", "Gloss", H, (ex - s * 3, ez - 1), 12, 13, lift=14.5, dome=1)
    decal("EyeShine", "Shine", H, (ex - s * 3 - 7, ez - 3), 4.5, 4.5, lift=16.5, dome=1, rings=2, segs=10)

    def lid_line(x, ex=ex):
        return 644 + 4 * max(0.0, 1 - ((x - ex) / 40) ** 2)

    decal("EyeLids", "Lid", H, (ex, ez + 7), 43, 31, lift=17.5, dome=4, floor=lid_line)
    stroke("Mouth", "Gloss", H, [(ex + d, lid_line(ex + d) - 1) for d in (-39, -20, 0, 20, 39)], 4.0, 20)
    stroke("EyeLids", "Lid", H, [(ex - s * -34, 668), (ex, 682), (ex - s * 30, 678)], 4.5, 6)

nose_p, _ = surf(H, 0, 588)
nose = ellipsoid("Nose", "Gloss", (0, nose_p.y + 6, 588), (50, 28, 27), seg=20, rings=12)
for v in nose.data.vertices:  # rounded triangle: wide at the top, narrow underneath
    t = (v.co.z - 588) / 27
    v.co.x *= 1 + 0.18 * t if t > 0 else 1 + 0.42 * t
H2 = bvh(nose)

stroke("Mouth", "Gloss", H, [(0, 563), (0, 548), (0, 530)], 4.2, 2, taper=0.9)
for s in (-1, 1):
    stroke("Mouth", "Gloss", H, [(0, 530), (s * 24, 518), (s * 52, 527), (s * 74, 548)], 4.6, 2)

# ---------------------------------------------------------------- body (one surface, split into white and black)
torso = blob("torso", "FurWhite", [
    E((0, 25, 265), (262, 245, 232)),
    E((0, 42, 185), (272, 246, 182)),
    E((0, 30, 415), (225, 178, 160)),
], voxel=8, tris=6800, smooth_iters=10, part=False)


def band(co):
    """Height of the white/black fur boundary: a dome over the belly, flat across the back."""
    front = 405 - 82 * (co.x / 265) ** 2
    t = min(1.0, max(0.0, (co.y + 110) / 240))
    return front * (1 - t) + 330 * t


for name, key, keep_above in (("BodyBlack", "FurBlack", True), ("BodyWhite", "FurWhite", False)):
    bm = bmesh.new()
    bm.from_mesh(torso.data)
    for v in bm.verts:
        v.co.z -= band(v.co)
    bmesh.ops.bisect_plane(bm, geom=list(bm.verts) + list(bm.edges) + list(bm.faces), plane_co=(0, 0, 0),
                           plane_no=(0, 0, 1), clear_inner=keep_above, clear_outer=not keep_above)
    for v in bm.verts:
        v.co.z += band(v.co)
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(material(key))
    for p in me.polygons:
        p.use_smooth = True
    o = bpy.data.objects.new(name, me)
    col.objects.link(o)
    parts[name] = [o]
bpy.data.meshes.remove(torso.data)

tail = ellipsoid("Tail", "FurWhite", (0, 286, 108), (62, 54, 60), seg=20, rings=14)
for v in tail.data.vertices:
    d = v.co - Vector((0, 286, 108))
    v.co += d.normalized() * 3.5 * noise.noise(v.co / 11)

# ---------------------------------------------------------------- legs, feet, paw pads
for s, side in ((-1, "R"), (1, "L")):
    leg = blob("Leg" + side, "FurBlack", [
        T([(s * 165, 20, 138), (s * 205, -110, 115), (s * 215, -228, 108)], [112, 92, 86], sides=24),
        E((s * 215, -240, 108), (94, 68, 105)),
    ], voxel=6, tris=2400, smooth_iters=6)
    L = bvh(leg)
    decal("PawPads", "Pad", L, (s * 215, 80), 52, 45, lift=2, dome=7)
    for dx, dz, r in ((-52, 148, 21), (0, 169, 23), (52, 148, 21)):
        decal("PawPads", "Pad", L, (s * 215 + dx, dz), r, r, lift=2, dome=8, rings=3, segs=12)

# ---------------------------------------------------------------- bamboo
B0, B1 = Vector((-150, -302, 196)), Vector((-290, -314, 584))
AX = (B1 - B0).normalized()


def bamboo_at(z):
    return B0.lerp(B1, (z - B0.z) / (B1.z - B0.z))


nodes_z = (262, 462)
tube("Bamboo", "Bamboo", [B0.lerp(B1, i / 12) for i in range(13)],
     [23, 22.5, 22, 21.5, 21], sides=10, steps=0, round_ends=False)
for z in nodes_z:
    torus("BambooNodes", "Node", bamboo_at(z), 22, 5.5, axis=AX, seg=14, sides=5)
    torus("BambooNodes", "Node", bamboo_at(z + 10), 22, 2.8, axis=AX, seg=14, sides=4)
torus("BambooNodes", "Node", B1, 18, 4, axis=AX, seg=14, sides=4)
torus("BambooNodes", "Node", B0, 19, 4, axis=AX, seg=14, sides=4)

joint = bamboo_at(466)


def leaf(tip, width, droop):
    tip = Vector(tip)
    start = joint + (tip - joint) * 0.2
    tube("Bamboo", "Bamboo", [joint, joint.lerp(start, 0.6) + Vector((0, 0, 6)), start], [6, 4], sides=5, steps=2)
    d = tip - start
    across = d.cross(Vector((0, -1, 0))).normalized()
    n = 8
    spine = [start + d * (i / n) + Vector((0, 0, droop * math.sin(math.pi * i / n))) for i in range(n + 1)]
    w = [width * math.sin(math.pi * min(1.0, (i / n) ** 0.75)) ** 0.9 + 0.6 for i in range(n + 1)]
    for off in (-2.0, 2.0):  # two faces so the leaf is visible from behind
        rows = [[spine[i] + across * (w[i] * k) + Vector((0, off - 9 * abs(k), 0)) for k in (-1, -0.5, 0, 0.5, 1)]
                for i in range(n + 1)]
        rows_mesh("Leaves", "Leaf", rows)
    mid = [p + Vector((0, -3.5, 0)) for p in spine]
    tube("LeafVeins", "Vein", mid[:-1], [2.6, 1.8, 0.6], sides=3, steps=0, round_ends=False)
    for i in (2, 4, 6):
        for k in (-1, 1):
            a = spine[i] + Vector((0, -3.5, 0))
            b = spine[i + 1] + across * (w[i + 1] * 0.8 * k) + Vector((0, -10, 0))
            tube("LeafVeins", "Vein", [a, a.lerp(b, 0.5) + Vector((0, -2, 0)), b], [1.3, 0.4], sides=3, steps=2, round_ends=False)


leaf((-440, -310, 578), 25, 13)
leaf((-448, -322, 484), 22, 18)
leaf((-392, -330, 416), 21, 6)

# ---------------------------------------------------------------- arms and paws
# right arm (-X) grips the stalk
pieces = [
    T([(-180, 25, 455), (-268, -55, 345), (-270, -170, 305), (-240, -258, 318)], [100, 80, 66, 50], sides=24),
    E((-228, -282, 325), (44, 42, 66)),
]
for k in range(4):
    z = 368 - 30 * k
    c = bamboo_at(z)
    ring = [c + Vector((37 * math.cos(math.radians(a)), 37 * math.sin(math.radians(a)), 0)) for a in (175, 225, 270, 320, 355)]
    pieces.append(T(ring, [17, 17, 16], sides=14))
pieces.append(T([(-225, -275, 370), (-180, -282, 385), (bamboo_at(372).x + 30, -300, 372)], [21, 17], sides=14))
blob("ArmR", "FurBlack", pieces, voxel=4, tris=3200, smooth_iters=3)

# left arm (+X) rests on the belly
pieces = [
    T([(180, 25, 455), (278, -45, 340), (262, -150, 275), (198, -212, 262)], [100, 82, 64, 50], sides=24),
    E((192, -222, 262), (66, 50, 52)),
]
for k in range(4):
    x = 214 - 33 * k
    pieces.append(T([(x + 8, -238, 268 - 5 * k), (x - 14, -262, 246 - 5 * k), (x - 30, -250, 220 - 3 * k)],
                    [20, 19, 16], sides=14))
pieces.append(T([(190, -225, 292), (140, -225, 298), (108, -222, 278)], [22, 16], sides=14))
blob("ArmL", "FurBlack", pieces, voxel=4, tris=3200, smooth_iters=3)

# ---------------------------------------------------------------- pagoda hat
ROT = math.radians(15)


def corner(k, r, z=0.0):
    a = ROT + k * math.pi / 4
    return Vector((r * math.cos(a), r * math.sin(a), z))


#       eave R, top R, top z, eave mid z, corner z
TIERS = ((325, 170, 862, 770, 812),
         (252, 126, 992, 920, 958),
         (196, 34, 1158, 1046, 1088))
THICK, RIBS = 15.0, 7


def roof_point(t, k, u, v, ridged=True):
    R, rt, zt, zm, zc = TIERS[t]
    eave = corner(k, R).lerp(corner(k + 1, R), u) * (1 - 0.07 * math.sin(math.pi * u))
    ez = zm + (zc - zm) * abs(2 * u - 1) ** 2.5
    p = corner(k, rt).lerp(corner(k + 1, rt), u).lerp(eave, v)
    p.z = ez + (zt - ez) * (1 - v) ** 1.35
    if ridged:
        p.z += 8 * abs(math.sin(u * math.pi * RIBS)) * min(1.0, v * 3)
    return p


NU = RIBS * 4
VS = [0, 0.18, 0.4, 0.62, 0.82, 1.0]
for t in range(3):
    R, rt, zt, zm, zc = TIERS[t]
    for k in range(8):
        top = [[roof_point(t, k, i / NU, v) for i in range(NU + 1)] for v in VS]
        under = [[roof_point(t, k, i / 8, v, False) - Vector((0, 0, THICK)) for i in range(9)] for v in VS]
        rows_mesh("RoofTiles", "RoofRed", top, smooth=False, recalc=False)
        rows_mesh("RoofUnder", "RoofDark", [r[::-1] for r in under], recalc=False)
        rows_mesh("RoofUnder", "RoofDark",
                  [[roof_point(t, k, i / NU, 1) for i in range(NU + 1)],
                   [roof_point(t, k, i / NU, 1, False) - Vector((0, 0, THICK)) for i in range(NU + 1)]])
        # eave border, hip ridge with an upturned hook, rafters under the roof
        tube("RoofTrim", "Trim", [roof_point(t, k, i / 14, 1, False) + Vector((0, 0, 2)) for i in range(0, 15, 2)],
             [7.5, 7.5], sides=5, steps=0, round_ends=False)
        hip = [roof_point(t, k, 0, v, False) + Vector((0, 0, 7)) for v in (0, 0.25, 0.5, 0.75, 1.0)]
        out = corner(k, 1)
        hip += [hip[-1] + out * 17 + Vector((0, 0, 6)), hip[-1] + out * 27 + Vector((0, 0, 20))]
        tube("RoofTrim", "Trim", hip, [8.5, 9, 9.5, 11, 5], sides=5, steps=2)
        for u in (0.25, 0.5, 0.75):
            tube("RoofBeams", "Wood",
                 [roof_point(t, k, u, v, False) - Vector((0, 0, THICK + 3)) for v in (0.25, 0.55, 0.93)],
                 [6, 5.5], sides=3, steps=1, round_ends=False)
    lathe("RoofTrim", "Trim", (0, 0, zt), [(rt + 8, -12), (rt + 10, 0), (rt - 4, 6)], seg=16)

# storeys between the roofs
for radius, z0, z1, zw in ((166, 855, 952, 886), (122, 985, 1072, 1018)):
    rows_mesh("RoofWalls", "RoofRed", [[corner(k, radius, z) for k in range(8)] for z in (z0, z1)], wrap=True, smooth=False)
    for k in range(8):
        a, b = corner(k, radius), corner(k + 1, radius)
        out = ((a + b) / 2).normalized()
        along = (b - a).normalized()
        tube("RoofBeams", "Wood", [corner(k, radius + 2, z0), corner(k, radius + 2, z1)], [8, 8], sides=5, steps=0, round_ends=False)
        for z in (zw - 24, zw + 24):
            tube("RoofBeams", "Wood", [a * 1.02 + Vector((0, 0, z)), b * 1.02 + Vector((0, 0, z))], [4.5, 4.5], sides=3, steps=0, round_ends=False)
        n = 3
        span = (b - a).length
        for i in range(n):
            mid = a.lerp(b, (i + 0.5) / n)
            w, h = span / n * 0.33, 17
            q = [mid + along * sx * w + out * 2.5 + Vector((0, 0, zw + sz * h)) for sx, sz in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
            make("Windows", q + [p - out * 4 for p in q],
                 [(0, 1, 2, 3), (4, 7, 6, 5), (0, 4, 5, 1), (1, 5, 6, 2), (2, 6, 7, 3), (3, 7, 4, 0)], "Window", smooth=False)

# golden bells under every roof corner
for t in range(3):
    for k in range(8):
        s = 0.9 if t == 0 else 0.82
        tip = roof_point(t, k, 0, 0.99, False) - Vector((0, 0, THICK))
        torus("Bells", "Gold", tip - Vector((0, 0, 11 * s)), 9 * s, 3 * s, axis=corner(k, 1), seg=8, sides=4)
        lathe("Bells", "Gold", tip - Vector((0, 0, 22 * s)),
              [(r * s, z * s) for r, z in ((22, -33), (23, -29), (18, -25), (16.5, -12), (13, -3), (6, 1), (2, 2))], seg=9)
        ellipsoid("Bells", "Gold", tip - Vector((0, 0, (22 + 38) * s)), (7.5 * s,) * 3, seg=6, rings=4)

lathe("Finial", "Gold", (0, 0, 1154),
      [(46, 0), (52, 7), (44, 16), (20, 22), (18, 30), (31, 42), (34, 52), (26, 63), (11, 70), (10, 76), (22, 86),
       (24, 94), (15, 104), (6, 110), (7, 120), (9, 126), (3, 136), (1, 142)], seg=14)

# ---------------------------------------------------------------- join per part, floor at 0, scale to studs
all_objs = [o for objs in parts.values() for o in objs]
floor = min(v.co.z for o in all_objs for v in o.data.vertices)
top_z = max(v.co.z for o in all_objs for v in o.data.vertices)
M = Matrix.Scale(HEIGHT / (top_z - floor), 4) @ Matrix.Translation((0, 0, -floor))

report = {}
for part, objs in parts.items():
    bm = bmesh.new()
    for o in objs:
        bm.from_mesh(o.data)
    me = bpy.data.meshes.new(part)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(objs[0].data.materials[0])
    me.transform(M)
    for o in objs:
        old = o.data
        bpy.data.objects.remove(o, do_unlink=True)
        bpy.data.meshes.remove(old)
    o = bpy.data.objects.new(part, me)
    me.name = part
    col.objects.link(o)
    report[part] = tri_count(me)

bpy.ops.wm.save_as_mainfile(filepath=os.path.join(ROOT, NAME + ".blend"))
bpy.ops.object.select_all(action="SELECT")
bpy.ops.export_scene.fbx(filepath=os.path.join(ROOT, NAME + "_Parts.fbx"), use_selection=True, global_scale=0.01,
                         apply_unit_scale=True, apply_scale_options="FBX_SCALE_ALL", object_types={"MESH"},
                         mesh_smooth_type="FACE", add_leaf_bones=False)
print("TRIS", report, "TOTAL", sum(report.values()), "MAX", max(report.values()))
