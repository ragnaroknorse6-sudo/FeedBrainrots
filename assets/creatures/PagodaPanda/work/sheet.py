# Plain Python + Pillow: lays the rendered panels out as PagodaPanda_ReferenceSheet.png.
import os
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PANELS = ROOT + "/work/panels"
W, H = 3200, 2280
BG, CARD, GOLD, TEXT = (24, 23, 23), (33, 31, 30), (190, 146, 56), (250, 222, 140)

sheet = Image.new("RGB", (W, H), BG)
d = ImageDraw.Draw(sheet)


def font(size):
    return ImageFont.truetype("C:/Windows/Fonts/segoeuib.ttf", size)


def card(label, x, y, w, h):
    d.rounded_rectangle((x, y, x + w, y + h), 18, fill=CARD, outline=GOLD, width=3)
    tw = d.textlength(label, font=font(28))
    d.rounded_rectangle((x + (w - tw) / 2 - 20, y + 12, x + (w + tw) / 2 + 20, y + 58), 10, outline=GOLD, width=2)
    d.text((x + w / 2, y + 35), label, font=font(28), fill=TEXT, anchor="mm")


def panel(label, name, x, y, w, h):
    card(label, x, y, w, h)
    im = Image.open(f"{PANELS}/{name}.png").convert("RGBA")
    im.thumbnail((w - 20, h - 82), Image.LANCZOS)
    sheet.paste(im, (x + (w - im.width) // 2, y + 70 + (h - 82 - im.height) // 2), im)


def row(y, h, specs):
    x, gap = 20, 16
    unit = (W - 2 * x - gap * (len(specs) - 1)) / sum(s[2] for s in specs)
    for label, name, weight in specs:
        w = int(unit * weight)
        panel(label, name, x, y, w, h)
        x += w + gap


row(20, 760, [("FRONT VIEW", "front", 1), ("LEFT SIDE VIEW", "left", 1), ("BACK VIEW", "back", 1),
              ("RIGHT SIDE VIEW", "right", 1), ("TOP VIEW", "top", 1.1), ("THREE-QUARTER", "hero", 1.2)])
row(796, 480, [("HEAD - FRONT", "face_front", 1), ("HEAD - SIDE", "face_side", 1), ("HEAD - 3/4", "face_q", 1),
               ("EYES + NOSE", "eye_nose", 1), ("EAR DETAIL", "ear", 0.85), ("HAND ON BAMBOO", "hand_r", 0.85),
               ("RESTING HAND", "hand_l", 0.85)])
row(1292, 500, [("PAGODA HAT", "hat_front", 1), ("HAT TOP", "hat_top", 1), ("HAT UNDERSIDE", "hat_under", 1),
                ("ROOF TILES + TRIM", "roof_detail", 1), ("BELL", "bell", 0.75), ("BAMBOO", "bamboo", 0.8)])
x = 20
for label, name, w in (("BODY", "body", 480), ("PAW - FRONT", "paw_front", 400), ("PAW - SIDE", "paw_side", 400),
                       ("TAIL", "tail", 400)):
    panel(label, name, x, 1808, w, 452)
    x += w + 16
card("MATERIAL + COLOR PALETTE", x, 1808, W - 20 - x, 452)
PALETTE = [("Black fur", "272424"), ("White fur", "F2ECE1"), ("Roof red", "C22A1D"), ("Roof trim", "49606E"),
           ("Gold", "EDB133"), ("Bamboo", "72A62B"), ("Leaf", "528C24"), ("Paw pad", "4B352D"),
           ("Eye brown", "3B2317"), ("Nose gloss", "0E0C0C"), ("Window", "F1CBA6"), ("Dark wood", "43261F")]
step = (W - 20 - x) / 6
for i, (label, hx) in enumerate(PALETTE):
    cx, cy = x + step * (i % 6 + 0.5), 1920 + 176 * (i // 6)
    d.ellipse((cx - 48, cy - 10, cx + 48, cy + 86), fill="#" + hx, outline=(120, 110, 100), width=2)
    d.text((cx, cy + 108), label, font=font(24), fill=(235, 230, 222), anchor="mm")
    d.text((cx, cy + 138), "#" + hx, font=font(20), fill=(160, 152, 140), anchor="mm")

sheet.save(ROOT + "/PagodaPanda_ReferenceSheet.png")
