"""Sheets -> clean views (front, right, back, left), enlarged twice, plus copies whose colour bleeds outward for painting.
Sheet order is front, right side, back, left side (the scar on the Grown's left chest shows in the fourth picture)."""
import os
import numpy as np
from PIL import Image
from scipy import ndimage

os.chdir(os.path.dirname(os.path.abspath(__file__)))
X = {"apex": ((44, 440), (442, 738), (742, 1140), (1142, 1440)), "grown": ((38, 430), (440, 748), (746, 1132), (1130, 1436)),
     "baby": ((50, 424), (455, 720), (746, 1120), (1145, 1410)), "egg": ((54, 392), (405, 738), (754, 1090), (1104, 1438))}
Y = {"apex": (40, 553), "grown": (40, 563), "baby": (40, 538), "egg": (40, 572)}
MARK = (1345, 492, 1402, 548)  # the picture tool's star


def bleed(a):
    solid = ndimage.binary_erosion(a[..., 3] > 200, iterations=3)
    i = ndimage.distance_transform_edt(~solid, return_distances=False, return_indices=True)
    out = a.copy()
    out[..., :3] = a[..., :3][i[0], i[1]]
    return out


sheet = Image.new("RGB", (2000, 2000), (150, 60, 60))
for row, name in enumerate(X):
    src = Image.open(name + ".png")
    big = src.resize((src.width * 2, src.height * 2), Image.LANCZOS)
    rgb = np.array(big)
    fg = rgb.max(2) > 58
    grey = (np.abs(rgb.astype(int).max(2) - rgb.min(2)) < 14)
    x0, y0, x1, y1 = [v * 2 for v in MARK]
    fg[y0:y1, x0:x1] &= ~grey[y0:y1, x0:x1]
    for col, (view, (xa, xb)) in enumerate(zip(("front", "right", "back", "left"), X[name])):
        ya, yb = Y[name]
        a, c = fg[ya * 2:yb * 2, xa * 2:xb * 2], rgb[ya * 2:yb * 2, xa * 2:xb * 2]
        # dark shadows count as body where they lie between brighter pixels of the same row (below the glowing crest)
        rows = np.nonzero(a.any(1))[0]
        top = rows[0] + int((rows[-1] - rows[0]) * (0.05 if name == "baby" else 0.26))
        hull = np.maximum.accumulate(a, 1) & np.maximum.accumulate(a[:, ::-1], 1)[:, ::-1]
        dim = c.max(2) > 13
        dim[:top] = False
        dim[rows[0] + int((rows[-1] - rows[0]) * 0.93):] = False
        if view in ("left", "right"):
            a |= hull & dim
        a = ndimage.binary_closing(np.pad(a, 12), iterations=5)[12:-12, 12:-12]
        a = ndimage.binary_opening(a, iterations=2)
        lab, n = ndimage.label(a)
        a = lab == 1 + int(np.argmax(ndimage.sum(a, lab, range(1, n + 1))))
        holes, n = ndimage.label(~a)
        rim = set(np.unique(np.concatenate([holes[0], holes[-1], holes[:, 0], holes[:, -1]])))
        for i, s in enumerate(ndimage.sum(~a, holes, range(1, n + 1)), 1):
            if i in rim:
                continue
            if s < 2500 or name in ("baby", "egg"):
                a |= holes == i
        a = ndimage.gaussian_filter(a.astype(float), 1.2) > 0.5
        ys, xs = np.nonzero(a)
        a, c = a[ys.min():ys.max() + 1, xs.min():xs.max() + 1], c[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
        im = Image.fromarray(np.dstack([c, a * 255]).astype(np.uint8))
        s = int(max(im.size) * 1.1)
        sq = Image.new("RGBA", (s, s))
        sq.paste(im, ((s - im.width) // 2, (s - im.height) // 2))
        sq = sq.resize((1024, 1024), Image.LANCZOS)
        sq.save(f"{name}_{view}.png")
        Image.fromarray(bleed(np.array(sq))).save(f"{name}_{view}_fill.png")
        t = sq.resize((500, 500))
        sheet.paste(t, (col * 500, row * 500), t)
        print(name, view, "w/h", round(im.width / im.height, 3))
sheet.save("check.png")

# the egg sheet with its background filled by the nearest body colour (parts are painted straight from it)
rgb = np.array(Image.open("egg.png").convert("RGB"))
lab, n = ndimage.label(rgb.max(2) < 70)
out = np.isin(lab, np.unique(np.concatenate([lab[20], lab[-20], lab[:, 20], lab[:, -20]]))) & (lab > 0)
out[:40] = out[-40:] = out[:, :40] = out[:, -40:] = True
x0, y0, x1, y1 = MARK
out[y0:y1, x1 - 12:x1] = True
out = ndimage.binary_dilation(out, iterations=3)
i = ndimage.distance_transform_edt(out, return_distances=False, return_indices=True)
Image.fromarray(rgb[i[0], i[1]]).save("egg_fill.png")
