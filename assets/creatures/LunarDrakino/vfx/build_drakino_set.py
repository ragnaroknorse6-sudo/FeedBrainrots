"""Lunar Drakino: the eleven effects besides Star Drop, in the picked mix.

Cartoon pop (chunky faceted stars, round bursts, dark twin behind): Bonk, PawStar, WingStars,
CometTrail, HappyBurst, EggHatch.
Anime cosmic (dark core, swirling ribbons, rings and constellations): GravityUp, Ultimate,
EvolveEggToBaby, EvolveBabyToGrown, EvolveGrownToApex.

Every texture and mesh here was already uploaded for Star Drop, so nothing new needs uploading.
Effects face -Z with the creature at the origin on the floor (y = 0). Time 0 is the TriggerVFX
marker, except Star Drop, Gravity Up, Ultimate and the three evolutions, which start with their clip.
Every effect goes out through pacing/slow.py, on the longer clock.
Run: python build_drakino_set.py [name ...]
"""
import json
import math
import random
import sys
from pathlib import Path

sys.path.insert(0, str(Path.home() / ".claude/skills/roblox-vfx/sim/effects"))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent.parent / "pacing"))
import pace  # noqa: E402
import slow  # noqa: E402
from fxlib import NR, NS, CS, C3, V3, E, FB4, STAR, PERP, PAR, TL, pe, att, part, mesh, sa, beam, grade, write  # noqa: E402
from fxmore import circle, trail_kids  # noqa: E402
from fxprops import ROCKS, box_of, crater, debris  # noqa: E402

WHITE = (1, 1, 1)
CREAM = (1.0, 0.9, 0.62)
BLUE = (0.28, 0.52, 1.0)
VIOLET = (0.56, 0.3, 1.0)
DEEP = (0.3, 0.08, 1.0)
NIGHT = (0.05, 0.03, 0.14)
SKIN, GLOW = (1.0, 0.88, 0.6), (1.0, 0.85, 0.55)
GOLD = (1.0, 0.8, 0.4)
AMBER = (1.0, 0.55, 0.15)  # Neon skin over GOLD at 0.7 see-through: measured in Studio, lit gold alone goes brown at night
SHELL = (0.5, 0.4, 0.85)
ROCK = (0.48, 0.44, 0.72)
SPHERE = E("ParticleEmitterShape.Sphere")
CYLINDER = E("ParticleEmitterShape.Cylinder")
SURFACE = E("ParticleEmitterShapeStyle.Surface")
STAGE = {"ground": "dark", "dummy": False, "brightness": "studio", "skyTop": "#141034", "skyBottom": "#4a3f86"}


# ---------------------------------------------------------------- shared pieces
def show(t, at, name, value=0):
    t(at, do="set", target=name, prop="Transparency", value=value)


def star(t, inst, name, pos, width, at, end, children=(), rot=(0, 0, 0)):
    """Chunky cream star: a lit faceted mesh under a see-through Neon copy (Neon alone burns white)."""
    size = [width, width * 0.95, width * 0.37]
    cf = list(pos) + list(rot)
    inst.append(mesh(name, "star5", cf, size, children, color=SKIN))
    inst.append(mesh(name + "Glow", "star5", cf, [v * 1.04 for v in size], material="Neon", color=GLOW))
    for n, tr in ((name, 0), (name + "Glow", 0.65)):
        show(t, at, n, tr)
        show(t, end, n, 1)
    return size


def both(t, at, name, **event):
    """The same event on a star and on its glow copy."""
    for n, k in ((name, 1.0), (name + "Glow", 1.04)):
        e = dict(event)
        if e.get("prop") == "Size":
            for key in ("to", "from_"):
                if key in e:
                    e[key] = [v * k for v in e[key]]
        t(at, target=n, **e)


def fly(t, inst, name, points, width, at, time, col=BLUE, trail=0.7, spin=500, life=0.25, ease="Quad", way="Out", shrink=True):
    """A star that flies along points with a tapered trail and shrinks away."""
    size = star(t, inst, name, points[0], width, at, at + time, trail_kids(name, width * trail, col, life, le=0.5, bright=5, col1=DEEP))
    both(t, at, name, do="path", points=points, time=time, style=ease, dir=way, offset=[0, 0, 0, 0, 90, 0])
    both(t, at, name, do="spin", axis="Z", rate=spin, time=time)
    if shrink:
        both(t, at + time * 0.55, name, do="tween", prop="Size", to=[v * 0.1 for v in size], time=time * 0.45, style="Quad", dir="In")
    t(at, do="set", target=f"{name}.Trail", prop="Enabled", value=True)
    t(at + time, do="set", target=f"{name}.Trail", prop="Enabled", value=False)


def pop(t, inst, name, pos, at, k=1.0, stars=12, streaks=20, dark=True, puffs=6):
    """Cartoon hit: one flash, a painted burst with its dark twin, chunky star bits, streaks, puffs."""
    kids = [
        pe("Flash", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.08), Speed=NR(0), Size=NS((0, 5 * k), (1, 7.5 * k)),
           Color=CS((0, WHITE), (1, CREAM)), LightEmission=1, Brightness=5, ZOffset=4),
        pe("Burst", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.32), Speed=NR(0), Size=NS((0, 3.4 * k), (1, 6.6 * k)),
           Rotation=NR(0, 360), Color=CS((0, WHITE), (0.25, CREAM), (0.6, BLUE), (1, VIOLET)), LightEmission=0, Brightness=9, ZOffset=2),
        pe("Dark", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.36), Speed=NR(0), Size=NS((0, 4.2 * k), (1, 8 * k)),
           Rotation=NR(0, 360), Color=CS((0, NIGHT), (1, NIGHT)), LightEmission=0, Brightness=3, ZOffset=1),
    ]
    inst.append(part(name, list(pos) + [0, 0, 0], [att("A", kids),
        pe("Bits", Texture="sim:impact_star4_2x2", **STAR, Shape=SPHERE, Lifetime=NR(0.35, 0.7), Speed=NR(9 * k, 20 * k), Drag=3,
           Acceleration=V3(0, -14, 0), Rotation=NR(0, 360), RotSpeed=NR(-260, 260), Size=NS((0, 1.1 * k, 0.3 * k), (0.6, 0.8 * k, 0.2 * k), (1, 0)),
           Color=CS((0, WHITE), (0.3, CREAM), (1, BLUE)), LightEmission=0.6, Brightness=5, ZOffset=3),
        pe("Streaks", Texture="sim:spark_needle", **PAR, Rotation=NR(90, 90), Shape=SPHERE, Lifetime=NR(0.16, 0.32), Speed=NR(24 * k, 42 * k), Drag=4,
           Size=NS((0, 1.0 * k, 0.3 * k), (1, 0.1)), Squash=NS((0, 1.4), (1, 1.4)), Color=CS((0, WHITE), (1, BLUE)), LightEmission=1, Brightness=5),
        pe("Puffs", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, ShapeStyle=SURFACE, Lifetime=NR(0.35, 0.6), Speed=NR(7 * k, 12 * k), Drag=4,
           Size=NS((0, 0.8 * k), (1, 2.2 * k)), Rotation=NR(0, 360), Color=CS((0, (0.8, 0.78, 1.0)), (1, (0.42, 0.36, 0.75))),
           Transparency=NS((0, 0.3), (0.6, 0.55), (1, 1)), LightEmission=0, LightInfluence=0.1, Brightness=4)],
        size=(k, k, k), shape="Ball"))
    for child, n in (("A.Flash", 1), ("A.Burst", 1), ("A.Dark", 1 if dark else 0), ("Bits", stars), ("Streaks", streaks), ("Puffs", puffs)):
        if n:
            t.emit(at, f"{name}.{child}", n)


def floor_ring(t, inst, name, pos, at, width, col=BLUE, life=0.45, second=True):
    """Painted shock ring lying on the floor."""
    kids = [pe("Ring", Texture="sim:ring_paint_4x4", **FB4, **PERP, Lifetime=NR(life), Size=NS((0, width * 0.25), (1, width)),
               Color=CS((0, WHITE), (0.25, CREAM), (1, col)), LightEmission=0.5, Brightness=7, ZOffset=0.3),
            pe("Ring2", Texture="sim:ring_cel_4x4", **FB4, **PERP, Lifetime=NR(life * 1.3), Size=NS((0, width * 0.15), (1, width * 0.7)),
               Color=CS((0, BLUE), (1, VIOLET)), LightEmission=0.2, Brightness=7, ZOffset=0.2)]
    inst.append(part(name, list(pos) + [0, 0, 0], [att("A", kids)], size=(1, 0.1, 1)))
    t.emit(at, f"{name}.A.Ring", 1)
    if second:
        t.emit(at + 0.07, f"{name}.A.Ring2", 1)


def facing_ring(t, inst, name, pos, at, width, life=0.35, face="Front"):
    """Painted ring standing up, facing along Z."""
    inst.append(part(name, list(pos) + [0, 0, 0], [att("A", [
        pe("Ring", Texture="sim:ring_paint_4x4", **FB4, Orientation=E("ParticleOrientation.VelocityPerpendicular"), EmissionDirection=E(f"NormalId.{face}"),
           Speed=NR(0.01), Lifetime=NR(life), Size=NS((0, width * 0.25), (1, width)), Color=CS((0, WHITE), (0.3, CREAM), (1, BLUE)),
           LightEmission=0.5, Brightness=7, ZOffset=0.4)])]))
    t.emit(at, f"{name}.A.Ring", 1)


def twinkle(name, pos, size, rate, life=(0.7, 1.3), width=0.9, rise=2):
    """Little four-point stars that swell and shrink. Stream '<name>.Up'."""
    return part(name, list(pos) + [0, 0, 0], [pe(
        "Up", Texture="sim:impact_star4_2x2", **STAR, Shape=SPHERE, Rate=rate, Enabled=False, Lifetime=NR(*life), Speed=NR(0.4, 1.6), Acceleration=V3(0, rise, 0),
        Rotation=NR(-20, 20), RotSpeed=NR(-60, 60), Size=NS((0, 0), (0.25, width, width * 0.35), (0.5, width * 0.5, width * 0.2), (0.7, width * 0.9, width * 0.3), (1, 0)),
        Color=CS((0, CREAM), (1, BLUE)), LightEmission=0.7, Brightness=5)], size=size, shape="Ball")


def nebula(name, pos, size, width, bright=2.2, clear=0.72, life=(0.9, 1.5)):
    """Soft violet star cloud. Emit or stream '<name>.Cloud'."""
    return part(name, list(pos) + [0, 0, 0], [
        pe("Cloud", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, Lifetime=NR(*life), Speed=NR(1, 4), Drag=2, Rotation=NR(0, 360), RotSpeed=NR(-30, 30),
           Size=NS((0, width * 0.5), (1, width)), Color=CS((0, (0.5, 0.55, 1.0)), (1, VIOLET)), Transparency=NS((0, 1), (0.2, clear), (0.7, clear + 0.08), (1, 1)),
           LightEmission=0.3, LightInfluence=0, Brightness=bright, ZOffset=-1),
        pe("Mist", Texture="sim:glow_soft", Shape=SPHERE, Lifetime=NR(*life), Speed=NR(0.5, 2), Size=NS((0, width), (1, width * 1.4)),
           Color=CS((0, BLUE), (1, VIOLET)), Transparency=NS((0, 1), (0.25, 0.8), (1, 1)), LightEmission=0.6, Brightness=1.4, ZOffset=-2)], size=size, shape="Ball")


def gather(name, pos, radius, bright=6):
    """Streaks pulled in to one point. Stream '<name>.Pull'."""
    return part(name, list(pos) + [0, 0, 0], [pe(
        "Pull", Texture="sim:spark_needle", **PAR, Rotation=NR(90, 90), Shape=SPHERE, ShapeStyle=SURFACE, ShapeInOut=E("ParticleEmitterShapeInOut.Inward"), Lifetime=NR(0.22, 0.34),
        Speed=NR(radius * 2.2, radius * 3), Size=NS((0, 0.2), (0.4, 0.9, 0.3), (1, 0.1)), Color=CS((0, BLUE), (1, CREAM)), LightEmission=1, Brightness=bright)],
        size=(radius * 2,) * 3, shape="Ball")


def tongues(name, pos, width, height, rate_life=(0.25, 0.5), inner=(0.1, 0.3, 1.0), outer=DEEP, bright=3):
    """Pointed flames standing on a ring. Stream '<name>.Fire'."""
    return part(name, list(pos) + [0, 0, 0], [pe(
        "Fire", Texture="sim:flame_tongue", Shape=CYLINDER, ShapeStyle=SURFACE, Orientation=E("ParticleOrientation.FacingCameraWorldUp"),
        Lifetime=NR(*rate_life), Speed=NR(0.2, 1), Acceleration=V3(0, 9, 0), Size=NS((0, height * 0.35), (0.3, height, height * 0.25), (1, 0)),
        Squash=NS((0, 0.1), (1, 0.7)), Color=CS((0, inner), (1, outer)), Rotation=NR(-14, 14), Transparency=NS((0, 0.1), (0.6, 0.25), (1, 1)),
        LightEmission=0.4, Brightness=bright, ZOffset=1)], size=(width, 0.3, width))


def lamp(t, inst, name, pos, at, bright=1.5, reach=22, fade=1.0, col=(0.62, 0.66, 1.0)):
    inst.append(part(name, list(pos) + [0, 0, 0], [
        {"class": "PointLight", "name": "L", "props": {"Brightness": 0, "Range": reach, "Color": C3(col), "Shadows": False}}]))
    t(at, do="set", target=f"{name}.L", prop="Brightness", value=bright * 0.45)
    t(at + 0.05, do="tween", target=f"{name}.L", prop="Brightness", to=0, time=fade, style="Quad", dir="In")


def dome(t, inst, name, pos, at, width, time=0.4):
    """Shock dome: energy lines over a see-through shell."""
    inst.append(mesh(name, "dome", list(pos) + [0, 0, 0], [2, 1, 2], [sa("mesh_shock_ring", BLUE, 3.0, (0.7, 0.8, 1.0))]))
    inst.append(mesh(name + "Shell", "dome", list(pos) + [0, 0, 0], [2, 1, 2], material="Neon", color=(0.12, 0.2, 0.7)))
    for n, k, tr in ((name, 1.0, 0.1), (name + "Shell", 0.9, 0.6)):
        show(t, at, n, tr)
        t(at, do="tween", target=n, prop="Size", to=[width * k, width * 0.45 * k, width * k], time=time, style="Quart", dir="Out")
        t(at + time * 0.25, do="tween", target=n, prop="Transparency", to=1, time=time * 0.75, style="Quad", dir="In")


def pillar(t, inst, name, pos, at, width, height, hold):
    """Light pillar: born thin, swells, collapses."""
    inst.append(part(name + "0", [pos[0], pos[1], pos[2], 0, 0, 90], [att("A", [])]))
    inst.append(part(name + "1", [pos[0], pos[1] + height, pos[2], 0, 0, 90], [att("A", [])]))
    for nm, w, col, le, br in ((name + "Out", width, VIOLET, 0.3, 4), (name + "Mid", width * 0.65, BLUE, 0.4, 5), (name + "Core", width * 0.26, CREAM, 1.0, 5)):
        b = beam(nm, name + "0.A", name + "1.A", w, col, le=le, bright=br, speed=4)
        b["props"]["Width1"] = 0.1
        inst.append(b)
        t(at, do="set", target=nm, prop="Enabled", value=True)
        t(at, do="tween", target=nm, prop="Width0", from_=0.2, to=w, time=0.1, style="Quad", dir="Out")
        t(at, do="tween", target=nm, prop="Width1", from_=0.1, to=w * 0.45, time=0.14, style="Quad", dir="Out")
        t(at + hold, do="tween", target=nm, prop="Width0", to=0, time=0.4, style="Quad", dir="In")
        t(at + hold, do="tween", target=nm, prop="Width1", to=0, time=0.4, style="Quad", dir="In")
        t(at + hold + 0.42, do="set", target=nm, prop="Enabled", value=False)


def ring_points(centre, radius, turns, start=0.0, rise=0.0, tilt=0.0, end_radius=None, steps=20):
    """Points of a (tilted, rising, closing) spiral for a path."""
    n = max(4, int(abs(turns) * steps))
    out = []
    for i in range(n + 1):
        u = i / n
        a = math.radians(start) + u * turns * 2 * math.pi
        r = radius + ((end_radius if end_radius is not None else radius) - radius) * u
        x, z = math.cos(a) * r, math.sin(a) * r
        out.append([round(centre[0] + x, 3), round(centre[1] + rise * u + x * math.sin(math.radians(tilt)), 3), round(centre[2] + z, 3)])
    return out


def comet(t, inst, name, points, at, time, width, col=BLUE, col1=DEEP, life=0.35, ease="Linear", way="In", head=True, bright=5):
    """An unseen carrier with a ribbon trail and a hot head."""
    kids = trail_kids(name, width, col, life, le=0.4, bright=bright, col1=col1)
    if head:
        kids.append(att("H", [pe("Head", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.08), Speed=NR(0), LockedToPart=True,
                                 Size=NS((0, width * 1.6), (1, width * 1.2)), Color=CS((0, WHITE), (1, CREAM)), LightEmission=1, Brightness=4)]))
        t.stream(at, f"{name}.H.Head", 30, time)
    inst.append(part(name, points[0] + [0, 0, 0], kids, size=(0.2, 0.2, 0.2)))
    t(at, do="path", target=name, points=points, time=time, style=ease, dir=way, offset=[0, 0, 0, 0, 0, 0])
    t(at, do="set", target=f"{name}.Trail", prop="Enabled", value=True)
    t(at + time, do="set", target=f"{name}.Trail", prop="Enabled", value=False)


def node(t, inst, name, pos, at, end, width=0.3):
    """One star of a constellation."""
    d = {"class": "Part", "name": name, "Shape": "Ball", "CFrame": list(pos) + [0, 0, 0], "Size": [0.05] * 3, "Transparency": 1, "Color": [0.5, 0.75, 1.0],
         "Material": "Neon", "children": [att("A", [pe("Tw", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.3), Speed=NR(0), LockedToPart=True,
                                                         Size=NS((0, width * 2), (0.5, width * 5), (1, width * 2)), Color=CS((0, CREAM), (1, BLUE)),
                                                         Transparency=NS((0, 0.4), (0.5, 0), (1, 0.6)), LightEmission=1, Brightness=4)])]}
    inst.append(d)
    show(t, at, name, 0)
    t(at, do="tween", target=name, prop="Size", from_=[0.05] * 3, to=[width] * 3, time=0.15, style="Back", dir="Out")
    t.stream(at, f"{name}.A.Tw", 6, end - at)
    show(t, end, name, 1)


def link(t, inst, name, a, b, at, end, width=0.22):
    """A thin line of light between two nodes."""
    d = beam(name, f"{a}.A", f"{b}.A", width, BLUE, le=0.8, bright=5, speed=2, tr=0.1)
    d["props"]["Width0"] = d["props"]["Width1"] = 0
    d["props"]["Transparency"] = NS((0, 0.1), (1, 0.1))
    inst.append(d)
    t(at, do="set", target=name, prop="Enabled", value=True)
    for w in ("Width0", "Width1"):
        t(at, do="tween", target=name, prop=w, from_=0, to=width, time=0.12, style="Quad", dir="Out")
        t(end - 0.15, do="tween", target=name, prop=w, to=0, time=0.14, style="Quad", dir="In")
    t(end, do="set", target=name, prop="Enabled", value=False)


def plate(name, i, width, col=GOLD, flat=(1.0, 0.35, 0.8)):
    """A faceted gold or shell piece."""
    size, _ = box_of(ROCKS[i % 5], 1.0)
    k = width / max(size)
    d = mesh(name, ROCKS[i % 5], [0, 0, 0, 0, 0, 0], [size[j] * k * flat[j] for j in range(3)], color=col, material="SmoothPlastic")
    return d


def shard(name, length, col=GOLD):
    """A long pointed gold shard (the star mesh drawn out thin)."""
    return mesh(name, "star5", [0, 0, 0, 0, 0, 0], [length, length * 0.42, length * 0.3], color=col)


def stand_in(height, width, at=(0, 0, 0)):
    """Grey body so the review shows scale. Never exported."""
    return {"class": "Part", "name": "StandIn", "Shape": "Ball", "CFrame": [at[0], at[1] + height / 2, at[2], 0, 0, 0], "Size": [min(height, width)] * 3,
            "Transparency": 0, "Color": [0.3, 0.29, 0.36], "Material": "SmoothPlastic", "children": [], "simOnly": True}


def gild(inst, ev):
    """Give every gold piece a thin Neon skin that repeats all of its moves."""
    gold = {}
    for d in inst:
        if d.get("class") == "MeshPart" and list(d.get("Color", ())) == list(GOLD):
            skin = {k: v for k, v in d.items() if k != "children"}
            gold[d["name"]] = {**skin, "name": d["name"] + "Glow", "Material": "Neon", "Color": list(AMBER), "Size": [v * 1.04 for v in d["Size"]], "children": []}
    extra = []
    for e in ev:
        if e.get("target") not in gold or e["do"] == "emit":
            continue
        c = {**e, "target": e["target"] + "Glow"}
        if e.get("prop") == "Size":
            for key in ("to", "from", "from_"):
                if key in c:
                    c[key] = [v * 1.04 for v in c[key]]
        elif e.get("prop") == "Transparency" and e.get("value") == 0:
            c["value"] = 0.7
        extra.append(c)
    inst += gold.values()
    ev += extra


def effect(name, title, duration, inst, t, pos, at, fov=50, loop=False):
    gild(inst, t.ev)
    return {"name": name, "title": f"Drakino {title}", "duration": duration, "seed": 11, "loop": loop,
            "camera": {"pos": pos, "at": at, "fov": fov}, "stage": STAGE, "instances": inst, "timeline": t.ev}


# ---------------------------------------------------------------- cartoon pop
def bonk():
    """Headbutt hit on the target: one chunky star pops out of the burst."""
    t, inst, at = TL(), [grade()], [0, 3, 0]
    pop(t, inst, "Hit", at, 0, 0.85, stars=9, streaks=16)
    facing_ring(t, inst, "Ring", at, 0.02, 7)
    size = star(t, inst, "Big", [0, 3, 0.3], 3.0, 0.0, 0.42, rot=(0, 20, -12))
    both(t, 0, "Big", do="tween", prop="Size", from_=[v * 0.2 for v in size], to=size, time=0.12, style="Back", dir="Out")
    both(t, 0, "Big", do="tween", prop="CFrame", to=[0, 3.5, 0.3, 0, 20, 10], time=0.3, style="Quad", dir="Out")
    both(t, 0.26, "Big", do="tween", prop="Size", to=[v * 0.05 for v in size], time=0.16, style="Back", dir="In")
    for i in range(5):
        a = math.radians(20 + i * 35)
        tip = [math.cos(a) * 3.6, 3 + math.sin(a) * 2.6, 0.4]
        fly(t, inst, f"Mini{i}", [[0, 3, 0.4], [tip[0] * 0.6, 3 + (tip[1] - 3) * 0.75 + 0.5, 0.4], tip], 0.85, 0.03, 0.42, spin=600 if i % 2 else -600)
    t(0, do="shake", amp=0.18, time=0.15, freq=26)
    return effect("Bonk", "Bonk", 0.8, inst, t, [3.5, 4.4, 9], [0, 3, 0])


def paw_star():
    """A glowing paw print with a star in the pad."""
    t, inst = TL(), []
    pads = [("Pad", 0, 0.25, 1.5, 0.0)] + [(f"Toe{i}", x, z, 0.62, 0.03 + i * 0.03) for i, (x, z) in enumerate(((-0.95, -0.7), (-0.35, -1.2), (0.35, -1.2), (0.95, -0.7)))]
    for name, x, z, w, at in pads:
        for nm, k, y, col, mat in ((name + "Rim", 1.22, 0.06, NIGHT, "SmoothPlastic"), (name, 1.0, 0.1, (0.16, 0.22, 0.95), "Neon")):
            inst.append({"class": "Part", "name": nm, "Shape": "Cylinder", "CFrame": [x, y, z, 0, 0, 90], "Size": [0.08, 0.05, 0.05], "Transparency": 1,
                         "Color": list(col), "Material": mat, "children": []})
            show(t, at, nm, 0.05)
            t(at, do="tween", target=nm, prop="Size", from_=[0.08, 0.05, 0.05], to=[0.08, w * k, w * k], time=0.14, style="Back", dir="Out")
            t(0.55 + at, do="tween", target=nm, prop="Size", to=[0.08, 0.05, 0.05], time=0.24, style="Quad", dir="In")
            show(t, 0.8 + at, nm, 1)
    size = star(t, inst, "Star", [0, 0.28, 0.25], 1.15, 0.05, 0.82, rot=(90, 0, 0))
    both(t, 0.05, "Star", do="tween", prop="Size", from_=[v * 0.1 for v in size], to=size, time=0.18, style="Back", dir="Out")
    both(t, 0.05, "Star", do="tween", prop="CFrame", to=[0, 1.2, 0.25, 125, 0, 0], time=0.7, style="Quad", dir="Out")
    both(t, 0.55, "Star", do="tween", prop="Size", to=[v * 0.05 for v in size], time=0.26, style="Back", dir="In")
    floor_ring(t, inst, "Ring", [0, 0.15, 0], 0, 5, life=0.35, second=False)
    inst.append(twinkle("Twinkle", [0, 0.5, 0], (2, 0.6, 2), 0, life=(0.3, 0.6), width=0.6, rise=5))
    t.emit(0.04, "Twinkle.Up", 6)
    return effect("PawStar", "Paw Star", 1.0, inst, t, [1.6, 3.8, 4.2], [0, 0.4, 0])


def wing_stars():
    """Loop: chunky stars wink in the wing skin over a faint star cloud. One part per wing."""
    t, inst = TL(), []
    for side, x in (("L", -3.4), ("R", 3.4)):
        w = twinkle(f"Wing{side}", [x, 4, 0], (4.4, 2.6, 0.5), 9, life=(0.8, 1.5), width=1.0, rise=0.4)
        w.pop("Shape", None)
        w["children"][0]["props"]["Shape"] = E("ParticleEmitterShape.Box")
        w["children"].append(pe("Dust", Texture="sim:glow_soft", Shape=E("ParticleEmitterShape.Box"), Lifetime=NR(0.8, 1.4), Speed=NR(0.2, 0.6),
                                Size=NS((0, 0), (0.4, 0.28), (1, 0)), Color=CS((0, WHITE), (1, BLUE)), LightEmission=1, Brightness=5))
        w["children"].append(pe("Cloud", Texture="sim:glow_soft", Shape=E("ParticleEmitterShape.Box"), Lifetime=NR(1.2, 1.8), Speed=NR(0.1, 0.5),
                                Size=NS((0, 2), (1, 3.4)), Color=CS((0, BLUE), (1, VIOLET)),
                                Transparency=NS((0, 1), (0.35, 0.8), (1, 1)), LightEmission=0.6, LightInfluence=0, Brightness=1.4, ZOffset=-1))
        inst.append(w)
        for child, rate in (("Up", 9), ("Dust", 16), ("Cloud", 4)):
            t.stream(0, f"Wing{side}.{child}", rate, 4)
    return effect("WingStars", "Wing Stars", 4.0, inst, t, [1.5, 4.8, 10], [0, 4, 0], loop=True)


def comet_trail():
    """Loop: the tail tip drags a comet ribbon. The path here only stands in for the run."""
    t, inst = TL(), []
    kids = trail_kids("Tail", 1.7, BLUE, 0.45, le=0.3, bright=5, col1=DEEP)
    kids += [
        pe("Flame", Texture="sim:fire_cel_4x4", **FB4, Lifetime=NR(0.2, 0.38), Speed=NR(0.5, 2), Rotation=NR(0, 360), Size=NS((0, 1.2), (0.4, 0.9), (1, 0.1)),
           Color=CS((0, BLUE), (1, DEEP)), LightEmission=0, Brightness=4),
        pe("Stars", Texture="sim:impact_star4_2x2", **STAR, Shape=SPHERE, Lifetime=NR(0.45, 0.8), Speed=NR(1, 4), Acceleration=V3(0, -5, 0), Rotation=NR(0, 360),
           RotSpeed=NR(-200, 200), Size=NS((0, 0), (0.15, 0.95, 0.3), (1, 0)), Color=CS((0, CREAM), (1, BLUE)), LightEmission=0.7, Brightness=5, ZOffset=1),
        att("H", [pe("Head", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.1), Speed=NR(0), LockedToPart=True, Size=NS((0, 1.7), (1, 1.3)),
                     Color=CS((0, WHITE), (1, CREAM)), LightEmission=1, Brightness=4, ZOffset=2)])]
    pts = [[-9 + i * 1.5, 2 + 0.7 * math.sin(i * 1.5), 1.2 * math.cos(i * 0.8)] for i in range(13)]
    inst.append(part("Tail", pts[0] + [0, 0, 0], kids, size=(0.5, 0.5, 0.5)))
    t(0, do="path", target="Tail", points=pts, time=1.1, style="Linear", dir="In", offset=[0, 0, 0, 0, 0, 0])
    t(0, do="set", target="Tail.Trail", prop="Enabled", value=True)
    for child, rate in (("Flame", 60), ("Stars", 24), ("H.Head", 20)):
        t.stream(0, f"Tail.{child}", rate, 1.1)
    t(1.1, do="set", target="Tail.Trail", prop="Enabled", value=False)
    return effect("CometTrail", "Comet Trail", 2.0, inst, t, [0, 4, 12], [0, 2, 0], loop=True)


def happy_burst():
    """A fan of chunky stars leaps up, arcs over and winks out."""
    t, inst = TL(), [grade(), stand_in(3.4, 3.4)]
    pop(t, inst, "Pop", [0, 4.4, 0], 0, 0.9, stars=16, streaks=18, puffs=8)
    floor_ring(t, inst, "Ring", [0, 0.2, 0], 0, 11)
    rnd = random.Random(4)
    for i in range(9):
        a = math.radians(12 + i * 19.5)
        r, up, z = rnd.uniform(4.2, 5.6), rnd.uniform(3.4, 5.0), rnd.uniform(-1.6, 1.6)
        end = [math.cos(a) * r, 2.2 + math.sin(a) * up * 0.6, z]
        top = [end[0] * 0.55, 5.0 + math.sin(a) * up, z * 0.5]
        fly(t, inst, f"Star{i}", [[0, 4, 0], top, end], rnd.uniform(0.9, 1.5), i * 0.018, rnd.uniform(0.7, 0.95), col=VIOLET if i % 3 == 0 else BLUE,
            spin=rnd.choice((-420, 420)), ease="Sine")
    inst.append(twinkle("Twinkle", [0, 4.5, 0], (7, 4, 4), 0, life=(0.5, 0.9), width=0.9, rise=-2))
    for at, n in ((0.2, 8), (0.4, 8), (0.6, 6)):
        t.emit(at, "Twinkle.Up", n)
    lamp(t, inst, "Lamp", [0, 4, 1], 0, 1.0, 16, 0.6)
    return effect("HappyBurst", "Happy Burst", 1.6, inst, t, [4.5, 6, 12.5], [0, 4.2, 0])


def shell_burst(t, inst, prefix, centre, at, pieces, stars, k=1.0, seed=3):
    """Shell plates thrown outward, and shooting stars that race out between them."""
    rnd = random.Random(seed)
    for i in range(pieces):
        nm = f"{prefix}Shell{i}"
        p = plate(nm, i, rnd.uniform(0.8, 1.5) * k, SHELL if i % 3 else SKIN, (1.0, 0.3, 0.85))
        a = 2 * math.pi * i / pieces + rnd.uniform(-0.2, 0.2)
        p["CFrame"] = [centre[0] + math.cos(a) * 1.1 * k, centre[1] + rnd.uniform(-1, 1.2) * k, centre[2] + math.sin(a) * 1.1 * k, rnd.uniform(0, 360), rnd.uniform(0, 360), 0]
        size = p["Size"]
        inst.append(p)
        show(t, at, nm, 0)
        sp = rnd.uniform(9, 17) * k
        t(at, do="toss", target=nm, vel=[round(math.cos(a) * sp, 2), round(rnd.uniform(14, 26), 2), round(math.sin(a) * sp, 2)],
          spin=[rnd.uniform(-500, 500), rnd.uniform(-500, 500), rnd.uniform(-500, 500)])
        t(at + 0.85 + rnd.uniform(0, 0.25), do="tween", target=nm, prop="Size", to=[v * 0.05 for v in size], time=0.3, style="Back", dir="In")
        show(t, at + 1.42, nm, 1)
    for i in range(stars):
        a = 2 * math.pi * i / stars + 0.3
        r, h = rnd.uniform(7, 10) * k, rnd.uniform(3, 6.5) * k
        end = [centre[0] + math.cos(a) * r, max(0.6, centre[1] + h * 0.3), centre[2] + math.sin(a) * r]
        top = [centre[0] + math.cos(a) * r * 0.55, centre[1] + h, centre[2] + math.sin(a) * r * 0.55]
        fly(t, inst, f"{prefix}Shoot{i}", [list(centre), top, end], rnd.uniform(0.9, 1.4) * k, at + 0.02 + (i % 4) * 0.03, rnd.uniform(0.6, 0.85),
            col=VIOLET if i % 3 == 0 else BLUE, trail=0.9, life=0.3)


def egg_hatch():
    """The shell bursts, the pieces tumble and shooting stars race out."""
    t, inst, c = TL(), [grade()], [0, 2.2, 0]
    pop(t, inst, "Pop", c, 0, 1.25, stars=20, streaks=28, puffs=12)
    floor_ring(t, inst, "Ring", [0, 0.2, 0], 0, 16)
    dome(t, inst, "Dome", [0, 0.1, 0], 0, 12, 0.35)
    shell_burst(t, inst, "H", c, 0, 14, 9)
    inst.append(nebula("Cloud", c, (3, 2, 3), 5))
    t.emit(0.05, "Cloud.Cloud", 8)
    t.emit(0.05, "Cloud.Mist", 3)
    inst.append(twinkle("Twinkle", c, (6, 3, 6), 0, width=0.9))
    t.stream(0.2, "Twinkle.Up", 26, 0.9)
    lamp(t, inst, "Lamp", [0, 3, 0], 0, 1.4, 20, 0.9)
    t.flash(0, frames=2, value=0.2)
    t(0, do="shake", amp=0.25, time=0.25, freq=24)
    return effect("EggHatch", "Egg Hatch", 2.2, inst, t, [6, 7, 14], [0, 3, 0])


# ---------------------------------------------------------------- anime cosmic
def black_core(t, inst, name, pos, at, end, width):
    """A black ball with a bright rim: the look of the dark-core reference."""
    inst.append({"class": "Part", "name": name, "Shape": "Ball", "CFrame": list(pos) + [0, 0, 0], "Size": [0.1] * 3, "Transparency": 1, "Color": [0.01, 0.0, 0.03],
                 "Material": "SmoothPlastic", "children": [att("A", [
                     pe("Rim", Texture="sim:glow_soft", Lifetime=NR(0.14), Speed=NR(0), LockedToPart=True, Size=NS((0, width * 2.6), (1, width * 2.2)),
                        Color=CS((0, VIOLET), (1, BLUE)), LightEmission=1, Brightness=3, ZOffset=-1),
                     pe("Edge", Texture="sim:sigil_outer", Lifetime=NR(0.2), Speed=NR(0), LockedToPart=True, Rotation=NR(0, 360), RotSpeed=NR(300, 420),
                        Size=NS((0, width * 1.5), (1, width * 1.3)), Color=CS((0, CREAM), (1, VIOLET)), LightEmission=1, Brightness=5, ZOffset=1)])]})
    show(t, at, name, 0)
    t(at, do="tween", target=name, prop="Size", from_=[0.1] * 3, to=[width] * 3, time=0.3, style="Back", dir="Out")
    t.stream(at, f"{name}.A.Rim", 24, end - at)
    t.stream(at, f"{name}.A.Edge", 16, end - at)
    t(end - 0.1, do="tween", target=name, prop="Size", to=[0.05] * 3, time=0.1, style="Quad", dir="In")
    show(t, end, name, 1)


def gravity_up():
    """Stones lift off, rings sink into a black core at the chest, then the power blooms outward."""
    t, inst, chest, go = TL(), [grade()], [0, 3.6, 0], 0.95
    inst += circle(t, "Floor", [0, 0.15, 0], (0, 0, 0), 12, VIOLET, 0.0, go + 0.1, spin=90, emis=2.2)
    black_core(t, inst, "Core", chest, 0.1, go, 1.7)
    # rings shrink as they climb into the chest
    for i in range(4):
        nm, at = f"Sink{i}", 0.1 + i * 0.17
        inst.append(mesh(nm, "plane", [0, 0.4, 0, 0, i * 40, 0], [11, 0.05, 11], [sa("sigil_outer", BLUE if i % 2 else VIOLET, 4, BLUE if i % 2 else VIOLET)]))
        show(t, at, nm, 0.05)
        t(at, do="tween", target=nm, prop="Size", from_=[11, 0.05, 11], to=[0.6, 0.05, 0.6], time=0.42, style="Quad", dir="In")
        t(at, do="tween", target=nm, prop="CFrame", to=[0, 3.6, 0, 0, i * 40 + 120, 0], time=0.42, style="Quad", dir="In")
        show(t, at + 0.42, nm, 1)
    rnd = random.Random(8)
    for i in range(11):
        nm, a, r = f"Stone{i}", math.radians(i * 360 / 11 + rnd.uniform(-10, 10)), rnd.uniform(3.6, 5.6)
        p = plate(nm, i, rnd.uniform(0.8, 1.7), ROCK, (1, 1, 1))
        base = [math.cos(a) * r, 0.2, math.sin(a) * r]
        lift = [math.cos(a + 0.5) * r, rnd.uniform(2.4, 5.4), math.sin(a + 0.5) * r]
        p["CFrame"] = base + [rnd.uniform(0, 360), rnd.uniform(0, 360), 0]
        size, at = p["Size"], rnd.uniform(0, 0.2)
        inst.append(p)
        show(t, at, nm, 0)
        t(at, do="tween", target=nm, prop="Size", from_=[v * 0.1 for v in size], to=size, time=0.15, style="Quad", dir="Out")
        t(at, do="path", target=nm, points=[base, [(base[0] + lift[0]) / 2, lift[1] * 0.4, (base[2] + lift[2]) / 2], lift], time=go - 0.25 - at, style="Quad", dir="Out",
          offset=[0, 0, 0, rnd.uniform(0, 360), rnd.uniform(0, 360), 0])
        t(go - 0.22, do="path", target=nm, points=[lift, [math.cos(a + 1.3) * r * 0.6, 4.2, math.sin(a + 1.3) * r * 0.6], chest], time=0.22, style="Quad", dir="In",
          offset=[0, 0, 0, 0, 0, 0])
        t(go - 0.15, do="tween", target=nm, prop="Size", to=[v * 0.15 for v in size], time=0.15, style="Quad", dir="In")
        show(t, go, nm, 1)
    for i in range(3):
        comet(t, inst, f"Rib{i}", ring_points([0, 0.8, 0], 5.4, 1.6, i * 120, 2.8, 8, 0.8), 0.12 + i * 0.05, go - 0.2 - i * 0.05, 1.3, BLUE if i % 2 else VIOLET, life=0.32,
              ease="Quad", head=False)
    inst.append(gather("Pull", chest, 5))
    t.stream(0.2, "Pull.Pull", 70, go - 0.3)
    # release: the boost
    pop(t, inst, "Bloom", chest, go, 1.35, stars=18, streaks=34, puffs=0)
    floor_ring(t, inst, "Ring", [0, 0.25, 0], go, 20)
    dome(t, inst, "Dome", [0, 0.1, 0], go, 14)
    inst.append(tongues("Aura", [0, 2.2, 0], 6.5, 4.0, (0.3, 0.55)))
    t.stream(go, "Aura.Fire", 80, 0.75)
    inst.append(part("Rise", [0, 1, 0, 0, 0, 0], [pe("Up", Texture="sim:spark_needle", **PAR, Rotation=NR(90, 90), Shape=CYLINDER, ShapeStyle=SURFACE, EmissionDirection=E("NormalId.Top"),
        Lifetime=NR(0.3, 0.6), Speed=NR(12, 24), Size=NS((0, 0.2), (0.3, 1.2, 0.4), (1, 0)), Squash=NS((0, 1.6), (1, 1.6)), Color=CS((0, CREAM), (1, BLUE)),
        LightEmission=1, Brightness=5)], size=(6, 0.4, 6)))
    t.stream(go, "Rise.Up", 60, 0.7)
    inst.append(twinkle("Twinkle", chest, (6, 5, 6), 0))
    t.stream(go + 0.1, "Twinkle.Up", 24, 0.8)
    lamp(t, inst, "Lamp", chest, go, 1.6, 22, 0.8)
    t.flash(go, frames=2, value=0.2)
    t(go, do="shake", amp=0.3, time=0.3, freq=24)
    return effect("GravityUp", "Gravity Up", 2.6, inst, t, [6.5, 7.5, 13], [0, 3, 0])


def halo(t, inst, prefix, centre, at, end, radius, count, step=0.0, width=1.6):
    """Gold shards that fly in, lock into a standing ring with a click of light, and later burst away."""
    rnd = random.Random(2)
    for i in range(count):
        nm, a = f"{prefix}{i}", 2 * math.pi * i / count + math.pi / 2
        p = shard(nm, width)
        away = [centre[0] + math.cos(a) * radius * 2.4, centre[1] + math.sin(a) * radius * 2.0 + 0.5, centre[2] + rnd.uniform(-3, 3)]
        home = [centre[0] + math.cos(a) * radius, centre[1] + math.sin(a) * radius, centre[2], 0, 0, math.degrees(a)]
        p["CFrame"] = away + [rnd.uniform(0, 360), rnd.uniform(0, 360), 0]
        p["children"] = [att("A", [pe("Click", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.14), Speed=NR(0), Size=NS((0, width * 1.2), (1, width * 2.6)),
                                      Color=CS((0, WHITE), (1, CREAM)), LightEmission=1, Brightness=5, ZOffset=2)])]
        inst.append(p)
        ta, size = at + i * step, p["Size"]
        show(t, ta, nm, 0)
        t(ta, do="tween", target=nm, prop="Size", from_=[v * 0.1 for v in size], to=size, time=0.12, style="Quad", dir="Out")
        t(ta, do="tween", target=nm, prop="CFrame", to=home, time=0.24, style="Back", dir="Out")
        t.emit(ta + 0.2, f"{nm}.A.Click", 1)
        t(end - 0.18, do="tween", target=nm, prop="Size", to=[v * 0.05 for v in size], time=0.18, style="Back", dir="In")
        show(t, end, nm, 1)


def ultimate():
    """Halo opens like a camera, stars plot the line to the target, then the constellation beam fires."""
    t, inst = TL(), [grade()]
    mouth, foe, fire, stop = [0, 5, -2], [0, 3, -20], 0.73, 1.6
    halo(t, inst, "Iris", [0, 5.6, 0.6], 0.0, stop + 0.25, 2.7, 10, 0.025, 2.0)
    for i in range(10):  # the ring snaps wide as it fires
        a = 2 * math.pi * i / 10 + math.pi / 2
        t(fire - 0.06, do="tween", target=f"Iris{i}", prop="CFrame", to=[math.cos(a + 0.5) * 3.6, 5.6 + math.sin(a + 0.5) * 3.6, 0.2, 0, 0, math.degrees(a + 0.5)],
          time=0.14, style="Back", dir="Out")
    # stars plot the shot
    rnd, names = random.Random(5), []
    for i in range(7):
        u = (i + 0.6) / 7
        pos = [rnd.uniform(-1.6, 1.6), mouth[1] + (foe[1] - mouth[1]) * u + rnd.uniform(-1.1, 1.4), mouth[2] + (foe[2] - mouth[2]) * u]
        at = 0.2 + i * 0.06
        node(t, inst, f"N{i}", pos, at, stop, 0.42)
        if names:
            link(t, inst, f"L{i}", names[-1], f"N{i}", at + 0.03, stop, 0.3)
        names.append(f"N{i}")
    # charge at the mouth: black core, streaks in
    black_core(t, inst, "Core", mouth, 0.12, fire, 1.5)
    inst.append(gather("Pull", mouth, 4.5))
    t.stream(0.12, "Pull.Pull", 90, fire - 0.2)
    # the beam: starts from a ball of light, three layers, ribbons wound round it
    inst.append(part("Muzzle", mouth + [0, 0, 0], [att("A", [
        pe("Ball", Texture="sim:glow_soft", Lifetime=NR(0.1), Speed=NR(0), Size=NS((0, 6.5), (1, 5.5)), Color=CS((0, CREAM), (1, BLUE)), LightEmission=1, Brightness=2.2, ZOffset=2),
        pe("Flare", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.08), Speed=NR(0), Size=NS((0, 6), (1, 8)), Color=CS((0, WHITE), (1, CREAM)), LightEmission=1,
           Brightness=3, ZOffset=3)])]))
    t.stream(fire, "Muzzle.A.Ball", 26, stop - fire)
    t.stream(fire, "Muzzle.A.Flare", 18, stop - fire)
    inst.append(part("B0", mouth + [0, 90, 0], [att("A", [])]))
    inst.append(part("B1", mouth + [0, 90, 0], [att("A", [])]))
    t(fire, do="tween", target="B1", prop="CFrame", to=foe + [0, 90, 0], time=0.08, style="Linear", dir="In")
    for nm, w, col, le, br, tex, z in (("BeamDark", 6.0, NIGHT, 0, 3, "beam_paint", -1), ("BeamOut", 5.0, DEEP, 0.2, 5, "beam_paint", 0),
                                       ("BeamMid", 3.4, BLUE, 0.4, 6, "beam_energy", 0.5), ("BeamCore", 1.3, CREAM, 1.0, 6, "beam_energy", 1)):
        inst.append(beam(nm, "B0.A", "B1.A", w, col, tex=tex, le=le, bright=br, speed=6, z=z))
        t(fire, do="set", target=nm, prop="Enabled", value=True)
        t(fire, do="tween", target=nm, prop="Width0", from_=0.1, to=w * 0.5, time=0.08, style="Back", dir="Out")
        t(fire, do="tween", target=nm, prop="Width1", from_=0.1, to=w, time=0.12, style="Back", dir="Out")
        t(stop - 0.2, do="tween", target=nm, prop="Width0", to=0, time=0.2, style="Quad", dir="In")
        t(stop - 0.2, do="tween", target=nm, prop="Width1", to=0, time=0.24, style="Quad", dir="In")
        t(stop + 0.05, do="set", target=nm, prop="Enabled", value=False)
    for i in range(4):
        pts = []
        for j in range(15):
            u, a = j / 14, j / 14 * 4 * math.pi + i * math.pi
            r = 0.6 + 1.9 * math.sin(min(1, u * 1.4) * math.pi / 2)
            pts.append([round(math.cos(a) * r, 3), round(mouth[1] + (foe[1] - mouth[1]) * u + math.sin(a) * r, 3), round(mouth[2] + (foe[2] - mouth[2]) * u, 3)])
        comet(t, inst, f"Coil{i}", pts, fire + 0.02 + (i // 2) * 0.36, 0.38, 0.9, VIOLET if i % 2 else CREAM, life=0.24, head=False)
    # where it lands
    hit = fire + 0.08
    pop(t, inst, "Hit", foe, hit, 1.9, stars=26, streaks=44, puffs=10)
    inst.append(part("Grind", foe + [0, 0, 0], [
        att("A", [pe("Burst", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.24), Speed=NR(0), Size=NS((0, 6), (1, 10)), Rotation=NR(0, 360),
                     Color=CS((0, WHITE), (0.35, CREAM), (1, BLUE)), LightEmission=0, Brightness=9, ZOffset=2)]),
        pe("Spray", Texture="sim:spark_needle", **PAR, Rotation=NR(90, 90), Shape=SPHERE, Lifetime=NR(0.2, 0.4), Speed=NR(24, 48), Drag=3, Size=NS((0, 1.6, 0.5), (1, 0.1)),
           Squash=NS((0, 1.5), (1, 1.5)), Color=CS((0, WHITE), (1, BLUE)), LightEmission=1, Brightness=5)], size=(2, 2, 2), shape="Ball"))
    t.stream(hit + 0.1, "Grind.A.Burst", 9, stop - hit - 0.15)
    t.stream(hit, "Grind.Spray", 70, stop - hit)
    inst.append(crater(t, "Crater", [0, 0, foe[2]], 4.6, hit, tint=ROCK, sink_at=2.3))
    inst[-1]["children"][0]["props"].update(AlphaMode=E("AlphaMode.Overlay"), EmissiveStrength=0.3, EmissiveTint=C3((0.4, 0.5, 1.0)))
    rocks = debris(t, "Chunk", [0, 1, foe[2]], 9, hit, scale=(0.5, 1.0), speed=(10, 20), up=(20, 36), tint=ROCK, seed=5, sink_at=2.1)
    for r in rocks:
        r["children"][0]["props"].update(AlphaMode=E("AlphaMode.Overlay"), EmissiveStrength=0.25, EmissiveTint=C3((0.4, 0.5, 1.0)))
    inst += rocks
    floor_ring(t, inst, "Ring", [0, 0.3, foe[2]], hit, 24)
    dome(t, inst, "Dome", [0, 0.1, foe[2]], hit, 17)
    inst.append(tongues("Burn", [0, 2.0, foe[2]], 8, 3.6))
    t.stream(hit + 0.1, "Burn.Fire", 80, 1.1)
    pop(t, inst, "Last", foe, stop, 1.5, stars=20, streaks=26, puffs=0)
    inst.append(twinkle("Twinkle", [0, 3, -13], (6, 4, 16), 0, width=1.1))
    t.stream(stop - 0.2, "Twinkle.Up", 44, 0.9)
    lamp(t, inst, "LampA", mouth, fire, 1.4, 20, 1.0)
    lamp(t, inst, "LampB", [0, 4, foe[2]], hit, 1.8, 26, 1.3)
    t.flash(fire, frames=2, value=0.25)
    t(fire, do="shake", amp=0.45, time=stop - fire, freq=24)
    t(fire, do="fov", by=8, i=0.06, o=0.5)
    return effect("Ultimate", "Ultimate", 3.2, inst, t, [16, 8, 4.5], [0, 3.8, -9.5], 58)


# a dragon drawn in stars, seen from the side: x, y in studs round the egg
DRAGON = [(-5.2, 1.4), (-4.0, 0.3), (-2.6, 0.2), (-1.2, 0.9), (1.0, 1.4), (2.0, 2.7), (3.0, 3.7), (4.3, 3.2), (2.5, 4.9), (0.0, 3.6), (-1.6, 5.4), (-3.6, 3.4),
          (1.4, -0.6), (-1.5, -0.9)]
JOINS = [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (6, 8), (4, 9), (9, 10), (10, 11), (11, 3), (4, 12), (3, 13)]


def evolve_baby():
    """Three hops, the cracks join into a dragon of stars, it folds into the egg, and the shell bursts."""
    t, inst, c, burst = TL(), [grade(), stand_in(3.4, 3.4)], [0, 2.2, 0], 1.0
    for i, at in enumerate((0.12, 0.4, 0.68)):  # the hops
        floor_ring(t, inst, f"Hop{i}", [0, 0.2, 0], at, 6 + i * 2.5, life=0.35, second=False)
    inst.append(mesh("Cracks", "plane", [0, 0.2, 0, 0, 0, 0], [9, 0.05, 9], [sa("crack_glow", BLUE, 4, BLUE)]))
    show(t, 0.12, "Cracks", 0.05)
    t(0.12, do="tween", target="Cracks", prop="Size", from_=[3, 0.05, 3], to=[13, 0.05, 13], time=0.8, style="Quad", dir="Out")
    t(1.5, do="tween", target="Cracks", prop="Transparency", to=1, time=0.6, style="Sine", dir="In")
    # the constellation behind the egg
    first = {}
    for i, (x, y) in enumerate(DRAGON):
        at = 0.08 + i * 0.035
        first[i] = at
        node(t, inst, f"D{i}", [x, y + 2.6, -2.2], at, burst, 0.36)
        t(burst - 0.16, do="tween", target=f"D{i}", prop="CFrame", to=c + [0, 0, 0], time=0.16, style="Quad", dir="In")
    for i, (a, b) in enumerate(JOINS):
        link(t, inst, f"J{i}", f"D{a}", f"D{b}", max(first[a], first[b]) + 0.03, burst, 0.24)
    for i in range(3):  # the egg's ring spins until it blurs
        comet(t, inst, f"Spin{i}", ring_points(c, 2.6, 3.2, i * 120, 0.6, 14, 2.0), 0.1, burst - 0.12, 0.7, CREAM if i == 0 else VIOLET, life=0.3, ease="Quad", head=False)
    inst.append(gather("Pull", c, 4.5))
    t.stream(0.45, "Pull.Pull", 60, 0.45)
    pop(t, inst, "Pop", c, burst, 1.7, stars=24, streaks=36, puffs=12)
    floor_ring(t, inst, "Ring", [0, 0.25, 0], burst, 22)
    dome(t, inst, "Dome", [0, 0.1, 0], burst, 16)
    shell_burst(t, inst, "E", c, burst, 14, 11, 1.1)
    inst.append(nebula("Cloud", c, (4, 3, 4), 6.5))
    t.emit(burst + 0.04, "Cloud.Cloud", 10)
    t.emit(burst + 0.04, "Cloud.Mist", 3)
    inst.append(twinkle("Twinkle", [0, 3, 0], (9, 5, 8), 0, width=1.0))
    t.stream(burst + 0.2, "Twinkle.Up", 32, 1.0)
    lamp(t, inst, "Lamp", [0, 4, 1], burst, 1.7, 24, 1.1)
    t.flash(burst, frames=3, value=0.3)
    t(burst, do="shake", amp=0.4, time=0.35, freq=24)
    return effect("EvolveEggToBaby", "Evolve: Egg to Baby", 3.0, inst, t, [4.5, 6.5, 15], [0, 3.8, 0])


def evolve_grown():
    """It chases its tail into a comet ring, blue dust blasts out, and gold armour flies in and clicks on."""
    t, inst, c, swap = TL(), [grade(), stand_in(4.6, 4.6)], [0, 2.6, 0], 1.0
    for i in range(3):
        comet(t, inst, f"Ring{i}", ring_points([0, 1.4, 0], 5.0, 3.6, i * 120, 1.2, (-7, 0, 7)[i], 3.6), 0.0, swap, (2.0, 1.5, 1.1)[i], (BLUE, VIOLET, CREAM)[i], life=0.42,
              ease="Quad", bright=5)
    inst.append(part("Dust", [0, 0.5, 0, 0, 0, 0], [pe("Kick", Texture="sim:smoke_wisp_4x4", **FB4, Shape=CYLINDER, ShapeStyle=SURFACE, Lifetime=NR(0.4, 0.7), Speed=NR(4, 9),
        Drag=3, Size=NS((0, 0.8), (1, 2.4)), Rotation=NR(0, 360), Color=CS((0, (0.6, 0.65, 1.0)), (1, (0.35, 0.3, 0.7))), Transparency=NS((0, 0.45), (1, 1)),
        LightEmission=0, LightInfluence=0.1, Brightness=3.5)], size=(8, 0.4, 8)))
    t.stream(0.15, "Dust.Kick", 26, 0.8)
    inst.append(gather("Pull", c, 6))
    t.stream(0.55, "Pull.Pull", 70, 0.38)
    # blast of blue dust
    pop(t, inst, "Pop", c, swap, 2.0, stars=20, streaks=44, puffs=0)
    dome(t, inst, "Dome", [0, 0.1, 0], swap, 20)
    floor_ring(t, inst, "Shock", [0, 0.25, 0], swap, 28)
    inst.append(part("Blast", c + [0, 0, 0], [pe("Dust", Texture="sim:smoke_wisp_4x4", **FB4, Shape=SPHERE, ShapeStyle=SURFACE, Lifetime=NR(0.7, 1.2), Speed=NR(17, 23), Drag=4,
        Size=NS((0, 2.0), (0.3, 4.2), (1, 5.5)), Rotation=NR(0, 360), RotSpeed=NR(-40, 40), Color=CS((0, (0.6, 0.8, 1.0)), (0.4, BLUE), (1, DEEP)),
        Transparency=NS((0, 0.15), (0.5, 0.6), (1, 1)), LightEmission=0, LightInfluence=0, Brightness=3.5)], size=(2, 2, 2), shape="Ball"))
    t.emit(swap, "Blast.Dust", 60)
    # armour: chest, shoulders, bracers, brow
    homes = [(0, 2.6, 2.3, 1.7), (-1.9, 3.7, 1.0, 1.5), (1.9, 3.7, 1.0, 1.5), (-1.7, 1.1, 1.6, 1.1), (1.7, 1.1, 1.6, 1.1), (0, 4.8, 1.0, 1.2)]
    for i, (x, y, z, w) in enumerate(homes):
        nm, at = f"Armour{i}", 1.35 + i * 0.07
        p = plate(nm, 3, w, GOLD, (1.0, 0.5, 0.9))
        p["CFrame"] = [x * 5, y * 1.9 + 1, z * 3.4, 200, 90 * i, 60]
        p["children"] = trail_kids(nm, w * 0.6, GOLD, 0.16, le=0.4, bright=4, col1=CREAM) + [att("A", [
            pe("Click", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.16), Speed=NR(0), Size=NS((0, w * 1.2), (1, w * 3)), Color=CS((0, WHITE), (1, CREAM)),
               LightEmission=1, Brightness=5, ZOffset=3),
            pe("Chips", Texture="sim:spark_needle", **PAR, Rotation=NR(90, 90), SpreadAngle={"Vector2": [180, 180]}, Lifetime=NR(0.15, 0.3), Speed=NR(10, 20), Size=NS((0, 0.7, 0.2), (1, 0)),
               Color=CS((0, WHITE), (1, GOLD)), LightEmission=1, Brightness=5)])]
        inst.append(p)
        size = p["Size"]
        show(t, at, nm, 0)
        t(at, do="set", target=f"{nm}.Trail", prop="Enabled", value=True)
        t(at, do="tween", target=nm, prop="CFrame", to=[x, y, z, 90, 0, 0], time=0.2, style="Quad", dir="In")
        t.emit(at + 0.2, f"{nm}.A.Click", 1)
        t.emit(at + 0.2, f"{nm}.A.Chips", 8)
        t(at + 0.22, do="set", target=f"{nm}.Trail", prop="Enabled", value=False)
        t(2.3, do="tween", target=nm, prop="Size", to=[v * 0.05 for v in size], time=0.2, style="Back", dir="In")
        show(t, 2.5, nm, 1)
    # wings snap open
    snap = 2.0
    for s in (-1, 1):
        for j in range(2):
            pts = [[s * 1.0, 3.2, 0.2], [s * 3.6, 5.8 + j * 1.2, -0.4], [s * (6.4 + j), 4.2 + j * 1.6, -0.8]]
            comet(t, inst, f"Snap{'L' if s < 0 else 'R'}{j}", pts, snap + j * 0.03, 0.2, 1.5 - j * 0.5, BLUE if j else VIOLET, life=0.28, ease="Quad", way="Out", head=False)
    floor_ring(t, inst, "SnapRing", [0, 0.25, 0], snap + 0.08, 14, second=False)
    inst.append(twinkle("Twinkle", [0, 3.4, 0], (10, 5, 8), 0, width=1.0))
    t.stream(swap + 0.3, "Twinkle.Up", 28, 1.3)
    lamp(t, inst, "Lamp", [0, 4, 1], swap, 1.7, 26, 1.1)
    t.flash(swap, frames=3, value=0.3)
    t(swap, do="shake", amp=0.45, time=0.35, freq=24)
    return effect("EvolveBabyToGrown", "Evolve: Baby to Grown", 3.2, inst, t, [6, 8, 16.5], [0, 3.2, 0])


def evolve_apex():
    """One star falls, meets the leap, a pillar rises, a halo locks together and stars fill the floor."""
    t, inst, meet, swap = TL(), [grade(), stand_in(6, 6)], [0, 7.5, 0], 1.0
    sky = [-8, 20, -5]
    size = star(t, inst, "Fall", sky, 4.6, 0.1, swap, trail_kids("Fall", 6.5, BLUE, 0.5, le=0.3, bright=5, col1=DEEP) + [att("A", [
        pe("Flame", Texture="sim:fire_cel_4x4", **FB4, Lifetime=NR(0.3, 0.5), Speed=NR(1, 5), Rotation=NR(0, 360), Size=NS((0, 3.4, 1), (0.4, 2.4, 0.8), (1, 0.2)),
           Color=CS((0, CREAM), (0.12, BLUE), (1, DEEP)), LightEmission=0, Brightness=6)])])
    both(t, 0.1, "Fall", do="tween", prop="Size", from_=[v * 0.1 for v in size], to=size, time=0.25, style="Back", dir="Out")
    both(t, 0.3, "Fall", do="path", points=[sky, meet], time=swap - 0.3, style="Quad", dir="In", offset=[0, 0, 0, 90, 0, 0])
    t(0.3, do="set", target="Fall.Trail", prop="Enabled", value=True)
    t(swap, do="set", target="Fall.Trail", prop="Enabled", value=False)
    t.stream(0.3, "Fall.A.Flame", 110, swap - 0.3)
    inst.append(gather("Pull", meet, 6))
    t.stream(0.5, "Pull.Pull", 60, 0.42)
    # it meets the star
    pop(t, inst, "Pop", meet, swap, 2.4, stars=28, streaks=50, puffs=10)
    dome(t, inst, "Dome", [0, 0.1, 0], swap + 0.05, 24, 0.5)
    floor_ring(t, inst, "Shock", [0, 0.3, 0], swap + 0.05, 32, life=0.55)
    pillar(t, inst, "Pillar", [0, 0.3, 0], swap, 8.5, 30, 0.75)
    for i in range(4):
        comet(t, inst, f"Rib{i}", ring_points([0, 0.8, 0], 7.0, 1.8, i * 90, 13, 0, 2.6), swap + 0.08 + (i % 2) * 0.12, 0.85, 1.5, (BLUE, VIOLET, CREAM, VIOLET)[i], life=0.4,
              ease="Quad", way="Out", head=False)
    inst.append(nebula("Cloud", [0, 6, 0], (8, 6, 6), 8, clear=0.76))
    t.stream(swap + 0.1, "Cloud.Cloud", 12, 1.0)
    t.stream(swap + 0.1, "Cloud.Mist", 4, 1.0)
    # the floor fills with a constellation
    end = 3.3
    inst += circle(t, "Floor", [0, 0.2, 0], (0, 0, 0), 19, BLUE, 1.25, end, spin=24, emis=2.2)
    n = 12
    for i in range(n):
        a, r = 2 * math.pi * i / n, 11.5 if i % 2 else 9.3
        node(t, inst, f"F{i}", [math.cos(a) * r, 0.6, math.sin(a) * r], 1.35 + i * 0.045, end, 0.5)
    for i in range(n):
        link(t, inst, f"FL{i}", f"F{i}", f"F{(i + 1) % n}", 1.42 + (i + 1) * 0.045, end, 0.3)
    halo(t, inst, "Halo", [0, 8.2, -1.2], 1.65, 3.4, 3.2, 12, 0.05, 2.4)
    inst.append(part("HaloGlow", [0, 8.2, -1.6, 0, 0, 0], [att("A", [
        pe("Glow", Texture="sim:glow_soft", Lifetime=NR(0.9), Speed=NR(0), Size=NS((0, 7), (0.2, 12), (1, 8)), Color=CS((0, CREAM), (1, VIOLET)),
           Transparency=NS((0, 1), (0.15, 0.45), (1, 1)), LightEmission=1, Brightness=1.6, ZOffset=-2)])]))
    t.emit(2.42, "HaloGlow.A.Glow", 1)
    facing_ring(t, inst, "HaloRing", [0, 8.2, -1.0], 2.42, 15, 0.45, "Back")
    # the landing
    floor_ring(t, inst, "Land", [0, 0.35, 0], 2.7, 18)
    inst.append(tongues("Rim", [0, 1.9, 0], 9, 3.4))
    t.stream(swap + 0.1, "Rim.Fire", 70, 1.0)
    inst.append(twinkle("Twinkle", [0, 5, 0], (14, 8, 12), 0, width=1.2))
    t.stream(swap + 0.3, "Twinkle.Up", 36, 1.9)
    lamp(t, inst, "Lamp", [0, 6, 1], swap, 1.8, 30, 1.6)
    t.flash(swap, frames=3, value=0.32)
    t(swap, do="shake", amp=0.5, time=0.45, freq=24)
    return effect("EvolveGrownToApex", "Evolve: Grown to Apex", 3.9, inst, t, [10, 10.5, 23], [0, 6, 0], 58)


COLD = (CREAM, BLUE, DEEP)
WHO = "LunarDrakino"


def star_drop():
    import build_star_drop
    return build_star_drop.build()


def paced(build, hit, before, hits=(), k=1.0):
    """hit: old second of the main hit. before: how much longer the part up to it takes. hits glow on afterwards."""
    at = slow.clock(None, hit * 30 + 1, before)
    d = slow.slow(build(), at)
    return slow.afterglow(d, [(at(u), p) for u, p in hits], COLD, k), at(hit)


def move(build, clip, wait, hit, before, hits, stand=(0, 0, 0), camera=None):
    """wait: seconds of the clip that pass before the effect starts (its marker, or 0 when they start together)."""
    d, _ = paced(build, hit, before, hits)
    c, e = pace.seconds(clip), d["duration"] + wait
    return d, slow.cast(d, WHO, [("Apex", clip, 0, c)] + ([("Apex", "Idle", c, e)] if e > c else []), shift=wait, stand=stand, camera=camera)


def loop(build, k, scene=None, **kw):
    d = slow.slow(build(), lambda u: u * k)
    return d, slow.cast(d, WHO, scene(d["duration"]) if scene else [], **kw)


def grow(build, swap, stretch, scenes, k=1.0):
    d, a = paced(build, swap, stretch, [(swap, [0, 0, 0])], k)
    x, y, z = d["camera"]["pos"]
    return d, slow.cast(d, WHO, scenes(a, d["duration"]), camera={"pos": [x, y, -z]})


def cheer():
    d, _ = paced(happy_burst, 0, 1, [(0, [0, 1, 0])], 0.8)
    wait = pace.second("Happy", 12)
    e = d["duration"] + wait
    return d, slow.cast(d, WHO, [("Grown", "Happy", 0, min(2.6, e))] + ([("Grown", "Idle", 2.6, e)] if e > 2.6 else []), shift=wait, camera={"pos": [4.5, 6, -12.5]})


def hatch():
    d, _ = paced(egg_hatch, 0, 1, [(0, [0, 1, 0])], 0.8)
    wait = pace.second("Egg_Hatch", 18)
    return d, slow.cast(d, WHO, [("Egg", "Egg_Hatch", 0, wait), ("Baby", "Idle", wait, d["duration"] + wait)], shift=wait, camera={"pos": [6, 6, -13]})


# how far the head reaches in the headbutt: the target of Bonk stands there
REACH = -min(p[2] for p in json.loads((Path(__file__).resolve().parent / "tracks60/Apex_Ability_Free.json").read_text())["new"]["Mouth"]) + 0.6


SET = {
    "star_drop": lambda: move(star_drop, "Ability_AoE", 0, 0.8, 1.6, [(0.8, [0, 1, 0])], stand=(0, 0, 11), camera={"pos": [21, 11, -14], "at": [0, 4, 3]}),
    "bonk": lambda: move(bonk, "Ability_Free", 0.6, 0, 1, [(0, [0, 1, 0])], stand=(0, 0, REACH), camera={"pos": [12, 5, -4], "at": [0, 3, 2.5]}),
    "paw_star": lambda: loop(paw_star, 1.6),
    "wing_stars": lambda: loop(wing_stars, 1.8, lambda e: [("Apex", "Idle", 0, e)], camera={"pos": [4, 6, -15], "at": [0, 4, 0]}),
    "comet_trail": lambda: loop(comet_trail, 1.35),
    "happy_burst": cheer,
    "egg_hatch": hatch,
    "gravity_up": lambda: move(gravity_up, "Ability_AoE", 0, 0.95, 1.35, [(0.95, [0, 1, 0])], camera={"pos": [8, 8, -17], "at": [0, 3.4, 0]}),
    "ultimate": lambda: move(ultimate, "Ability_Ultimate", 0, 0.73, 2.4 / 0.73, [(0.81, [0, 1, -20]), (1.6, [0, 1, -20])], camera={"pos": [22, 9, 7], "at": [0, 4.2, -8]}),
    "evolve_baby": lambda: grow(evolve_baby, 1.0, 1.9, lambda a, e: [("Egg", "Egg_Wobble", 0, a), ("Baby", "Idle", a, e)], 0.8),
    "evolve_grown": lambda: grow(evolve_grown, 1.0, 1.9, lambda a, e: [("Baby", "Idle", 0, a), ("Grown", "Idle", a, e)]),
    "evolve_apex": lambda: grow(evolve_apex, 1.0, 1.9, lambda a, e: [("Grown", "Idle", 0, a), ("Apex", "Idle", a, e)], 1.2)}

if __name__ == "__main__":
    for key in sys.argv[1:] or SET:
        d, preview = SET[key]()
        write(d, "drakino_" + key)
        write(preview, f"drakino_{key}_preview")
        print(f"   {d['duration']:.1f} s, {len(d['instances'])} parts")
