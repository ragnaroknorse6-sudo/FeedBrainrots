"""Drawn textures for the Orrery effects: a comic clang burst, a fat spark, and two clockwork floor circles."""
import math
import random
import sys
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter

HERE = Path(__file__).resolve().parent
SIM = Path.home() / ".claude/skills/roblox-vfx/sim/textures"
(HERE / "textures").mkdir(exist_ok=True)
S = 2048


def save(im, name, size):
    im = im.resize((size, size), Image.LANCZOS)
    for d in (HERE / "textures", SIM):
        im.save(d / f"{name}.png")


def spikes(rnd, n, r0, r1, wob):
    pts = []
    for i in range(n * 2):
        a = math.pi * i / n + rnd.uniform(-wob, wob)
        r = (r1 * rnd.uniform(0.72, 1.0)) if i % 2 == 0 else r0 * rnd.uniform(0.85, 1.1)
        pts.append((a, r))
    return pts


def clang():
    """2x2 sheet: four hard-edged comic bursts, dark rim, orange, yellow, cream heart."""
    im = Image.new("RGBA", (S, S))
    d = ImageDraw.Draw(im)
    rnd = random.Random(4)
    for c in range(4):
        cx, cy = S / 4 + (c % 2) * S / 2, S / 4 + (c // 2) * S / 2
        p = spikes(rnd, 11, 0.17 * S / 1, 0.0, 0.0) and spikes(rnd, 11, 0.5, 1.0, 0.09)
        for k, col in ((1.0, (52, 20, 10)), (0.89, (255, 106, 16)), (0.68, (255, 190, 36)), (0.42, (255, 246, 206))):
            d.polygon([(cx + math.cos(a) * r * k * 0.235 * S, cy + math.sin(a) * r * k * 0.235 * S) for a, r in p], fill=col + (255,))
    save(im, "of_clang_2x2", 1024)


def wedge():
    """A fat cartoon spark, pointed at the back, lying along the picture's width."""
    im = Image.new("RGBA", (S, S))
    d = ImageDraw.Draw(im)
    for k, v in ((1.0, 150), (0.62, 255)):
        pts = []
        for i in range(41):
            u = i / 40
            w = math.sin(min(1, u * 1.18) * math.pi) ** 0.8 * (0.35 + 0.65 * u) if u < 0.85 else math.sin(min(1, u * 1.18) * math.pi) ** 0.8 * 0.95
            pts.append((S * (0.06 + 0.88 * u), max(0.0, w) * 0.15 * S * k))
        d.polygon([(x, S / 2 - w) for x, w in pts] + [(x, S / 2 + w) for x, w in pts[::-1]], fill=(v, v, v, 255))
    im.paste((0, 0, 0, 0), (int(S * 0.8), 0, S, S))
    save(im, "of_wedge", 256)


def glow(im, r):
    halo = im.filter(ImageFilter.GaussianBlur(r))
    halo.putalpha(halo.getchannel("A").point(lambda v: int(min(255, v * 0.8))))
    white = Image.new("RGBA", im.size, (255, 255, 255, 0))
    white.putalpha(halo.getchannel("A"))
    return Image.alpha_composite(white, im)


def clock_ring():
    """Clock face rim: two rings, sixty minute marks, twelve long hour marks with small gears between them."""
    im = Image.new("RGBA", (S, S), (255, 255, 255, 0))
    d = ImageDraw.Draw(im)
    c, W = S / 2, (255, 255, 255, 255)
    circ = lambda r, w: d.ellipse([c - r, c - r, c + r, c + r], outline=W, width=w)
    circ(0.47 * S, 16); circ(0.452 * S, 5); circ(0.36 * S, 9)
    for i in range(60):
        a = i * math.pi / 30
        big = i % 5 == 0
        r0, r1, w = (0.375, 0.44, 15) if big else (0.42, 0.44, 6)
        d.line([(c + math.cos(a) * r0 * S, c + math.sin(a) * r0 * S), (c + math.cos(a) * r1 * S, c + math.sin(a) * r1 * S)], fill=W, width=w)
    save(glow(im, 14), "of_clock_ring", 1024)


def clock_gear():
    """An outlined gear with six spokes and an inner toothed hub, drawn as one line of light."""
    im = Image.new("RGBA", (S, S), (255, 255, 255, 0))
    d = ImageDraw.Draw(im)
    c, W = S / 2, (255, 255, 255, 255)
    def teeth(n, r0, r1, w):
        pts = []
        for i in range(n):
            for u, r in ((0, r0), (0.4, r0), (0.52, r1), (0.88, r1)):
                a = (i + u) * 2 * math.pi / n
                pts.append((c + math.cos(a) * r * S, c + math.sin(a) * r * S))
        d.line(pts + pts[:2], fill=W, width=w, joint="curve")
    teeth(24, 0.425, 0.468, 14)
    teeth(12, 0.115, 0.15, 11)
    for r, w in ((0.36, 9), (0.05, 9)):
        d.ellipse([c - r * S, c - r * S, c + r * S, c + r * S], outline=W, width=w)
    for i in range(6):
        a = (i + 0.5) * math.pi / 3
        n = (-math.sin(a), math.cos(a))
        for s in (-1, 1):
            d.line([(c + math.cos(a) * q * S + n[0] * s * h * S, c + math.sin(a) * q * S + n[1] * s * h * S) for q, h in ((0.16, 0.03), (0.355, 0.016))], fill=W, width=9)
    save(glow(im, 14), "of_clock_gear", 1024)


clang(); wedge(); clock_ring(); clock_gear()
o = Image.new("RGB", (1600, 400), (40, 36, 50))
for i, n in enumerate(("of_clang_2x2", "of_wedge", "of_clock_ring", "of_clock_gear")):
    m = Image.open(SIM / f"{n}.png").convert("RGBA").resize((396, 396)); o.paste(m, (i * 400, 0), m)
o.save(sys.argv[1])
