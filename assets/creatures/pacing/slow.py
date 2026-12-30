"""Puts an effect on the same clock as its clip (pace.py), and lets it breathe.

An effect is written on the drawn 30 FPS sheet: second = (frame - 1) / 30. Up to the last contact its events follow the clip,
so every flash still sits on its pose. After it the picture opens quickly and then takes its time. Particles live longer,
fly slower and fall slower by the same measure. Thrown solid pieces keep Roblox's own gravity. An event carrying real=True is already on the new clock."""
import copy

import pace

BURST, REST = 1.35, 1.75      # how much slower: the first 0.2 s after the hit, and the time after that
LIFE = 1.5


def clock(clip=None, hit=1, before=1.0):
    """old second -> new second. hit: drawn frame of the last contact. before: stretch when there is no clip."""
    h = (hit - 1) / 30
    base = pace.second(clip, hit) if clip else h * before

    def at(u):
        if u <= h:
            return pace.second(clip, 1 + 30 * u) if clip and u > 0 else u * before
        x = u - h
        return base + (x * BURST if x < 0.2 else 0.2 * BURST + (x - 0.2) * REST)
    return at


def seq(v, k):
    return {"NumberRange": [round(a * k, 4) for a in v["NumberRange"]]} if isinstance(v, dict) and "NumberRange" in v else v


def emitters(nodes, life):
    for n in nodes:
        p = n.get("props", {})
        if n.get("class") == "ParticleEmitter":
            if p.get("Texture") == "sim:spark_needle" and "VelocityParallel" in str(p.get("Orientation")) and "Rotation" not in p:
                p["Rotation"] = {"NumberRange": [90, 90]}  # needles fly point first
            top = p.get("Lifetime", {"NumberRange": [5, 10]})["NumberRange"][1]
            if top > 0.13:  # flashes and flickers stay sharp
                n["slowed"] = life
                p["Lifetime"] = seq(p["Lifetime"], life)
                if "Speed" in p:
                    p["Speed"] = seq(p["Speed"], 1 / life ** 0.75)
                if "RotSpeed" in p:
                    p["RotSpeed"] = seq(p["RotSpeed"], 1 / life)
                if "Drag" in p:
                    p["Drag"] = round(p["Drag"] / life ** 0.75, 3)
                if "Acceleration" in p:
                    p["Acceleration"] = {"Vector3": [round(a / life ** 1.6, 3) for a in p["Acceleration"]["Vector3"]]}
        elif n.get("class") == "Trail":
            p["Lifetime"] = round(p.get("Lifetime", 0.3) * life ** 0.7, 3)
        emitters(n.get("children", []), life)


def find(nodes, path):
    name, _, rest = path.partition(".")
    for n in nodes:
        if n.get("name") == name:
            return find(n.get("children", []), rest) if rest else n
    return None


def slow(d, at, life=LIFE):
    d = copy.deepcopy(d)
    emitters(d["instances"], life)
    for e in d["timeline"]:
        if e.pop("real", None):
            continue
        t0, act = e["t"], e.get("do")
        e["t"] = round(at(t0), 4)
        was = e.get("time", 0)
        for k in ("time", "duration"):
            if k in e and act != "shake":
                e[k] = round(max(1 / 60, at(t0 + e[k]) - at(t0)), 4)
        if act == "shake":
            e["time"] = round(e["time"] * 1.4, 3)
        if act == "spin":
            e["rate"] = round(e["rate"] * was / e["time"], 3)  # the same turn, slower
        if act == "set" and e.get("prop") == "Rate":
            n = find(d["instances"], e["target"])
            if n and n.get("slowed"):
                e["value"] = round(e["value"] / life ** 0.7, 2)
    d["timeline"].sort(key=lambda e: e["t"])
    d["duration"] = round(at(d["duration"]), 3)
    return d


def afterglow(d, hits, cols, k=1.0):
    """The quiet end of a hit, already on the new clock: one slow wide ring, slow motes drifting up, a few late twinkles, light that
    breathes out. hits: (second, [x, y, z]). cols: hot, main, deep."""
    import sys
    from pathlib import Path
    sys.path.insert(0, str(Path.home() / ".claude/skills/roblox-vfx/sim/effects"))
    from fxlib import C3, CS, E, FB4, NR, NS, PERP, STAR, TL, V3, att, part, pe
    t, (hot, main, deep) = TL(), cols
    for i, (at, (x, y, z)) in enumerate(hits):
        n = f"Late{i}"
        d["instances"].append(part(n, [x, max(y, 1.2), z, 0, 0, 0], [
            pe("Mote", Texture="sim:glow_soft", Shape=E("ParticleEmitterShape.Cylinder"), Lifetime=NR(1.1, 2.1), Speed=NR(0.4, 1.6), Drag=0.6, Acceleration=V3(0, 1.4, 0), Size=NS((0, 0), (0.2, 0.42 * k, 0.16 * k), (0.7, 0.3 * k, 0.12 * k), (1, 0)),
               Color=CS((0, hot), (0.5, main), (1, deep)), LightEmission=1, LightInfluence=0, Brightness=6),
            pe("Wink", Texture="sim:impact_star4_2x2", **STAR, Shape=E("ParticleEmitterShape.Cylinder"), Lifetime=NR(0.35, 0.6), Speed=NR(0.1), Size=NS((0, 0), (0.45, 1.5 * k, 0.5 * k), (1, 0)), Color=CS((0, hot), (1, main)), LightEmission=0.9, Brightness=4, ZOffset=2)],
            size=(9 * k, 2.4, 9 * k)))
        d["instances"].append(part(n + "Floor", [x, 0.4, z, 0, 0, 0], [att("A", [
            pe("Ring", Texture="sim:ring_paint_4x4", **FB4, **PERP, Lifetime=NR(1.05), Size=NS((0, 5 * k), (0.4, 17 * k), (1, 24 * k)), Rotation=NR(0, 360), Color=CS((0, main), (1, deep)), Transparency=NS((0, 0.35), (0.5, 0.55), (1, 1)), LightEmission=0.4, Brightness=4),
            pe("Pool", Texture="sim:glow_falloff", **PERP, Lifetime=NR(1.8), Size=NS((0, 12 * k), (1, 17 * k)), Color=CS((0, main), (1, deep)), Transparency=NS((0, 1), (0.12, 0.45), (0.5, 0.65), (1, 1)), LightEmission=0.8, Brightness=2)])]))
        t.emit(at + 0.16, f"{n}Floor.A.Ring", 1)
        t.emit(at + 0.05, f"{n}Floor.A.Pool", 1)
        t.emit(at + 0.12, f"{n}.Mote", round(26 * k))
        t.stream(at + 0.35, f"{n}.Wink", 7, 1.1)
    for e in t.ev:
        e["t"] = round(e["t"], 4)
    d["timeline"] = sorted(d["timeline"] + t.ev, key=lambda e: e["t"])
    return d


def cast(d, creature, scenes, posts=(), shift=0.0, stand=(0, 0, 0), camera=None):
    """Preview only: the creature plays its clips at 60 FPS and plain posts take the hits.
    scenes: (stage, clip, from, to), seconds on the new clock. posts: (x, z, hit, push, lift).
    shift: the clip starts this much before the effect. stand: where the creature stands, for effects built round their target."""
    import json
    from pathlib import Path
    d = copy.deepcopy(d)
    for e in d["timeline"]:
        e["t"] = round(e["t"] + shift, 4)
    d["duration"] = round(d["duration"] + shift, 3)
    d["loop"] = False
    d["instances"] = [i for i in d["instances"] if not i.get("simOnly")]
    d["camera"].update(camera or {})
    ev, root = [], Path(__file__).resolve().parent.parent
    put = lambda t, name, v: ev.append({"do": "set", "target": name, "prop": "Transparency", "value": v, "t": round(t, 4)})
    E = lambda e: {"Enum": e}
    for j, (stage, clip, t0, t1) in enumerate(scenes):
        k = json.loads((root / creature / "vfx/tracks60" / f"{stage}_{clip}.json").read_text())
        for i, (name, centre, size) in enumerate(k["meshes"]):
            d["instances"].append({"class": "MeshPart", "name": f"Act{j}_{i}", "MeshId": f"sim:{name}", "Material": "SmoothPlastic", "Color": [1, 1, 1], "Transparency": 1, "CFrame": [a + b for a, b in zip(centre, stand)] + [0, 0, 0], "Size": size,
                                   "props": {"DoubleSided": True}, "children": [{"class": "SurfaceAppearance", "name": "Look", "props": {
                                       "ColorMap": f"sim:pvtex_{creature}_{stage}", "EmissiveMask": f"sim:pvtex_{creature}_{stage}_glow", "AlphaMode": E("AlphaMode.Overlay"), "Color": {"Color3": [1, 1, 1]}, "EmissiveStrength": 1.5, "EmissiveTint": {"Color3": [1, 1, 1]}}}]})
        n, last, count = 0, None, len(k["meshes"])
        while t0 + n * k["nth"] / 60 < t1 - 1e-6:
            now, u = f"Act{j}_{n % count}", t0 + n * k["nth"] / 60
            put(u, now, 0)
            if last:
                put(u, last, 1)
            last, n = now, n + 1
        if t1 < d["duration"] - 1e-3:
            put(t1, last, 1)
    for i, (x, z, hit, push, lift) in enumerate(posts):
        n = f"Post{i}"
        d["instances"].append({"class": "Part", "name": n, "Shape": "Block", "CFrame": [x, 2.3, z, 0, 0, 0], "Size": [1.7, 4.6, 1.7], "Transparency": 0, "Color": [0.45, 0.47, 0.55], "Material": "SmoothPlastic", "children": []})
        go = lambda t, to, time, style: ev.append({"do": "tween", "target": n, "prop": "CFrame", "to": to, "time": time, "style": style, "dir": "Out", "t": round(t, 4)})
        go(hit + 0.02, [x, 2.3 + lift, z - push, -14, 0, 8], 0.2, "Quad")
        go(hit + 0.24, [x, 2.3, z - push, 0, 0, 0], 0.5, "Bounce")
    d["timeline"] = sorted(d["timeline"] + ev, key=lambda e: e["t"])
    d["title"] += " (preview)"
    return d
