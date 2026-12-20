"""Lay the rendered panels out as one labelled reference sheet (needs Pillow + numpy)."""
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFont

WORK = Path(__file__).resolve().parent
sys.path.append(str(WORK))
from layout import LABEL_H, ROWS, WIDTH, cell_size  # noqa: E402

P = WORK / "panels"
OUT = WORK.parent / "CathedralDragon_ReferenceSheet.png"
GOLD, TEXT, DIM, PAGE = (190, 150, 70), (242, 216, 152), (176, 161, 132), (13, 12, 15)
M, TITLE_H = 14, 170


def font(size, bold=True):
    return ImageFont.truetype("C:/Windows/Fonts/" + ("georgiab.ttf" if bold else "georgia.ttf"), size)


def backdrop(w, h):
    yy, xx = np.mgrid[0:h, 0:w]
    d = np.clip(np.hypot((xx - w / 2) / (w * 0.72), (yy - h * 0.46) / (h * 0.72)), 0, 1)[..., None]
    rgb = np.array((50, 45, 52)) * (1 - d) + np.array((20, 19, 23)) * d
    return Image.fromarray(rgb.astype(np.uint8), "RGB").convert("RGBA")


H = TITLE_H + sum(r[0] for r in ROWS) + M
sheet = Image.new("RGB", (WIDTH, H), PAGE)
d = ImageDraw.Draw(sheet)
d.text((WIDTH / 2, 70), "IVORY CATHEDRAL DRAGON", font=font(84), fill=TEXT, anchor="mm")
d.text((WIDTH / 2, 138), "3D modelling and sculpting reference  \u2022  rendered from one Blender model  "
       "\u2022  1 unit = 1 stud  \u2022  10.3 studs tall, 10.7 long, 13.4 wingspan", font=font(32, False), fill=DIM, anchor="mm")


def box(x, y, w, h, title):
    d.rectangle((x, y, x + w - 1, y + h - 1), outline=GOLD, width=2)
    d.text((x + w / 2, y + LABEL_H / 2), title, font=font(30), fill=TEXT, anchor="mm")
    d.line((x + w * 0.2, y + LABEL_H - 14, x + w * 0.8, y + LABEL_H - 14), fill=GOLD, width=1)


def panel(x, y, w, h, name, title):
    bg = backdrop(w - M, h - M)
    fg = Image.open(P / f"{name}.png").convert("RGBA")
    bg.alpha_composite(fg.crop((M // 2, 0, w - M // 2, h - LABEL_H)), (0, LABEL_H - M))
    sheet.paste(bg.convert("RGB"), (x + M // 2, y + M // 2))
    box(x + M // 2, y + M // 2, w - M, h - M, title)


y = TITLE_H
for row in ROWS:
    x = 0
    for name, title in row[1]:
        w, h = cell_size(row, name)
        panel(x, y, w, h, name, title)
        x += w
    y += h

# bottom right of the last row: materials, palette, key features
top = TITLE_H + sum(r[0] for r in ROWS[:-1])
x0, wr = 2100, WIDTH - 2100
sheet.paste(backdrop(wr - M, 470 - M).convert("RGB"), (x0 + M // 2, top + M // 2))
box(x0 + M // 2, top + M // 2, wr - M, 470 - M, "MATERIAL & TEXTURE SWATCHES")
mats = Image.open(P / "materials.png").convert("RGBA").resize((2000, 250), Image.LANCZOS)
mx = x0 + (wr - 2000) // 2
sheet.paste(mats, (mx, top + 80), mats)
NAMES = (("Ivory marble", "cracks + scales", "#E6D9C0"), ("Polished ivory", "horns, trim", "#EDE2CB"),
         ("Cream stone", "architecture", "#DCCBAA"), ("Antique gold", "metallic", "#EBB448"),
         ("Slate blue", "wing membrane", "#4C6488"), ("Terracotta", "dome tiles", "#B65C3C"),
         ("Slate roof", "front spire", "#6C7C95"), ("Blue glass", "rose window", "#4A6FB4"),
         ("Violet glass", "rose window", "#7866A8"))
for i, (name, use, hexcode) in enumerate(NAMES):
    px = mx + 1000 + (i - 4) * 1.25 * (2000 / 11.3)
    d.text((px, top + 352), name, font=font(24), fill=TEXT, anchor="mm")
    d.text((px, top + 386), use, font=font(20, False), fill=DIM, anchor="mm")
    d.rectangle((px - 72, top + 408, px - 38, top + 440), fill=hexcode, outline=GOLD)
    d.text((px - 28, top + 424), hexcode, font=font(20, False), fill=DIM, anchor="lm")

ky, kh = top + 470, 1100 - 470
sheet.paste(backdrop(wr - M, kh - M).convert("RGB"), (x0 + M // 2, ky + M // 2))
box(x0 + M // 2, ky + M // 2, wr - M, kh - M, "BUILD NOTES")
NOTES = (
    ("Anatomy", "Quadruped: four legs, four toes per paw, two bat wings, one tail. Faces -Y in Blender."),
    ("Head", "Gold eyes, rounded snout, two gothic-tower horns, central crest horn, ridged ear frills."),
    ("Neck & body", "15 overlapping throat plates, rear spikes, raised scale arcs, fine stone cracks."),
    ("Wings", "Three finger struts per wing, pointed gothic arches, veins and seams on both faces."),
    ("Cathedral", "Ribbed terracotta dome with lantern, two tall bell towers, slate front spire, turrets."),
    ("Chest", "16-petal rose window, gold tracery, ivory frame, side turrets, shoulder straps."),
    ("Tail", "Segmented underside, gold rings and scrolls, four-sided spear tip."),
    ("Meshes", "One mesh per part and material, named CD_<Part>_<Material>, ready to colour one by one."),
)
for i, (head, text) in enumerate(NOTES):
    yy = ky + 112 + i * 62
    d.text((x0 + 60, yy), "\u2713", font=ImageFont.truetype("C:/Windows/Fonts/seguisym.ttf", 34), fill=GOLD, anchor="lm")
    d.text((x0 + 110, yy), head, font=font(28), fill=TEXT, anchor="lm")
    d.text((x0 + 340, yy), text, font=font(27, False), fill=DIM, anchor="lm")
legend = (("Head", (237, 137, 124)), ("Body & neck", (249, 211, 108)), ("Wings", (124, 180, 237)),
          ("Cathedral", (137, 212, 149)), ("Chest", (203, 149, 224)), ("Tail", (89, 212, 212)), ("Legs", (232, 170, 197)))
for i, (name, rgb) in enumerate(legend):
    xx = 1050 + 62 + i * 143
    yy = top + 1100 - 46
    d.rectangle((xx - 40, yy - 9, xx - 22, yy + 9), fill=rgb)
    d.text((xx - 14, yy), name, font=font(17, False), fill=TEXT, anchor="lm")

sheet.save(OUT)
print(OUT, sheet.size)
