"""Draws the particle pictures used by the creature effects into sprites/.

python make_sprites.py            needs numpy and pillow

Shapes are white and grey, because Roblox multiplies them by the emitter's
colour. Foods, and the few shapes in COLOURED, keep their own colours.
"""
import math, os
import numpy as np
from PIL import Image, ImageChops, ImageDraw, ImageFilter

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "sprites")
N, K = 256, 3  # final size, supersampling
W = N * K
C = W / 2
rng = np.random.default_rng(3)
ax = (np.arange(W) + 0.5) / W * 2 - 1
X, Y = np.meshgrid(ax, ax)
R, A = np.hypot(X, Y), np.arctan2(Y, X)
SHAPES = {}


def P(x, y):
    return (C + x * C, C + y * C)


def pts(points):
    return [P(*p) for p in points]


def polar(f, n=360):
    return [(f(a) * math.cos(a), f(a) * math.sin(a)) for a in np.linspace(0, 2 * math.pi, n, endpoint=False)]


def rot(points, deg, dx=0, dy=0, s=1):
    c, d = math.cos(math.radians(deg)), math.sin(math.radians(deg))
    return [((x * c - y * d) * s + dx, (x * d + y * c) * s + dy) for x, y in points]


def lens(length, width, n=40):
    t = np.linspace(0, 1, n)
    up = [(-length / 2 + length * i, -width / 2 * math.sin(math.pi * i) ** 0.8) for i in t]
    return up + [(x, -y) for x, y in reversed(up)]


class Art:
    def __init__(self):
        self.im = Image.new("RGBA", (W, W), (0, 0, 0, 0))
        self.d = ImageDraw.Draw(self.im)

    def poly(self, points, fill=255):
        self.d.polygon(pts(points), fill=col(fill))

    def line(self, points, width, fill=255):
        self.d.line(pts(points), fill=col(fill), width=int(width * C), joint="curve")
        for x, y in (points[0], points[-1]):
            self.dot(x, y, width / 2, fill)

    def dot(self, x, y, r, fill=255, ry=None):
        ry = ry or r
        self.d.ellipse([*P(x - r, y - ry), *P(x + r, y + ry)], fill=col(fill))

    def ring(self, x, y, r, width, fill=255, ry=None):
        ry = ry or r
        self.d.ellipse([*P(x - r, y - ry), *P(x + r, y + ry)], outline=col(fill), width=int(width * C))


def col(v):
    if isinstance(v, int):
        return (v, v, v, 255)
    if isinstance(v, str):
        return tuple(int(v[i : i + 2], 16) for i in (1, 3, 5)) + (255,)
    return v


def finish(im, glow=0.35, blur=0.06):
    """A soft halo in the shape's own colours, behind it."""
    if glow:
        soft = im.filter(ImageFilter.GaussianBlur(blur * W))
        a = np.asarray(soft).astype(float)
        rgb = a[..., :3] / np.maximum(a[..., 3:], 1) * 255
        halo = np.dstack([np.clip(rgb, 0, 255), np.clip(a[..., 3] * glow * 1.6, 0, 255)]).astype(np.uint8)
        back = Image.fromarray(halo, "RGBA")
        back.alpha_composite(im)
        im = back
    im = im.resize((N, N), Image.LANCZOS)
    a = np.asarray(im).copy()  # the edge of the picture must be empty
    edge = np.minimum.reduce([*np.meshgrid(np.arange(N), np.arange(N)), *np.meshgrid(np.arange(N)[::-1], np.arange(N)[::-1])])
    a[..., 3] = (a[..., 3] * np.clip(edge / 6, 0, 1)).astype(np.uint8)
    return Image.fromarray(a, "RGBA")


def shape(glow=0.35, blur=0.06):
    def wrap(f):
        def make():
            art = Art()
            f(art)
            return finish(art.im, glow, blur)
        SHAPES[f.__name__] = make
        return f
    return wrap


def field(f):
    """A shape from maths: f returns alpha, or (brightness, alpha), 0..1."""
    def make():
        got = f()
        light, alpha = got if isinstance(got, tuple) else (1, got)
        light = np.broadcast_to(np.clip(light, 0, 1), alpha.shape) * 255
        im = np.dstack([light, light, light, np.clip(alpha, 0, 1) * 255]).astype(np.uint8)
        return finish(Image.fromarray(im, "RGBA"), 0)
    SHAPES[f.__name__] = make
    return f


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def noise(scale, seed):
    small = np.random.default_rng(seed).random((scale, scale)) * 255
    return np.asarray(Image.fromarray(small.astype(np.uint8)).resize((W, W), Image.BICUBIC)) / 255.0


# ---- light ----
@field
def Glow(): return np.clip(1 - R, 0, 1) ** 2.2 + smooth(0.32, 0.1, R)
@field
def Spark(): return smooth(0.95, 0, np.abs(X)) ** 1.5 * np.exp(-((Y / (0.10 * np.clip(1 - np.abs(X), 0.02, 1))) ** 2))
@field
def Star4():
    ray = lambda a, b: np.clip(1 - np.abs(a) * 1.05, 0, 1) ** 1.6 * np.exp(-np.abs(b) / (0.012 + 0.06 * np.clip(1 - np.abs(a), 0, 1)))
    u, v = (X + Y) / 1.414, (X - Y) / 1.414
    return ray(X, Y) + ray(Y, X) + 0.5 * ray(u * 1.7, v * 1.7) + 0.5 * ray(v * 1.7, u * 1.7) + np.exp(-(R / 0.13) ** 2)
@field
def Ring(): return smooth(0.62, 0.86, R) * smooth(0.95, 0.88, R) * (0.75 + 0.25 * noise(12, 1))
@field
def RingThin(): return np.exp(-(((R - 0.86) / 0.022) ** 2)) + 0.35 * np.exp(-(((R - 0.8) / 0.08) ** 2))
@field
def Smoke():
    n = 0.55 * noise(6, 2) + 0.3 * noise(13, 3) + 0.15 * noise(28, 4)
    return 0.65 + 0.6 * (n - 0.4), smooth(0.92, 0.2, R + (n - 0.5) * 0.7)
@field
def Flame():
    y = (Y + 1) / 2
    w = 0.62 * np.sin(np.pi * np.clip(y, 0, 1) ** 1.7) + 0.02
    x = X + 0.13 * np.sin(y * 7) * (1 - y)
    body = smooth(1, 0.72, np.abs(x) / w) * smooth(0.03, 0.12, y) * smooth(0.98, 0.9, y)
    core = smooth(0.8, 0, np.abs(x) / w) * smooth(0.35, 0.8, y)
    return 0.6 + 0.4 * core, body
@field
def Corona():
    rays = 0.5 + 0.5 * np.sin(A * 9 + 3 * noise(5, 7) * 3) * np.sin(A * 23)
    edge = np.exp(-np.abs(R - 0.5) / 0.03)
    return edge + (R > 0.5) * np.clip(1 - (R - 0.5) / (0.18 + 0.28 * rays), 0, 1) ** 2 * 0.8
@field
def Vortex():
    arms = 0.5 + 0.5 * np.cos(3 * A + 9 * np.log(R + 0.12))
    return smooth(0.12, 0.3, R) * smooth(0.97, 0.5, R) * arms**1.6 + np.exp(-(((R - 0.2) / 0.035) ** 2))
@field
def Beamlet(): return np.exp(-((X / 0.16) ** 2)) * smooth(1, 0.5, np.abs(Y))
@field
def Slash():
    d = np.hypot(X, Y + 0.75)
    ang = np.arctan2(X, Y + 0.75)
    w = 0.26 * np.clip(1 - (np.abs(ang) / 0.95) ** 2, 0, 1)
    return smooth(1.18 - w - 0.02, 1.18 - w * 0.25, d) * smooth(1.2, 1.17, d) * (w > 0)
@field
def Galaxy():
    arms = 0.5 + 0.5 * np.cos(2 * A - 7 * np.log(R + 0.1))
    dots = (np.random.default_rng(5).random((W // 8, W // 8)) > 0.975).repeat(8, 0).repeat(8, 1)
    dots = np.pad(dots, ((0, W - dots.shape[0]), (0, W - dots.shape[1])))
    return smooth(0.95, 0.1, R) * (0.25 + 0.75 * arms**2) + np.exp(-((R / 0.14) ** 2)) + dots * smooth(0.95, 0.4, R)


# ---- the three creatures ----
@shape()
def Star5(a):
    p = [(0.8 * (1 if i % 2 == 0 else 0.45) * math.sin(i * math.pi / 5), -0.8 * (1 if i % 2 == 0 else 0.45) * math.cos(i * math.pi / 5)) for i in range(10)]
    a.poly(p)
    for i in range(0, 10, 2): a.poly([(0, 0), p[i], p[i + 1]], 205)
@shape(0.5)
def Comet(a):
    for w, l, v in ((0.30, 1.55, 130), (0.2, 1.3, 190)):
        a.poly([(0.55, -w), (0.55 - l, 0), (0.55, w)], v)
    a.dot(0.5, 0, 0.3); a.dot(0.56, -0.07, 0.12, 225)
@shape(0.3)
def Constellation(a):
    p = [(-0.72, 0.28), (-0.42, -0.1), (-0.05, -0.42), (0.3, -0.62), (0.52, -0.25), (0.16, 0.02), (0.38, 0.45), (-0.1, 0.6), (0.72, -0.55)]
    for i, j in ((0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 2), (5, 6), (6, 7), (7, 1), (3, 8)): a.line([p[i], p[j]], 0.02, 200)
    for i, (x, y) in enumerate(p): a.poly(rot(polar(lambda t: 0.13 * (0.35 + 0.65 * abs(math.cos(2 * t)) ** 6)), 0, x, y), 255)
@shape(0.3)
def StarSigil(a):
    a.ring(0, 0, 0.9, 0.03); a.ring(0, 0, 0.78, 0.015)
    for k, v in ((0, 255), (22.5, 170)):
        for i in range(8 if k else 4):
            a.poly(rot([(0, -0.12 if not k else -0.05), (0.76, 0), (0, 0.12 if not k else 0.05)], k + i * (45 if k else 90)), v)
    a.dot(0, 0, 0.16)
    for i in range(16): a.dot(0.84 * math.cos(i * math.pi / 8), 0.84 * math.sin(i * math.pi / 8), 0.028)
@shape()
def Paw(a):
    a.dot(0, 0.25, 0.38, 235, 0.32)
    for x, y in ((-0.5, -0.08), (-0.2, -0.42), (0.2, -0.42), (0.5, -0.08)): a.dot(x, y, 0.16, 255, 0.21)
@shape(0.25)
def Petal(a):
    a.poly([(0.42 * math.sin(math.pi * t) ** 0.8 * s, 0.85 - 1.65 * t + (0.14 * (1 - abs(s)) if t > 0.97 else 0)) for s, r in ((1, np.linspace(0, 1, 40)), (-1, np.linspace(1, 0, 40))) for t in r])
    for x in (-0.16, 0, 0.16): a.line([(x * 0.3, 0.6), (x, 0), (x * 1.1, -0.45)], 0.02, 200)
def bloom(a, rings, core=0.14):
    for n, l, w, off, v in rings:
        for i in range(n):
            q = rot(lens(l, w), i * 360 / n + off, *[f * l / 2 * 1.02 for f in (math.cos(math.radians(i * 360 / n + off)), math.sin(math.radians(i * 360 / n + off)))])
            a.poly(q, v)
            a.line([(0, 0), (l * 0.8 * math.cos(math.radians(i * 360 / n + off)), l * 0.8 * math.sin(math.radians(i * 360 / n + off)))], 0.014, max(v - 60, 0))
    a.dot(0, 0, core)
@shape()
def Lotus(a): bloom(a, ((8, 0.9, 0.36, 22.5, 150), (8, 0.74, 0.32, 0, 205), (6, 0.46, 0.24, 15, 250)))
@shape(0.3)
def FlowerSigil(a):
    a.ring(0, 0, 0.92, 0.025); a.ring(0, 0, 0.5, 0.015)
    for i in range(12):
        c, s = math.cos(i * math.pi / 6), math.sin(i * math.pi / 6)
        a.d.line(pts([(x, y) for x, y in rot(lens(0.42, 0.2), i * 30, c * 0.69, s * 0.69)] + [rot(lens(0.42, 0.2), i * 30, c * 0.69, s * 0.69)[0]]), fill=col(230), width=int(0.022 * C))
    bloom(a, ((6, 0.44, 0.22, 0, 220),), 0.1)
@shape(0.2)
def Bubble(a):
    a.dot(0, 0, 0.8, (255, 255, 255, 45)); a.ring(0, 0, 0.8, 0.06, 235); a.ring(0, 0, 0.7, 0.03, (255, 255, 255, 90))
    a.poly(rot(lens(0.5, 0.17), -45, -0.36, -0.38)); a.dot(0.36, 0.4, 0.08)
@shape()
def Drop(a):
    a.poly([(0.46 * math.sin(t) * math.sin(t / 2) ** 1.3 * 1.15, -0.78 * math.cos(t) * -1 * -1 if False else 0.12 - 0.85 * math.cos(t)) for t in np.linspace(0, 2 * math.pi, 120)], 215)
    a.poly(rot(lens(0.42, 0.13), 70, -0.17, 0.42))
@shape(0.25)
def Splash(a):
    for i in range(11):
        t = math.radians(-168 + i * 15.6); l = 0.52 + 0.34 * (i % 2)
        x, y = math.cos(t) * l * 0.95, math.sin(t) * l + 0.45
        b = math.cos(t) * 0.42
        a.poly([(b - 0.09, 0.5), (x, y), (b + 0.09, 0.5)], 200 + 50 * (i % 2)); a.dot(x, y, 0.06)
    a.dot(0, 0.52, 0.55, 225, 0.17); a.dot(0, 0.5, 0.4, 170, 0.1)
@shape(0.3)
def Snowflake(a):
    for i in range(6):
        a.line(rot([(0, 0), (0.84, 0)], i * 60), 0.075)
        for d, l in ((0.34, 0.2), (0.58, 0.24)):
            for s in (1, -1): a.line(rot([(d, 0), (d + l * 0.6, s * l)], i * 60), 0.055, 235)
    a.dot(0, 0, 0.13)
@shape(0.3)
def IceSpike(a):
    a.poly([(0, -0.9), (0.24, 0.35), (0, 0.9), (-0.24, 0.35)], 220); a.poly([(0, -0.9), (0.24, 0.35), (0.04, 0.5)], 255); a.poly([(0, 0.9), (-0.24, 0.35), (0.04, 0.5)], 150)
@shape(0.3)
def ClawPrint(a):
    a.poly([(0.1 + 0.62 * math.cos(t), 0.62 * math.sin(t)) for t in np.linspace(0.6, 5.6, 60)] + [(0.1 + 0.3 * math.cos(t), 0.26 * math.sin(t)) for t in np.linspace(5.3, 0.9, 60)], 245)
@shape(0.3)
def SnowSigil(a):
    a.poly(polar(lambda t: 0.93 / max(math.cos((t % (math.pi / 3)) - math.pi / 6), 0.1) * 0.93), (255, 255, 255, 60))
    p = [(0.9 * math.cos(i * math.pi / 3), 0.9 * math.sin(i * math.pi / 3)) for i in range(7)]
    a.line(p, 0.03); a.line([(x * 0.86, y * 0.86) for x, y in p], 0.014, 200)
    for i in range(6):
        a.line(rot([(0.12, 0), (0.72, 0)], i * 60), 0.05); a.line(rot([(0.36, -0.2), (0.5, 0), (0.36, 0.2)], i * 60), 0.035, 230)
        a.poly(rot(lens(0.22, 0.1), i * 60 + 30, 0.55 * math.cos(math.radians(i * 60 + 30)), 0.55 * math.sin(math.radians(i * 60 + 30))), 215)
@shape(0.3)
def Crack(a):
    g = np.random.default_rng(11)
    for i in range(7):
        t = i * 2 * math.pi / 7 + g.uniform(-0.2, 0.2); p = [(0, 0)]
        for k in range(1, 6): p.append((math.cos(t + g.uniform(-0.25, 0.25)) * k * 0.17, math.sin(t + g.uniform(-0.25, 0.25)) * k * 0.17))
        for k in range(5): a.line(p[k : k + 2], 0.08 - 0.014 * k)
        a.line([p[2], (p[2][0] + 0.2 * math.cos(t + 0.8), p[2][1] + 0.2 * math.sin(t + 0.8))], 0.03)


# ---- the mutations ----
@shape(0.2)
def Leaf(a):
    a.poly(rot(lens(1.6, 0.8), -50), 225); a.poly(rot(lens(1.6, 0.8)[:40], -50), 255); a.line(rot([(-0.95, 0), (0.7, 0)], -50), 0.04, 140)
    for x in (-0.4, -0.05, 0.3):
        for s in (1, -1): a.line(rot([(x, 0), (x + 0.2, 0.22 * s)], -50), 0.022, 150)
@shape()
def Coin(a):
    a.dot(0, 0, 0.78, 190); a.dot(-0.03, -0.03, 0.72, 255); a.ring(-0.03, -0.03, 0.58, 0.04, 185)
    a.poly(rot(polar(lambda t: 0.36 * (0.5 + 0.5 * abs(math.cos(2.5 * t)))), -90, -0.03, -0.03), 200)
@shape(0.3)
def Slime(a):
    a.poly(polar(lambda t: 0.55 + 0.09 * math.sin(3 * t + 1) + 0.07 * math.sin(5 * t)), 220)
    for x, y, r in ((0.72, 0.4, 0.13), (-0.66, 0.5, 0.1), (0.1, 0.8, 0.09)): a.dot(x, y, r, 220)
    a.poly(rot(lens(0.42, 0.16), -40, -0.22, -0.26)); a.ring(0.2, 0.15, 0.13, 0.03, 255)
@shape(0.45)
def Rune(a):
    a.d.rounded_rectangle([*P(-0.55, -0.8), *P(0.55, 0.8)], int(0.15 * C), outline=col(230), width=int(0.06 * C))
    a.ring(0, -0.3, 0.24, 0.07); a.dot(0, -0.3, 0.08); a.line([(0, -0.04), (0, 0.55)], 0.08); a.line([(-0.28, 0.2), (0, 0.38), (0.28, 0.2)], 0.08)
@shape(0.25)
def Gear(a):
    a.poly(polar(lambda t: 0.8 if (t * 8 / (2 * math.pi)) % 1 < 0.5 else 0.6, 720), 235)
    a.dot(0, 0, 0.45, 190); a.d.ellipse([*P(-0.24, -0.24), *P(0.24, 0.24)], fill=(0, 0, 0, 0)); a.ring(0, 0, 0.3, 0.07, 255)
@shape(0.4)
def Eye(a):
    a.poly(lens(1.75, 0.95), 255); a.dot(0, 0, 0.36, 120); a.poly(rot(lens(0.7, 0.18), 90), 20); a.dot(-0.13, -0.15, 0.08, 255)
@shape(0.3)
def Planet(a):
    a.d.arc([*P(-0.95, -0.3), *P(0.95, 0.3)], 180, 360, fill=col(190), width=int(0.07 * C)); a.dot(0, 0, 0.5, 215)
    for y, h in ((-0.2, 0.06), (0.1, 0.09)): a.dot(0, y, 0.44, 250, h)
    a.d.arc([*P(-0.95, -0.3), *P(0.95, 0.3)], 0, 180, fill=col(255), width=int(0.08 * C))
@shape(0.3)
def Prism(a):
    a.poly([(0, -0.8), (0.72, 0.5), (-0.72, 0.5)], 200); a.poly([(0, -0.8), (0.72, 0.5), (0.05, 0.12)], 255); a.poly([(-0.72, 0.5), (0.72, 0.5), (0.05, 0.12)], 165)
@shape(0.3)
def Feather(a):
    a.poly(rot(lens(1.6, 0.5), -60), 250); a.line(rot([(-0.98, 0), (0.7, 0)], -60), 0.035, 180)
    for x in (-0.3, 0.1, 0.35): a.poly(rot([(x, 0.05), (x - 0.18, 0.32), (x - 0.1, 0.32)], -60), (0, 0, 0, 0))
@shape(0.4)
def Cell(a):
    for x, y in ((-0.24, -0.22), (0.26, -0.18), (0.02, 0.27)): a.dot(x, y, 0.4, (255, 255, 255, 130)); a.ring(x, y, 0.4, 0.05); a.dot(x, y, 0.12)
@shape(0.5)
def Ember(a): a.poly([(-0.42, -0.1), (-0.2, -0.5), (0.22, -0.44), (0.5, -0.02), (0.3, 0.42), (-0.12, 0.52), (-0.46, 0.26)]); a.line([(-0.1, 0.3), (0.05, 0), (-0.12, -0.2)], 0.07, 90); a.line([(0.05, 0), (0.28, 0.08)], 0.06, 90)
@shape(0.45)
def Crescent(a):
    a.poly([(0.75 * math.cos(t), 0.75 * math.sin(t)) for t in np.linspace(0.9, 2 * math.pi - 0.9, 80)] + [(0.3 + 0.62 * math.cos(t), 0.62 * math.sin(t)) for t in np.linspace(2 * math.pi - 1.23, 1.23, 80)])
@shape(0.6, 0.05)
def Silk(a):
    t = np.linspace(-1, 1, 60)
    a.poly([(x * 0.88, 0.3 * math.sin(x * 4) - 0.17 * (1 - abs(x))) for x in t] + [(x * 0.88, 0.3 * math.sin(x * 4) + 0.17 * (1 - abs(x))) for x in t[::-1]], 220)
    a.line([(x * 0.8, 0.3 * math.sin(x * 4)) for x in t], 0.03)


# ---- signs ----
@shape()
def Heart(a): a.poly([(0.05 * 16 * math.sin(t) ** 3, -0.05 * (13 * math.cos(t) - 5 * math.cos(2 * t) - 2 * math.cos(3 * t) - math.cos(4 * t))) for t in np.linspace(0, 2 * math.pi, 120)]); a.poly(rot(lens(0.34, 0.13), -45, -0.36, -0.28), 200)
@shape()
def Plus(a): a.d.rounded_rectangle([*P(-0.2, -0.7), *P(0.2, 0.7)], int(0.1 * C), fill=col(255)); a.d.rounded_rectangle([*P(-0.7, -0.2), *P(0.7, 0.2)], int(0.1 * C), fill=col(255))
@shape()
def Arrow(a): a.poly([(0, -0.8), (0.6, -0.1), (0.25, -0.1), (0.25, 0.1), (-0.25, 0.1), (-0.25, -0.1), (-0.6, -0.1)]); a.poly([(-0.25, 0.25), (0.25, 0.25), (0.25, 0.42), (-0.25, 0.42)], 200); a.poly([(-0.25, 0.55), (0.25, 0.55), (0.25, 0.66), (-0.25, 0.66)], 150)
@shape()
def Note(a): a.dot(-0.35, 0.5, 0.24, 255, 0.18); a.dot(0.4, 0.36, 0.24, 255, 0.18); a.line([(-0.15, 0.48), (-0.15, -0.5)], 0.08); a.line([(0.6, 0.34), (0.6, -0.64)], 0.08); a.poly([(-0.19, -0.6), (0.64, -0.74), (0.64, -0.48), (-0.19, -0.34)])
@shape()
def Bolt(a): a.poly([(0.15, -0.9), (-0.5, 0.1), (-0.06, 0.1), (-0.2, 0.9), (0.52, -0.2), (0.06, -0.2), (0.36, -0.9)])
@shape(0.25)
def HitStar(a): a.poly([((0.92 if i % 2 == 0 else 0.42) * (1 if i % 4 else 0.78) * math.cos(i * math.pi / 10), (0.92 if i % 2 == 0 else 0.42) * (1 if i % 4 else 0.78) * math.sin(i * math.pi / 10)) for i in range(20)]); a.dot(0, 0, 0.26, 235)
@shape(0.2)
def ShieldHex(a):
    p = [(0.85 * math.sin(i * math.pi / 3), 0.85 * math.cos(i * math.pi / 3)) for i in range(6)]
    a.poly(p, (255, 255, 255, 60)); a.line(p + [p[0]], 0.08); a.line([(x * 0.7, y * 0.7) for x, y in p + [p[0]]], 0.03, 200)
@shape(0.2)
def Shell(a):
    for i in range(7):
        t = math.radians(-160 + i * 23.3); a.poly([(0, 0.62), (0.98 * math.cos(t - 0.2), 0.6 + 1.25 * math.sin(t - 0.2)), (0.98 * math.cos(t + 0.2), 0.6 + 1.25 * math.sin(t + 0.2))], 195 + 60 * (i % 2)); a.dot(0.94 * math.cos(t), 0.6 + 1.2 * math.sin(t), 0.16, 195 + 60 * (i % 2))
    a.poly([(-0.25, 0.55), (0.25, 0.55), (0.18, 0.75), (-0.18, 0.75)], 230)


# ---- shapes for creatures 004 to 034 ----
def disc(a, inner=0.8):
    a.dot(0, 0, 0.9, (255, 255, 255, 40)); a.ring(0, 0, 0.92, 0.035); a.ring(0, 0, inner, 0.016, 210)
def around(n, r, f, turn=0):
    """Calls f(points -> points moved to place i of n on a circle, pointing outward)."""
    for i in range(n):
        d = i * 360 / n + turn; c, s = math.cos(math.radians(d)), math.sin(math.radians(d))
        f(lambda p, d=d, c=c, s=s: rot(p, d, r * c, r * s))
BOLT = [(-0.1, -0.85), (0.38, -0.85), (0.12, -0.2), (0.45, -0.2), (-0.25, 0.9), (0.0, 0.1), (-0.38, 0.1)]
CROWN = [(-0.75, 0.5), (-0.85, -0.35), (-0.42, 0.05), (0, -0.65), (0.42, 0.05), (0.85, -0.35), (0.75, 0.5)]
@shape(0.2)
def Rock(a):
    a.poly([(-0.7, 0.1), (-0.45, -0.5), (0.1, -0.68), (0.62, -0.32), (0.72, 0.28), (0.25, 0.65), (-0.4, 0.58)], 200)
    a.poly([(-0.45, -0.5), (0.1, -0.68), (0.15, -0.1), (-0.3, 0.05)], 255); a.poly([(0.15, -0.1), (0.72, 0.28), (0.25, 0.65), (-0.05, 0.4)], 150)
@shape()
def Thorn(a):
    a.poly([(0, -0.9), (0.2, 0.1), (0.42, 0.75), (0, 0.55), (-0.42, 0.75), (-0.2, 0.1)]); a.line([(0, -0.6), (0, 0.45)], 0.05, 170)
@shape()
def Crown(a):
    a.poly(CROWN, 235); a.poly([(-0.75, 0.42), (0.75, 0.42), (0.72, 0.66), (-0.72, 0.66)])
    for x, y in ((-0.85, -0.38), (0, -0.7), (0.85, -0.38)): a.dot(x, y, 0.1)
    for x in (-0.4, 0, 0.4): a.dot(x, 0.24, 0.08, 150)
@shape(0.25)
def Mushroom(a):
    a.poly([(-0.2, 0), (0.2, 0), (0.28, 0.8), (-0.28, 0.8)], 225)
    a.poly([(0.85 * math.cos(t), 0.12 + 0.85 * math.sin(t)) for t in np.linspace(math.pi, 2 * math.pi, 60)])
    for x, y, r in ((-0.4, -0.15, 0.13), (0.1, -0.42, 0.16), (0.48, -0.08, 0.1)): a.dot(x, y, r, 165)
@shape(0.25)
def Tree(a):
    a.poly([(-0.1, 0.1), (0.1, 0.1), (0.2, 0.9), (-0.2, 0.9)], 190)
    for x, y, r in ((-0.42, 0, 0.36), (0.42, 0, 0.36), (0, -0.08, 0.46), (-0.22, -0.4, 0.36), (0.24, -0.42, 0.34)): a.dot(x, y, r, 235)
    for x, y in ((-0.45, -0.05), (0.05, -0.45), (0.4, -0.12), (-0.1, 0.05)): a.dot(x, y, 0.09, 255)
@shape(0.3)
def Cloud(a):
    for x, y, r in ((-0.48, 0.14, 0.32), (0.5, 0.16, 0.3), (-0.12, -0.12, 0.44), (0.3, -0.04, 0.36)): a.dot(x, y, r, 240)
    a.poly([(-0.5, 0.1), (0.5, 0.1), (0.52, 0.46), (-0.5, 0.46)], 240)
@shape()
def Bell(a):
    a.ring(0, -0.68, 0.14, 0.06); a.dot(0, 0.66, 0.15, 200)
    a.poly([(0.2 * s + 0.42 * s * t ** 2.2, -0.6 + 1.1 * t) for s, r in ((1, np.linspace(0, 1, 30)), (-1, np.linspace(1, 0, 30))) for t in r]); a.line([(-0.68, 0.52), (0.68, 0.52)], 0.12)
@shape()
def Blade(a):
    a.poly([(0, -0.95), (0.17, -0.65), (0.13, 0.45), (-0.13, 0.45), (-0.17, -0.65)]); a.line([(0, -0.7), (0, 0.4)], 0.04, 170)
    a.line([(-0.32, 0.48), (0.32, 0.48)], 0.1); a.line([(0, 0.5), (0, 0.85)], 0.1, 210)
@shape()
def Hammer(a):
    a.line([(0, -0.2), (0, 0.85)], 0.16, 200); a.poly([(-0.65, -0.75), (0.5, -0.75), (0.72, -0.5), (0.5, -0.2), (-0.65, -0.2)]); a.line([(-0.4, -0.7), (-0.4, -0.25)], 0.05, 160)
@shape(0.5)
def Hand(a):
    a.dot(0, 0.32, 0.36)
    for x, y, h in ((-0.36, -0.2, 0.3), (-0.13, -0.42, 0.2), (0.12, -0.44, 0.2), (0.35, -0.24, 0.28)): a.line([(x * 0.7, 0.2), (x, y)], 0.17)
    a.line([(0.25, 0.4), (0.66, 0.12)], 0.17)
@shape(0.4)
def Moth(a):
    for s in (1, -1):
        a.poly([(s * x, y) for x, y in ((0.04, 0), (0.45, -0.72), (0.9, -0.62), (0.82, -0.05), (0.4, 0.12))], 235); a.poly([(s * x, y) for x, y in ((0.04, 0.05), (0.62, 0.18), (0.6, 0.62), (0.28, 0.72))], 205)
        a.dot(s * 0.58, -0.36, 0.17, 120); a.dot(s * 0.58, -0.36, 0.09); a.line([(0, -0.3), (s * 0.24, -0.8)], 0.04)
    a.poly(rot(lens(0.95, 0.18), 90))
@shape()
def Clover(a):
    for d in (45, 135, 225, 315):
        for k in (-16, 16): t = math.radians(d + k); a.dot(0.42 * math.cos(t), 0.42 * math.sin(t) - 0.08, 0.24, 240)
    a.dot(0, -0.08, 0.16, 190); a.line([(0, 0), (0.14, 0.85)], 0.07, 220)
@shape()
def Antler(a):
    for s in (1, -1):
        a.line([(s * x, y) for x, y in ((0.08, 0.8), (0.25, 0.3), (0.6, -0.05), (0.72, -0.75))], 0.11)
        for p in (((0.3, 0.25), (0.18, -0.35)), ((0.5, 0.05), (0.42, -0.6)), ((0.66, -0.25), (0.92, -0.45))): a.line([(s * x, y) for x, y in p], 0.08)
@shape(0.5)
def Bow(a):
    for i, c in enumerate(("#FF4B5C", "#FF9A2E", "#FFE94A", "#3BE477", "#3BA8FF", "#9A6BFF")):
        a.line([((0.86 - 0.09 * i) * math.cos(t), 0.45 + (0.86 - 0.09 * i) * math.sin(t)) for t in np.linspace(math.pi, 2 * math.pi, 70)], 0.095, c)
@shape()
def GearSigil(a):
    disc(a, 0.62)
    around(16, 0.82, lambda m: a.poly(m([(-0.07, -0.08), (0.12, -0.06), (0.12, 0.06), (-0.07, 0.08)])))
    around(6, 0.4, lambda m: a.poly(m([(-0.36, -0.05), (0.2, -0.05), (0.2, 0.05), (-0.36, 0.05)]))); a.ring(0, 0, 0.3, 0.06); a.dot(0, 0, 0.1)
@shape()
def LeafSigil(a):
    disc(a)
    around(8, 0.55, lambda m: a.poly(m(lens(0.44, 0.24)))); around(8, 0.55, lambda m: a.line(m([(-0.2, 0), (0.18, 0)]), 0.02, 140)); around(8, 0.32, lambda m: a.poly(m(lens(0.28, 0.14)), 200), 22.5); a.ring(0, 0, 0.14, 0.04)
@shape()
def SunSigil(a):
    disc(a, 0.84)
    around(16, 0.58, lambda m: a.poly(m([(-0.12, -0.08), (0.24, 0), (-0.12, 0.08)]))); a.ring(0, 0, 0.4, 0.05); a.dot(0, 0, 0.26)
@shape()
def MoonSigil(a):
    disc(a)
    around(6, 0.62, lambda m: a.ring(*m([(0, 0)])[0], 0.1, 0.035)); a.dot(0, 0, 0.42); a.dot(0.16, -0.06, 0.34, (0, 0, 0, 0))
    around(12, 0.86, lambda m: a.dot(*m([(0, 0)])[0], 0.03))
@shape()
def BoltSigil(a):
    disc(a)
    around(6, 0.56, lambda m: a.poly(m([(y * 0.28, x * 0.3) for x, y in BOLT]))); a.ring(0, 0, 0.24, 0.04); a.dot(0, 0, 0.12)
@shape()
def NoteSigil(a):
    for r in (0.92, 0.74, 0.69, 0.64, 0.59, 0.54): a.ring(0, 0, r, 0.016 if r < 0.9 else 0.035)
    for i in range(8):
        t = i * math.pi / 4; r = 0.56 + 0.06 * (i % 3); x, y = r * math.cos(t), r * math.sin(t); a.dot(x, y, 0.07, 255, 0.055); a.line([(x + 0.06, y), (x + 0.06, y - 0.2)], 0.025)
    a.ring(0, 0, 0.3, 0.03); a.ring(0, 0, 0.18, 0.03); a.dot(0, 0, 0.08)
@shape(0.5)
def EyeSigil(a):
    disc(a)
    a.poly(lens(1.2, 0.72), 235); a.dot(0, 0, 0.26, 90); a.poly(rot(lens(0.46, 0.13), 90)); around(12, 0.68, lambda m: a.poly(m([(-0.06, -0.035), (0.12, 0), (-0.06, 0.035)])))
@shape(0.25)
def RockSigil(a):
    disc(a, 0.86)
    around(7, 0.6, lambda m: a.poly(m([(-0.2, -0.16), (0.12, -0.24), (0.22, 0.02), (0.1, 0.23), (-0.2, 0.15)]), 225)); a.poly(polar(lambda t: 0.28 + 0.04 * math.sin(5 * t), 60))
@shape()
def PrismSigil(a):
    disc(a)
    for k in (0, 40, 80): a.line(rot([(0, -0.78), (0.675, 0.39), (-0.675, 0.39), (0, -0.78)], k), 0.035)
    around(6, 0.36, lambda m: a.poly(m([(-0.14, 0), (0, -0.09), (0.16, 0), (0, 0.09)]))); a.dot(0, 0, 0.12)


# ---- foods (their own colours) ----
INK = "#3A2018"
def outlined(f):
    def make():
        art = Art(); f(art)
        big = art.im.getchannel("A").filter(ImageFilter.MaxFilter(2 * int(0.018 * C) + 1))
        back = Image.new("RGBA", (W, W), col(INK)[:3] + (0,)); back.putalpha(big)
        back.alpha_composite(art.im)
        return finish(back, 0)
    SHAPES[f.__name__] = make
    return f
@outlined
def BreadCrumb(a):
    a.poly(polar(lambda t: 0.6 + 0.06 * math.sin(5 * t) + 0.05 * math.sin(9 * t + 2)), "#C98A3E"); a.poly(rot(polar(lambda t: 0.45 + 0.05 * math.sin(6 * t)), 0, -0.05, -0.06), "#F2CB84")
    for x, y in ((-0.2, -0.1), (0.15, 0.12), (0.05, -0.28), (-0.12, 0.2)): a.dot(x, y, 0.05, "#D9A24F")
@outlined
def Taco(a):
    for i in range(7): t = math.radians(200 + i * 23); a.dot(0.06 + 0.62 * math.cos(t), 0.22 + 0.62 * math.sin(t), 0.17, ("#5FC23A", "#E2412E", "#7A4424")[i % 3])
    a.poly([(0.78 * math.cos(t), 0.42 + 0.86 * math.sin(t)) for t in np.linspace(math.pi, 2 * math.pi, 60)], "#F6B73C")
    for x, y in ((-0.35, 0.1), (0, -0.2), (0.3, 0.12), (0, 0.18)): a.dot(x, y, 0.05, "#DB8F1F")
@outlined
def Banana(a):
    o = [(0.78 * math.cos(t), -0.35 + 0.95 * math.sin(t)) for t in np.linspace(0.12, math.pi - 0.12, 50)]
    a.poly(o + [(0.62 * math.cos(t), -0.42 + 0.52 * math.sin(t)) for t in np.linspace(math.pi - 0.1, 0.1, 50)], "#FFD92E"); a.line([(0.6 * math.cos(t), -0.3 + 0.72 * math.sin(t)) for t in np.linspace(0.4, 2.7, 30)], 0.05, "#F2B81A")
    for x in (-0.72, 0.72): a.dot(x, -0.33, 0.09, "#6B4A1C")
@outlined
def Noodles(a):
    for i in range(5): a.line([(-0.5 + i * 0.25 + 0.05 * math.sin(6 * y + i), y) for y in np.linspace(-0.62, 0.05, 20)], 0.09, "#FFE08A")
    a.line([(0.2, -0.85), (0.5, 0.1)], 0.05, "#8A4A22"); a.line([(0.4, -0.85), (0.6, 0.1)], 0.05, "#8A4A22")
    a.poly([(0.8 * math.cos(t), 0.02 + 0.75 * math.sin(t)) for t in np.linspace(0, math.pi, 50)], "#E2412E"); a.poly([(-0.84, -0.04), (0.84, -0.04), (0.8, 0.1), (-0.8, 0.1)], "#FFF3E0"); a.line([(-0.55, 0.32), (0.55, 0.32)], 0.05, "#FFD36B")
@outlined
def IceCream(a):
    a.poly([(-0.42, 0), (0.42, 0), (0, 0.9)], "#E0A052")
    for i in range(3): a.line([(-0.3 + i * 0.2, 0.05), (0.02 + i * 0.1, 0.55 - i * 0.16)], 0.03, "#B97628")
    a.dot(0, -0.25, 0.5, "#FF9CC8", 0.44); a.dot(-0.3, 0.05, 0.15, "#FF9CC8"); a.dot(0.02, 0.09, 0.16, "#FF9CC8"); a.dot(0.33, 0.04, 0.14, "#FF9CC8"); a.dot(0.08, -0.74, 0.13, "#E2262E"); a.poly(rot(lens(0.34, 0.14), -35, -0.22, -0.42), "#FFD9EA")
@outlined
def HotSauce(a):
    a.d.rounded_rectangle([*P(-0.33, -0.25), *P(0.33, 0.85)], int(0.12 * C), fill=col("#E02A1E")); a.poly([(-0.14, -0.55), (0.14, -0.55), (0.3, -0.18), (-0.3, -0.18)], "#E02A1E"); a.poly([(-0.17, -0.86), (0.17, -0.86), (0.17, -0.52), (-0.17, -0.52)], "#3DB54A")
    a.poly([(-0.33, 0.1), (0.33, 0.1), (0.33, 0.6), (-0.33, 0.6)], "#FFF0D0"); a.poly([(0, 0.13), (0.15, 0.38), (0.08, 0.56), (-0.08, 0.56), (-0.15, 0.38)], "#FF7A1A")
@outlined
def Sushi(a):
    a.dot(0, 0.15, 0.78, "#16302A", 0.55); a.poly([(-0.78, -0.2), (0.78, -0.2), (0.78, 0.15), (-0.78, 0.15)], "#16302A"); a.dot(0, -0.2, 0.78, "#16302A", 0.5); a.dot(0, -0.2, 0.66, "#FFFFFF", 0.4); a.dot(0, -0.2, 0.34, "#FF7F50", 0.22); a.poly(rot(lens(0.4, 0.1), -15, 0, -0.24), "#FFD0B8")
@outlined
def Pizza(a):
    a.poly([(-0.72, -0.5), (0.72, -0.5), (0, 0.9)], "#FFCF4A"); a.d.rounded_rectangle([*P(-0.82, -0.78), *P(0.82, -0.44)], int(0.16 * C), fill=col("#D08A3C"))
    for x, y in ((-0.28, -0.2), (0.28, -0.16), (0.02, 0.28)): a.dot(x, y, 0.15, "#D8372B")
    for x in (-0.4, 0.22): a.poly([(x, 0.05), (x + 0.12, 0.05), (x + 0.1, 0.42), (x + 0.03, 0.46)], "#FFCF4A")
@outlined
def EnergySoda(a):
    a.d.rounded_rectangle([*P(-0.42, -0.8), *P(0.42, 0.85)], int(0.12 * C), fill=col("#2A6BFF")); a.poly([(-0.36, -0.84), (0.36, -0.84), (0.42, -0.66), (-0.42, -0.66)], "#D9E3EE"); a.poly([(-0.42, -0.35), (0.42, -0.55), (0.42, 0.45), (-0.42, 0.65)], "#FF4FC4")
    a.poly([(0.1, -0.45), (-0.25, 0.08), (-0.02, 0.08), (-0.1, 0.5), (0.26, -0.08), (0.03, -0.08)], "#FFF25A")
@outlined
def DragonFruit(a):
    for i in range(9): t = i * 40; a.poly(rot([(0.45, -0.16), (0.88, 0.05), (0.45, 0.16)], t), "#7ED957")
    a.dot(0, 0, 0.62, "#FF3E9A"); a.dot(0, 0, 0.47, "#FFFFFF")
    g = np.random.default_rng(2)
    for _ in range(22): t, r = g.uniform(0, 6.28), g.uniform(0.04, 0.38); a.dot(r * math.cos(t), r * math.sin(t), 0.028, "#222222")
@outlined
def GoldenBurger(a):
    a.d.rounded_rectangle([*P(-0.74, 0.42), *P(0.74, 0.76)], int(0.14 * C), fill=col("#F2A81D")); a.d.rounded_rectangle([*P(-0.8, 0.18), *P(0.8, 0.44)], int(0.1 * C), fill=col("#8A4A1C")); a.poly([(-0.8, 0.06), (0.8, 0.06), (0.62, 0.26), (0.3, 0.12), (0, 0.3), (-0.4, 0.12), (-0.62, 0.24)], "#FFF07A"); a.d.rounded_rectangle([*P(-0.82, -0.06), *P(0.82, 0.1)], int(0.07 * C), fill=col("#64C74A"))
    a.poly([(0.78 * math.cos(t), -0.04 + 0.72 * math.sin(t)) for t in np.linspace(math.pi, 2 * math.pi, 60)], "#FFC42A")
    for x, y in ((-0.35, -0.38), (0, -0.55), (0.35, -0.36), (0.02, -0.25)): a.dot(x, y, 0.05, "#FFF6CF")
@outlined
def StarCandy(a):
    a.poly([(-0.5, 0), (-0.95, -0.35), (-0.95, 0.35)], "#FF8AD0"); a.poly([(0.5, 0), (0.95, -0.35), (0.95, 0.35)], "#FF8AD0"); a.dot(0, 0, 0.6, "#FF5A2E"); a.poly(rot(polar(lambda t: 0.5 * (0.45 + 0.55 * abs(math.cos(2.5 * t)) ** 1.5)), -90), "#FFF07A")
@outlined
def MoonCheese(a):
    a.dot(0, 0, 0.75, "#F7E08A"); a.dot(0.1, 0.06, 0.64, "#EBCB62")
    for x, y, r in ((-0.3, -0.25, 0.17), (0.25, 0.3, 0.2), (0.3, -0.3, 0.1), (-0.25, 0.33, 0.12)): a.dot(x, y, r, "#C9A23C")
@outlined
def NebulaSmoothie(a):
    a.line([(0.1, -0.5), (0.35, -0.92)], 0.08, "#FFFFFF"); a.poly([(-0.5, -0.4), (0.5, -0.4), (0.34, 0.86), (-0.34, 0.86)], "#7A3CE0"); a.poly([(-0.44, 0.05), (0.44, -0.15), (0.38, 0.5), (-0.38, 0.6)], "#FF6EC7")
    for x, y, r in ((-0.35, -0.45, 0.2), (0, -0.56, 0.25), (0.35, -0.45, 0.2)): a.dot(x, y, r, "#FFE3F6")
    for x, y in ((-0.15, 0.2), (0.15, 0.4), (0.1, 0.02)): a.dot(x, y, 0.05, "#FFFFFF")
@outlined
def BlackHoleDonut(a):
    a.dot(0, 0, 0.8, "#FF9A3C"); a.dot(0, 0, 0.72, "#1C1030"); a.dot(0, 0, 0.3, "#FFD9A0"); a.dot(0, 0, 0.24, "#000000")
    for i in range(12): a.dot(0.52 * math.cos(i * 0.55 + i), 0.52 * math.sin(i * 0.55 + i), 0.04, ("#FFFFFF", "#9A5CFF", "#FF9A3C")[i % 3])
@outlined
def LuckyTaco(a):
    for i in range(4):
        for s in (-14, 14): t = math.radians(i * 90 + 45 + s); a.dot(0.42 * math.cos(t), 0.42 * math.sin(t) - 0.08, 0.25, "#42C95A")
    a.line([(0, 0), (0.12, 0.85)], 0.07, "#2C9C42"); a.dot(0, -0.08, 0.08, "#C8FF9A")


if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    for name, make in SHAPES.items():
        im = make()
        if name in ("Comet", "Spark"):  # flying shapes point up, the way particles face
            im = im.transpose(Image.ROTATE_90)
        im.save(os.path.join(OUT, name + ".png"), optimize=True)
    print(len(SHAPES), "pictures")
