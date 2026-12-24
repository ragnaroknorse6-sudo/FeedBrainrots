"""Seamless water and effect textures. python make_vfx_textures.py <output folder>"""
import sys, numpy as np
from PIL import Image
OUT, N = sys.argv[1], 512
rng = np.random.default_rng(7)
Y, X = np.mgrid[0:N, 0:N] / N

def noise(fx, fy, soft=1.0):
    """Tiling noise: random waves around the wanted frequency."""
    out = np.zeros((N, N))
    for _ in range(70):
        kx, ky = int(round(rng.normal(0, fx))), int(round(rng.normal(0, fy)))
        if kx == 0 and ky == 0: continue
        out += np.sin(2 * np.pi * (kx * X + ky * Y) + rng.uniform(0, 6.283)) / (1 + soft * np.hypot(kx / fx, ky / fy))
    return out / out.std()

def save(name, rgb, a=None):
    im = np.dstack([rgb] if a is None else [rgb, a[..., None]])
    Image.fromarray((np.clip(im, 0, 1) * 255).round().astype(np.uint8)).save(f"{OUT}/{name}.png")

def white(tint=(1, 1, 1)): return np.ones((N, N, 3)) * np.array(tint)

# Ripples: OpenGL normal map (green points up the picture)
h = noise(5, 5) + .35 * noise(13, 13)
gx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * N / 2; gy = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * N / 2
n = np.dstack([-gx * .0065, gy * .0065, np.ones_like(h)]); n /= np.linalg.norm(n, axis=2, keepdims=True)
save("WP_Ripple_Normal", n / 2 + .5)

# Light pattern: soft warped cell edges
P = rng.uniform(0, 1, (26, 2)); wx, wy = X + .018 * noise(3, 3), Y + .018 * noise(3, 3)
d = np.sort(np.stack([np.hypot((wx - px + .5) % 1 - .5, (wy - py + .5) % 1 - .5) for px, py in P]), 0)
edge = np.exp(-((d[1] - d[0]) / .020) ** 2) * .8 + np.exp(-((d[1] - d[0]) / .055) ** 2) * .25
save("WP_Caustic", white((.86, 1, 1)), np.clip(edge * (.62 + .2 * noise(3, 3)), 0, 1))

# Flow streaks: long down the picture, which is the direction a Beam runs
s = noise(22, 1.5, .4) + .6 * noise(44, 2.5, .4)
save("WP_FlowDown", white(), np.clip((s - .45) * .6, 0, .95))

# Foam: clumped bubbles
f = noise(9, 9) + .6 * noise(24, 24)
save("WP_Foam", white(), np.clip((f + .1) * 1.1, 0, 1))

# Particles
r = np.hypot(X - .5, Y - .5) * 2; ang = np.arctan2(Y - .5, X - .5)
puff = np.clip(1 - r, 0, 1) ** 1.5 * np.clip(.75 + .22 * noise(4, 4), 0, 1.2); save("WP_MistPuff", white(), np.clip(puff, 0, 1) * (r < 1))
ring = np.exp(-((r - .82) / .06) ** 2) * .8 + np.clip(r, 0, 1) ** 4 * .22 * (r < .88); shine = np.exp(-((X - .33) ** 2 + (Y - .3) ** 2) / .003)
save("WP_BubbleSprite", white((.88, .98, 1)), np.clip(ring + shine + .08 * (r < .85), 0, 1) * (r < .98))
save("WP_RippleRing", white(), np.clip(np.exp(-((r - .8) / .05) ** 2) + .4 * np.exp(-((r - .55) / .04) ** 2), 0, 1) * (r < .99))
q = np.hypot((X - .5) * 2.6, (Y - .55) * 2) ; save("WP_Droplet", white(), np.clip((.8 - q) * 5, 0, 1))
