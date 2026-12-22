"""Builds FOOD_ITEM_TACO_V02: meshes, shared UV atlas, baked textures, .blend, FBX files, registry.
Run: blender -b -P build_taco.py        1 Blender unit = 1 Roblox stud. X length, Y thickness, Z up."""
import bpy, bmesh, math, random, json, os
from mathutils import Vector, Matrix
from mathutils.bvhtree import BVHTree

OUT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
random.seed(7)
A, T, Z0 = 0.69, 0.085, 0.0           # shell half length, wall thickness, base height
V = Vector

def H(x):  return 0.14 + 0.64 * math.sqrt(max(0.0, 1 - (x / A) ** 2))       # dome height
def barrel(x): return 1 - 0.22 * (x / A) ** 2
def W(x, z):                                                                # outer half depth
    if z <= 0.035: f = 0.22 + z / 0.035 * 0.04
    elif z <= 0.13: f = 0.26 + (z - 0.035) / 0.095 * 0.028
    else: f = 0.288 + 0.102 * min(1.0, (z - 0.13) / 0.65) ** 0.8
    return f * barrel(x)

# ---------- scene ----------
bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
def col(name, parent):
    c = bpy.data.collections.new(name); parent.children.link(c); return c
root = col("FOOD_ITEM_TACO_V02", scene.collection)
cols = {n: col(n, root) for n in ["SHELL","SHELL_DETAILS","LETTUCE","MEAT","SAUCE","DECORATION","COLLISION"]}
main = bpy.data.objects.new("FOOD_TACO_V02_MAIN", None); root.objects.link(main)
main.empty_display_size = 0.3; main["asset_id"] = "FOOD_TACO_V02_MAIN"

def lin(c):
    return tuple(((v/255)/12.92 if v/255 <= 0.04045 else (((v/255)+0.055)/1.055) ** 2.4) for v in c) + (1.0,)
def mat(name, rgb, rough):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = lin(rgb); b.inputs["Roughness"].default_value = rough
    m.diffuse_color = lin(rgb); m.use_backface_culling = True; m.use_fake_user = True
    return m
M = {
 "shell": mat("MAT_TACO_SHELL_YELLOW", (255,203,0), .38),
 "band":  mat("MAT_TACO_SHELL_BAND", (232,160,0), .4),
 "rim":   mat("MAT_TACO_SHELL_RIM", (255,218,45), .35),
 "deco":  mat("MAT_TACO_TOAST_YELLOW", (236,160,0), .5),
 "lettuce": mat("MAT_TACO_LETTUCE_GREEN", (100,205,24), .4),
 "sauce": mat("MAT_TACO_SAUCE_RED", (236,42,8), .13),
 "meat0": mat("MAT_TACO_MEAT_DARK", (104,48,16), .45),
 "meat1": mat("MAT_TACO_MEAT_MID", (137,68,24), .45),
 "meat2": mat("MAT_TACO_MEAT_LIGHT", (166,90,34), .45),
}

class Geo:
    def __init__(s): s.v=[]; s.f=[]; s.m=[]; s.mats=[]
    def add(s, verts, faces, m):
        if m not in s.mats: s.mats.append(m)
        o=len(s.v); s.v += [V(p) for p in verts]
        for f in faces: s.f.append([o+i for i in f]); s.m.append(s.mats.index(m))
    def loft(s, rings, m, closed_path=False, caps=True):
        n=len(rings[0]); vs=[p for r in rings for p in r]; fs=[]
        last=len(rings) if closed_path else len(rings)-1
        for i in range(last):
            j=(i+1)%len(rings)
            for k in range(n):
                l=(k+1)%n
                fs.append([i*n+k, i*n+l, j*n+l, j*n+k])
        if caps and not closed_path:
            fs.append(list(range(n))[::-1]); fs.append([(len(rings)-1)*n+k for k in range(n)])
        s.add(vs, fs, m)

def make(name, aid, coll, geo, sharp=36):
    me = bpy.data.meshes.new(aid)
    me.from_pydata([tuple(p) for p in geo.v], [], geo.f); me.update()
    for k in geo.mats: me.materials.append(M[k])
    for p, mi in zip(me.polygons, geo.m): p.material_index = mi
    bm = bmesh.new(); bm.from_mesh(me)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bmesh.ops.triangulate(bm, faces=[f for f in bm.faces if len(f.verts) > 4], ngon_method='BEAUTY')
    bm.to_mesh(me); bm.free()
    for p in me.polygons: p.use_smooth = True
    me.set_sharp_from_angle(angle=math.radians(sharp))
    ob = bpy.data.objects.new(name, me); cols[coll].objects.link(ob)
    ob["asset_id"] = aid; ob.parent = main
    return ob

# ---------- shell: U cross-section lofted along X ----------
def section(x):
    h = H(x); top = h - 0.022
    zb = min(0.13, h - 0.035)
    zo = [0.0, 0.035, zb] + [zb + (top - zb) * k / 5 for k in range(1, 6)]
    out = [(W(x, z), z) for z in zo]
    rim = [(W(x, h) - 0.022, h), (W(x, h) - T + 0.022, h)]
    lo = min(0.12, top - 0.012)
    zi = [top + (lo - top) * k / 4 for k in range(0, 5)]
    inner = [(W(x, z) - T, z) for z in zi] + [(W(x, 0.1) - T - 0.03, min(0.095, lo - 0.012))]
    half = out + rim + inner
    loop = half + [(-y, z) for y, z in half[::-1]]
    return [(x, y, z + Z0) for y, z in loop]
N = 24
shellg = Geo(); shellg.loft([section(-A * math.cos(math.pi * i / N)) for i in range(N + 1)], "shell")
K = len(section(0.0))
for f, fc in enumerate(shellg.f):
    zs = [shellg.v[i].z - Z0 for i in fc]; ks = [i % K for i in fc]
    if len(fc) == 4:
        half = K // 2; kk = min(ks) if max(ks) - min(ks) == 1 else K - 1
        mir = kk if kk < half else K - 2 - kk
        key = "band" if (max(zs) <= 0.1301 and (mir < 2 or kk == K - 1)) else ("rim" if mir in (8, 9, 10) else None)
        if key:
            if key not in shellg.mats: shellg.mats.append(key)
            shellg.m[f] = shellg.mats.index(key)
shell = make("TACO_SHELL", "FOOD_TACO_V02_SHELL", "SHELL", shellg, 34)

bvh = BVHTree.FromPolygons([v.co for v in shell.data.vertices], [list(p.vertices) for p in shell.data.polygons])
def surf(x, z, side):
    hit, n, _, _ = bvh.ray_cast(V((x, side * 1.0, z + Z0)), V((0, -side, 0)))
    assert hit is not None, (x, z)
    return hit, n

def frame(n):
    n = n.normalized()
    u = n.orthogonal().normalized()
    if abs(n.x) < 0.9: u = (V((1,0,0)) - n * n.x).normalized()
    return u, n.cross(u), n

def disc(g, p, n, rings, sides, m, jit=0.0, rot=0.0):
    u, v, n = frame(n)
    jj = [1 + random.uniform(-jit, jit) for _ in range(sides)]
    g.loft([[p + u * (math.cos(rot + 2*math.pi*k/sides) * r * jj[k]) + v * (math.sin(rot + 2*math.pi*k/sides) * r * jj[k]) + n * h
             for k in range(sides)] for r, h in rings], m)

# ---------- toast marks ----------
deco = Geo()
MARKS = [(-.20,.19,.030),(.06,.16,.022),(.27,.175,.028),(-.40,.15,.022),(.46,.155,.02),(-.20,.43,.02),(.24,.42,.024),(.02,.425,.015)]
for side in (-1, 1):
    for i, (x, z, r) in enumerate(MARKS):
        if i % 3 == 2: continue
        p, n = surf(x * -side, z, side)
        disc(deco, p, n, [(r, -0.006), (r * 0.82, 0.006)], 5, "deco", jit=0.4, rot=random.random()*6)
make("TACO_DECORATION", "FOOD_TACO_V02_DECORATION", "DECORATION", deco, 30)

# ---------- meat ----------
meat = Geo()
def cube(c, s, m, rx=0, ry=0, rz=0):
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=s)
    bmesh.ops.bevel(bm, geom=list(bm.edges), offset=s * 0.17, segments=1, affect='EDGES', profile=0.5)
    R = Matrix.Rotation(rz, 3, 'Z') @ Matrix.Rotation(ry, 3, 'Y') @ Matrix.Rotation(rx, 3, 'X')
    bm.verts.index_update()
    meat.add([V(c) + R @ v.co for v in bm.verts], [[v.index for v in f.verts] for f in bm.faces], m); bm.free()
def jit(a): return random.uniform(-a, a)
tones = ["meat0", "meat1", "meat2"]
for end in (-1, 1):
    k = 0
    for z, ys, x, s in [(.155, (-.068, .068), .635, .13), (.27, (-.135, 0, .135), .655, .132),
                        (.39, (-.14, 0, .14), .645, .134), (.465, (-.075, .075), .57, .13)]:
        for y in ys:
            cube((end * (x + jit(.016)), y + jit(.008), z + Z0 + jit(.01)), s, tones[(k * 2 + (end > 0)) % 3],
                 jit(.22), jit(.18), jit(.25)); k += 1
# bed under the sauce (also blocks any see-through from the ends)
def bed_top(x): return H(x) - 0.045
rings = []
for i in range(10):
    x = -0.60 + 1.2 * i / 9; t = bed_top(x)
    def iw(z): return W(x, min(z, H(x))) - T + 0.006
    half = [(iw(.11) - .02, .085), (iw(.2), .2), (iw((t + .2) / 2), (t + .2) / 2), (iw(t - .05), t - .05), (iw(t) * .55, t + jit(.028))]
    loop = half + [(0, t + .012 + jit(.028))] + [(-y, z) for y, z in half[::-1]]
    rings.append([(x, y + (jit(.018) if z > .5 else 0), z + Z0 + (jit(.022) if z > .5 else 0)) for y, z in loop])
meat.loft(rings, "meat0")
for i, x in enumerate([-.48, -.33, -.17, 0.0, .17, .33, .48]):
    for side in (-1, 1):
        cube((x + side * .035 + jit(.012), side * (.082 + jit(.012)), bed_top(x) + Z0 + .022), .108,
             "meat2" if (i + (side > 0)) % 2 else "meat1", jit(.3), jit(.3), jit(.7))
make("TACO_MEAT_FILLING", "FOOD_TACO_V02_MEAT", "MEAT", meat, 32)

# ---------- lettuce: low ring of overlapping rounded leaf knobs ----------
def sp(v, e): return math.copysign(abs(v) ** e, v)
def lpath(t):
    x = 0.64 * sp(math.cos(t), 0.6)
    yl = min(0.245, max(0.19, W(x, H(x)) - T - 0.024))
    y = yl * sp(math.sin(t), 0.6)
    endw = min(1.0, max(0.0, (abs(x) - 0.45) / 0.18))        # ends drape over the meat in a soft U
    z = H(x) + 0.04
    ze = 0.50 + 0.09 * (abs(y) / yl) ** 2
    z = z * (1 - endw) + ze * endw
    return V((x, y, z + Z0))
def along(pts, ac, s):
    import bisect
    i = min(max(bisect.bisect_left(ac, s), 1), len(pts) - 1)
    f = (s - ac[i-1]) / max(ac[i] - ac[i-1], 1e-9)
    return pts[i-1].lerp(pts[i], f)
def arc(path):
    d = [path(i / 1500) for i in range(1501)]; ac = [0.0]
    for a, b in zip(d, d[1:]): ac.append(ac[-1] + (b - a).length)
    return d, ac
dense, acc = arc(lambda u: lpath(2 * math.pi * u))
def knob(g, c, out, tg, up, ro, rt, ru, spin):
    # 7 sided, two latitude rings, smooth shaded: a puffy lobe (28 tris)
    def pt(a, lat, k): 
        lump = 1.12 if k % 2 == 0 else 0.92
        return c + out * (math.cos(a) * math.cos(lat) * ro * lump) + tg * (math.sin(a) * math.cos(lat) * rt * lump) + up * (math.sin(lat) * ru)
    lats = [-0.5, 0.55]
    vs = [pt(2*math.pi*k/7 + spin, lat, k) for lat in lats for k in range(7)] + [c - up * ru * .95, c + up * ru]
    fs = []
    for k in range(7):
        l = (k + 1) % 7
        fs += [[k, l, 7 + l, 7 + k], [14, l, k], [15, 7 + k, 7 + l]]
    g.add(vs, fs, "lettuce")
lg = Geo(); NK, NR = 22, 48
def station(s_):
    p = along(dense, acc, s_ % acc[-1])
    tg = (along(dense, acc, (s_ + .03) % acc[-1]) - along(dense, acc, (s_ - .03) % acc[-1])).normalized()
    out = V((tg.y, -tg.x, 0)).normalized()
    if out.dot(V((p.x * 0.4, p.y, 0))) < 0: out = -out
    up = tg.cross(out).normalized()
    if up.z < 0: up = -up
    return p, tg, out, up
# soft continuous core so the knobs read as one leaf ring, not separate beads
core = []
for i in range(NR):
    p, tg, out, up = station(acc[-1] * i / NR)
    k = 1.0 + 0.18 * (i % 2)
    core.append([p + out * (math.cos(a) * .064 * k) + up * (math.sin(a) * .052 * k) for a in [2 * math.pi * j / 6 for j in range(6)]])
lg.loft(core, "lettuce", closed_path=True)
# broad overlapping leaf lobes, alternately folded out and standing up
for i in range(NK):
    p, tg, out, up = station(acc[-1] * i / NK)
    q = 1 if i % 2 else -1
    c = p + up * (0.012 + 0.022 * q) + out * (0.014 - 0.018 * q)
    tilt = Matrix.Rotation((0.5 if q > 0 else -0.45) + jit(.12), 3, tg)
    o2 = tilt @ out; u2 = tilt @ up
    if u2.z < 0: u2 = -u2
    g = 1.03 if q > 0 else 0.95
    knob(lg, c, o2, tg, u2, .079 * g, .098 * g, .047 * g, jit(.3))
make("TACO_LETTUCE", "FOOD_TACO_V02_LETTUCE", "LETTUCE", lg, 75)

# ---------- sauce: zigzag tube ----------
X1 = 0.575
def spath(u):
    x = -X1 + 2 * X1 * u - 0.019 * math.sin(2 * 2 * math.pi * 3.0 * u)
    y = 0.125 * math.sin(2 * math.pi * 3.0 * u) * (0.85 + 0.15 * math.sin(math.pi * u))
    z = max(H(x) + 0.095 + 0.05 * math.cos(8 * math.pi * (u - 0.125)), 0.555)
    return V((x, y, z + Z0))
dense = [spath(i / 1500) for i in range(1501)]
acc = [0.0]
for a, b in zip(dense, dense[1:]): acc.append(acc[-1] + (b - a).length)
SN, R = 50, 0.06
pts = [along(dense, acc, acc[-1] * i / SN) for i in range(SN + 1)]
tans = [(pts[min(i+1, SN)] - pts[max(i-1, 0)]).normalized() for i in range(SN + 1)]
def circ(p, tg, r):
    side = V((0, 0, 1)).cross(tg).normalized(); up = tg.cross(side).normalized()
    return [p + side * (math.cos(2*math.pi*k/8) * r) + up * (math.sin(2*math.pi*k/8) * r) for k in range(8)]
rs = []
for s_, rr in [(1.0, .38), (.68, .8)]:
    rs.append(circ(pts[0] - tans[0] * R * s_, tans[0], R * rr * 1.12))
rs += [circ(p, t, R * (1.12 if i in (0, SN) else 1.0)) for i, (p, t) in enumerate(zip(pts, tans))]
for s_, rr in [(.68, .8), (1.0, .38)]:
    rs.append(circ(pts[-1] + tans[-1] * R * s_, tans[-1], R * rr * 1.12))
sg = Geo(); sg.loft(rs, "sauce")
make("TACO_SAUCE", "FOOD_TACO_V02_SAUCE", "SAUCE", sg, 55)

# ---------- collision hull (26 direction polytope, encloses everything) ----------
bpy.context.view_layer.update()
allv = [v.co.copy() for c in cols.values() for o in c.objects for v in o.data.vertices]
def collision():
    dirs = [V((i, j, k)).normalized() for i in (-1,0,1) for j in (-1,0,1) for k in (-1,0,1) if abs(i)+abs(j)+abs(k) in (1, 2)]
    dirs += [V((i, j*1.6, k*1.2)).normalized() for i in (-1,1) for j in (-1,1) for k in (1,)]
    ctr = V((0, 0, 0.45))
    bm = bmesh.new()
    for d in dirs:
        h = max((v - ctr).dot(d) for v in allv) + 0.002
        bm.verts.new(d / h)
    bmesh.ops.convex_hull(bm, input=list(bm.verts)); bm.normal_update()
    pts = []
    for f in bm.faces:
        a, b, c = [v.co for v in f.verts][:3]
        n = (b - a).cross(c - a)
        if n.length < 1e-9: continue
        d = n.dot(a)
        p = ctr + n / d
        if all((p - q).length > 0.025 for q in pts): pts.append(p)
    bm.free()
    bm = bmesh.new()
    for p in pts: bm.verts.new(p)
    r = bmesh.ops.convex_hull(bm, input=list(bm.verts))
    bmesh.ops.delete(bm, geom=[v for v in r["geom_interior"] if isinstance(v, bmesh.types.BMVert)], context='VERTS')
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    # push out so the merged vertices still enclose the model
    bm.faces.ensure_lookup_table(); bm.normal_update()
    worst = max(max((v - f.verts[0].co).dot(f.normal) for f in bm.faces) for v in allv)
    for v in bm.verts:
        v.co += (v.co - ctr).normalized() * (max(0, worst) * 1.6 + 0.002)
    me = bpy.data.meshes.new("FOOD_TACO_V02_COLLISION"); bm.to_mesh(me); bm.free()
    ob = bpy.data.objects.new("TACO_COLLISION", me); cols["COLLISION"].objects.link(ob)
    ob["asset_id"] = "FOOD_TACO_V02_COLLISION"; ob.parent = main
    ob.display_type = 'WIRE'; ob.hide_render = True
    return ob
coll_o = collision()

VIS = [bpy.data.objects[n] for n in ["TACO_SHELL","TACO_LETTUCE","TACO_MEAT_FILLING","TACO_SAUCE","TACO_DECORATION"]]
# ---------- one shared, non overlapping UV atlas ----------
bpy.ops.object.select_all(action='DESELECT')
for o in VIS:
    o.data.uv_layers.new(name="UVAtlas"); o.select_set(True)
bpy.context.view_layer.objects.active = VIS[0]
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=math.radians(50), island_margin=0.0, area_weight=0.0)
bpy.ops.uv.average_islands_scale()
bpy.ops.uv.pack_islands(margin_method='FRACTION', margin=0.005, rotate=True)
bpy.ops.object.mode_set(mode='OBJECT')

# ---------- bake ----------
scene.render.engine = 'CYCLES'; scene.cycles.samples = 32; scene.cycles.device = 'CPU'
scene.view_settings.view_transform = 'Standard'
def image(name, non_color):
    im = bpy.data.images.new(name, 1024, 1024, alpha=False)
    if non_color: im.colorspace_settings.name = 'Non-Color'
    return im
color_im = image("FOOD_TACO_V02_Color", False); rough_im = image("FOOD_TACO_V02_Roughness", True)
def bake(im, mode):
    temp = []
    for m in M.values():
        nt = m.node_tree; L = nt.links
        b = nt.nodes["Principled BSDF"]; outn = nt.nodes["Material Output"]
        made = []
        def nn(t):
            n = nt.nodes.new(t); made.append(n); return n
        em = nn("ShaderNodeEmission")
        if mode == "color":
            c = b.inputs["Base Color"].default_value
            shade = (c[0] ** 1.15 * .62, c[1] ** 1.35 * .55, c[2] ** 1.3 * .5, 1)   # warm, saturated shadow
            ao = nn("ShaderNodeAmbientOcclusion"); ao.inputs["Distance"].default_value = 0.11; ao.samples = 16
            rmp = nn("ShaderNodeMapRange"); rmp.inputs["From Min"].default_value = 0.2; rmp.inputs["From Max"].default_value = 0.85
            L.new(ao.outputs["AO"], rmp.inputs["Value"])
            mx = nn("ShaderNodeMix"); mx.data_type = 'RGBA'
            L.new(rmp.outputs["Result"], mx.inputs[0])
            mx.inputs[6].default_value = shade; mx.inputs[7].default_value = tuple(c)
            L.new(mx.outputs[2], em.inputs["Color"])
        else:
            r = b.inputs["Roughness"].default_value
            em.inputs["Color"].default_value = (r, r, r, 1)
        L.new(em.outputs[0], outn.inputs["Surface"])
        tx = nn("ShaderNodeTexImage"); tx.image = im; nt.nodes.active = tx
        temp.append((m, made))
    bpy.ops.object.select_all(action='DESELECT')
    for o in VIS: o.select_set(True)
    bpy.context.view_layer.objects.active = VIS[0]
    bpy.ops.object.bake(type='EMIT', margin=5, use_clear=True)
    for m, made in temp:
        for n in made: m.node_tree.nodes.remove(n)
        m.node_tree.links.new(m.node_tree.nodes["Principled BSDF"].outputs[0], m.node_tree.nodes["Material Output"].inputs["Surface"])
for im, mode in [(color_im, "color"), (rough_im, "rough")]:
    bake(im, mode)
    im.filepath_raw = os.path.join(OUT, "textures", im.name + ".png"); im.file_format = 'PNG'; im.save(); im.pack()

# ---------- final atlas materials ----------
def atlas_mat(name):
    m = bpy.data.materials.new(name); m.use_nodes = True; nt = m.node_tree
    b = nt.nodes["Principled BSDF"]
    for im, inp in [(color_im, "Base Color"), (rough_im, "Roughness")]:
        t = nt.nodes.new("ShaderNodeTexImage"); t.image = im
        nt.links.new(t.outputs["Color"], b.inputs[inp])
    m.use_backface_culling = True
    return m
atlas = atlas_mat("MAT_TACO_ATLAS")
source_mats = {}
for o in VIS:
    source_mats[o.name] = [m.name for m in o.data.materials]
    o.data.materials.clear(); o.data.materials.append(atlas)
    for p in o.data.polygons: p.material_index = 0

# ---------- save + export ----------
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(OUT, "FOOD_ITEM_TACO_V02.blend"), compress=True)
def export(path, objs):
    coll_o.hide_render = False
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs: o.select_set(True)
    bpy.context.view_layer.objects.active = objs[-1]
    bpy.ops.export_scene.fbx(filepath=path, use_selection=True, object_types={'MESH','EMPTY'}, apply_scale_options='FBX_SCALE_ALL',
        axis_forward='-Z', axis_up='Y', path_mode='COPY', embed_textures=True, mesh_smooth_type='FACE',
        use_custom_props=True, add_leaf_bones=False, bake_anim=False)
    coll_o.hide_render = True
export(os.path.join(OUT, "FOOD_ITEM_TACO_V02.fbx"), VIS + [coll_o, main])
registry = []
for o, c in zip(VIS + [coll_o], ["SHELL","LETTUCE","MEAT","SAUCE","DECORATION","COLLISION"]):
    rel = ("collision/" if o == coll_o else "components/") + o.name + ".fbx"
    par = o.parent; o.parent = None
    export(os.path.join(OUT, rel), [o])
    o.parent = par
    o.data.calc_loop_triangles()
    registry.append({"id": o["asset_id"], "object": o.name, "collection": "FOOD_ITEM_TACO_V02/" + c, "mesh": o.data.name,
        "triangles": len(o.data.loop_triangles), "dimensions_studs": [round(d, 4) for d in o.dimensions],
        "origin": list(o.location), "fbx": rel, "materials": [m.name for m in o.data.materials],
        "source_materials_baked_into_atlas": source_mats.get(o.name, [])})
pts = [v.co for o in VIS for v in o.data.vertices]
dims = [round(max(p[i] for p in pts) - min(p[i] for p in pts), 4) for i in range(3)]
json.dump({"asset": "FOOD_TACO_V02", "root": {"id": "FOOD_TACO_V02_MAIN", "object": "FOOD_TACO_V02_MAIN", "type": "Empty", "origin": [0,0,0]},
    "units": "1 Blender unit = 1 Roblox stud; X length, Y thickness, Z up", "overall_dimensions_studs": dims,
    "retired": [{"id": "FOOD_TACO_V02_SHELL_STUDS", "object": "TACO_SHELL_STUDS", "status": "retired: smooth shell requested; never reuse this ID"}],
    "min_z": round(min(p.z for p in pts), 4), "visible_triangles": sum(r["triangles"] for r in registry[:-1]),
    "textures": ["textures/FOOD_TACO_V02_Color.png", "textures/FOOD_TACO_V02_Roughness.png"], "components": registry},
    open(os.path.join(OUT, "asset_registry.json"), "w"), indent=2)
print("TRIS", {r["object"]: r["triangles"] for r in registry}, "DIMS", dims, "MINZ", min(p.z for p in pts))
