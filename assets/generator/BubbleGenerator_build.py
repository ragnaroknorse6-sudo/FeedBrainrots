# Builds the Bubble Generator reference model and saves BubbleGenerator.blend.
# Run: blender -b --factory-startup -P BubbleGenerator_build.py
# Front of the machine faces -Y. 1 unit = 100 px of the enlarged front view.
import bpy, math, os, random, sys
from mathutils import Vector, Matrix

HERE = os.path.dirname(os.path.abspath(__file__))
random.seed(7)
# --low builds the game version: no bevels, few segments, nothing hidden.
LOW = "--low" in sys.argv


def seg(n, low_min=6):
    return max(low_min, n // 3) if LOW else n

TAU = math.tau
rad = math.radians

bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
scene.name = "BubbleGenerator"


# Materials ---------------------------------------------------------------
def lin(c):
    return tuple(((v / 255) / 12.92 if v / 255 <= 0.04045 else (((v / 255) + 0.055) / 1.055) ** 2.4) for v in c)


def material(name, rgb, metallic=0.0, rough=0.4, alpha=1.0, emit=0.0, coat=0.0, scratch=True, transmission=0.0):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    p = nt.nodes["Principled BSDF"]
    col = lin(rgb)
    p.inputs["Base Color"].default_value = (*col, 1)
    p.inputs["Metallic"].default_value = metallic
    p.inputs["Roughness"].default_value = rough
    p.inputs["Alpha"].default_value = alpha
    p.inputs["Coat Weight"].default_value = coat
    p.inputs["Transmission Weight"].default_value = transmission
    if emit:
        p.inputs["Emission Color"].default_value = (*col, 1)
        p.inputs["Emission Strength"].default_value = emit
    if scratch:
        tc = nt.nodes.new("ShaderNodeTexCoord")
        for scale, stretch, lo, hi, socket, base in (
            (2.2, 1, 0.82, 1.12, "Base Color", col),
            (9.0, 9, 0.75, 1.45, "Roughness", rough),
        ):
            mp = nt.nodes.new("ShaderNodeMapping")
            mp.inputs["Scale"].default_value = (scale, scale, scale * stretch)
            nz = nt.nodes.new("ShaderNodeTexNoise")
            nz.inputs["Detail"].default_value = 6
            rg = nt.nodes.new("ShaderNodeMapRange")
            rg.inputs["From Min"].default_value = 0.35
            rg.inputs["From Max"].default_value = 0.65
            nt.links.new(tc.outputs["Object"], mp.inputs["Vector"])
            nt.links.new(mp.outputs["Vector"], nz.inputs["Vector"])
            nt.links.new(nz.outputs["Fac"], rg.inputs["Value"])
            if socket == "Roughness":
                rg.inputs["To Min"].default_value = base * lo
                rg.inputs["To Max"].default_value = base * hi
                nt.links.new(rg.outputs["Result"], p.inputs["Roughness"])
            else:
                rg.inputs["To Min"].default_value = lo
                rg.inputs["To Max"].default_value = hi
                mul = nt.nodes.new("ShaderNodeVectorMath")
                mul.operation = "SCALE"
                mul.inputs[0].default_value = col
                nt.links.new(rg.outputs["Result"], mul.inputs["Scale"])
                nt.links.new(mul.outputs["Vector"], p.inputs["Base Color"])
    m.diffuse_color = (*col, alpha)
    return m


GOLD = material("Gold_Polished", (232, 172, 52), 0.85, 0.3)
GOLD_D = material("Gold_Shadow", (168, 116, 34), 0.85, 0.42)
NAVY = material("Navy_Paint", (32, 58, 96), 0.35, 0.45)
BLUE = material("Blue_Enamel", (30, 118, 190), 0.3, 0.3, coat=0.4)
CYAN = material("Cyan_Enamel", (52, 172, 214), 0.25, 0.28, coat=0.4)
GUN = material("Gunmetal", (58, 68, 86), 0.7, 0.42)
STEEL = material("Toggle_Steel", (190, 198, 208), 1.0, 0.22)
RED = material("Plastic_Red", (222, 40, 36), 0.0, 0.25, coat=0.5, scratch=False)
GREEN = material("Plastic_Green", (60, 200, 60), 0.0, 0.25, coat=0.5, scratch=False)
YELLOW = material("Plastic_Yellow", (250, 196, 30), 0.0, 0.25, coat=0.5, scratch=False)
PURPLE = material("Symbol_Violet", (150, 70, 220), 0.2, 0.3, emit=0.4, scratch=False)
INSET = material("Sign_Inset", (18, 40, 56), 0.3, 0.5)
BLACK = material("Ink_Dark", (16, 22, 32), 0.2, 0.55, scratch=False)
GLASS = material("Glass_Cyan", (110, 225, 250), 0.0, 0.04, alpha=0.2, emit=0.12, scratch=False)
WATER = material("Liquid_Cyan", (10, 190, 235), 0.0, 0.1, alpha=0.2, emit=0.6, scratch=False)
BUBBLE = material("Bubble_Film", (215, 252, 255), 0.0, 0.03, alpha=0.35, emit=0.85, scratch=False)
GLINT = material("Bubble_Glint", (255, 255, 255), 0.0, 0.1, emit=1.0, scratch=False)
ROD = material("Tank_Mechanism", (60, 150, 185), 0.8, 0.3)


def fresnel_alpha(m, facing, edge):
    """See-through in the middle, denser at grazing angles, like a real film."""
    nt = m.node_tree
    p = nt.nodes["Principled BSDF"]
    lw = nt.nodes.new("ShaderNodeLayerWeight")
    lw.inputs["Blend"].default_value = 0.35
    rg = nt.nodes.new("ShaderNodeMapRange")
    rg.inputs["To Min"].default_value = facing
    rg.inputs["To Max"].default_value = edge
    nt.links.new(lw.outputs["Facing"], rg.inputs["Value"])
    nt.links.new(rg.outputs["Result"], p.inputs["Alpha"])


fresnel_alpha(GLASS, 0.07, 0.75)
fresnel_alpha(BUBBLE, 0.03, 0.95)

# Geometry helpers ----------------------------------------------------------
def collection(name):
    c = bpy.data.collections.new(name)
    scene.collection.children.link(c)
    return c


COL = {n: collection(n) for n in (
    "01_Funnel", "02_Tank", "03_Collar", "04_Body", "05_Plaques", "06_Nameplate",
    "07_Gears", "08_Pipes", "09_Console", "10_Valves", "11_Base")}
current = COL["11_Base"]


def use(name):
    global current
    current = COL[name]


def mesh(name, verts, faces, mat, M=None, bevel=0.0, smooth=35, origin=None):
    M = M or Matrix.Identity(4)
    pts = [M @ Vector(v) for v in verts]
    o_at = M @ Vector(origin) if origin is not None else (sum(pts, Vector()) / len(pts))
    me = bpy.data.meshes.new(name)
    me.from_pydata([p - o_at for p in pts], [], faces)
    me.update()
    # consistent outward normals
    import bmesh
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat)
    for p in me.polygons:
        p.use_smooth = True
    me.set_sharp_from_angle(angle=rad(smooth))
    ob = bpy.data.objects.new(name, me)
    ob.location = o_at
    current.objects.link(ob)
    if bevel and not LOW:
        md = ob.modifiers.new("Bevel", "BEVEL")
        md.width = bevel
        md.segments = 3
        md.limit_method = "ANGLE"
        md.angle_limit = rad(30)
        md.harden_normals = True
    return ob


def face_frame(angle, radius, z, tilt=0.0):
    """Local +X right, +Y up, +Z out of a face that looks along `angle` (deg)."""
    a, t = rad(angle), rad(tilt)
    out = Vector((math.cos(a) * math.cos(t), math.sin(a) * math.cos(t), math.sin(t)))
    right = Vector((-math.sin(a), math.cos(a), 0))
    up = out.cross(right)
    M = Matrix((right, up, out)).transposed().to_4x4()
    M.translation = Vector((math.cos(a) * radius, math.sin(a) * radius, z))
    return M


def T(x, y, z):
    return Matrix.Translation((x, y, z))


def extrude(name, outline, z0, z1, mat, M=None, bevel=0.03, hole=None):
    n = len(outline)
    v = [(x, y, z0) for x, y in outline] + [(x, y, z1) for x, y in outline]
    f = [(i, (i + 1) % n, (i + 1) % n + n, i + n) for i in range(n)]
    if hole is None:
        f += [tuple(range(n - 1, -1, -1)), tuple(range(n, 2 * n))]
    else:  # hole has the same number of points as outline
        b = 2 * n
        v += [(x, y, z0) for x, y in hole] + [(x, y, z1) for x, y in hole]
        for i in range(n):
            j = (i + 1) % n
            f += [(b + j, b + i, b + n + i, b + n + j),
                  (i + n, j + n, b + n + j, b + n + i),
                  (j, i, b + i, b + j)]
    return mesh(name, v, f, mat, M, bevel)


def rect(w, h, x=0.0, y=0.0):
    return [(x - w / 2, y - h / 2), (x + w / 2, y - h / 2), (x + w / 2, y + h / 2), (x - w / 2, y + h / 2)]


def chamfer(w, h, c, x=0.0, y=0.0):
    a, b = w / 2, h / 2
    return [(x + px, y + py) for px, py in (
        (-a + c, -b), (a - c, -b), (a, -b + c), (a, b - c), (a - c, b), (-a + c, b), (-a, b - c), (-a, -b + c))]


def circle(r, n=32, x=0.0, y=0.0, a0=0.0):
    n = seg(n, 6 if r < 0.2 else 10)
    return [(x + r * math.cos(a0 + TAU * i / n), y + r * math.sin(a0 + TAU * i / n)) for i in range(n)]


def box(name, size, mat, M=None, at=(0, 0, 0), bevel=0.03):
    x, y, z = at
    return extrude(name, rect(size[0], size[1], x, y), z - size[2] / 2, z + size[2] / 2, mat, M, bevel)


def cyl(name, r, depth, mat, M=None, at=(0, 0, 0), n=32, bevel=0.02):
    x, y, z = at
    return extrude(name, circle(r, n, x, y), z - depth / 2, z + depth / 2, mat, M, bevel)


def revolve(name, profile, mat, M=None, n=64, bevel=0.0, a0=0.0, origin=(0, 0, 0)):
    """Closed (r, z) profile spun about local Z."""
    m = len(profile)
    n = seg(n, 8 if m > 8 else 20)
    v, f = [], []
    for i in range(n):
        a = a0 + TAU * i / n
        v += [(r * math.cos(a), r * math.sin(a), z) for r, z in profile]
    for i in range(n):
        j = (i + 1) % n
        for k in range(m):
            q = (k + 1) % m
            f.append((i * m + k, j * m + k, j * m + q, i * m + q))
    return mesh(name, v, f, mat, M, bevel, origin=origin)


def ring(name, r_in, r_out, z0, z1, mat, M=None, n=64, bevel=0.03):
    return revolve(name, [(r_in, z0), (r_out, z0), (r_out, z1), (r_in, z1)], mat, M, n, bevel)


def octagon(name, a0, a1, z0, z1, mat, bevel=0.05, inner=None):
    """Octagonal slab/frustum with apothem a0 at z0 and a1 at z1; flat face to -Y."""
    k = 1 / math.cos(rad(22.5))

    def pts(a, z):
        return [(a * k * math.cos(rad(22.5 + 45 * i)), a * k * math.sin(rad(22.5 + 45 * i)), z) for i in range(8)]

    v = pts(a0, z0) + pts(a1, z1)
    f = [(i, (i + 1) % 8, (i + 1) % 8 + 8, i + 8) for i in range(8)]
    if inner is None:
        f += [tuple(range(7, -1, -1)), tuple(range(8, 16))]
    else:
        v += pts(inner, z0) + pts(inner, z1)
        for i in range(8):
            j = (i + 1) % 8
            f += [(16 + j, 16 + i, 24 + i, 24 + j), (8 + i, 8 + j, 24 + j, 24 + i), (j, i, 16 + i, 16 + j)]
    return mesh(name, v, f, mat, None, bevel, smooth=25, origin=(0, 0, (z0 + z1) / 2))


def sphere(name, r, mat, M=None, at=(0, 0, 0), sub=3, squash=1.0):
    import bmesh
    if LOW:
        sub = 2 if r > 0.1 else 1
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=sub, radius=r)
    bm.verts.ensure_lookup_table()
    v = [(p.co.x + at[0], p.co.y + at[1], p.co.z * squash + at[2]) for p in bm.verts]
    f = [[p.index for p in face.verts] for face in bm.faces]
    bm.free()
    return mesh(name, v, f, mat, M, smooth=80, origin=at)


def bolt(M, x, y, z, r=0.07, mat=None):
    sphere("Bolt", r, mat or GOLD, M, (x, y, z), 2, 0.6)


def fillet(path, radius, steps=8):
    steps = 3 if LOW else steps
    pts = [Vector(p) for p in path]
    out = [pts[0]]
    for i in range(1, len(pts) - 1):
        p, a, b = pts[i], pts[i - 1] - pts[i], pts[i + 1] - pts[i]
        d = min(radius, a.length * 0.5, b.length * 0.5)
        s, e = p + a.normalized() * d, p + b.normalized() * d
        for k in range(steps + 1):
            t = k / steps
            out.append(s * (1 - t) ** 2 + p * 2 * t * (1 - t) + e * t ** 2)
    out.append(pts[-1])
    return out


def tube(name, path, r, mat, bend=0.35, n=20, M=None):
    pts = fillet(path, bend)
    n = seg(n, 6)
    v, f = [], []
    prev = None
    for i, p in enumerate(pts):
        d = (pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized()
        if prev is None:
            side = d.orthogonal().normalized()
        else:
            side = (prev - d * prev.dot(d)).normalized()
        prev = side
        other = d.cross(side)
        v += [p + side * r * math.cos(TAU * k / n) + other * r * math.sin(TAU * k / n) for k in range(n)]
    for i in range(len(pts) - 1):
        for k in range(n):
            j = (k + 1) % n
            f.append((i * n + k, i * n + j, (i + 1) * n + j, (i + 1) * n + k))
    f += [tuple(range(n - 1, -1, -1)), tuple(range((len(pts) - 1) * n, len(pts) * n))]
    return mesh(name, v, f, mat, M, smooth=50)


def collar_on(p, direction, r, h=0.16, mat=None, name="PipeRing"):
    """Gold connector ring round a pipe at point p."""
    d = Vector(direction).normalized()
    M = d.to_track_quat("Z", "Y").to_matrix().to_4x4()
    M.translation = Vector(p)
    ring(name, r * 0.6, r, -h / 2, h / 2, mat or GOLD, M, 28, 0.03)


def pipe(name, path, r=0.2, bend=0.4, rings=True):
    tube(name, path, r, BLUE, bend)
    if rings:
        for i, j in ((0, 1), (-1, -2)):
            p, q = Vector(path[i]), Vector(path[j])
            d = (q - p).normalized()
            collar_on(p + d * 0.1, d, r * 1.45, 0.2)
            collar_on(p + d * min(0.42, (q - p).length * 0.45), d, r * 1.25, 0.09)


FONT = bpy.data.fonts.load("C:/Windows/Fonts/arialbd.ttf")


def text(name, body, size, mat, M, at=(0, 0, 0), depth=0.035, width=None):
    cu = bpy.data.curves.new(name, "FONT")
    cu.body, cu.size, cu.font = body, size, FONT
    cu.align_x, cu.align_y = "CENTER", "CENTER"
    cu.extrude, cu.bevel_depth = depth, 0.0 if LOW else 0.006
    if LOW:
        cu.resolution_u = 2
    cu.space_line = 0.95
    ob = bpy.data.objects.new(name, cu)
    current.objects.link(ob)
    bpy.context.view_layer.update()
    sx = min(1.0, width / ob.dimensions.x) if width else 1.0
    dg = bpy.context.evaluated_depsgraph_get()
    me = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
    bpy.data.objects.remove(ob)
    bpy.data.curves.remove(cu)
    me.materials.clear()
    me.materials.append(mat)
    mo = bpy.data.objects.new(name, me)
    current.objects.link(mo)
    mo.matrix_world = M @ T(*at) @ Matrix.Diagonal((sx, 1, 1, 1))
    return mo


FACES = [0, 45, 90, 135, 180, 225, 270, 315]
CORNERS = [22.5 + 45 * i for i in range(8)]

# 11 Base -------------------------------------------------------------------
use("11_Base")
octagon("Base_GoldRim", 4.62, 4.62, 0.05, 0.42, GOLD, 0.07)
octagon("Base_Deck", 4.3, 4.3, 0.40, 0.50, NAVY, 0.02)
octagon("Base_DeckLip", 4.42, 4.42, 0.40, 0.47, GOLD_D, 0.015, inner=4.3)
octagon("Base_RaisedPlatform", 3.55, 3.42, 0.48, 0.70, GUN, 0.04)
for a in CORNERS:
    M = face_frame(a, 4.12, 0.5)
    for dx in (-0.28, 0.28):
        sphere("Base_Bolt", 0.075, GOLD, M, (dx, 0.0, -0.05), 2, 0.7)
# underside
octagon("Under_Recess", 3.9, 3.9, 0.01, 0.06, GUN, 0.02)
ring("Under_Hub", 0.7, 1.15, -0.04, 0.02, NAVY)
cyl("Under_Cap", 0.55, 0.1, GOLD_D, at=(0, 0, -0.01))
for a in FACES:
    box("Under_Rib", (2.6, 0.22, 0.08), NAVY, Matrix.Rotation(rad(a), 4, "Z"), (2.35, 0, -0.01))
for a in CORNERS:
    M = Matrix.Rotation(rad(a), 4, "Z")
    cyl("Under_Foot", 0.3, 0.2, GUN, M, (4.0, 0, -0.06))
    ring("Under_FootRing", 0.16, 0.24, -0.18, -0.13, GOLD_D, M @ T(4.0, 0, 0), 24)
    for r in (1.5, 3.3):
        sphere("Under_Bolt", 0.08, GOLD_D, M, (r, 0, -0.02), 2, 0.6)

# 04 Body -------------------------------------------------------------------
use("04_Body")
AL, AM = 3.05, 3.1
octagon("Body_Lower", AL, AL, 0.68, 1.72, NAVY)
octagon("Body_LowerTrim", AL + 0.14, AL + 0.14, 1.66, 1.88, GOLD, 0.045)
octagon("Body_FootTrim", AL + 0.1, AL + 0.1, 0.68, 0.84, GOLD_D, 0.03)
octagon("Body_Mid", AM, AM, 1.86, 3.50, BLUE)
octagon("Body_Ledge", 3.42, 3.42, 3.46, 3.76, GOLD, 0.06)
octagon("Body_LedgeDeck", 3.2, 3.2, 3.75, 3.82, NAVY, 0.015)
octagon("Body_Shoulder", 3.05, 1.92, 3.80, 4.95, NAVY, 0.05)

k = 1 / math.cos(rad(22.5))
for a in CORNERS:
    # corner posts on the mid body
    M = face_frame(a, AM * k - 0.04, 2.68)
    box("Body_CornerPost", (0.34, 1.66, 0.16), CYAN, M, bevel=0.04)
    for y in (-0.66, 0.66):
        bolt(M, 0, y, 0.09)
    # sloped struts on the shoulder
    lo = Vector((math.cos(rad(a)) * 3.2, math.sin(rad(a)) * 3.2, 3.82))
    hi = Vector((math.cos(rad(a)) * 2.02, math.sin(rad(a)) * 2.02, 4.98))
    out = (hi - lo).normalized()
    right = Vector((-math.sin(rad(a)), math.cos(rad(a)), 0))
    S = Matrix((right, out, right.cross(out))).transposed().to_4x4()
    S.translation = (lo + hi) / 2
    box("Body_Strut", (0.34, (hi - lo).length, 0.22), CYAN, S, bevel=0.05)
    bolt(S, 0, 0.55, 0.12, 0.06, CYAN)

slope = math.degrees(math.atan2(3.05 - 1.92, 1.15))
for a in FACES:
    # raised sloped panel between struts
    M = face_frame(a, 2.49, 4.375, slope)
    extrude("Body_ShoulderPanel", [(-0.75, -0.62), (0.75, -0.62), (0.5, 0.6), (-0.5, 0.6)], -0.02, 0.07, BLUE, M, 0.03)
    for x in (-0.55, 0.55):
        bolt(M, x, -0.47, 0.08, 0.05)

for a in (0, 180):  # side faces: inset panel with emblem under the gear
    M = face_frame(a, AL, 1.22)
    extrude("Side_LowerPanel", chamfer(1.9, 0.82, 0.14), -0.02, 0.07, NAVY, M)
    extrude("Side_LowerPanelFrame", chamfer(1.9, 0.82, 0.14), 0.0, 0.1, BLUE, M, 0.02, hole=chamfer(1.7, 0.62, 0.1))
    extrude("Side_Emblem", [(-0.55, -0.22), (0.05, -0.22), (0.5, 0.05), (0.2, 0.22), (-0.05, 0.02), (-0.3, 0.18)],
            0.05, 0.12, GUN, M, 0.02)
    for x in (-0.78, 0.78):
        bolt(M, x, 0.26, 0.09, 0.045, GUN)

for a in (45, 135, 225, 315):
    M = face_frame(a, AL, 1.24)
    extrude("Diag_LowerPanel", chamfer(1.5, 0.66, 0.1), -0.02, 0.06, BLUE, M)
    for x in (-0.6, 0.6):
        bolt(M, x, 0, 0.07, 0.05)

M = face_frame(90, AM, 2.6)  # rear hatch
extrude("Rear_HatchFrame", chamfer(2.3, 2.2, 0.3), -0.05, 0.12, GOLD, M, 0.05, hole=chamfer(1.98, 1.9, 0.22))
extrude("Rear_Hatch", chamfer(2.0, 1.92, 0.22), 0.0, 0.09, GUN, M, 0.03)
box("Rear_HatchSeam", (0.03, 1.5, 0.02), BLACK, M, (0, 0, 0.095), 0.0)
for x in (-0.66, 0.66):
    for y in (-0.62, 0.62):
        bolt(M, x, y, 0.1, 0.11)
for a in (0, 45, 135, 180, 225, 315):
    M = face_frame(a, AM, 2.68)
    for x in (-0.95, 0.95):
        for y in (-0.62, 0.62):
            bolt(M, x, y, 0.02, 0.055)
for a in FACES:
    M = face_frame(a, 3.42, 3.61)
    for x in (-0.9, 0.9):
        bolt(M, x, 0, 0.0, 0.05, GOLD_D)
for x in (-1.9, 1.9):  # rear feet blocks
    box("Body_RearFoot", (0.3, 0.3, 0.5), GUN, at=(x * 0.62, 3.2, 0.72), bevel=0.06)

# front buttresses either side of the console
for x in (-1.42, 1.42):
    s = 1 if x > 0 else -1
    prof = [(3.0, 0.5), (3.78, 0.5), (3.78, 0.85), (3.28, 1.8), (3.0, 1.8)]
    v = [(x - 0.19, -y, z) for y, z in prof] + [(x + 0.19, -y, z) for y, z in prof]
    n = len(prof)
    f = [(i, (i + 1) % n, (i + 1) % n + n, i + n) for i in range(n)] + [tuple(range(n)), tuple(range(2 * n - 1, n - 1, -1))]
    mesh("Body_Buttress", v, f, CYAN, bevel=0.06)

# 02 Tank -------------------------------------------------------------------
use("02_Tank")
revolve("Tank_LowerRing", [(0.0, 4.9), (1.9, 4.9), (1.9, 5.05), (1.78, 5.1), (1.78, 5.42), (1.62, 5.5), (0.0, 5.5)], BLUE, n=64, bevel=0.03)
ring("Tank_LowerGoldA", 1.7, 1.97, 4.93, 5.08, GOLD)
ring("Tank_LowerGoldB", 1.5, 1.84, 5.40, 5.60, GOLD)
for i in range(12):
    M = face_frame(i * 30 + 15, 1.8, 5.26)
    bolt(M, 0, 0, 0, 0.065)
revolve("Tank_Glass", [(1.46, 5.55), (1.5, 5.6), (1.5, 7.72), (1.46, 7.76), (1.45, 7.72), (1.45, 5.6)], GLASS, n=96)
revolve("Tank_Liquid", [(0.0, 5.56), (1.43, 5.56), (1.43, 7.3), (0.0, 7.3)], WATER, n=64)
ring("Tank_LiquidSurface", 1.36, 1.44, 7.29, 7.33, BUBBLE)
# central mechanism and air tubes
cyl("Mech_Floor", 1.25, 0.08, ROD, at=(0, 0, 5.57))
ring("Mech_FloorRing", 0.75, 0.9, 5.6, 5.68, GOLD_D)
cyl("Mech_Hub", 0.38, 0.3, ROD, at=(0, 0, 5.74))
cyl("Mech_Shaft", 0.1, 2.2, ROD, at=(0, 0, 6.75))
for z in (6.25, 7.05):
    ring("Mech_ShaftCollar", 0.08, 0.18, z, z + 0.1, GOLD_D, n=32)
for i in range(3):
    M = Matrix.Rotation(rad(i * 120 + 30), 4, "Z")
    tube("Mech_AirTube", [(0.25, 0, 5.72), (0.85, 0, 5.72), (0.85, 0, 6.15 + i * 0.14)], 0.06, ROD, 0.2, 12, M)
    ring("Mech_AirNozzle", 0.04, 0.11, 6.13 + i * 0.14, 6.23 + i * 0.14, GOLD, M @ T(0.85, 0, 0), 20, 0.01)
spots = []
while len(spots) < 26:
    r = random.uniform(0.07, 0.17) if len(spots) > 5 else random.uniform(0.22, 0.3)
    a, d = random.uniform(0, TAU), random.uniform(0.35, 1.38 - r)
    p = Vector((math.cos(a) * d, math.sin(a) * d, random.uniform(5.85 + r, 7.22 - r)))
    if all((p - q).length > r + s + 0.03 for q, s in spots):
        spots.append((p, r))
for i, (p, r) in enumerate(spots):
    bub = sphere(f"Tank_Bubble_{i + 1:02d}", r, BUBBLE, at=tuple(p))
    glint = sphere(f"Tank_Bubble_{i + 1:02d}_Glint", r * 0.17, GLINT, at=(p.x - r * 0.35, p.y - r * 0.7, p.z + r * 0.45))
    bpy.context.view_layer.update()
    glint.parent = bub
    glint.matrix_parent_inverse = bub.matrix_world.inverted()

# 03 Collar -----------------------------------------------------------------
use("03_Collar")
revolve("Collar_Band", [(1.3, 7.76), (1.66, 7.76), (1.66, 7.92), (1.5, 8.42), (1.5, 8.55), (1.15, 8.55)], CYAN, n=64, bevel=0.03)
ring("Collar_GoldLower", 1.35, 1.76, 7.72, 7.92, GOLD)
ring("Collar_GoldUpper", 1.2, 1.6, 8.40, 8.58, GOLD)
for i in range(10):
    a = 270 + i * 36
    M = face_frame(a, 1.59, 8.16, 17)
    cyl("Collar_BoltSeat", 0.15, 0.06, GOLD_D, M, (0, 0, 0))
    sphere("Collar_Bolt", 0.12, GOLD, M, (0, 0, 0.04), 3, 0.7)
    N = face_frame(a + 18, 1.6, 8.16, 17)
    box("Collar_Support", (0.1, 0.46, 0.06), BLUE, N, (0, 0, 0))

# 01 Funnel -----------------------------------------------------------------
use("01_Funnel")


def fr(z):  # outer radius of the funnel shell
    t = max(0.0, min(1.0, (z - 8.55) / 2.2))
    return 1.1 + 1.15 * t ** 2.1


zs = [8.55 + 2.0 * i / 20 for i in range(21)]
# shell in three height bands: navy at the throat, blue above
for name, lo, hi, mat in (("Funnel_ShellLow", 0, 7, BLUE), ("Funnel_ShellMid", 7, 12, NAVY), ("Funnel_ShellTop", 12, 20, BLUE)):
    band = zs[lo:hi + 1]
    revolve(name, [(fr(z), z) for z in band] + [(fr(z) - 0.1, z) for z in reversed(band)], mat, n=80)
revolve("Funnel_InnerLiner", [(fr(z) - 0.11, z) for z in zs] + [(fr(z) - 0.14, z) for z in reversed(zs)], NAVY, n=80)
ring("Funnel_Throat", 0.9, 1.22, 8.52, 8.74, GOLD)
ring("Funnel_ShellLip", 2.0, 2.2, 10.48, 10.6, GOLD)
cyl("Funnel_Floor", 1.02, 0.06, NAVY, at=(0, 0, 8.66))
cyl("Funnel_FloorHub", 0.3, 0.14, GUN, at=(0, 0, 8.72))
for i in range(10):
    M = Matrix.Rotation(rad(270 + 36 * i + 18), 4, "Z")
    box("Funnel_FloorSeam", (0.72, 0.025, 0.02), BLACK, M, (0.66, 0, 8.695), 0.0)
    tube("Funnel_InnerSeam", [(fr(z) - 0.15, 0, z) for z in zs[::2]], 0.018, BLACK, 0.01, 6, M)
ring("Funnel_InnerRing", 1.42, 1.62, 10.62, 10.8, GOLD)
ring("Funnel_InnerRingBack", 1.45, 1.59, 10.52, 10.62, GOLD_D)


def rib(angle):
    path = [(fr(z) + 0.02, z) for z in zs[:19]] + [(2.27, 10.62), (2.5, 10.86), (2.74, 11.04)]
    widths = [0.34 + 0.46 * (i / (len(path) - 1)) ** 1.5 for i in range(len(path))]
    M = Matrix.Rotation(rad(angle), 4, "Z")

    def strip(name, w_scale, inset_w, r0, r1, mat, first, last, bevel):
        v, f = [], []
        sel = list(range(first, last))
        for i in sel:
            r, z = path[i]
            a, b = path[max(i - 1, 0)], path[min(i + 1, len(path) - 1)]
            d = Vector((b[0] - a[0], 0, b[1] - a[1])).normalized()
            nrm = Vector((d.z, 0, -d.x))
            p = Vector((r, 0, z))
            w = widths[i] * w_scale - inset_w
            for off, side in ((r0, -1), (r0, 1), (r1, 1), (r1, -1)):
                v.append(p + nrm * off + Vector((0, side * w / 2, 0)))
        for s in range(len(sel) - 1):
            for q in range(4):
                f.append((s * 4 + q, s * 4 + (q + 1) % 4, s * 4 + 4 + (q + 1) % 4, s * 4 + 4 + q))
        f += [(3, 2, 1, 0), tuple(range(len(v) - 4, len(v)))]
        mesh(name, v, f, mat, M, bevel, smooth=40)

    n = len(path)
    strip("Funnel_RibGold", 1.0, 0.0, -0.08, 0.13, GOLD, 0, n, 0.035)
    strip("Funnel_RibInlay", 1.0, 0.16, 0.10, 0.165, CYAN, 1, n - 1, 0.015)
    strip("Funnel_RibTopInlay", 1.0, 0.17, -0.115, -0.075, CYAN, n - 8, n - 1, 0.01)
    for i in (2, 9):
        r, z = path[i]
        sphere("Funnel_Rivet", 0.045, GOLD, M, (r + 0.17, 0, z), 2, 0.8)


for i in range(10):
    rib(270 + 36 * i)

# 06 Nameplate --------------------------------------------------------------
use("06_Nameplate")
M = face_frame(270, AM, 2.66)
extrude("Nameplate_Frame", chamfer(2.55, 1.2, 0.2), 0.0, 0.2, GOLD, M, 0.05)
extrude("Nameplate_Inset", chamfer(2.25, 0.92, 0.12), 0.18, 0.225, INSET, M, 0.01)
extrude("Nameplate_InsetLip", chamfer(2.33, 1.0, 0.14), 0.19, 0.245, GOLD_D, M, 0.012, hole=chamfer(2.23, 0.9, 0.12))
text("Nameplate_Text", "BUBBLE\nGENERATOR", 0.33, GOLD, M, (0, 0.0, 0.25), 0.035, 2.02)
for x in (-1.14, 1.14):
    for y in (-0.47, 0.47):
        bolt(M, x, y, 0.21, 0.06)
        box("Nameplate_ScrewSlot", (0.07, 0.015, 0.02), BLACK, M, (x, y, 0.248), 0.0)

# 05 Plaques and chutes -----------------------------------------------------
use("05_Plaques")


def arch(w, h, x=0.0, y=0.0):
    return [(x - w / 2, y), (x + w / 2, y)] + [(x + w / 2 * math.cos(a), y + h * math.sin(a))
                                                for a in [math.pi * i / 16 for i in range(17)]]


def plaque(label, angle, radius, z, symbol):
    M = face_frame(angle, radius, z, 6)
    p = "Sign_" + label.replace(" ", "")
    w = 1.55 if len(label) <= 8 else 1.8
    extrude(p + "_Frame", chamfer(w, 0.66, 0.14), -0.06, 0.1, GOLD, M, 0.045)
    extrude(p + "_Inset", chamfer(w - 0.18, 0.49, 0.09), 0.08, 0.125, INSET, M, 0.01)
    text(p + "_Lettering", label, 0.27, GOLD, M, (0, -0.005, 0.15), 0.03, w - 0.32)
    extrude(p + "_SymbolFrame", arch(0.78, 0.4, 0, 0.3), -0.04, 0.07, GOLD, M, 0.025)
    extrude(p + "_SymbolInset", arch(0.62, 0.32, 0, 0.33), 0.05, 0.09, INSET, M, 0.008)
    y = 0.47
    if symbol == "paw":
        sphere(p + "_Paw", 0.085, GOLD, M, (0, y - 0.04, 0.1), 3, 0.6)
        for x, dy in ((-0.13, 0.05), (-0.047, 0.13), (0.047, 0.13), (0.13, 0.05)):
            sphere(p + "_Toe", 0.038, GOLD, M, (x, y + dy - 0.04, 0.1), 2, 0.6)
    elif symbol == "brain":
        for x in (-0.065, 0.065):
            for dx, dy, r in ((0, 0.02, 0.09), (x * 0.7, -0.04, 0.06), (x * 0.5, 0.075, 0.055)):
                sphere(p + "_Brain", r, GOLD, M, (x + dx, y + dy, 0.1), 3, 0.55)
        tube(p + "_Fold", [(0, y - 0.1, 0.17), (0, y + 0.13, 0.17)], 0.014, INSET, 0.05, 6, M)
        for s in (-1, 1):
            for path in ([(0.03, 0.05), (0.09, 0.08), (0.12, 0.02)], [(0.02, -0.03), (0.08, 0.0), (0.14, -0.045)]):
                tube(p + "_Fold", [(s * x, y + dy, 0.165) for x, dy in path], 0.012, INSET, 0.05, 6, M)
    else:  # gem for rare drops
        extrude(p + "_Gem", [(0, y - 0.14), (0.15, y + 0.02), (0.08, y + 0.12), (-0.08, y + 0.12), (-0.15, y + 0.02)],
                0.08, 0.14, PURPLE, M, 0.03)
        for x, dy in ((0.21, 0.1), (-0.21, -0.04)):
            sphere(p + "_Spark", 0.03, PURPLE, M, (x, y + dy, 0.1), 1)
    for x in (-w / 2 + 0.07, w / 2 - 0.07):
        bolt(M, x, 0, 0.11, 0.032)


def chute(label, angle, radius, z):
    M = face_frame(angle, radius, z, 22)
    p = "Chute_" + label.replace(" ", "")
    extrude(p + "_Rim", rect(1.14, 0.7), -0.1, 0.3, GOLD, M, 0.05, hole=rect(0.88, 0.45))
    box(p + "_Back", (0.92, 0.5, 0.08), BLACK, M, (0, 0, -0.1), 0.01)
    box(p + "_Lip", (0.82, 0.1, 0.3), GUN, M, (0, -0.19, 0.05), 0.02)
    box(p + "_Throat", (1.04, 0.62, 0.7), GUN, M, (0, 0, -0.46), 0.04)


for label, angle, radius, z, sym in (
    ("PETS", 232, 2.66, 5.52, "paw"),
    ("BRAINROT", 270, 2.3, 5.3, "brain"),
    ("RARE DROPS", 308, 2.66, 5.52, "gem"),
):
    plaque(label, angle, radius, z, sym)
    chute(label, angle, 2.72 if angle != 270 else 2.7, 4.44)

# 07 Gears ------------------------------------------------------------------
use("07_Gears")


def gear_outline(r_out, r_in, teeth, a0=0.0):
    pts = []
    for i in range(teeth):
        a = a0 + TAU * i / teeth
        s = TAU / teeth
        for frac, r in ((0.0, r_in), (0.12, r_in), (0.23, r_out), (0.57, r_out), (0.68, r_in), (0.84, r_in)):
            pts.append((r * math.cos(a + frac * s), r * math.sin(a + frac * s)))
    return pts


def parent_keep(child, par):
    bpy.context.view_layer.update()
    child.parent = par
    child.matrix_parent_inverse = par.matrix_world.inverted()


def gear(name, M, R=0.72, teeth=10):
    g = gear_outline(R, R * 0.79, teeth)
    wheel = extrude(name + "_Wheel", g, 0.13, 0.31, GOLD, M, 0.028,
                    hole=[(R * 0.47 * math.cos(math.atan2(y, x)), R * 0.47 * math.sin(math.atan2(y, x))) for x, y in g])
    parts = [cyl(name + "_Web", R * 0.5, 0.08, GOLD_D, M, (0, 0, 0.18))]
    parts.append(ring(name + "_HubRing", R * 0.14, R * 0.27, 0.2, 0.36, GOLD, M, 40))
    parts.append(cyl(name + "_Pin", R * 0.11, 0.3, STEEL if R < 0.5 else GOLD, M, (0, 0, 0.3), 16, 0.03))
    for i in range(6):
        a = TAU * i / 6
        parts.append(sphere(name + "_Bolt", R * 0.055, GOLD, M, (R * 0.37 * math.cos(a), R * 0.37 * math.sin(a), 0.23), 2))
    # origin on the axle so the wheel can be spun about its local Z
    bpy.context.view_layer.update()
    piv = bpy.data.objects.new(name + "_Pivot", None)
    piv.empty_display_size = 0.3
    current.objects.link(piv)
    piv.matrix_world = M
    for o in [wheel] + parts:
        parent_keep(o, piv)
    cyl(name + "_Axle", R * 0.09, 0.4, STEEL, M, (0, 0, 0.0))
    cyl(name + "_Backplate", R * 0.35, 0.08, NAVY, M, (0, 0, 0.03))


for a, n in ((225, "Gear_FrontLeft"), (315, "Gear_FrontRight"), (0, "Gear_Right"), (180, "Gear_Left")):
    gear(n, face_frame(a, AM, 2.68))
    M = face_frame(a, AM, 2.68)
    for s in (-1, 1):  # drive shafts running out from the hub
        tube(n + "_Shaft", [(s * 0.72, 0, 0.14), (s * 1.12, 0, 0.14)], 0.07, GOLD_D, 0.1, 12, M)
        collar_on(M @ Vector((s * 1.0, 0, 0.14)), M.to_3x3() @ Vector((1, 0, 0)), 0.13, 0.12, name=n + "_ShaftRing")
for s, a in ((1, 0), (-1, 180)):  # small connecting pinions meshing with the side gears
    gear(f"Pinion_{'Right' if s > 0 else 'Left'}", face_frame(a, AM, 2.68) @ T(s * 0.68, -0.6, -0.04), 0.27, 8)

# 08 Pipes ------------------------------------------------------------------
use("08_Pipes")


def pol(a, r, z):
    return (math.cos(rad(a)) * r, math.sin(rad(a)) * r, z)


for a in (0, 180):  # tank side pipes
    pipe("Pipe_TankSide", [pol(a, 1.46, 7.3), pol(a, 2.2, 7.3), pol(a, 2.2, 4.55), pol(a, 2.6, 4.0)], 0.19, 0.45)
    for z, r in ((6.05, 0.31), (5.55, 0.25)):
        collar_on(pol(a, 2.2, z), (0, 0, 1), r, 0.2)
    M = face_frame(a, 2.0, 5.95)
    box("Pipe_Bracket", (0.55, 0.2, 0.45), GOLD_D, M, (0, 0, -0.05), 0.04)

for a in (200, 340):  # big front-side risers
    pipe("Pipe_Riser", [pol(a, 3.05, 3.05), pol(a, 3.78, 3.05), pol(a, 3.78, 0.45)], 0.21, 0.45)
    collar_on(pol(a, 3.78, 1.7), (0, 0, 1), 0.31, 0.18)
    cyl("Pipe_Flange", 0.34, 0.1, GOLD_D, at=pol(a, 3.78, 0.52))

for x in (-2.45, -1.92, 1.92, 2.45):  # small front elbows either side of the console
    y0 = -AL + 0.1
    y1 = -3.72 - (0.0 if abs(x) < 2 else -0.14)
    pipe("Pipe_FrontElbow", [(x, y0, 1.25), (x, y1, 1.25), (x, y1, 0.48)], 0.16, 0.34)

for a in (58, 122):  # rear elbows
    pipe("Pipe_RearElbow", [pol(a, 3.0, 2.5), pol(a, 3.72, 2.5), pol(a, 3.72, 0.45)], 0.19, 0.42)
    cyl("Pipe_Flange", 0.3, 0.1, GOLD_D, at=pol(a, 3.72, 0.52))
for a in (28, 152):  # rear outer risers
    pipe("Pipe_RearRiser", [pol(a, 3.0, 3.1), pol(a, 3.9, 3.1), pol(a, 3.9, 0.45)], 0.2, 0.45)
    collar_on(pol(a, 3.9, 1.85), (0, 0, 1), 0.29, 0.16)

for a in (15, 165, 202.5, 337.5):  # small connecting tubes from ledge to shoulder
    pipe("Pipe_LedgeHose", [pol(a, 3.05, 3.7), pol(a, 3.05, 4.22), pol(a, 2.3, 4.34)], 0.12, 0.3)

# 09 Console ----------------------------------------------------------------
use("09_Console")
prof = [(2.95, 0.5), (4.12, 0.5), (4.12, 0.86), (3.72, 1.76), (2.95, 1.76)]  # (-y, z)
n = len(prof)
v = [(-1.18, -y, z) for y, z in prof] + [(1.18, -y, z) for y, z in prof]
f = [(i, (i + 1) % n, (i + 1) % n + n, i + n) for i in range(n)] + [tuple(range(n)), tuple(range(2 * n - 1, n - 1, -1))]
mesh("Console_Housing", v, f, CYAN, bevel=0.06)
box("Console_Kick", (2.48, 0.2, 0.2), GOLD, at=(0, -4.06, 0.6), bevel=0.04)
box("Console_TopTrim", (2.44, 0.2, 0.12), GOLD, at=(0, -3.68, 1.79), bevel=0.03)

up = Vector((0, 0.40, 0.90)).normalized()
out = Vector((0, -0.90, 0.40)).normalized()
C = Matrix((Vector((1, 0, 0)), up, out)).transposed().to_4x4()
C.translation = Vector((0, -3.92, 1.31))
extrude("Console_Face", rect(2.06, 0.9), 0.0, 0.05, BLUE, C, 0.015)
extrude("Console_Engraving", rect(2.0, 0.84), 0.045, 0.056, BLACK, C, 0.0, hole=rect(1.96, 0.8))
for x, mat, nm in ((-0.68, GREEN, "Green"), (-0.28, YELLOW, "Yellow"), (0.12, RED, "Red")):
    ring(f"Button_{nm}_Housing", 0.135, 0.18, 0.04, 0.12, GOLD_D, C @ T(x, 0.19, 0), 32, 0.015)
    cyl(f"Button_{nm}_Cap", 0.125, 0.14, mat, C, (x, 0.19, 0.11), 32, 0.045)
for i, mat in enumerate((CYAN, STEEL, CYAN, STEEL)):
    x = -0.82 + i * 0.19
    box("Button_SquareHousing", (0.155, 0.155, 0.05), GUN, C, (x, -0.04, 0.07), 0.015)
    box("Button_SquareCap", (0.105, 0.105, 0.07), mat, C, (x, -0.04, 0.11), 0.02)
for i, x in enumerate((-0.68, -0.3, 0.08)):
    ring(f"Toggle_{i + 1}_Base", 0.035, 0.105, 0.04, 0.1, STEEL, C @ T(x, -0.27, 0), 6, 0.01)
    tube(f"Toggle_{i + 1}_Stick", [(x, -0.27, 0.08), (x, -0.20, 0.27)], 0.032, STEEL, 0.05, 12, C)
    sphere(f"Toggle_{i + 1}_Tip", 0.052, STEEL, C, (x, -0.195, 0.285), 2)
box("Lever_Housing", (0.42, 0.74, 0.09), GUN, C, (0.66, 0.0, 0.07), 0.035)
box("Lever_Slot", (0.08, 0.5, 0.02), BLACK, C, (0.66, 0.0, 0.12), 0.0)
tube("Lever_Arm", [(0.66, -0.08, 0.1), (0.66, 0.2, 0.5)], 0.05, STEEL, 0.05, 12, C)
sphere("Lever_Knob", 0.14, RED, C, (0.66, 0.22, 0.54), 3)
for x in (-0.95, 0.95):
    for y in (-0.37, 0.37):
        bolt(C, x, y, 0.055, 0.042)

# 10 Valves -----------------------------------------------------------------
use("10_Valves")


def valve(name, side, wheel_mat):
    x, y, z = side * 3.68, 1.55, 2.95
    M = face_frame(0 if side > 0 else 180, abs(x), z)
    M.translation = Vector((x, y, z))
    R = 0.66
    tor = [(R + 0.1 * math.cos(TAU * i / 16), 0.34 + 0.1 * math.sin(TAU * i / 16)) for i in range(16)]
    revolve(name + "_Wheel", tor, wheel_mat, M, 56, origin=(0, 0, 0.34))
    for i in range(6):
        a = TAU * i / 6
        tube(name + "_Spoke", [(0, 0, 0.34), (R * math.cos(a), R * math.sin(a), 0.34)], 0.05, wheel_mat, 0.05, 10, M)
    cyl(name + "_Hub", 0.18, 0.2, GOLD, M, (0, 0, 0.36), 24, 0.05)
    sphere(name + "_HubCap", 0.09, GOLD, M, (0, 0, 0.47), 3, 0.8)
    cyl(name + "_Stem", 0.09, 0.55, STEEL, M, (0, 0, 0.08))
    cyl(name + "_Gland", 0.21, 0.2, GOLD_D, M, (0, 0, -0.14), 8)
    pipe(name + "_Supply", [(x - side * 0.3, y, z), (x - side * 1.0, y, z)], 0.22, 0.1, rings=False)
    collar_on((x - side * 0.3, y, z), (1, 0, 0), 0.34, 0.14)
    pipe(name + "_Drop", [(x - side * 0.42, y, z), (x - side * 0.42, y, 0.45)], 0.17, 0.1)
    box(name + "_Bracket", (0.22, 0.56, 0.56), GUN, at=(x - side * 0.82, y, z), bevel=0.05)
    for dy in (-0.19, 0.19):
        for dz in (-0.19, 0.19):
            sphere(name + "_BracketBolt", 0.055, GOLD, at=(x - side * 0.7, y + dy, z + dz), sub=2)


valve("Valve_Red", 1, RED)
valve("Valve_Gold", -1, GOLD)

bpy.context.view_layer.update()
out_path = os.path.join(HERE, "BubbleGenerator_game_src.blend" if LOW else "BubbleGenerator.blend")
bpy.ops.wm.save_as_mainfile(filepath=out_path)
dg = bpy.context.evaluated_depsgraph_get()
tris = 0
for o in scene.objects:
    if o.type == "MESH":
        me = o.evaluated_get(dg).to_mesh()
        me.calc_loop_triangles()
        tris += len(me.loop_triangles)
print("SAVED", out_path, "objects", len(scene.objects), "tris", tris)
