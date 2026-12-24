"""Own tileable textures for the bigger island (Blender-free, needs numpy and PIL). python make_land_textures.py <04_Textures>"""
import sys, os, numpy as np
from PIL import Image
OUT = os.path.join(sys.argv[1], "Land"); os.makedirs(OUT, exist_ok=True); N = 1024; rng = np.random.default_rng(5)
V, U = np.mgrid[0:N, 0:N] / N
def noise(f, seed, g=None):
    g = g or f; r = np.random.default_rng(seed); k = np.fft.fftfreq(N) * N; ky, kx = np.meshgrid(k, k, indexing="ij")
    a = np.fft.ifft2(np.fft.fft2(r.normal(size=(N, N))) * np.exp(-(kx / f) ** 2 - (ky / g) ** 2)).real; return (a - a.mean()) / a.std()
def cells(n, seed, wx=0, wy=0):
    """Distance to nearest and second nearest seed, and its number; wraps round."""
    r = np.random.default_rng(seed); p = np.zeros((0, 2)); gap = .72 / n ** .5
    while len(p) < n:                                  # seeds keep apart, so no cell is a sliver
        q = r.random(2)
        if not len(p) or np.hypot(*(((q - p + .5) % 1) - .5).T).min() > gap: p = np.vstack([p, q])
    d1 = np.full((N, N), 9.); d2 = d1.copy(); i1 = np.zeros((N, N), int)
    for i, (x, y) in enumerate(p):
        d = np.hypot((U + wx - x + .5) % 1 - .5, (V + wy - y + .5) % 1 - .5); m = d < d1; d2 = np.where(m, d1, np.minimum(d2, d)); i1 = np.where(m, i, i1); d1 = np.where(m, d, d1)
    return d1, d2, i1
def normal(h, k):
    dx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * k; dy = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * k; n = np.dstack([-dx, dy, np.ones_like(h)]); return n / np.linalg.norm(n, axis=2, keepdims=True) * .5 + .5
def save(name, a): Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)).save(os.path.join(OUT, name + ".png"))
def pbr(name, c, h, k, r): save(name + "_Color", c); save(name + "_Normal", normal(h, k)); save(name + "_Rough", r)
C = lambda h: np.array([int(h[i:i + 2], 16) / 255 for i in (1, 3, 5)])
mix = lambda a, b, t: a + (b - a) * np.clip(t, 0, 1)[..., None]
# weathered cliff: soft layers, cracks, warm and cool patches. The Moss one has green over its top rows
h = .5 * noise(6, 1) + .35 * noise(20, 2, 9) + .16 * noise(70, 3); d1, d2, _ = cells(34, 4, .02 * noise(8, 5), .02 * noise(8, 6)); crack = np.exp(-((d2 - d1) / .006) ** 2)
hh = h - 1.3 * crack; c = mix(C("#8F8A84"), C("#B9AE9E"), .5 + .3 * noise(4, 7) + .16 * h); c = mix(c, C("#7C8790"), .3 * noise(5, 8)); c = c * (1 + .05 * noise(90, 9) + .06 * h)[..., None]; c = mix(c, C("#5F5B57"), crack * .55)
pbr("Cliff", c, hh, 1.6, .82 + .05 * noise(30, 10))
top = np.clip((.13 - V + .05 * noise(9, 11) + .025 * noise(40, 12)) / .05, 0, 1); m = mix(C("#5E8F35"), C("#86B84A"), .5 + .3 * noise(50, 13)); pbr("CliffMoss", c * (1 - top[..., None]) + m * top[..., None], hh + top * .8 * noise(90, 14), 1.6, .85 + .05 * noise(30, 10))
# polished paving: small rounded tiles in the main world's colours, 8 across a 9-stud road
COL = [C(x) for x in ("#D8803A", "#E0B23C", "#C9527F", "#8A66B8", "#4A7FBE", "#35A096", "#79A948", "#D95F4B", "#E6CDA0")]
R_, K_ = 14, 9; c = np.zeros((N, N, 3)); h = np.zeros((N, N)); c[:] = C("#6F665C"); row = np.floor(V * R_).astype(int); last = {}
grain = noise(60, 21); soft = noise(6, 22)
for r in range(R_):
    e = np.cumsum(rng.uniform(.8, 1.25, K_)); e = np.r_[0, e / e[-1]]; sh = rng.random(); prev = -1
    for i in range(K_):
        k = rng.choice([x for x in range(len(COL)) if x not in (prev, last.get(i))]); prev = k; last[i] = k
        w = (e[i + 1] - e[i]); u = ((U - e[i] + sh) % 1 - w / 2) * N; v = (V * R_ - r - .5) / R_ * N; hw, hv, rad = w * N / 2 - 4, N / R_ / 2 - 4, 15
        q = np.hypot(np.maximum(np.abs(u) - hw + rad, 0), np.maximum(np.abs(v) - hv + rad, 0)) + np.minimum(np.maximum(np.abs(u) - hw + rad, np.abs(v) - hv + rad), 0) - rad
        a = np.clip(.5 - q, 0, 1); dome = np.clip(-q / 13, 0, 1); dome = np.sqrt(1 - (1 - dome) ** 2); s = rng.uniform(.9, 1.1)
        cc = COL[k] * s * (1 + .035 * soft + .03 * grain)[..., None] * (.82 + .18 * dome)[..., None]; c = c * (1 - a[..., None]) + cc * a[..., None]; h = np.maximum(h, dome * a)
pbr("RoadTiles", c, h * 9, 1.0, np.where(h > .05, .2 + .05 * soft.clip(-1, 1), .85))
# river bed: pale sand with small coloured pebbles, bright so the water reads clear
d1, d2, i1 = cells(420, 31); P = np.array([C(x) for x in ("#D9D2BE", "#C7BBA0", "#9FC4C6", "#E9E2CF", "#B8A78C", "#8FB0B8")]); on = (np.random.default_rng(32).random(420) < .55)[i1]; dome = np.clip(1 - (d1 / .021) ** 2, 0, 1) * on
c = mix(C("#EBDDB4"), C("#D8C592"), .5 + .3 * noise(10, 33)); c = np.where((dome > .02)[..., None], P[i1 % 6] * (.75 + .3 * dome)[..., None], c); pbr("RiverBed", c, dome * 5 + .4 * noise(24, 34, 60), 1.2, np.full((N, N), .75))
# leaves: overlapping rounded leaf clumps, dark below and light above (V runs from the foot to the top of a crown)
d1, d2, i1 = cells(900, 41); s = np.random.default_rng(42).random(900)[i1]; leaf = np.clip(1 - d1 / .028, 0, 1); g = mix(C("#3F8A32"), C("#8FD04C"), .25 + .6 * (1 - V) + .22 * (s - .5) + .1 * noise(5, 43)); g = g * (.74 + .34 * leaf)[..., None]
pbr("Leaves", g, leaf * 5 + s * 2, 1.0, np.full((N, N), .7))
g = np.array(Image.open(os.path.join(OUT, "Leaves_Color.png"))) / 255.; save("BushLeaves_Color", g * np.array([.72, .95, .9]))
