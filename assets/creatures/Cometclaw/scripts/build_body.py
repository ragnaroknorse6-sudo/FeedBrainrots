"""003 stages 2-4: painted, skinned body on Master_Quadruped.
blender -b --factory-startup --python build_body.py -- baby|grown|apex"""

import math
import os
import sys

import bmesh
import bpy
import numpy as np
from mathutils import Matrix
from mathutils.kdtree import KDTree

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import body
import kit
import lib

ARGS = sys.argv[sys.argv.index("--") + 1:]
STAGE = ARGS[0]
# All positions in studs, read off the profile and front renders of the generated shape (x = the creature's left, -y = forward).
# shell: (y, z) of the shell's front and lower edge. roof: shell rim over the head (height at the middle, drop per stud sideways, front end).
# arm: height -> |x| where the arm starts. groin: (|x|, z) low and high end of the line between belly and leg.
C = {
    "baby": dict(folder="Stage2_Baby", h=2.5, tris=3500, shell=((1.5, .38), (1.26, .11), (.89, .09), (.53, .20), (.34, .54)), roof=None,
                 arm=((.25, .58), (.7, .57), (.95, .46), (1.2, .38)), armtop=1.2, groin=((.17, .22), (.37, .48)), legside=.58, tail=(.24, .46, .20), waist=.62, ankle=.17,
                 head=lambda y, z: z > 1.12 + (y + .44) * .46, jaw=(1.33, -.42),
                 hip=(0, .10, .62), spine=(0, .06, .85), neck=(0, 0, 1.30), crown=(0, .05, 2.30), jawb=(0, -.15, 1.38), chin=(0, -.72, 1.28),
                 tail0=(0, .34, .42), tail1=(0, .80, .18), sh=(.46, -.05, 1.08), wr=(.76, -.28, .72), tip=(.82, -.42, .32), le=(.32, .06, .48), an=(.36, .04, .16), toe=(.37, -.20, .05),
                 core=(.86, .16), eyes=(.31, 1.63, .17), mouth=1.33, crest=(2.4, .25)),
    "grown": dict(folder="Stage3_Grown", h=3.5, tris=4330, pit=2.06,
                  seam=((.9, .755, -.4, .755, .3), (1.36, .73, -.4, .76, .3), (1.66, .55, -.4, .80, .30), (1.81, .60, -.25, .74, .19), (1.96, .56, -.25, .75, .25), (2.11, .54, -.38, .74, .26), (2.26, .47, -.41, .79, .19)), shell=((2.7, -.50), (2.6, -.32), (2.47, .05), (2.3, .22), (1.9, .30), (1.4, .42), (1.06, .70)), roof=(2.93, .35, -.64),
                  arm=((.3, .755), (1.4, .76), (1.7, .68), (2.0, .56), (2.6, .50)), armtop=2.62, groin=((.14, 1.0), (.33, 1.45)), legside=.755, tail=(.34, 1.10, .26), waist=1.50, ankle=.33,
                  head=lambda y, z: (y < -.42) & (z > 2.10 - (y + .42) * .25), jaw=(2.42, -.72),
                  hip=(0, .12, 1.15), spine=(0, .05, 1.55), neck=(0, -.38, 2.42), crown=(0, -.75, 2.88), jawb=(0, -.60, 2.46), chin=(0, -1.12, 2.36),
                  tail0=(0, .36, .95), tail1=(0, 1.08, .66), sh=(.74, -.15, 2.32), wr=(1.04, -.38, 1.14), tip=(1.14, -.52, .60), le=(.46, .10, 1.28), an=(.55, .12, .34), toe=(.58, -.32, .08),
                  core=(1.76, .20), eyes=(.135, 2.64, .11), mouth=2.44, crest=(3.4, .45)),
    "apex": dict(folder="Stage4_Apex", h=5.0, tris=9250, pit=2.56,
                 seam=((1.2, 1.01, -.5, 1.01, .3), (1.56, .92, -.5, 1.08, .3), (1.99, .80, -.45, 1.0, .3), (2.2, .80, -.40, 1.10, .30), (2.42, .78, -.39, 1.0, .22), (2.63, .76, -.52, 1.05, .25), (2.85, .78, -.55, 1.07, .21)), shell=((3.30, -.79), (3.25, .17), (2.79, .34), (2.06, .31), (1.60, .59), (1.47, 1.0)), roof=(3.72, .45, -.92),
                 arm=((.3, 1.0), (1.6, 1.02), (2.0, .86), (2.5, .76), (3.25, .74)), armtop=3.27, groin=((.16, 1.24), (.48, 1.79)), legside=1.02, tail=(.44, 1.52, .42), waist=1.95, ankle=.34,
                 head=lambda y, z: (y < -.66) & (z > 2.72 - (y + .66) * .2), jaw=(3.05, -1.05),
                 hip=(0, .15, 1.55), spine=(0, .05, 2.10), neck=(0, -.60, 3.18), crown=(0, -1.15, 3.80), jawb=(0, -.95, 3.12), chin=(0, -1.55, 2.95),
                 tail0=(0, .50, 1.38), tail1=(0, 1.55, .78), sh=(1.02, -.25, 2.88), wr=(1.48, -.66, 1.18), tip=(1.52, -.84, .55), le=(.66, .10, 1.62), an=(.75, .12, .36), toe=(.80, -.50, .10),
                 core=(2.28, .36), eyes=(.17, 3.14, .13), mouth=3.0, crest=(4.6, .9)),
}[STAGE]
LABEL, H = STAGE.title(), C["h"]
NAME = "Cometclaw_" + LABEL
os.makedirs(os.path.join(lib.ROOT, C["folder"]), exist_ok=True)

lib.reset()
ob = body.load_shape(STAGE, H)
body.reduce(ob, C["tris"])
me = ob.data
ob.name = me.name = NAME
bm = bmesh.new()
bm.from_mesh(me)
# drop crumbs, tidy normals, crease the crystal and plate edges
bmesh.ops.dissolve_degenerate(bm, edges=bm.edges, dist=0.0005)
bmesh.ops.triangulate(bm, faces=bm.faces)
seen, islands = set(), []
for v in bm.verts:
    if v not in seen:
        stack, part = [v], []
        seen.add(v)
        while stack:
            a = stack.pop()
            part.append(a)
            for e in a.link_edges:
                b = e.other_vert(a)
                if b not in seen:
                    seen.add(b)
                    stack.append(b)
        islands.append(part)
crumbs = [v for p in islands if len(p) < 40 for v in p]
print("ISLANDS", sorted((len(p) for p in islands), reverse=True)[:8], "dropped", len(crumbs))
bmesh.ops.delete(bm, geom=crumbs, context="VERTS")
bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
for f in bm.faces:
    f.smooth = True
for e in bm.edges:
    e.smooth = len(e.link_faces) == 2 and e.calc_face_angle(0) < math.radians(42)
bm.to_mesh(me)
bm.free()

# ---------------------------------------------------------------- which bone owns which vertex
co = np.array([v.co for v in me.vertices])
x, y, z, ax = co[:, 0], co[:, 1], co[:, 2], np.abs(co[:, 0])
up = lambda pts, h: np.interp(h, [p[0] for p in pts], [p[1] for p in pts])
edge = sorted(C["shell"])
shell = (y > up(edge, z)) & (z > edge[0][0])
if C["roof"]:
    top, drop, front = C["roof"]
    shell |= (z > np.maximum(top - drop * ax, edge[-1][0])) & (y > front)
head = C["head"](y, z)
if STAGE == "baby":
    shell &= ~head
else:
    head &= ~shell
tail = (y > C["tail"][0]) & (z < C["tail"][1]) & (ax < C["tail"][2] + 0.1 * (z > C["tail"][1] * 0.8)) & ~shell
arm = (ax > up(C["arm"], z)) & (z < C["armtop"]) & (z > C["arm"][0][0] * 0.6) & ~shell & ~head
if "seam" in C:  # (height, front crease x y, back crease x y) read off slices: the arm lies outside the line between the creases
    t = np.array(C["seam"]).T
    xf, yf, xb, yb = (np.interp(z, t[0], c) for c in t[1:])
    line = xf + (y - yf) * (xb - xf) / (yb - yf) + np.maximum(y - yb, 0) * 1.2
    arm = (ax > line) & (z < C["armtop"]) & (z > C["arm"][0][0] * 0.6) & ~shell & ~head
(gx0, gz0), (gx1, gz1) = C["groin"]
leg = (ax > np.maximum(gx0 + (z - gz0) * (gx1 - gx0) / (gz1 - gz0), 0.04)) & (z < gz1) & (ax < C["legside"] + 0.02) & ~arm & ~shell & ~tail
sh, wr, tip = (np.array(C[k]) for k in ("sh", "wr", "tip"))
m = co * [1, 1, 1]
m[:, 0] = ax
axis = (tip - wr) / np.linalg.norm(tip - wr)
hand = arm & ((m - wr) @ axis > 0)
jaw = head & (z < C["jaw"][0]) & (y < C["jaw"][1])
foot = leg & (z < C["ankle"])

BONES = ["RootBone", "HipBone", "SpineBone", "HeadBone", "JawBone", "TailBone"] + [s + b for s in ("Left", "Right") for b in ("FrontLeg", "FrontFoot", "BackLeg", "BackFoot", "Wing1", "Wing2")]
W = np.zeros((len(co), 18))
name = np.where(z > C["waist"], "SpineBone", "HipBone").astype(object)
side = np.where(x > 0, "Left", "Right")
for mask, bone in ((leg, "BackLeg"), (foot, "BackFoot"), (arm, "FrontLeg"), (hand, "FrontFoot")):
    name[mask] = [s + bone for s in side[mask]]
name[tail], name[head], name[jaw], name[shell] = "TailBone", "HeadBone", "JawBone", "SpineBone"
links = [[] for _ in co]
for e in me.edges:
    a, b = e.vertices
    links[a].append(b), links[b].append(a)
for _ in range(6):  # every bone owns one connected patch; loose patches join their neighbour
    moved, seen = 0, np.zeros(len(co), bool)
    patches = {}
    for i in range(len(co)):
        if not seen[i]:
            stack, part = [i], []
            seen[i] = True
            while stack:
                a = stack.pop()
                part.append(a)
                for b in links[a]:
                    if not seen[b] and name[b] == name[i]:
                        seen[b] = True
                        stack.append(b)
            patches.setdefault(name[i], []).append(part)
    for n, parts in patches.items():
        for part in sorted(parts, key=len)[:-1]:
            around = [name[b] for a in part for b in links[a] if name[b] != n]
            if around:
                name[part] = max(set(around), key=around.count)
                moved += len(part)
    print("LOOSE", moved)
    if not moved:
        break
shell = shell & (name == "SpineBone")

# ---------------------------------------------------------------- free the arm from the ribs
caps = None
if "pit" in C:  # the generated skin joins arm and side far below the armpit: cut it there and close both sides
    is_arm = np.array(["Front" in str(n) for n in name])
    bm = bmesh.new()
    bm.from_mesh(me)
    src, own = bm.verts.layers.int.new("src"), bm.faces.layers.int.new("own")
    for v in bm.verts:
        v[src] = v.index
    for f in bm.faces:
        f[own] = 1 + (sum(is_arm[v.index] for v in f.verts) >= 2)
    was_open = sum(len(e.link_faces) == 1 for e in bm.edges)
    cut = [e for e in bm.edges if len(e.link_faces) == 2 and e.link_faces[0][own] != e.link_faces[1][own] and min(v.co.z for v in e.verts) < C["pit"]]
    rim = {v[src] for e in cut for v in e.verts}
    bmesh.ops.split_edges(bm, edges=cut)
    loose = {1: [], 2: []}
    for e in bm.edges:
        if len(e.link_faces) == 1 and all(v[src] in rim for v in e.verts):
            loose[e.link_faces[0][own]].append(e)
    made = []
    for who, edges in loose.items():
        left = set(edges)
        while left:
            e = left.pop()
            path = list(e.verts)
            for end in (0, 1):
                while True:
                    tip_v = path[-1]
                    nxt = next((g for g in tip_v.link_edges if g in left), None)
                    if nxt is None:
                        break
                    left.discard(nxt)
                    path.append(nxt.other_vert(tip_v))
                path.reverse()
            if path[0] == path[-1]:
                path.pop()
            if len(path) < 3:
                continue
            closed = path[0] in {g.other_vert(path[-1]) for g in path[-1].link_edges if len(g.link_faces) == 1}
            for _ in range(5):  # a clean edge instead of the triangles' teeth; both sides move alike, so the pose at rest stays closed
                spot = [v.co.copy() for v in path]
                for k in range(0 if closed else 1, len(path) - (0 if closed else 1)):
                    path[k].co = spot[k] * 0.5 + (spot[k - 1] + spot[(k + 1) % len(path)]) * 0.25
            f = bm.faces.new(path)
            f[own] = who
            made.append(f)
    print("CUT", len(cut), "edges, caps", [len(f.verts) for f in made])
    made = bmesh.ops.triangulate(bm, faces=made, quad_method="BEAUTY", ngon_method="BEAUTY")["faces"]
    for f in made:
        f.material_index, f.smooth = 1, True
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    for f in made:
        for e in f.edges:
            e.smooth = len(e.link_faces) == 2 and e.calc_face_angle(0) < math.radians(42)
    bm.verts.ensure_lookup_table()
    old = [v[src] for v in bm.verts]
    new = [name[i] for i in old]
    for v in bm.verts:
        kinds = {f[own] for f in v.link_faces}
        if v[src] in rim and len(kinds) == 1:
            want = kinds == {2}
            if is_arm[v[src]] != want:  # a copy on the other side of the cut goes with its new neighbours
                near_names = [name[o[src]] for f in v.link_faces for o in f.verts if is_arm[o[src]] == want]
                new[v.index] = max(set(near_names), key=near_names.count) if near_names else (("Left" if v.co.x > 0 else "Right") + "FrontLeg" if want else "SpineBone")
    print("OPEN EDGES before", was_open, "after", sum(len(e.link_faces) != 2 for e in bm.edges))
    bm.to_mesh(me)
    bm.free()
    name = np.array(new, dtype=object)
    head, jaw, shell = head[old], jaw[old], shell[old] & (name == "SpineBone")
    co = np.array([v.co for v in me.vertices])
    x, y, z, ax = co[:, 0], co[:, 1], co[:, 2], np.abs(co[:, 0])
    W = np.zeros((len(co), 18))
    from mathutils.bvhtree import BVHTree
    caps = BVHTree.FromPolygons([v.co for v in me.vertices], [list(p.vertices) for p in me.polygons if p.material_index == 1])
hand = np.array([str(n).endswith("FrontFoot") for n in name])
for i, n in enumerate(name):
    W[i, BONES.index(n)] = 1
pin = shell | hand
if STAGE == "baby":
    pin |= head & ~jaw & (z > 1.45)
hard = W.copy()
E = np.array([e.vertices for e in me.edges])
near = np.zeros(len(co))
np.add.at(near, E[:, 0], 1)
np.add.at(near, E[:, 1], 1)
for _ in range(4):  # soften the borders, the shell and the claws stay solid
    s = np.zeros_like(W)
    np.add.at(s, E[:, 0], W[E[:, 1]])
    np.add.at(s, E[:, 1], W[E[:, 0]])
    W = 0.5 * W + 0.5 * s / np.maximum(near, 1)[:, None]
    W[pin] = hard[pin]
order = np.argsort(-W, 1)[:, 4:]
np.put_along_axis(W, order, 0, 1)
W /= W.sum(1, keepdims=True)
print("OWNERS", {b: int((name == b).sum()) for b in BONES if (name == b).any()})

# ---------------------------------------------------------------- paint
kit.unwrap([ob], margin=0.003, angle=60)
views = body.body_views(STAGE, [ob])
fy = lambda px, pz, r: float(co[(np.abs(x - px) < r) & (np.abs(z - pz) < r), 1].min())
core_y = fy(0, C["core"][0], 0.12 * H / 2.5)
ex, ez, er = C["eyes"]
mouth_y = fy(0, C["mouth"], 0.08 * H / 2.5)
glows = [(0, core_y, C["core"][0], C["core"][1], "ice"), (0, 0, C["crest"][0], C["crest"][1], "cyan"), (0, 0, H / 2, H, "faint")]
glows += [(s * ex, fy(s * ex, ez, 0.08), ez, er, "amber") for s in (1, -1)]
blue = lambda c: c[:, 2] - c[:, 0] > 0.20
if STAGE == "grown":  # the side pictures hold the two small shell crystals further forward than the front and back ones do
    kit.ONLY.append((lambda p: (np.abs(p[:, 0]) > 0.36) & (p[:, 2] > 2.86) | (p[:, 1] < 0.12) & (p[:, 2] > 2.9), ("front", "back")))
    kit.REPAIR.append(lambda p, c: (blue(c) | (c.max(1) < 0.80)) & (p[:, 2] > 2.86) & (p[:, 1] < 0.10))
if STAGE == "baby":
    tipy = float(co[np.argmax(z), 1])
    kit.REPAIR.append(lambda p, c: blue(c) & (p[:, 2] > 1.9) & (np.hypot(p[:, 0], p[:, 1] - tipy + 0.03) > 0.21 - (p[:, 2] - 2.22) * 0.3))
if STAGE != "baby":  # the eyes come from the front picture alone; mixed with the side ones they blur
    kit.ONLY.append((lambda p: (np.abs(p[:, 0]) < 0.09 * H) & (np.abs(p[:, 2] - ez - 0.015 * H) < 0.035 * H) & (p[:, 1] < fy(ex, ez, 0.08) + 0.10 * H), ("front",)))
hx, hy = float(ax[head].max()) + 0.05, float(y[head].max()) + 0.05
kit.REPAIR.append(lambda p, c: (c.max(1) < 0.21) & ~((np.abs(p[:, 0]) < hx) & (p[:, 1] < hy) & (p[:, 2] > float(z[head].min()) - 0.05) & (p[:, 2] < (9 if STAGE == "baby" else ez + 0.05 * H))))

near_vertex = KDTree(len(co))
for i, q in enumerate(co):
    near_vertex.insert(q, i)
near_vertex.balance()


def tail_paint(p):
    """The tail hangs lower than in the side pictures, so it gets painted navy scales instead of whatever lies behind it there."""
    d = np.array(C["tail1"]) - C["tail0"]
    t = (p - C["tail0"]) @ d / (d @ d)
    up = np.zeros_like(p)
    up[:, 2] = np.clip((p[:, 2] - (C["tail0"][2] + t * d[2])) / (0.06 * H), -1, 1)
    c = kit.paint(p, up, np.full(len(p), kit.NAMES.index("tail")), H)[0]
    c *= (0.72 + 0.28 * np.clip(np.abs((t * 6) % 1 - 0.5) * 6, 0, 1))[:, None] * 1.15
    own = np.array([name[near_vertex.find(q)[1]] == "TailBone" for q in p])
    mask = own & (t > 0.05)
    if caps:  # the new skin in the armpit: the same navy, darker toward the fold
        inner = np.array([caps.find_nearest(q, 0.012)[0] is not None for q in p])
        n = kit.noise(p, 9, 3)[:, None]
        c[inner] = (kit.hexc("26365F") * (0.75 + 0.5 * n))[inner]
        mask |= inner
    return c, mask


kit.CUSTOM[NAME] = tail_paint
col, emi = kit.bake([([ob], views, [])], 1024, H, glows)
me.polygons.foreach_set("material_index", [0] * len(me.polygons))
me.materials.clear()
me.materials.append(lib.material("CC_" + LABEL, lib.image(NAME + "_Color", col, C["folder"]), lib.image(NAME + "_Emissive", emi, C["folder"])))

# ---------------------------------------------------------------- rig, feet centred on the origin
dy = (co[z < 0.04 * H, 1].min() + co[z < 0.04 * H, 1].max()) / 2
me.transform(Matrix.Translation((0, -dy, 0)))
P = lambda p, s=1: (p[0] * s, p[1] - dy, p[2])
bones = [("RootBone", (0, 0, 0), (0, 0, C["hip"][2] * 0.4), None), ("HipBone", P(C["hip"]), P(C["spine"]), "RootBone"), ("SpineBone", P(C["spine"]), P(C["neck"]), "HipBone"),
         ("HeadBone", P(C["neck"]), P(C["crown"]), "SpineBone"), ("JawBone", P(C["jawb"]), P(C["chin"]), "HeadBone"), ("TailBone", P(C["tail0"]), P(C["tail1"]), "HipBone")]
bx, by, bz = 0.10 * H / 2.5, C["spine"][1] + 0.12 * H / 2.5, C["sh"][2]
for s, q in (("Left", 1), ("Right", -1)):
    bones += [(s + "FrontLeg", P(C["sh"], q), P(C["wr"], q), "SpineBone"), (s + "FrontFoot", P(C["wr"], q), P(C["tip"], q), s + "FrontLeg"),
              (s + "BackLeg", P(C["le"], q), P(C["an"], q), "HipBone"), (s + "BackFoot", P(C["an"], q), P(C["toe"], q), s + "BackLeg"),
              (s + "Wing1", P((bx, by, bz), q), P((bx * 2, by + bx, bz), q), "SpineBone"), (s + "Wing2", P((bx * 2, by + bx, bz), q), P((bx * 3, by + bx * 2, bz), q), s + "Wing1")]
rig = kit.armature("Master_Quadruped", bones)
assert [b[0] for b in bones] == BONES and len(rig.data.bones) == 18
for b in BONES:
    ob.vertex_groups.new(name=b)
for i, row in enumerate(W):
    for k in np.nonzero(row > 0.004)[0]:
        ob.vertex_groups[BONES[k]].add([i], float(row[k]), "REPLACE")
kit.bind(ob, rig)
grip = tuple(wr + (tip - wr) * 0.75)
atts = [lib.empty(n, p, rig, b) for n, p, b in (
    ("GroundAttachment", (0, 0, 0), "RootBone"), ("ChestAttachment", (0, core_y - dy, C["core"][0]), "SpineBone"), ("MouthAttachment", (0, mouth_y - dy - 0.04, C["mouth"]), "JawBone"),
    ("LeftHandAttachment", P(grip), "LeftFrontFoot"), ("RightHandAttachment", P(grip, -1), "RightFrontFoot"))]
pts = np.array([v.co for v in me.vertices])
print("TOTAL", lib.tris([ob]), "SIZE", np.ptp(pts, axis=0).round(3), "LOW", pts.min(0).round(3), "BONES", len(rig.data.bones), "MOUTH", round(mouth_y - dy, 2))
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(lib.ROOT, C["folder"], NAME + ".blend"))
lib.export_fbx(os.path.join(lib.ROOT, C["folder"], NAME + ".fbx"), [rig, ob] + atts)
c = (pts.min(0) + pts.max(0)) / 2
lib.preview(os.path.join(lib.ROOT, C["folder"], "preview"), (c[0], c[1], H / 2), max(H, float(np.ptp(pts, axis=0)[:2].max())), views=("front", "right", "back", "left", "iso"), res=700)
