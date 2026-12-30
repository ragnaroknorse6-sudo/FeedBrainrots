"""Preview helper: every frame of the paced clips as a mesh for the effect simulator, and where the attachments are.
blender -b <Stage>.blend --python pose.py -- <Creature> <Stage> <Clip[:every nth frame],...> [u,v]
u,v: a texel to paint parts that have no texture coordinates of their own (Drakino Apex gold: 0.0884,0.5425)
Meshes go to the simulator only (pv_...). Tracks: vfx/tracks60/<Stage>_<Clip>.json, new = 60 FPS, drawn = the 30 FPS sheet.
Axes: creature front (Blender -Y) becomes Roblox -Z, Blender +Z becomes +Y."""
import json
import sys
from pathlib import Path

import bpy

SIM = Path.home() / ".claude/skills/roblox-vfx/sim/meshes"
who, stage, jobs, *flat = sys.argv[sys.argv.index("--") + 1:]
FLAT = "vt " + (flat[0].replace(",", " ") if flat else "0 0")
out = Path(__file__).resolve().parent.parent / who / "vfx/tracks60"
out.mkdir(parents=True, exist_ok=True)
scene = bpy.context.scene
rig = next(o for o in scene.objects if o.type == "ARMATURE")
rig.animation_data_create()


def play(name):
    a = bpy.data.actions[name]
    rig.animation_data.action = a
    if rig.animation_data.action_slot is None:
        rig.animation_data.action_slot = a.slots[0]
    return int(round(a.frame_range[1]))


def spots(n):
    track = {}
    for f in range(1, n + 1):
        scene.frame_set(f)
        dg = bpy.context.evaluated_depsgraph_get()
        for o in scene.objects:
            if o.type == "EMPTY":
                v = o.evaluated_get(dg).matrix_world.translation
                track.setdefault(o.name.replace("Attachment", ""), []).append([round(float(x), 3) for x in (-v[0], v[2], v[1])])
    return track


for job in jobs.split(","):
    clip, nth = job.split(":")[0], int((job + ":1").split(":")[1])
    data = {"nth": nth, "drawn": spots(play(f"{who}_{stage}_{clip}_30"))}
    n = play(f"{who}_{stage}_{clip}")
    data["new"] = spots(n)
    data["meshes"] = []
    for f in range(1, n + 1, nth):
        scene.frame_set(f)
        dg = bpy.context.evaluated_depsgraph_get()
        lines, uvl, faces, lo, hi, base, ub = [], [], [], [9e9] * 3, [-9e9] * 3, 1, 1
        for o in scene.objects:
            if o.type != "MESH" or o.hide_render:
                continue
            e = o.evaluated_get(dg)
            m = e.to_mesh()
            w = e.matrix_world
            for v in m.vertices:
                c = w @ v.co
                p = (-c[0], c[2], c[1])
                for i in range(3):
                    lo[i], hi[i] = min(lo[i], p[i]), max(hi[i], p[i])
                lines.append("v %.3f %.3f %.3f" % p)
            layer = m.uv_layers.active
            uvl += ["vt %.4f %.4f" % tuple(u.uv) for u in layer.data] if layer else [FLAT] * len(m.loops)
            faces += ["f " + " ".join(f"{base + m.loops[i].vertex_index}/{ub + i}" for i in p.loop_indices) for p in m.polygons]
            base, ub = base + len(m.vertices), ub + len(m.loops)
            e.to_mesh_clear()
        name = f"pv_{who}_{stage}_{clip}_{f:03d}"
        (SIM / f"{name}.obj").write_text("\n".join(lines + uvl + faces) + "\n")
        data["meshes"].append([name, [round((h + l) / 2, 4) for l, h in zip(lo, hi)], [round(h - l, 4) for l, h in zip(lo, hi)]])
    (out / f"{stage}_{clip}.json").write_text(json.dumps(data))
    print("POSED", who, stage, clip, len(data["meshes"]))
