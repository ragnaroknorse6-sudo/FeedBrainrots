"""Sheets -> clean body views (front, back, left) without tools, rings, planet, pendulum, key or chimney.
Coordinates are in the sheet enlarged twice. Side views use the left sheet; the right side is its mirror,
because the right sheets contradict the front (missing arm, no hammer). Also bleeds colour outward for projection."""
import os
import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

os.chdir(os.path.dirname(os.path.abspath(__file__)))
B = 1492  # x offset of the right half of the enlarged sheet
S = {  # view: (x0, y0, x1, y1), mirror axis or None, side of the axis to keep, shapes to cut
    "baby": {
        "front": ((100, 110, 835, 1185), None, None, [("r", 0, 500, 276, 712), ("r", 0, 814, 324, 1200)]),
        "back": ((B + 20, 110, B + 745, 1185), None, None, [("r", B + 580, 500, B + 800, 707), ("r", B + 533, 817, B + 800, 1200)]),
        "left": ((B + 820, 110, B + 1370, 1185), None, None, [("r", B + 1222, 560, B + 1400, 1080)]),
        "right": ((880, 110, 1425, 1185), None, None, [("r", 800, 560, 1027, 1080)]),
    },
    "grown": {
        "front": ((100, 95, 835, 1215), 470, "right", [("p", (424, 838), (450, 858), (470, 874), (490, 858), (516, 838), (524, 980), (416, 980))]),
        "back": ((1470, 95, B + 700, 1215), B + 331, "left", [("r", B + 272, 826, B + 392, 1000)]),
        "left": ((B + 760, 95, B + 1330, 1215), None, None, [
            ("r", B, 300, B + 887, 700), ("r", B, 690, B + 918, 980), ("r", B, 740, B + 942, 980), ("r", B + 1112, 675, B + 1400, 752), ("r", B + 1142, 585, B + 1400, 980),
            ("r", B + 1194, 100, B + 1400, 292), ("r", B + 1195, 985, B + 1400, 1100)]),
    },
    "apex": {
        "front": ((90, 70, 830, 1225), None, None, [
            ("r", 0, 0, 184, 503), ("r", 0, 594, 249, 1230), ("c", 748, 491, 46), ("r", 690, 400, 850, 455), ("r", 792, 455, 850, 520),
            ("p", (451, 719), (476, 719), (482, 835), (514, 860), (512, 970), (414, 970), (413, 860), (445, 835)),
            ("p", (302, 490), (328, 454), (352, 480), (388, 502), (398, 540), (375, 560), (330, 548), (300, 522)),
            ("p", (624, 490), (598, 454), (574, 480), (538, 502), (528, 540), (551, 560), (596, 548), (626, 522)),
            ("k", (184, 430), (190, 350), (222, 273), (318, 232), (345, 236), (360, 285), (378, 262), (403, 248), (393, 145), (460, 130),
             (528, 145), (522, 248), (550, 262), (566, 285), (578, 236), (604, 232), (702, 273), (738, 350), (745, 430))]),
        "back": ((B + 30, 70, B + 720, 1225), None, None, [
            ("r", B + 618, 0, B + 800, 503), ("r", B + 600, 594, B + 800, 1062), ("r", B + 550, 1062, B + 800, 1230),
            ("p", (B + 326, 714), (B + 352, 714), (B + 358, 835), (B + 388, 860), (B + 386, 975), (B + 292, 975), (B + 291, 860), (B + 322, 835)),
            ("k", (B + 30, 430), (B + 64, 350), (B + 100, 285), (B + 205, 232), (B + 282, 225), (B + 285, 145), (B + 338, 130),
             (B + 395, 145), (B + 398, 225), (B + 480, 232), (B + 578, 285), (B + 614, 350), (B + 700, 430))]),
        "left": ((B + 815, 70, B + 1380, 1225), None, None, [
            ("r", B + 1199, 0, B + 1420, 578), ("c", B + 875, 491, 47), ("r", B + 800, 420, B + 832, 540), ("r", B + 880, 420, B + 930, 480),
            ("p", (B + 1160, 662), (B + 1184, 668), (B + 1235, 830), (B + 1235, 970), (B + 1172, 970), (B + 1176, 830), (B + 1150, 690)),
            ("r", B + 1195, 985, B + 1400, 1100)]),
    },
}
# halos of light on the black background: only bright pixels count as model there
GLOWS = {"baby": [(B + 850, 850, 60)], "grown": [(B + 855, 490, 75), (B + 850, 850, 120)],
         "apex": [(748, 491, 100), (B + 875, 491, 100), (B + 925, 420, 50)]}


def bleed(a):
    solid = ndimage.binary_erosion(a[..., 3] > 200, iterations=3)
    i = ndimage.distance_transform_edt(~solid, return_distances=False, return_indices=True)
    out = a.copy()
    out[..., :3] = a[..., :3][i[0], i[1]]
    return out


sheet = Image.new("RGB", (2000, 1500), (120, 120, 120))
for row, (name, views) in enumerate(S.items()):
    src = Image.open(name + ".jpg").convert("RGB")
    src = src.resize((src.width * 2, src.height * 2), Image.LANCZOS)
    rgb = np.array(src)
    fg = rgb.max(2) > 24
    glow = Image.new("1", src.size)
    for x, y, r in GLOWS[name]:
        ImageDraw.Draw(glow).ellipse((x - r, y - r, x + r, y + r), fill=1)
    fg &= ~np.array(glow) | (rgb.max(2) > 100)
    frame = np.zeros_like(fg)
    frame[60:1225, 56:2925] = True
    fg &= frame
    for col, (view, (box, axis, keep, cuts)) in enumerate(views.items()):
        m = Image.fromarray(fg)
        d = ImageDraw.Draw(m)
        for c in cuts:
            if c[0] == "r":
                d.rectangle(c[1:], fill=0)
            elif c[0] == "c":
                d.ellipse((c[1] - c[3], c[2] - c[3], c[1] + c[3], c[2] + c[3]), fill=0)
            elif c[0] == "p":
                d.polygon(c[1:], fill=0)
        a = np.array(m)
        for c in cuts:
            if c[0] == "k":  # above y = 430 keep only what is inside this outline
                k = Image.new("1", m.size)
                ImageDraw.Draw(k).polygon(c[1:], fill=1)
                a[:430] &= np.array(k)[:430]
        x0, y0, x1, y1 = box
        a = a[y0:y1, x0:x1]
        c = rgb[y0:y1, x0:x1].copy()
        if axis:
            ax = axis - x0
            w = max(ax, a.shape[1] - ax)
            pa, pc = np.zeros((a.shape[0], 2 * w), bool), np.zeros((a.shape[0], 2 * w, 3), np.uint8)
            pa[:, w - ax:w - ax + a.shape[1]], pc[:, w - ax:w - ax + a.shape[1]] = a, c
            if keep == "right":
                pa[:, :w], pc[:, :w] = pa[:, w:][:, ::-1], pc[:, w:][:, ::-1]
            else:
                pa[:, w:], pc[:, w:] = pa[:, :w][:, ::-1], pc[:, :w][:, ::-1]
            a, c = pa, pc
        a = ndimage.binary_closing(np.pad(a, 8), iterations=4)[8:-8, 8:-8]
        lab, n = ndimage.label(a)
        a = lab == 1 + int(np.argmax(ndimage.sum(a, lab, range(1, n + 1))))
        holes, n = ndimage.label(~a)
        for i, s in enumerate(ndimage.sum(~a, holes, range(1, n + 1)), 1):
            if s < 700:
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

# paint over things that are separate models now, so their picture is not left on the body
import cv2
INPAINT = {"baby_back": [("e", 0, 1.045, 0.24)], "grown_back": [("b", -0.17, 0.17, 0.95, 2.02)]}
HEIGHT = {"baby": 2.5, "grown": 4.0, "apex": 6.0}
for key, shapes in INPAINT.items():
    a = np.array(Image.open(key + ".png"))
    ys, xs = np.nonzero(a[..., 3] > 128)
    s = (ys.max() - ys.min()) / HEIGHT[key.split("_")[0]]
    feet = xs[ys > ys.max() - 0.1 * s]
    cx, floor = (feet.min() + feet.max()) / 2, ys.max()
    m = np.zeros(a.shape[:2], np.uint8)
    for q in shapes:
        if q[0] == "e":
            cv2.circle(m, (int(cx + q[1] * s), int(floor - q[2] * s)), int(q[3] * s), 255, -1)
        else:
            cv2.rectangle(m, (int(cx + q[1] * s), int(floor - q[4] * s)), (int(cx + q[2] * s), int(floor - q[3] * s)), 255, -1)
    fill = np.array(Image.open(key + "_fill.png"))
    rgb = cv2.inpaint(fill[..., :3].copy(), m, 9, cv2.INPAINT_TELEA)
    grain = np.random.default_rng(1).normal(0, 5, m.shape + (1,))
    rgb = np.where(m[..., None] > 0, np.clip(rgb + cv2.GaussianBlur(grain, (0, 0), 2)[..., None] * 4, 0, 255), rgb).astype(np.uint8)
    fill[..., :3] = rgb
    Image.fromarray(fill).save(key + "_fill.png")
