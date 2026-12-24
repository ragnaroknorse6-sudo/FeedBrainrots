"""Textures of the base lock's Arcane Shield dome (Config.LockShield).

python make_textures.py <out folder>. Dome textures are seen from straight
above: the middle is the dome's top, radius 1 its rim (equal angles per pixel),
which matches the UVs in build_dome.luau, so there is no seam or pinched pole.
"""
import sys, os
import numpy as np
import cv2

OUT = sys.argv[1]
N = 1024
rng = np.random.default_rng(7)
ax = (np.arange(N) + 0.5) / N * 2 - 1
X, Y = np.meshgrid(ax, ax)
R = np.hypot(X, Y)
A = np.arctan2(Y, X)
polar = np.clip(R, 0, 1.03) * np.pi / 2
P = np.stack([np.sin(polar) * np.cos(A), np.cos(polar), np.sin(polar) * np.sin(A)], -1)
up = 1 - np.clip(R, 0, 1)  # 0 at the rim, 1 at the top


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def noise(p, seed):
    g = np.random.default_rng(seed).random((32, 32, 32)).astype(np.float32)
    i = np.floor(p).astype(int)
    f = p - i
    f = f * f * (3 - 2 * f)
    out = 0
    for dx in (0, 1):
        for dy in (0, 1):
            for dz in (0, 1):
                w = 1
                for k, d in enumerate((dx, dy, dz)):
                    w = w * (f[..., k] if d else 1 - f[..., k])
                out = out + w * g[(i[..., 0] + dx) % 32, (i[..., 1] + dy) % 32, (i[..., 2] + dz) % 32]
    return out


def fbm(p, seed, octaves=5):
    total, amp, norm = 0, 1, 0
    for o in range(octaves):
        total = total + amp * noise(p * 2**o + 7.3 * o, seed + o)
        norm += amp
        amp *= 0.5
    return total / norm


def tilt(p, degrees, spin):
    a, s = np.radians(degrees), np.radians(spin)
    x = p[..., 0] * np.cos(s) + p[..., 2] * np.sin(s)
    z = -p[..., 0] * np.sin(s) + p[..., 2] * np.cos(s)
    y = p[..., 1]
    return np.stack([x * np.cos(a) - y * np.sin(a), x * np.sin(a) + y * np.cos(a), z], -1)


def save(name, rgb, alpha):
    alpha = np.clip(alpha, 0, 1)
    image = np.dstack([np.clip(rgb, 0, 1)[..., ::-1], alpha])
    cv2.imwrite(os.path.join(OUT, name + ".png"), (image * 255 + 0.5).astype(np.uint8))


def mix(a, b, t):
    return np.asarray(a) * (1 - t[..., None]) + np.asarray(b) * t[..., None]


NAVY, BLUE, CYAN = (0.10, 0.20, 0.62), (0.16, 0.52, 1.0), (0.25, 0.92, 1.0)
TEAL, PALE = (0.14, 0.92, 0.78), (0.80, 1.0, 0.98)

# Body: see-through blue, brighter and denser down at the rim.
low = np.exp(-up / 0.16)
save("body", mix(mix(NAVY, BLUE, np.exp(-up / 0.45)), CYAN, low), 0.34 + 0.12 * np.exp(-up / 0.4) + 0.38 * np.exp(-up / 0.07))


# Wisps: torn ribbons of mist along tilted circles, (height, width, strength).
def wisps(name, degrees, spin, seed, ribbons):
    q = tilt(P, degrees, spin)
    warp = np.stack([fbm(P * 1.7 + 3 * k, seed + 40 + 10 * k, 4) for k in range(3)], -1) - 0.5
    b = q + warp * 0.3
    torn = fbm(np.stack([b[..., 0] * 2.2, b[..., 1] * 13, b[..., 2] * 2.2], -1) + 5, seed + 20)
    body = 0
    for height, width, strength in ribbons:
        long = fbm(np.stack([q[..., 0], q[..., 1] * 0.6, q[..., 2]], -1) * 1.3 + 9 + 5 * height, seed, 2)
        reach = smooth(0.32, 0.56, long)
        body = body + strength * reach * np.exp(-(((b[..., 1] - height) / width) ** 2))
    body = body * (0.3 + 1.1 * smooth(0.32, 0.62, torn))
    vein = np.exp(-(((torn - 0.5) / 0.03) ** 2)) * smooth(0.25, 0.7, body)
    fade = 0.4 + 0.6 * np.exp(-up / 0.6)
    save(name, mix(TEAL, PALE, np.clip(vein * 0.8 + smooth(0.8, 1.3, body) * 0.4, 0, 1)), (body * 0.75 + vein * 0.35) * fade)


wisps("wisps_a", 30, 20, 100, ((0.1, 0.13, 1.0), (0.55, 0.09, 0.8), (-0.4, 0.12, 0.9)))
wisps("wisps_b", -38, 130, 300, ((0.25, 0.11, 0.9), (-0.15, 0.14, 1.0), (0.75, 0.08, 0.6)))

# Hexes: cells around the points of a divided icosahedron.
g = (1 + 5**0.5) / 2
V = np.array([(-1, g, 0), (1, g, 0), (-1, -g, 0), (1, -g, 0), (0, -1, g), (0, 1, g), (0, -1, -g), (0, 1, -g), (g, 0, -1), (g, 0, 1), (-g, 0, -1), (-g, 0, 1)])
F = [(0, 11, 5), (0, 5, 1), (0, 1, 7), (0, 7, 10), (0, 10, 11), (1, 5, 9), (5, 11, 4), (11, 10, 2), (10, 7, 6), (7, 1, 8), (3, 9, 4), (3, 4, 2), (3, 2, 6), (3, 6, 8), (3, 8, 9), (4, 9, 5), (2, 4, 11), (6, 2, 10), (8, 6, 7), (9, 8, 1)]
K = 9
cells = set()
for f in F:
    for i in range(K + 1):
        for j in range(K + 1 - i):
            p = (V[f[0]] * i + V[f[1]] * j + V[f[2]] * (K - i - j)) / K
            cells.add(tuple(np.round(p / np.linalg.norm(p), 5)))
cells = np.array([c for c in cells if c[1] > -0.25], np.float32)
edge = np.zeros((N, N), np.float32)
for row in range(N):
    d = np.arccos(np.clip(P[row].astype(np.float32) @ cells.T, -1, 1))
    two = np.partition(d, 1, axis=1)[:, :2]
    edge[row] = two[:, 1] - two[:, 0]
line = 1 - smooth(0.004, 0.012, edge)
halo = np.exp(-edge / 0.02) * 0.35
save("hex", mix(CYAN, (0.95, 1, 1), line), line * 0.95 + halo)

# Sigil: the ring on the ground. The dome's rim sits at RIM of the half width.
RIM = 0.80
S = 2  # drawn larger, then shrunk for clean lines
M = N * S
ink = np.zeros((M, M), np.uint8)


def at(r, deg):
    return (int(M / 2 * (1 + r * np.cos(np.radians(deg)))), int(M / 2 * (1 + r * np.sin(np.radians(deg)))))


def shape(points, w=3, v=230, closed=True):
    cv2.polylines(ink, [np.array(points, np.int32)], closed, v, w, cv2.LINE_AA)


def circle(r, w=3, v=220, start=0, end=360):
    cv2.ellipse(ink, (M // 2, M // 2), (int(M / 2 * r),) * 2, 0, start, end, v, w, cv2.LINE_AA)


for r, w, v in ((0.875, 3, 200), (0.84, 3, 220), (0.765, 3, 200), (0.745, 2, 150), (0.725, 2, 130), (0.115, 3, 200), (0.09, 2, 160)):
    circle(r, w, v)
for k in range(12):
    circle(0.44, 4, 200, k * 30 + 4, k * 30 + 21)
for k in range(8):
    a = k * 45
    # Long crystals inside, folded down the middle.
    shape([at(0.13, a), at(0.30, a - 10), at(0.52, a), at(0.30, a + 10)])
    shape([at(0.13, a), at(0.52, a)], 2, 150, False)
    b = a + 22.5
    shape([at(0.50, b - 3), at(0.60, b - 7), at(0.72, b), at(0.60, b + 7), at(0.50, b + 3)], 3, 200)
    shape([at(0.56, b), at(0.60, b - 3), at(0.65, b), at(0.60, b + 3)], 3, 200)
    # Spikes across the rim.
    shape([at(0.70, a), at(0.80, a - 2.4), at(0.95, a), at(0.80, a + 2.4)], 4, 255)
    shape([at(0.74, a), at(0.90, a)], 2, 200, False)
for k in range(40):
    a = k * 9
    if k % 5:
        cv2.fillPoly(ink, [np.array([at(0.815, a - 0.8), at(0.845, a), at(0.815, a + 0.8)], np.int32)], 240, cv2.LINE_AA)
lines = cv2.resize(ink, (N, N), interpolation=cv2.INTER_AREA) / 255.0
rim = np.exp(-(((R - RIM) / 0.0065) ** 2))
glow = np.where(R > RIM, np.exp(-(R - RIM) / 0.05) * (1 - smooth(0.9, 1.0, R)), np.exp(-(RIM - R) / 0.09)) * 0.62
bloom = cv2.GaussianBlur(lines, (0, 0), 4) * 0.5
white = np.clip(rim + lines, 0, 1)
colour = mix(mix(BLUE, CYAN, np.exp(-np.abs(R - RIM) / 0.12)), (0.93, 1, 1), white)
ink_alpha = np.maximum(rim, lines * 0.85) + glow + bloom
# Two pictures: the base's floor is higher than the grass the ring lies on.
split = smooth(0.70, 0.735, R)
save("ring", colour, ink_alpha * split)
save("sigil", colour, (lines * 0.85 + bloom + glow) * (1 - split))

# Spark: a thin bright diamond.
n = 128
a = np.abs((np.arange(n) + 0.5) / n * 2 - 1)
U, W = np.meshgrid(a, a)
d = U / 0.2 + W / 0.92
save("spark", np.ones((n, n, 3)) * (0.92, 1, 1), (1 - smooth(0.6, 1.0, d)) + 0.35 * np.exp(-((U / 0.3) ** 2 + (W / 0.5) ** 2) * 2) * (1 - smooth(0.7, 1, np.maximum(U, W))))

# A preview on dark, for checking by eye.
tiles = []
for name in ("body", "wisps_a", "wisps_b", "hex", "sigil", "ring"):
    i = cv2.imread(os.path.join(OUT, name + ".png"), -1).astype(float)
    m = i[..., 3:] / 255
    tiles.append(cv2.resize((i[..., :3] * m + 40 * (1 - m)).astype(np.uint8), (640, 640), interpolation=cv2.INTER_AREA))
cv2.imwrite(sys.argv[2], np.vstack([np.hstack(tiles[:3]), np.hstack(tiles[3:])]))
