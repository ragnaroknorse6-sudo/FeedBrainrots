"""Stage 10: takes out faces nobody can see. Run after the build scripts:  blender -b --python optimise_assets.py -- [ID ...]
A face goes only if it is doubled, has no area, or every line of sight from it is blocked within REACH studs by its own mesh.
Neighbouring parts never count, so lids, doors and detachable pieces stay whole and each asset can still be used alone."""
import bpy, bmesh, sys, os, math, glob, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mathutils import Vector as V
from mathutils.bvhtree import BVHTree
DIRS = [V((math.cos(i * 2.39996) * math.sqrt(1 - z * z), math.sin(i * 2.39996) * math.sqrt(1 - z * z), z)) for i, z in ((i, 1 - 2 * (i + .5) / 220) for i in range(220))]
def seen(t, P, n, reach):
    c = sum(P, V()) / len(P); E = list(zip(P, P[1:] + P[:1])); Q = [c] + [c.lerp(p, k) for p in P for k in (.93, .5)] + [c.lerp((a + b) / 2, k) for a, b in E for k in (.95, .5)]
    if max((a - b).length for a, b in E) > 3: Q += [c.lerp(a.lerp(b, u), k) for a, b in E for u in (.15, .33, .67, .85) for k in (.97, .75)]
    D = [d for d in DIRS if d.dot(n) > .03]
    return any(t.ray_cast(q + n * .003, d, reach)[0] is None for q in Q for d in D)
def escapes(t, P, n, rng):
    """Second opinion before a face goes: can random points on it, from either side, see open air at any distance?"""
    for _ in range(40):
        i = rng.randrange(1, len(P) - 1); u, w = sorted((rng.random(), rng.random())); q = P[0] * u + P[i] * (w - u) + P[i + 1] * (1 - w)
        for d in rng.sample(DIRS, 24):
            if t.ray_cast(q + n * (.002 if d.dot(n) > 0 else -.002), d)[0] is None: return True
    return False
def outward(me):
    """Turns inside-out closed pieces the right way round (Roblox does not draw the back of a face). Returns turned pieces and suspicious open ones."""
    b = bmesh.new(); b.from_mesh(me); done, flip, odd = set(), 0, []
    for f0 in b.faces:
        if f0 in done: continue
        st, C = [f0], []; done.add(f0)
        while st:
            f = st.pop(); C.append(f)
            for e in f.edges:
                for g in e.link_faces:
                    if g not in done: done.add(g); st.append(g)
        m = sum((f.calc_center_median() for f in C), V()) / len(C); w = [((f.calc_center_median() - m), f.normal, f.calc_area()) for f in C]; tot = sum(d.length * a for d, n, a in w)
        if tot < 1e-9: continue
        k = sum(d.dot(n) * a for d, n, a in w) / tot
        if all(e.is_manifold for f in C for e in f.edges):
            if sum(f.calc_center_median().dot(f.normal) * f.calc_area() for f in C) < 0 and k < -.02: bmesh.ops.reverse_faces(b, faces=C); flip += 1
        elif k < -.3 and not any("Fall" in (me.materials[f.material_index].name if me.materials else "") for f in C): bmesh.ops.reverse_faces(b, faces=C); flip += 1   # open caps; thin water sheets are left alone
        elif k < -.02: odd.append((len(C), round(k, 2), tuple(round(c, 1) for c in m), me.materials[C[0].material_index].name if me.materials else ""))
    if flip: b.to_mesh(me); me.update()
    b.free(); return flip, odd
def trim(me, reach=1.5, extra=None):
    """Returns triangles before and after. extra: [(mesh, matrix)] in this mesh's space that also blocks the view."""
    b = bmesh.new(); b.from_mesh(me); tri = lambda: sum(len(f.verts) - 2 for f in b.faces); n0 = tri(); vs, fs, tris = [v.co.copy() for v in b.verts], [], {}
    for l in b.calc_loop_triangles(): fs.append([c.vert.index for c in l]); tris.setdefault(l[0].face.index, []).append([c.vert.co.copy() for c in l])   # real triangles: twisted quads are not flat
    for m, x in extra or []: k = len(vs); vs += [x @ v.co for v in m.vertices]; fs += [[k + i for i in p.vertices] for p in m.polygons]
    t = BVHTree.FromPolygons(vs, fs); drop, had, rng = [], set(), random.Random(3)
    for f in b.faces:
        k = tuple(sorted(tuple(round(c, 3) for c in v.co) for v in f.verts)) + tuple(round(c) for c in f.normal)
        Q = [(P, (P[1] - P[0]).cross(P[2] - P[0]).normalized()) for P in tris.get(f.index, [])]; Q = [q for q in Q if q[1].length > .5]
        if f.calc_area() < 1e-6 or k in had or not any(seen(t, P, n, reach) or escapes(t, P, n, rng) for P, n in Q): drop.append(f)
        had.add(k)
    bmesh.ops.delete(b, geom=drop, context="FACES"); bmesh.ops.delete(b, geom=[v for v in b.verts if not v.link_faces], context="VERTS"); n1 = tri()
    if n1 and n1 < n0: b.to_mesh(me); me.update()
    b.free(); return n0, n1
if __name__ == "__main__":
    from wp_lib import PROJECT
    want = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []; A = B = 0
    for f in sorted(glob.glob(os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", "*.blend"))):
        n = os.path.basename(f)[:-6]
        if want and n not in want: continue
        bpy.ops.wm.open_mainfile(filepath=f); s = bpy.context.scene
        if s.get("trimmed"): continue
        a = b = 0
        for me in {o.data for o in s.objects if o.type == "MESH" and "_COL" not in o.name and not o.data.shape_keys}:
            k, odd = outward(me); x, y = trim(me); a += x; b += y
            if k or odd: print("TURNED", me.name[10:], k, "open and inward:", odd[:4], len(odd))
            if y < x * .7: print("BIG CUT", me.name[10:], x, y)
        s["trimmed"] = 1; bpy.context.preferences.filepaths.save_version = 0; bpy.ops.wm.save_as_mainfile(filepath=f); A += a; B += b; print("TRIM", n[10:], a, "->", b, flush=True)
    print("TRIM all", A, "->", B)
