"""Walk test on the collision meshes and slide checks:  blender -b <DuelArena.blend> --python verify.py"""
import bpy, math, sys
from mathutils import Vector as V
from mathutils.bvhtree import BVHTree

dg = bpy.context.evaluated_depsgraph_get()
verts, faces = [], []
for o in bpy.data.collections["COLLISION"].objects:
    n = len(verts)
    verts += [o.matrix_world @ v.co for v in o.data.vertices]
    faces += [[n + i for i in p.vertices] for p in o.data.polygons]
tree = BVHTree.FromPolygons(verts, faces)


def floor_at(x, y, z):
    """Highest collider top no more than a step (2.2) above z, falling at most 4."""
    hit = tree.ray_cast(V((x, y, z + 2.2)), V((0, 0, -1)), 7)
    return None if hit[0] is None else hit[0].z


def walk(name, pts):
    z = floor_at(*pts[0])
    if z is None:
        return f"{name}: no floor at start {pts[0]}"
    bad = []
    for a, b in zip(pts, pts[1:]):
        a, b = V(a), V(b)
        n = max(1, int((b - a).xy.length / .5))
        for i in range(1, n + 1):
            q = a.lerp(b, i / n)
            nz = floor_at(q.x, q.y, z)
            if nz is None:
                return f"{name}: gap or wall at ({q.x:.0f},{q.y:.0f},{z:.1f})"
            z = nz
            up = tree.ray_cast(V((q.x, q.y, z + .3)), V((0, 0, 1)), 7)
            if up[0] is not None and not bad:
                bad.append(f"low headroom at ({q.x:.0f},{q.y:.0f},{z:.1f}) {up[0].z - z:.1f}")
        if abs(z - b.z) > 2.5:
            return f"{name}: ends section at height {z:.1f}, wanted {b.z} at ({b.x:.0f},{b.y:.0f})"
    return f"{name}: OK" + ("" if not bad else " but " + bad[0])


def mk(n):
    return bpy.data.objects[n].location


for s, tag in ((-1, "BLUE"), (1, "RED")):
    M = lambda x, y, z: (-s * x, y, z)
    front = [(0, -101, 0), M(-20, -100, 0), M(-31, -94, 0), M(-55, -77, 3), M(-64, -68.5, 3)]
    print(walk(tag + " entrance-bridge-podium", front))
    print(walk(tag + " podium-side lawn", [M(-64, -68.5, 3), M(-73, -62, 3), M(-90, -49, 7), M(-108, -36, 7)]))
    print(walk(tag + " side-outer-tower ground", [M(-108, -36, 7), M(-118, -22, 7), M(-141, -6, 5.8), M(-141, 13, 5.5), M(-140, 23.5, 10), M(-138, 46, 10)]))
    print(walk(tag + " ground-archway tier", [M(-138, 46, 10), M(-121, 52, 10), M(-111, 69, 16), M(-108, 92, 16)]))
    print(walk(tag + " archway-top tier", [M(-108, 92, 16), M(-104, 100, 16), M(-104, 119.5, 30), M(-108, 135, 30)]))
    print(walk(tag + " top tier-tower deck", [M(-108, 135, 30), M(-124, 124, 30), M(-124, 122, 30), M(-124, 69, 43), M(-122, 63, 43)]))
    a = mk(f"DUEL_SLIDE_{tag}_OPEN_START")
    print(walk(tag + " deck-open slide", [M(-122, 63, 43), (a.x, a.y, a.z - 1)]))
    b = mk(f"DUEL_SLIDE_{tag}_TUBE_START")
    print(walk(tag + " ground-middle deck", [M(-138, 46, 10), M(-148, 56, 10), M(-151, 66, 10), M(-128.5, 66, 24), M(-122, 63, 24)]))
    print(walk(tag + " lawn-tube mouth", [M(-138, 36, 10), M(-148, 31, 10), M(-156, 31, 10), M(-148.5, 49.5, b.z - 1), M(-148.5, 54.5, b.z - 1), (b.x, b.y, b.z - 1)]))
    ang = lambda d: math.radians(d if s < 0 else 180 - d)
    pt = lambda d, r, z: (r * math.cos(ang(d)), 2 + r * math.sin(ang(d)), z)
    print(walk(tag + " tower ground-lower aisle", [M(-138, 46, 10), M(-116, 46, 10), M(-103.5, 45, 11), pt(157.5, 112, 11), pt(157.5, 86.5, .5)]))
    print(walk(tag + " archway tier-rear aisle", [M(-108, 92, 16), M(-86, 101, 16), M(-53, 106, 17.4), pt(117, 118, 17.5), pt(117, 86.5, .5)]))

for o in bpy.data.objects:
    if o.name.startswith("SLIDE_") and o.name.endswith("_COL"):
        pass

# nothing may poke into a chute: rays along it, against everything solid except the slides and the water
import json, os
man = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "manifest.json")))
skip = ("SLIDE_", "DUEL_SLIDE_OPEN", "DUEL_SLIDE_TUBE", "DUEL_SLIDE_SLIDE", "DUEL_WATER", "DUEL_JET", "SEA", "DUEL_ARENA_FAR")
for m in man["markers"]:
    if "floor_path" not in m:
        continue
    r = m["inner_radius"]
    pts = [V(q) for q in m["floor_path"]]
    slopes = [math.degrees(math.atan2(a.z - b.z, (b - a).xy.length)) for a, b in zip(pts, pts[1:])]
    found = set()
    for o in bpy.data.objects:
        if o.type != "MESH" or o.name.startswith(skip) or "_COL" in o.name and o.name.startswith("SLIDE"):
            continue
        t = BVHTree.FromPolygons([o.matrix_world @ v.co for v in o.data.vertices], [list(p.vertices) for p in o.data.polygons])
        for a, b in zip(pts, pts[1:]):
            d = b - a
            side = d.cross(V((0, 0, 1))).normalized()
            for off in (V((0, 0, 1.0)), V((0, 0, r)), V((0, 0, r)) + side * (r - .8), V((0, 0, r)) - side * (r - .8)):
                if t.ray_cast(a + off, d.normalized(), d.length)[0] is not None:
                    found.add(o.name)
    print(f"{m['name']}: slope {min(slopes):.0f}..{max(slopes):.0f} deg, intrusions: {sorted(found) or 'OK none'}")
