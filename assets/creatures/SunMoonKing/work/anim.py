"""Procedural animations for the Sun & Moon King rig. Run inside Blender after rig.py.

Poses are written in armature (world) axes: front is -Y, sun side -X, moon side +X.
+rx leans/nods forward, +ry tips toward the moon side, +rz turns toward the moon side.
Arms use two-bone IK in chest space, so wrist targets are all that needs authoring.
"""
import bpy, math
from mathutils import Vector, Quaternion, Matrix

FPS = 30
arm = bpy.data.objects["SunMoonKing_Rig"]
bones = arm.data.bones
TAU = math.tau
V = Vector

SIDES = {-1: "Sun", 1: "Moon"}
S = {s: V(bones[t + "UpperArm"].head_local) for s, t in SIDES.items()}
E = {s: V(bones[t + "LowerArm"].head_local) for s, t in SIDES.items()}
W = {s: V(bones[t + "Hand"].head_local) for s, t in SIDES.items()}


def smooth(a, b, x):
    t = min(max((x - a) / (b - a), 0.0), 1.0)
    return t * t * (3 - 2 * t)


def Q(rx=0.0, ry=0.0, rz=0.0):
    return (Matrix.Rotation(math.radians(rz), 3, "Z") @ Matrix.Rotation(math.radians(ry), 3, "Y")
            @ Matrix.Rotation(math.radians(rx), 3, "X")).to_quaternion()


def sin(phase, cycles=1.0, offset=0.0):
    return math.sin(TAU * (phase * cycles + offset))


class Pose:
    def __init__(self):
        self.loc, self.rot = {}, {}

    def set(self, bone, loc=None, rot=None):
        if loc is not None:
            self.loc[bone] = V(loc)
        if rot is not None:
            self.rot[bone] = rot


def solve_arm(pose, s, wrist, hand=None, pole=None):
    """Place the wrist (chest rest space). The hand stays level unless `hand` says otherwise."""
    tag = SIDES[s]
    l1, l2 = (E[s] - S[s]).length, (W[s] - E[s]).length
    to = V(wrist) - S[s]
    d = min(max(to.length, abs(l1 - l2) + 0.02), l1 + l2 - 0.002)
    axis = to.normalized()
    rest_axis = (W[s] - S[s]).normalized()
    if pole is None:
        pole = (E[s] - S[s]) - rest_axis * (E[s] - S[s]).dot(rest_axis)
    pole = V(pole)
    perp = (pole - axis * pole.dot(axis)).normalized()
    a = (l1 * l1 - l2 * l2 + d * d) / (2 * d)
    h = math.sqrt(max(0.0, l1 * l1 - a * a))
    elbow = S[s] + axis * a + perp * h
    end = S[s] + axis * d
    qu = (E[s] - S[s]).rotation_difference(elbow - S[s])
    ql = (W[s] - E[s]).rotation_difference(qu.inverted() @ (end - elbow))
    want = hand if hand is not None else Quaternion()
    pose.set(tag + "UpperArm", rot=qu)
    pose.set(tag + "LowerArm", rot=ql)
    pose.set(tag + "Hand", rot=(qu @ ql).inverted() @ want)
    return end - W[s]            # how far the wrist moved from rest


def arms(pose, offsets=None, targets=None, orb_extra=None, orb_rot=None, orb_park=None, park=0.0, **kw):
    """offsets: per side wrist offset from rest. Orbs follow the wrists (they live on the chest)."""
    for s, tag in SIDES.items():
        target = targets[s] if targets else W[s] + V(offsets[s] if offsets else (0, 0, 0))
        moved = solve_arm(pose, s, target, **{k: v[s] for k, v in kw.items()})
        loc = moved + V(orb_extra[s] if orb_extra else (0, 0, 0))
        if orb_park:
            rest = V(bones[tag + "Orb"].head_local)
            loc = loc.lerp(V(orb_park[s]) - rest, park)
        pose.set(tag + "Orb", loc=loc, rot=orb_rot[s] if orb_rot else Quaternion())


def hem(pose, front=0.0, back=0.0, sun=0.0, moon=0.0):
    """Positive values swing that part of the hem outward, in degrees."""
    pose.set("RobeFront", rot=Q(rx=-front))
    pose.set("RobeBack", rot=Q(rx=back))
    pose.set("RobeSun", rot=Q(ry=sun))
    pose.set("RobeMoon", rot=Q(ry=-moon))


# ------------------------------------------------------------------ the six clips
def idle(f, p):
    q = Pose()
    b = sin(p)
    q.set("Body", rot=Q(ry=0.8 * sin(p, 1, 0.25)))
    q.set("Chest", loc=(0, 0, 0.035 * b), rot=Q(rx=-1.6 * b))
    q.set("Head", loc=(0, 0, 0.02 * sin(p, 1, -0.08)), rot=Q(rx=2.0 * sin(p, 1, -0.16), ry=3.0 * sin(p, 1, 0.12)))
    q.set("Crown", loc=(0, 0, 0.02 * sin(p, 1, -0.22)))
    q.set("Stars", loc=(0, 0, 0.07 * sin(p, 2)), rot=Q(rz=10 * sin(p)))
    arms(q, offsets={-1: (0, 0, 0.07 * sin(p, 1, -0.1)), 1: (0, 0, 0.07 * sin(p, 1, 0.4))},
         orb_extra={-1: (0, 0, 0.07 * sin(p, 2)), 1: (0, 0, 0.07 * sin(p, 2, 0.5))},
         orb_rot={-1: Q(ry=360 * p), 1: Q(ry=9 * sin(p))})
    hem(q, front=1.2 * sin(p, 1, -0.2), back=1.2 * sin(p, 1, -0.3), sun=1.5 * sin(p, 1, -0.25),
        moon=1.5 * sin(p, 1, -0.25))
    return q


def walk(f, p):
    q = Pose()
    s = sin(p)
    bob = 0.5 - 0.5 * math.cos(TAU * 2 * p)
    q.set("Body", loc=(0.06 * s, 0, 0.07 * bob), rot=Q(rx=2, ry=4.5 * s, rz=3.5 * sin(p, 1, 0.25)))
    q.set("Chest", rot=Q(rx=1.2 * sin(p, 2, -0.1), rz=-3 * sin(p, 1, 0.25)))
    q.set("Head", rot=Q(rx=2 * sin(p, 2, -0.15), ry=-3.5 * s))
    q.set("Crown", loc=(0, 0, 0.025 * sin(p, 2, -0.3)), rot=Q(ry=-1.5 * sin(p, 1, -0.12)))
    q.set("Stars", loc=(-0.06 * sin(p, 1, -0.15), 0, 0.05 * sin(p, 2, -0.4)))
    for side, tag, ph in ((-1, "Sun", p), (1, "Moon", p + 0.5)):
        lift = max(0.0, -sin(ph))
        q.set(tag + "Foot", loc=(0, -0.24 * math.cos(TAU * ph), 0.2 * lift ** 1.3), rot=Q(rx=12 * lift))
    arms(q, offsets={-1: (0, 0.13 * math.cos(TAU * p), 0.04 * sin(p, 2, -0.2)),
                     1: (0, -0.13 * math.cos(TAU * p), 0.04 * sin(p, 2, -0.2))},
         orb_extra={-1: (0, 0, 0.06 * sin(p, 2, -0.35)), 1: (0, 0, 0.06 * sin(p, 2, -0.35))},
         orb_rot={-1: Q(ry=180 * p), 1: Q(ry=7 * sin(p, 1, -0.1))})
    hem(q, front=3 * sin(p, 2, -0.1), back=3 * sin(p, 2, -0.35), sun=5 * max(0, -sin(p, 1, -0.1)),
        moon=5 * max(0, sin(p, 1, -0.1)))
    return q


def run(f, p):
    q = Pose()
    s = sin(p)
    bob = 0.5 - 0.5 * math.cos(TAU * 2 * p)
    q.set("Body", loc=(0.04 * s, 0, 0.14 * bob), rot=Q(rx=9, ry=4 * s, rz=5 * sin(p, 1, 0.25)))
    q.set("Chest", rot=Q(rx=3 + 2.5 * sin(p, 2, -0.1), rz=-5 * sin(p, 1, 0.25)))
    q.set("Head", rot=Q(rx=-9 - 2 * sin(p, 2, -0.2), ry=-3 * s))
    q.set("Crown", loc=(0, 0.02, 0.05 * sin(p, 2, -0.33)), rot=Q(rx=-3 + 2 * sin(p, 2, -0.4)))
    q.set("Stars", loc=(0, 0.14, 0.07 * sin(p, 2, -0.45)))
    for side, tag, ph in ((-1, "Sun", p), (1, "Moon", p + 0.5)):
        lift = max(0.0, -sin(ph))
        q.set(tag + "Foot", loc=(0, -0.42 * math.cos(TAU * ph), 0.36 * lift ** 1.2), rot=Q(rx=26 * lift))
    c = math.cos(TAU * p)
    arms(q, offsets={-1: (-0.06, 0.25 + 0.30 * c, 0.05 + 0.10 * sin(p, 2, -0.2)),
                     1: (0.06, 0.25 - 0.30 * c, 0.05 + 0.10 * sin(p, 2, -0.2))},
         orb_extra={-1: (0, 0.10, 0.08 * sin(p, 2, -0.4)), 1: (0, 0.10, 0.08 * sin(p, 2, -0.4))},
         orb_rot={-1: Q(ry=360 * p), 1: Q(rx=-10, ry=8 * sin(p, 1, -0.1))})
    hem(q, front=-3 + 2 * sin(p, 2), back=15 + 6 * sin(p, 2, -0.2), sun=8 + 5 * sin(p, 2, -0.1),
        moon=8 + 5 * sin(p, 2, -0.1))
    return q


def eat(f, p):
    q = Pose()
    e = smooth(0, 16, f) * (1 - smooth(46, 60, f))
    chomping = smooth(14, 18, f) * (1 - smooth(45, 49, f))
    chomp = (0.5 - 0.5 * math.cos(TAU * (f - 18) / 9)) * chomping      # 3 bites
    q.set("Chest", rot=Q(rx=5 * e + 2 * chomp))
    q.set("Head", loc=(0, -0.05 * e, -0.02 * chomp), rot=Q(rx=10 * e + 7 * chomp, ry=4 * sin(p, 2) * e))
    # jaw: open while the food arrives, shut on each bite
    opened = e * (1 - chomp)
    jaw = V((0, 0.05, -0.09)) * opened + V((0, -0.09, 0.12)) * chomp
    q.set("Jaw", loc=jaw)
    q.set("Crown", loc=(0, 0, 0.02 * chomp))
    q.set("Stars", loc=(0, 0, 0.12 * e + 0.04 * chomp), rot=Q(rz=25 * e * sin(p)))
    mouth = {s: V((s * 0.36, -1.22, 2.93 - 0.03 * chomp)) for s in SIDES}
    targets = {s: W[s].lerp(mouth[s], e) + V((s * 0.35, -0.1, -0.1)) * math.sin(math.pi * e) for s in SIDES}
    arms(q, targets=targets,
         hand={s: Quaternion().slerp(Q(rx=-10, rz=-s * 40), e) for s in SIDES},
         pole={s: (s * 1.0, 0.1, -0.7) for s in SIDES} if e > 0.001 else {s: None for s in SIDES},
         orb_park={-1: (-1.78, -0.35, 4.15), 1: (1.78, -0.35, 4.05)}, park=e,
         orb_rot={-1: Q(ry=360 * p), 1: Q(ry=15 * sin(p, 2) * e)})
    hem(q, front=2 * chomp, back=2 * chomp)
    return q


def happy(f, p):
    q = Pose()
    e = smooth(0, 18, f) * (1 - smooth(57, 75, f))
    bounce = abs(sin(p, 2.0))
    sway = sin(p, 2.0)
    q.set("Body", loc=(0.11 * sway * e, 0, 0.12 * bounce * e), rot=Q(ry=6 * sway * e, rz=16 * sin(p) * e))
    q.set("Chest", rot=Q(rx=-6 * e))
    q.set("Head", rot=Q(rx=-9 * e, ry=9 * sin(p, 2, -0.08) * e))
    q.set("Crown", loc=(0, 0, 0.14 * e + 0.03 * sway * e), rot=Q(rz=14 * sin(p, 1, -0.1) * e))
    q.set("Stars", loc=(0, 0, 0.3 * e), rot=Q(rz=360 * smooth(0.04, 0.96, p)))
    up = {s: V((s * 1.60, -0.45, 3.52 + 0.10 * sin(p, 4, 0.25 * s))) for s in SIDES}
    targets = {s: W[s].lerp(up[s], e) + V((s * 0.18, -0.05, 0)) * math.sin(math.pi * e) for s in SIDES}
    arms(q, targets=targets,
         orb_extra={s: (s * (0.20 + 0.10 * math.cos(TAU * 2 * p)) * e, 0, (0.22 + 0.16 * sin(p, 2)) * e) for s in SIDES},
         orb_rot={-1: Q(ry=720 * smooth(0, 1, p)), 1: Q(ry=20 * sway * e)})
    for side, tag, ph in ((-1, "Sun", 0.0), (1, "Moon", 0.5)):
        tap = max(0.0, sin(p, 2.0, ph))
        q.set(tag + "Foot", loc=(0, 0, 0.14 * tap * e), rot=Q(rx=-10 * tap * e))
    flare = e * (6 + 4 * bounce)
    hem(q, front=flare * 0.6, back=flare, sun=flare, moon=flare)
    return q


def jump(f, p):
    q = Pose()
    u = min(max((f - 10) / 24.0, 0.0), 1.0)          # airtime: frames 10..34
    air = 4 * u * (1 - u)
    height = 1.3 * air
    crouch = math.sin(math.pi * min(max(f / 13.0, 0), 1)) ** 2 if f < 13 else 0.0
    land = math.sin(math.pi * min(max((f - 32) / 13.0, 0), 1)) ** 2
    low = max(crouch, land)
    q.set("Body", loc=(0, 0, height - 0.16 * low), rot=Q(rx=6 * low - 3 * air))
    q.set("Chest", rot=Q(rx=5 * low - 4 * air))
    q.set("Head", loc=(0, 0, -0.04 * low), rot=Q(rx=9 * low - 9 * air))
    q.set("Crown", loc=(0, 0, 0.16 * math.sin(math.pi * u) * u - 0.04 * land))
    q.set("Stars", loc=(0, 0, 0.3 * math.sin(math.pi * u) * u - 0.1 * air * (1 - u)))
    for tag in ("Sun", "Moon"):
        tuck = 0.22 * math.sin(math.pi * u)
        q.set(tag + "Foot", loc=(0, 0, height + tuck), rot=Q(rx=18 * math.sin(math.pi * u)))
    targets = {s: W[s] + V((s * 0.10, 0.05, 0.62 * air - 0.22 * low)) for s in SIDES}
    lag = 0.28 * math.sin(math.pi * u) * (u - 0.45)
    arms(q, targets=targets, orb_extra={s: (0, 0, lag - 0.06 * land) for s in SIDES},
         orb_rot={-1: Q(ry=360 * smooth(8, 38, f)), 1: Q(ry=12 * air)})
    flare = 17 * math.sin(math.pi * u) + 9 * land
    hem(q, front=flare * 0.7, back=flare, sun=flare, moon=flare)
    return q


CLIPS = {  # name: (frames, loops, function)
    "Idle": (120, True, idle), "Walk": (42, True, walk), "Run": (27, True, run),
    "Eat": (60, False, eat), "Happy": (75, False, happy), "Jump": (45, False, jump),
}

# ------------------------------------------------------------------ bake to actions
for a in list(bpy.data.actions):
    bpy.data.actions.remove(a)
for scene in bpy.data.scenes:
    scene.render.fps = FPS
arm.animation_data_create()
rest = {b.name: b.matrix_local.to_quaternion() for b in bones}
for pb in arm.pose.bones:
    pb.rotation_mode = "QUATERNION"

for name, (frames, loops, fn) in CLIPS.items():
    action = bpy.data.actions.new(name)
    action.use_fake_user = True
    arm.animation_data.action = action
    previous = {}
    for f in range(frames + 1):
        pose = fn(f, f / frames)
        for pb in arm.pose.bones:
            if pb.name == "Root":
                continue
            r = rest[pb.name]
            q = r.inverted() @ pose.rot.get(pb.name, Quaternion()) @ r
            if pb.name in previous and q.dot(previous[pb.name]) < 0:
                q.negate()
            previous[pb.name] = q.copy()
            pb.rotation_quaternion = q
            pb.location = r.inverted() @ pose.loc.get(pb.name, V((0, 0, 0)))
            pb.keyframe_insert("rotation_quaternion", frame=f, group=pb.name)
            pb.keyframe_insert("location", frame=f, group=pb.name)

arm.animation_data.action = bpy.data.actions["Idle"]
sc = bpy.data.scenes["Scene"]
sc.frame_start, sc.frame_end = 0, 120
sc.frame_set(0)
result = {"actions": {a.name: list(a.frame_range) for a in bpy.data.actions}}
