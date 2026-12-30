"""Orrery Forgemaster effects, in the picked mix (2026-12-30): golden anvil for the hammer hits,
clockwork sky for the Ultimate and evolutions, cartoon clang for the small funny moments.

Shapes: gears, sparks and rings. Colours: white-hot, gold, amber; teal only as a small accent.
The creature stands at the origin on the floor and faces -Z.
Iron Bash starts with the Ability_Melee clip; its TriggerVFX marker is HIT (frame 8 of 30 fps).
Run: python build_orrery_set.py            (also writes a preview with the animated Apex and a target)
"""
import copy
import json
import math
import random
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(Path.home() / ".claude/skills/roblox-vfx/sim/effects"))
import fxprops  # noqa: E402
from fxlib import NR, NS, CS, C3, V3, E, FB4, STAR, PERP, PAR, TL, pe, att, part, mesh, sa, beam, grade, write  # noqa: E402
from fxmore import trail_kids  # noqa: E402
from fxprops import crater, debris  # noqa: E402

BOX = json.loads((HERE / "meshes.json").read_text())
fxprops.PROPS.update(BOX)
TRACK = json.loads((HERE / "track_Ability_Melee.json").read_text())
SPOTS = lambda stage, clip: json.loads((HERE / "tracks" / f"{stage}_{clip}.json").read_text())

WHITE = (1, 1, 1)
HOT = (1.0, 0.95, 0.72)
GOLD = (1.0, 0.62, 0.12)
AMBER = (1.0, 0.33, 0.03)
EMBER = (0.75, 0.16, 0.02)
SOOT = (0.09, 0.04, 0.02)
BRASS = (1.0, 0.7, 0.3)
TEAL = (0.12, 0.8, 0.72)
STONE = (0.5, 0.44, 0.4)
# spark_needle is drawn upright and VelocityParallel lays the picture's X axis along the travel, so turn it 90
ALONG = {**PAR, "Rotation": NR(90)}
SPHERE = E("ParticleEmitterShape.Sphere")
CYLINDER = E("ParticleEmitterShape.Cylinder")
SURFACE = E("ParticleEmitterShapeStyle.Surface")
STAGE = {"ground": "dark", "dummy": False, "brightness": "studio", "skyTop": "#1a1420", "skyBottom": "#5a4636"}


def show(t, at, name, value=0.0):
    t(at, do="set", target=name, prop="Transparency", value=value)


def fade(t, at, name, time, to=1):
    t(at, do="tween", target=name, prop="Transparency", to=to, time=time, style="Quad", dir="In")


def placed(name, mid, **kw):
    """A mesh that was modelled in world position."""
    return mesh(name, mid, BOX[mid]["centre"] + [0, 0, 0], BOX[mid]["size"], **kw)


def loose_gear(t, inst, name, mid, start, angle, far, high, k, at, end):
    """A brass gear thrown from start: one arc, one small bounce, a coin wobble, then it shrinks away.
    A thin see-through Neon copy keeps the brass from going brown in the dark."""
    size = [v * k for v in BOX[mid]["size"]]
    a = math.radians(angle)
    dx, dz = math.sin(a), -math.cos(a)
    along = lambda d, y: [round(start[0] + dx * d, 3), round(y, 3), round(start[2] + dz * d, 3)]
    fly, hop = 0.5 + high * 0.03, 0.24
    arc = [along(far * 0.8 * u, start[1] * (1 - u) + 0.3 * u + 4 * u * (1 - u) * (high - start[1] / 2)) for u in (0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1)]
    skip = [along(far * (0.8 + 0.2 * u), 0.3 + 4 * u * (1 - u) * 1.1) for u in (0, 0.25, 0.5, 0.75, 1)]
    rest = along(far, 0.24 + size[1] / 2)
    for n, g, extra in ((name, 1.0, dict(color=BRASS)), (name + "Glow", 1.05, dict(material="Neon", color=GOLD))):
        inst.append(mesh(n, mid, start + [0, 0, 0], [v * g for v in size], **extra))
        show(t, at, n, 0 if g == 1 else 0.84)
        t(at, do="path", target=n, points=arc, time=fly, style="Linear", dir="In", offset=[0, 0, 0, 25, 0, 90])
        t(at, do="spin", target=n, axis="Y", rate=620, time=fly + hop)
        t(at + fly, do="path", target=n, points=skip, time=hop, style="Linear", dir="In", offset=[0, 0, 0, 50, 0, 60])
        # a path holds the part when it ends, so the coin wobble is short paths too: ticks, like clockwork
        for j, tip in enumerate(([22, 0, -14], [-13, 0, 10], [7, 0, -5], [0, 0, 0])):
            y = rest[1] + size[0] * 0.5 * math.sin(math.radians(max(abs(v) for v in tip)))
            t(at + fly + hop + j * 0.055, do="path", target=n, points=[along(far + 0.08 * (j + u), y) for u in (0, 1)], time=0.05, style="Linear", dir="In",
              offset=[0, 0, 0] + tip)
        t(end, do="tween", target=n, prop="Size", to=[v * 0.05 for v in size], time=0.3, style="Back", dir="In")
        show(t, end + 0.3, n, 1)
    inst[-2]["children"].append(pe("Tail", Texture="sim:glow_soft", Lifetime=NR(0.14, 0.24), Speed=NR(0), Size=NS((0, 0.8 * k), (1, 0)),
                                   Color=CS((0, HOT), (0.4, GOLD), (1, EMBER)), LightEmission=1, Brightness=3))
    t.stream(at, f"{name}.Tail", 45, fly * 0.7)


# ---------------------------------------------------------------- the big shared pieces
def tint(tex, col, emis):
    return sa(tex, col, emis, col)


def nova(t, inst, n, pos, at, k=1.0, needles=26, up=40, fire=16, smoke=8, bolts=3, comic=False):
    """The whole hit: flash, burst with a dark twin, fireball, black smoke, lightning, needles, a spark fountain and falling drops."""
    heart = [
        pe("Flash", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.05), Speed=NR(0), Size=NS((0, 5 * k), (1, 9 * k)), Color=CS((0, WHITE), (1, GOLD)), LightEmission=1, Brightness=4, ZOffset=6),
        pe("Burst", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.32), Speed=NR(0), Size=NS((0, 6 * k), (1, 15 * k)), Rotation=NR(0, 360),
           Color=CS((0, HOT), (0.12, GOLD), (0.4, AMBER), (1, EMBER)), LightEmission=0, Brightness=8, ZOffset=3),
        pe("Dark", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.26), Speed=NR(0), Size=NS((0, 8 * k), (1, 17 * k)), Rotation=NR(0, 360), Color=CS((0, SOOT), (1, SOOT)),
           LightEmission=0, Brightness=3, ZOffset=0.5),
        pe("Bolt", Texture="sim:bolt_2x2", **STAR, Lifetime=NR(0.07, 0.13), Speed=NR(0), Size=NS((0, 7 * k, 2 * k), (1, 12 * k, 3 * k)), Rotation=NR(0, 360),
           Color=CS((0, HOT), (1, GOLD)), LightEmission=1, Brightness=6, ZOffset=4)]
    if comic:
        heart.append(pe("Clang", Texture="sim:of_clang_2x2", **STAR, Lifetime=NR(0.26), Speed=NR(0), Size=NS((0, 3 * k), (0.25, 11 * k), (0.8, 9.5 * k), (1, 1 * k)), Rotation=NR(-25, 25),
                        LightEmission=0, LightInfluence=0, Brightness=6, ZOffset=5))
    kids = [att("A", heart),
        pe("Needles", Texture="sim:spark_needle", **ALONG, Shape=SPHERE, Lifetime=NR(0.2, 0.46), Speed=NR(42 * k, 82 * k), Drag=5, Size=NS((0, 0.5), (0.25, 2.5 * k, 0.9 * k), (0.6, 1.7 * k, 0.5), (1, 0.1)),
           Squash=NS((0, 1.7), (1, 1.7)), Color=CS((0, GOLD), (0.4, (1, 0.45, 0.06)), (1, AMBER)), LightEmission=0.5, Brightness=4.5, ZOffset=2),
        pe("Fire", Texture="sim:fire_cel_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.35, 0.7), Speed=NR(9 * k, 24 * k), Drag=4, Acceleration=V3(0, 9, 0), Rotation=NR(0, 360), RotSpeed=NR(-90, 90),
           Size=NS((0, 1.6 * k), (0.3, 5 * k, 1.4 * k), (1, 1.2 * k)), Color=CS((0, GOLD), (0.18, (1, 0.45, 0.06)), (0.5, AMBER), (1, EMBER)), LightEmission=0, Brightness=7, ZOffset=1.5),
        pe("Smoke", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.8, 1.5), Speed=NR(6 * k, 15 * k), Drag=3, Acceleration=V3(0, 7, 0), Rotation=NR(0, 360), RotSpeed=NR(-40, 40),
           Size=NS((0, 2 * k), (1, 6.5 * k, 1.5 * k)), Color=CS((0, (0.5, 0.26, 0.12)), (0.4, (0.24, 0.16, 0.14)), (1, (0.14, 0.11, 0.12))), Transparency=NS((0, 0.45), (0.5, 0.65), (1, 1)),
           LightEmission=0, LightInfluence=0.1, Brightness=3, ZOffset=-1)]
    inst.append(part(n, list(pos) + [0, 0, 0], kids, size=(1.6 * k,) * 3, shape="Ball"))
    inst.append(part(n + "Sky", list(pos) + [0, 0, 0], [att("A", [
        pe("Up", Texture="sim:spark_needle", **ALONG, EmissionDirection=E("NormalId.Top"), SpreadAngle={"Vector2": [40, 40]}, Lifetime=NR(0.45, 1.0), Speed=NR(34 * k, 74 * k), Drag=2.2,
           Acceleration=V3(0, -46, 0), Size=NS((0, 2.4 * k, 0.8), (0.4, 1.5 * k, 0.5), (1, 0)), Squash=NS((0, 1.8), (1, 1.2)), Color=CS((0, HOT), (0.2, GOLD), (0.7, AMBER), (1, EMBER)),
           LightEmission=1, Brightness=4, ZOffset=1),
        pe("Drops", Texture="sim:glow_soft", EmissionDirection=E("NormalId.Top"), SpreadAngle={"Vector2": [65, 65]}, Lifetime=NR(0.8, 1.6), Speed=NR(16 * k, 46 * k), Drag=1,
           Acceleration=V3(0, -52, 0), Size=NS((0, 0.6, 0.2), (0.6, 0.42, 0.15), (1, 0)), Color=CS((0, HOT), (0.5, GOLD), (1, EMBER)), LightEmission=1, Brightness=9)])]))
    for c, m in (("Flash", 1), ("Burst", 1), ("Dark", 1)):
        t.emit(at, f"{n}.A.{c}", m)
    if comic:
        t.emit(at, f"{n}.A.Clang", 1)
    for i in range(bolts):
        t.emit(at + i * 0.07, f"{n}.A.Bolt", 2)
    for c, m, late in (("Needles", needles, 0), ("Fire", fire, 0.01), ("Smoke", smoke, 0.06)):
        if m:
            t.emit(at + late, f"{n}.{c}", m)
    if up:
        t.emit(at, f"{n}Sky.A.Up", up)
        t.emit(at + 0.08, f"{n}Sky.A.Up", up // 2)
        t.emit(at, f"{n}Sky.A.Drops", up)


def shock(t, inst, n, pos, at, width, dome=True, race=36, cols=(GOLD, AMBER), rings=2):
    """Floor: painted rings one after another, needles racing over the ground, rolling dust, and a dome of energy."""
    kids = []
    for i in range(rings):
        kids.append(pe(f"Ring{i}", Texture="sim:ring_paint_4x4", **FB4, **PERP, Lifetime=NR(0.42 + i * 0.1), Size=NS((0, width * 0.2), (1, width * (1 - 0.22 * i))),
                       Color=CS((0, HOT), (0.1, cols[i % 2]), (1, AMBER)), LightEmission=0.2, Brightness=5, ZOffset=0.3 - i * 0.05))
        t.emit(at + i * 0.1, f"{n}.A.Ring{i}", 1)
    w = width / 25
    inst.append(part(n, [pos[0], pos[1] + 0.45, pos[2], 0, 0, 0], [att("A", kids),
        pe("Race", Texture="sim:spark_needle", **ALONG, Shape=CYLINDER, ShapeStyle=SURFACE, Lifetime=NR(0.22, 0.46), Speed=NR(30 * w, 66 * w), Drag=5, Size=NS((0, 3.2 * w, 1.2 * w), (0.5, 2.4 * w, 0.8 * w), (1, 0.1)),
           Squash=NS((0, 1.2), (1, 1.5)), Color=CS((0, GOLD), (0.4, (1, 0.45, 0.06)), (1, AMBER)), LightEmission=0.6, Brightness=4)], size=(3 * w, 0.1, 3 * w)))
    inst.append(part(n + "Dust", [pos[0], pos[1] + 1.5 + width * 0.04, pos[2], 0, 0, 0], [
        pe("Puffs", Texture="sim:smoke_wisp_4x4", **FB4, Shape=CYLINDER, ShapeStyle=SURFACE, Lifetime=NR(0.7, 1.25), Speed=NR(14 * w, 28 * w), Drag=3, Size=NS((0, 1.4 * w, 0.4 * w), (1, 3.8 * w, 0.8 * w)),
           Rotation=NR(0, 360), Color=CS((0, (0.85, 0.62, 0.4)), (1, (0.36, 0.29, 0.27))), Transparency=NS((0, 0.6), (0.5, 0.78), (1, 1)), LightEmission=0, LightInfluence=0.2, Brightness=4)],
        size=(4 * w, 0.5, 4 * w)))
    if race:
        t.emit(at, f"{n}.Race", race)
        t.emit(at + 0.02, f"{n}Dust.Puffs", race // 3)
    if dome:
        inst.append(mesh(n + "Dome", "dome", [pos[0], pos[1] + 0.1, pos[2], 0, 0, 0], [2, 1, 2], [tint("mesh_shock_ring", GOLD, 2.5)]))
        inst.append(mesh(n + "Shell", "dome", [pos[0], pos[1] + 0.1, pos[2], 0, 0, 0], [2, 1, 2], material="Neon", color=(0.75, 0.2, 0.01)))
        for m, k, tr in ((n + "Dome", 1.0, 0.2), (n + "Shell", 0.92, 0.86)):
            show(t, at, m, tr)
            t(at, do="tween", target=m, prop="Size", to=[width * k, width * 0.36 * k, width * k], time=0.42, style="Quart", dir="Out")
            t(at, do="tween", target=m, prop="CFrame", to=[pos[0], pos[1] + 0.05 + width * 0.18 * k, pos[2], 0, 0, 0], time=0.42, style="Quart", dir="Out")
            t(at + 0.06, do="tween", target=m, prop="Transparency", to=1, time=0.32, style="Quad", dir="In")


def scar(t, inst, n, pos, at, width, end, chips=10, rim=True, flames=True):
    """What the hit leaves: glowing cracks in three layers, a broken rim, thrown stone, a ring of fire, a hot pool, embers."""
    x, y, z = pos
    for i, (tex, size, col, emis, dy, tr) in enumerate((("crack_glow", width, AMBER, 3.5, 0.24, 0), ("crack_glow", width * 0.72, AMBER, 3.5, 0.26, 0), ("crack_glow", width * 0.5, GOLD, 4.0, 0.28, 0), ("glow_falloff", width * 0.95, AMBER, 1.6, 0.31, 0.2))):
        m = f"{n}Crack{i}"
        inst.append(mesh(m, "plane", [x, y + dy, z, 0, i * 77, 0], [size * 0.25, 0.05, size * 0.25], [tint(tex, col, emis)]))
        show(t, at + 0.01, m, tr)
        t(at + 0.01, do="tween", target=m, prop="Size", to=[size, 0.05, size], time=0.12 + 0.05 * i, style="Quart", dir="Out")
        fade(t, end - 0.7, m, 0.7)
    if rim:
        c = crater(t, n + "Rim", [x, y, z], width * 0.17, at + 0.02, tint=STONE, sink_at=end - 0.9)
        c["children"][0]["props"].update(EmissiveStrength=0.3, EmissiveTint=C3((1.0, 0.5, 0.15)), AlphaMode=E("AlphaMode.Overlay"))
        inst.append(c)
    k = width / 24
    rocks = debris(t, n + "Chip", [x, y + 0.8, z], chips, at + 0.02, scale=(0.35 * k, 0.95 * k), speed=(12 * k, 27 * k), up=(20, 42), tint=STONE, seed=4, sink_at=end - 0.9)
    for i, q in enumerate(rocks):
        q["children"][0]["props"].update(EmissiveStrength=0.25, EmissiveTint=C3((1.0, 0.5, 0.15)), AlphaMode=E("AlphaMode.Overlay"))
        if i % 2 == 0:
            q["children"].append(pe("Tail", Texture="sim:fire_cel_4x4", **FB4, Lifetime=NR(0.2, 0.32), Speed=NR(0), Rotation=NR(0, 360), Size=NS((0, 1.3 * k), (1, 0.2)),
                                    Color=CS((0, HOT), (0.3, GOLD), (1, EMBER)), LightEmission=0.3, Brightness=8))
            t.stream(at + 0.02, f"{n}Chip{i}.Tail", 32, 0.6)
    inst.extend(rocks)
    if flames:
        for j, (r, h, rate) in enumerate(((width * 0.3, 3.0 * k, 60), (width * 0.2, 1.8 * k, 40))):
            inst.append(part(f"{n}Flame{j}", [x, y + h * 0.55, z, 0, 0, 0], [pe(
                "Fire", Texture="sim:flame_tongue", Shape=CYLINDER, ShapeStyle=SURFACE, Orientation=E("ParticleOrientation.FacingCameraWorldUp"), Lifetime=NR(0.22, 0.48), Speed=NR(0.2, 1), Acceleration=V3(0, 9, 0),
                Size=NS((0, h * 0.3), (0.3, h, h * 0.25), (1, 0)), Squash=NS((0, 0.1), (1, 0.7)), Color=CS((0, GOLD if j else AMBER), (1, EMBER)), Rotation=NR(-14, 14), Transparency=NS((0, 0.1), (0.6, 0.25), (1, 1)),
                LightEmission=0.3, Brightness=5, ZOffset=1)], size=(r, 0.3, r)))
            t.stream(at + 0.06, f"{n}Flame{j}.Fire", rate, max(0.3, end - at - 0.95))
    inst.append(part(n + "Embers", [x, y + 0.5, z, 0, 0, 0], [
        pe("Up", Texture="sim:glow_soft", Shape=CYLINDER, Lifetime=NR(0.6, 1.3), Speed=NR(3, 9), Acceleration=V3(0, 4, 0), Drag=1, Size=NS((0, 0), (0.2, 0.45, 0.18), (1, 0)),
           Color=CS((0, HOT), (0.4, GOLD), (1, EMBER)), LightEmission=1, Brightness=8)], size=(width * 0.4, 0.4, width * 0.4)))
    t.stream(at + 0.12, n + "Embers.Up", 45, max(0.3, end - at - 0.7))


def pillar(t, inst, n, pos, at, width, height, hold=0.12):
    """Light pillar: born thin, swells, collapses."""
    x, y, z = pos
    inst.append(part(n + "0", [x, y, z, 0, 0, 90], [att("A", [])]))
    inst.append(part(n + "1", [x, y + height, z, 0, 0, 90], [att("A", [])]))
    for m, w, col, le, br in ((n + "Out", width, AMBER, 0.2, 4), (n + "Mid", width * 0.56, GOLD, 0.3, 4), (n + "Core", width * 0.2, HOT, 1.0, 4)):
        b = beam(m, n + "0.A", n + "1.A", w, col, le=le, bright=br, speed=5)
        b["props"]["Width1"] = 0.1
        inst.append(b)
        t(at, do="set", target=m, prop="Enabled", value=True)
        t(at, do="tween", target=m, prop="Width0", from_=0.2, to=w, time=0.08, style="Quad", dir="Out")
        t(at, do="tween", target=m, prop="Width1", from_=0.1, to=w * 0.35, time=0.11, style="Quad", dir="Out")
        t(at + 0.11 + hold, do="tween", target=m, prop="Width0", to=0, time=0.32, style="Quad", dir="In")
        t(at + 0.11 + hold, do="tween", target=m, prop="Width1", to=0, time=0.28, style="Quad", dir="In")
        t(at + 0.45 + hold, do="set", target=m, prop="Enabled", value=False)


def spiral(centre, radius, turns, start=0.0, rise=0.0, end_radius=None, tilt=0.0, steps=30):
    n = max(6, int(abs(turns) * steps))
    out = []
    for i in range(n + 1):
        u = i / n
        a = math.radians(start) + u * turns * 2 * math.pi
        q = radius + ((radius if end_radius is None else end_radius) - radius) * u
        x, z = math.cos(a) * q, math.sin(a) * q
        out.append([round(centre[0] + x, 3), round(centre[1] + rise * u + x * math.sin(math.radians(tilt)), 3), round(centre[2] + z, 3)])
    return out


def comet(t, inst, n, points, at, time, width, col=GOLD, col1=AMBER, life=0.35, ease="Linear", way="In", head=True, bright=4):
    """A hot head dragging a tapered ribbon along a path."""
    kids = trail_kids(n, width, col, life, le=0.3, bright=bright, col1=col1)
    if head:
        kids.append(att("H", [pe("Head", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.08), Speed=NR(0), LockedToPart=True, Size=NS((0, width * 1.5), (1, width * 1.1)),
                                 Color=CS((0, WHITE), (1, HOT)), LightEmission=1, Brightness=3)]))
        t.stream(at, f"{n}.H.Head", 30, time)
    inst.append(part(n, points[0] + [0, 0, 0], kids, size=(0.2, 0.2, 0.2)))
    t(at, do="path", target=n, points=points, time=time, style=ease, dir=way, offset=[0] * 6)
    t(at, do="set", target=f"{n}.Trail", prop="Enabled", value=True)
    t(at + time, do="set", target=f"{n}.Trail", prop="Enabled", value=False)


def gather(t, inst, n, pos, radius, at, time, rate=70):
    """Streaks and embers sucked in to one point."""
    inst.append(part(n, list(pos) + [0, 0, 0], [
        pe("Pull", Texture="sim:spark_needle", **ALONG, Shape=SPHERE, ShapeStyle=SURFACE, ShapeInOut=E("ParticleEmitterShapeInOut.Inward"), Lifetime=NR(0.2, 0.32), Speed=NR(radius * 2.4, radius * 3.2),
           Size=NS((0, 0.2), (0.4, 1.3, 0.4), (1, 0.1)), Squash=NS((0, 1.2), (1, 1.6)), Color=CS((0, AMBER), (1, HOT)), LightEmission=1, Brightness=4)], size=(radius * 2,) * 3, shape="Ball"))
    t.stream(at, f"{n}.Pull", rate, time)


def bell(t, inst, n, pos, at, sizes=(10, 13, 16), cols=(GOLD, GOLD, TEAL), gap=0.1, face="Front"):
    """Standing rings, one after another: metal that rings."""
    kids = []
    for i, (w, col) in enumerate(zip(sizes, cols)):
        kids.append(pe(f"Ring{i}", Texture="sim:ring_paint_4x4", **FB4, Orientation=E("ParticleOrientation.VelocityPerpendicular"), EmissionDirection=E(f"NormalId.{face}"), Speed=NR(0.01),
                       Lifetime=NR(0.4 + i * 0.05), Size=NS((0, w * 0.2), (0.5, w * 0.85), (1, w)), Rotation=NR(0, 360), Color=CS((0, HOT if col is GOLD else col), (0.12, col), (1, col)),
                       LightEmission=0.2, Brightness=5 if col is GOLD else 2.5, ZOffset=0.5))
        t.emit(at + i * gap, f"{n}.A.Ring{i}", 1)
    inst.append(part(n, list(pos) + [0, 0, 0], [att("A", kids)]))


def clock(t, inst, n, pos, rot, d, at, end, cols=(GOLD, TEAL), emis=2.6, tick=0.12, fast=1.0):
    """The clockwork circle: a clock rim and two gears of light that turn in ticks, one against the other."""
    for j, (tex, k, col, step) in enumerate((("of_clock_ring", 1.0, cols[0], 6), ("of_clock_gear", 0.72, cols[1], -15), ("of_clock_gear", 0.36, cols[0], 30))):
        m = f"{n}{j}"
        dd, p = d * k, list(pos)
        p[1] += 0.03 * j
        inst.append(mesh(m, "plane", p + list(rot), [0.2, 0.05, 0.2], [tint(tex, col, emis)]))
        a = at + 0.07 * j
        show(t, a, m, 0.02)
        t(a, do="tween", target=m, prop="Size", from_=[0.2, 0.05, 0.2], to=[dd, 0.05, dd], time=0.26, style="Back", dir="Out")
        u, i = a, 0
        while u < end:
            t(u, do="spin", target=m, axis="Y", rate=step * fast / 0.05, time=0.05)
            u += tick
        t(end, do="tween", target=m, prop="Transparency", to=1, time=0.25, style="Quad", dir="In")
        t(end, do="tween", target=m, prop="Size", to=[dd * 1.3, 0.05, dd * 1.3], time=0.25, style="Quad", dir="Out")


def brass(inst, n, mid, cf, scale=1.0, col=None, shine=GOLD, children=()):
    """A lit metal piece under a thin see-through Neon copy. Returns its size."""
    k = scale if isinstance(scale, (list, tuple)) else (scale,) * 3
    size = [v * q for v, q in zip(BOX[mid]["size"], k)]
    inst.append(mesh(n, mid, list(cf), size, children, color=col or BRASS))
    inst.append(mesh(n + "Glow", mid, list(cf), [v * 1.03 for v in size], material="Neon", color=shine))
    return size


def duo(t, at, n, clear=0.88, **e):
    """The same event on a brass piece and its glow."""
    for m, k in ((n, 1.0), (n + "Glow", 1.03)):
        q = dict(e)
        if q.get("prop") == "Size":
            for key in ("to", "from_"):
                if key in q:
                    q[key] = [v * k for v in q[key]]
        if q.get("prop") == "Transparency" and k != 1:
            for key in ("to", "value"):
                if q.get(key) == 0:
                    q[key] = clear
        t(at, target=m, **q)


def lamp(t, inst, n, pos, at, bright=1.8, reach=26, fade_time=0.9):
    inst.append(part(n, list(pos) + [0, 0, 0], [{"class": "PointLight", "name": "L", "props": {"Brightness": 0, "Range": reach, "Color": C3((1.0, 0.68, 0.32)), "Shadows": False}}]))
    t(at, do="set", target=f"{n}.L", prop="Brightness", value=bright)
    t(at + 0.06, do="tween", target=f"{n}.L", prop="Brightness", to=0, time=fade_time, style="Quad", dir="Out")


def gears_out(t, inst, n, pos, at, end, count, k=1.0, floor_far=5.5, seed=3):
    """Loose gears and bolts, each with its own arc."""
    rnd = random.Random(seed)
    for i in range(count):
        loose_gear(t, inst, f"{n}{i}", ("of_gear_a", "of_gear_b")[i % 2], list(pos), 360 * i / count + rnd.uniform(-18, 18), floor_far * rnd.uniform(0.75, 1.3), pos[1] + rnd.uniform(1.5, 5) * k,
                   k * rnd.uniform(0.5, 1.05), at, end + i * 0.04)
    bolts = debris(t, n + "Bolt", list(pos), count, at, scale=(0.3 * k, 0.5 * k), speed=(9, 22), up=(20, 40), seed=seed, sink_at=end - 0.3, meshes=["of_bolt"])
    for b in bolts:
        b.update(children=[], Color=list(BRASS))
    inst.extend(bolts)


def swirl(t, inst, n, centre, at, time, radius, rise, count=4, turns=1.6, width=1.1, end_radius=None, cols=(GOLD, AMBER, HOT, TEAL), way="Out"):
    for i in range(count):
        comet(t, inst, f"{n}{i}", spiral(centre, radius, turns, i * 360 / count, rise, end_radius), at + (i % 2) * 0.05, time, width, cols[i % len(cols)], life=0.35, ease="Quad", way=way, head=False)


def effect(name, title, duration, inst, t, pos, at, fov=55):
    return {"name": name, "title": "Orrery " + title, "duration": duration, "seed": 5, "camera": {"pos": pos, "at": at, "fov": fov}, "stage": STAGE, "instances": inst, "timeline": t.ev}


def iron_bash():
    t = TL()
    inst = [grade()]
    HIT = 7 / 30
    X, Y, Z = -1.0, 3.2, -5.3        # where the hammer meets the target
    FX, FZ = -1.0, -6.0              # the floor under the target

    # 1. wind-up: three clicks, each a small tooth of light on the hammer head, sparks drawn in
    for i, f in enumerate((2, 4, 6)):
        p = TRACK[f - 1]
        inst.append(part(f"Click{i}", p + [0, 0, 0], [att("A", [
            pe("Glint", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.07), Speed=NR(0), Size=NS((0, 0.8 + i * 0.4), (1, 1.6 + i * 0.7)),
               Color=CS((0, WHITE), (1, GOLD)), LightEmission=1, Brightness=4, ZOffset=2)]),
            pe("Spit", Texture="sim:spark_needle", **ALONG, Shape=SPHERE, Lifetime=NR(0.12, 0.25), Speed=NR(8, 18), Drag=4, Acceleration=V3(0, -30, 0),
               Size=NS((0, 0.7, 0.2), (1, 0)), Squash=NS((0, 1), (1, 1)), Color=CS((0, HOT), (1, AMBER)), LightEmission=1, Brightness=6)], size=(1, 1, 1), shape="Ball"))
        t.emit((f - 1) / 30, f"Click{i}.A.Glint", 1)
        t.emit((f - 1) / 30, f"Click{i}.Spit", 5 + 3 * i)

    # 2. the swing: a ribbon that follows the real hammer path, drawn step by step, then eaten from its tail
    steps = [(HIT - 0.050, HIT - 0.033), (HIT - 0.033, HIT - 0.016), (HIT - 0.016, HIT + 0.05), (HIT + 0.05, HIT + 0.1), (HIT + 0.1, HIT + 0.16)]
    for k, (a, b) in enumerate(steps):
        inst.append(placed(f"Swing{k}", f"of_swing_{k}", children=[sa("beam_slash", GOLD, 2.2, (1.0, 0.7, 0.25))]))
        show(t, a, f"Swing{k}", 0.05 if k < 3 else 0.25)
        show(t, b, f"Swing{k}", 1)

    # 3. the hit: everything at once, then a second eruption out of the floor
    nova(t, inst, "Hit", [X, Y, Z], HIT, 1.0, needles=26, up=44, fire=18, smoke=9, bolts=4)
    AFTER = HIT + 0.3
    nova(t, inst, "After", [FX, 1.4, FZ], AFTER, 0.75, needles=16, up=26, fire=16, smoke=6, bolts=2)
    swirl(t, inst, "Twist", [FX, 0.5, FZ], HIT + 0.05, 0.6, 4.4, 11, 4, 1.7, 1.0, 1.4)

    # 4. the target rings like a bell: three rings, each wider and thinner, the last one teal
    rings = []
    for i, (w, col, br) in enumerate(((11, GOLD, 8), (15, GOLD, 7), (19, TEAL, 2.5))):
        rings.append(pe(f"Ring{i}", Texture="sim:ring_paint_4x4", **FB4, Orientation=E("ParticleOrientation.VelocityPerpendicular"), EmissionDirection=E("NormalId.Front"),
                        Speed=NR(0.01), Lifetime=NR(0.42 + i * 0.06), Size=NS((0, w * 0.2), (0.5, w * 0.85), (1, w)), Rotation=NR(0, 360),
                        Color=CS((0, WHITE), (0.3, HOT if col is GOLD else col), (1, col)), LightEmission=0.4, Brightness=br, ZOffset=0.5))
        t.emit(HIT + 0.03 + i * 0.1, f"Bell.A.Ring{i}", 1)
    inst.append(part("Bell", [X, Y, Z - 0.3, 0, 0, 0], [att("A", rings)]))

    # 5. the floor breaks, burns and throws up its stones; a pillar stands on it; gears and bolts everywhere
    shock(t, inst, "Floor", [FX, 0, FZ], HIT + 0.01, 28, race=42)
    shock(t, inst, "Floor2", [FX, 0, FZ], AFTER, 20, dome=False, race=22, rings=1)
    scar(t, inst, "Scar", [FX, 0, FZ], HIT, 26, 2.5, chips=16)
    pillar(t, inst, "Pillar", [FX, 0.2, FZ], HIT + 0.03, 3.4, 24, 0.14)
    gears_out(t, inst, "Gear", [X, Y, Z], HIT, 1.75, 10, 1.0, 6.2)

    inst.append(part("Lamp", [X, Y, Z, 0, 0, 0], [{"class": "PointLight", "name": "L", "props": {"Brightness": 0, "Range": 22, "Color": C3((1.0, 0.72, 0.35)), "Shadows": False}}]))
    t(HIT, do="set", target="Lamp.L", prop="Brightness", value=1.8)
    t(HIT + 0.06, do="tween", target="Lamp.L", prop="Brightness", to=0, time=0.9, style="Quad", dir="Out")
    t.flash(HIT, frames=2, value=0.18)
    t(HIT, do="shake", amp=0.6, time=0.35, freq=26)
    t(AFTER, do="shake", amp=0.35, time=0.3, freq=22)
    lamp(t, inst, "Lamp2", [FX, 3, FZ], AFTER, 1.5, 24)
    return {"name": "IronBash", "title": "Orrery Iron Bash", "duration": 3.0, "seed": 5, "camera": {"pos": [15.5, 7.8, 4.0], "at": [-0.6, 4.2, -4.0], "fov": 60},
            "stage": STAGE, "instances": inst, "timeline": t.ev}


# ---------------------------------------------------------------- battle moves
def bonk():
    """Cartoon: a comic clang, fat sparks, and the one loose gear that everybody watches."""
    t, inst, HIT, P = TL(), [grade()], 6 / 30, [-1.2, 3.9, -5.3]
    gather(t, inst, "Pull", SPOTS("Apex", "Ability_Free")["Tool"][3], 2.2, 0.03, 0.12, 50)
    nova(t, inst, "Hit", P, HIT, 0.72, needles=12, up=18, fire=7, smoke=4, bolts=2, comic=True)
    inst.append(part("Fat", P + [0, 0, 0], [
        pe("Wedge", Texture="sim:of_wedge", **PAR, Shape=SPHERE, Lifetime=NR(0.22, 0.4), Speed=NR(24, 40), Drag=5, Size=NS((0, 1.6, 0.5), (0.5, 1.5, 0.5), (1, 0)), Color=CS((0, HOT), (0.4, GOLD), (1, AMBER)),
           LightEmission=0, LightInfluence=0, Brightness=9, ZOffset=3),
        pe("Stars", Texture="sim:impact_star4_2x2", **STAR, Shape=SPHERE, Lifetime=NR(0.5, 0.9), Speed=NR(9, 20), Drag=2, Acceleration=V3(0, -24, 0), Rotation=NR(0, 360), RotSpeed=NR(-300, 300),
           Size=NS((0, 1.3, 0.4), (0.6, 0.9, 0.3), (1, 0)), Color=CS((0, WHITE), (0.3, GOLD), (1, AMBER)), LightEmission=0.6, Brightness=5, ZOffset=3)], size=(1, 1, 1), shape="Ball"))
    t.emit(HIT, "Fat.Wedge", 14)
    t.emit(HIT, "Fat.Stars", 12)
    bell(t, inst, "Bell", [P[0], P[1], P[2] - 0.3], HIT + 0.02, (8, 11, 14), (GOLD, GOLD, TEAL), 0.07)
    shock(t, inst, "Floor", [P[0], 0, P[2] - 0.5], HIT + 0.02, 15, dome=False, race=16, rings=2)
    loose_gear(t, inst, "Star", "of_gear_a", P, 70, 5.4, 9.5, 1.5, HIT, 1.75)  # the one that gets away
    gears_out(t, inst, "Bit", P, HIT, 1.3, 4, 0.6, 4.5, 8)
    lamp(t, inst, "Lamp", P, HIT, 1.3, 18, 0.6)
    t.flash(HIT, frames=1, value=0.12)
    t(HIT, do="shake", amp=0.25, time=0.2, freq=28)
    return effect("Bonk", "Bonk", 2.2, inst, t, [13.5, 6.6, 3.6], [-0.6, 3.8, -3.4])


def steel_plate():
    """The floor is struck; three armour plates tear out of it and slam on, one, two, three; they lock into a turning cage of light."""
    t, inst = TL(), [grade()]
    HIT, F = 11 / 30, [1.0, 0, -3.3]
    nova(t, inst, "Hit", [F[0], 0.9, F[2]], HIT, 0.6, needles=18, up=22, fire=9, smoke=5, bolts=2)
    shock(t, inst, "Floor", F, HIT, 20, race=26)
    scar(t, inst, "Scar", F, HIT, 13, 2.6, chips=6, rim=False, flames=False)
    clock(t, inst, "Dial", [0, 0.34, 0], (0, 0, 0), 15, HIT + 0.05, 3.0, tick=0.12)
    size = [v * 1.55 for v in BOX["of_plate"]["size"]]
    lock = []
    for i, (deg, up_at, slam) in enumerate(((0, 0.42, 0.80), (120, 0.50, 0.98), (240, 0.58, 1.16))):
        a = math.radians(deg)
        out = lambda r, y, tip=0: [round(-math.sin(a) * r, 3), y, round(-math.cos(a) * r, 3), tip, deg, 0]
        for n, mid, col in ((f"Plate{i}", "of_plate", (0.5, 0.56, 0.66)), (f"Frame{i}", "of_plate_rim", BRASS)):
            sz = brass(inst, n, mid, out(6.2, -3.4), 1.55, col, TEAL if mid == "of_plate" else GOLD)
            duo(t, up_at, n, 0.95 if mid == "of_plate" else 0.93, do="set", prop="Transparency", value=0)
            duo(t, up_at, n, do="tween", prop="CFrame", to=out(6.2, 3.0, 12), time=0.2, style="Back", dir="Out")
            duo(t, slam - 0.1, n, do="tween", prop="CFrame", to=out(3.0, 3.0), time=0.1, style="Quint", dir="In")
            duo(t, slam, n, do="tween", prop="CFrame", to=out(3.35, 3.0), time=0.05, style="Quad", dir="Out")
            duo(t, slam + 0.05, n, do="tween", prop="CFrame", to=out(3.05, 3.0), time=0.08, style="Quad", dir="In")
            duo(t, 2.95, n, do="tween", prop="Transparency", to=1, time=0.3, style="Quad", dir="In")
            duo(t, 2.95, n, do="tween", prop="Size", to=[v * 1.15 for v in sz], time=0.3, style="Quad", dir="Out")
        base = out(6.2, 0)
        shock(t, inst, f"Rise{i}", [base[0], 0, base[2]], up_at, 8, dome=False, race=9, rings=1)
        chips = debris(t, f"Clod{i}x", [base[0], 0.6, base[2]], 5, up_at, scale=(0.3, 0.6), speed=(6, 14), up=(16, 30), tint=STONE, seed=i + 2, sink_at=1.7)
        inst += chips
        c = out(3.4, 3.2)[:3]
        nova(t, inst, f"Clang{i}", c, slam, 0.5 + 0.08 * i, needles=14, up=12, fire=4, smoke=2, bolts=2)
        shock(t, inst, f"Lock{i}", [0, 0, 0], slam, 12 + 5 * i, dome=i == 2, race=12, rings=1)
        lamp(t, inst, f"Lamp{i}", c, slam, 1.3, 20, 0.5)
        t(slam, do="shake", amp=0.2 + 0.1 * i, time=0.18, freq=28)
    # the cage: hoops that close round the plates and hold, with a spark running round each
    for i, (y, r, tilt, col) in enumerate(((1.0, 4.1, 0, GOLD), (3.1, 4.4, 14, TEAL), (5.2, 4.1, -10, GOLD))):
        n, a = f"Hoop{i}", 1.18 + i * 0.05
        inst.append(mesh(n, "of_hoop", [0, y, 0, tilt, 0, tilt / 2], [16, 0.1, 16], material="Neon", color=col))
        show(t, a, n, 0.15)
        t(a, do="tween", target=n, prop="Size", from_=[18, 0.1, 18], to=[r * 2, 0.16, r * 2], time=0.22, style="Back", dir="Out")
        t(2.95, do="tween", target=n, prop="Transparency", to=1, time=0.25, style="Quad", dir="In")
        t(2.95, do="tween", target=n, prop="Size", to=[r * 3, 0.05, r * 3], time=0.25, style="Quad", dir="Out")
        comet(t, inst, f"Run{i}", spiral([0, y, 0], r, 2.5 * (1 if i % 2 == 0 else -1), i * 120, 0, None, tilt / 2), 1.4, 1.5, 0.5, col, col, 0.3)
    inst.append(mesh("Skin", "dome", [0, 3.75, 0, 0, 0, 0], [10.4, 7.4, 10.4], [tint("mesh_shock_ring", TEAL, 1.6)]))
    show(t, 1.2, "Skin", 0.35)
    t(1.3, do="tween", target="Skin", prop="Transparency", to=0.8, time=0.5, style="Quad", dir="Out")
    t(1.2, do="spin", target="Skin", axis="Y", rate=60, time=2.0)
    fade(t, 2.95, "Skin", 0.25)
    swirl(t, inst, "Twist", [0, 0.4, 0], 1.16, 0.7, 4.8, 8, 4, 1.4, 0.8, 3.0)
    t.flash(HIT, frames=1, value=0.1)
    t.flash(1.16, frames=2, value=0.16)
    return effect("SteelPlate", "Steel Plate", 3.5, inst, t, [10, 7.6, -14.5], [0, 3.0, -0.6], 54)


def forge_throw():
    """Heat is pulled into the chest, a gear comes out white hot, screams across the arena and bursts into molten metal."""
    t, inst = TL(), [grade()]
    GO, chest = 9 / 30, [-0.3, 4.2, -1.3]
    gather(t, inst, "Pull", chest, 4.5, 0.0, GO - 0.03, 110)
    inst.append(part("Heart", chest + [0, 0, 0], [att("A", [
        pe("Core", Texture="sim:glow_soft", Lifetime=NR(0.12), Speed=NR(0), LockedToPart=True, Size=NS((0, 3.4), (1, 2.6)), Color=CS((0, HOT), (1, AMBER)), LightEmission=1, Brightness=2, ZOffset=1),
        pe("Bolt", Texture="sim:bolt_2x2", **STAR, Lifetime=NR(0.06, 0.1), Speed=NR(0), Size=NS((0, 3), (1, 5)), Rotation=NR(0, 360), Color=CS((0, HOT), (1, AMBER)), LightEmission=1, Brightness=5, ZOffset=2)])]))
    t.stream(0.04, "Heart.A.Core", 22, GO - 0.04)
    t.stream(0.08, "Heart.A.Bolt", 26, GO - 0.08)
    swirl(t, inst, "Suck", [chest[0], chest[1] - 3.6, chest[2]], 0.02, GO - 0.04, 4.6, 3.4, 5, 0.6, 0.7, 0.4, way="In")
    hand, HITT, T = [-0.3, 5.0, -2.2], GO + 0.36, [0, 3.2, -18.0]
    nova(t, inst, "Muzzle", hand, GO, 0.6, needles=16, up=8, fire=8, smoke=4, bolts=2)
    bell(t, inst, "Sonic", [hand[0], hand[1], hand[2] - 1], GO + 0.02, (9, 6), (GOLD, GOLD), 0.05)
    for i, u in enumerate((0.35, 0.65)):  # rings punched in the air along the flight
        bell(t, inst, f"Air{i}", [hand[k] + (T[k] - hand[k]) * u for k in range(3)], GO + 0.36 * u, (8, 5), (GOLD, TEAL), 0.05)
    # the gear: lit metal inside, white-hot skin, flame and three ribbons round it
    size = [v * 1.25 for v in BOX["of_gear_b"]["size"]]
    line = [hand, [-0.2, 5.4, -7], [0, 4.7, -13], T]
    tail = trail_kids("Shot", 4.6, AMBER, 0.3, le=0.2, bright=5, col1=EMBER)
    shot = mesh("Shot", "of_gear_b", hand + [0, 0, 0], size, tail + [att("A", [
        pe("Flame", Texture="sim:fire_cel_4x4", **FB4, Lifetime=NR(0.25, 0.45), Speed=NR(1, 5), Rotation=NR(0, 360), Size=NS((0, 3.6, 1), (0.4, 2.6, 0.8), (1, 0.2)), Color=CS((0, HOT), (0.2, GOLD), (0.6, AMBER), (1, EMBER)), LightEmission=0, Brightness=8),
        pe("Halo", Texture="sim:glow_soft", Lifetime=NR(0.1), Speed=NR(0), LockedToPart=True, Size=NS((0, 5), (1, 4)), Color=CS((0, AMBER), (1, AMBER)), LightEmission=1, Brightness=1.6, ZOffset=-2),
        pe("Spill", Texture="sim:glow_soft", SpreadAngle={"Vector2": [180, 180]}, Lifetime=NR(0.4, 0.8), Speed=NR(3, 9), Acceleration=V3(0, -30, 0), Size=NS((0, 0.6, 0.2), (1, 0)), Color=CS((0, HOT), (0.4, GOLD), (1, EMBER)), LightEmission=1, Brightness=8)])],
        material="Neon", color=(1.0, 0.5, 0.1))
    inst.append(shot)
    show(t, GO - 0.02, "Shot", 0)
    t(GO, do="path", target="Shot", points=line, time=0.36, style="Quad", dir="In", offset=[0, 0, 0, 0, 0, 90])
    t(GO, do="spin", target="Shot", axis="Y", rate=1500, time=0.36)
    t(GO, do="set", target="Shot.Trail", prop="Enabled", value=True)
    for c, q in (("Flame", 130), ("Halo", 30), ("Spill", 70)):
        t.stream(GO, f"Shot.A.{c}", q, 0.36)
    show(t, HITT, "Shot", 1)
    t(HITT, do="set", target="Shot.Trail", prop="Enabled", value=False)
    n = 48
    for j in range(3):  # ribbons that corkscrew round the flight line
        pts = []
        for i in range(n + 1):
            u = i / n
            w = u * 1.25 * 2 * math.pi + j * 2 * math.pi / 3
            q = 1.5 * math.sin(math.pi * min(1, u * 1.1 + 0.05)) + 0.2
            pts.append([round(hand[0] * (1 - u) + math.cos(w) * q, 3), round(hand[1] + (T[1] - hand[1]) * u + 0.6 * math.sin(math.pi * u) + math.sin(w) * q, 3), round(hand[2] + (T[2] - hand[2]) * u, 3)])
        comet(t, inst, f"Cork{j}", pts, GO, 0.36, 0.7, (GOLD, AMBER, TEAL)[j], life=0.3, ease="Quad", way="In", head=False)
    # it lands: molten splash, second pop, burning floor
    nova(t, inst, "Hit", T, HITT, 1.15, needles=30, up=46, fire=26, smoke=11, bolts=4)
    shock(t, inst, "Floor", [T[0], 0, T[2]], HITT + 0.01, 28, race=40)
    scar(t, inst, "Scar", [T[0], 0, T[2]], HITT, 25, 3.2, chips=14)
    nova(t, inst, "Pop", [T[0], 1.6, T[2]], HITT + 0.26, 0.8, needles=14, up=30, fire=18, smoke=6, bolts=2)
    pillar(t, inst, "Pillar", [T[0], 0.2, T[2]], HITT + 0.26, 2.6, 18, 0.05)
    inst.append(part("Splash", [T[0], 1.2, T[2], 0, 0, 0], [att("A", [
        pe("Blob", Texture="sim:glow_soft", EmissionDirection=E("NormalId.Top"), SpreadAngle={"Vector2": [55, 55]}, Lifetime=NR(0.7, 1.2), Speed=NR(18, 38), Acceleration=V3(0, -62, 0), Size=NS((0, 1.5, 0.5), (0.7, 1.0, 0.4), (1, 0)),
           Color=CS((0, HOT), (0.3, GOLD), (1, EMBER)), LightEmission=0.6, Brightness=9, ZOffset=1)])]))
    t.emit(HITT, "Splash.A.Blob", 30)
    gears_out(t, inst, "Gear", [T[0], T[1], T[2]], HITT, 2.4, 8, 0.9, 6)
    lamp(t, inst, "Lamp0", hand, GO, 1.3, 20, 0.4)
    lamp(t, inst, "Lamp1", T, HITT, 2.0, 28, 1.2)
    t.flash(GO, frames=1, value=0.08)
    t.flash(HITT, frames=2, value=0.18)
    t(HITT, do="shake", amp=0.6, time=0.4, freq=24)
    return effect("ForgeThrow", "Forge Throw", 3.7, inst, t, [28, 10.5, -9.5], [0, 4.4, -11.2], 60)


def ground_slam():
    """The whole floor answers: three waves of slabs jump up, one behind the other, each with its own fire."""
    t, inst = TL(), [grade()]
    HIT, F = 11 / 30, [1.0, 0, -3.3]
    gather(t, inst, "Pull", [1.7, 8.0, -2.2], 3.4, 0.05, 0.22, 80)
    fall = SPOTS("Apex", "Ability_AoE")["Tool"]
    comet(t, inst, "Fall", [fall[6], fall[8], fall[9], [1.1, 0.7, -3.3]], 6 / 30, HIT - 6 / 30, 3.2, GOLD, AMBER, 0.2, head=False)
    nova(t, inst, "Hit", [F[0], 1.2, F[2]], HIT, 1.25, needles=34, up=50, fire=24, smoke=12, bolts=5)
    pillar(t, inst, "Pillar", [F[0], 0.2, F[2]], HIT + 0.02, 4.2, 22, 0.1)
    shock(t, inst, "Floor", F, HIT, 36, race=54, rings=3)
    scar(t, inst, "Scar", F, HIT, 34, 3.0, chips=20)
    for w, (rad, num, at, k) in enumerate(((5.6, 9, HIT + 0.07, 1.0), (9.2, 13, HIT + 0.19, 1.1), (12.6, 17, HIT + 0.31, 1.15))):
        for i in range(num):
            a = 2 * math.pi * (i + 0.5 * (w % 2)) / num
            mid = ("rock_1", "rock_3", "rock_1")[i % 3]
            sz, _ = fxprops.box_of(mid, k)
            sz = [sz[0] * 1.15, sz[1] * 2.0, sz[2] * 1.1]
            x, z, deg = F[0] + math.sin(a) * rad, F[2] - math.cos(a) * rad, -math.degrees(a)
            n = f"Slab{w}_{i}"
            q = fxprops.look("stone_cel", STONE, 0.3, (1.0, 0.5, 0.15), alpha=False)
            inst.append(mesh(n, mid, [x, -sz[1], z, 0, deg, 0], sz, [q]))
            show(t, at, n, 0)
            t(at, do="tween", target=n, prop="CFrame", to=[x, sz[1] * 0.55, z, 34, deg, (i % 3 - 1) * 9], time=0.13, style="Back", dir="Out")
            t(at + 0.2, do="tween", target=n, prop="CFrame", to=[x, sz[1] * 0.12, z, 16, deg, (i % 3 - 1) * 5], time=0.14, style="Bounce", dir="Out")
            t(2.1 + w * 0.12, do="tween", target=n, prop="CFrame", to=[x, -sz[1] * 1.2, z, 0, deg, 0], time=0.5, style="Quad", dir="In")
            show(t, 2.62 + w * 0.12, n, 1)
        inst.append(part(f"Wave{w}", [F[0], 1.5, F[2], 0, 0, 0], [
            pe("Fire", Texture="sim:flame_tongue", Shape=CYLINDER, ShapeStyle=SURFACE, Orientation=E("ParticleOrientation.FacingCameraWorldUp"), Lifetime=NR(0.22, 0.42), Speed=NR(0.2, 1), Acceleration=V3(0, 12, 0),
               Size=NS((0, 1.2), (0.3, 4.2 + w * 0.6, 1), (1, 0)), Squash=NS((0, 0.1), (1, 0.8)), Color=CS((0, (1, 0.45, 0.06)), (0.35, AMBER), (1, EMBER)), Rotation=NR(-12, 12), Transparency=NS((0, 0.1), (0.6, 0.25), (1, 1)), LightEmission=0.3, Brightness=6, ZOffset=1),
            pe("Spit", Texture="sim:spark_needle", **ALONG, Shape=CYLINDER, ShapeStyle=SURFACE, Lifetime=NR(0.3, 0.6), Speed=NR(4, 12), Acceleration=V3(0, 26, 0), Size=NS((0, 1.6, 0.6), (1, 0)), Squash=NS((0, 1.4), (1, 1.4)),
               Color=CS((0, HOT), (0.4, GOLD), (1, AMBER)), LightEmission=1, Brightness=4)], size=(rad * 2, 0.4, rad * 2)))
        t.emit(at, f"Wave{w}.Fire", 22 + 8 * w)
        t.emit(at + 0.06, f"Wave{w}.Fire", 14 + 6 * w)
        t.emit(at, f"Wave{w}.Spit", 16 + 6 * w)
        t(at, do="shake", amp=0.5 - w * 0.1, time=0.22, freq=24)
    gears_out(t, inst, "Gear", [F[0], 1.2, F[2]], HIT, 2.1, 10, 1.1, 8)
    lamp(t, inst, "Lamp", [F[0], 4, F[2]], HIT, 2.0, 34, 1.2)
    t.flash(HIT, frames=2, value=0.2)
    return effect("GroundSlam", "Ground Slam", 3.5, inst, t, [17.5, 12.5, 12.5], [0.3, 2.2, -3.6], 62)


def ultimate():
    """The sky becomes a machine, stops at one finger, and lets go of a hammer the size of a house."""
    t, inst = TL(), [grade()]
    ON, STOP, DROP, HIT = 4 / 30, 12 / 30, 17 / 30, 22 / 30
    A, SKY = [0, 0, -13.0], [0, 21, -9]
    # 1. the sky machine
    clock(t, inst, "Sky", SKY, (180, 0, 0), 38, 0.03, HIT + 0.5, emis=2.4, tick=0.07, fast=1.4)
    clock(t, inst, "Dial", [0, 0.34, 0], (0, 0, 0), 13, 0.05, HIT, tick=0.07)
    for i, (r, tilt, roll, spin, col) in enumerate(((11, 24, 0, 260, BRASS), (8.6, -30, 40, -340, (0.95, 0.6, 0.25)), (6.2, 50, -30, 460, BRASS))):
        n = f"Ring{i}"
        size = [r * 2, 1.0, r * 2]
        inst.append(mesh(n, "of_ring", [SKY[0], SKY[1] - 4, SKY[2], tilt, 0, roll], [v * 0.05 for v in size], color=col))
        inst.append(mesh(n + "Glow", "of_hoop", [SKY[0], SKY[1] - 4, SKY[2], tilt, 0, roll], [v * 0.05 for v in size], material="Neon", color=(GOLD, TEAL, AMBER)[i]))
        for m, tr in ((n, 0), (n + "Glow", 0.2)):
            a = ON + 0.05 * i
            show(t, a, m, tr)
            t(a, do="tween", target=m, prop="Size", to=[size[0] * (1.015 if m != n else 1), size[1] * (0.35 if m != n else 1), size[2] * (1.015 if m != n else 1)], time=0.2, style="Back", dir="Out")
            t(a, do="tween", target=m, prop="CFrame", to=[SKY[0], SKY[1] - 4, SKY[2], tilt + spin * 0.25, 0, roll + spin * 0.2], time=STOP - a, style="Sine", dir="Out")
            t(HIT + 0.06, do="tween", target=m, prop="Size", to=[v * 1.7 for v in size], time=0.35, style="Quad", dir="Out")
            fade(t, HIT + 0.06, m, 0.35)
        pts = [[SKY[0] + math.cos(q) * r, SKY[1] - 4 + math.sin(q) * r * math.sin(math.radians(tilt)), SKY[2] + math.sin(q) * r * math.cos(math.radians(tilt))] for q in [math.radians(i * 100 + j * 6) for j in range(34)]]
        comet(t, inst, f"Planet{i}", [[round(v, 3) for v in q] for q in pts], ON + 0.05, STOP - ON - 0.05, 1.6, (AMBER, TEAL, GOLD)[i], life=0.35, ease="Quad", way="Out")
    gather(t, inst, "Pull", [SKY[0], SKY[1] - 4, SKY[2]], 13, ON, DROP - ON, 130)
    # 2. one finger, everything stops
    finger = SPOTS("Apex", "Ability_Ultimate")["LeftHand"][12]
    inst.append(part("Stop", [finger[0], finger[1] + 0.8, finger[2], 0, 0, 0], [att("A", [
        pe("Glint", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.16), Speed=NR(0), Size=NS((0, 1), (0.4, 7), (1, 0)), Color=CS((0, WHITE), (1, TEAL)), LightEmission=1, Brightness=4, ZOffset=4)])]))
    t.emit(STOP, "Stop.A.Glint", 1)
    bell(t, inst, "Hush", [finger[0], finger[1] + 0.8, finger[2]], STOP, (16, 24), (TEAL, GOLD), 0.05, "Top")
    # 3. the anvil of light rises where the hammer will land
    an = [v * 2.3 for v in BOX["of_anvil"]["size"]]
    ac = [A[0] + BOX["of_anvil"]["centre"][0] * 2.3, an[1] / 2, A[2], 0, 0, 0]
    inst.append(mesh("Anvil", "of_anvil", [ac[0], -an[1], ac[2], 0, 0, 0], an, material="Neon", color=(1.0, 0.45, 0.06)))
    inst.append(mesh("AnvilSkin", "of_anvil", [ac[0], -an[1], ac[2], 0, 0, 0], [v * 1.05 for v in an], [tint("mesh_shock_ring", GOLD, 2.0)]))
    for m, tr in (("Anvil", 0.12), ("AnvilSkin", 0.2)):
        show(t, STOP + 0.02, m, tr)
        t(STOP + 0.02, do="tween", target=m, prop="CFrame", to=ac, time=0.14, style="Back", dir="Out")
        t(HIT + 0.05, do="tween", target=m, prop="Transparency", to=1, time=1.0, style="Quad", dir="In")
    shock(t, inst, "AnvilRise", A, STOP + 0.03, 14, dome=False, race=16, rings=1)
    # 4. the hammer: the Apex's own, as big as a house
    hs = [BOX["of_hammer"]["size"][0] * 10.5, BOX["of_hammer"]["size"][1] * 5.6, BOX["of_hammer"]["size"][2] * 9]
    top, low = [0, 40, A[2], 0, 0, 0], [0, an[1] + hs[1] / 2 - 0.3, A[2], 0, 0, 0]
    look = {"class": "SurfaceAppearance", "name": "Look", "props": {"ColorMap": "sim:of_apex_color", "AlphaMode": E("AlphaMode.Overlay"), "Color": C3(WHITE)}}
    inst.append(mesh("House", "of_hammer", top, hs, [look, att("A", [
        pe("Flame", Texture="sim:fire_cel_4x4", **FB4, Lifetime=NR(0.25, 0.5), Speed=NR(2, 9), SpreadAngle={"Vector2": [180, 180]}, Rotation=NR(0, 360), Size=NS((0, 9, 2), (0.4, 6, 2), (1, 0.4)),
           Color=CS((0, HOT), (0.2, GOLD), (0.6, AMBER), (1, EMBER)), LightEmission=0, Brightness=8, ZOffset=-2)], [0, -hs[1] * 0.36, 0, 0, 0, 0])]))
    inst.append(mesh("HouseGlow", "of_hammer", top, [v * 1.04 for v in hs], material="Neon", color=AMBER))
    for m, tr in (("House", 0), ("HouseGlow", 0.93)):
        show(t, STOP + 0.06, m, tr)
        t(STOP + 0.06, do="tween", target=m, prop="CFrame", to=[0, 33, A[2], 0, 0, 0], time=DROP - STOP - 0.06, style="Back", dir="Out")
        t(DROP, do="tween", target=m, prop="CFrame", to=low, time=HIT - DROP, style="Quad", dir="In")
        t(HIT + 0.02, do="tween", target=m, prop="CFrame", to=[0, low[1] + 1.4, A[2], 0, 0, 5], time=0.12, style="Quad", dir="Out")
        t(HIT + 0.14, do="tween", target=m, prop="CFrame", to=[0, low[1], A[2], 0, 0, 0], time=0.14, style="Bounce", dir="Out")
        t(2.5, do="tween", target=m, prop="Transparency", to=1, time=0.5, style="Quad", dir="In")
    t(2.4, do="tween", target="HouseGlow", prop="Transparency", to=0.25, time=0.1, style="Quad", dir="Out")
    t.stream(DROP, "House.A.Flame", 120, HIT - DROP)
    for i in range(6):  # wind torn along the fall
        a = i * math.pi / 3
        x, z = math.cos(a) * 4.6, A[2] + math.sin(a) * 4.6
        comet(t, inst, f"Tear{i}", [[x, 34, z], [x * 0.9, 18, z], [x * 0.7, 5, A[2] + (z - A[2]) * 0.7]], DROP + 0.01, HIT - DROP - 0.01, 1.4, (GOLD, AMBER)[i % 2], life=0.25, ease="Quad", head=False)
    # 5. the blow
    P = [A[0], an[1] + 0.4, A[2]]
    nova(t, inst, "Hit", P, HIT, 2.1, needles=46, up=70, fire=34, smoke=16, bolts=6)
    shock(t, inst, "Floor", A, HIT, 64, race=70, rings=3)
    scar(t, inst, "Scar", A, HIT, 52, 4.0, chips=26)
    pillar(t, inst, "Pillar", [A[0], 0.2, A[2]], HIT + 0.02, 9, 46, 0.35)
    bell(t, inst, "Bell", [P[0], P[1] + 2, P[2]], HIT + 0.04, (26, 36, 46), (GOLD, GOLD, TEAL), 0.13)
    swirl(t, inst, "Twist", [A[0], 0.6, A[2]], HIT + 0.05, 0.9, 11, 26, 6, 1.7, 2.2, 3.5)
    for j, (dt, ang) in enumerate(((0.28, 30), (0.42, 150), (0.56, 270), (0.72, 210), (0.86, 330))):  # the ground keeps blowing up
        a = math.radians(ang)
        q = [A[0] + math.cos(a) * 9.5, 1.6, A[2] + math.sin(a) * 9.5]
        nova(t, inst, f"Quake{j}", q, HIT + dt, 0.85, needles=12, up=22, fire=14, smoke=5, bolts=2)
        shock(t, inst, f"Quake{j}F", [q[0], 0, q[2]], HIT + dt, 15, dome=False, race=12, rings=1)
        t(HIT + dt, do="shake", amp=0.35, time=0.18, freq=24)
    gears_out(t, inst, "Gear", P, HIT, 3.1, 14, 1.8, 13)
    lamp(t, inst, "Lamp", [A[0], 9, A[2]], HIT, 2.6, 60, 1.8)
    t(0.0, do="tween", target="Grade", prop="Contrast", to=0.12, time=0.3)
    t(HIT + 0.6, do="tween", target="Grade", prop="Contrast", to=0, time=0.8)
    t.flash(HIT, frames=3, value=0.3)
    t(HIT, do="shake", amp=1.1, time=0.7, freq=22)
    return effect("Ultimate", "Ultimate", 4.6, inst, t, [31, 13.5, 20], [-1, 10.5, -8.5], 62)


# ---------------------------------------------------------------- life moments
def happy():
    """The Grown beats its chest like a bell; every beat clangs, rings and shakes gears out. Loops with the clip."""
    t, inst = TL(), [grade()]
    s = SPOTS("Grown", "Happy")
    d = [math.dist(a, b) for a, b in zip(s["LeftHand"], s["Chest"])]
    beats = [i for i in range(1, len(d) - 1) if d[i] < d[i - 1] and d[i] <= d[i + 1] and d[i] < min(d) + 0.12]
    beats = [b for i, b in enumerate(beats) if i == 0 or b - beats[i - 1] > 3]
    print("happy beats", [b + 1 for b in beats])
    for i, b in enumerate(beats):
        at, p = b / 30, s["LeftHand"][b]
        p = [p[0], p[1], p[2] - 0.3]
        nova(t, inst, f"Beat{i}", p, at, 0.2, needles=10, up=10, fire=3, smoke=1, bolts=1, comic=True)
        bell(t, inst, f"Ring{i}", [0, 2.7, -1.1], at + 0.01, (6.5, 9, 11.5), ((GOLD, TEAL, GOLD), (TEAL, GOLD, AMBER))[i % 2], 0.06)
        shock(t, inst, f"Floor{i}", [0, 0, 0], at, 10, dome=False, race=8, rings=1)
        for j in range(2):
            loose_gear(t, inst, f"Jump{i}_{j}", ("of_gear_a", "of_gear_b")[j], [p[0], p[1], p[2]], (55 if j else -50) + i * 17, 2.6 + 0.4 * j, 5.6, 0.42, at, at + 0.95)
        lamp(t, inst, f"Lamp{i}", [0, 3, -1.5], at, 0.9, 12, 0.3)
    inst.append(part("Joy", [0, 3, 0, 0, 0, 0], [
        pe("Up", Texture="sim:impact_star4_2x2", **STAR, Shape=SPHERE, ShapeStyle=SURFACE, Lifetime=NR(0.4, 0.8), Speed=NR(1, 3), Acceleration=V3(0, 5, 0), RotSpeed=NR(-90, 90), Size=NS((0, 0), (0.3, 0.9, 0.3), (1, 0)),
           Color=CS((0, HOT), (1, GOLD)), LightEmission=0.7, Brightness=5)], size=(6, 5, 6), shape="Ball"))
    t.stream(0.1, "Joy.Up", 22, 1.2)
    return effect("Happy", "Happy", 2.0, inst, t, [4.6, 4.2, -10], [0, 2.7, 0], 50)


def egg_piece(t, inst, n, mid, at):
    look = {"class": "SurfaceAppearance", "name": "Look", "props": {"ColorMap": "sim:of_egg_color", "AlphaMode": E("AlphaMode.Overlay"), "Color": C3(WHITE)}}
    c = BOX[mid]["centre"]
    inst.append(mesh(n, mid, c + [0, 0, 0], BOX[mid]["size"], [look]))
    show(t, at, n, 0)
    return c, BOX[mid]["size"]


def egg_open(t, inst, POP, spin_from, big):
    """Shared by the hatch and the first evolution: the gear band races, light leaks from the seam, the top unscrews and blows off."""
    band = brass(inst, "Band", "of_band", [0, 1.45, 0, 0, 0, 0], [1.35, 1.5, 1.35])
    duo(t, spin_from, "Band", do="set", prop="Transparency", value=0)
    duo(t, spin_from, "Band", do="tween", prop="Size", from_=[v * 0.3 for v in band], to=band, time=0.18, style="Back", dir="Out")
    step, u = 0.14, spin_from
    while u < POP - 0.02:  # ticks that come faster and faster
        duo(t, u, "Band", do="spin", axis="Y", rate=20 / 0.03, time=0.03)
        u += step
        step = max(0.034, step * 0.8)
    inst.append(part("Seam", [0, 1.45, 0, 0, 0, 0], [
        pe("Leak", Texture="sim:spark_needle", **ALONG, Shape=CYLINDER, ShapeStyle=SURFACE, Lifetime=NR(0.12, 0.24), Speed=NR(12, 26), Drag=3, Size=NS((0, 1.5, 0.5), (1, 0.1)), Squash=NS((0, 1.5), (1, 1.5)),
           Color=CS((0, HOT), (0.4, GOLD), (1, AMBER)), LightEmission=1, Brightness=4)], size=(2.2, 0.1, 2.2)))
    t.stream(spin_from + 0.1, "Seam.Leak", 40, (POP - spin_from) * 0.5)
    t.stream((spin_from + POP) / 2, "Seam.Leak", 130, (POP - spin_from) / 2)
    duo(t, POP, "Band", do="tween", prop="Size", to=[v * (3.2 if i != 1 else 0.6) for i, v in enumerate(band)], time=0.3, style="Quart", dir="Out")
    duo(t, POP + 0.05, "Band", do="tween", prop="Transparency", to=1, time=0.25, style="Quad", dir="In")
    nova(t, inst, "Pop", [0, 1.7, 0], POP, 0.55 * big, needles=24, up=34, fire=7, smoke=5, bolts=3, comic=True)
    shock(t, inst, "Floor", [0, 0, 0], POP, 18 * big, race=26)
    pillar(t, inst, "Pillar", [0, 0.6, 0], POP, 2.0 * big, 16, 0.05)
    swirl(t, inst, "Twist", [0, 0.4, 0], POP + 0.02, 0.6, 2.8, 7, 4, 1.7, 0.6, 1.2)
    gears_out(t, inst, "Gear", [0, 1.8, 0], POP, POP + 1.3, 8, 0.55, 4.2)
    lamp(t, inst, "Lamp", [0, 3, -1], POP, 1.6, 22, 0.9)
    t.flash(POP, frames=2, value=0.2)
    t(POP, do="shake", amp=0.35, time=0.3, freq=26)


def egg_hatch():
    t, inst, POP = TL(), [grade()], 17 / 30
    clock(t, inst, "Dial", [0, 0.34, 0], (0, 0, 0), 8, 0.03, 1.5, tick=0.09)
    gather(t, inst, "Pull", [0, 1.6, 0], 3.6, 0.2, POP - 0.25, 80)
    egg_open(t, inst, POP, 0.04, 1.0)
    # the top half unscrews, flies up spinning and lands beside; the lower half cracks open like a cup and sinks
    c, size = egg_piece(t, inst, "Top", "of_egg_top", POP)
    t(POP, do="path", target="Top", points=[c, [0.6, 5.6, -0.4], [2.0, 6.4, -1.0], [3.4, 3.6, -1.6], [4.0, 0.75, -1.8]], time=0.7, style="Linear", offset=[0] * 6)
    t(POP, do="spin", target="Top", axis="Y", rate=900, time=0.7)
    t(POP + 0.7, do="path", target="Top", points=[[4.0, 0.75, -1.8], [4.3, 1.5, -1.9], [4.6, 0.8, -2.0]], time=0.24, style="Linear", offset=[0, 0, 0, 160, 0, 20])
    shock(t, inst, "Plop", [4.0, 0, -1.8], POP + 0.7, 6, dome=False, race=7, rings=1)
    c, low = egg_piece(t, inst, "Low", "of_egg_low", POP)
    for n, sz in (("Top", size), ("Low", low)):
        t(1.75, do="tween", target=n, prop="Size", to=[v * 0.04 for v in sz], time=0.25, style="Back", dir="In")
        show(t, 2.0, n, 1)
    return effect("EggHatch", "Egg Hatch", 2.5, inst, t, [5.6, 4.6, -10.2], [0.6, 2.6, 0], 52)


def evolve_baby():
    """Rings of light switch on one by one, the machine speeds up, the lid blows off, and comes back down as a hat."""
    t, inst, SWAP = TL(), [grade()], 1.0
    clock(t, inst, "Dial", [0, 0.34, 0], (0, 0, 0), 12, 0.02, 2.4, tick=0.1, fast=1.3)
    clock(t, inst, "Roof", [0, 6.2, 0], (180, 0, 0), 8, 0.5, SWAP + 0.05, tick=0.06, fast=1.6)
    for i, at in enumerate((0.08, 0.28, 0.46, 0.62, 0.76)):
        y, r, col = 0.5 + i * 0.75, 2.6 - abs(i - 2) * 0.22, (GOLD, TEAL)[i % 2]
        n = f"Power{i}"
        inst.append(mesh(n, "of_hoop", [0, y, 0, 0, 0, 0], [r * 3.4, 0.1, r * 3.4], material="Neon", color=col))
        show(t, at, n, 0.05)
        t(at, do="tween", target=n, prop="Size", to=[r * 2, 0.22, r * 2], time=0.12, style="Back", dir="Out")
        t(SWAP - 0.16, do="tween", target=n, prop="Size", to=[0.4, 0.3, 0.4], time=0.15, style="Quint", dir="In")
        show(t, SWAP, n, 1)
        inst.append(part(n + "On", [0, y, 0, 0, 0, 0], [
            pe("Spit", Texture="sim:spark_needle", **ALONG, Shape=CYLINDER, ShapeStyle=SURFACE, Lifetime=NR(0.14, 0.3), Speed=NR(10, 24), Drag=4, Size=NS((0, 1.5, 0.5), (1, 0.1)), Squash=NS((0, 1.5), (1, 1.5)),
               Color=CS((0, WHITE), (0.3, col), (1, col)), LightEmission=1, Brightness=4)], size=(r * 2, 0.1, r * 2)))
        t.emit(at + 0.06, n + "On.Spit", 16)
        shock(t, inst, f"Click{i}", [0, 0, 0], at + 0.06, 7 + i * 2, dome=False, race=6, rings=1)
        lamp(t, inst, f"ClickL{i}", [0, y, -2], at + 0.05, 0.6 + i * 0.12, 14, 0.2)
        t(at + 0.06, do="shake", amp=0.06 + 0.03 * i, time=0.1, freq=30)
    gather(t, inst, "Pull", [0, 1.7, 0], 5, 0.5, 0.45, 110)
    swirl(t, inst, "Wind", [0, 0.4, 0], 0.4, 0.58, 4.4, 1.2, 5, 1.1, 0.6, 0.6, way="In")
    egg_open(t, inst, SWAP, 0.1, 1.35)
    scar(t, inst, "Scar", [0, 0, 0], SWAP, 14, 2.6, chips=8, rim=False, flames=False)
    c, size = egg_piece(t, inst, "Hat", "of_egg_top", SWAP)
    ON = SWAP + 0.62
    sit = [0, 2.95, 0.05]
    t(SWAP, do="path", target="Hat", points=[c, [0.5, 7.5, 0.2], [0.2, 8.4, 0.5]], time=0.4, style="Quad", dir="Out", offset=[0] * 6)
    t(SWAP + 0.4, do="path", target="Hat", points=[[0.2, 8.4, 0.5], sit], time=ON - SWAP - 0.4, style="Quad", dir="In", offset=[0, 0, 0, 90, 0, 0])
    t(ON, do="path", target="Hat", points=[sit, [sit[0], sit[1], sit[2] - 0.02]], time=0.05, style="Linear", offset=[0] * 6)
    t(SWAP, do="spin", target="Hat", axis="Y", rate=1080, time=ON - SWAP)
    t(ON, do="tween", target="Hat", prop="Size", to=[size[0] * 0.85, size[1] * 0.55, size[2] * 0.85], time=0.07, style="Quad", dir="Out")
    t(ON + 0.07, do="tween", target="Hat", prop="Size", to=[v * 0.8 for v in size], time=0.16, style="Back", dir="Out")
    nova(t, inst, "Clonk", sit, ON, 0.3, needles=8, up=8, fire=0, smoke=2, bolts=1, comic=True)
    bell(t, inst, "ClonkB", sit, ON, (5, 7), (GOLD, TEAL), 0.07, "Top")
    t(2.5, do="tween", target="Hat", prop="Size", to=[v * 0.04 for v in size], time=0.25, style="Back", dir="In")
    show(t, 2.75, "Hat", 1)
    for i, (x, at) in enumerate(((0.36, 1.32), (-0.36, 1.46))):  # its eyes switch on, one, then the other
        inst.append(part(f"Eye{i}", [x, 1.9, -0.9, 0, 0, 0], [att("A", [pe("Glint", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.2), Speed=NR(0), Size=NS((0, 0.3), (0.3, 2.6), (1, 0)), Color=CS((0, WHITE), (1, TEAL)), LightEmission=1, Brightness=4, ZOffset=2)])]))
        t.emit(at, f"Eye{i}.A.Glint", 1)
    return effect("EvolveEggToBaby", "Evolve: Egg to Baby", 3.1, inst, t, [5.6, 5.4, -12], [0, 3.1, 0], 54)


def evolve_grown():
    """Great gears wind it up from behind, armour flies in from every side, two shoulder plates slam, and a hammer drops from the sky."""
    t, inst, SWAP = TL(), [grade()], 1.0
    clock(t, inst, "Dial", [0, 0.34, 0], (0, 0, 0), 17, 0.02, 2.9, tick=0.1, fast=1.2)
    # 1. three meshing gears behind it wind tighter and tighter
    for i, (x, y, k, mid, way) in enumerate(((-3.3, 4.4, 2.7, "of_gear_a", 1), (2.5, 5.3, 3.3, "of_gear_b", -1), (0.6, 9.9, 1.9, "of_gear_a", 1))):
        n = f"Great{i}"
        size = brass(inst, n, mid, [x, y, 3.4, 90, 0, 0], k)
        a = 0.04 + i * 0.09
        duo(t, a, n, do="set", prop="Transparency", value=0)
        duo(t, a, n, do="tween", prop="Size", from_=[v * 0.05 for v in size], to=size, time=0.22, style="Back", dir="Out")
        u, step = a, 0.13
        while u < SWAP - 0.02:
            duo(t, u, n, do="spin", axis="Y", rate=way * 16 * 3.3 / k / 0.03, time=0.03)
            u += step
            step = max(0.034, step * 0.86)
        duo(t, SWAP, n, do="tween", prop="Size", to=[v * 1.5 for v in size], time=0.3, style="Quad", dir="Out")
        duo(t, SWAP, n, do="tween", prop="Transparency", to=1, time=0.3, style="Quad", dir="In")
    inst.append(part("Grind", [-0.3, 5.0, 3.2, 0, 0, 0], [att("A", [
        pe("Spray", Texture="sim:spark_needle", **ALONG, EmissionDirection=E("NormalId.Bottom"), SpreadAngle={"Vector2": [70, 70]}, Lifetime=NR(0.25, 0.6), Speed=NR(14, 34), Acceleration=V3(0, -40, 0), Size=NS((0, 1.6, 0.5), (1, 0)),
           Squash=NS((0, 1.6), (1, 1.4)), Color=CS((0, HOT), (0.3, GOLD), (1, AMBER)), LightEmission=1, Brightness=4)])]))
    t.stream(0.25, "Grind.A.Spray", 60, 0.35)
    t.stream(0.6, "Grind.A.Spray", 160, 0.4)
    gather(t, inst, "Pull", [0, 1.8, 0], 6, 0.35, 0.6, 120)
    swirl(t, inst, "Wind", [0, 0.4, 0], 0.3, 0.68, 6, 2, 6, 1.2, 0.8, 0.6, way="In")
    # 2. armour flies in from all sides, each piece with its own ribbon and clang
    for i in range(10):
        a, y, at = i * 2.4, 1.0 + (i * 1.37) % 3.4, 0.46 + i * 0.045
        frm = [math.cos(a) * 11, y + 4 + (i % 3) * 2, math.sin(a) * 11]
        near = [math.cos(a) * 1.0, y * 0.8, math.sin(a) * 1.0]
        n = f"Fly{i}"
        size = [v * 0.5 for v in BOX["of_plate"]["size"]]
        inst.append(mesh(n, "of_plate", frm + [0, 0, 0], size, trail_kids(n, 1.3, GOLD if i % 3 else TEAL, 0.22, le=0.3, bright=4, col1=AMBER), color=(0.9, 0.62, 0.28) if i % 2 else (0.5, 0.56, 0.66)))
        show(t, at, n, 0)
        t(at, do="set", target=f"{n}.Trail", prop="Enabled", value=True)
        t(at, do="path", target=n, points=[frm, [frm[0] * 0.6 + math.sin(a) * 3, y + 3.4, frm[2] * 0.6 - math.cos(a) * 3], near], time=0.2, style="Quad", dir="In", offset=[0] * 6)
        t(at, do="spin", target=n, axis="Z", rate=1200, time=0.2)
        show(t, at + 0.2, n, 1)
        t(at + 0.2, do="set", target=f"{n}.Trail", prop="Enabled", value=False)
        inst.append(part(f"Tick{i}", near + [0, 0, 0], [att("A", [pe("Pop", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.2), Speed=NR(0), Size=NS((0, 1.5), (1, 5)), Rotation=NR(0, 360), Color=CS((0, HOT), (0.4, GOLD), (1, AMBER)), LightEmission=0, Brightness=10, ZOffset=3)])]))
        t.emit(at + 0.19, f"Tick{i}.A.Pop", 1)
    # 3. the flash
    nova(t, inst, "Swap", [0, 2.3, 0], SWAP, 0.95, needles=30, up=46, fire=9, smoke=5, bolts=3)
    shock(t, inst, "Floor", [0, 0, 0], SWAP, 32, race=44, rings=3)
    scar(t, inst, "Scar", [0, 0, 0], SWAP, 22, 3.0, chips=14)
    pillar(t, inst, "Pillar", [0, 0.2, 0], SWAP, 4.2, 26, 0.0)
    swirl(t, inst, "Twist", [0, 0.4, 0], SWAP + 0.05, 0.8, 5.5, 12, 5, 1.8, 1.1, 2.0)
    # 4. shoulder plates: left, right
    for i, (x, at) in enumerate(((1.55, 38 / 30), (-1.55, 46 / 30))):
        n, s = f"Shoulder{i}", (1 if x > 0 else -1)
        brass(inst, n, "of_plate_rim", [x * 6, 7.5, 0, 0, -90 * s, 40 * s], 0.62)
        duo(t, at - 0.16, n, do="set", prop="Transparency", value=0)
        duo(t, at - 0.16, n, do="tween", prop="CFrame", to=[x, 3.2, 0, 0, -90 * s, 25 * s], time=0.16, style="Quint", dir="In")
        duo(t, at + 0.1, n, do="tween", prop="Transparency", to=1, time=0.25, style="Quad", dir="In")
        nova(t, inst, f"Slam{i}", [x * 1.15, 3.3, -0.2], at, 0.36, needles=18, up=18, fire=2, smoke=2, bolts=2)
        bell(t, inst, f"SlamB{i}", [x * 1.15, 3.3, -0.2], at, (8, 11), (GOLD, TEAL), 0.06, "Right")
        lamp(t, inst, f"SlamL{i}", [x * 1.5, 4, -1], at, 1.2, 18, 0.4)
        t(at, do="shake", amp=0.3, time=0.18, freq=28)
    # 5. the hammer falls out of the sky into its hand
    END, hand = 54 / 30, [1.0, 1.3, -0.9]
    comet(t, inst, "Drop", [[7, 24, 6], [4, 12, 2.6], hand], END - 0.28, 0.28, 3.4, GOLD, AMBER, 0.3, ease="Quad")
    nova(t, inst, "Catch", [hand[0], 1.2, hand[2]], END, 0.62, needles=26, up=40, fire=7, smoke=4, bolts=3)
    shock(t, inst, "CatchF", [hand[0], 0, hand[2]], END, 25, race=30)
    gears_out(t, inst, "Gear", [0, 2.4, 0], SWAP, 2.6, 10, 0.85, 6.5)
    lamp(t, inst, "Lamp", [0, 5, -2], SWAP, 2.0, 32, 1.0)
    lamp(t, inst, "Lamp2", [1, 4, -3], END, 1.6, 26, 0.8)
    t.flash(SWAP, frames=3, value=0.28)
    t.flash(END, frames=2, value=0.14)
    t(SWAP, do="shake", amp=0.6, time=0.4, freq=24)
    t(END, do="shake", amp=0.5, time=0.35, freq=24)
    return effect("EvolveBabyToGrown", "Evolve: Baby to Grown", 3.5, inst, t, [8.5, 6.8, -17], [0, 4.4, 0], 56)


def orbiters(t, inst, prefix, centre, at, time, turns, sets, end_fade=True):
    """Little planets on brass hoops. sets: (radius, tilt, planet colour, size, start angle)."""
    for i, (r, tilt, col, k, start) in enumerate(sets):
        n, q = f"{prefix}{i}", math.radians(tilt)
        inst.append(mesh(n + "Rail", "of_hoop", list(centre) + [0, 0, tilt], [r * 2, 0.09, r * 2], material="Neon", color=GOLD))
        steps = max(18, int(abs(turns) * 24))
        pts = []
        for j in range(steps + 1):
            a = math.radians(start) + turns * 2 * math.pi * j / steps * (1 if i % 2 == 0 else -1)
            x = math.cos(a) * r
            pts.append([round(centre[0] + x * math.cos(q), 3), round(centre[1] + x * math.sin(q), 3), round(centre[2] + math.sin(a) * r, 3)])
        body = {"class": "Part", "name": n, "Shape": "Ball", "CFrame": pts[0] + [0, 0, 0], "Size": [k] * 3, "Transparency": 1, "Color": list(col), "Material": "Neon",
                "children": trail_kids(n, k * 0.8, col, 0.5, le=0.3, bright=3) + [att("A", [
                    pe("Halo", Texture="sim:glow_soft", Lifetime=NR(0.3), Speed=NR(0), LockedToPart=True, Size=NS((0, k * 2.4), (1, k * 2.4)), Color=CS((0, col), (1, col)), Transparency=NS((0, 1), (0.5, 0.6), (1, 1)), LightEmission=1, Brightness=1.2, ZOffset=-1),
                    pe("Dust", Texture="sim:glow_soft", SpreadAngle={"Vector2": [180, 180]}, Lifetime=NR(0.5, 0.9), Speed=NR(0.3, 1.2), Size=NS((0, k * 0.5, k * 0.2), (1, 0)), Color=CS((0, HOT), (1, col)), LightEmission=1, Brightness=6)])]}
        inst.append(body)
        show(t, at, n + "Rail", 0.8)
        show(t, at, n, 0)
        t(at, do="set", target=f"{n}.Trail", prop="Enabled", value=True)
        t(at, do="path", target=n, points=pts, time=time, style="Linear", offset=[0] * 6)
        t.stream(at, f"{n}.A.Halo", 9, time)
        t.stream(at, f"{n}.A.Dust", 14, time)
        if end_fade:
            t(at + time - 0.35, do="tween", target=n + "Rail", prop="Transparency", to=1, time=0.35, style="Quad", dir="In")
            t(at + time - 0.35, do="tween", target=n, prop="Transparency", to=1, time=0.35, style="Quad", dir="In")
            t(at + time - 0.2, do="set", target=f"{n}.Trail", prop="Enabled", value=False)


PLANETS = ((3.7, 18, (0.85, 0.2, 0.03), 0.7, 0), (4.4, -22, (0.02, 0.5, 0.46), 0.55, 130), (5.1, 8, (0.85, 0.42, 0.06), 0.85, 250))


def evolve_apex():
    """Its hammer goes up as a comet and comes down as a giant; three brass rings lock on, clang, clang, clang; one blow on an anvil of light, and the sparks become planets."""
    t, inst, SWAP = TL(), [grade()], 1.0
    clock(t, inst, "Dial", [0, 0.34, 0], (0, 0, 0), 24, 0.02, 3.6, tick=0.1, fast=1.2)
    clock(t, inst, "Sky", [0, 18, 0], (180, 0, 0), 26, 0.3, 2.0, tick=0.08, fast=1.5)
    comet(t, inst, "Throw", [[1.0, 1.6, -0.9], [1.0, 9, -0.6], [0.4, 21, 0]], 0.05, 0.42, 2.4, GOLD, AMBER, 0.35, ease="Quad", way="Out")
    nova(t, inst, "Toss", [1.0, 1.2, -0.9], 0.05, 0.45, needles=12, up=14, fire=5, smoke=3, bolts=1)
    gather(t, inst, "Pull", [0, 3, 0], 8, 0.4, 0.56, 130)
    swirl(t, inst, "Wind", [0, 0.4, 0], 0.35, 0.64, 8, 3, 7, 1.1, 1.1, 0.8, way="In")
    # it comes back as a giant one
    hs = [BOX["of_hammer"]["size"][0] * 4.5, BOX["of_hammer"]["size"][1] * 2.0, BOX["of_hammer"]["size"][2] * 3.8]
    for m, k, kw in (("Giant", 1, dict(children=[{"class": "SurfaceAppearance", "name": "Look", "props": {"ColorMap": "sim:of_apex_color", "AlphaMode": E("AlphaMode.Overlay"), "Color": C3(WHITE)}}])), ("GiantGlow", 1.05, dict(material="Neon", color=AMBER))):
        inst.append(mesh(m, "of_hammer", [0, 30, 0, 0, 0, 0], [v * k for v in hs], **kw))
        show(t, 0.62, m, 0 if k == 1 else 0.88)
        t(0.62, do="tween", target=m, prop="CFrame", to=[0, hs[1] / 2, 0, 0, 0, 0], time=SWAP - 0.62, style="Quad", dir="In")
        show(t, SWAP + 0.05, m, 1)
    comet(t, inst, "GiantTail", [[0, 32, 0], [0, 18, 0], [0, 4, 0]], 0.62, SWAP - 0.62, 6, AMBER, EMBER, 0.3, ease="Quad", head=False)
    nova(t, inst, "Swap", [0, 3.4, 0], SWAP, 1.4, needles=40, up=64, fire=13, smoke=7, bolts=5)
    shock(t, inst, "Floor", [0, 0, 0], SWAP, 48, race=60, rings=3)
    scar(t, inst, "Scar", [0, 0, 0], SWAP, 32, 3.7, chips=20)
    pillar(t, inst, "Pillar", [0, 0.2, 0], SWAP, 6, 36, 0.0)
    swirl(t, inst, "Twist", [0, 0.5, 0], SWAP + 0.05, 1.0, 8, 18, 6, 1.9, 1.7, 2.6)
    # three rings drop out of the sky and lock behind it
    hub = [0, 4.4, 1.5]
    for i, (at, r) in enumerate(((40 / 30, 3.9), (48 / 30, 3.0), (56 / 30, 2.1))):
        n = f"Lock{i}"
        size = brass(inst, n, "of_ring", [0, 24, 1.5, 90, 0, 0], [r, 5, r], shine=(GOLD, TEAL, AMBER)[i])
        duo(t, at - 0.24, n, 0.7, do="set", prop="Transparency", value=0)
        duo(t, at - 0.24, n, do="tween", prop="CFrame", to=hub + [90, 0, 0], time=0.24, style="Quad", dir="In")
        duo(t, at, n, do="tween", prop="Size", from_=[v * 1.25 for v in size], to=size, time=0.14, style="Back", dir="Out")
        duo(t, at + 0.05, n, do="spin", axis="Y", rate=(150, -210, 280)[i], time=1.7)
        duo(t, 3.35, n, do="tween", prop="Transparency", to=1, time=0.35, style="Quad", dir="In")
        nova(t, inst, f"Clang{i}", [0, 4.4 + r, 1.2], at, 0.36 + 0.05 * i, needles=16, up=18, fire=2, smoke=1, bolts=2)
        bell(t, inst, f"ClangB{i}", hub, at, (r * 3.4, r * 4.6), (GOLD, TEAL), 0.07)
        shock(t, inst, f"ClangF{i}", [0, 0, 0], at, 16 + 5 * i, dome=False, race=14, rings=1)
        lamp(t, inst, f"ClangL{i}", [0, 6, -1], at, 1.2, 24, 0.35)
        t(at, do="shake", amp=0.3 + 0.08 * i, time=0.2, freq=26)
    # one blow on an anvil of light, and the sparks stay as planets
    BLOW, A = 2.42, [1.0, 0, -4.6]
    k = 1.0
    c = [A[0], BOX["of_anvil"]["size"][1] / 2, A[2], 0, 0, 0]
    inst.append(mesh("Anvil", "of_anvil", [c[0], -2, c[2], 0, 0, 0], BOX["of_anvil"]["size"], material="Neon", color=(1.0, 0.45, 0.06)))
    show(t, 2.08, "Anvil", 0.1)
    t(2.08, do="tween", target="Anvil", prop="CFrame", to=c, time=0.16, style="Back", dir="Out")
    fade(t, BLOW + 0.05, "Anvil", 0.5)
    shock(t, inst, "AnvilF", A, 2.1, 9, dome=False, race=10, rings=1)
    comet(t, inst, "Swing", [[3.6, 8.5, 0], [2.6, 7.6, -3.6], [1.0, 2.0, -4.6]], BLOW - 0.14, 0.14, 3.0, GOLD, AMBER, 0.2, ease="Quad", head=False)
    nova(t, inst, "Blow", [A[0], 2.0, A[2]], BLOW, 1.05, needles=34, up=60, fire=13, smoke=8, bolts=5)
    shock(t, inst, "BlowF", A, BLOW, 38, race=46)
    bell(t, inst, "BlowB", [A[0], 2.4, A[2]], BLOW + 0.03, (15, 21, 27), (GOLD, GOLD, TEAL), 0.1)
    pillar(t, inst, "BlowP", [A[0], 0.4, A[2]], BLOW + 0.02, 3.6, 26, 0.1)
    for i, (r, tilt, col, sz, start) in enumerate(PLANETS):
        a, q = math.radians(start), math.radians(tilt)
        goal = [math.cos(a) * r * math.cos(q), 3.6 + math.cos(a) * r * math.sin(q), math.sin(a) * r]
        comet(t, inst, f"Born{i}", [[A[0], 2, A[2]], [goal[0] * 0.7 + (i - 1) * 3, 10 + i, goal[2] * 0.6 - 2], goal], BLOW, 0.42, 1.0, col, col, 0.35, ease="Quad", way="Out")
    orbiters(t, inst, "World", [0, 3.6, 0], BLOW + 0.42, 1.75, 0.5, PLANETS)
    gears_out(t, inst, "Gear", [0, 3.4, 0], SWAP, 3.0, 12, 1.2, 9)
    lamp(t, inst, "Lamp", [0, 8, -2], SWAP, 2.4, 46, 1.2)
    lamp(t, inst, "Lamp2", [A[0], 5, A[2]], BLOW, 2.0, 34, 1.0)
    t.flash(SWAP, frames=3, value=0.3)
    t.flash(BLOW, frames=2, value=0.18)
    t(SWAP, do="shake", amp=0.8, time=0.5, freq=22)
    t(BLOW, do="shake", amp=0.6, time=0.4, freq=24)
    return effect("EvolveGrownToApex", "Evolve: Grown to Apex", 4.7, inst, t, [12.5, 8.6, -22], [0, 6.4, 0], 58)


def apex_aura():
    """Always on, so it stays light: planets on brass hoops, a slow clock on the floor, embers, a glint now and then. Loops every 6 seconds."""
    t, inst, LEN = TL(), [], 6.0
    orbiters(t, inst, "World", [0, 3.6, 0], 0.0, LEN, 1.0, PLANETS, end_fade=False)
    for j, (tex, d, col, step) in enumerate((("of_clock_ring", 11, GOLD, 6), ("of_clock_gear", 8, TEAL, -15))):
        n = f"Dial{j}"
        inst.append(mesh(n, "plane", [0, 0.3 + 0.03 * j, 0, 0, 0, 0], [d, 0.05, d], [tint(tex, col, 1.4)]))
        show(t, 0, n, 0.35)
        for i in range(24):  # 24 ticks: the rim turns 144 degrees (12 hour marks), the gear 360 (24 teeth), so the loop closes
            t(i * 0.25, do="spin", target=n, axis="Y", rate=(5 if j == 0 else -15) / 0.06, time=0.06)
    inst.append(part("Heat", [0, 0.6, 0, 0, 0, 0], [
        pe("Ember", Texture="sim:glow_soft", Shape=CYLINDER, Lifetime=NR(1.2, 2.2), Speed=NR(1.5, 3.5), Acceleration=V3(0, 1.2, 0), Size=NS((0, 0), (0.2, 0.32, 0.12), (1, 0)), Color=CS((0, HOT), (0.5, GOLD), (1, EMBER)), LightEmission=1, Brightness=7)],
        size=(8, 0.4, 8)))
    t.stream(0, "Heat.Ember", 12, LEN)
    inst.append(part("Glints", [0, 3.6, 0, 0, 0, 0], [
        pe("Star", Texture="sim:impact_star4_2x2", **STAR, Shape=SPHERE, ShapeStyle=SURFACE, Lifetime=NR(0.5, 0.8), Speed=NR(0.1), Size=NS((0, 0), (0.4, 1.0, 0.3), (1, 0)), Color=CS((0, WHITE), (1, GOLD)), LightEmission=0.8, Brightness=4),
        pe("Bolt", Texture="sim:bolt_2x2", **STAR, Shape=SPHERE, Lifetime=NR(0.08, 0.13), Speed=NR(0.1), Rotation=NR(0, 360), Size=NS((0, 1.4), (1, 2.2)), Color=CS((0, HOT), (1, GOLD)), LightEmission=1, Brightness=4)], size=(7, 6, 7), shape="Ball"))
    t.stream(0, "Glints.Star", 4, LEN)
    t.stream(0, "Glints.Bolt", 2.5, LEN)
    return effect("ApexAura", "Apex Aura", LEN, inst, t, [7.5, 6.6, -13.5], [0, 3.3, 0], 52)


# ---------------------------------------------------------------- previews and output
def with_actors(d, scenes, post=None):
    """Preview only: the creature plays its clips. scenes: (stage, clip, from, to); a plain post takes the hit."""
    d = copy.deepcopy(d)
    t = TL()
    for j, (stage, clip, t0, t1) in enumerate(scenes):
        box = json.loads((HERE / "tracks" / f"boxes_{stage}.json").read_text())
        keys = sorted(k for k in box if k.startswith(f"ofprev_{stage}_{clip}_"))
        nth = int(keys[1][-2:]) - int(keys[0][-2:])
        for i, k in enumerate(keys):
            d["instances"].append(mesh(f"Act{j}_{i}", k, box[k]["centre"] + [0, 0, 0], box[k]["size"], [{"class": "SurfaceAppearance", "name": "Look", "props": {
                "ColorMap": f"sim:ofprev_{stage}", "EmissiveMask": f"sim:ofprev_{stage}_glow", "AlphaMode": E("AlphaMode.Overlay"), "Color": C3(WHITE), "EmissiveStrength": 1.5, "EmissiveTint": C3(WHITE)}}]))
        n, u, last = 0, t0, None
        while u < t1 - 1e-6:
            now = f"Act{j}_{n % len(keys)}"
            if last != now:
                show(t, u, now, 0)
                if last:
                    show(t, u, last, 1)
            last, n, u = now, n + 1, u + nth / 30
        show(t, t1, last, 1)
    if post:
        x, z, hit, push = post
        d["instances"].append({"class": "Part", "name": "Post", "Shape": "Block", "CFrame": [x, 2.3, z, 0, 0, 0], "Size": [1.7, 4.6, 1.7], "Transparency": 0, "Color": [0.45, 0.47, 0.55], "Material": "SmoothPlastic", "children": []})
        t(hit + 0.03, do="tween", target="Post", prop="CFrame", to=[x - push * 0.5, 2.6, z - push, -18, 0, 12], time=0.12, style="Quad", dir="Out")
        t(hit + 0.2, do="tween", target="Post", prop="CFrame", to=[x - push * 0.5, 2.3, z - push, 0, 0, 0], time=0.4, style="Bounce", dir="Out")
    d["timeline"] += t.ev
    d["title"] += " (preview)"
    return d


A24, A36 = 24 / 30, 36 / 30
SET = {  # name: (builder, who plays what in the preview, the post)
    "iron_bash": (iron_bash, lambda e: [("Apex", "Ability_Melee", 0, A24), ("Apex", "Idle", A24, e)], (-1, -6.4, 7 / 30, 2.0)),
    "bonk": (bonk, lambda e: [("Apex", "Ability_Free", 0, A24), ("Apex", "Idle", A24, e)], (-1.2, -6.4, 6 / 30, 0.8)),
    "steel_plate": (steel_plate, lambda e: [("Apex", "Ability_AoE", 0, A24), ("Apex", "Idle", A24, e)], None),
    "forge_throw": (forge_throw, lambda e: [("Apex", "Ability_Ranged", 0, A24), ("Apex", "Idle", A24, e)], (0, -18.8, 0.66, 2.2)),
    "ground_slam": (ground_slam, lambda e: [("Apex", "Ability_AoE", 0, A24), ("Apex", "Idle", A24, e)], None),
    "ultimate": (ultimate, lambda e: [("Apex", "Ability_Ultimate", 0, A36), ("Apex", "Idle", A36, e)], None),
    "happy": (happy, lambda e: [("Grown", "Happy", 0, 1.5), ("Grown", "Idle", 1.5, e)], None),
    "egg_hatch": (egg_hatch, lambda e: [("Egg", "Egg_Hatch", 0, 17 / 30), ("Baby", "Idle", 17 / 30, e)], None),
    "evolve_baby": (evolve_baby, lambda e: [("Egg", "Egg_Wobble", 0, 1.0), ("Baby", "Idle", 1.0, e)], None),
    "evolve_grown": (evolve_grown, lambda e: [("Baby", "Idle", 0, 1.0), ("Grown", "Idle", 1.0, e)], None),
    "evolve_apex": (evolve_apex, lambda e: [("Grown", "Idle", 0, 1.0), ("Apex", "Idle", 1.0, e)], None),
    "apex_aura": (apex_aura, lambda e: [("Apex", "Idle", 0, e)], None)}

if __name__ == "__main__":
    for key in sys.argv[1:] or SET:
        build, cast, post = SET[key]
        d = build()
        d["instances"] = [i for i in d["instances"] if i]
        write(d, "orrery_" + key)
        write(with_actors(build(), cast(d["duration"]), post), f"orrery_{key}_preview")
