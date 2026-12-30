"""Real 3D pieces for the Orrery Forgemaster effects: gears, bolt, nut, tongue-shaped plate.
Also poses the Apex for the previews (one mesh per frame of a clip; previews only, never shipped).
blender -b [Stage4_Apex/...blend] --python make_meshes.py -- parts | cut <hammer|egg> | pose <Stage> <Clip[:nth],Clip...>
Axes: robot front (Blender -Y) becomes Roblox -Z, Blender +Z becomes +Y."""
import json
import math
import os
import sys
from pathlib import Path

import bmesh
import bpy

HERE = Path(__file__).resolve().parent
SIM = Path.home() / ".claude/skills/roblox-vfx/sim/meshes"
args = sys.argv[sys.argv.index("--") + 1:]
BOX = HERE / "meshes.json"
box = {k: v for k, v in (json.loads(BOX.read_text()) if BOX.exists() else {}).items() if not k.startswith("ofprev_")}


def write_obj(name, verts, faces, uvs, keep=True):
    """verts in Blender axes; faces = lists of (vertex, uv) index pairs."""
    pts = [(-x, z, y) for x, y, z in verts]
    lo = [min(p[i] for p in pts) for i in range(3)]
    hi = [max(p[i] for p in pts) for i in range(3)]
    lines = [f"v {p[0]:.5f} {p[1]:.5f} {p[2]:.5f}" for p in pts] + [f"vt {u:.5f} {v:.5f}" for u, v in uvs]
    lines += ["f " + " ".join(f"{a + 1}/{b + 1}" for a, b in f) for f in faces]
    text = "\n".join(lines) + "\n"
    (SIM / f"{name}.obj").write_text(text)
    if keep:
        (HERE / "meshes" / f"{name}.obj").write_text(text)
    box[name] = {"size": [round(h - l, 4) for l, h in zip(lo, hi)], "centre": [round((h + l) / 2, 4) for l, h in zip(lo, hi)],
                 "tris": sum(len(f) - 2 for f in faces)}


def from_bm(name, bm):
    """Flat faces, box-projected UVs."""
    bm.normal_update()
    bm.verts.ensure_lookup_table()
    verts, faces, uvs = [], [], []
    for f in bm.faces:
        n, row = f.normal, []
        a = max(range(3), key=lambda i: abs(n[i]))
        for v in f.verts:
            c = v.co
            u = [(c.y, c.z), (c.x, c.z), (c.x, c.y)][a]
            uvs.append((u[0] * 0.5 + 0.5, u[1] * 0.5 + 0.5))
            verts.append(tuple(c))
            row.append((len(verts) - 1, len(uvs) - 1))
        faces.append(row)
    write_obj(name, verts, faces, uvs)
    print(name, box[name])


def gear(name, teeth, spokes, thick, hub=0.3, rim=0.66, root=0.82):
    """Gear lying flat (axis up), radius 1: rim with bevelled teeth, spokes, hub ring."""
    bm = bmesh.new()

    def ring(outer, inner, h):
        n = len(outer)
        top = [bm.verts.new((x, y, h)) for x, y in outer], [bm.verts.new((x, y, h)) for x, y in inner]
        bot = [bm.verts.new((x, y, -h)) for x, y in outer], [bm.verts.new((x, y, -h)) for x, y in inner]
        for i in range(n):
            j = (i + 1) % n
            bm.faces.new((top[0][i], top[0][j], top[1][j], top[1][i]))
            bm.faces.new((bot[0][j], bot[0][i], bot[1][i], bot[1][j]))
            bm.faces.new((bot[0][i], bot[0][j], top[0][j], top[0][i]))
            bm.faces.new((top[1][i], top[1][j], bot[1][j], bot[1][i]))

    outer, inner = [], []
    step = 2 * math.pi / teeth
    for i in range(teeth):
        for u, r in ((0.0, root), (0.42, root), (0.54, 1.0), (0.88, 1.0)):
            a = (i + u) * step
            outer.append((math.cos(a) * r, math.sin(a) * r))
            inner.append((math.cos(a) * rim, math.sin(a) * rim))
    ring(outer, inner, thick)
    circle = lambda r: [(math.cos(k * math.pi / 5) * r, math.sin(k * math.pi / 5) * r) for k in range(10)]
    ring(circle(hub), circle(hub * 0.45), thick * 1.5)
    for s in range(spokes):
        a = (s + 0.25) * 2 * math.pi / spokes
        d, p = (math.cos(a), math.sin(a)), (-math.sin(a), math.cos(a))
        q = [(r, w) for r, w in ((hub * 0.9, 0.12), (rim * 1.04, 0.085), (rim * 1.04, -0.085), (hub * 0.9, -0.12))]
        vs = [[bm.verts.new((d[0] * r + p[0] * w, d[1] * r + p[1] * w, h)) for r, w in q] for h in (thick * 0.6, -thick * 0.6)]
        bm.faces.new(vs[0][::-1]); bm.faces.new(vs[1])
        for i in range(4):
            j = (i + 1) % 4
            bm.faces.new((vs[0][i], vs[0][j], vs[1][j], vs[1][i]))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    from_bm(name, bm)


def bolt(name):
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, cap_ends=True, segments=6, radius1=0.5, radius2=0.44, depth=0.34)
    bmesh.ops.translate(bm, verts=bm.verts, vec=(0, 0, 0.55))
    r = bmesh.ops.create_cone(bm, cap_ends=True, segments=8, radius1=0.2, radius2=0.23, depth=1.0)
    bmesh.ops.translate(bm, verts=r["verts"], vec=(0, 0, -0.1))
    from_bm(name, bm)


def lathe(name, profile, seg=48):
    """Closed (radius, height) profile turned round the up axis."""
    bm = bmesh.new()
    rows = [[bm.verts.new((math.cos(i * 2 * math.pi / seg) * r, math.sin(i * 2 * math.pi / seg) * r, h)) for r, h in profile] for i in range(seg)]
    for i in range(seg):
        a, b = rows[i], rows[(i + 1) % seg]
        for k in range(len(profile)):
            j = (k + 1) % len(profile)
            bm.faces.new((a[k], b[k], b[j], a[j]))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    from_bm(name, bm)


def band(name, teeth):
    """The egg's thick gear band: a hoop of radius 1 with real teeth."""
    bm = bmesh.new()
    outer, step = [], 2 * math.pi / teeth
    for i in range(teeth):
        outer += [((i + u) * step, r) for u, r in ((0, 0.86), (0.42, 0.86), (0.54, 1.0), (0.88, 1.0))]
    rows = [[bm.verts.new((math.cos(a) * r, math.sin(a) * r, h)) for r, h in ((0.76, -0.12), (R, -0.12), (R, 0.12), (0.76, 0.12))] for a, R in outer]
    for i in range(len(rows)):
        a, b = rows[i], rows[(i + 1) % len(rows)]
        for k in range(4):
            bm.faces.new((a[k], b[k], b[(k + 1) % 4], a[(k + 1) % 4]))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    from_bm(name, bm)


def armour():
    """A curved steel plate, 2 wide and 3 high, and its brass frame with rivets. The outer face looks along -Y."""
    def slab(bm, x0, x1, z0, z1, d0, d1, seg=8, cut=0.0):
        def P(x, z, d):
            a = x * 0.62
            return (math.sin(a) * (1.7 + d), -math.cos(a) * (1.7 + d) + 1.7, z)
        grid = []
        for i in range(seg + 1):
            x = x0 + (x1 - x0) * i / seg
            e = max(0.0, abs(x) - (1 - cut)) if cut else 0
            grid.append([bm.verts.new(P(x, z, d)) for z, d in ((z0 + e, d0), (z0 + e, d1), (z1 - e, d1), (z1 - e, d0))])
        for a, b in zip(grid, grid[1:]):
            for k in range(4):
                bm.faces.new((a[k], b[k], b[(k + 1) % 4], a[(k + 1) % 4]))
        bm.faces.new(grid[0][::-1]); bm.faces.new(grid[-1])
        return P
    bm = bmesh.new()
    slab(bm, -1, 1, -1.5, 1.5, 0, 0.12, 12, 0.35)
    slab(bm, -0.55, 0.55, -1.0, 1.0, 0.12, 0.2, 6, 0.0)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    from_bm("of_plate", bm)
    bm = bmesh.new()
    for x0, x1, z0, z1 in ((-0.66, 0.66, 1.3, 1.56), (-0.66, 0.66, -1.56, -1.3), (-1.04, -0.84, -1.14, 1.14), (0.84, 1.04, -1.14, 1.14), (-0.07, 0.07, -1.3, 1.3)):
        P = slab(bm, x0, x1, z0, z1, -0.03, 0.24, 6 if x1 - x0 > 1 else 1)
    for x, z in ((-0.72, 1.2), (0.72, 1.2), (-0.72, -1.2), (0.72, -1.2), (-0.72, 0), (0.72, 0)):
        q = bmesh.ops.create_icosphere(bm, subdivisions=1, radius=0.11)
        bmesh.ops.translate(bm, verts=q["verts"], vec=P(x, z, 0.14))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    from_bm("of_plate_rim", bm)


def anvil():
    """A smith's anvil: feet, narrow waist, long face and a horn pointing left."""
    bm = bmesh.new()
    def loft(rings):
        rows = [[bm.verts.new(v) for v in r] for r in rings]
        for a, b in zip(rows, rows[1:]):
            for k in range(4):
                bm.faces.new((a[k], a[(k + 1) % 4], b[(k + 1) % 4], b[k]))
        bm.faces.new(rows[0][::-1]); bm.faces.new(rows[-1])
    box4 = lambda x0, x1, w, z: [(x0, -w, z), (x1, -w, z), (x1, w, z), (x0, w, z)]
    loft([box4(-1.0, 1.0, 0.75, 0), box4(-1.0, 1.0, 0.75, 0.3), box4(-0.55, 0.55, 0.42, 0.55), box4(-0.5, 0.5, 0.4, 0.95), box4(-1.05, 1.15, 0.62, 1.25), box4(-1.05, 1.5, 0.62, 1.4), box4(-1.05, 1.5, 0.62, 1.75)])
    loft([[(x, -w, z0), (x, w, z0), (x, w, z1), (x, -w, z1)] for x, w, z0, z1 in ((-1.05, 0.5, 1.27, 1.72), (-1.5, 0.36, 1.4, 1.72), (-1.95, 0.18, 1.56, 1.72), (-2.25, 0.03, 1.68, 1.73))])
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    from_bm("of_anvil", bm)


def cut(source):
    """Pieces of the creature itself, with its own texture: the Apex hammer, or the two egg halves."""
    for pb in next(o for o in bpy.context.scene.objects if o.type == "ARMATURE").pose.bones:
        pb.matrix_basis.identity()
    rig = next(o for o in bpy.context.scene.objects if o.type == "ARMATURE")
    if rig.animation_data:
        rig.animation_data.action = None
    bpy.context.view_layer.update()
    out = {}
    for o in bpy.context.scene.objects:
        if o.type != "MESH" or o.hide_render or (source == "hammer" and o.name != "ForgeHammer"):
            continue
        m = o.data
        W = [tuple(o.matrix_world @ v.co) for v in m.vertices]
        uv = m.uv_layers.active.data
        for p in m.polygons:
            z = sum(W[v][2] for v in p.vertices) / len(p.vertices)
            key = "of_hammer" if source == "hammer" else ("of_egg_top" if z > 1.5 else "of_egg_low")
            verts, faces, uvs = out.setdefault(key, ([], [], []))
            row = []
            for i in p.loop_indices:
                verts.append(W[m.loops[i].vertex_index]); uvs.append(tuple(uv[i].uv))
                row.append((len(verts) - 1, len(uvs) - 1))
            faces.append(row)
    for k, v in out.items():
        write_obj(k, *v)
        print(k, box[k])


def pose(stage, clip, nth):
    """One mesh per nth frame (previews only) and where the hands, chest, mouth and tool are on every frame."""
    scene = bpy.context.scene
    rig = next(o for o in scene.objects if o.type == "ARMATURE")
    a = next(a for a in bpy.data.actions if a.name.endswith("_" + clip))
    rig.animation_data_create()
    rig.animation_data.action = a
    if rig.animation_data.action_slot is None:
        rig.animation_data.action_slot = a.slots[0]
    tool = next((o for o in scene.objects if o.type == "MESH" and "Hammer" in o.name), None)
    head = None
    track = {}
    for f in range(1, int(a.frame_range[1]) + 1):
        scene.frame_set(f)
        dg = bpy.context.evaluated_depsgraph_get()
        spots = {o.name.replace("Attachment", ""): o.evaluated_get(dg).matrix_world.translation.copy() for o in scene.objects if o.type == "EMPTY"}
        verts, faces, uvs = [], [], []
        for o in scene.objects:
            if o.type != "MESH" or o.hide_render:
                continue
            e = o.evaluated_get(dg)
            m = e.to_mesh()
            base, ub = len(verts), len(uvs)
            verts += [tuple(e.matrix_world @ v.co) for v in m.vertices]
            uvs += [tuple(u.uv) for u in m.uv_layers.active.data]
            faces += [[(base + m.loops[i].vertex_index, ub + i) for i in p.loop_indices] for p in m.polygons]
            e.to_mesh_clear()
            if o == tool:
                hv = verts[base:]
                if head is None:  # the head is the wide end of the hammer
                    import numpy as np
                    P = np.array(hv); c = P.mean(0); ax = np.linalg.svd(P - c, full_matrices=False)[2][0]; q = (P - c) @ ax
                    wide = [np.linalg.norm((P[k] - c) - np.outer(q[k], ax), axis=1).max() for k in (q > np.percentile(q, 80), q < np.percentile(q, 20))]
                    span = (q.max() - q.min()) * 0.25
                    head = [int(i) for i in np.nonzero(q > q.max() - span if wide[0] > wide[1] else q < q.min() + span)[0]]
                spots["Tool"] = [sum(hv[i][k] for i in head) / len(head) for k in range(3)]
                spots["ToolLow"] = min((hv[i] for i in head), key=lambda v: v[2])
        for n, v in spots.items():
            track.setdefault(n, []).append([round(float(x), 3) for x in (-v[0], v[2], v[1])])
        if (f - 1) % nth == 0:
            write_obj(f"ofprev_{stage}_{clip}_{f:02d}", verts, faces, uvs, keep=False)
    (HERE / "tracks").mkdir(exist_ok=True)
    (HERE / "tracks" / f"{stage}_{clip}.json").write_text(json.dumps(track))
    print("TRACK", stage, clip, len(track["Chest"]), sorted(track))


if args[0] == "parts":
    gear("of_gear_a", 9, 4, 0.11)
    gear("of_gear_b", 12, 5, 0.1, hub=0.26, rim=0.68, root=0.84)
    bolt("of_bolt")
    band("of_band", 18)
    lathe("of_ring", [(0.955, -0.02), (1.0, -0.035), (1.0, 0.035), (0.955, 0.02)], 64)
    lathe("of_hoop", [(0.985, -0.01), (1.0, -0.01), (1.0, 0.01), (0.985, 0.01)], 64)
    armour()
    anvil()
    BOX.write_text(json.dumps(box, indent=0))
elif args[0] == "cut":
    cut(args[1])
    BOX.write_text(json.dumps(box, indent=0))
else:
    for job in args[2].split(","):
        pose(args[1], *job.split(":")[:1], int((job + ":1").split(":")[1]))
    (HERE / "tracks" / f"boxes_{args[1]}.json").write_text(json.dumps({k: v for k, v in box.items() if k.startswith(f"ofprev_{args[1]}_")}))
