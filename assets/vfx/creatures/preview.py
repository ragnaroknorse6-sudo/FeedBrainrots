"""Draws the built effects without Roblox, to look at them quickly.

    python preview.py OUT_DIR [Line or Mutations ...]     needs numpy, Pillow, ffmpeg
    python preview.py OUT_DIR --sheets [Line ...]         pictures only, much faster
    python preview.py OUT_DIR --reel [Line ...]           one video, the big moments

Reads preview/effects.json (written by BuildCreatureVfx). Movement, size, fade and
colour come from the real emitters; the creature is a stand-in shape and Roblox's
own lighting is missing. Studio is still the real test.
"""

import json
import math
import subprocess
import sys
from concurrent.futures import ProcessPoolExecutor
from functools import lru_cache
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFont

HERE = Path(__file__).parent
W, H, LABEL, FPS, SECONDS = 360, 270, 44, 24, 2.75
COLS, ROWS = 4, 3
YAW, PITCH = math.radians(24), math.radians(24)
DATA = json.loads((HERE / "preview/effects.json").read_text())
PACE = {"Walk": 5, "Run": 13, "DashIn": 13, "DashAway": 13}
ROLE_SHAPES = {"Motif": "motif", "Bit": "bit", "Print": "print", "Sigil": "sigil"}
RIGHT = np.array([-math.sin(YAW), 0, -math.cos(YAW)])
UP = np.array([-math.cos(YAW) * math.sin(PITCH), math.cos(PITCH), math.sin(YAW) * math.sin(PITCH)])


@lru_cache(maxsize=6000)
def picture(sprite, size, angle, flat):
    im = Image.open(HERE / f"sprites/{sprite}.png").convert("RGBA")
    im = im.resize((size, size), Image.BILINEAR)
    if angle:
        im = im.rotate(angle, Image.BILINEAR)
    if flat:
        im = im.resize((size, max(int(size * math.sin(PITCH)), 2)), Image.BILINEAR)
    a = np.asarray(im, np.float32) / 255
    return a[..., :3], a[..., 3:]


def curve(points, t):
    return float(np.interp(t, [p[0] for p in points], [p[1] for p in points]))


class Cell:
    def __init__(self, layers, look, line, egg, pace=0):
        self.look, self.line, self.egg = look, line, egg
        self.layers = layers
        self.pace = pace  # studs per second the creature moves; what it leaves stays behind
        reach = 0
        for x in layers:
            for p in (x.get("pos"), x.get("to")):
                if p and p[2] < -8:
                    reach = 1
            reach = max(reach, 1 if x.get("travels") else 0)
        self.foe = reach == 1
        self.scale = 12.5 if self.foe else 19
        self.origin = (W * 0.22, H * 0.56) if self.foe else (W * 0.5, H * 0.58)
        self.stage = self.make_stage()

    def screen(self, p):
        return (self.origin[0] + float(p @ RIGHT) * self.scale, self.origin[1] - float(p @ UP) * self.scale)

    def make_stage(self):
        y = np.linspace(0, 1, H)[:, None, None]
        im = np.array([0.055, 0.06, 0.10]) * (1 - y) + np.array([0.12, 0.12, 0.17]) * y
        im = Image.fromarray((np.broadcast_to(im, (H, W, 3)) * 255).astype(np.uint8)).resize((W * 2, H * 2))
        d = ImageDraw.Draw(im)
        spots = [(np.zeros(3), self.line["primary"])]
        if self.foe:
            spots.append((np.array([0, 0, -14.0]), [0.45, 0.45, 0.5]))
        for p, color in spots:
            s = self.scale * 2
            x, y0 = (2 * v for v in self.screen(p + [0, -2.4, 0]))
            d.ellipse([x - 2.4 * s, y0 - 0.9 * s, x + 2.4 * s, y0 + 0.9 * s], fill=(22, 22, 34))
            x, y0 = (2 * v for v in self.screen(p))
            dark = tuple(int(255 * (0.12 + 0.42 * c)) for c in color)
            light = tuple(int(255 * (0.2 + 0.5 * c)) for c in color)
            if self.egg:
                d.ellipse([x - 1.6 * s, y0 - 2.1 * s, x + 1.6 * s, y0 + 2.2 * s], fill=dark)
                d.ellipse([x - 1.0 * s, y0 - 1.6 * s, x + 0.2 * s, y0 - 0.2 * s], fill=light)
                continue
            face = 1 if p[2] == 0 else -1
            d.ellipse([x - 1.5 * s, y0 - 0.6 * s, x + 1.5 * s, y0 + 2.3 * s], fill=dark)
            d.ellipse([x - 1.5 * s, y0 - 2.4 * s, x + 1.7 * s, y0 + 0.4 * s], fill=dark)
            d.ellipse([x - 1.0 * s, y0 - 2.1 * s, x + 0.4 * s, y0 - 1.0 * s], fill=light)
            for e in (0.35, 1.05):
                ex = x + face * e * s
                d.ellipse([ex - 0.2 * s, y0 - 1.3 * s, ex + 0.2 * s, y0 - 0.7 * s], fill=(240, 244, 255))
        im = im.resize((W, H), Image.LANCZOS)
        return np.asarray(im, np.float32) / 255

    def color(self, layer, age=1.0):
        role = layer.get("role")
        if not role:
            return np.array(layer["color"], np.float32)
        c = np.array(self.look[role], np.float32)
        if role == "primary" and age < 0.3:
            c = c + (np.array(self.look["secondary"], np.float32) - c) * (1 - age / 0.3)
        return c

    def particles(self, rng):
        """Every particle of the clip: birth, life, start, velocity, looks."""
        out = []
        for x in self.layers:
            if x["class"] != "ParticleEmitter":
                continue
            if x.get("count"):
                births = [x["at"]] * int(x["count"])
            else:
                begin = x["at"] - (0 if x.get("seconds") else 3)
                stop = x["at"] + (x.get("seconds") or SECONDS)
                step = 1 / max(x["rate"], 0.01)
                births = list(np.arange(begin, stop, step)) if not x.get("travels") or x.get("seconds") else [x["at"]]
            for born in births:
                pos, vel = np.array(x["pos"], float), None
                speed = rng.uniform(*x["speed"]) if x["speed"][1] > x["speed"][0] else x["speed"][0]
                if x["sphere"]:
                    n = rng.normal(size=3)
                    n /= np.linalg.norm(n)
                    r = x["area"][0] / 2
                    pos = pos + n * r * (1 if x["inward"] else rng.random() ** (1 / 3))
                    vel = n * speed * (-1 if x["inward"] else 1)
                    if x["direction"] == "Top" and x["sprite"] == "Flame":
                        vel = np.array([0, speed, 0])
                else:
                    pos = pos + (rng.random(3) - 0.5) * x["area"]
                    if x["spread"] >= 180:
                        n = rng.normal(size=3)
                        vel = n / np.linalg.norm(n)
                    else:
                        a, b = np.radians(rng.uniform(-x["spread"], x["spread"], 2) if x["spread"] else (0, 0))
                        up = np.array([math.sin(a), math.cos(a) * math.cos(b), math.sin(b)])
                        vel = {
                            "Front": np.array([up[0], up[2], -up[1]]),
                            "Bottom": np.array([up[0], -up[1], up[2]]),
                        }.get(x["direction"], up)
                    vel = vel * speed
                life = rng.uniform(*x["life"]) if x["life"][1] > x["life"][0] else x["life"][0]
                spin = [rng.uniform(*v) if v[1] > v[0] else v[0] for v in (x["rotation"], x["rotspeed"])]
                out.append((x, born, life, pos, vel, spin))
        return out

    def blit(self, im, sprite, at, size, angle, flat, color, alpha, glow):
        size = int(np.clip(round(size / 2) * 2, 2, 900))
        if alpha <= 0.01:
            return
        rgb, a = picture(sprite, size, int(round(angle / 6) * 6) % 360, flat)
        h, w = a.shape[:2]
        x0, y0 = int(at[0] - w / 2), int(at[1] - h / 2)
        l, t, r, b = max(x0, 0), max(y0, 0), min(x0 + w, W), min(y0 + h, H)
        if l >= r or t >= b:
            return
        a = a[t - y0 : b - y0, l - x0 : r - x0] * alpha
        src = rgb[t - y0 : b - y0, l - x0 : r - x0] * color * a
        spot = im[t:b, l:r]
        spot *= 1 - a * (1 - glow)
        spot += src

    def draw(self, parts, t):
        im = self.stage.copy()
        order = []
        for x in self.layers:
            if x["class"] == "Beam" and x["at"] <= t < x["at"] + x["shown"]:
                self.beam(im, x)
            elif x["class"] == "Part" and x["at"] <= t and (not x.get("shown") or t < x["at"] + x["shown"]):
                size = x["width"] * self.scale
                at = self.screen(np.array(x["pos"], float))
                self.blit(im, "Bubble", at, size * 1.15, 0, False, self.color(x), 0.8, 0.7)
        for x, born, life, pos, vel, spin in parts:
            age = t - born
            if 0 <= age < life:
                order.append((x["orientation"] != "VelocityPerpendicular", x, age, life, pos, vel, spin, born))
        order.sort(key=lambda v: v[0])
        for _, x, age, life, pos, vel, spin, born in order:
            k = age / life
            drag = x["drag"] * math.log(2)
            moved = (1 - math.exp(-drag * age)) / drag if drag else age
            p = pos + vel * moved
            p = p + np.array([0, x["pull"] * age * age / 2, 0])
            if x.get("spin"):
                a = math.radians(x["spin"] * t)
                o = x["offset"]
                centre = np.array(x["pos"]) - o
                p = centre + [o[0] * math.cos(a) + o[2] * math.sin(a), o[1], -o[0] * math.sin(a) + o[2] * math.cos(a)]
            if self.pace and not x.get("spin"):
                p = p + np.array([0, 0, self.pace * age])
            if x.get("travels"):
                f = np.clip(((born if x.get("seconds") else t) - x["at"]) / x["travels"], 0, 1)
                p = p + np.array([0, 0, -14.0]) * f
            angle = spin[0] + spin[1] * age
            if x["orientation"] == "VelocityParallel":
                v = vel + np.array([0, x["pull"] * age, 0])
                angle = -math.degrees(math.atan2(float(v @ RIGHT), float(v @ UP)))
            sprite = x["sprite"]
            if sprite in ROLE_SHAPES:
                key = ROLE_SHAPES[sprite]
                sprite = self.look.get(key) or self.line[key]
            self.blit(im, sprite, self.screen(p), curve(x["size"], k) * self.scale, angle,
                      x["orientation"] == "VelocityPerpendicular", self.color(x, k), 1 - curve(x["fade"], k), x["glow"])
        return np.clip(im, 0, 1)

    def beam(self, im, x):
        a, b = (np.array(self.screen(np.array(x[k], float))) for k in ("from", "to"))
        yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
        d = b - a
        n = float(d @ d) or 1
        along = ((xx - a[0]) * d[0] + (yy - a[1]) * d[1]) / n
        across = np.abs((xx - a[0]) * d[1] - (yy - a[1]) * d[0]) / math.sqrt(n)
        half = x["width"] * self.scale / 2
        fade = np.interp(along, [p[0] for p in x["fade"]], [1 - p[1] for p in x["fade"]], left=0, right=0)
        im += (np.clip((half - across) / (half * 0.35), 0, 1) * fade)[..., None] * self.color(x)


def clip(job):
    """All frames of one effect, and the time it is fullest."""
    title, text, layers, look, line, egg, pace, times = job
    cell = Cell(layers, look, line, egg, pace or 0)
    parts = cell.particles(np.random.default_rng(7))
    frames = [(cell.draw(parts, i / FPS) * 255).astype(np.uint8) for i in times]
    busy = [float(np.abs(f / 255.0 - cell.stage).mean()) for f in frames]
    blown = [float((f.min(axis=2) > 250).mean()) for f in frames]
    best = max(range(len(frames)), key=lambda i: busy[i] - 1.2 * blown[i])
    label = Image.new("RGB", (W, LABEL), (12, 12, 20))
    d = ImageDraw.Draw(label)
    bold = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 15)
    small = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf", 11)
    d.text((8, 4), title, font=bold, fill=(255, 255, 255))
    while d.textlength(text, font=small) > W - 16:
        text = text.rstrip("…").rsplit(" ", 1)[0] + "…"
    d.text((8, 25), text, font=small, fill=(170, 176, 200))
    label = np.asarray(label)
    return title, [np.vstack([f, label]) for f in frames], best, max(busy)


def jobs_for(name):
    looks, effects, texts = DATA["looks"], DATA["effects"], DATA["text"]
    if name == "Mutations":
        line = looks["Cometclaw"]
        for mutation in sorted(k for k, v in looks.items() if v["kind"] == "Mutations"):
            for id_ in ("Gain", "Aura", "Step", "Signature"):
                yield f"{mutation}: {id_}", texts[mutation][id_], effects[mutation][id_]["layers"], looks[mutation], line, False, None
        return
    legendary = {"GoldenBurger", "StarCandy", "MoonCheese", "NebulaSmoothie", "BlackHoleDonut"}
    locked = {"Food" + f for f in legendary} | {"ComboCosmicDiner", "ComboStarfall", "ComboBigBang"}
    locked |= {f"Power{p}" for p in ("GoldenAge", "SupernovaBurst", "EclipseStrike", "NebulaVeil", "EventHorizon",
                                     "CosmicDiner", "Starfall", "BigBang")}
    look = looks[name]
    for group in DATA["order"]:
        for id_ in group["ids"]:
            if look["tier"] in ("Common", "Uncommon", "Rare", "Epic") and id_ in locked:
                continue
            where, twist = find(name, id_)
            text = texts[where][id_].replace("{shapes}", look["words"])
            layers = effects[where][id_]["layers"]
            if twist:
                text += "; " + texts[name][twist]
                layers = layers + effects[name][twist]["layers"]
            yield id_, text, layers, look, look, id_.startswith("Egg"), PACE.get(id_)


def find(line, id_):
    """The folder an effect comes from, and the twist played on top, as in PlayCreatureVfx."""
    if id_ in DATA["effects"][line]:
        return line, None
    element = "Element" + DATA["looks"][line]["element"]
    if id_ in DATA["effects"][element]:
        return element, None
    twist = "FoodTwist" if id_.startswith("Food") else "ComboTwist" if id_.startswith("Combo") else None
    return "Shared", twist if twist in DATA["effects"][line] else None


ALL = range(int(FPS * SECONDS))
FEW = range(3, int(FPS * 1.9), 4)
BIG = ["EggHatch", "EvolveBaby", "EvolveGrown", "EvolveApex", "ApexAura", "Happy", "PowerBasic", "PowerFirst",
       "PowerSecond", "UltimateCharge", "UltimateStrike", "Win"]


def reel(out, names):
    with ProcessPoolExecutor() as pool:
        list(pool.map(abs, range(64)))  # start the workers first, or they hold the video's pipe open
        video = open_video(out / "Reel.mp4")
        for name in names:
            jobs = {j[0]: j for j in jobs_for(name)}
            clips = list(pool.map(clip, [(f"{name}: {b}", *jobs[b][1:], ALL) for b in BIG]))
            write_page(video, clips)
        video.stdin.close()
        video.wait()


def open_video(path):
    return subprocess.Popen(
        ["ffmpeg", "-y", "-loglevel", "error", "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", f"{W*COLS}x{(H+LABEL)*ROWS}",
         "-r", str(FPS), "-i", "-", "-c:v", "libx264", "-crf", "24", "-pix_fmt", "yuv420p", str(path)],
        stdin=subprocess.PIPE)


def write_page(video, some):
    blank = np.full((H + LABEL, W, 3), 12, np.uint8)
    for i in ALL:
        tiles = [c[1][i] for c in some] + [blank] * (COLS * ROWS - len(some))
        video.stdin.write(np.vstack([np.hstack(tiles[r * COLS : (r + 1) * COLS]) for r in range(ROWS)]).tobytes())


def main():
    out = Path(sys.argv[1])
    out.mkdir(parents=True, exist_ok=True)
    names = [a for a in sys.argv[2:] if not a.startswith("--")]
    lines = sorted((k for k, v in DATA["looks"].items() if v["kind"] == "Lines"), key=lambda k: DATA["looks"][k]["number"])
    if "--reel" in sys.argv:
        return reel(out, names or lines)
    sheets = "--sheets" in sys.argv
    blank = np.full((H + LABEL, W, 3), 12, np.uint8)
    with ProcessPoolExecutor() as pool:
        for name in names or [*lines, "Mutations"]:
            clips = list(pool.map(clip, [(*j, FEW if sheets else ALL) for j in jobs_for(name)], chunksize=4))
            for title, _, _, busy in clips:
                if busy < 0.005:
                    print("faint:", name, title, round(busy, 4))
            if not sheets:
                video = open_video(out / f"{name}.mp4")
                for p in range(0, len(clips), COLS * ROWS):
                    write_page(video, clips[p : p + COLS * ROWS])
                video.stdin.close()
                video.wait()
            across = 8
            tiles = [c[1][c[2]] for c in clips]
            tiles += [blank] * (-len(tiles) % across)
            sheet = Image.fromarray(np.vstack([np.hstack(tiles[r : r + across]) for r in range(0, len(tiles), across)]))
            sheet.resize((sheet.width * 5 // 8, sheet.height * 5 // 8), Image.LANCZOS).save(out / f"{name}.jpg", quality=82)
            print(name, len(clips), "effects")


if __name__ == "__main__":
    main()
