"""Cuts a real basin and outlet into the falls hill so its pool can hold terrain water.
blender -b Island_Expansion.blend --python cut_hill_pool.py -- out.json      Writes the four new meshes in Studio axes."""
import bpy, bmesh, sys, json, math
from mathutils import Vector as V, Matrix
from mathutils.geometry import delaunay_2d_cdt
OUT = sys.argv[sys.argv.index("--") + 1]
C, TOP, FLOOR, TAU = "WATERPARK_ENV_CLIFF_TIER_V02_FALLS_", 40.0, 34.5, math.tau
POOL = [(-60 + 16.4 * math.cos(a) * (1 + .08 * math.sin(3 * a)), 146 + 12.4 * math.sin(a)) for a in [TAU * i / 40 for i in range(40)]]
X0, X1, Y0, Y1, FRONT = -69, -51, 96, 142, 107
CHAN = [(X0, Y0), (X1, Y0), (X1, Y1), (X0, Y1)]
def inside(p, poly):
    x, y = p; c = False
    for (x1, y1), (x2, y2) in zip(poly, poly[1:] + poly[:1]):
        if (y1 > y) != (y2 > y) and x < (x2 - x1) * (y - y1) / (y2 - y1) + x1: c = not c
    return c
wet = lambda p: inside(p, POOL) or inside(p, CHAN)
out = {}
def save(name, bm):
    bmesh.ops.triangulate(bm, faces=bm.faces[:]); uvl = bm.loops.layers.uv.active; bm.normal_update(); bm.verts.index_update()
    out[name] = dict(v=[[round(-v.co.x, 3), round(v.co.z, 3), round(v.co.y, 3)] for v in bm.verts], f=[[v.index for v in f.verts] for f in bm.faces], u=[[[round(c, 4) for c in l[uvl].uv] for l in f.loops] for f in bm.faces] if uvl else [])
    print(name, len(bm.verts), len(bm.faces))
def load(name):
    o = bpy.data.objects[name]; b = bmesh.new(); b.from_mesh(o.data); b.transform(o.matrix_world); return b
# lawn: the flat top is laid again around the hole
b = load(C + "GRASS"); top = [f for f in b.faces if all(abs(v.co.z - TOP) < .02 for v in f.verts)]; edge = {}
for f in top:
    for e in f.edges: edge[e] = edge.get(e, 0) + 1
nxt = {}; [nxt.setdefault(e.verts[i], []).append(e.verts[1 - i]) for e, n in edge.items() if n == 1 for i in (0, 1)]
s = next(iter(nxt)); ring = [s]; prev = None
while True:
    n = next(v for v in nxt[ring[-1]] if v is not prev); prev = ring[-1]
    if n is s: break
    ring.append(n)
R = [(v.co.x, v.co.y) for v in ring]; bmesh.ops.delete(b, geom=top, context="FACES_ONLY")
P, E = [], []
for L in (R, POOL, CHAN): k = len(P); P += [V(p) for p in L]; E += [(k + i, k + (i + 1) % len(L)) for i in range(len(L))]
vs, es, fs, *_ = delaunay_2d_cdt(P, E, [], 0, 1e-4); mid = lambda f: tuple(sum((vs[i] for i in f), V((0, 0))) / len(f))
bmesh.ops.delete(b, geom=[f for f in b.faces if X0 < f.calc_center_median().x < X1 and f.calc_center_median().y < 112], context="FACES")
uvl = b.loops.layers.uv.verify(); M = {}
def vert(i):
    if i not in M: M[i] = b.verts.new((*vs[i], TOP))
    return M[i]
for f in fs:
    if inside(mid(f), R) and not wet(mid(f)):
        g = b.faces.new([vert(i) for i in f]); [setattr(l[uvl], "uv", (l.vert.co.x / 16, l.vert.co.y / 16)) for l in g.loops]
bmesh.ops.remove_doubles(b, verts=b.verts[:], dist=.01); b.normal_update()
for f in b.faces:
    if all(abs(v.co.z - TOP) < .02 for v in f.verts) and f.normal.z < 0: f.normal_flip()
save("GRASS", b)
# basin: floor and walls, open at the front
b = bmesh.new(); uvl = b.loops.layers.uv.verify(); FL = [f for f in fs if wet(mid(f)) and mid(f)[1] > FRONT - 12]; cnt = {}
lo, hi = {}, {}
g = lambda d, i, z: d.setdefault(i, b.verts.new((vs[i].x, max(vs[i].y, FRONT - 1.5), z))) if i not in d else d[i]
for f in FL:
    q = [g(lo, i, FLOOR) for i in f]
    try: b.faces.new(q)
    except ValueError: continue
    for i in range(3): e = (f[i], f[(i + 1) % 3]); cnt[frozenset(e)] = cnt.get(frozenset(e), []) + [e]
for k, l in cnt.items():
    i, j = l[0]
    if len(l) == 1 and (vs[i].y + vs[j].y) / 2 > FRONT - 6: b.faces.new([g(lo, j, FLOOR), g(lo, i, FLOOR), g(hi, i, TOP), g(hi, j, TOP)])
bmesh.ops.dissolve_degenerate(b, dist=.01, edges=b.edges[:]); b.normal_update()
for f in b.faces:
    if abs(f.normal.z) > .9 and f.normal.z < 0: f.normal_flip()
    elif abs(f.normal.z) < .5 and not wet(tuple((f.calc_center_median() + f.normal * .05).xy)): f.normal_flip()
    for l in f.loops: l[uvl].uv = ((l.vert.co.x + l.vert.co.z) / 14, l.vert.co.y / 14)
save("BED", b)
# rock wall: a notch behind the falling sheet
b = load(C + "CLIFF")
for co, no in (((X0, 0, 0), (1, 0, 0)), ((X1, 0, 0), (1, 0, 0)), ((0, 0, FLOOR), (0, 0, 1))):
    G = [f for f in b.faces if f.calc_center_median().y < 116 and X0 - 4 < f.calc_center_median().x < X1 + 4]
    bmesh.ops.bisect_plane(b, geom=G + list({e for f in G for e in f.edges}) + list({v for f in G for v in f.verts}), plane_co=co, plane_no=no)
bmesh.ops.delete(b, geom=[f for f in b.faces if X0 < f.calc_center_median().x < X1 and f.calc_center_median().y < 116 and f.calc_center_median().z > FLOOR], context="FACES")
save("CLIFF", b)
# the solid hill
o = bpy.data.objects[C + "COL"]; o.hide_set(False); cutters = []
for poly in (POOL, CHAN):
    t = bmesh.new(); f = t.faces.new([t.verts.new((x, y, FLOOR)) for x, y in poly]); r = bmesh.ops.extrude_face_region(t, geom=[f]); bmesh.ops.translate(t, verts=[v for v in r["geom"] if isinstance(v, bmesh.types.BMVert)], vec=(0, 0, 20)); bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    me = bpy.data.meshes.new("cut"); t.to_mesh(me); c = bpy.data.objects.new("cut", me); bpy.context.scene.collection.objects.link(c); m = o.modifiers.new("c", "BOOLEAN"); m.object = c; m.operation = "DIFFERENCE"; m.solver = "EXACT"
bpy.context.view_layer.update(); me = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get())); b = bmesh.new(); b.from_mesh(me); b.transform(o.matrix_world); [b.loops.layers.uv.remove(u) for u in list(b.loops.layers.uv.values())]; save("COL", b)
json.dump(out, open(OUT, "w"), separators=(",", ":"))
