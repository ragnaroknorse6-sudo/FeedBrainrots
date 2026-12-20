"""Sun & Moon King: procedural model builder. Run inside Blender.

1 BU = 1 stud, front = -Y, origin at floor centre.
Sun half is at -X (viewer's left from the front), moon half at +X.
Everything lives in COL_SunMoonKing; re-running rebuilds that collection only.
"""
import bpy, bmesh, math, random
from mathutils import Vector, Matrix

random.seed(4)
COL_NAME = "COL_SunMoonKing"
TAU = math.tau


# ------------------------------------------------------------------ collections
def get_collection(name, parent=None):
    col = bpy.data.collections.get(name)
    if col is None:
        col = bpy.data.collections.new(name)
        (parent or bpy.context.scene.collection).children.link(col)
    return col


def wipe(col):
    for child in list(col.children):
        wipe(child)
        bpy.data.collections.remove(child)
    for ob in list(col.objects):
        data = ob.data
        bpy.data.objects.remove(ob, do_unlink=True)
        if data is not None and data.users == 0 and isinstance(data, bpy.types.Mesh):
            bpy.data.meshes.remove(data)


ROOT = get_collection(COL_NAME)
wipe(ROOT)
GROUPS = {}


def group(name):
    if name not in GROUPS:
        GROUPS[name] = get_collection("SMK_" + name, ROOT)
    return GROUPS[name]


# ------------------------------------------------------------------ materials
def srgb(hexcode):
    h = hexcode.lstrip("#")
    out = []
    for i in (0, 2, 4):
        c = int(h[i:i + 2], 16) / 255
        out.append(c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4)
    return (out[0], out[1], out[2], 1.0)


def material(name, hexcode, rough=0.6, metal=0.0, emit=None, emit_strength=0.0,
             weave=0.0, weave_scale=38.0, mottle=0.0, coat=0.0, sheen=0.0):
    full = "SMK_" + name
    mat = bpy.data.materials.get(full) or bpy.data.materials.new(full)
    mat.use_nodes = True
    nt = mat.node_tree
    nt.nodes.clear()
    out = nt.nodes.new("ShaderNodeOutputMaterial")
    bsdf = nt.nodes.new("ShaderNodeBsdfPrincipled")
    nt.links.new(bsdf.outputs[0], out.inputs[0])
    col = srgb(hexcode)
    bsdf.inputs["Base Color"].default_value = col
    bsdf.inputs["Roughness"].default_value = rough
    bsdf.inputs["Metallic"].default_value = metal
    if coat:
        bsdf.inputs["Coat Weight"].default_value = coat
        bsdf.inputs["Coat Roughness"].default_value = 0.15
    if sheen:
        bsdf.inputs["Sheen Weight"].default_value = sheen
        bsdf.inputs["Sheen Roughness"].default_value = 0.4
        bsdf.inputs["Sheen Tint"].default_value = tuple(min(1, c * 3 + 0.05) for c in col[:3]) + (1,)
    if emit:
        bsdf.inputs["Emission Color"].default_value = srgb(emit)
        bsdf.inputs["Emission Strength"].default_value = emit_strength
    if weave or mottle:
        tc = nt.nodes.new("ShaderNodeTexCoord")
    if mottle:
        noise = nt.nodes.new("ShaderNodeTexNoise")
        noise.inputs["Scale"].default_value = 7.0
        noise.inputs["Detail"].default_value = 6.0
        nt.links.new(tc.outputs["Object"], noise.inputs["Vector"])
        ramp = nt.nodes.new("ShaderNodeValToRGB")
        ramp.color_ramp.elements[0].position = 0.3
        ramp.color_ramp.elements[0].color = tuple(c * (1 - mottle) for c in col[:3]) + (1,)
        ramp.color_ramp.elements[1].position = 0.7
        ramp.color_ramp.elements[1].color = tuple(min(1, c * (1 + mottle * 0.6)) for c in col[:3]) + (1,)
        nt.links.new(noise.outputs["Fac"], ramp.inputs["Fac"])
        nt.links.new(ramp.outputs["Color"], bsdf.inputs["Base Color"])
    if weave:
        fine = nt.nodes.new("ShaderNodeTexNoise")
        fine.inputs["Scale"].default_value = weave_scale
        fine.inputs["Detail"].default_value = 2.0
        nt.links.new(tc.outputs["Object"], fine.inputs["Vector"])
        bump = nt.nodes.new("ShaderNodeBump")
        bump.inputs["Strength"].default_value = weave
        bump.inputs["Distance"].default_value = 0.02
        nt.links.new(fine.outputs["Fac"], bump.inputs["Height"])
        nt.links.new(bump.outputs["Normal"], bsdf.inputs["Normal"])
    mat.diffuse_color = col
    mat.metallic = metal
    mat.roughness = rough
    return mat


M = {
    "gold": material("Gold", "#E8B23E", rough=0.28, metal=1.0),
    "gold_soft": material("GoldSoft", "#F0BE4C", rough=0.42, metal=0.75),
    "sun_fabric": material("SunFabric", "#E58A12", rough=0.82, weave=0.55, mottle=0.14),
    "moon_fabric": material("MoonVelvet", "#262B63", rough=0.88, weave=0.4, weave_scale=55, mottle=0.18, sheen=0.35),
    "cream_fabric": material("CreamFabric", "#EBD6A8", rough=0.85, weave=0.55, mottle=0.08),
    "sun_skin": material("SunSkin", "#EF9A1F", rough=0.55),
    "sun_face": material("SunFace", "#FBB53C", rough=0.55),
    "moon_skin": material("IvorySkin", "#F4E6CB", rough=0.55),
    "moon_hood": material("MoonHood", "#2C316B", rough=0.6),
    "ivory_orn": material("IvoryOrnament", "#F2DFAE", rough=0.22, metal=0.35, coat=0.6),
    "gold_orn": material("GoldOrnament", "#FFC53D", rough=0.2, metal=0.85, coat=0.5),
    "eye_white": material("EyeWhite", "#FFFDF6", rough=0.2, coat=0.6),
    "iris": material("Iris", "#A55F0E", rough=0.15, coat=1.0),
    "pupil": material("Pupil", "#1E0E05", rough=0.1, coat=1.0),
    "glint": material("Glint", "#FFFFFF", rough=0.1, emit="#FFFFFF", emit_strength=1.2),
    "line": material("FaceLine", "#4A220C", rough=0.6),
    "brow_sun": material("BrowSun", "#A8560C", rough=0.6),
    "brow_moon": material("BrowMoon", "#3A2A55", rough=0.6),
    "blush_sun": material("BlushSun", "#F4822A", rough=0.6),
    "blush_moon": material("BlushMoon", "#F2C7A8", rough=0.6),
    "mouth": material("MouthDark", "#5C180F", rough=0.7),
    "tongue": material("Tongue", "#E5685A", rough=0.45),
    "teeth": material("Teeth", "#FFF6E8", rough=0.3),
    "sun_core": material("SunCore", "#FFD34A", rough=0.4, emit="#FFC028", emit_strength=3.2),
    "sun_ray": material("SunRay", "#FFC02E", rough=0.3, metal=0.4, emit="#FFA512", emit_strength=1.1),
    "moon_glow": material("MoonGlow", "#F7E3A8", rough=0.25, metal=0.45, emit="#FFD36B", emit_strength=0.35, coat=0.5),
}


def radial_glow(mat, centre_hex, rim_hex, strength):
    nt = mat.node_tree
    bsdf = next(n for n in nt.nodes if n.type == "BSDF_PRINCIPLED")
    lw = nt.nodes.new("ShaderNodeLayerWeight")
    lw.inputs["Blend"].default_value = 0.5
    ramp = nt.nodes.new("ShaderNodeValToRGB")
    el = ramp.color_ramp.elements
    el[0].position, el[0].color = 0.02, srgb(centre_hex)
    el[1].position, el[1].color = 0.75, srgb(rim_hex)
    mid = ramp.color_ramp.elements.new(0.28)
    mid.color = srgb("#FFC326")
    nt.links.new(lw.outputs["Facing"], ramp.inputs["Fac"])
    nt.links.new(ramp.outputs["Color"], bsdf.inputs["Emission Color"])
    bsdf.inputs["Emission Strength"].default_value = strength
    bsdf.inputs["Base Color"].default_value = (0.02, 0.008, 0.0, 1)
    bsdf.inputs["Specular IOR Level"].default_value = 0.1


radial_glow(M["sun_core"], "#FFFBE0", "#F07A08", 1.25)


# ------------------------------------------------------------------ mesh helpers
def link_mesh(name, verts, faces, mats, grp, smooth=True, mat_index=None, recalc=True):
    me = bpy.data.meshes.new("SMK_" + name)
    me.from_pydata([tuple(v) for v in verts], [], faces)
    me.update()
    for m in (mats if isinstance(mats, list) else [mats]):
        me.materials.append(m)
    if mat_index:
        me.polygons.foreach_set("material_index", mat_index)
    if recalc:
        bm = bmesh.new()
        bm.from_mesh(me)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        bm.to_mesh(me)
        bm.free()
    if smooth:
        me.shade_smooth()
    ob = bpy.data.objects.new("SMK_" + name, me)
    group(grp).objects.link(ob)
    return ob


def add_bevel(ob, width, segments=2, angle=35):
    mod = ob.modifiers.new("Bevel", "BEVEL")
    mod.width = width
    mod.segments = segments
    mod.limit_method = "ANGLE"
    mod.angle_limit = math.radians(angle)
    mod.harden_normals = False
    return mod


def ellipsoid(name, center, radii, mat, grp, seg=32, rings=20, rot=None):
    verts, faces = [], []
    rmat = rot.to_matrix() if rot is not None else Matrix.Identity(3)
    c = Vector(center)
    verts.append(c + rmat @ Vector((0, 0, radii[2])))
    for i in range(1, rings):
        phi = math.pi * i / rings
        for j in range(seg):
            th = TAU * j / seg
            p = Vector((radii[0] * math.sin(phi) * math.cos(th),
                        radii[1] * math.sin(phi) * math.sin(th),
                        radii[2] * math.cos(phi)))
            verts.append(c + rmat @ p)
    verts.append(c + rmat @ Vector((0, 0, -radii[2])))
    for j in range(seg):
        faces.append((0, 1 + j, 1 + (j + 1) % seg))
    for i in range(rings - 2):
        a, b = 1 + i * seg, 1 + (i + 1) * seg
        for j in range(seg):
            faces.append((a + j, b + j, b + (j + 1) % seg, a + (j + 1) % seg))
    last = len(verts) - 1
    a = 1 + (rings - 2) * seg
    for j in range(seg):
        faces.append((a + j, last, a + (j + 1) % seg))
    return link_mesh(name, verts, faces, mat, grp)


def tube(name, points, radius, mat, grp, sides=8, closed=False, caps=True):
    """Sweep a circle along points. radius may be a float or a function of 0..1."""
    pts = [Vector(p) for p in points]
    n = len(pts)
    rfn = radius if callable(radius) else (lambda t: radius)
    tangents = []
    for i in range(n):
        a = pts[(i - 1) % n] if (closed or i > 0) else pts[i]
        b = pts[(i + 1) % n] if (closed or i < n - 1) else pts[i]
        tangents.append((b - a).normalized())
    up = Vector((0, 0, 1))
    if abs(tangents[0].dot(up)) > 0.9:
        up = Vector((0, 1, 0))
    normal = (up - tangents[0] * up.dot(tangents[0])).normalized()
    verts, faces = [], []
    for i in range(n):
        t = tangents[i]
        normal = (normal - t * normal.dot(t))
        if normal.length < 1e-6:
            normal = t.orthogonal()
        normal.normalize()
        binormal = t.cross(normal)
        r = rfn(i / max(1, n - 1))
        for s in range(sides):
            a = TAU * s / sides
            verts.append(pts[i] + (normal * math.cos(a) + binormal * math.sin(a)) * r)
    rows = n if closed else n - 1
    for i in range(rows):
        a, b = i * sides, ((i + 1) % n) * sides
        for s in range(sides):
            faces.append((a + s, a + (s + 1) % sides, b + (s + 1) % sides, b + s))
    if caps and not closed:
        faces.append(tuple(range(sides))[::-1])
        faces.append(tuple(range((n - 1) * sides, n * sides)))
    return link_mesh(name, verts, faces, mat, grp)


def catmull(points, steps=8):
    pts = [Vector(p) for p in points]
    ext = [pts[0] * 2 - pts[1]] + pts + [pts[-1] * 2 - pts[-2]]
    out = []
    for i in range(1, len(ext) - 2):
        p0, p1, p2, p3 = ext[i - 1], ext[i], ext[i + 1], ext[i + 2]
        for s in range(steps):
            t = s / steps
            out.append(0.5 * ((2 * p1) + (-p0 + p2) * t + (2 * p0 - 5 * p1 + 4 * p2 - p3) * t * t
                              + (-p0 + 3 * p1 - 3 * p2 + p3) * t ** 3))
    out.append(pts[-1])
    return out


# ------------------------------------------------------------------ 2D shapes
def star_outline(points, r_out, r_in, rot=math.pi / 2):
    out = []
    for i in range(points * 2):
        a = rot + math.pi * i / points
        r = r_out if i % 2 == 0 else r_in
        out.append((r * math.cos(a), r * math.sin(a)))
    return out


def circle_outline(r, n=24, sx=1.0, sy=1.0):
    return [(r * sx * math.cos(TAU * i / n), r * sy * math.sin(TAU * i / n)) for i in range(n)]


def crescent_outline(r=1.0, offset=0.5, inner=0.86, rot=0.0, n=28):
    """Outer circle radius r minus a circle radius inner*r shifted by offset*r along +x."""
    d, r2 = offset * r, inner * r
    x = (d * d + r * r - r2 * r2) / (2 * d)
    y = math.sqrt(max(0.0, r * r - x * x))
    a_out = math.atan2(y, x)
    a_in = math.atan2(y, x - d)
    out = []
    for i in range(n + 1):
        a = a_out + (TAU - 2 * a_out) * i / n
        out.append((r * math.cos(a), r * math.sin(a)))
    for i in range(1, n):
        a = (TAU - a_in) - (TAU - 2 * a_in) * i / n
        out.append((d + r2 * math.cos(a), r2 * math.sin(a)))
    c, s = math.cos(rot), math.sin(rot)
    return [(px * c - py * s, px * s + py * c) for px, py in out]


def crescent(name, outline, mapper, thickness, mat, grp, bevel=0.0, base=0.0, taper=0.0):
    """Extrude a crescent_outline(): quads strung between the outer and inner arcs."""
    total = len(outline)
    half = total // 2                    # outline = (half+1) outer + (half-1) inner
    outer = [Vector(p) for p in outline[:half + 1]]
    inner = [outer[0]] + [Vector(p) for p in reversed(outline[half + 1:])] + [outer[-1]]
    rows = 5
    m = len(outer)
    verts, faces = [], []
    for h in (base, base + thickness):
        for r in range(rows + 1):
            for i in range(m):
                p = outer[i].lerp(inner[i], r / rows)
                swell = 1 - taper + taper * math.sin(math.pi * i / (m - 1)) * (0.45 + 0.55 * math.sin(math.pi * (0.15 + 0.7 * r / rows)))
                mid = base + thickness / 2
                verts.append(mapper(p.x, p.y, mid + (h - mid) * swell))
    layer = (rows + 1) * m
    for off in (0, layer):
        for r in range(rows):
            for i in range(m - 1):
                a = off + r * m + i
                faces.append((a, a + 1, a + m + 1, a + m))
    for r in (0, rows):
        for i in range(m - 1):
            a = r * m + i
            faces.append((a, a + 1, a + 1 + layer, a + layer))
    ob = link_mesh(name, verts, faces, mat, grp, smooth=True, recalc=False)
    bm = bmesh.new()
    bm.from_mesh(ob.data)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0015)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(ob.data)
    bm.free()
    ob.data.shade_smooth()
    if bevel:
        add_bevel(ob, bevel, 3, 40)
    return ob


def puffy_star(name, centre, points, r_out, r_in, depth, mat, grp):
    """Faceted star, thick in the middle, so it reads from every side."""
    c = Vector(centre)
    verts = [c + Vector((x, 0, y)) for x, y in star_outline(points, r_out, r_in)]
    n = len(verts)
    verts += [c + Vector((0, -depth, 0)), c + Vector((0, depth, 0))]
    faces = []
    for i in range(n):
        faces.append((i, (i + 1) % n, n))
        faces.append(((i + 1) % n, i, n + 1))
    ob = link_mesh(name, verts, faces, mat, grp, smooth=False)
    add_bevel(ob, r_out * 0.09, 2, 20)
    return ob


def prism(name, outline, mapper, thickness, mat, grp, bevel=0.0, smooth=False, base=0.0):
    """Extrude a 2D outline; mapper(x, y, h) -> 3D point, h = height along the surface normal."""
    n = len(outline)
    # subdivide long edges so shapes wrap curved surfaces
    dense = []
    for i in range(n):
        a, b = Vector(outline[i]), Vector(outline[(i + 1) % n])
        steps = max(1, int((b - a).length / 0.06))
        for s in range(steps):
            dense.append(a.lerp(b, s / steps))
    n = len(dense)
    cx = sum(p.x for p in dense) / n
    cy = sum(p.y for p in dense) / n
    verts = [mapper(p.x, p.y, base) for p in dense]
    verts += [mapper(p.x, p.y, base + thickness) for p in dense]
    faces = []
    for i in range(n):
        j = (i + 1) % n
        faces.append((i, j, n + j, n + i))
    # caps as a triangle fan with inner rings, so large shapes follow the surface
    rings = 3
    for h, offset in ((base, 0), (base + thickness, n)):
        prev = list(range(offset, offset + n))
        for k in range(1, rings):
            f = 1 - k / rings
            start = len(verts)
            verts += [mapper(cx + (p.x - cx) * f, cy + (p.y - cy) * f, h) for p in dense]
            cur = list(range(start, start + n))
            for i in range(n):
                j = (i + 1) % n
                faces.append((prev[i], prev[j], cur[j], cur[i]))
            prev = cur
        centre = len(verts)
        verts.append(mapper(cx, cy, h))
        for i in range(n):
            faces.append((prev[i], prev[(i + 1) % n], centre))
    ob = link_mesh(name, verts, faces, mat, grp, smooth=smooth)
    if bevel:
        add_bevel(ob, bevel, 2, 45)
    return ob


def flat_mapper(origin, right, up, normal):
    o, r, u, nn = Vector(origin), Vector(right).normalized(), Vector(up).normalized(), Vector(normal).normalized()
    return lambda x, y, h: o + r * x + u * y + nn * h


# ------------------------------------------------------------------ HEAD
HC = Vector((0, 0, 4.14))
HR = Vector((1.04, 0.96, 1.04))


def head_surface(x, z, h=0.0):
    """Point on the front of the head at world x, z, pushed h along the normal."""
    nx, nz = (x - HC.x) / HR.x, (z - HC.z) / HR.z
    k = max(0.0004, 1 - nx * nx - nz * nz)
    p = Vector((x, HC.y - HR.y * math.sqrt(k), z))
    nrm = Vector(((p.x - HC.x) / HR.x ** 2, (p.y - HC.y) / HR.y ** 2, (p.z - HC.z) / HR.z ** 2)).normalized()
    return p + nrm * h


def face_map(cx, cz):
    return lambda x, y, h: head_surface(cx + x, cz + y, h)


def build_head():
    seg, rings = 64, 40
    ob = ellipsoid("Head", HC, HR, [M["sun_skin"], M["moon_hood"]], "Head", seg=seg, rings=rings)
    idx = [0 if p.center.x < 0 else 1 for p in ob.data.polygons]
    ob.data.polygons.foreach_set("material_index", idx)

    # face masks: one half each side of the centre line, slightly raised
    cz, ax, az = 3.98, 0.80, 0.79
    for side, mat, tag in ((-1, M["sun_face"], "Sun"), (1, M["moon_skin"], "Moon")):
        nr, na = 22, 48
        verts, faces = [], []
        for i in range(nr + 1):
            f = i / nr
            h = 0.035 if f < 0.9 else 0.035 * math.sqrt(max(0, 1 - ((f - 0.9) / 0.1) ** 2)) - 0.004
            for j in range(na + 1):
                a = -math.pi / 2 + math.pi * j / na
                x = side * max(0.0, math.cos(a)) * ax * f
                zz = math.sin(a) * az * f
                if zz > 0:  # flatter top, under the crown
                    zz *= 0.93
                verts.append(head_surface(x, cz + zz, h))
        for i in range(nr):
            for j in range(na):
                a = i * (na + 1) + j
                b = a + na + 1
                faces.append((a, a + 1, b + 1, b))
        link_mesh("FaceMask" + tag, verts, faces, mat, "Head")

    # centre dividing line, chin to crown
    pts = [head_surface(0, 3.21 + i * (1.67 / 40), 0.036) for i in range(41)]
    tube("FaceDivider", pts, 0.009, M["gold"], "Head", sides=6)

    # ears
    for side, mat, inner in ((-1, M["sun_skin"], M["sun_face"]), (1, M["moon_hood"], M["moon_hood"])):
        ex = side * 1.03
        ellipsoid("Ear" + ("Sun" if side < 0 else "Moon"), (ex, -0.02, 4.0), (0.13, 0.17, 0.23), mat, "Head", 24, 14)
        pts = [(ex + side * 0.12, -0.02 + 0.08 * math.cos(a), 4.0 + 0.12 * math.sin(a))
               for a in [math.radians(d) for d in range(40, 321, 20)]]
        tube("EarCurl" + ("Sun" if side < 0 else "Moon"), pts, 0.022, inner, "Head", sides=6)

    # --- sun eye (open)
    ex, ez = -0.38, 4.16
    prism("EyeRim", circle_outline(1, 36, 0.226, 0.262), face_map(ex, ez), 0.016, M["line"], "Face", base=0.036)
    prism("EyeWhite", circle_outline(1, 36, 0.200, 0.236), face_map(ex, ez - 0.012), 0.014, M["eye_white"], "Face", base=0.05)
    prism("Iris", circle_outline(1, 32, 0.142, 0.172), face_map(ex + 0.022, ez - 0.022), 0.012, M["iris"], "Face", base=0.062)
    prism("Pupil", circle_outline(1, 28, 0.085, 0.108), face_map(ex + 0.028, ez - 0.02), 0.01, M["pupil"], "Face", base=0.072)
    prism("GlintBig", circle_outline(0.047, 16), face_map(ex - 0.03, ez + 0.055), 0.008, M["glint"], "Face", base=0.082, smooth=True)
    prism("GlintSmall", circle_outline(0.022, 12), face_map(ex + 0.075, ez - 0.085), 0.008, M["glint"], "Face", base=0.082, smooth=True)
    lid = [head_surface(ex + 0.235 * math.cos(a), ez + 0.272 * math.sin(a), 0.07)
           for a in [math.radians(d) for d in range(20, 166, 6)]]
    tube("UpperLid", lid, lambda t: 0.012 + 0.022 * math.sin(math.pi * t), M["line"], "Face", sides=8)

    # --- moon eye (closed, smiling) with curved lashes
    mx, mz = 0.38, 4.13
    arc = [head_surface(mx + u * 0.21, mz - 0.085 * (1 - u * u) + 0.03, 0.055)
           for u in [-1 + i / 12 for i in range(25)]]
    tube("ClosedEye", arc, lambda t: 0.012 + 0.024 * math.sin(math.pi * t), M["line"], "Face", sides=8)
    for k, (u, dx, dz) in enumerate(((0.45, 0.04, -0.075), (0.72, 0.075, -0.055), (0.97, 0.095, -0.02))):
        x0, z0 = mx + u * 0.21, mz - 0.085 * (1 - u * u) + 0.03
        pts = catmull([head_surface(x0, z0, 0.055), head_surface(x0 + dx * 0.5, z0 + dz * 0.8, 0.06),
                       head_surface(x0 + dx, z0 + dz, 0.055)], 6)
        tube(f"Lash{k}", pts, lambda t: 0.022 * (1 - t) + 0.005, M["line"], "Face", sides=6)

    # --- brows
    for side, mat, tag in ((-1, M["brow_sun"], "Sun"), (1, M["brow_moon"], "Moon")):
        pts = [head_surface(side * (0.38 + u * 0.19), 4.50 + 0.065 * (1 - u * u), 0.055)
               for u in [-1 + i / 10 for i in range(21)]]
        tube("Brow" + tag, pts, lambda t: 0.012 + 0.02 * math.sin(math.pi * t), mat, "Face", sides=8)

    # --- nose, split down the middle
    nose_c = head_surface(0, 3.905, 0.035)
    nose = ellipsoid("Nose", nose_c, (0.135, 0.12, 0.115), [M["sun_face"], M["moon_skin"]], "Face", 32, 18)
    nose.data.polygons.foreach_set("material_index", [0 if p.center.x < 0 else 1 for p in nose.data.polygons])

    # --- cheeks
    for side, mat, tag in ((-1, M["blush_sun"], "Sun"), (1, M["blush_moon"], "Moon")):
        prism("Cheek" + tag, circle_outline(1, 28, 0.135, 0.085), face_map(side * 0.55, 3.84), 0.006, mat,
              "Face", base=0.034, smooth=True)

    # --- mouth: open half on the sun side, closed smile on the moon side
    top = lambda u: 3.665 - 0.055 * (1 - u * u)  # u in -1..0, x = u * 0.37
    outline = [(u * 0.37, top(u) - 3.6) for u in [-1 + i / 14 for i in range(15)]]
    outline += [(0.0, 3.385 - 3.6)]
    outline += [(u * 0.37, 3.385 + (top(-1) - 3.385) * (abs(u) ** 2.2) - 3.6) for u in [-(i / 10) for i in range(1, 10)]]
    prism("MouthOpen", outline, face_map(0, 3.6), 0.012, M["mouth"], "Face", base=0.037)
    tongue = [(-0.12 + 0.105 * math.cos(a), 0.0 + 0.062 * math.sin(a)) for a in [TAU * i / 24 for i in range(24)]]
    prism("Tongue", tongue, face_map(-0.01, 3.458), 0.012, M["tongue"], "Face", base=0.048, smooth=True)
    teeth = [(u * 0.27 - 0.01, top(u * 0.73) - 3.6 - 0.006) for u in [-1 + i / 10 for i in range(11)]]
    teeth += [(x, y - 0.045) for x, y in reversed(teeth)]
    prism("Teeth", teeth, face_map(0, 3.6), 0.012, M["teeth"], "Face", base=0.048)
    lip = [head_surface(x, 3.6 + y, 0.055) for x, y in outline] + []
    tube("MouthRim", lip, 0.016, M["line"], "Face", sides=6, closed=True)
    smile = catmull([head_surface(0.0, top(0), 0.055), head_surface(0.15, 3.615, 0.055),
                     head_surface(0.29, 3.66, 0.055), head_surface(0.37, 3.735, 0.055)], 10)
    tube("MouthSmile", smile, lambda t: 0.024 * (1 - t) + 0.012, M["line"], "Face", sides=8)


# ------------------------------------------------------------------ ROBE
# profile: (z, half-width x, half-depth y)
ROBE = [(0.30, 1.30, 1.10), (0.55, 1.23, 1.04), (1.10, 1.05, 0.90), (1.70, 0.89, 0.77),
        (2.30, 0.76, 0.66), (2.80, 0.70, 0.61), (3.10, 0.57, 0.52), (3.30, 0.42, 0.40)]


def profile(table, z):
    z = min(max(z, table[0][0]), table[-1][0])
    for i in range(len(table) - 1):
        a, b = table[i], table[i + 1]
        if a[0] <= z <= b[0]:
            p0 = table[max(0, i - 1)]
            p3 = table[min(len(table) - 1, i + 2)]
            t = (z - a[0]) / (b[0] - a[0])
            res = []
            for k in (1, 2):
                m1 = (b[k] - p0[k]) / (b[0] - p0[0]) * (b[0] - a[0])
                m2 = (p3[k] - a[k]) / (p3[0] - a[0]) * (b[0] - a[0])
                t2, t3 = t * t, t * t * t
                res.append((2 * t3 - 3 * t2 + 1) * a[k] + (t3 - 2 * t2 + t) * m1
                           + (-2 * t3 + 3 * t2) * b[k] + (t3 - t2) * m2)
            return res[0], res[1]
    return table[-1][1], table[-1][2]


def around(table, th, z, h=0.0):
    """th = 0 at the front (-Y), positive toward +X (moon side)."""
    rx, ry = profile(table, z)
    p = Vector((rx * math.sin(th), -ry * math.cos(th), z))
    rx2, ry2 = profile(table, z + 0.02)
    rx1, ry1 = profile(table, z - 0.02)
    dz = Vector(((rx2 - rx1) * math.sin(th), -(ry2 - ry1) * math.cos(th), min(z + 0.02, table[-1][0]) - max(z - 0.02, table[0][0])))
    dth = Vector((rx * math.cos(th), ry * math.sin(th), 0))
    nrm = dth.cross(dz).normalized()
    return p + nrm * h


def panel_angle(z):
    """Half-angle of the cream front panel: wide at the hem, narrow at the chest."""
    t = min(max((z - 0.3) / 2.8, 0), 1)
    return math.radians(17.0 - 7.0 * t)


def robe_map(th0, z0, table=ROBE, lift=0.0):
    """2D shape coords (studs) -> robe surface around angle th0, height z0."""
    def fn(x, y, h):
        z = z0 + y
        rx, ry = profile(table, z)
        r = math.hypot(rx * math.cos(th0), ry * math.sin(th0))
        return around(table, th0 + x / r, z, h + lift)
    return fn


def build_robe():
    nz = 56
    zs = [0.30 + (3.30 - 0.30) * i / nz for i in range(nz + 1)]
    mats = [M["cream_fabric"], M["sun_fabric"], M["moon_fabric"]]
    n_front, n_side = 10, 40
    verts, faces, midx = [], [], []
    for z in zs:
        phi = panel_angle(z)
        ring = [-phi + 2 * phi * j / n_front for j in range(n_front)]
        ring += [phi + (math.pi - phi) * j / n_side for j in range(n_side)]
        ring += [math.pi + (math.pi - phi) * j / n_side for j in range(n_side)]
        verts += [around(ROBE, th, z) for th in ring]
    n = n_front + 2 * n_side
    for i in range(nz):
        for j in range(n):
            a, b = i * n + j, i * n + (j + 1) % n
            faces.append((a, b, b + n, a + n))
            midx.append(0 if j < n_front else (2 if j < n_front + n_side else 1))
    ob = link_mesh("Robe", verts, faces, mats, "Robe", mat_index=midx, recalc=False)
    sol = ob.modifiers.new("Thickness", "SOLIDIFY")
    sol.thickness = 0.055
    sol.offset = -1.0
    sol.use_even_offset = True

    def band(name, th_a, th_b, z_a, z_b, h, mat, nth=60, nzz=3):
        vs, fs = [], []
        for i in range(nzz + 1):
            z = z_a + (z_b - z_a) * i / nzz
            for j in range(nth + 1):
                edge = h if 0 < i < nzz else h * 0.45
                vs.append(around(ROBE, th_a + (th_b - th_a) * j / nth, z, edge))
        for i in range(nzz):
            for j in range(nth):
                a = i * (nth + 1) + j
                fs.append((a, a + 1, a + nth + 2, a + nth + 1))
        o = link_mesh(name, vs, fs, mat, "RobeTrim", recalc=False)
        s = o.modifiers.new("Thickness", "SOLIDIFY")
        s.thickness = h + 0.012
        s.offset = -1.0
        return o

    # hem: broad raised gold border, split sun/moon, with beading above
    for side, tag in ((-1, "Sun"), (1, "Moon")):
        band("Hem" + tag, side * panel_angle(0.4), side * math.pi, 0.30, 0.46, 0.035, M["gold_soft"]) if side > 0 else \
            band("Hem" + tag, -math.pi, -panel_angle(0.4), 0.30, 0.46, 0.035, M["gold_soft"])
        for zz, r in ((0.295, 0.035), (0.475, 0.022)):
            pts = [around(ROBE, side * (panel_angle(0.4) + (math.pi - panel_angle(0.4)) * j / 90), zz, 0.028)
                   for j in range(91)]
            tube(f"HemBead{tag}{int(zz * 100)}", pts, r, M["gold"], "RobeTrim", sides=8)
    band("HemPanel", -panel_angle(0.4), panel_angle(0.4), 0.30, 0.42, 0.028, M["gold_soft"], nth=16)

    # embroidered scrollwork: running wave with curls
    for side, tag in ((-1, "Sun"), (1, "Moon")):
        start, end = panel_angle(0.6) + 0.10, math.pi - 0.08
        waves = 9
        pts = []
        for j in range(271):
            t = j / 270
            th = side * (start + (end - start) * t)
            pts.append(around(ROBE, th, 0.625 + 0.055 * math.sin(t * waves * TAU), 0.018))
        tube("Scroll" + tag, pts, 0.017, M["gold"], "Ornaments", sides=6)
        for k in range(waves):
            for phase, up in ((0.25, -1), (0.75, 1)):
                t = (k + phase) / waves
                th = side * (start + (end - start) * t)
                curl = []
                for i in range(22):
                    a = i / 21 * TAU * 1.15
                    r = 0.052 * (1 - 0.7 * i / 21)
                    curl.append(robe_map(th, 0.625 + up * 0.04)(r * math.sin(a), up * r * math.cos(a), 0.018))
                tube(f"Curl{tag}{k}_{int(phase * 100)}", curl, 0.012, M["gold"], "Ornaments", sides=5)

    # front panel borders (thick + thin inner line) and centre stitching
    zz = [0.32 + 2.78 * i / 60 for i in range(61)]
    for side, tag in ((-1, "Sun"), (1, "Moon")):
        tube("FrontTrim" + tag, [around(ROBE, side * panel_angle(z), z, 0.02) for z in zz], 0.047,
             M["gold_soft"], "RobeTrim", sides=8)
        tube("FrontTrimIn" + tag, [around(ROBE, side * (panel_angle(z) - 0.075), z, 0.008) for z in zz], 0.014,
             M["gold"], "RobeTrim", sides=6)
        tube("FrontTrimOut" + tag, [around(ROBE, side * (panel_angle(z) + 0.095), z, 0.008) for z in zz], 0.014,
             M["gold"], "RobeTrim", sides=6)
    tube("CentreSeam", [around(ROBE, 0, z, 0.004) for z in zz], 0.011, M["gold_soft"], "RobeTrim", sides=6)
    tube("BackSeam", [around(ROBE, math.pi, z, 0.012) for z in zz], 0.036, M["gold_soft"], "RobeTrim", sides=8)
    for side, tag in ((-1, "Sun"), (1, "Moon")):
        tube("SideSeam" + tag, [around(ROBE, side * math.radians(96), z, 0.004) for z in zz[5:]], 0.012,
             M["gold_soft"], "RobeTrim", sides=6)

    # ---- raised emblems
    def sun_emblem(name, th, z, size):
        mp = robe_map(th, z)
        prism(name + "Disc", circle_outline(size * 0.46, 28), mp, 0.028, M["gold_orn"], "Ornaments", bevel=0.008)
        ring = [mp(size * 0.60 * math.cos(TAU * i / 40), size * 0.60 * math.sin(TAU * i / 40), 0.012) for i in range(40)]
        tube(name + "Ring", ring, size * 0.045, M["gold"], "Ornaments", sides=6, closed=True)
        for i in range(10):
            a = TAU * i / 10 + math.pi / 2
            ca, sa = math.cos(a), math.sin(a)
            tri = [(0.70, -0.14), (1.15, 0.0), (0.70, 0.14)]
            outline = [((x * ca - y * sa) * size, (x * sa + y * ca) * size) for x, y in tri]
            prism(f"{name}Ray{i}", outline, mp, 0.024, M["gold_orn"], "Ornaments", bevel=0.006)

    def moon_emblem(name, th, z, size, rot):
        crescent(name, crescent_outline(size, 0.52, 0.82, rot), robe_map(th, z), 0.032, M["ivory_orn"],
                 "Ornaments", bevel=0.01)

    def star(name, th, z, size, mat):
        prism(name, star_outline(4, size, size * 0.34), robe_map(th, z), 0.022, mat, "Ornaments", bevel=0.005)

    d = math.radians
    # sun side (-th): front-side, side, back
    for i, (th, z, s) in enumerate(((-45, 1.25, 0.25), (-52, 2.15, 0.13), (-100, 1.40, 0.22), (-92, 2.35, 0.14),
                                    (-143, 1.15, 0.27), (-150, 2.10, 0.17), (-68, 0.93, 0.11))):
        sun_emblem(f"SunEmblem{i}", d(th), z, s)
    for i, (th, z, s) in enumerate(((-30, 1.95, 0.075), (-70, 1.72, 0.065), (-35, 0.88, 0.055), (-122, 1.85, 0.075),
                                    (-165, 1.65, 0.06), (-118, 0.93, 0.065), (-72, 2.55, 0.05), (-130, 2.55, 0.055))):
        star(f"SunStar{i}", d(th), z, s, M["gold_orn"])
    for i, (th, z, s, rot) in enumerate(((40, 1.05, 0.20, 0.45), (55, 2.00, 0.15, 0.6), (98, 1.35, 0.19, 0.5),
                                         (142, 1.95, 0.17, 0.4), (150, 1.00, 0.22, 0.55), (33, 2.45, 0.09, 0.5),
                                         (108, 2.40, 0.10, 0.45))):
        moon_emblem(f"MoonEmblem{i}", d(th), z, s, math.pi + rot)
    for i, (th, z, s) in enumerate(((32, 1.55, 0.085), (68, 1.45, 0.06), (75, 0.95, 0.09), (45, 2.70, 0.05),
                                    (80, 2.15, 0.075), (120, 1.85, 0.06), (125, 0.95, 0.08), (165, 1.50, 0.085),
                                    (112, 0.90, 0.045), (160, 2.45, 0.065), (62, 2.35, 0.045), (28, 0.90, 0.055),
                                    (88, 1.85, 0.045), (132, 1.45, 0.05))):
        star(f"MoonStar{i}", d(th), z, s, M["ivory_orn"])
    for i in range(16):  # tiny dots
        th = d(random.uniform(28, 170))
        z = random.uniform(0.85, 2.6)
        prism(f"MoonDot{i}", circle_outline(0.017, 10), robe_map(th, z), 0.014, M["ivory_orn"], "Ornaments")


# ------------------------------------------------------------------ CAPE, COLLAR
CAPE = [(2.60, 1.04, 0.88), (2.78, 0.95, 0.80), (2.98, 0.78, 0.68), (3.14, 0.60, 0.54), (3.30, 0.46, 0.43)]


def build_cape():
    d = math.radians
    n = 72

    def bottom(th):
        # dips to a point over each shoulder and at the back
        a = abs(th)
        z = 2.78
        z -= 0.17 * math.exp(-((a - d(92)) / 0.38) ** 2)
        z -= 0.12 * math.exp(-((a - math.pi) / 0.40) ** 2)
        return z

    def gap(z):  # V opening at the front
        return d(9) + d(17) * max(0.0, (3.25 - z) / 0.6)

    for side, mat, tag in ((-1, M["sun_fabric"], "Sun"), (1, M["moon_fabric"], "Moon")):
        rows = 14
        verts, faces = [], []
        edges = {"low": [], "front": [], "back": []}
        for i in range(rows + 1):
            f = i / rows
            for j in range(n + 1):
                u = j / n
                th0 = gap(2.75)
                th = th0 + (math.pi - th0) * u
                zb = bottom(th)
                z = zb + (3.30 - zb) * f
                th_row = gap(z) + (math.pi - gap(z)) * u
                p = around(CAPE, side * th_row, z, 0.0)
                verts.append(p)
                out = around(CAPE, side * th_row, z, 0.022)
                if i == 0:
                    edges["low"].append(out)
                if j == 0:
                    edges["front"].append(out)
                if j == n:
                    edges["back"].append(out)
        for i in range(rows):
            for j in range(n):
                a = i * (n + 1) + j
                face = (a, a + 1, a + n + 2, a + n + 1)
                faces.append(face if side > 0 else face[::-1])
        ob = link_mesh("Cape" + tag, verts, faces, mat, "Cape", recalc=False)
        sol = ob.modifiers.new("Thickness", "SOLIDIFY")
        sol.thickness = 0.07
        sol.offset = 0.0
        tube("CapeHem" + tag, edges["low"], 0.055, M["gold_soft"], "CapeTrim", sides=10)
        tube("CapeFrontEdge" + tag, edges["front"], 0.048, M["gold_soft"], "CapeTrim", sides=10)
        tube("CapeBackEdge" + tag, edges["back"], 0.022, M["gold"], "CapeTrim", sides=8)
        inner = []
        for j in range(n + 1):
            u = j / n
            th0 = gap(2.75)
            th = th0 + (math.pi - th0) * u
            z = bottom(th) + 0.12
            inner.append(around(CAPE, side * (gap(z) + (math.pi - gap(z)) * u), z, 0.045))
        tube("CapeInnerLine" + tag, inner[3:-2], 0.014, M["gold"], "CapeTrim", sides=6)
        for k, th in enumerate((48, 92, 135)):
            z = bottom(d(th)) + 0.25
            mp = robe_map(side * d(th), z, CAPE, 0.036)
            if side < 0:
                prism(f"CapeSunStar{k}", star_outline(8, 0.085, 0.04), mp, 0.022, M["gold_orn"], "Ornaments", bevel=0.005)
            else:
                prism(f"CapeMoonStar{k}", star_outline(4, 0.085, 0.03), mp, 0.022, M["ivory_orn"], "Ornaments", bevel=0.005)

        # layered collar: folded flap standing just above the cape
        COLL = [(3.02, 0.70, 0.66), (3.16, 0.62, 0.59), (3.34, 0.50, 0.48)]
        rows, m = 6, 40
        verts, faces, low = [], [], []
        for i in range(rows + 1):
            f = i / rows
            for j in range(m + 1):
                u = j / m
                th = d(12) + (math.pi - d(12)) * u
                zb = 3.20 - 0.16 * math.exp(-((th - d(22)) / 0.33) ** 2)
                z = zb + (3.34 - zb) * f
                p = around(COLL, side * th, z, 0.02)
                verts.append(p)
                if i == 0:
                    low.append(around(COLL, side * th, z, 0.05))
        for i in range(rows):
            for j in range(m):
                a = i * (m + 1) + j
                face = (a, a + 1, a + m + 2, a + m + 1)
                faces.append(face if side > 0 else face[::-1])
        ob = link_mesh("Collar" + tag, verts, faces, mat, "Cape", recalc=False)
        sol = ob.modifiers.new("Thickness", "SOLIDIFY")
        sol.thickness = 0.05
        sol.offset = 0.0
        tube("CollarEdge" + tag, low, 0.032, M["gold"], "CapeTrim", sides=8)

    # collar clasp
    mp = flat_mapper(around(CAPE, 0, 3.10, 0.09), (1, 0, 0), (0, 0, 1), (0, -1, 0.3))
    prism("Clasp", star_outline(8, 0.13, 0.085), mp, 0.05, M["gold"], "CapeTrim", bevel=0.01)
    ellipsoid("ClaspGem", mp(0, 0, 0.06), (0.06, 0.035, 0.06), M["gold_orn"], "CapeTrim", 20, 12)


# ------------------------------------------------------------------ ARMS, HANDS
def voxel_merge(objs, name, grp, mat, voxel=0.018, smooth_iter=6):
    bm = bmesh.new()
    for o in objs:
        bm.from_mesh(o.data)
    me = bpy.data.meshes.new("SMK_" + name)
    bm.to_mesh(me)
    bm.free()
    for o in objs:
        data = o.data
        bpy.data.objects.remove(o, do_unlink=True)
        bpy.data.meshes.remove(data)
    me.materials.append(mat)
    ob = bpy.data.objects.new("SMK_" + name, me)
    group(grp).objects.link(ob)
    rem = ob.modifiers.new("Remesh", "REMESH")
    rem.mode = "VOXEL"
    rem.voxel_size = voxel
    rem.use_smooth_shade = True
    sm = ob.modifiers.new("Smooth", "SMOOTH")
    sm.iterations = smooth_iter
    sm.factor = 0.6
    dg = bpy.context.evaluated_depsgraph_get()
    baked = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
    ob.modifiers.clear()
    old = ob.data
    ob.data = baked
    bpy.data.meshes.remove(old)
    baked.name = "SMK_" + name
    baked.shade_smooth()
    return ob


def capsule_chain(name, pts, radii):
    """Temporary overlapping spheres along a path, for voxel merging."""
    out = []
    path = catmull(pts, 10)
    for i, p in enumerate(path):
        t = i / (len(path) - 1) * (len(radii) - 1)
        k = min(int(t), len(radii) - 2)
        r = radii[k] + (radii[k + 1] - radii[k]) * (t - k)
        out.append(ellipsoid(f"tmp{name}{i}", p, (r, r, r), M["gold"], "Tmp", 12, 8))
    return out


WRIST = {-1: Vector((-1.50, -0.50, 2.66)), 1: Vector((1.52, -0.52, 2.66))}


def build_arm(side):
    tag = "Sun" if side < 0 else "Moon"
    fabric = M["sun_fabric"] if side < 0 else M["moon_fabric"]
    skin = M["sun_face"] if side < 0 else M["moon_skin"]
    path = catmull([(side * 0.50, 0.02, 2.90), (side * 0.90, -0.02, 2.56), (side * 1.19, -0.17, 2.45),
                    (side * 1.43, -0.42, 2.62)], 14)
    n = len(path)
    tube("Sleeve" + tag, path, lambda t: 0.25 + 0.03 * t + 0.09 * max(0, (t - 0.65) / 0.35) ** 2, fabric,
         "Arms", sides=28)
    end, direction = path[-1], (path[-1] - path[-4]).normalized()
    u = direction.orthogonal().normalized()
    v = direction.cross(u)

    def ring(offset, r, tr, mat, name, grp="Arms"):
        c = end + direction * offset
        pts = [c + (u * math.cos(TAU * i / 40) + v * math.sin(TAU * i / 40)) * r for i in range(40)]
        tube(name, pts, tr, mat, grp, sides=8, closed=True)

    ring(0.0, 0.365, 0.05, M["gold_soft"], f"CuffRim{tag}")
    ring(-0.10, 0.338, 0.03, M["gold"], f"CuffBand{tag}")
    ring(-0.24, 0.300, 0.016, M["gold"], f"CuffLine{tag}")
    ring(0.035, 0.285, 0.035, M["cream_fabric"], f"CuffLining{tag}")
    for i in range(14):  # stitched dots between the cuff bands
        a = TAU * i / 14
        p = end + direction * -0.17 + (u * math.cos(a) + v * math.sin(a)) * 0.318
        ellipsoid(f"CuffDot{tag}{i}", p, (0.024, 0.024, 0.024), M["gold"], "Ornaments", 10, 6)

    # hand: palm up, fingers curling, thumb to the inside
    w = WRIST[side]
    f = Vector((side * 0.45, -0.89, 0.05)).normalized()      # finger direction
    r = f.cross(Vector((0, 0, 1))).normalized()              # across the palm
    if r.x * side > 0:
        r = -r                                               # r points toward the body (thumb side)
    up = Vector((0, 0, 1))
    pc = w + f * 0.22 + up * 0.02
    parts = capsule_chain("Wrist", [end - direction * 0.05, w.lerp(end, 0.5), w + f * 0.05], [0.17, 0.15, 0.15])
    for a, b, rr in ((-0.10, -0.02, 0.135), (0.0, 0.0, 0.15), (0.10, 0.02, 0.135)):
        parts.append(ellipsoid("tmpPalm", pc + r * a + f * b, (rr, rr, rr * 0.72), skin, "Tmp", 16, 10))
    for i, (off, length, rad) in enumerate(((-0.165, 0.23, 0.064), (-0.055, 0.29, 0.070),
                                            (0.058, 0.30, 0.070), (0.168, 0.26, 0.066))):
        base = pc + r * off + f * 0.10
        spread = r * off * 0.35
        parts += capsule_chain(f"F{i}", [base, base + f * length * 0.62 + spread + up * 0.015,
                                         base + f * length * 0.95 + spread * 1.4 + up * 0.14],
                               [rad * 1.08, rad, rad * 0.92])
    parts += capsule_chain("Th", [pc + r * 0.12 - f * 0.05, pc + r * 0.28 + f * 0.05 + up * 0.05,
                                  pc + r * 0.31 + f * 0.14 + up * 0.17], [0.092, 0.075, 0.068])
    voxel_merge(parts, "Hand" + tag, "Hands", skin, voxel=0.016, smooth_iter=4)
    return pc


def build_sun_orb(palm):
    c = palm + Vector((-0.04, -0.03, 0.64))
    ellipsoid("SunCore", c, (0.245, 0.245, 0.245), M["sun_core"], "SunOrb", 40, 24)
    ring = [c + Vector((0.262 * math.cos(TAU * i / 48), 0, 0.262 * math.sin(TAU * i / 48))) for i in range(48)]
    tube("SunRimRing", ring, 0.026, M["sun_ray"], "SunOrb", sides=8, closed=True)

    def ray(name, a, inner, outer, half, thick):
        d = Vector((math.cos(a), 0, math.sin(a)))
        s = Vector((-math.sin(a), 0, math.cos(a)))
        y = Vector((0, 1, 0))
        base = c + d * inner
        verts = [base + s * half, base + y * thick, base - s * half, base - y * thick, c + d * outer]
        faces = [(0, 1, 4), (1, 2, 4), (2, 3, 4), (3, 0, 4), (3, 2, 1, 0)]
        ob = link_mesh(name, verts, faces, M["sun_ray"], "SunOrb", smooth=False)
        add_bevel(ob, 0.012, 2, 20)

    for i in range(8):
        a = TAU * i / 8 + math.pi / 2
        ray(f"SunRayBig{i}", a, 0.255, 0.55, 0.105, 0.075)
        ray(f"SunRaySmall{i}", a + TAU / 16, 0.255, 0.42, 0.062, 0.05)
    for i, (dy, dz) in enumerate(((-1, 1), (1, 1), (1, 0), (1, -1))):
        d = Vector((0, dy, dz)).normalized()
        s = Vector((1, 0, 0))
        q = d.cross(s)
        base = c + d * 0.22
        verts = [base + s * 0.08, base + q * 0.06, base - s * 0.08, base - q * 0.06, c + d * 0.43]
        ob = link_mesh(f"SunRayDepth{i}", verts, [(0, 1, 4), (1, 2, 4), (2, 3, 4), (3, 0, 4), (3, 2, 1, 0)],
                       M["sun_ray"], "SunOrb", smooth=False)
        add_bevel(ob, 0.01, 2, 20)
    light = bpy.data.lights.new("SMK_SunLight", "POINT")
    light.color = (1.0, 0.62, 0.18)
    light.energy = 14
    light.shadow_soft_size = 0.3
    lo = bpy.data.objects.new("SMK_SunLight", light)
    lo.location = c + Vector((0, -0.42, 0))
    group("SunOrb").objects.link(lo)


def build_moon_orb(palm):
    c = palm + Vector((0.02, -0.02, 0.45))
    outline = crescent_outline(0.37, 0.50, 0.84, math.radians(118), n=48)
    crescent("MoonCrescent", outline, flat_mapper(c, (0.84, 0.54, 0), (0, 0, 1), (0.54, -0.84, 0)), 0.30, M["moon_glow"],
             "MoonOrb", bevel=0.03, base=-0.15, taper=0.75)


# ------------------------------------------------------------------ CROWN
# (z, rx, ry) of the band wall
CROWN = [(4.76, 0.875, 0.815), (4.94, 0.860, 0.800), (5.12, 0.885, 0.825), (5.30, 0.935, 0.875)]


def crown_z(th, z):
    """The band dips a little at the sides and back, and rises at the front."""
    return z + 0.05 * math.cos(th) + 0.02


def crown_point(th, z, h=0.0):
    p = around(CROWN, th, z, h)
    p.z = crown_z(th, p.z)
    return p


def build_crown():
    d = math.radians
    n, rows = 64, 8
    for side, mat, tag in ((-1, M["gold_soft"], "Sun"), (1, M["moon_fabric"], "Moon")):
        verts, faces = [], []
        for i in range(rows + 1):
            z = 4.80 + (5.26 - 4.80) * i / rows
            verts += [crown_point(side * math.pi * j / n, z) for j in range(n + 1)]
        for i in range(rows):
            for j in range(n):
                a = i * (n + 1) + j
                face = (a, a + 1, a + n + 2, a + n + 1)
                faces.append(face if side > 0 else face[::-1])
        ob = link_mesh("CrownBand" + tag, verts, faces, mat, "Crown", recalc=False)
        sol = ob.modifiers.new("Thickness", "SOLIDIFY")
        sol.thickness = 0.085
        sol.offset = 0.0
        arc = [side * math.pi * j / 72 for j in range(73)]
        tube("CrownRimLow" + tag, [crown_point(t, 4.805, 0.03) for t in arc], 0.068, M["gold"], "CrownTrim", sides=12)
        tube("CrownRimTop" + tag, [crown_point(t, 5.255, 0.03) for t in arc], 0.047, M["gold"], "CrownTrim", sides=10)
        tube("CrownInnerLine" + tag, [crown_point(t, 4.915, 0.055) for t in arc], 0.014, M["gold"], "CrownTrim", sides=6)
        # ornamental curls on the band
        for k, th in enumerate((24, 66, 114, 156)):
            for mirror in (-1, 1):
                curl = []
                for i in range(30):
                    t = i / 29
                    a = t * TAU * 1.2
                    r = 0.085 * (1 - 0.72 * t)
                    x = mirror * (0.20 - 0.115 - r * math.cos(a))
                    y = -0.02 + r * math.sin(a)
                    curl.append(crown_point(side * d(th) + x / 0.86, 5.085 + y, 0.062))
                tube(f"CrownCurl{tag}{k}_{mirror + 1}", curl, 0.015, M["gold"], "CrownTrim", sides=6)
            p = crown_point(side * d(th + 21), 5.07, 0.06)
            ellipsoid(f"CrownStud{tag}{k}", p, (0.042, 0.042, 0.052), M["gold_orn"], "CrownTrim", 14, 10)

    # spikes: thick faceted points, tall at the front
    def spike(name, th, height, half, thick, mat, lean=0.14):
        zb = 5.245
        tip = crown_point(th, zb, 0.0)
        out = (crown_point(th, zb, 0.3) - crown_point(th, zb, 0.0))
        out.z = 0
        out.normalize()
        tip = tip + Vector((0, 0, height)) + out * (lean * height)
        base = [crown_point(th - half, zb, 0.035), crown_point(th, zb, thick), crown_point(th + half, zb, 0.035),
                crown_point(th + half, zb, -0.04), crown_point(th, zb, -thick), crown_point(th - half, zb, -0.04)]
        mid = [b.lerp(tip, 0.45) for b in base]
        mid = [m_ + (m_ - (base[1] + base[4]) / 2 - (tip - (base[1] + base[4]) / 2) * 0.45) * 0.10 for m_ in mid]
        verts = base + mid + [tip]
        faces = [tuple(range(6))[::-1]]
        for i in range(6):
            j = (i + 1) % 6
            faces.append((i, j, 6 + j, 6 + i))
            faces.append((6 + i, 6 + j, 12))
        ob = link_mesh(name, verts, faces, mat, "Crown", smooth=False)
        add_bevel(ob, 0.016, 2, 20)
        ellipsoid(name + "Ball", tip + Vector((0, 0, 0.012)), (0.036, 0.036, 0.036), M["gold"], "Crown", 12, 8)

    spike("SpikeFront", 0.0, 0.80, 0.27, 0.075, M["gold_soft"], 0.05)
    for side, tag in ((-1, "Sun"), (1, "Moon")):
        for k, (th, h, hw) in enumerate(((38, 0.56, 0.23), (80, 0.66, 0.25), (126, 0.52, 0.23))):
            spike(f"Spike{tag}{k}", side * d(th), h, d(hw * 57.3) , 0.062, M["gold_soft"], 0.30)
    spike("SpikeBack", math.pi, 0.62, 0.25, 0.062, M["gold_soft"], 0.30)

    # cap inside the crown, split
    cap = ellipsoid("CrownCap", (0, 0, 5.08), (0.80, 0.74, 0.34), [M["sun_fabric"], M["moon_fabric"]], "Crown", 48, 20)
    cap.data.polygons.foreach_set("material_index", [0 if p.center.x < 0 else 1 for p in cap.data.polygons])
    tube("CapSeam", [(0, 0.74 * math.sin(a), 5.08 + 0.34 * math.cos(a)) for a in
                     [d(x) for x in range(-90, 91, 6)]], 0.025, M["gold"], "CrownTrim", sides=8)

    for k, th in enumerate((45, 135, 225, 315)):
        pts = []
        for i in range(17):
            a = d(88) * i / 16
            pts.append((0.80 * math.sin(a) * math.sin(d(th)), -0.74 * math.sin(a) * math.cos(d(th)),
                        5.08 + 0.34 * math.cos(a) + 0.004))
        tube(f"CapRib{k}", pts, 0.016, M["gold"], "CrownTrim", sides=6)
    ellipsoid("CapFinialBase", (0, 0, 5.43), (0.11, 0.11, 0.05), M["gold"], "CrownTrim", 20, 10)
    ellipsoid("CapFinial", (0, 0, 5.52), (0.065, 0.065, 0.085), M["gold_orn"], "CrownTrim", 16, 12)

    # big ivory crescent on the moon side
    pos = crown_point(d(36), 5.26, 0.17)
    nrm = Vector((math.sin(d(30)), -math.cos(d(30)), 0.12))
    right = Vector((math.cos(d(30)), math.sin(d(30)), 0))
    outline = crescent_outline(0.37, 0.48, 0.82, math.radians(-38), n=44)
    crescent("CrownCrescent", outline, flat_mapper(pos, right, Vector((0, 0, 1)), nrm), 0.18,
             M["ivory_orn"], "CrownMoon", bevel=0.03, base=-0.09, taper=0.6)

    # little floating stars
    for i, (p, s) in enumerate((((0.93, -0.42, 5.93), 0.135), ((0.55, -0.62, 6.00), 0.085),
                                ((1.14, -0.30, 5.50), 0.095), ((-0.62, -0.50, 5.98), 0.065))):
        puffy_star(f"FloatStar{i}", p, 5, s * 1.08, s * 0.50, s * 0.42, M["ivory_orn" if i != 3 else "gold_orn"],
                   "Stars")


# ------------------------------------------------------------------ FEET, BODY
def build_feet():
    for side, mat, sole, tag in ((-1, M["gold_soft"], M["sun_fabric"], "Sun"), (1, M["moon_hood"], M["gold_soft"], "Moon")):
        cx, cy = side * 0.47, -0.93
        rot = Matrix.Rotation(side * math.radians(12), 3, "Z").to_euler()
        ob = ellipsoid("Foot" + tag, (cx, cy, 0.215), (0.32, 0.45, 0.235), mat, "Feet", 40, 24, rot=rot)
        for v in ob.data.vertices:  # flat underside
            if v.co.z < 0.055:
                v.co.z = 0.055 + (v.co.z - 0.055) * 0.15
        rm = rot.to_matrix()
        loop = [Vector((cx, cy, 0)) + rm @ Vector((0.305 * math.cos(TAU * i / 48), 0.43 * math.sin(TAU * i / 48), 0))
                + Vector((0, 0, 0.065)) for i in range(48)]
        tube("Sole" + tag, loop, 0.048, sole, "Feet", sides=10, closed=True)
        stitch = [Vector((cx, cy, 0)) + rm @ Vector((0.20 * math.cos(a), -0.14 + 0.16 * math.sin(a), 0))
                  for a in [math.radians(x) for x in range(200, 341, 10)]]
        for p in stitch:
            nz = math.sqrt(max(0.01, 1 - ((rm.inverted() @ (p - Vector((cx, cy, 0)))).x / 0.32) ** 2
                               - ((rm.inverted() @ (p - Vector((cx, cy, 0)))).y / 0.45) ** 2))
            p.z = 0.215 + 0.235 * nz - 0.004
        tube("ToeStitch" + tag, stitch, 0.013, M["gold"], "Feet", sides=6)


def build_body():
    """Simple hidden body under the robe (for rigging reference)."""
    ellipsoid("HiddenTorso", (0, 0.02, 2.35), (0.50, 0.42, 0.85), M["moon_skin"], "HiddenBody", 24, 16)
    for side, tag in ((-1, "Sun"), (1, "Moon")):
        tube("HiddenLeg" + tag, catmull([(side * 0.30, 0, 1.75), (side * 0.38, -0.20, 0.95),
                                         (side * 0.47, -0.82, 0.26)], 10), 0.19, M["moon_skin"], "HiddenBody", sides=16)
    tube("HiddenNeck", [(0, 0, 3.0), (0, 0, 3.35)], 0.27, M["moon_skin"], "HiddenBody", sides=20)


build_head()
build_robe()
build_cape()
for s in (-1, 1):
    palm = build_arm(s)
    (build_sun_orb if s < 0 else build_moon_orb)(palm)
build_crown()
build_feet()
build_body()

tmp = bpy.data.collections.get("SMK_Tmp")
if tmp:
    bpy.data.collections.remove(tmp)

# the hidden body sits inside the robe: keep it out of renders
for ob in GROUPS["HiddenBody"].objects:
    ob.hide_render = True
    ob.hide_set(True)

bpy.context.view_layer.update()
dg = bpy.context.evaluated_depsgraph_get()
tris, lo, hi = 0, Vector((1e9,) * 3), Vector((-1e9,) * 3)
for ob in ROOT.all_objects:
    if ob.type != "MESH" or ob.hide_render:
        continue
    ev = ob.evaluated_get(dg)
    me = ev.to_mesh()
    me.calc_loop_triangles()
    tris += len(me.loop_triangles)
    for v in me.vertices:
        p = ev.matrix_world @ v.co
        for k in range(3):
            lo[k] = min(lo[k], p[k])
            hi[k] = max(hi[k], p[k])
    ev.to_mesh_clear()
result = {"objects": len(ROOT.all_objects), "tris": tris, "min": [round(v, 2) for v in lo],
          "max": [round(v, 2) for v in hi]}
