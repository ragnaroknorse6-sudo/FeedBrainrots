"""Lunar Drakino: Star Drop. A moon star falls, cracks a crater, throws rocks.

Look (picked 2026-12-29): the heavy-meteor references (fiery trail, real crater,
flying rocks, ground glow) in Drakino's blue, purple and cream.
Beats: 0.00 warning circle | 0.15 star appears high | 0.45-0.8 fall |
0.8 impact (flash, burst, crater, rocks, pillar) | 0.9-2.3 glow and embers | 2.3-3.4 gone.
Colours are set by what Studio draws: a Neon star burns out to white there, so each star is a lit
faceted mesh under a thin see-through Neon copy.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path.home() / ".claude/skills/roblox-vfx/sim/effects"))
from fxlib import NR, NS, CS, C3, V3, E, FB4, STAR, PERP, PAR, TL, pe, att, part, mesh, sa, beam, grade, write  # noqa: E402
from fxmore import circle, trail_kids  # noqa: E402
from fxprops import crater, debris, prop  # noqa: E402

WHITE = (1, 1, 1)
CREAM = (1.0, 0.9, 0.62)
BLUE = (0.28, 0.52, 1.0)
VIOLET = (0.56, 0.3, 1.0)
NIGHT = (0.05, 0.03, 0.14)
ROCK = (0.48, 0.44, 0.72)

SKY = [-11.0, 17.0, -6.0]
HIT = [0.0, 1.0, 0.0]
APPEAR, FALL, IMPACT = 0.15, 0.45, 0.8


SKIN, GLOW = (1.0, 0.88, 0.6), (1.0, 0.85, 0.55)
FIRE_IN, FIRE_OUT = (0.1, 0.3, 1.0), (0.3, 0.08, 1.0)


def glow_copy(t, inst, name, size, at, end, fall, points):
    """See-through Neon copy that rides the same path as star `name`."""
    g = name + "Glow"
    inst.append(mesh(g, "star5", points[0] + [0, 0, 0], [v * 1.04 for v in size], material="Neon", color=GLOW, transparency=1))
    t(at, do="set", target=g, prop="Transparency", value=0.65)
    t(fall, do="path", target=g, points=points, time=end - fall, style="Quad", dir="In", offset=[0, 0, 0, 90, 0, 0])
    t(end, do="set", target=g, prop="Transparency", value=1)


def build():
    t = TL()
    inst = [grade()]

    # warning circle on the floor
    inst += circle(t, "Warn", [0, 0.2, 0], (0, 0, 0), 12, BLUE, 0.0, IMPACT, spin=70, emis=2.2)
    inst.append(part("Pull", [0, 0.5, 0, 0, 0, 0], [pe(
        "Motes", Texture="sim:spark_needle", **PAR, Rotation=NR(90, 90), Shape=E("ParticleEmitterShape.Cylinder"),
        ShapeStyle=E("ParticleEmitterShapeStyle.Surface"), Lifetime=NR(0.35, 0.6), Speed=NR(7, 14),
        Size=NS((0, 0.1), (0.3, 0.55), (1, 0)), Color=CS((0, CREAM), (1, BLUE)), LightEmission=1, Brightness=6)],
        size=(11, 0.4, 11)))
    t.stream(0.05, "Pull.Motes", 55, 0.8)

    # the star: a rock core glowing cream, a soft blue shell, a flare, two trails
    core = mesh("Star", "star5", SKY + [0, 0, 0], [6.5, 6.2, 2.4], color=SKIN, transparency=1)
    core["children"] += [att("A", [
        pe("Halo", Texture="sim:glow_soft", Rate=0, Lifetime=NR(0.16), Speed=NR(0), LockedToPart=True,
           Size=NS((0, 9), (1, 7)), Color=CS((0, BLUE), (1, VIOLET)), LightEmission=1, Brightness=1.4, ZOffset=-3),
        pe("Flare", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.1), Transparency=NS((0, 0.8), (1, 0.9)), Speed=NR(0), LockedToPart=True,
           Size=NS((0, 6.5), (1, 8)), Color=CS((0, CREAM), (1, CREAM)), LightEmission=1, Brightness=2, ZOffset=1),
        pe("Flame", Texture="sim:fire_cel_4x4", **FB4, Lifetime=NR(0.35, 0.55), Speed=NR(2, 7), Rotation=NR(0, 360),
           Size=NS((0, 4.6, 1.6), (0.4, 3.0, 1.2), (1, 0.2)), Color=CS((0, CREAM), (0.12, BLUE), (1, VIOLET)), LightEmission=0, Brightness=7),
        pe("Spill", Texture="sim:spark_needle", **PAR, Rotation=NR(90, 90), Shape=E("ParticleEmitterShape.Sphere"), Lifetime=NR(0.2, 0.45),
           Speed=NR(6, 16), Size=NS((0, 0.6), (1, 0)), Color=CS((0, WHITE), (1, BLUE)), LightEmission=1, Brightness=6)])]
    core["children"] += trail_kids("Star", 11.0, BLUE, 0.6, le=0.3, tr0=0.05, bright=5, col1=FIRE_OUT)
    inst.append(core)
    t(APPEAR, do="set", target="Star", prop="Transparency", value=0)
    t.stream(APPEAR, "Star.A.Halo", 30, IMPACT - APPEAR)
    t.stream(APPEAR, "Star.A.Flare", 24, IMPACT - APPEAR)
    t.stream(FALL, "Star.A.Flame", 150, IMPACT - FALL)
    t.stream(FALL, "Star.A.Spill", 70, IMPACT - FALL)
    for c in core["children"]:
        if c.get("class") == "Trail":
            t(FALL, do="set", target=f"Star.{c['name']}", prop="Enabled", value=True)
            t(IMPACT, do="set", target=f"Star.{c['name']}", prop="Enabled", value=False)
    t(FALL, do="path", target="Star", points=[SKY, HIT], time=IMPACT - FALL, style="Quad", dir="In",
      offset=[0, 0, 0, 90, 0, 0])
    t(IMPACT, do="set", target="Star", prop="Transparency", value=1)
    glow_copy(t, inst, "Star", [6.5, 6.2, 2.4], APPEAR, IMPACT, FALL, [SKY, HIT])

    # impact: flash star, painted burst with a dark twin behind, ring, dust, rising pillar
    hit = [
        pe("Flash", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.09), Speed=NR(0), Size=NS((0, 16), (1, 22)),
           Color=CS((0, WHITE), (1, CREAM)), LightEmission=1, Brightness=6, ZOffset=4),
        pe("Burst", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.42), Speed=NR(0), Size=NS((0, 9), (1, 18)),
           Rotation=NR(0, 360), Color=CS((0, WHITE), (0.2, CREAM), (0.5, BLUE), (1, VIOLET)), LightEmission=0,
           Brightness=12, ZOffset=3),
        pe("Shadow", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.5), Speed=NR(0), Size=NS((0, 11), (1, 22)),
           Rotation=NR(0, 360), Color=CS((0, NIGHT), (1, NIGHT)), LightEmission=0, Brightness=3, ZOffset=1),
    ]
    inst.append(part("Hit", [0, 2.2, 0, 0, 0, 0], [att("A", hit),
        pe("Flames", Texture="sim:fire_cel_4x4", **FB4, Shape=E("ParticleEmitterShape.Sphere"), Lifetime=NR(0.35, 0.65),
           Speed=NR(14, 26), Drag=4, Size=NS((0, 2.2), (0.3, 4.2), (1, 0.8)), Rotation=NR(0, 360),
           Color=CS((0, CREAM), (0.35, BLUE), (1, VIOLET)), LightEmission=0, Brightness=10, ZOffset=2),
        pe("Stars", Texture="sim:impact_star4_2x2", **STAR, Shape=E("ParticleEmitterShape.Sphere"), Lifetime=NR(0.6, 1.1),
           Speed=NR(20, 40), Drag=3, Acceleration=V3(0, -16, 0), Rotation=NR(0, 360), RotSpeed=NR(-250, 250),
           Size=NS((0, 2.2, 0.6), (0.7, 1.2, 0.3), (1, 0)), Color=CS((0, WHITE), (0.3, CREAM), (1, BLUE)),
           LightEmission=1, Brightness=5, ZOffset=2),
        pe("Streaks", Texture="sim:spark_needle", **PAR, Rotation=NR(90, 90), Shape=E("ParticleEmitterShape.Sphere"), Lifetime=NR(0.25, 0.55),
           Speed=NR(45, 80), Drag=4, Size=NS((0, 2.0, 0.6), (1, 0.2)), Squash=NS((0, 1.6), (1, 1.6)),
           Color=CS((0, WHITE), (1, BLUE)), LightEmission=1, Brightness=6),
    ], size=(2, 2, 2), shape="Ball"))
    for name in ("Flash", "Burst", "Shadow"):
        t.emit(IMPACT, f"Hit.A.{name}", 1)
    t.emit(IMPACT, "Hit.Flames", 18)
    t.emit(IMPACT, "Hit.Stars", 16)
    t.emit(IMPACT, "Hit.Streaks", 34)

    inst.append(part("Floor", [0, 0.3, 0, 0, 0, 0], [att("A", [
        pe("Ring", Texture="sim:ring_paint_4x4", **FB4, **PERP, Lifetime=NR(0.45), Size=NS((0, 8), (1, 34)),
           Color=CS((0, WHITE), (0.25, CREAM), (1, BLUE)), LightEmission=0.5, Brightness=8, ZOffset=0.3),
        pe("Ring2", Texture="sim:ring_cel_4x4", **FB4, **PERP, Lifetime=NR(0.6), Size=NS((0, 5), (1, 24)),
           Color=CS((0, BLUE), (1, VIOLET)), LightEmission=0.2, Brightness=8, ZOffset=0.2)])],
        size=(1, 0.1, 1)))
    t.emit(IMPACT, "Floor.A.Ring", 1)
    t.emit(IMPACT + 0.08, "Floor.A.Ring2", 1)
    inst.append(part("Dust", [0, 0.8, 0, 0, 0, 0], [pe(
        "Puffs", Texture="sim:smoke_wisp_4x4", **FB4, Shape=E("ParticleEmitterShape.Cylinder"),
        ShapeStyle=E("ParticleEmitterShapeStyle.Surface"), Lifetime=NR(0.9, 1.5), Speed=NR(20, 34), Drag=2.2,
        Size=NS((0, 1.6, 0.4), (1, 3.4, 0.7)), Rotation=NR(0, 360), Color=CS((0, (0.62, 0.58, 0.85)), (1, (0.3, 0.27, 0.5))),
        Transparency=NS((0, 0.55), (0.6, 0.75), (1, 1)), LightEmission=0, LightInfluence=0.2, Brightness=4)],
        size=(5, 0.6, 5)))
    t.emit(IMPACT, "Dust.Puffs", 16)

    # blue fire that keeps burning in the crater
    inst.append(part("Fire", [0, 1.4, 0, 0, 0, 0], [pe(
        "Up", Texture="sim:fire_cel_4x4", **FB4, Shape=E("ParticleEmitterShape.Cylinder"), Lifetime=NR(0.45, 0.8),
        Speed=NR(3, 7), Size=NS((0, 0.6), (0.3, 1.8), (1, 0.1)), Color=CS((0, CREAM), (0.25, BLUE), (1, VIOLET)),
        LightEmission=0, Brightness=8, ZOffset=1)], size=(6, 0.4, 6)))
    t.stream(IMPACT + 0.1, "Fire.Up", 20, 1.4)

    # pillar of light, born thin, swells, collapses
    inst.append(part("P0", [0, 0.3, 0, 0, 0, 90], [att("A", [])]))
    inst.append(part("P1", [0, 26, 0, 0, 0, 90], [att("A", [])]))
    for name, width, col, le, br in (("Pillar", 7.0, BLUE, 0.4, 6), ("PillarCore", 2.2, CREAM, 1.0, 5)):
        b = beam(name, "P0.A", "P1.A", width, col, tex="beam_energy", le=le, bright=br, speed=4)
        b["props"]["Width1"] = width * 0.15
        inst.append(b)
        t(IMPACT, do="set", target=name, prop="Enabled", value=True)
        t(IMPACT, do="tween", target=name, prop="Width0", from_=0.4, to=width, time=0.07, style="Quad", dir="Out")
        t(IMPACT + 0.1, do="tween", target=name, prop="Width0", to=0, time=0.35, style="Quad", dir="In")
        t(IMPACT + 0.1, do="tween", target=name, prop="Width1", to=0, time=0.35, style="Quad", dir="In")
        t(IMPACT + 0.46, do="set", target=name, prop="Enabled", value=False)

    # real ground damage: crater rim, thrown rocks, glowing cracks and a hot floor glow
    rim = crater(t, "Crater", [0, 0, 0], 7.4, IMPACT, tint=ROCK, sink_at=2.35)
    rim["children"][0]["props"].update(EmissiveStrength=0.3, EmissiveTint=C3((0.4, 0.5, 1.0)), AlphaMode=E("AlphaMode.Overlay"))
    inst.append(rim)
    rocks = debris(t, "Chunk", [0, 1.6, 0], 18, IMPACT, scale=(0.9, 1.9), speed=(16, 34), up=(30, 58), tint=ROCK,
                   seed=7, sink_at=2.35)
    for i, rock in enumerate(rocks):
        rock["children"][0]["props"].update(EmissiveStrength=0.25, EmissiveTint=C3((0.4, 0.5, 1.0)), AlphaMode=E("AlphaMode.Overlay"))
        if i % 2 == 0:  # half the rocks drag a burning tail
            rock["children"].append(pe("Tail", Texture="sim:fire_cel_4x4", **FB4, Lifetime=NR(0.22, 0.34), Speed=NR(0),
                                       Rotation=NR(0, 360), Size=NS((0, 1.5), (1, 0.2)),
                                       Color=CS((0, CREAM), (0.3, BLUE), (1, VIOLET)), LightEmission=0.4, Brightness=10))
            t.stream(IMPACT, f"Chunk{i}.Tail", 34, 0.75)
    inst += rocks

    # shock dome
    inst.append(mesh("Dome", "dome", [0, 0.2, 0, 0, 0, 0], [4, 2, 4], [sa("mesh_shock_ring", BLUE, 4.0, (0.7, 0.8, 1.0))]))
    t(IMPACT, do="set", target="Dome", prop="Transparency", value=0.1)
    t(IMPACT, do="tween", target="Dome", prop="Size", to=[26, 11, 26], time=0.45, style="Quart", dir="Out")
    t(IMPACT + 0.12, do="tween", target="Dome", prop="Transparency", to=1, time=0.35, style="Quad", dir="In")

    inst.append(mesh("Shell", "dome", [0, 0.2, 0, 0, 0, 0], [4, 2, 4], material="Neon", color=BLUE))
    t(IMPACT, do="set", target="Shell", prop="Transparency", value=0.45)
    t(IMPACT, do="tween", target="Shell", prop="Size", to=[23, 10, 23], time=0.4, style="Quart", dir="Out")
    t(IMPACT, do="tween", target="Shell", prop="Transparency", to=1, time=0.4, style="Quad", dir="Out")

    # little stars raining round the big one
    for i, (x, z, at) in enumerate(((-13, 3, 0.62), (11, -7, 0.72), (8, 9, 1.08), (-9, -10, 1.22), (15, 3, 1.38),
                                    (-6, 11, 1.52))):
        nm, land = f"Mini{i}", at + 0.28
        sky = [x - 7, 17, z - 4]
        mini = mesh(nm, "star5", sky + [0, 0, 0], [2.8, 2.7, 1.0], color=SKIN, transparency=1)
        mini["children"] = trail_kids(nm, 1.7, BLUE, 0.22, le=0.6, tr0=0.0, bright=6, col1=FIRE_OUT)
        inst.append(mini)
        t(at, do="set", target=nm, prop="Transparency", value=0)
        t(at, do="path", target=nm, points=[sky, [x, 0.6, z]], time=0.28, style="Quad", dir="In", offset=[0, 0, 0, 90, 0, 0])
        t(land, do="set", target=nm, prop="Transparency", value=1)
        glow_copy(t, inst, nm, [2.8, 2.7, 1.0], at, land, at, [sky, [x, 0.6, z]])
        inst.append(part(f"MiniHit{i}", [x, 0.9, z, 0, 0, 0], [att("A", [
            pe("Burst", Texture="sim:impact_burst_4x4", **FB4, Lifetime=NR(0.3), Speed=NR(0), Size=NS((0, 3), (1, 6)),
               Rotation=NR(0, 360), Color=CS((0, WHITE), (0.25, CREAM), (1, BLUE)), LightEmission=0, Brightness=12),
            pe("Ring", Texture="sim:ring_paint_4x4", **FB4, **PERP, Lifetime=NR(0.35), Size=NS((0, 2), (1, 9)),
               Color=CS((0, CREAM), (1, BLUE)), LightEmission=0.5, Brightness=8),
            pe("Bits", Texture="sim:impact_star4_2x2", **STAR, Lifetime=NR(0.35, 0.6), Speed=NR(10, 20),
               SpreadAngle={"Vector2": [60, 60]}, Acceleration=V3(0, -40, 0), Size=NS((0, 1.1), (1, 0)),
               Color=CS((0, CREAM), (1, BLUE)), LightEmission=1, Brightness=5)])]))
        for child, n in (("Burst", 1), ("Ring", 1), ("Bits", 8)):
            t.emit(land, f"MiniHit{i}.A.{child}", n)

    # ring of fire round the crater rim: pointed tongues, violet outside, cream heart
    def tongues(name, width, life, size, c0, c1, bright, z):
        return pe(name, Texture="sim:flame_tongue", Shape=E("ParticleEmitterShape.Cylinder"),
                  ShapeStyle=E("ParticleEmitterShapeStyle.Surface"), Orientation=E("ParticleOrientation.FacingCameraWorldUp"),
                  Lifetime=NR(*life), Speed=NR(0.2, 1), Acceleration=V3(0, 9, 0),
                  Size=NS((0, size * 0.35), (0.3, size, size * 0.25), (1, 0)), Squash=NS((0, 0.1), (1, 0.7)),
                  Color=CS((0, c0), (1, c1)), Rotation=NR(-14, 14), Transparency=NS((0, 0.1), (0.6, 0.25), (1, 1)),
                  LightEmission=0.4, Brightness=bright, ZOffset=z)
    inst.append(part("Rim", [0, 2.8, 0, 0, 0, 0], [tongues("Fire", 1, (0.25, 0.55), 4.2, FIRE_IN, FIRE_OUT, 3, 1)],
                     size=(13.5, 0.3, 13.5)))
    inst.append(part("Rim2", [0, 1.6, 0, 0, 0, 0], [tongues("Fire", 1, (0.2, 0.4), 2.4, (0.35, 0.65, 1.0), FIRE_IN, 4, 1.5)],
                     size=(11, 0.3, 11)))
    t.stream(IMPACT + 0.08, "Rim2.Fire", 60, 1.4)

    t.stream(IMPACT + 0.05, "Rim.Fire", 95, 1.55)

    for name, tex, size, col, emis in (("Cracks", "crack_glow", 32, BLUE, 5.0), ("Glow", "glow_falloff", 16, VIOLET, 1.6)):
        inst.append(mesh(name, "plane", [0, 0.25 if name == "Cracks" else 0.35, 0, 0, 0, 0], [size, 0.05, size],
                         [sa(tex, col, emis, col)]))
        t(IMPACT, do="set", target=name, prop="Transparency", value=0.05)
        t(2.6, do="tween", target=name, prop="Transparency", to=1, time=0.8, style="Sine", dir="In")

    inst.append(part("Embers", [0, 1.0, 0, 0, 0, 0], [pe(
        "Up", Texture="sim:impact_star4_2x2", **STAR, Shape=E("ParticleEmitterShape.Cylinder"), Lifetime=NR(0.8, 1.4),
        Speed=NR(2, 7), Acceleration=V3(0, 3, 0), Rotation=NR(0, 360), RotSpeed=NR(-200, 200),
        Size=NS((0, 0), (0.2, 0.8, 0.3), (1, 0)), Color=CS((0, CREAM), (1, BLUE)), LightEmission=1, Brightness=5)],
        size=(8, 0.5, 8)))
    t.stream(1.05, "Embers.Up", 40, 1.7)

    # hot light pooled on the ground, the thing that sells the references
    inst.append(part("Pool", [0, 0.9, 0, 0, 0, 0], [att("A", [
        pe("Glow", Texture="sim:glow_soft", **PERP, Lifetime=NR(2.4), Size=NS((0, 10), (0.08, 40), (0.6, 30), (1, 18)),
           Color=CS((0, CREAM), (0.15, BLUE), (1, VIOLET)), Transparency=NS((0, 0.05), (0.65, 0.25), (1, 1)),
           LightEmission=1, Brightness=2.0)])]))
    t.emit(IMPACT, "Pool.A.Glow", 1)
    inst.append(part("Heart", [0, 1.8, 0, 0, 0, 0], [att("A", [
        pe("Core", Texture="sim:glow_soft", Lifetime=NR(0.25), Speed=NR(0), Size=NS((0, 2.6), (1, 2.0)),
           Color=CS((0, CREAM), (1, CREAM)), LightEmission=1, Brightness=1.6, ZOffset=2)])]))
    t.stream(IMPACT + 0.2, "Heart.A.Core", 8, 1.2)

    inst.append(part("Lamp", [0, 3, 0, 0, 0, 0], [
        {"class": "PointLight", "name": "L", "props": {"Brightness": 0, "Range": 24, "Color": C3(BLUE)}}]))
    t(IMPACT, do="set", target="Lamp.L", prop="Brightness", value=1.6)
    t(IMPACT + 0.1, do="tween", target="Lamp.L", prop="Brightness", to=0, time=2.2, style="Quad", dir="In")

    t.flash(IMPACT, frames=2, value=0.3)
    t(IMPACT, do="shake", amp=0.55, time=0.4, freq=24)

    return {"name": "StarDrop", "title": "Drakino Star Drop", "duration": 3.6, "seed": 11,
            "camera": {"pos": [16, 12.5, 25], "at": [-2, 3.5, 0], "fov": 55},
            "stage": {"ground": "dark", "dummy": False, "brightness": "studio", "skyTop": "#141034", "skyBottom": "#4a3f86"},
            "instances": inst, "timeline": t.ev}


if __name__ == "__main__":
    write(build(), "drakino_star_drop")
