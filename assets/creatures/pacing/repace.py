"""Rebuild every clip of a finished stage at 60 FPS on the timing in pace.py, then export the FBX files again.
blender -b <Stage>.blend --python repace.py -- <Creature>_<Stage>

The drawn 30 FPS clips stay in the .blend as <name>_30, so this can run again after a timing change. Tails, wings and heads
follow on a spring, so they trail behind the body and settle after it stops. The body never goes lower than it did before."""
import math
import os
import sys

import bpy
import numpy as np
from mathutils import Euler, Quaternion, Vector

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pace

NAME = sys.argv[sys.argv.index("--") + 1]
FOLDER = os.path.dirname(bpy.data.filepath)
scene = bpy.context.scene
rig = next(o for o in scene.objects if o.type == "ARMATURE")
rig.animation_data_create()
SPRING = {"TailBone": (2.6, 0.42), "HeadBone": (5.5, 0.62), "LeftWing2": (3.2, 0.5), "RightWing2": (3.2, 0.5), "LeftWing1": (5.0, 0.65), "RightWing1": (5.0, 0.65)}
BONES = [b.name for b in rig.data.bones]

PTS = {}
for o in scene.objects:
    if o.type == "MESH" and o.vertex_groups:
        names = {g.index: g.name for g in o.vertex_groups}
        for v in o.data.vertices:
            if v.groups:
                PTS.setdefault(names[max(v.groups, key=lambda g: g.weight).group], []).append((*(o.matrix_world @ v.co), 1))
PTS = {b: np.array(p) for b, p in PTS.items() if b in BONES}


def use(action):
    rig.animation_data.action = action
    if rig.animation_data.action_slot is None:
        rig.animation_data.action_slot = action.slots[0]


def lowest():
    return min(float((p @ np.array(rig.pose.bones[b].matrix @ rig.data.bones[b].matrix_local.inverted()).T)[:, 2].min()) for b, p in PTS.items())


def curves(action):
    """(bone, kind, axis) -> fcurve"""
    out = {}
    for c in action.layers[0].strips[0].channelbags[0].fcurves:
        bone, kind = c.data_path.split('"')[1], c.data_path.rsplit(".", 1)[1]
        out[(bone, kind, c.array_index)] = c
    return out


def spring(x, hz, damp, loop):
    """x: rotations as rows (w, x, y, z). A loop is run until it repeats itself."""
    w, dt, sub = 2 * math.pi * hz, 1 / pace.FPS, 4
    pos, vel = x[0].copy(), np.zeros(4)
    for _ in range(4 if loop else 1):
        out = []
        for goal in x:
            goal = goal if goal @ pos >= 0 else -goal
            for _ in range(sub):
                vel += (w * w * (goal - pos) - 2 * damp * w * vel) * dt / sub
                pos = pos + vel * dt / sub
            out.append(pos.copy())
    out = np.array(out)
    if not loop:  # a move ends exactly in its last pose
        n = len(x)
        k = np.clip((np.arange(n) - 0.8 * n) / (0.2 * n - 1), 0, 1)[:, None]
        near = np.where((out * x).sum(1, keepdims=True) < 0, -x, x)
        out = out + (near - out) * k * k * (3 - 2 * k)
    return out / np.linalg.norm(out, axis=1, keepdims=True)


def smooth(rows, times, loop):
    """Catmull-Rom through the drawn rows; a loop is closed with its own rows."""
    n = len(rows)
    full = np.concatenate([rows[-3:], rows, rows[:4]] if loop else [rows[:1]] * 3 + [rows] + [rows[-1:]] * 4)
    out = []
    for f in times:
        i = min(max(int(math.floor(f)) + 2, 1), len(full) - 3)
        u = f - (i - 2)
        q = full[i - 1:i + 3].copy()
        if q.shape[1] == 4:
            for k in (0, 2, 3):
                if q[k] @ q[1] < 0:
                    q[k] = -q[k]
        a, b, c, d = q
        v = 0.5 * (2 * b + (c - a) * u + (2 * a - 5 * b + 4 * c - d) * u * u + (3 * b - a - 3 * c + d) * u ** 3)
        out.append(v / np.linalg.norm(v) if len(v) == 4 else v)
    return np.array(out)


scene.render.fps = 30
made = []
sources = {}
for a in list(bpy.data.actions):
    clip = a.name[len(NAME) + 1:]
    if a.name.startswith(NAME) and clip in pace.PACE and NAME + "_" + clip + "_30" not in bpy.data.actions:
        a.name = f"{NAME}_{clip}_30"
for a in list(bpy.data.actions):
    if a.name.endswith("_30"):
        sources[a.name[len(NAME) + 1:-3]] = a
    else:
        bpy.data.actions.remove(a)

for clip in pace.PACE:
    if clip not in sources:
        continue
    src, loop, n, at = sources[clip], clip in pace.LOOPS, pace.frames(clip), pace.drawn(clip)
    use(src)
    last = int(round(src.frame_range[1]))
    low0 = 9
    for f in range(1, last + 1):
        scene.frame_set(f)
        low0 = min(low0, lowest())
    fc = curves(src)
    data, turned = {}, {}
    times = [at(i / pace.FPS) for i in range(n)]
    for bone in {k[0] for k in fc}:
        if (bone, "location", 0) in fc:
            data[(bone, "location")] = smooth(np.array([[fc[(bone, "location", x)].evaluate(f) for x in range(3)] for f in range(1, last + 1)]), times, loop)
        rows = np.array([tuple(Euler([fc[(bone, "rotation_euler", x)].evaluate(f) for x in range(3)]).to_quaternion()) for f in range(1, last + 1)])
        big = 2 * math.acos(min(1, float(np.abs((rows[1:] * rows[:-1]).sum(1)).min())))
        v = smooth(rows, times, loop)
        if bone in SPRING and big < math.radians(40):  # a spinning key or head keeps its own beat
            v = spring(v, *SPRING[bone], loop)
        turned[bone] = v
        e, out = None, []
        for q in v:
            e = Quaternion(q).to_euler("XYZ", e) if e else Quaternion(q).to_euler("XYZ")
            out.append(tuple(e))
        data[(bone, "rotation_euler")] = np.array(out)
    act = bpy.data.actions.new(f"{NAME}_{clip}")
    act.use_fake_user = True
    use_slot = act.slots.new("OBJECT", rig.name)
    rig.animation_data.action, rig.animation_data.action_slot = act, use_slot
    lift, low1 = 0, 9
    rig.pose.bones["RootBone"].rotation_mode = "XYZ"
    q = rig.data.bones["RootBone"].matrix_local.to_quaternion().inverted()
    for i in range(n):
        for (bone, kind), v in data.items():
            setattr(rig.pose.bones[bone], kind, v[i])
        bpy.context.view_layer.update()
        z = lowest()
        if z < min(low0, 0) - 0.004:
            up = min(low0, 0) - z
            lift = max(lift, up)
            rig.pose.bones["RootBone"].location += q @ Vector((0, 0, up))
            z += up
        low1 = min(low1, z)
        for pb in rig.pose.bones:
            for kind in ("rotation_euler", "location"):
                if (pb.name, kind) in data or pb.name == "RootBone":
                    pb.keyframe_insert(kind, frame=i + 1)
    for m in src.pose_markers:
        act.pose_markers.new(m.name).frame = round(pace.second(clip, m.frame) * pace.FPS) + 1
    hit = next((m.frame for m in act.pose_markers if m.name == "TriggerVFX"), 0)
    angle = lambda a, b: math.degrees(2 * math.acos(min(1, abs(float(a @ b)))))
    jump = max((max(angle(a, b) for a, b in zip(v, v[1:])), k) for k, v in turned.items())
    seam = max(angle(v[0], v[-1]) for v in turned.values()) if loop else 0
    print(f"PACED {NAME} {clip:17} {n:4} frames {n / 60:.2f}s hit {(hit - 1) / 60 if hit else 0:.3f} | lowest {low0:+.3f} -> {low1:+.3f} lift {lift:.3f} | biggest step {jump[0]:.0f} deg {jump[1]} | last-to-first {seam:.1f}")
    made.append((act, n))

scene.render.fps = pace.FPS
out = os.path.join(FOLDER, "animations")
for act, n in made:
    use(act)
    scene.frame_start, scene.frame_end = 1, n
    bpy.ops.object.select_all(action="DESELECT")
    rig.select_set(True)
    bpy.context.view_layer.objects.active = rig
    bpy.ops.export_scene.fbx(filepath=os.path.join(out, act.name + ".fbx"), use_selection=True, global_scale=0.01, apply_unit_scale=True,
                             add_leaf_bones=False, bake_anim=True, bake_anim_use_all_actions=False, bake_anim_use_nla_strips=False, bake_anim_simplify_factor=0.0)
rig.animation_data.action = None
for pb in rig.pose.bones:
    pb.rotation_euler = pb.location = (0, 0, 0)
bpy.ops.wm.save_mainfile()
print("DONE", NAME, len(made))
