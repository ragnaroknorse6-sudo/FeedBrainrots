"""Cometclaw effects, in the picked mix (2026-12-30): crystal burst for hits, falling comet for throws and landings,
snowflake magic and glacier walls for the biggest moments, cartoon snow for the small ones. See STORYBOARD.md.

Shapes: the ice crystal and its splinters. Colours: white, ice, cyan, blue, navy.
The creature stands at the origin on the floor and faces -Z. Each move starts with its clip, on the timing in pacing/pace.py.
Run: python build_cometclaw_set.py [name ...]   (also writes a preview with the animated creature and a target)
"""
import json
import math
import random
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(Path.home() / ".claude/skills/roblox-vfx/sim/effects"))
sys.path.insert(0, str(HERE.parent.parent / "pacing"))
import fxprops  # noqa: E402
import pace  # noqa: E402
import slow  # noqa: E402
from fxlib import NR, NS, CS, C3, V3, V2, E, FB4, STAR, PERP, PAR, TL, pe, att, part, mesh, sa, beam, grade, write  # noqa: E402
from fxmore import trail_kids  # noqa: E402
from fxprops import debris, place  # noqa: E402

BOX = json.loads((HERE / "meshes.json").read_text())
fxprops.PROPS.update(BOX)
SPOTS = lambda stage, clip: json.loads((HERE / "tracks60" / f"{stage}_{clip}.json").read_text())

WHITE = (1, 1, 1)
ICE = (0.68, 0.93, 1.0)
CYAN = (0.16, 0.68, 1.0)
BLUE = (0.05, 0.3, 1.0)
DEEP = (0.03, 0.09, 0.45)
NAVY = (0.02, 0.04, 0.16)
# spark_needle and the splinters are drawn upright and VelocityParallel lays the picture's X axis along the travel, so turn them 90
ALONG = {**PAR, "Rotation": NR(90)}
SPHERE = E("ParticleEmitterShape.Sphere")
CYLINDER = E("ParticleEmitterShape.Cylinder")
SURFACE = E("ParticleEmitterShapeStyle.Surface")
UP = {"EmissionDirection": E("NormalId.Top")}
STAGE = {"ground": "dark", "dummy": False, "brightness": "studio", "skyTop": "#141c34", "skyBottom": "#3f5878"}


def show(t, at, name, value=0.0):
    t(at, do="set", target=name, prop="Transparency", value=value)


def fade(t, at, name, time, to=1):
    t(at, do="tween", target=name, prop="Transparency", to=to, time=time, style="Quad", dir="In")


# ---------------------------------------------------------------- the big shared pieces
def burst(t, inst, n, pos, at, k=1.0, needles=26, slivers=16, up=30, mist=8, twin=True):
    """The hit itself: flash, crystal star with a dark twin, needles of light, real-looking splinters, a fountain and cold mist."""
    heart = [
        pe("Flash", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.06), Speed=NR(0), Size=NS((0, 5 * k), (1, 9 * k)), Color=CS((0, WHITE), (1, ICE)), LightEmission=1, Brightness=4, ZOffset=6),
        pe("Star", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.34), Speed=NR(0), Size=NS((0, 6 * k), (1, 15 * k)), Rotation=NR(0, 360),
           Color=CS((0, WHITE), (0.15, ICE), (0.45, CYAN), (1, BLUE)), LightEmission=0, Brightness=7, ZOffset=3),
        pe("Dark", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.28), Speed=NR(0), Size=NS((0, 8 * k), (1, 17.5 * k)), Rotation=NR(0, 360), Color=CS((0, DEEP), (1, NAVY)),
           LightEmission=0, Brightness=3, ZOffset=0.5)]
    inst.append(part(n, list(pos) + [0, 0, 0], [att("A", heart),
        pe("Needles", Texture="sim:spark_needle", **ALONG, Shape=SPHERE, Lifetime=NR(0.2, 0.45), Speed=NR(42 * k, 84 * k), Drag=5, Size=NS((0, 0.5), (0.25, 2.5 * k, 0.9 * k), (0.6, 1.7 * k, 0.5), (1, 0.1)),
           Squash=NS((0, 1.7), (1, 1.7)), Color=CS((0, WHITE), (0.35, ICE), (1, CYAN)), LightEmission=0.5, Brightness=4.5, ZOffset=2),
        pe("Slivers", Texture="sim:cc_splinter_2x2", **STAR, **ALONG, Shape=SPHERE, Lifetime=NR(0.45, 0.9), Speed=NR(20 * k, 52 * k), Drag=2.4, Acceleration=V3(0, -38, 0),
           Size=NS((0, 0.5 * k), (0.12, 1.7 * k, 0.7 * k), (0.7, 1.4 * k, 0.5 * k), (1, 0)), Color=CS((0, WHITE), (0.3, ICE), (1, CYAN)), LightEmission=0, LightInfluence=0, Brightness=6, ZOffset=2.5),
        pe("Mist", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.7, 1.3), Speed=NR(6 * k, 16 * k), Drag=3, Acceleration=V3(0, 2, 0), Rotation=NR(0, 360), RotSpeed=NR(-40, 40),
           Size=NS((0, 1.8 * k), (1, 6 * k, 1.4 * k)), Color=CS((0, ICE), (0.4, (0.3, 0.55, 0.95)), (1, (0.12, 0.2, 0.5))), Transparency=NS((0, 0.45), (0.5, 0.68), (1, 1)),
           LightEmission=0, LightInfluence=0.1, Brightness=4, ZOffset=-1)], size=(1.6 * k,) * 3, shape="Ball"))
    inst.append(part(n + "Sky", list(pos) + [0, 0, 0], [att("A", [
        pe("Up", Texture="sim:cc_splinter_2x2", **STAR, **ALONG, **UP, SpreadAngle=V2(42, 42), Lifetime=NR(0.6, 1.15), Speed=NR(34 * k, 70 * k), Drag=1.6, Acceleration=V3(0, -60, 0),
           Size=NS((0, 0.4 * k), (0.15, 1.5 * k, 0.6 * k), (0.7, 1.1 * k, 0.4 * k), (1, 0)), Color=CS((0, WHITE), (0.3, ICE), (1, CYAN)), LightEmission=0, LightInfluence=0, Brightness=6, ZOffset=1),
        pe("Glitter", Texture="sim:impact_star4_2x2", **STAR, **UP, SpreadAngle=V2(70, 70), Lifetime=NR(0.7, 1.5), Speed=NR(14 * k, 40 * k), Drag=1.6, Acceleration=V3(0, -26, 0), Rotation=NR(0, 360), RotSpeed=NR(-200, 200),
           Size=NS((0, 0.2), (0.2, 0.7 * k, 0.25 * k), (0.7, 0.4 * k, 0.15 * k), (1, 0)), Color=CS((0, WHITE), (1, ICE)), LightEmission=1, Brightness=4)])]))
    for c, m in (("Flash", 1), ("Star", 1), ("Dark", int(twin))):
        if m:
            t.emit(at, f"{n}.A.{c}", m)
    for c, m, late in (("Needles", needles, 0), ("Slivers", slivers, 0), ("Mist", mist, 0.05)):
        if m:
            t.emit(at + late, f"{n}.{c}", m)
    if up:
        t.emit(at, f"{n}Sky.A.Up", up)
        t.emit(at + 0.03, f"{n}Sky.A.Glitter", up)


def shock(t, inst, n, pos, at, width, dome=True, race=32, rings=2, wall=True):
    """Floor: painted rings, needles racing out, and a rolling wall of snow; over it a dome of cold light."""
    kids = []
    for i in range(rings):
        kids.append(pe(f"Ring{i}", Texture="sim:ring_paint_4x4", **FB4, **PERP, Lifetime=NR(0.42 + i * 0.1), Size=NS((0, width * 0.2), (1, width * (1 - 0.22 * i))),
                       Color=CS((0, WHITE), (0.12, (ICE, CYAN)[i % 2]), (1, BLUE)), LightEmission=0.2, Brightness=5, ZOffset=0.3 - i * 0.05))
        t.emit(at + i * 0.1, f"{n}.A.Ring{i}", 1)
    w = width / 25
    inst.append(part(n, [pos[0], pos[1] + 0.45, pos[2], 0, 0, 0], [att("A", kids),
        pe("Race", Texture="sim:spark_needle", **ALONG, Shape=CYLINDER, ShapeStyle=SURFACE, Lifetime=NR(0.22, 0.46), Speed=NR(30 * w, 66 * w), Drag=5, Size=NS((0, 3.2 * w, 1.2 * w), (0.5, 2.4 * w, 0.8 * w), (1, 0.1)),
           Squash=NS((0, 1.2), (1, 1.5)), Color=CS((0, WHITE), (0.4, ICE), (1, CYAN)), LightEmission=0.6, Brightness=4)], size=(3 * w, 0.1, 3 * w)))
    if race:
        t.emit(at, f"{n}.Race", race)
    if wall:
        inst.append(part(n + "Snow", [pos[0], pos[1] + 2.3 * w, pos[2], 0, 0, 0], [
            pe("Puffs", Texture="sim:smoke_cel_4x4", **FB4, Shape=CYLINDER, ShapeStyle=SURFACE, Lifetime=NR(0.55, 1.0), Speed=NR(18 * w, 32 * w), Drag=3, Acceleration=V3(0, 3, 0), Size=NS((0, 1.0 * w, 0.4 * w), (0.3, 3.4 * w, 1.0 * w), (0.6, 2.8 * w, 0.8 * w), (1, 0)),
               Rotation=NR(0, 360), RotSpeed=NR(-60, 60), Color=CS((0, WHITE), (0.45, (0.66, 0.87, 1.0)), (1, (0.25, 0.55, 1.0))), Transparency=NS((0, 0), (0.7, 0.05), (1, 0.4)),
               LightEmission=0, LightInfluence=0, Brightness=4.5)], size=(5 * w, 0.5, 5 * w)))
        t.emit(at + 0.02, f"{n}Snow.Puffs", max(8, race // 2))
    if dome:
        inst.append(mesh(n + "Dome", "dome", [pos[0], pos[1] + 0.1, pos[2], 0, 0, 0], [2, 1, 2], [sa("mesh_shock_ring", CYAN, 2.2, CYAN)]))
        show(t, at, n + "Dome", 0.25)
        t(at, do="tween", target=n + "Dome", prop="Size", to=[width, width * 0.36, width], time=0.42, style="Quart", dir="Out")
        t(at, do="tween", target=n + "Dome", prop="CFrame", to=[pos[0], pos[1] + 0.05 + width * 0.18, pos[2], 0, 0, 0], time=0.42, style="Quart", dir="Out")
        fade(t, at + 0.06, n + "Dome", 0.32)


def frost(t, inst, n, pos, at, width, end, layers=3, time=0.16):
    """Frost runs out over the floor and stays till end, brightest in the middle, over a soft blue light."""
    x, y, z = pos
    for i in range(layers + 1):
        tex, k, col, em, tr = ("cc_frost", 1 - 0.26 * i, (CYAN, ICE, WHITE)[min(i, 2)], 1.6 + 0.5 * i, 0.05) if i < layers else ("glow_falloff", 1.15, BLUE, 1.5, 0.3)
        m, d = f"{n}{i}", width * k
        inst.append(mesh(m, "plane", [x, y + 0.22 + 0.025 * i, z, 0, i * 67, 0], [d * 0.12, 0.05, d * 0.12], [sa(tex, col, em, col)]))
        show(t, at, m, tr)
        t(at, do="tween", target=m, prop="Size", to=[d, 0.05, d], time=time + 0.05 * i, style="Quart", dir="Out")
        fade(t, end - 0.6, m, 0.6)


def crystal(t, inst, n, mid, foot, h, w, tilt, yaw, at, end=None, time=0.13, shine=False):
    """A real crystal shoots up out of the floor, point first, leaning tilt degrees toward yaw (0 = toward -Z)."""
    a = math.radians(yaw)
    rot = [-tilt * math.cos(a), random.Random(n).uniform(0, 360) if tilt == 0 else yaw, tilt * math.sin(a)]
    if tilt:  # lean about the axis square to the heading
        rot = euler_lean(tilt, yaw, random.Random(n).uniform(0, 360))
    s = [w, h, w]
    size, c = [round(v * q, 3) for v, q in zip(BOX[mid]["size"], s)], [v * q for v, q in zip(BOX[mid]["centre"], s)]
    r = math.radians(tilt)
    axis = [-math.sin(a) * math.sin(r), math.cos(r), -math.cos(a) * math.sin(r)]
    up = place(list(foot) + rot, c)
    low = place([f - q * h * 1.08 for f, q in zip(foot, axis)] + rot, c)
    for m, g, kw in ((n, 1.0, dict(children=[sa("cc_ice", (0.86, 0.93, 1.0), 0.22, (0.2, 0.5, 1.0))])), (n + "Glow", 1.05, dict(material="Neon", color=CYAN)))[:2 if shine else 1]:
        if g == 1.0:
            kw["children"][0]["props"]["AlphaMode"] = E("AlphaMode.Overlay")
        inst.append(mesh(m, mid, low, [v * g for v in size], **kw))
        show(t, at, m, 0 if g == 1 else 0.82)
        t(at, do="tween", target=m, prop="CFrame", to=up, time=time, style="Back", dir="Out")
        if end:
            show(t, end, m, 1)
    return up[:3]


def euler_lean(tilt, yaw, spin):
    """XYZ angles that turn a crystal by spin about its own length and then lean it toward yaw."""
    import numpy as np
    r, a, s = (math.radians(v) for v in (tilt, yaw, spin))
    ax = np.array([-math.cos(a), 0, math.sin(a)])  # leaning (0,1,0) toward (-sin yaw, 0, -cos yaw)
    K = np.array([[0, -ax[2], ax[1]], [ax[2], 0, -ax[0]], [-ax[1], ax[0], 0]])
    L = np.eye(3) + math.sin(r) * K + (1 - math.cos(r)) * K @ K
    M = L @ np.array([[math.cos(s), 0, math.sin(s)], [0, 1, 0], [-math.sin(s), 0, math.cos(s)]])
    y = math.asin(max(-1, min(1, M[0][2])))
    out = [math.degrees(math.atan2(-M[1][2], M[2][2])), math.degrees(y), math.degrees(math.atan2(-M[0][1], M[0][0]))]
    assert np.allclose(np.array(fxprops._rot(*out)), M, atol=1e-6), "angle order"
    return [round(v, 3) for v in out]


def shatter(t, inst, n, pos, at, radius, high, chunks=8, k=1.0, end=None, seed=2, slivers=30):
    """Ice breaks: splinters and powder everywhere at once, and real chunks that fall, skid and melt."""
    x, y, z = pos
    inst.append(part(n, [x, y + high / 2, z, 0, 0, 0], [
        pe("Slivers", Texture="sim:cc_splinter_2x2", **STAR, **ALONG, Shape=CYLINDER, SpreadAngle=V2(60, 60), Lifetime=NR(0.5, 1.0), Speed=NR(16, 46), Drag=1.8, Acceleration=V3(0, -46, 0),
           Size=NS((0, 1.5 * k, 0.6 * k), (0.7, 1.1 * k, 0.4 * k), (1, 0)), Color=CS((0, WHITE), (0.3, ICE), (1, CYAN)), LightEmission=0, LightInfluence=0, Brightness=6, ZOffset=1),
        pe("Powder", Texture="sim:smoke_cel_4x4", **FB4, Shape=CYLINDER, Lifetime=NR(0.45, 0.8), Speed=NR(3, 9), Drag=2, Rotation=NR(0, 360), Size=NS((0, 1.0 * k), (0.3, 3.4 * k, 1.0 * k), (1, 0)),
           Color=CS((0, WHITE), (0.45, (0.66, 0.87, 1.0)), (1, (0.25, 0.55, 1.0))), Transparency=NS((0, 0), (0.7, 0.1), (1, 0.5)), LightEmission=0, LightInfluence=0, Brightness=4.5),
        pe("Glint", Texture="sim:impact_star4_2x2", **STAR, Shape=CYLINDER, Lifetime=NR(0.12, 0.3), Speed=NR(0.1), Size=NS((0, 0), (0.4, 2.6 * k, 0.8 * k), (1, 0)), Color=CS((0, WHITE), (1, ICE)), LightEmission=1, Brightness=4, ZOffset=4)],
        size=(radius * 2, high, radius * 2)))
    t.emit(at - 0.14, f"{n}.Glint", 5)
    t.emit(at, f"{n}.Slivers", slivers)
    t.emit(at, f"{n}.Powder", slivers // 3)
    if chunks:
        rocks = debris(t, n + "Bit", [x, y + high * 0.4, z], chunks, at, scale=(0.55 * k, 1.35 * k), speed=(7, 17), up=(10, 26), tint=WHITE, seed=seed, sink_at=end or at + 0.9, jitter=radius * 0.5,
                       meshes=["cc_chunk_0", "cc_chunk_1", "cc_chunk_2"], tex="cc_ice")
        for q in rocks:
            q["children"][0]["props"].update(EmissiveStrength=1.1, EmissiveTint=C3((0.35, 0.72, 1.0)), AlphaMode=E("AlphaMode.Overlay"))
        inst.extend(rocks)


def spiral(centre, radius, turns, start=0.0, rise=0.0, end_radius=None, steps=30):
    n = max(6, int(abs(turns) * steps))
    out = []
    for i in range(n + 1):
        u = i / n
        a = math.radians(start) + u * turns * 2 * math.pi
        q = radius + ((radius if end_radius is None else end_radius) - radius) * u
        out.append([round(centre[0] + math.cos(a) * q, 3), round(centre[1] + rise * u, 3), round(centre[2] + math.sin(a) * q, 3)])
    return out


def comet(t, inst, n, points, at, time, width, col=ICE, col1=BLUE, life=0.35, ease="Linear", way="In", head=True, bright=4):
    """A cold head dragging a tapered ribbon along a path."""
    kids = trail_kids(n, width, col, life, le=0.3, bright=bright, col1=col1)
    if head:
        kids.append(att("H", [pe("Head", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.08), Speed=NR(0), LockedToPart=True, Size=NS((0, width * 1.5), (1, width * 1.1)),
                                 Color=CS((0, WHITE), (1, ICE)), LightEmission=1, Brightness=3)]))
        t.stream(at, f"{n}.H.Head", 30, time)
    inst.append(part(n, points[0] + [0, 0, 0], kids, size=(0.2, 0.2, 0.2)))
    t(at, do="path", target=n, points=points, time=time, style=ease, dir=way, offset=[0] * 6)
    t(at, do="set", target=f"{n}.Trail", prop="Enabled", value=True)
    t(at + time, do="set", target=f"{n}.Trail", prop="Enabled", value=False)


def gather(t, inst, n, pos, radius, at, time, rate=70):
    """Frost sucked in to one point."""
    inst.append(part(n, list(pos) + [0, 0, 0], [
        pe("Pull", Texture="sim:spark_needle", **ALONG, Shape=SPHERE, ShapeStyle=SURFACE, ShapeInOut=E("ParticleEmitterShapeInOut.Inward"), Lifetime=NR(0.14, 0.2), Speed=NR(radius * 4, radius * 5.4),
           Size=NS((0, 0.2), (0.4, 1.3, 0.4), (1, 0.1)), Squash=NS((0, 1.2), (1, 1.6)), Color=CS((0, BLUE), (1, ICE)), LightEmission=1, Brightness=4)], size=(radius * 2,) * 3, shape="Ball"))
    t.stream(at, f"{n}.Pull", rate, time)


def halo(t, inst, n, pos, at, sizes=(10, 14, 18), cols=(ICE, CYAN, WHITE), gap=0.08, face="Front"):
    """Standing rings of frost, one after another."""
    kids = []
    for i, (w, col) in enumerate(zip(sizes, cols)):
        kids.append(pe(f"Ring{i}", Texture="sim:ring_paint_4x4", **FB4, Orientation=E("ParticleOrientation.VelocityPerpendicular"), EmissionDirection=E(f"NormalId.{face}"), Speed=NR(0.01),
                       Lifetime=NR(0.4 + i * 0.05), Size=NS((0, w * 0.2), (0.5, w * 0.85), (1, w)), Rotation=NR(0, 360), Color=CS((0, WHITE), (0.15, col), (1, BLUE if i < 2 else CYAN)),
                       LightEmission=0.2, Brightness=5, ZOffset=0.5))
        t.emit(at + i * gap, f"{n}.A.Ring{i}", 1)
    inst.append(part(n, list(pos) + [0, 0, 0], [att("A", kids)]))


def swirl(t, inst, n, centre, at, time, radius, rise, count=4, turns=1.6, width=1.0, end_radius=None, cols=(ICE, CYAN, WHITE, BLUE), way="Out"):
    for i in range(count):
        comet(t, inst, f"{n}{i}", spiral(centre, radius, turns, i * 360 / count + 20, rise, end_radius), at + (i % 2) * 0.05, time, width, cols[i % len(cols)], life=0.35, ease="Quad", way=way, head=False)


def snowfall(t, inst, n, pos, size, at, time, rate=40):
    inst.append(part(n, list(pos) + [0, 0, 0], [
        pe("Snow", Texture="sim:glow_soft", EmissionDirection=E("NormalId.Bottom"), SpreadAngle=V2(25, 25), Lifetime=NR(1.0, 1.7), Speed=NR(3, 7), Acceleration=V3(1.5, -1, 0), Size=NS((0, 0), (0.15, 0.36, 0.14), (0.8, 0.28, 0.1), (1, 0)),
           Color=CS((0, WHITE), (1, ICE)), LightEmission=0.6, LightInfluence=0, Brightness=6),
        pe("Flakes", Texture="sim:cc_flake", EmissionDirection=E("NormalId.Bottom"), SpreadAngle=V2(30, 30), Lifetime=NR(1.0, 1.6), Speed=NR(3, 6), Rotation=NR(0, 360), RotSpeed=NR(-90, 90), Size=NS((0, 0), (0.2, 0.75, 0.3), (0.8, 0.6, 0.2), (1, 0)),
           Color=CS((0, WHITE), (1, ICE)), LightEmission=0.6, LightInfluence=0, Brightness=6)], size=size))
    t.stream(at, f"{n}.Snow", rate, time)
    t.stream(at, f"{n}.Flakes", rate / 4, time)


def lamp(t, inst, n, pos, at, bright=1.6, reach=26, fade_time=0.9):
    inst.append(part(n, list(pos) + [0, 0, 0], [{"class": "PointLight", "name": "L", "props": {"Brightness": 0, "Range": reach, "Color": C3((0.45, 0.8, 1.0)), "Shadows": False}}]))
    t(at, do="set", target=f"{n}.L", prop="Brightness", value=bright)
    t(at + 0.06, do="tween", target=f"{n}.L", prop="Brightness", to=0, time=fade_time, style="Quad", dir="Out")


def effect(name, title, duration, inst, t, pos, at, fov=55):
    return {"name": name, "title": "Cometclaw " + title, "duration": duration, "seed": 5, "camera": {"pos": pos, "at": at, "fov": fov}, "stage": STAGE, "instances": inst, "timeline": t.ev}


# ---------------------------------------------------------------- battle moves
def big_clap():
    """The signature move: the claws meet, the cold runs along the floor and a crown of crystals bursts up round the target."""
    t, inst, rnd = TL(), [grade()], random.Random(11)
    HIT = 7 / 30
    P = [0, 2.2, -3.8]               # where the claws meet
    T = [0, 0, -10.0]                # the floor under the target
    CROWN, BREAK = HIT + 0.13, 1.7

    # 1. wide open: cold breath on both claws, frost drawn in to the meeting point
    gather(t, inst, "Pull", P, 5.0, 0.0, HIT - 0.05, 230)
    for s in ("Left", "Right"):
        kids = trail_kids(s + "Cold", 2.0, ICE, 0.24, le=0.3, bright=5, col1=BLUE)
        inst.append(part(s + "Cold", [0, 2, -1, 0, 0, 0], kids + [
            pe("Breath", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.3, 0.5), Speed=NR(0.5, 2), Rotation=NR(0, 360), Size=NS((0, 0.8), (1, 2.0, 0.5)), Color=CS((0, ICE), (1, BLUE)),
               Transparency=NS((0, 0.45), (1, 1)), LightEmission=0.1, LightInfluence=0, Brightness=5),
            pe("Glint", Texture="sim:impact_star4_2x2", **STAR, Shape=SPHERE, Lifetime=NR(0.1, 0.18), Speed=NR(0.1), Size=NS((0, 0.4), (0.5, 1.3, 0.4), (1, 0)), Color=CS((0, WHITE), (1, ICE)), LightEmission=1, Brightness=4, ZOffset=2)],
            size=(1.2, 1.2, 1.2), shape="Ball"))
        ride(t, s + "Cold", "Apex", "Ability_Melee", s + "Hand", 0, 42)
        t(0.5, do="set", target=f"{s}Cold.Trail", prop="Enabled", value=True, real=True)
        t(0.72, do="set", target=f"{s}Cold.Trail", prop="Enabled", value=False, real=True)
        t.stream(0, s + "Cold.Breath", 45, HIT)
        t.stream(0, s + "Cold.Glint", 26, HIT)

    inst.append(part("Seed", P + [0, 0, 0], [att("A", [
        pe("Core", Texture="sim:glow_soft", Lifetime=NR(0.1), Speed=NR(0), Size=NS((0, 2.4), (1, 3.4)), Color=CS((0, ICE), (1, BLUE)), LightEmission=1, Brightness=1.6),
        pe("Flake", Texture="sim:cc_flake", Lifetime=NR(0.24), Speed=NR(0), Rotation=NR(0), RotSpeed=NR(500), Size=NS((0, 7.5), (1, 0.8)), Color=CS((0, CYAN), (1, WHITE)), Transparency=NS((0, 1), (0.3, 0.1), (1, 0)), LightEmission=0.5, Brightness=6, ZOffset=1)])]))
    t.stream(0.05, "Seed.A.Core", 30, HIT - 0.06)
    t.emit(0, "Seed.A.Flake", 1)
    frost(t, inst, "Stand", [0, 0, -0.6], 0.03, 11, 1.6, layers=2, time=0.18)

    # 2. the clap
    burst(t, inst, "Clap", P, HIT, 0.85, needles=24, slivers=18, up=16, mist=6)
    halo(t, inst, "Halo", [P[0], P[1], P[2] - 0.4], HIT + 0.01, (9, 12), (ICE, CYAN))
    shock(t, inst, "Floor", [0, 0, P[2]], HIT + 0.01, 20, race=22, rings=2)

    # 3. the cold runs to the target: crystals one after another, taller and taller, in a widening line
    rows = 6
    for i in range(rows):
        u = i / (rows - 1)
        z, at = -5.0 - 3.6 * u, HIT + 0.02 + 0.1 * u
        for j, side in enumerate((-1, 1)):
            x = side * (0.55 + 0.9 * u) + rnd.uniform(-0.25, 0.25)
            crystal(t, inst, f"Run{i}{j}", ("cc_spike_3", "cc_spike_1")[(i + j) % 2], [round(x, 2), 0, round(z + rnd.uniform(-0.25, 0.25), 2)], 1.3 + 2.0 * u + rnd.uniform(-0.2, 0.5), 1.7 + 1.5 * u, 14 + 12 * u, -side * 62, at, BREAK - 0.12 + 0.1 * u, 0.1)
        if i % 2 == 0:
            frost(t, inst, f"Track{i}", [0, 0.01 * i, z], at, 4.5 + 3 * u, 2.5, layers=2, time=0.1)
    inst.append(part("Spray", [0, 0.6, -4.6, 0, 0, 0], [
        pe("Snow", Texture="sim:smoke_cel_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.4, 0.7), Speed=NR(4, 10), Drag=2, Acceleration=V3(0, 6, 0), Rotation=NR(0, 360), Size=NS((0, 0.6), (0.4, 2.0, 0.6), (1, 0.6)),
           Color=CS((0, WHITE), (0.45, (0.66, 0.87, 1.0)), (1, (0.25, 0.55, 1.0))), Transparency=NS((0, 0.2), (0.5, 0.45), (1, 1)), LightEmission=0, LightInfluence=0, Brightness=4.5)], size=(1.6, 0.6, 1.6)))
    t(HIT + 0.02, do="path", target="Spray", points=[[0, 0.6, -4.6], [0, 0.6, T[2]]], time=0.11, style="Linear", dir="In", offset=[0] * 6)
    t.stream(HIT + 0.02, "Spray.Snow", 150, 0.12)

    # 4. the crown
    burst(t, inst, "Boom", [T[0], 2.6, T[2]], CROWN, 1.25, needles=30, slivers=26, up=34, mist=10)
    shock(t, inst, "Wave", T, CROWN + 0.01, 30, race=40, rings=2)
    frost(t, inst, "Frost", T, CROWN, 25, 2.85)
    n = 9
    for i in range(n):
        yaw = i * 360 / n + rnd.uniform(-10, 10)
        a, big = math.radians(yaw), i % 2 == 0
        r = 2.5 if big else 3.3
        h = rnd.uniform(6.6, 8.6) if big else rnd.uniform(3.8, 5.2)
        if abs(((yaw + 180) % 360) - 180) > 150:
            h *= 0.6  # the one that would hide the target from behind the creature
        crystal(t, inst, f"Crown{i}", f"cc_spike_{i % 3}", [T[0] - math.sin(a) * r, 0, T[2] - math.cos(a) * r], h, 4.6 if big else 3.6, 24 if big else 38, yaw, CROWN + 0.012 * (i % 3), BREAK + 0.02 * (i % 3), 0.15, shine=big)
    for i, (x, z, h, w, tilt, yaw) in enumerate(((-1.2, -3.4, 11.5, 5.6, 9, 20), (2.2, -2.9, 8.8, 5.0, 17, -38))):
        crystal(t, inst, f"Spear{i}", f"cc_spike_{i * 2}", [T[0] + x, 0, T[2] + z], h, w, tilt, yaw, CROWN + 0.05 + 0.05 * i, BREAK + 0.04 + 0.04 * i, 0.16, shine=True)
    inst.append(part("Shine", [T[0], 4, T[2], 0, 0, 0], [
        pe("Star", Texture="sim:impact_star4_2x2", **STAR, Shape=SPHERE, ShapeStyle=SURFACE, Lifetime=NR(0.25, 0.45), Speed=NR(0.1), Size=NS((0, 0), (0.4, 2.0, 0.8), (1, 0)), Color=CS((0, WHITE), (1, ICE)), LightEmission=0.9, Brightness=4, ZOffset=3)],
        size=(9, 8, 9), shape="Ball"))
    t.stream(CROWN + 0.35, "Shine.Star", 13, 1.0)
    for j, (mid, w, h, late) in enumerate((("cc_crown_0", 4.6, 4.2, 0.03), ("cc_crown_1", 5.4, 3.6, 0.24))):
        crystal(t, inst, f"Rim{j}", mid, [T[0], 0, T[2]], h, w, 0, 0, CROWN + late, BREAK + 0.05 + 0.05 * j, 0.16)
    shock(t, inst, "After", T, CROWN + 0.24, 24, dome=False, race=18, rings=1)
    swirl(t, inst, "Twist", [T[0], 0.4, T[2]], CROWN + 0.02, 0.55, 3.2, 11, 4, 1.5, 1.0, 5.0)
    rocks = debris(t, "Bit", [T[0], 1.5, T[2]], 9, CROWN, scale=(0.6, 1.3), speed=(12, 26), up=(24, 44), tint=WHITE, seed=4, sink_at=1.9, meshes=["cc_chunk_0", "cc_chunk_1", "cc_chunk_2"], tex="cc_ice")
    for q in rocks:
        q["children"][0]["props"].update(EmissiveStrength=1.1, EmissiveTint=C3((0.35, 0.72, 1.0)), AlphaMode=E("AlphaMode.Overlay"))
    inst.extend(rocks)

    # 5. it holds in falling snow, glints, and breaks
    snowfall(t, inst, "Snow", [T[0], 9.5, T[2]], (15, 0.5, 13), CROWN + 0.25, 1.5, 34)
    inst.append(part("Cold", [T[0], 0.7, T[2], 0, 0, 0], [
        pe("Fog", Texture="sim:smoke_wisp_4x4", **FB4, Shape=CYLINDER, Lifetime=NR(0.9, 1.5), Speed=NR(0.5, 2), Rotation=NR(0, 360), RotSpeed=NR(-20, 20), Size=NS((0, 1.5), (1, 5.0, 1)), Color=CS((0, ICE), (1, BLUE)),
           Transparency=NS((0, 1), (0.25, 0.72), (1, 1)), LightEmission=0, LightInfluence=0, Brightness=4)], size=(10, 0.4, 10)))
    t.stream(CROWN + 0.15, "Cold.Fog", 16, 1.5)
    shatter(t, inst, "Break", T, BREAK, 3.6, 5.5, chunks=14, k=1.5, end=2.4, slivers=64)
    shatter(t, inst, "BreakRun", [0, 0, -6.6], BREAK - 0.08, 1.6, 2.6, chunks=4, k=0.8, end=2.35, seed=6, slivers=16)
    shock(t, inst, "Last", T, BREAK, 22, dome=False, race=18, rings=1)
    burst(t, inst, "Crack", [T[0], 3.4, T[2]], BREAK, 0.7, needles=12, slivers=14, up=18, mist=5, twin=False)

    lamp(t, inst, "Lamp", P, HIT, 1.4, 20, 0.5)
    lamp(t, inst, "Lamp2", [T[0], 4, T[2]], CROWN, 2.0, 32, 1.3)
    t.flash(HIT, frames=1, value=0.12)
    t.flash(CROWN, frames=2, value=0.18)
    t(HIT, do="shake", amp=0.35, time=0.15, freq=28)
    t(CROWN, do="shake", amp=0.7, time=0.4, freq=26)
    t(BREAK, do="shake", amp=0.2, time=0.2, freq=24)
    return effect("BigClap", "Big Clap", 3.1, inst, t, [15.0, 7.6, 3.6], [0, 4.0, -6.4], 58)


# ---------------------------------------------------------------- pieces for the other eleven
def ride(t, name, stage, clip, spot, f0, f1, lift=(0, 0, 0), step=2, start=0.0):
    """The part sits on a real spot of the creature, frame by frame, already on the new clock. f0, f1: 60 FPS frames."""
    pts = SPOTS(stage, clip)["new"][spot]
    at = lambda f: [round(a + b, 3) for a, b in zip(pts[min(f, len(pts) - 1)], lift)] + [0, 0, 0]
    t(start + f0 / 60, do="set", target=name, prop="CFrame", value=at(f0), real=True)
    for f in range(f0, f1, step):
        t(start + f / 60, do="tween", target=name, prop="CFrame", to=at(min(f + step, f1)), time=step / 60, style="Linear", dir="In", real=True)


def flake(t, inst, n, pos, at, width, end, spin=30, grow=0.35, layers=2):
    """A snowflake of light burned into the floor: white over blue, on a soft glow."""
    x, y, z = pos
    for i in range(layers + 1):
        tex, k, col, em, tr = (("cc_sign", 1.0, CYAN, 2.0, 0.05), ("cc_sign", 0.6, WHITE, 2.4, 0.1))[i] if i < layers else ("glow_falloff", 1.2, BLUE, 1.6, 0.25)
        m, d = f"{n}{i}", width * k
        inst.append(mesh(m, "plane", [x, y + 0.3 + 0.03 * i, z, 0, i * 30, 0], [d * 0.08, 0.05, d * 0.08], [sa(tex, col, em, col)]))
        show(t, at + 0.05 * i, m, tr)
        t(at + 0.05 * i, do="tween", target=m, prop="Size", to=[d, 0.05, d], time=grow, style="Back", dir="Out")
        if spin and i < layers:
            t(at, do="spin", target=m, axis="Y", rate=spin * (1 if i % 2 == 0 else -1), time=end - at)
        out = min(0.5, (end - at) / 3)
        fade(t, end - out, m, out)


def puff(t, inst, n, pos, at, k=1.0, count=10, up=0.4, stay=1.0):
    """Cartoon snow: fat white puffs that jump out and shrink away, with small snowballs."""
    inst.append(part(n, list(pos) + [0, 0, 0], [
        pe("Puff", Texture="sim:smoke_cel_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.45 * stay, 0.8 * stay), Speed=NR(7 * k, 17 * k), Drag=4, Acceleration=V3(0, 9 * up, 0), Rotation=NR(0, 360), RotSpeed=NR(-70, 70),
           Size=NS((0, 0.8 * k), (0.25, 3.0 * k, 0.9 * k), (0.6, 2.4 * k, 0.6 * k), (1, 0)), Color=CS((0, WHITE), (0.5, (0.74, 0.9, 1.0)), (1, (0.3, 0.6, 1.0))), Transparency=NS((0, 0), (0.7, 0.05), (1, 0.4)),
           LightEmission=0, LightInfluence=0, Brightness=4.5),
        pe("Ball", Texture="sim:glow_falloff", Shape=SPHERE, Lifetime=NR(0.5, 0.9), Speed=NR(12 * k, 30 * k), Drag=1.5, Acceleration=V3(0, -45, 0), Size=NS((0, 0.75 * k, 0.3 * k), (0.8, 0.6 * k, 0.2 * k), (1, 0)),
           Color=CS((0, WHITE), (1, ICE)), LightEmission=0, LightInfluence=0, Brightness=7, ZOffset=1)], size=(1.2 * k,) * 3, shape="Ball"))
    t.emit(at, f"{n}.Puff", count)
    t.emit(at, f"{n}.Ball", count)


def flakes(t, inst, n, pos, at, k=1.0, count=12):
    """Snowflakes thrown out that then hang and turn."""
    inst.append(part(n, list(pos) + [0, 0, 0], [
        pe("Flake", Texture="sim:cc_flake", Shape=SPHERE, Lifetime=NR(0.9, 1.6), Speed=NR(10 * k, 24 * k), Drag=4.5, Acceleration=V3(0, -4, 0), Rotation=NR(0, 360), RotSpeed=NR(-160, 160),
           Size=NS((0, 0.2), (0.12, 2.0 * k, 0.8 * k), (0.75, 1.5 * k, 0.6 * k), (1, 0)), Color=CS((0, WHITE), (0.4, ICE), (1, CYAN)), LightEmission=0.4, LightInfluence=0, Brightness=6, ZOffset=2)], size=(1.2 * k,) * 3, shape="Ball"))
    t.emit(at, f"{n}.Flake", count)


def comic(t, inst, n, pos, at, k=1.0, hold=0.26):
    """A held cartoon star, white on blue on navy, that pops and is gone."""
    inst.append(part(n, list(pos) + [0, 0, 0], [att("A", [
        pe(f"S{i}", Texture="sim:impact_star4_2x2", FlipbookLayout=STAR["FlipbookLayout"], FlipbookFramerate=NR(0), Lifetime=NR(hold + 0.04 * i), Speed=NR(0), Rotation=NR(18 * i + 8), RotSpeed=NR(60),
           Size=NS((0, w * 0.3 * k), (0.18, w * 1.15 * k), (0.35, w * k), (0.8, w * 0.95 * k), (1, 0)), Color=CS((0, c), (1, c)), LightEmission=0, LightInfluence=0, Brightness=b, ZOffset=5 - i)
        for i, (w, c, b) in enumerate(((5.0, WHITE, 9), (7.4, CYAN, 7), (9.0, DEEP, 4)))])]))
    for i in range(3):
        t.emit(at, f"{n}.A.S{i}", 1)


def ice_part(inst, n, mid, cf, size, clear=1, tint=(0.86, 0.93, 1.0), em=0.8):
    skin = sa("cc_ice", tint, em, (0.35, 0.72, 1.0))
    skin["props"]["AlphaMode"] = E("AlphaMode.Overlay")
    inst.append(mesh(n, mid, cf, size, [skin], transparency=clear))


def wall(t, inst, n, centre, radius, at, end, count=8, h=6.0, w=5.0, lean=20, skip=()):
    """Glacier walls: jagged slabs punched up in a ring, one after another round it."""
    for i in range(count):
        if i in skip:
            continue
        yaw = i * 360 / count + 11
        a = math.radians(yaw)
        mid = f"cc_wall_{i % 2}"
        k = h * (0.8 + 0.35 * ((i * 7) % 5) / 4)
        size = [BOX[mid]["size"][0] * w / 2.2, BOX[mid]["size"][1] * k, BOX[mid]["size"][2] * w / 2.2]
        foot = [centre[0] - math.sin(a) * radius, centre[1], centre[2] - math.cos(a) * radius]
        when = at + 0.02 * (i % 4)
        ice_part(inst, f"{n}{i}", mid, [round(foot[0], 3), -k * 0.6, round(foot[2], 3), 0, yaw, 0], size)
        show(t, when, f"{n}{i}", 0)
        rot = euler_yaw(yaw, lean)
        t(when, do="tween", target=f"{n}{i}", prop="CFrame", to=[round(foot[0], 3), round(k * 0.36, 3), round(foot[2], 3)] + rot, time=0.16, style="Back", dir="Out")
        show(t, end + 0.03 * (i % 3), f"{n}{i}", 1)


def euler_yaw(yaw, lean):
    """XYZ angles: face the slab outward (toward yaw), then lean its top outward."""
    import numpy as np
    a, r = math.radians(yaw), math.radians(-lean)
    Y = np.array([[math.cos(a), 0, math.sin(a)], [0, 1, 0], [-math.sin(a), 0, math.cos(a)]])
    X = np.array([[1, 0, 0], [0, math.cos(r), -math.sin(r)], [0, math.sin(r), math.cos(r)]])
    M = Y @ X
    y = math.asin(max(-1, min(1, M[0][2])))
    return [round(math.degrees(v), 3) for v in (math.atan2(-M[1][2], M[2][2]), y, math.atan2(-M[0][1], M[0][0]))]


def crown(t, inst, n, T, at, end, count=9, tall=7.5, r=2.6, seed=3, low=0.55, lean=24):
    """Crystals bursting up in a ring, tall and short by turns."""
    rnd = random.Random(seed)
    for i in range(count):
        yaw = i * 360 / count + rnd.uniform(-10, 10)
        a, big = math.radians(yaw), i % 2 == 0
        q = r if big else r * 1.3
        h = tall * (rnd.uniform(0.82, 1.08) if big else low * rnd.uniform(0.85, 1.15))
        crystal(t, inst, f"{n}{i}", f"cc_spike_{i % 3}", [T[0] - math.sin(a) * q, T[1], T[2] - math.cos(a) * q], h, h * 0.55, lean if big else lean + 14, yaw, at + 0.014 * (i % 3), end + 0.025 * (i % 3), 0.15, shine=big)


def mist(t, inst, n, pos, size, at, time, rate=14, k=1.0):
    inst.append(part(n, [pos[0], 1.9 * k, pos[2], 0, 0, 0], [
        pe("Fog", Texture="sim:smoke_wisp_4x4", **FB4, Shape=CYLINDER, Lifetime=NR(1.0, 1.7), Speed=NR(0.4, 1.6), Rotation=NR(0, 360), RotSpeed=NR(-20, 20), Size=NS((0, 1.4 * k), (1, 3.8 * k, 0.8)),
           Color=CS((0, ICE), (1, BLUE)), Transparency=NS((0, 1), (0.25, 0.7), (1, 1)), LightEmission=0, LightInfluence=0, Brightness=4)], size=size))
    t.stream(at, f"{n}.Fog", rate, time)


def glints(t, inst, n, pos, size, at, time, rate=9, k=1.0):
    inst.append(part(n, list(pos) + [0, 0, 0], [
        pe("Star", Texture="sim:impact_star4_2x2", **STAR, Shape=SPHERE, ShapeStyle=SURFACE, Lifetime=NR(0.3, 0.5), Speed=NR(0.1), Size=NS((0, 0), (0.4, 1.7 * k, 0.6 * k), (1, 0)), Color=CS((0, WHITE), (1, ICE)), LightEmission=0.9, Brightness=4, ZOffset=3)],
        size=size, shape="Ball"))
    t.stream(at, f"{n}.Star", rate, time)


# ---------------------------------------------------------------- battle moves
def bonk():
    """Cartoon: a fat puff of snow and one big white star; then the sore claw throbs."""
    t, inst, HIT, P = TL(), [grade()], 6 / 30, [-1.45, 3.0, -4.6]
    gather(t, inst, "Pull", SPOTS("Apex", "Ability_Free")["drawn"]["RightHand"][4], 2.4, 0.02, 0.12, 60)
    trail = part("Fist", [1.1, 1.24, 1.97, 0, 0, 0], trail_kids("Fist", 1.7, ICE, 0.2, le=0.2, bright=5, col1=BLUE), size=(0.2, 0.2, 0.2))
    inst.append(trail)
    ride(t, "Fist", "Apex", "Ability_Free", "RightHand", 22, 44, (0, 0.3, -0.6))
    t(28 / 60, do="set", target="Fist.Trail", prop="Enabled", value=True, real=True)
    t(44 / 60, do="set", target="Fist.Trail", prop="Enabled", value=False, real=True)
    comic(t, inst, "Star", [P[0], P[1] + 0.2, P[2] + 0.2], HIT, 1.25)
    puff(t, inst, "Snow", P, HIT, 1.35, 13)
    puff(t, inst, "Snow2", [P[0], 0.9, P[2] - 0.4], HIT + 0.06, 1.0, 9)
    burst(t, inst, "Hit", P, HIT, 0.6, needles=14, slivers=9, up=8, mist=0, twin=False)
    flakes(t, inst, "Flakes", P, HIT + 0.02, 0.8, 8)
    halo(t, inst, "Halo", [P[0], P[1], P[2] - 0.2], HIT + 0.02, (7, 10), (ICE, CYAN))
    shock(t, inst, "Floor", [P[0], 0, P[2] - 0.6], HIT + 0.03, 14, dome=False, race=14, rings=2)
    for i in range(5):  # little ice teeth pop round the target's feet
        yaw = i * 72 + 20
        a = math.radians(yaw)
        crystal(t, inst, f"Tooth{i}", f"cc_spike_{i % 4}", [P[0] - math.sin(a) * 1.7, 0, P[2] - 0.8 - math.cos(a) * 1.7], 1.5 + 0.35 * (i % 3), 1.7, 26, yaw, HIT + 0.05 + 0.02 * i, 0.95 + 0.03 * i, 0.12)
    shatter(t, inst, "Chip", [P[0], 0, P[2] - 0.8], 0.97, 1.8, 1.4, chunks=4, k=0.55, end=1.35, slivers=12)
    # ow
    ow = SPOTS("Apex", "Ability_Free")["new"]["RightHand"]
    inst.append(part("Ow", ow[62] + [0, 0, 0], [att("A", [
        pe("Throb", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.24), Speed=NR(0), LockedToPart=True, Size=NS((0, 0.4), (0.3, 2.8), (1, 0)), Rotation=NR(0, 90), Color=CS((0, WHITE), (1, CYAN)), LightEmission=0, LightInfluence=0, Brightness=7, ZOffset=4)]),
        pe("Shake", Texture="sim:cc_flake", Shape=SPHERE, Lifetime=NR(0.4, 0.7), Speed=NR(4, 9), Acceleration=V3(0, -14, 0), Rotation=NR(0, 360), RotSpeed=NR(-200, 200), Size=NS((0, 0.8, 0.2), (1, 0)), Color=CS((0, WHITE), (1, ICE)), LightEmission=0.4, Brightness=6, ZOffset=2)], size=(0.9, 0.9, 0.9), shape="Ball"))
    ride(t, "Ow", "Apex", "Ability_Free", "RightHand", 56, 90, (0, 0.4, 0))
    for i in range(3):
        t(1.02 + 0.17 * i, do="emit", target="Ow.A.Throb", count=1, real=True)
        t(1.02 + 0.17 * i, do="emit", target="Ow.Shake", count=4, real=True)
    lamp(t, inst, "Lamp", P, HIT, 1.4, 18, 0.6)
    t.flash(HIT, frames=1, value=0.12)
    t(HIT, do="shake", amp=0.3, time=0.2, freq=28)
    return effect("Bonk", "Bonk", 1.7, inst, t, [12.5, 6.4, 3.4], [-0.6, 2.9, -3.0])


def icicle_toss():
    """The cold is squeezed into a spear, it flies like a comet, sticks, cracks, and bursts into a tree of ice."""
    t, inst = TL(), [grade()]
    GO, LAND, CRACK, BOOM = 9 / 30, 0.60, 0.76, 0.92
    C, T = [0, 2.25, -3.3], [0, 0, -18.5]
    H = [0, 2.6, T[2] + 0.4]
    gather(t, inst, "Pull", C, 4.6, 0.0, GO - 0.03, 190)
    swirl(t, inst, "Suck", [C[0], 0.5, C[2]], 0.04, GO - 0.06, 4.2, 1.7, 3, 0.7, 0.8, 0.4, way="In")
    frost(t, inst, "Stand", [0, 0, -0.6], 0.03, 11, 1.2, layers=2, time=0.15)
    inst.append(part("Seed", C + [0, 0, 0], [att("A", [
        pe("Core", Texture="sim:glow_soft", Lifetime=NR(0.12), Speed=NR(0), Size=NS((0, 2.6), (1, 3.6)), Color=CS((0, ICE), (1, BLUE)), LightEmission=1, Brightness=1.7),
        pe("Flake", Texture="sim:cc_flake", Lifetime=NR(0.12), Speed=NR(0), Rotation=NR(0, 60), Size=NS((0, 4.4), (1, 2.6)), Color=CS((0, CYAN), (1, WHITE)), Transparency=NS((0, 0.5), (1, 0.1)), LightEmission=0.5, Brightness=5, ZOffset=1)])]))
    t.stream(0.05, "Seed.A.Core", 26, 0.1)
    t.stream(0.05, "Seed.A.Flake", 16, 0.1)
    # the spear: grows out of the light, shakes, goes
    L, W = 7.6, 7.4
    sz = [BOX["cc_spear"]["size"][0] * W, L, BOX["cc_spear"]["size"][2] * W]
    kids = trail_kids("Spear", 2.6, ICE, 0.34, le=0.3, bright=5, col1=BLUE) + [
        pe("Tail", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, ZOffset=-3, Lifetime=NR(0.35, 0.7), Speed=NR(1, 5), Rotation=NR(0, 360), Size=NS((0, 1.6, 0.4), (0.4, 1.5, 0.4), (1, 0.2)), Color=CS((0, WHITE), (0.2, ICE), (1, BLUE)), Transparency=NS((0, 0.15), (0.6, 0.45), (1, 1)), LightEmission=0, LightInfluence=0, Brightness=6),
        pe("Shed", Texture="sim:cc_splinter_2x2", **STAR, **ALONG, Shape=SPHERE, Lifetime=NR(0.4, 0.8), Speed=NR(4, 14), Acceleration=V3(0, -14, 0), Size=NS((0, 1.0, 0.4), (1, 0)), Color=CS((0, WHITE), (1, CYAN)), LightEmission=0, LightInfluence=0, Brightness=6)]
    ice_part(inst, "Spear", "cc_spear", C + [-90, 0, 0], [v * 0.05 for v in sz], em=1.5)
    inst[-1]["children"] += kids
    show(t, 0.08, "Spear", 0)
    t(0.08, do="tween", target="Spear", prop="Size", to=[v * 0.55 for v in sz], time=0.12, style="Back", dir="Out")
    t(0.21, do="tween", target="Spear", prop="Size", to=sz, time=0.07, style="Back", dir="Out")
    burst(t, inst, "Form", C, 0.21, 0.22, needles=10, slivers=6, up=0, mist=0, twin=False)
    t(GO, do="set", target="Spear.Trail", prop="Enabled", value=True)
    t.stream(GO + 0.05, "Spear.Tail", 60, LAND - GO - 0.05)
    t.stream(GO, "Spear.Shed", 80, LAND - GO)
    t(GO, do="tween", target="Spear", prop="CFrame", to=[H[0], H[1], H[2] + 1.6, -90, 0, 0], time=LAND - GO, style="Quad", dir="In")
    t(LAND, do="set", target="Spear.Trail", prop="Enabled", value=False)
    burst(t, inst, "Fire", [0, 2.5, -2.6], GO, 0.6, needles=16, slivers=12, up=8, mist=7)
    halo(t, inst, "Muzzle", [0, 2.7, -4.6], GO, (8, 12), (ICE, CYAN))
    shock(t, inst, "Kick", [0, 0, -3.0], GO, 17, dome=False, race=16, rings=2)
    for i in range(6):  # its wake freezes the floor
        frost(t, inst, f"Wake{i}", [0, 0.012 * i, -5.6 - 2.1 * i], GO + 0.05 + 0.045 * i, 4.4, 1.5, layers=1, time=0.1)
        for s in (-1, 1):
            crystal(t, inst, f"Rail{i}{'L' if s < 0 else 'R'}", f"cc_spike_{(i + (s > 0)) % 4}", [s * (1.0 + 0.1 * i), 0, -5.6 - 2.1 * i], 1.0 + 0.16 * i, 1.4, 30, -s * 70, GO + 0.06 + 0.045 * i, 1.2 + 0.04 * i, 0.1)
    # sticks
    burst(t, inst, "Stick", H, LAND, 0.7, needles=16, slivers=12, up=8, mist=5)
    halo(t, inst, "StickRing", [H[0], H[1], H[2] + 0.4], LAND, (8, 12), (WHITE, CYAN))
    frost(t, inst, "Frost", T, LAND, 13, BOOM + 1.5, layers=2)
    t(LAND + 0.02, do="tween", target="Spear", prop="CFrame", to=[H[0], H[1], H[2] + 1.3, -84, 0, 5], time=0.05, style="Quad", dir="Out")
    t(LAND + 0.07, do="tween", target="Spear", prop="CFrame", to=[H[0], H[1], H[2] + 1.4, -92, 0, -4], time=0.06, style="Quad", dir="Out")
    # cracks: light leaks out
    glints(t, inst, "Leak", [H[0], H[1], H[2] + 1.0], (3, 3, 6), CRACK - 0.08, BOOM - CRACK, 60)
    t(CRACK, do="tween", target="Spear.Look", prop="EmissiveStrength", to=2.4, time=BOOM - CRACK, style="Quad", dir="In")
    for i in range(3):
        t(CRACK + 0.05 * i, do="shake", amp=0.12 + 0.06 * i, time=0.06, freq=30)
    # bursts
    show(t, BOOM, "Spear", 1)
    burst(t, inst, "Boom", H, BOOM, 1.15, needles=28, slivers=28, up=30, mist=9)
    shock(t, inst, "Wave", T, BOOM + 0.01, 26, race=34, rings=2)
    crown(t, inst, "Tree", T, BOOM + 0.03, BOOM + 0.95, 9, 6.8, 2.3)
    snowfall(t, inst, "Snow", [T[0], 8.5, T[2]], (12, 0.5, 11), BOOM + 0.2, 0.9, 30)
    shatter(t, inst, "Break", T, BOOM + 0.95, 3.0, 4.6, chunks=11, k=1.2, end=BOOM + 1.45, slivers=46)
    lamp(t, inst, "Lamp", [0, 3, -4], GO, 1.4, 20, 0.5)
    lamp(t, inst, "Lamp2", [T[0], 4, T[2]], BOOM, 1.9, 30, 1.2)
    t.flash(GO, frames=1, value=0.1)
    t.flash(BOOM, frames=2, value=0.16)
    t(GO, do="shake", amp=0.25, time=0.15, freq=28)
    t(LAND, do="shake", amp=0.3, time=0.15, freq=28)
    t(BOOM, do="shake", amp=0.55, time=0.35, freq=26)
    return effect("IcicleToss", "Icicle Toss", 2.8, inst, t, [21, 9, 2.0], [0, 3.0, -8.2], 60)


def deep_freeze():
    """The slam opens a crack of blue light to the target; a block of ice shuts round it, holds, trembles, and gives way."""
    t, inst, rnd = TL(), [grade()], random.Random(4)
    HIT = 10 / 30
    F, T = [0, 0, -1.9], [0, 0, -11.5]
    SHUT, BREAK = HIT + 0.22, HIT + 1.75
    for i, s in enumerate(("Left", "Right")):
        inst.append(part(s + "Cold", [0, 5, 0, 0, 0, 0], trail_kids(s + "Cold", 1.7, ICE, 0.26, le=0.2, bright=5, col1=BLUE) + [
            pe("Breath", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.3, 0.55), Speed=NR(0.5, 2), Rotation=NR(0, 360), Size=NS((0, 1.0), (1, 2.6, 0.5)), Color=CS((0, ICE), (1, BLUE)), Transparency=NS((0, 0.4), (1, 1)), LightEmission=0.1, LightInfluence=0, Brightness=5),
            pe("Glint", Texture="sim:impact_star4_2x2", **STAR, Shape=SPHERE, Lifetime=NR(0.12, 0.2), Speed=NR(0.1), Size=NS((0, 0.4), (0.5, 1.5, 0.5), (1, 0)), Color=CS((0, WHITE), (1, ICE)), LightEmission=1, Brightness=4, ZOffset=2)], size=(1.2, 1.2, 1.2), shape="Ball"))
        ride(t, s + "Cold", "Apex", "Ability_AoE", s + "Hand", 4, 48)
        t(0.1, do="set", target=f"{s}Cold.Trail", prop="Enabled", value=True, real=True)
        t(0.82, do="set", target=f"{s}Cold.Trail", prop="Enabled", value=False, real=True)
        t.stream(0.05, s + "Cold.Breath", 40, HIT - 0.05)
        t.stream(0.05, s + "Cold.Glint", 26, HIT - 0.05)
    swirl(t, inst, "Rise", [0, 0.3, 0], 0.03, HIT - 0.06, 3.6, 7.5, 4, 1.0, 0.9, 1.6)
    # the slam
    burst(t, inst, "Slam", [F[0], 0.9, F[2]], HIT, 0.95, needles=22, slivers=18, up=26, mist=7)
    shock(t, inst, "Floor", F, HIT, 25, race=30, rings=2)
    frost(t, inst, "Stand", F, HIT, 15, BREAK + 0.7, layers=2)
    crown(t, inst, "Ring", F, HIT + 0.03, HIT + 0.95, 8, 2.6, 4.4, seed=8, lean=34)
    # the crack
    n = 9
    for i in range(n):
        u = i / (n - 1)
        z, at = F[2] - 1.6 + (T[2] - F[2] + 2.6) * u, HIT + 0.03 + 0.16 * u
        x = 0.7 * math.sin(i * 2.2) * (1 - u)
        m = f"Crack{i}"
        inst.append(mesh(m, "plane", [x, 0.33 + 0.01 * i, z, 0, rnd.uniform(-22, 22) + 180 * (i % 2), 0], [0.4, 0.05, 0.4], [sa("crack_glow", CYAN, 3.0, CYAN)]))
        show(t, at, m, 0)
        t(at, do="tween", target=m, prop="Size", to=[3.0 + 1.6 * u, 0.05, 3.8 + 1.2 * u], time=0.1, style="Quart", dir="Out")
        fade(t, BREAK + 0.05 * i - 0.3, m, 0.5)
        if i:
            for s in (-1, 1):
                crystal(t, inst, f"Edge{i}{'L' if s < 0 else 'R'}", f"cc_spike_{(i + (s > 0)) % 4}", [x + s * (0.7 + 0.35 * u), 0, z + rnd.uniform(-0.3, 0.3)], 1.0 + 1.2 * u, 1.5 + 0.5 * u, 34, -s * 78, at + 0.03, BREAK - 0.25 + 0.03 * i, 0.1)
    inst.append(part("Bolt", [0, 0.6, F[2], 0, 0, 0], [
        pe("Snow", Texture="sim:smoke_cel_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.35, 0.6), Speed=NR(4, 10), Drag=2, Acceleration=V3(0, 6, 0), Rotation=NR(0, 360), Size=NS((0, 0.6), (0.35, 2.0, 0.6), (1, 0)), Color=CS((0, WHITE), (1, (0.3, 0.6, 1.0))), Transparency=NS((0, 0), (1, 0.4)), LightEmission=0, LightInfluence=0, Brightness=4.5),
        pe("Spit", Texture="sim:spark_needle", **ALONG, **UP, SpreadAngle=V2(50, 50), Lifetime=NR(0.2, 0.4), Speed=NR(14, 32), Acceleration=V3(0, -30, 0), Size=NS((0, 1.8, 0.6), (1, 0)), Squash=NS((0, 1.4), (1, 1.4)), Color=CS((0, WHITE), (1, CYAN)), LightEmission=0.8, Brightness=5)], size=(1.2, 0.4, 1.2)))
    t(HIT + 0.02, do="path", target="Bolt", points=[[0, 0.6, F[2] - 1], [0, 0.6, T[2]]], time=0.18, style="Linear", dir="In", offset=[0] * 6)
    t.stream(HIT + 0.02, "Bolt.Snow", 130, 0.18)
    t.stream(HIT + 0.02, "Bolt.Spit", 150, 0.18)
    # shut
    K, W = 7.4, 5.4
    sz, off = [BOX["cc_block"]["size"][0] * W, BOX["cc_block"]["size"][1] * K, BOX["cc_block"]["size"][2] * W], BOX["cc_block"]["centre"][1] * K
    home = [T[0], off, T[2], 0, 24, 0]
    ice_part(inst, "Block", "cc_block", [T[0], -off, T[2], 0, 24, 0], sz, em=0.3)
    show(t, SHUT, "Block", 0.36)
    t(SHUT, do="tween", target="Block", prop="CFrame", to=home, time=0.12, style="Back", dir="Out")
    burst(t, inst, "Shut", [T[0], 3, T[2]], SHUT + 0.04, 1.1, needles=26, slivers=22, up=26, mist=8)
    shock(t, inst, "Wave", T, SHUT + 0.04, 27, race=34, rings=2)
    flake(t, inst, "Sign", T, SHUT + 0.06, 17, BREAK + 0.75, spin=40)
    crown(t, inst, "Jaw", T, SHUT + 0.07, BREAK, 9, 4.6, 3.1, seed=12, lean=30)
    swirl(t, inst, "Twist", [T[0], 0.4, T[2]], SHUT + 0.05, 0.6, 3.8, 8.5, 4, 1.4, 1.0, 3.2)
    snowfall(t, inst, "Snow", [T[0], 9.5, T[2]], (13, 0.5, 13), SHUT + 0.2, BREAK - SHUT, 32)
    mist(t, inst, "Fog", [T[0], 0.7, T[2]], (10, 0.4, 10), SHUT + 0.1, BREAK - SHUT - 0.1, 16)
    glints(t, inst, "Shine", [T[0], 4, T[2]], (6, 7, 6), SHUT + 0.2, BREAK - SHUT - 0.3, 13, 1.2)
    # it struggles inside: three shivers, each stronger, light running up in the cracks
    for i, at in enumerate((BREAK - 0.78, BREAK - 0.48, BREAK - 0.22)):
        for j, d in enumerate((1, -1, 0.6, 0)):
            t(at + 0.03 * j, do="tween", target="Block", prop="CFrame", to=[T[0] + 0.05 * (i + 1) * d, off, T[2], 1.4 * d * (i + 1), 24, 1.8 * d * (i + 1)], time=0.03, style="Linear", dir="Out")
        t.emit(at, "Crumb.Bit", 6 + 4 * i)
        t(at, do="shake", amp=0.08 + 0.05 * i, time=0.08, freq=30)
        t(at, do="tween", target="Block.Look", prop="EmissiveStrength", to=0.6 + 0.5 * i, time=0.06, style="Quad", dir="Out")
    inst.append(part("Crumb", [T[0], 4, T[2], 0, 0, 0], [pe("Bit", Texture="sim:cc_splinter_2x2", **STAR, **ALONG, Shape=CYLINDER, ShapeStyle=SURFACE, Lifetime=NR(0.4, 0.7), Speed=NR(4, 12), Acceleration=V3(0, -40, 0), Size=NS((0, 1.0, 0.3), (1, 0)), Color=CS((0, WHITE), (1, CYAN)), LightEmission=0, LightInfluence=0, Brightness=6, ZOffset=2)], size=(4, 5, 4)))
    show(t, BREAK, "Block", 1)
    burst(t, inst, "Free", [T[0], 3.4, T[2]], BREAK, 1.0, needles=20, slivers=24, up=24, mist=6)
    shatter(t, inst, "Break", T, BREAK, 3.0, 6, chunks=14, k=1.5, end=BREAK + 0.6, slivers=60)
    shock(t, inst, "Last", T, BREAK, 21, dome=False, race=16, rings=1)
    lamp(t, inst, "Lamp", [0, 3, F[2]], HIT, 1.6, 26, 0.7)
    lamp(t, inst, "Lamp2", [T[0], 4, T[2]], SHUT + 0.04, 2.0, 30, 1.6)
    t.flash(HIT, frames=1, value=0.12)
    t.flash(SHUT + 0.04, frames=2, value=0.18)
    t(HIT, do="shake", amp=0.5, time=0.25, freq=26)
    t(SHUT + 0.04, do="shake", amp=0.6, time=0.35, freq=26)
    t(BREAK, do="shake", amp=0.3, time=0.25, freq=24)
    return effect("DeepFreeze", "Deep Freeze", 3.0, inst, t, [18.5, 9.5, 5.5], [0, 3.4, -6.4], 58)


def ultimate():
    """Gone into the sky; a point of light; it comes down as a comet and a glacier stands up round the crater."""
    t, inst = TL(), [grade()]
    UPAT, SKY, HIT = 7 / 30, 12 / 30, 21 / 30
    F, END = [0, 0, -0.8], HIT + 1.95
    gather(t, inst, "Pull", [0, 1.6, 0], 5.5, 0.0, UPAT - 0.03, 150)
    frost(t, inst, "Stand", [0, 0, 0], 0.03, 13, HIT, layers=2, time=0.2)
    swirl(t, inst, "Coil", [0, 0.4, 0], 0.05, UPAT - 0.03, 5.0, 1.2, 4, 0.8, 0.9, 1.6, way="In")
    # up
    burst(t, inst, "Jump", [0, 0.8, 0], UPAT, 0.8, needles=16, slivers=12, up=22, mist=7)
    shock(t, inst, "JumpRing", [0, 0, 0], UPAT, 22, dome=False, race=24, rings=2)
    inst.append(part("Body", [0, 2, 0, 0, 0, 0], trail_kids("Body", 4.2, ICE, 0.42, le=0.3, bright=5, col1=BLUE) + [
        pe("Wake", Texture="sim:smoke_cel_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.4, 0.8), Speed=NR(1, 5), Rotation=NR(0, 360), Size=NS((0, 1.2), (0.3, 3.4, 1.0), (1, 0)), Color=CS((0, WHITE), (0.5, (0.74, 0.9, 1.0)), (1, (0.3, 0.6, 1.0))), Transparency=NS((0, 0), (0.7, 0.1), (1, 0.4)), LightEmission=0, LightInfluence=0, Brightness=4.5),
        pe("Flame", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.35, 0.8), Speed=NR(1, 5), Rotation=NR(0, 360), Size=NS((0, 4.2, 0.8), (0.4, 3.2, 0.8), (1, 0.4)), Color=CS((0, WHITE), (0.15, ICE), (0.5, CYAN), (1, BLUE)),
           Transparency=NS((0, 0.15), (0.6, 0.45), (1, 1)), LightEmission=0, LightInfluence=0, Brightness=6, ZOffset=-2),
        pe("Shed", Texture="sim:cc_splinter_2x2", **STAR, **ALONG, Shape=SPHERE, Lifetime=NR(0.5, 0.9), Speed=NR(6, 18), Size=NS((0, 1.6, 0.6), (1, 0)), Color=CS((0, WHITE), (1, CYAN)), LightEmission=0, LightInfluence=0, Brightness=6, ZOffset=2)], size=(2.6, 2.6, 2.6), shape="Ball"))
    ride(t, "Body", "Apex", "Ability_Ultimate", "Chest", 44, 144, (0, 1.6, 0))
    for i in range(4):  # ribbons of cold wound round the dive
        comet(t, inst, f"Dive{i}", [[p[0], p[1], p[2] - 0.8] for p in spiral([0, 18, 0], 3.4, 1.25, i * 90, -17.0, 1.6, 20)], 17.2 / 30, 3.6 / 30, 1.1, (WHITE, CYAN)[i % 2], BLUE, life=0.3, head=False)
    a, b, c, d = 0.78, 1.25, 2.02, 2.4
    for on, off in ((a, b), (c, d)):
        t(on, do="set", target="Body.Trail", prop="Enabled", value=True, real=True)
        t(off, do="set", target="Body.Trail", prop="Enabled", value=False, real=True)
        t(on, do="set", target="Body.Wake", prop="Rate", value=70 if on == a else 45, real=True)
        t(on, do="enable", target="Body.Wake", duration=off - on, real=True)
    t(c, do="set", target="Body.Flame", prop="Rate", value=62, real=True)
    t(c, do="enable", target="Body.Flame", duration=d - c, real=True)
    t(c, do="set", target="Body.Shed", prop="Rate", value=70, real=True)
    t(c, do="enable", target="Body.Shed", duration=d - c, real=True)
    # the point of light
    top = [0, 18.6, -0.6]
    inst.append(part("Sky", top + [0, 0, 0], [att("A", [
        pe("Point", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.42), Speed=NR(0), RotSpeed=NR(70), Size=NS((0, 0.5), (0.35, 5.0), (0.55, 3.0), (0.85, 11), (1, 6)), Color=CS((0, WHITE), (1, ICE)), LightEmission=1, Brightness=4, ZOffset=4),
        pe("Flake", Texture="sim:cc_flake", Lifetime=NR(0.4), Speed=NR(0), RotSpeed=NR(130), Size=NS((0, 1), (0.6, 9), (1, 14)), Color=CS((0, CYAN), (1, WHITE)), Transparency=NS((0, 1), (0.4, 0.15), (1, 1)), LightEmission=0.4, Brightness=6, ZOffset=2),
        pe("Glow", Texture="sim:glow_soft", Lifetime=NR(0.42), Speed=NR(0), Size=NS((0, 3), (1, 13)), Color=CS((0, ICE), (1, BLUE)), Transparency=NS((0, 0.6), (0.7, 0.2), (1, 1)), LightEmission=1, Brightness=1.5)])]))
    for k in ("Point", "Flake", "Glow"):
        t.emit(SKY, f"Sky.A.{k}", 1)
    gather(t, inst, "SkyPull", top, 7, SKY, 0.16, 110)
    # its mark on the floor grows while it falls
    flake(t, inst, "Aim", F, SKY + 0.04, 13, HIT + 0.05, spin=90, grow=0.24)
    # impact
    burst(t, inst, "Boom", [0, 2.2, F[2]], HIT, 1.7, needles=36, slivers=34, up=46, mist=12)
    burst(t, inst, "Boom2", [0, 3.4, F[2]], HIT + 0.14, 1.15, needles=22, slivers=22, up=30, mist=8)
    shock(t, inst, "Wave", F, HIT, 46, race=52, rings=2)
    shock(t, inst, "Wave2", F, HIT + 0.16, 34, dome=False, race=30, rings=2)
    frost(t, inst, "Frost", F, HIT, 36, END + 0.8)
    flake(t, inst, "Sign", F, HIT + 0.08, 30, END + 0.75, spin=26, grow=0.3)
    inst.append(fxprops.crater(t, "Crater", [0, 0, F[2]], 5.2, HIT, tint=(0.55, 0.78, 1.0), sink_at=END + 0.1))
    wall(t, inst, "Glacier", F, 10.5, HIT + 0.1, END, 9, 8.2, 7.4, 16, skip=(4, 5))
    crown(t, inst, "Inner", F, HIT + 0.05, END - 0.05, 10, 4.2, 6.2, seed=5, lean=36)
    swirl(t, inst, "Twist", [0, 0.5, F[2]], HIT + 0.04, 0.75, 6.0, 15, 4, 1.6, 1.5, 9.0)
    rocks = debris(t, "Bit", [0, 1.5, F[2]], 12, HIT, scale=(0.8, 1.9), speed=(16, 34), up=(30, 58), tint=WHITE, seed=9, sink_at=HIT + 1.6, meshes=["cc_chunk_0", "cc_chunk_1", "cc_chunk_2"], tex="cc_ice")
    for q in rocks:
        q["children"][0]["props"].update(EmissiveStrength=1.1, EmissiveTint=C3((0.35, 0.72, 1.0)), AlphaMode=E("AlphaMode.Overlay"))
    inst.extend(rocks)
    snowfall(t, inst, "Snow", [0, 13, F[2]], (26, 0.5, 24), HIT + 0.2, END - HIT, 62)
    mist(t, inst, "Fog", [0, 0.8, F[2]], (18, 0.4, 18), HIT + 0.15, END - HIT - 0.1, 20, 1.3)
    glints(t, inst, "Shine", [0, 4, F[2]], (22, 11, 22), HIT + 0.3, END - HIT - 0.4, 18, 1.5)
    # the glacier gives way
    for i in range(4):
        yaw = math.radians(i * 90 + 50)
        shatter(t, inst, f"Break{i}", [-math.sin(yaw) * 9.5, 0, F[2] - math.cos(yaw) * 9.5], END + 0.03 * i, 3.6, 5.5, chunks=5, k=1.5, end=END + 0.55, seed=i + 2, slivers=26)
    shock(t, inst, "Last", F, END, 40, dome=False, race=20, rings=1)
    lamp(t, inst, "Lamp", [0, 5, F[2]], HIT, 2.2, 44, 1.6)
    t.flash(UPAT, frames=1, value=0.08)
    t.flash(HIT, frames=2, value=0.24)
    t(UPAT, do="shake", amp=0.35, time=0.2, freq=26)
    t(HIT, do="shake", amp=1.0, time=0.6, freq=24)
    t(HIT + 0.16, do="shake", amp=0.45, time=0.3, freq=22)
    t(END, do="shake", amp=0.3, time=0.3, freq=22)
    return effect("Ultimate", "Ultimate", 3.75, inst, t, [21, 11.5, -29], [0, 8.4, -0.5], 58)


# ---------------------------------------------------------------- everyday: written straight on the new clock
def happy():
    """Every clap over its head goes off like a little snow firework."""
    t, inst = TL(), [grade()]
    P = [0, 4.7, -0.55]
    claps = [f / 45 * 2.6 for f in (8, 23, 38)]
    for i, at in enumerate(claps):
        k = (0.85, 0.95, 1.15)[i]
        gather(t, inst, f"Pull{i}", P, 2.6, at - 0.24, 0.16, 45)
        comic(t, inst, f"Star{i}", P, at, 0.62 * k, 0.32)
        puff(t, inst, f"Snow{i}", P, at, 0.8 * k, 8, 0.2, 1.3)
        flakes(t, inst, f"Flakes{i}", P, at + 0.02, 0.6 * k, 9 + 3 * i)
        burst(t, inst, f"Pop{i}", P, at, 0.36 * k, needles=12, slivers=6, up=10, mist=0, twin=False)
        halo(t, inst, f"Halo{i}", P, at + 0.02, (5.5 * k, 8.5 * k), ((ICE, CYAN), (CYAN, WHITE), (WHITE, CYAN))[i])
        x = 0.5 if i % 2 == 0 else -0.5  # the stamp
        puff(t, inst, f"Stamp{i}", [x, 0.5, -0.4], at + 0.03, 0.55, 7, 0.2, 1.2)
        shock(t, inst, f"Ring{i}", [x, 0, -0.3], at + 0.03, 9 + i, dome=False, race=9, rings=1, wall=False)
        lamp(t, inst, f"Lamp{i}", P, at, 0.9, 14, 0.5)
    frost(t, inst, "Floor", [0, 0, 0], claps[0], 9, 3.3, layers=2, time=0.3)
    snowfall(t, inst, "Snow", [0, 6.6, 0], (6, 0.4, 6), claps[0] + 0.1, 2.2, 20)
    return effect("Happy", "Happy", 3.5, inst, t, [5.6, 5.4, -10.6], [0, 3.0, 0], 52)


def snow_plough():
    """Runs behind both claws: a wave of snow curls off them, splinters fly at the sides, the floor stays frozen behind."""
    t, inst, LEN = TL(), [grade()], 3.6
    back = lambda lo, hi: dict(EmissionDirection=E("NormalId.Back"), Speed=NR(lo, hi))
    inst.append(part("Wave", [0, 1.05, -3.5, 0, 0, 0], [
        pe("Front", Texture="sim:smoke_cel_4x4", **FB4, SpreadAngle=V2(34, 60), Lifetime=NR(0.35, 0.6), **back(8, 15), Drag=1, Acceleration=V3(0, -2, 12), Rotation=NR(0, 360), RotSpeed=NR(-90, 90),
           Size=NS((0, 0.6), (0.3, 1.9, 0.5), (0.65, 1.4, 0.4), (1, 0)), Color=CS((0, WHITE), (0.5, (0.74, 0.9, 1.0)), (1, (0.3, 0.6, 1.0))), Transparency=NS((0, 0), (0.7, 0.05), (1, 0.4)), LightEmission=0, LightInfluence=0, Brightness=4.5),
        pe("Spray", Texture="sim:cc_splinter_2x2", **STAR, **ALONG, SpreadAngle=V2(50, 70), Lifetime=NR(0.45, 0.85), **back(12, 26), Acceleration=V3(0, -30, 14), Size=NS((0, 1.1, 0.4), (0.7, 0.8, 0.3), (1, 0)), Color=CS((0, WHITE), (0.4, ICE), (1, CYAN)), LightEmission=0, LightInfluence=0, Brightness=6, ZOffset=1),
        pe("Needle", Texture="sim:spark_needle", **ALONG, SpreadAngle=V2(40, 60), Lifetime=NR(0.2, 0.36), **back(24, 44), Size=NS((0, 1.7, 0.5), (1, 0)), Squash=NS((0, 1.5), (1, 1.5)), Color=CS((0, WHITE), (1, CYAN)), LightEmission=0.6, Brightness=4)], size=(5.0, 1.0, 0.5)))
    for k, r in (("Front", 26), ("Spray", 34), ("Needle", 30)):
        t.stream(0, "Wave." + k, r, LEN)
    for s, n in ((-1, "L"), (1, "R")):  # a fan of snow thrown up at each side
        inst.append(part("Fan" + n, [s * 2.7, 1.1, -2.6, 20, 0, -s * 52], [
            pe("Snow", Texture="sim:smoke_cel_4x4", **FB4, SpreadAngle=V2(14, 24), Lifetime=NR(0.5, 0.9), Speed=NR(11, 19), Drag=1, Acceleration=V3(0, -26, 12), EmissionDirection=E("NormalId.Top"), Rotation=NR(0, 360), Size=NS((0, 0.5), (0.35, 1.7, 0.5), (1, 0)),
               Color=CS((0, WHITE), (0.6, (0.74, 0.9, 1.0)), (1, (0.3, 0.6, 1.0))), Transparency=NS((0, 0), (1, 0.4)), LightEmission=0, LightInfluence=0, Brightness=4.5),
            pe("Flake", Texture="sim:cc_flake", SpreadAngle=V2(30, 40), Lifetime=NR(0.7, 1.1), Speed=NR(9, 17), Drag=1, Acceleration=V3(0, -14, 12), EmissionDirection=E("NormalId.Top"), Rotation=NR(0, 360), RotSpeed=NR(-200, 200), Size=NS((0, 0.2), (0.3, 1.1, 0.4), (1, 0)),
               Color=CS((0, WHITE), (1, ICE)), LightEmission=0.4, LightInfluence=0, Brightness=6)], size=(0.6, 0.4, 0.8)))
        t.stream(0, f"Fan{n}.Snow", 22, LEN)
        t.stream(0, f"Fan{n}.Flake", 7, LEN)
    # the frozen trail slides back under it: six tiles, each round trip 1.2 s, so the loop closes
    lap, z0, z1 = 1.2, -2.5, 17.0
    for i in range(6):
        m = f"Trail{i}"
        inst.append(mesh(m, "plane", [0, 0.24 + 0.01 * i, z0, 0, i * 60, 0], [6.4, 0.05, 6.4], [sa("cc_frost", (CYAN, BLUE)[i % 2], 1.8, (CYAN, BLUE)[i % 2])]))
        for j in range(-1, 3):
            s0 = j * lap + i * lap / 6
            if s0 < 0:  # already under way when the loop begins
                u = -s0 / lap
                t(0, do="set", target=m, prop="CFrame", value=[0, 0.24 + 0.01 * i, z0 + (z1 - z0) * u, 0, i * 60, 0])
                t(0, do="set", target=m, prop="Transparency", value=0.1 + 0.9 * max(0, (u - 0.5) * 2))
                t(0, do="tween", target=m, prop="CFrame", to=[0, 0.24 + 0.01 * i, z1, 0, i * 60, 0], time=lap * (1 - u), style="Linear", dir="In")
                t(0, do="tween", target=m, prop="Transparency", to=1, time=lap * (1 - u), style="Quad", dir="In")
                continue
            t(s0, do="set", target=m, prop="CFrame", value=[0, 0.24 + 0.01 * i, z0, 0, i * 60, 0])
            t(s0, do="tween", target=m, prop="CFrame", to=[0, 0.24 + 0.01 * i, z1, 0, i * 60, 0], time=min(lap, LEN - s0), style="Linear", dir="In")
            t(s0, do="tween", target=m, prop="Transparency", from_=0.1, to=1, time=lap, style="Quad", dir="In")
    # speed ribbons over the shell
    for i, (x, y) in enumerate(((-2.6, 2.6), (2.6, 3.2), (-1.6, 4.9), (1.7, 5.3), (-3.1, 1.3), (3.1, 1.6))):
        for j in range(3):
            comet(t, inst, f"Wind{i}{j}", [[x * 0.7, y * 0.8, -4.0], [x, y, 0], [x * 1.15, y * 1.02, 6], [x * 1.2, y, 12]], j * 1.2 + i * 0.2, 0.34, 0.5, (WHITE, ICE, CYAN)[i % 3], BLUE, life=0.2, head=False)
    return effect("SnowPlough", "Snow Plough Run", LEN, inst, t, [13.5, 7.2, -7.5], [0, 1.9, 3.0], 52)


def apex_aura():
    """Idle: cold rolls off the shell, six pieces of ice circle it, a snowflake turns slowly under its feet."""
    t, inst, LEN = TL(), [grade()], 7.2
    mist(t, inst, "Fog", [0, 0.6, 0], (9, 0.4, 9), 0, LEN, 9, 1.0)
    inst.append(part("Breath", [0, 4.6, 0.4, 0, 0, 0], [
        pe("Cold", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, Lifetime=NR(1.2, 2.0), Speed=NR(0.4, 1.2), Acceleration=V3(0, -1.6, 0), Rotation=NR(0, 360), RotSpeed=NR(-20, 20), Size=NS((0, 0.8), (1, 3.2, 0.8)), Color=CS((0, WHITE), (0.4, ICE), (1, BLUE)),
           Transparency=NS((0, 1), (0.2, 0.68), (1, 1)), LightEmission=0, LightInfluence=0, Brightness=4)], size=(4, 1.5, 3), shape="Ball"))
    t.stream(0, "Breath.Cold", 7, LEN)
    snowfall(t, inst, "Snow", [0, 7.2, 0], (9, 0.4, 9), 0, LEN, 16)
    glints(t, inst, "Shine", [0, 3.0, 0], (6.4, 5.6, 6), 0, LEN, 4, 0.8)
    for i, (d, col, em, turn_) in enumerate(((11.5, CYAN, 1.5, 60), (6.6, ICE, 1.7, -60))):  # one sixth of a turn is the same snowflake again
        m = f"Sign{i}"
        inst.append(mesh(m, "plane", [0, 0.28 + 0.03 * i, 0, 0, i * 30, 0], [d, 0.05, d], [sa("cc_sign", col, em, col)], transparency=0.25))
        t(0, do="spin", target=m, axis="Y", rate=turn_ / LEN, time=LEN)
    inst.append(mesh("Pool", "plane", [0, 0.22, 0, 0, 0, 0], [13, 0.05, 13], [sa("glow_falloff", BLUE, 1.2, BLUE)], transparency=0.45))
    n = 6
    for i in range(n):  # the pieces keep their places in the circle; each step takes the next one's place
        m = f"Ice{i}"
        k = (1.0, 0.7, 1.25, 0.8, 1.1, 0.65)[i]
        mid = f"cc_chunk_{i % 3}"
        turns = 1
        pts = spiral([0, 0, 0], 4.3, turns, i * 60, 0, None, 48)
        pts = [[p[0], round(2.9 + 0.55 * math.sin(math.radians(i * 60) * 2 + 2 * math.pi * 2 * j / (len(pts) - 1)), 3), p[2]] for j, p in enumerate(pts)]
        ice_part(inst, m, mid, pts[0] + [0, 0, 0], [v * k * 0.8 for v in BOX[mid]["size"]], clear=0, em=1.1)
        inst[-1]["children"] += trail_kids(m, 0.7, ICE, 0.8, le=0.3, bright=3, col1=BLUE)
        t(0, do="path", target=m, points=pts, time=LEN, style="Linear", dir="In", offset=[0, 0, 0, 20, i * 50, 14])
        t(0, do="set", target=f"{m}.Trail", prop="Enabled", value=True)
    return effect("ApexAura", "Apex Aura", LEN, inst, t, [6.8, 5.6, -12.2], [0, 2.7, 0], 52)


def egg_hatch():
    """Frost climbs the shell while it shakes; it turns white, holds its breath, and flies apart."""
    t, inst = TL(), [grade()]
    HIT = pace.second("Egg_Hatch", 18)
    C = [0, 1.6, 0]
    frost(t, inst, "Floor", [0, 0, 0], 0.1, 8, HIT, layers=2, time=1.0)
    for i in range(3):  # three rounds of frost, each higher and faster
        at = (0.15, 0.75, 1.25)[i]
        swirl(t, inst, f"Climb{i}", [0, 0.2, 0], at, 0.65 - 0.12 * i, 2.0, 1.4 + 0.9 * i, 3, 1.0, 0.55 + 0.1 * i, 1.0 + 0.3 * i)
        puff(t, inst, f"Knock{i}", [0, 0.5, 0], at + 0.1, 0.5 + 0.12 * i, 7, 0.2)
        for j in range(5):
            yaw = j * 72 + i * 24
            a = math.radians(yaw)
            r = 1.35 + 0.35 * i
            crystal(t, inst, f"Sprout{i}{j}", f"cc_spike_{(i + j) % 4}", [-math.sin(a) * r, 0, -math.cos(a) * r], 0.9 + 0.45 * i + 0.15 * (j % 3), 1.2 + 0.25 * i, 24 + 6 * i, yaw, at + 0.04 * j, HIT, 0.22)
        t(at + 0.1, do="shake", amp=0.06 + 0.04 * i, time=0.15, freq=28)
    # the frost skin: a pale shell of light that closes over the egg from below
    inst.append(mesh("Skin", "dome", [0, 0.1, 0, 0, 0, 0], [2.9, 0.2, 2.9], [sa("mesh_shock_ring", ICE, 2.0, CYAN)]))
    show(t, 0.9, "Skin", 0.35)
    t(0.9, do="tween", target="Skin", prop="Size", to=[3.0, 3.5, 3.0], time=0.8, style="Quad", dir="In")
    t(0.9, do="tween", target="Skin", prop="CFrame", to=[0, 1.75, 0, 0, 0, 0], time=0.8, style="Quad", dir="In")
    show(t, HIT, "Skin", 1)
    gather(t, inst, "Pull", C, 4.0, 1.2, HIT - 1.28, 120)
    glints(t, inst, "Leak", C, (2.8, 3.2, 2.8), 0.9, HIT - 0.95, 16, 0.9)
    # apart
    burst(t, inst, "Pop", C, HIT, 0.95, needles=26, slivers=24, up=30, mist=8)
    burst(t, inst, "Pop2", C, HIT + 0.16, 0.6, needles=14, slivers=12, up=14, mist=4, twin=False)
    comic(t, inst, "Star", C, HIT, 0.9, 0.3)
    halo(t, inst, "Halo", C, HIT + 0.02, (9, 13), (ICE, CYAN))
    shock(t, inst, "Quake", [0, 0, 0], HIT + 0.01, 20, race=30, rings=2)
    shatter(t, inst, "Shell", [0, 0, 0], HIT, 1.4, 2.6, chunks=14, k=1.0, end=HIT + 1.3, slivers=40)
    flakes(t, inst, "Flakes", C, HIT + 0.05, 1.1, 14)
    flake(t, inst, "Sign", [0, 0, 0], HIT + 0.08, 11, HIT + 2.3, spin=30, grow=0.45)
    swirl(t, inst, "Twist", [0, 0.3, 0], HIT + 0.05, 1.0, 2.4, 6.5, 4, 1.5, 0.8, 3.4)
    snowfall(t, inst, "Snow", [0, 6, 0], (8, 0.4, 8), HIT + 0.3, 1.8, 28)
    glints(t, inst, "After", [0, 2, 0], (6, 4, 6), HIT + 0.5, 1.5, 10)
    lamp(t, inst, "Lamp", [0, 2.5, -1], HIT, 1.8, 26, 1.3)
    t.flash(HIT, frames=2, value=0.18)
    t(HIT, do="shake", amp=0.5, time=0.4, freq=26)
    return effect("EggHatch", "Egg Hatch", HIT + 3.0, inst, t, [6.2, 4.6, -11.2], [0, 2.4, 0], 50)


# ---------------------------------------------------------------- evolutions: written straight on the new clock
SWAP_BABY, SWAP_GROWN, SWAP_APEX = 2.1, 2.2, 2.6


def evolve_baby():
    """Three knocks, white frost, and the shell shatters: the pieces hang in the air, each with a tiny light, then fall and ring."""
    t, inst, SWAP = TL(), [grade()], SWAP_BABY
    C = [0, 1.6, 0]
    frost(t, inst, "Floor", [0, 0, 0], 0.3, 10, SWAP + 3.3, layers=3, time=1.4)
    for i, at in enumerate((0.35, 0.9, 1.4)):
        puff(t, inst, f"Knock{i}", [0.7 - 0.7 * i, 1.7, -1.1], at, 0.55 + 0.15 * i, 8, 0.2)
        comic(t, inst, f"Bang{i}", [0.8 - 0.8 * i, 1.8, -1.3], at, 0.42 + 0.12 * i, 0.3)
        shock(t, inst, f"Ring{i}", [0, 0, 0], at + 0.02, 9 + 3 * i, dome=False, race=8 + 4 * i, rings=1, wall=False)
        swirl(t, inst, f"Climb{i}", [0, 0.2, 0], at + 0.05, 0.5, 2.0, 1.4 + 0.9 * i, 3, 0.9, 0.6, 1.2)
        for j in range(6):
            yaw = j * 60 + i * 20
            a, r = math.radians(yaw), 1.4 + 0.45 * i
            crystal(t, inst, f"Sprout{i}{j}", f"cc_spike_{(i + j) % 4}", [-math.sin(a) * r, 0, -math.cos(a) * r], 1.0 + 0.5 * i + 0.15 * (j % 3), 1.3 + 0.3 * i, 24 + 6 * i, yaw, at + 0.03 * j, SWAP, 0.2)
        t(at, do="shake", amp=0.1 + 0.06 * i, time=0.18, freq=28)
    gather(t, inst, "Pull", C, 5.0, 1.45, 0.55, 170)
    inst.append(part("White", C + [0, 0, 0], [att("A", [pe("Glow", Texture="sim:glow_soft", Lifetime=NR(0.75), Speed=NR(0), Size=NS((0, 2), (0.9, 7.5), (1, 5)), Color=CS((0, ICE), (1, WHITE)), Transparency=NS((0, 1), (0.8, 0.05), (1, 0.1)), LightEmission=1, Brightness=1.6, ZOffset=2)])]))
    t.emit(SWAP - 0.72, "White.A.Glow", 1)
    # shattered
    burst(t, inst, "Pop", C, SWAP, 1.15, needles=30, slivers=20, up=20, mist=9)
    shock(t, inst, "Wave", [0, 0, 0], SWAP, 26, race=34, rings=2)
    halo(t, inst, "Halo", C, SWAP + 0.02, (11, 15), (ICE, CYAN))
    flake(t, inst, "Sign", [0, 0, 0], SWAP + 0.1, 15, SWAP + 3.3, spin=24, grow=0.5)
    # the pieces hang: out fast, almost still, slowly turning; then they drop one by one
    rnd, n = random.Random(6), 18
    for i in range(n):
        m, mid = f"Hang{i}", f"cc_chunk_{i % 3}"
        a = i * 2.399963
        r, y = 2.4 + 3.6 * ((i * 5) % n) / n, 1.8 + 4.2 * ((i * 7) % n) / n
        k = rnd.uniform(0.6, 1.25)
        end = [round(math.cos(a) * r, 3), round(y, 3), round(math.sin(a) * r, 3)]
        turn_ = [rnd.uniform(-60, 60), rnd.uniform(0, 360), rnd.uniform(-60, 60)]
        ice_part(inst, m, mid, C + turn_, [v * k for v in BOX[mid]["size"]], em=1.2)
        inst[-1]["children"].append(att("A", [pe("Tiny", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.4), Speed=NR(0), LockedToPart=True, Size=NS((0, 0.2), (0.5, 1.8 * k), (1, 0.2)), Color=CS((0, WHITE), (1, ICE)), LightEmission=1, Brightness=4, ZOffset=2)]))
        show(t, SWAP, m, 0)
        t(SWAP, do="tween", target=m, prop="CFrame", to=end + [v + 40 for v in turn_], time=0.45, style="Quint", dir="Out")
        t(SWAP + 0.45, do="tween", target=m, prop="CFrame", to=[end[0] * 1.05, end[1] + 0.35, end[2] * 1.05] + [v + 85 for v in turn_], time=1.05 + 0.05 * i, style="Sine", dir="InOut")
        t.stream(SWAP + 0.35 + 0.02 * i, f"{m}.A.Tiny", 3, 1.0)
        drop = SWAP + 1.5 + 0.05 * i
        t(drop, do="tween", target=m, prop="CFrame", to=[end[0] * 1.05, 0.25 * k, end[2] * 1.05] + [v + 150 for v in turn_], time=0.3, style="Quad", dir="In")
        land = drop + 0.3
        if i % 2 == 0:
            inst.append(part(f"Ting{i}", [end[0] * 1.05, 0.45, end[2] * 1.05, 0, 0, 0], [att("A", [
                pe("Ring", Texture="sim:ring_paint_4x4", **FB4, **PERP, Lifetime=NR(0.45), Size=NS((0, 0.5), (1, 4.2)), Color=CS((0, WHITE), (0.3, ICE), (1, CYAN)), LightEmission=0.3, Brightness=5),
                pe("Star", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.2), Speed=NR(0), Size=NS((0, 1), (0.3, 2.8), (1, 0)), Color=CS((0, WHITE), (1, ICE)), LightEmission=1, Brightness=4, ZOffset=2)])]))
            t.emit(land, f"Ting{i}.A.Ring", 1)
            t.emit(land, f"Ting{i}.A.Star", 1)
        t(land + 0.5, do="tween", target=m, prop="Size", to=[v * 0.05 for v in BOX[mid]["size"]], time=0.5, style="Quad", dir="In")
        show(t, land + 1.0, m, 1)
    snowfall(t, inst, "Snow", [0, 7.5, 0], (11, 0.4, 11), SWAP + 0.3, 2.4, 32)
    glints(t, inst, "After", [0, 3, 0], (9, 6, 9), SWAP + 0.4, 2.2, 10)
    puff(t, inst, "Slide", [0, 0.6, -1.4], SWAP + 0.35, 0.7, 9, 0.2, 1.3)  # out on its belly
    lamp(t, inst, "Lamp", [0, 3, -1], SWAP, 2.0, 30, 1.8)
    t.flash(SWAP, frames=3, value=0.22)
    t(SWAP, do="shake", amp=0.55, time=0.45, freq=26)
    return effect("EvolveEggToBaby", "Evolve: Egg to Baby", SWAP + 3.7, inst, t, [8.2, 5.8, -14.6], [0, 2.8, 0], 50)


def evolve_grown():
    """A ring of snow spins up and hides it; it bursts; three crystals click into place; the claws punch out left and right."""
    t, inst, SWAP = TL(), [grade()], SWAP_GROWN
    C = [0, 1.9, 0]
    frost(t, inst, "Floor", [0, 0, 0], 0.15, 13, SWAP + 3.2, layers=3, time=1.6)
    # spins faster and faster
    for i in range(5):
        at = (0.1, 0.6, 1.0, 1.35, 1.65)[i]
        swirl(t, inst, f"Spin{i}", [0, 0.3 + 0.15 * i, 0], at, 0.62 - 0.05 * i, 4.6 - 0.35 * i, 2.0 + 1.1 * i, 4, 1.0 + 0.25 * i, 0.9 + 0.12 * i, 3.4 - 0.4 * i)
        t(at, do="shake", amp=0.06 + 0.04 * i, time=0.3, freq=24)
    for j in range(3):  # snow carried round in the ring
        m = f"Drift{j}"
        inst.append(part(m, [4, 0.8, 0, 0, 0, 0], [
            pe("Snow", Texture="sim:smoke_cel_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.45, 0.85), Speed=NR(1, 4), Acceleration=V3(0, 5, 0), Rotation=NR(0, 360), Size=NS((0, 0.7), (0.3, 2.3, 0.7), (1, 0)), Color=CS((0, WHITE), (0.5, (0.74, 0.9, 1.0)), (1, (0.3, 0.6, 1.0))), Transparency=NS((0, 0), (0.7, 0.05), (1, 0.4)), LightEmission=0, LightInfluence=0, Brightness=4.5),
            pe("Flake", Texture="sim:cc_flake", Shape=SPHERE, Lifetime=NR(0.5, 0.9), Speed=NR(2, 6), Rotation=NR(0, 360), RotSpeed=NR(-200, 200), Size=NS((0, 0.2), (0.3, 1.2, 0.4), (1, 0)), Color=CS((0, WHITE), (1, ICE)), LightEmission=0.4, LightInfluence=0, Brightness=6)], size=(1, 1, 1), shape="Ball"))
        t(0.2, do="path", target=m, points=spiral([0, 0.8, 0], 4.2, 6, j * 120, 3.4, 2.2, 24), time=SWAP - 0.25, style="Quad", dir="In", offset=[0] * 6)
        t.stream(0.2, m + ".Snow", 26, SWAP - 0.3)
        t.stream(0.2, m + ".Flake", 10, SWAP - 0.3)
    gather(t, inst, "Pull", C, 5.6, 1.5, SWAP - 1.55, 190)
    inst.append(part("White", C + [0, 0, 0], [att("A", [pe("Glow", Texture="sim:glow_soft", Lifetime=NR(0.7), Speed=NR(0), Size=NS((0, 2), (0.9, 9), (1, 6)), Color=CS((0, ICE), (1, WHITE)), Transparency=NS((0, 1), (0.8, 0.05), (1, 0.1)), LightEmission=1, Brightness=1.6, ZOffset=2)])]))
    t.emit(SWAP - 0.68, "White.A.Glow", 1)
    # the swap
    burst(t, inst, "Pop", C, SWAP, 1.3, needles=32, slivers=28, up=36, mist=10)
    shock(t, inst, "Wave", [0, 0, 0], SWAP, 30, race=40, rings=2)
    shatter(t, inst, "Shell", [0, 0, 0], SWAP, 2.0, 3.4, chunks=12, k=1.1, end=SWAP + 1.5, slivers=30)
    flake(t, inst, "Sign", [0, 0, 0], SWAP + 0.1, 18, SWAP + 3.2, spin=24, grow=0.5)
    # three crystals, three clicks, each a ring of frost wider than the last
    for i, (x, tilt, yaw, h) in enumerate(((-2.9, 14, 60, 5.6), (2.9, 14, -60, 5.6), (0, 6, 180, 8.2))):
        at = SWAP + 0.6 + 0.42 * i
        z = 2.0 if i < 2 else 2.9
        crystal(t, inst, f"Big{i}", f"cc_spike_{i % 3}", [x, 0, z], h, h * 0.62, tilt, yaw, at, SWAP + 2.75 + 0.04 * i, 0.18, shine=True)
        burst(t, inst, f"Click{i}", [x, h * 0.6, z - 0.6], at + 0.08, 0.5 + 0.1 * i, needles=16, slivers=12, up=10, mist=3)
        shock(t, inst, f"Frost{i}", [x * 0.4, 0, 0.6], at + 0.08, 15 + 6 * i, dome=i == 2, race=16 + 6 * i, rings=1)
        halo(t, inst, f"Halo{i}", [x, h * 0.55, z - 0.8], at + 0.08, (7 + 2 * i, 10 + 2 * i), (WHITE, CYAN))
        t(at + 0.08, do="shake", amp=0.22 + 0.1 * i, time=0.22, freq=28)
        lamp(t, inst, f"Lamp{i}", [x, 4, z], at + 0.08, 1.2, 20, 0.6)
    # left, right
    for i, s in enumerate((1, -1)):
        at = SWAP + 1.95 + 0.26 * i
        p = [-s * 3.0, 2.3, -1.6]
        comet(t, inst, f"Punch{i}", [[-s * 1.0, 2.0, -0.4], [-s * 2.2, 2.4, -1.2], p], at - 0.1, 0.1, 1.6, ICE, BLUE, life=0.22, head=False)
        comic(t, inst, f"Hit{i}", p, at, 0.7, 0.3)
        puff(t, inst, f"Snow{i}", p, at, 0.8, 9, 0.2, 1.2)
        burst(t, inst, f"Bash{i}", p, at, 0.45, needles=14, slivers=8, up=6, mist=0, twin=False)
        t(at, do="shake", amp=0.25, time=0.16, freq=30)
    shatter(t, inst, "Break", [0, 0, 2.2], SWAP + 2.78, 3.4, 5, chunks=12, k=1.2, end=SWAP + 3.3, slivers=44)
    snowfall(t, inst, "Snow", [0, 9, 0], (14, 0.4, 13), SWAP + 0.3, 2.5, 36)
    glints(t, inst, "After", [0, 3.5, 0], (10, 7, 9), SWAP + 0.5, 2.1, 12)
    lamp(t, inst, "Lamp", [0, 4, -1], SWAP, 2.0, 32, 1.5)
    t.flash(SWAP, frames=3, value=0.22)
    t(SWAP, do="shake", amp=0.6, time=0.45, freq=26)
    return effect("EvolveBabyToGrown", "Evolve: Baby to Grown", SWAP + 4.2, inst, t, [9.6, 6.6, -17.6], [0, 3.5, 0], 50)


def evolve_apex():
    """A comet comes for it. It catches it, is pushed back, holds, and slowly crushes it; a crest of ice stands up like a crown."""
    t, inst, SWAP = TL(), [grade()], SWAP_APEX
    H = [0, 3.0, -4.0]                       # where the claws catch it
    CRUSH, END = SWAP + 2.0, SWAP + 4.5
    sky = [-8, 17, -7]
    inst.append(part("Sky", sky + [0, 0, 0], [att("A", [
        pe("Point", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.9), Speed=NR(0), RotSpeed=NR(60), Size=NS((0, 0.5), (0.4, 7), (0.6, 4), (1, 12)), Color=CS((0, WHITE), (1, ICE)), LightEmission=1, Brightness=4, ZOffset=4)])]))
    t.emit(0.1, "Sky.A.Point", 1)
    frost(t, inst, "Stand", [0, 0, 0], 0.5, 14, SWAP + 0.2, layers=2, time=1.6)
    gather(t, inst, "Brace", H, 6.5, 1.5, SWAP - 1.6, 120)
    # the comet
    k = 5.4
    ice_part(inst, "Comet", "cc_comet", sky + [0, 0, 0], [v * k for v in BOX["cc_comet"]["size"]], em=0.6)
    inst[-1]["children"] += trail_kids("Comet", 5.6, ICE, 0.7, le=0.3, bright=5, col1=BLUE) + [
        pe("Flame", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, Lifetime=NR(0.5, 1.0), Speed=NR(1, 6), Rotation=NR(0, 360), Size=NS((0, 5.0, 1), (0.4, 3.8, 1), (1, 0.4)), Color=CS((0, WHITE), (0.15, ICE), (0.5, CYAN), (1, BLUE)), Transparency=NS((0, 0.15), (0.6, 0.45), (1, 1)), LightEmission=0, LightInfluence=0, Brightness=6, ZOffset=-1),
        pe("Shed", Texture="sim:cc_splinter_2x2", **STAR, **ALONG, Shape=SPHERE, Lifetime=NR(0.6, 1.1), Speed=NR(5, 18), Acceleration=V3(0, -10, 0), Size=NS((0, 1.8, 0.7), (1, 0)), Color=CS((0, WHITE), (1, CYAN)), LightEmission=0, LightInfluence=0, Brightness=6, ZOffset=1)]
    show(t, 0.5, "Comet", 0)
    t(0.5, do="tween", target="Comet", prop="Size", from_=[v * k * 0.15 for v in BOX["cc_comet"]["size"]], to=[v * k for v in BOX["cc_comet"]["size"]], time=1.1, style="Quad", dir="Out")
    t(0.5, do="set", target="Comet.Trail", prop="Enabled", value=True)
    t(0.5, do="tween", target="Comet", prop="CFrame", to=H + [200, 140, 80], time=SWAP - 0.5, style="Quad", dir="In")
    t.stream(0.5, "Comet.Flame", 46, SWAP - 0.5)
    t.stream(0.5, "Comet.Shed", 50, SWAP - 0.5)
    t(SWAP, do="set", target="Comet.Trail", prop="Enabled", value=False)
    # caught
    burst(t, inst, "Catch", H, SWAP, 1.6, needles=36, slivers=32, up=38, mist=11)
    shock(t, inst, "Wave", [0, 0, -2], SWAP, 38, race=46, rings=2)
    halo(t, inst, "Halo", H, SWAP + 0.02, (14, 20), (ICE, CYAN))
    frost(t, inst, "Frost", [0, 0, -1], SWAP, 28, END + 0.7)
    for i in range(3):  # pushed back: two furrows and the floor breaking behind its heels
        z = 1.2 + 1.2 * i
        for s in (-1, 1):
            crystal(t, inst, f"Heel{i}{'L' if s < 0 else 'R'}", f"cc_spike_{(i + (s > 0)) % 4}", [s * (1.7 + 0.35 * i), 0, z], 1.6 + 0.5 * i, 1.9 + 0.2 * i, 34, 180 - s * 40, SWAP + 0.08 + 0.09 * i, CRUSH + 0.3, 0.12)
    # it holds: the comet shakes between the claws and shrinks with three squeezes
    glints(t, inst, "Leak", H, (5, 5, 5), SWAP + 0.3, CRUSH - SWAP - 0.35, 22, 1.2)
    gather(t, inst, "Squeeze", H, 6.0, SWAP + 0.5, CRUSH - SWAP - 0.6, 130)
    for i in range(3):
        at, q = SWAP + 0.5 + 0.5 * i, (0.82, 0.64, 0.44)[i]
        t(at, do="tween", target="Comet", prop="Size", to=[v * k * q for v in BOX["cc_comet"]["size"]], time=0.16, style="Back", dir="In")
        t(at, do="tween", target="Comet.Look", prop="EmissiveStrength", to=1.0 + 0.7 * i, time=0.16, style="Quad", dir="In")
        burst(t, inst, f"Crack{i}", H, at + 0.15, 0.55 + 0.1 * i, needles=14, slivers=14, up=10, mist=3, twin=i == 2)
        halo(t, inst, f"Press{i}", H, at + 0.15, (9 + 2 * i,), (CYAN,))
        for j in range(8):
            d = 0.07 * (i + 1) * (1 if j % 2 else -1)
            t(at + 0.18 + 0.035 * j, do="tween", target="Comet", prop="CFrame", to=[H[0] + d, H[1] - d * 0.6, H[2], 200 + 14 * j * (i + 1), 140, 80 + 50 * d], time=0.035, style="Linear", dir="In")
        t(at + 0.15, do="shake", amp=0.25 + 0.1 * i, time=0.3, freq=28)
    # crushed
    show(t, CRUSH, "Comet", 1)
    burst(t, inst, "Boom", H, CRUSH, 1.8, needles=40, slivers=38, up=50, mist=12)
    burst(t, inst, "Boom2", [0, 4.5, -1.5], CRUSH + 0.2, 1.2, needles=22, slivers=20, up=30, mist=7)
    shock(t, inst, "Wave2", [0, 0, -1], CRUSH, 48, race=54, rings=2)
    shock(t, inst, "Wave3", [0, 0, -1], CRUSH + 0.22, 34, dome=False, race=28, rings=2)
    inst.append(fxprops.crater(t, "Crater", [0, 0, -1], 5.8, CRUSH, tint=(0.55, 0.78, 1.0), sink_at=END))
    flake(t, inst, "Sign", [0, 0, -1], CRUSH + 0.1, 34, END + 0.7, spin=20, grow=0.6)
    rocks = debris(t, "Bit", H, 12, CRUSH, scale=(0.8, 1.8), speed=(14, 32), up=(26, 52), tint=WHITE, seed=9, sink_at=CRUSH + 1.9, meshes=["cc_chunk_0", "cc_chunk_1", "cc_chunk_2"], tex="cc_ice")
    for q in rocks:
        q["children"][0]["props"].update(EmissiveStrength=1.1, EmissiveTint=C3((0.35, 0.72, 1.0)), AlphaMode=E("AlphaMode.Overlay"))
    inst.extend(rocks)
    # the crown stands up behind it, from the sides to the middle
    for i, (x, h, lean) in enumerate(((-6.4, 5.4, 34), (6.4, 5.4, 34), (-4.6, 7.6, 24), (4.6, 7.6, 24), (-2.5, 9.8, 13), (2.5, 9.8, 13), (0, 12.4, 5))):
        at = CRUSH + 0.35 + 0.13 * (i // 2) * 1.0 + (0.1 if i == 6 else 0)
        crystal(t, inst, f"Crest{i}", f"cc_spike_{i % 3}", [x, 0, 3.4 - abs(x) * 0.22], h, h * 0.6, lean, 90 if x < 0 else -90 if x > 0 else 180, at, END + 0.03 * i, 0.22, shine=True)
        if i % 2 == 0:
            shock(t, inst, f"Rise{i}", [0, 0, 1.5], at + 0.05, 16 + 3 * i, dome=False, race=12, rings=1)
            t(at + 0.05, do="shake", amp=0.2, time=0.18, freq=28)
    wall(t, inst, "Glacier", [0, 0, -1], 11.5, CRUSH + 0.5, END, 9, 6.0, 7.0, 18, skip=(3, 4, 5))
    swirl(t, inst, "Twist", [0, 0.5, -1], CRUSH + 0.05, 1.4, 5.5, 14, 4, 1.7, 1.5, 9.0)
    snowfall(t, inst, "Snow", [0, 14, -1], (24, 0.5, 22), CRUSH + 0.3, END - CRUSH, 60)
    mist(t, inst, "Fog", [0, 0.8, -1], (18, 0.4, 18), CRUSH + 0.2, END - CRUSH - 0.2, 18, 1.3)
    glints(t, inst, "Shine", [0, 5, 0], (18, 12, 14), CRUSH + 0.6, END - CRUSH - 0.8, 18, 1.5)
    shatter(t, inst, "Break", [0, 0, 2.6], END, 5.5, 7, chunks=16, k=1.5, end=END + 0.6, slivers=70)
    shock(t, inst, "Last", [0, 0, 0], END, 36, dome=False, race=20, rings=1)
    lamp(t, inst, "Lamp", H, SWAP, 2.0, 36, 1.2)
    lamp(t, inst, "Lamp2", [0, 5, -2], CRUSH, 2.3, 44, 2.0)
    t.flash(SWAP, frames=3, value=0.22)
    t.flash(CRUSH, frames=3, value=0.26)
    t(SWAP, do="shake", amp=0.75, time=0.5, freq=26)
    t(CRUSH, do="shake", amp=1.0, time=0.7, freq=24)
    return effect("EvolveGrownToApex", "Evolve: Grown to Apex", END + 1.5, inst, t, [15.5, 8.8, -25.5], [0, 5.6, -0.5], 56)


# ---------------------------------------------------------------- output
LAST = {"Ability_Free": 7, "Ability_Melee": 8, "Ability_Ranged": 10, "Ability_AoE": 11, "Ability_Ultimate": 22}
WHO = "Cometclaw"


def battle(build, clip, posts=()):
    """Written on the drawn sheet, then put on the clip's clock. posts: (x, z, second on the sheet, push, lift)."""
    at = slow.clock(clip, LAST[clip])
    d = slow.slow(build(), at)
    c = pace.seconds(clip)
    return d, slow.cast(d, WHO, [("Apex", clip, 0, c), ("Apex", "Idle", c, d["duration"])], [(x, z, at(u), p, y) for x, z, u, p, y in posts])


def plain(build, scenes):
    d = build()
    for e in d["timeline"]:
        e.pop("real", None)
    return d, slow.cast(d, WHO, scenes(d["duration"]))


SET = {
    "big_clap": lambda: battle(big_clap, "Ability_Melee", [(0, -10.0, 7 / 30 + 0.13, 0.4, 1.6)]),
    "bonk": lambda: battle(bonk, "Ability_Free", [(-1.45, -5.7, 6 / 30, 0.8, 0.2)]),
    "icicle_toss": lambda: battle(icicle_toss, "Ability_Ranged", [(0, -18.8, 0.60, 0.7, 0.1)]),
    "deep_freeze": lambda: battle(deep_freeze, "Ability_AoE", [(0, -11.5, 10 / 30 + 0.22, 0, 0.3)]),
    "ultimate": lambda: battle(ultimate, "Ability_Ultimate"),
    "happy": lambda: plain(happy, lambda e: [("Grown", "Happy", 0, 2.6), ("Grown", "Idle", 2.6, e)]),
    "snow_plough": lambda: plain(snow_plough, lambda e: [("Apex", "Run", 0, e)]),
    "apex_aura": lambda: plain(apex_aura, lambda e: [("Apex", "Idle", 0, e)]),
    "egg_hatch": lambda: plain(egg_hatch, lambda e: [("Egg", "Egg_Hatch", 0, pace.second("Egg_Hatch", 18)), ("Baby", "Idle", pace.second("Egg_Hatch", 18), e)]),
    "evolve_baby": lambda: plain(evolve_baby, lambda e: [("Egg", "Egg_Wobble", 0, SWAP_BABY), ("Baby", "Idle", SWAP_BABY, e)]),
    "evolve_grown": lambda: plain(evolve_grown, lambda e: [("Baby", "Idle", 0, SWAP_GROWN), ("Grown", "Idle", SWAP_GROWN, e)]),
    "evolve_apex": lambda: plain(evolve_apex, lambda e: [("Grown", "Idle", 0, SWAP_APEX), ("Apex", "Idle", SWAP_APEX, e)]),
}

if __name__ == "__main__":
    for key in sys.argv[1:] or SET:
        d, preview = SET[key]()
        write(d, "cometclaw_" + key)
        write(preview, f"cometclaw_{key}_preview")
        print(f"   {d['duration']:.1f} s, {len(d['instances'])} parts, {sum(e.get('count', 0) for e in d['timeline'] if e['do'] == 'emit')} burst particles")
