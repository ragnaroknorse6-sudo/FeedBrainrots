"""Drawn textures for the Cometclaw effects. python make_textures.py [sheet.png]"""
import math
import random
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

HERE = Path(__file__).resolve().parent
SIM = Path.home() / ".claude/skills/roblox-vfx/sim/textures"
S = 2048
W = (255, 255, 255, 255)


def save(im, name, size):
    im = im.resize((size, size), Image.LANCZOS)
    for d in (HERE / "textures", SIM):
        im.save(d / f"{name}.png")


def glow(im, r, k=0.8):
    a = im.getchannel("A").filter(ImageFilter.GaussianBlur(r)).point(lambda v: int(min(255, v * k)))
    white = Image.new("RGBA", im.size, (255, 255, 255, 0))
    white.putalpha(a)
    return Image.alpha_composite(white, im)


def ice():
    """Crystal skin, root at the bottom: deep blue, then cyan, then a white point, with sharp facets and pale veins."""
    n, rnd = 1024, random.Random(2)
    v = 1 - np.linspace(0, 1, n)[:, None] * np.ones((1, n))
    stops = [(0, (10, 28, 100)), (0.25, (16, 72, 190)), (0.52, (40, 146, 236)), (0.78, (140, 218, 255)), (1, (248, 254, 255))]
    base = np.stack([np.interp(v, [s[0] for s in stops], [s[1][c] for s in stops]) for c in range(3)], -1)
    im = Image.fromarray(np.full((n, n), 128, "uint8"))
    d = ImageDraw.Draw(im)
    for _ in range(46):  # hard-edged streaks along the crystal
        x, y, w, h = rnd.uniform(0, n), rnd.uniform(-100, n), rnd.uniform(14, 70), rnd.uniform(160, 520)
        d.polygon([(x, y), (x + w, y + h * 0.3), (x + w * 0.6, y + h), (x - w * 0.3, y + h * 0.7)], fill=rnd.choice((66, 90, 164, 200)))
    base *= (0.62 + 0.76 * np.asarray(im, float)[..., None] / 255)
    veins = Image.new("L", (n, n), 0)
    d = ImageDraw.Draw(veins)
    for _ in range(18):
        x, y = rnd.uniform(0, n), rnd.uniform(0, n)
        for _ in range(4):
            x2, y2 = x + rnd.uniform(-60, 60), y - rnd.uniform(40, 130)
            d.line((x, y, x2, y2), fill=220, width=rnd.choice((3, 4, 6)))
            x, y = x2, y2
    k = np.asarray(veins, float)[..., None] / 255 * 0.7
    base = base * (1 - k) + np.array([232, 250, 255]) * k
    out = np.dstack([np.clip(base, 0, 255), np.full((n, n), 255)]).astype("uint8")
    im = Image.fromarray(out, "RGBA")
    for p in (HERE / "textures", SIM):
        im.save(p / "cc_ice.png")


def flake():
    """A six-armed snowflake of light with straight side branches."""
    im = Image.new("RGBA", (S, S), (255, 255, 255, 0))
    d = ImageDraw.Draw(im)
    c = S / 2
    P = lambda a, r, off=0.0: (c + (math.cos(a) * r - math.sin(a) * off) * S, c + (math.sin(a) * r + math.cos(a) * off) * S)
    for i in range(6):
        a = i * math.pi / 3 + math.pi / 6
        d.polygon([P(a, 0.03, 0.013), P(a, 0.40, 0.012), P(a, 0.47, 0), P(a, 0.40, -0.012), P(a, 0.03, -0.013)], fill=W)
        for r, l in ((0.13, 0.075), (0.22, 0.115), (0.31, 0.085)):
            for s in (-1, 1):
                b = a + s * math.pi / 3
                x, y = P(a, r)
                q = (x + math.cos(b) * l * S, y + math.sin(b) * l * S)
                nx, ny = -math.sin(b) * 0.010 * S, math.cos(b) * 0.010 * S
                d.polygon([(x + nx, y + ny), q, (x - nx, y - ny)], fill=W)
        d.polygon([P(a, 0.40, 0), P(a, 0.43, 0.026), P(a, 0.48, 0), P(a, 0.43, -0.026)], fill=W)
    hexa = lambda r: [P(i * math.pi / 3, r) for i in range(7)]
    d.line(hexa(0.09), fill=W, width=18, joint="curve")
    d.line(hexa(0.045), fill=W, width=14, joint="curve")
    save(glow(im, 26), "cc_flake", 1024)


def sign():
    """The great snowflake for the floor: thin fern-like arms that taper to points, so it holds up at any size."""
    im = Image.new("RGBA", (S, S), (255, 255, 255, 0))
    d = ImageDraw.Draw(im)
    c = S / 2

    def barb(x, y, a, length, w):
        nx, ny = -math.sin(a) * w, math.cos(a) * w
        d.polygon([(x + nx, y + ny), (x + math.cos(a) * length, y + math.sin(a) * length), (x - nx, y - ny)], fill=W)

    for i in range(6):
        a = i * math.pi / 3 + math.pi / 6
        barb(c, c, a, 0.485 * S, 0.0085 * S)
        for j in range(13):
            r = 0.075 + 0.030 * j
            l = S * (0.018 + 0.115 * math.sin(math.pi * min(1, (r - 0.03) / 0.47)) * (1 if j % 3 == 1 else 0.42))
            for s in (-1, 1):
                b = a + s * math.pi / 3
                x, y = c + math.cos(a) * r * S, c + math.sin(a) * r * S
                barb(x, y, b, l, 0.0052 * S if j % 3 == 1 else 0.0034 * S)
                if j % 3 == 1:
                    for u in (0.35, 0.6):
                        for q in (-1, 1):
                            barb(x + math.cos(b) * l * u, y + math.sin(b) * l * u, b + q * math.pi / 3, l * 0.3 * (1.2 - u), 0.0028 * S)
    P = lambda a, r: (c + math.cos(a) * r * S, c + math.sin(a) * r * S)
    for r, w in ((0.05, 12), (0.105, 9)):
        d.line([P(k * math.pi / 3 + math.pi / 6, r) for k in range(8)], fill=W, width=w, joint="curve")
    save(glow(glow(im, 34, 0.55), 9, 0.8), "cc_sign", 1024)


def frost():
    """Frost on the floor: jagged ferns of ice running out from the middle, thinning to points."""
    im = Image.new("RGBA", (S, S), (255, 255, 255, 0))
    d = ImageDraw.Draw(im)
    rnd = random.Random(7)
    c = S / 2

    def fern(x, y, a, length, w, depth):
        steps = max(3, int(length / 60))
        for i in range(steps):
            u = i / steps
            a += rnd.uniform(-0.16, 0.16)
            x2, y2 = x + math.cos(a) * length / steps, y + math.sin(a) * length / steps
            d.line((x, y, x2, y2), fill=(255, 255, 255, 255 - depth * 45), width=max(2, int(w * (1 - u))))
            if depth < 2 and i:
                for s in (-1, 1):
                    if rnd.random() < 0.85:
                        fern(x2, y2, a + s * rnd.uniform(0.7, 1.0), length * (1 - u) * rnd.uniform(0.22, 0.4), w * 0.55 * (1 - u) + 2, depth + 1)
            x, y = x2, y2

    for i in range(15):
        fern(c, c, (i + rnd.uniform(-0.3, 0.3)) * 2 * math.pi / 15, S * rnd.uniform(0.3, 0.46), 30, 0)
    soft = glow(im, 34, 1.1)
    a = np.asarray(soft).copy()
    yy, xx = np.mgrid[0:S, 0:S]
    r = np.hypot(xx - c, yy - c) / (S / 2)
    a[..., 3] = (a[..., 3] * np.clip((0.97 - r) * 6, 0, 1)).astype("uint8")
    save(Image.fromarray(a, "RGBA"), "cc_frost", 1024)


def splinter():
    """2x2 sheet: four faceted ice slivers, upright, half light and half shade."""
    im = Image.new("RGBA", (S, S), (255, 255, 255, 0))
    d = ImageDraw.Draw(im)
    rnd = random.Random(12)
    for k in range(4):
        cx, cy = S / 4 + (k % 2) * S / 2, S / 4 + (k // 2) * S / 2
        h, w = 0.21 * S, rnd.uniform(0.045, 0.085) * S
        top, bot = (cx + rnd.uniform(-20, 20), cy - h), (cx + rnd.uniform(-20, 20), cy + h * rnd.uniform(0.75, 1))
        l, r = (cx - w, cy + rnd.uniform(-0.05, 0.08) * S), (cx + w, cy + rnd.uniform(-0.05, 0.08) * S)
        m = (cx + rnd.uniform(-0.3, 0.3) * w, cy + rnd.uniform(-0.02, 0.05) * S)
        for tri, g in (((top, l, m), 255), ((top, r, m), 205), ((bot, l, m), 190), ((bot, r, m), 140)):
            d.polygon(tri, fill=(g, g, g, 255))
    save(im, "cc_splinter_2x2", 512)


(HERE / "textures").mkdir(exist_ok=True)
ice(); flake(); sign(); frost(); splinter()
if len(sys.argv) > 1:
    o = Image.new("RGB", (1600, 400), (20, 24, 44))
    for i, n in enumerate(("cc_ice", "cc_sign", "cc_frost", "cc_splinter_2x2")):
        m = Image.open(SIM / f"{n}.png").convert("RGBA").resize((396, 396)); o.paste(m, (i * 400, 0), m)
    o.save(sys.argv[1])
