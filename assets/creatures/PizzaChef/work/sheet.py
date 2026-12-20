# Plain Python + Pillow: lays the rendered panels out as PizzaChef_ReferenceSheet.png.
import os
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PANELS = ROOT + "/work/panels"
W, H = 3200, 2760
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
row(796, 480, [("FACE - FRONT", "face_front", 1), ("FACE - SIDE", "face_side", 1), ("CHEF HAT - FRONT", "hat_front", 1),
               ("CHEF HAT - SIDE", "hat_side", 1), ("CHEF HAT - TOP", "hat_top", 1)])
row(1292, 480, [("CRUST", "crust", 1.1), ("CHEESE SURFACE", "cheese", 1), ("PEPPERONI", "pepperoni", 1),
                ("BASIL LEAF", "basil", 1), ("SCARF KNOT", "scarf", 1.1), ("CHEESE - BACK", "body_back", 0.9)])
row(1788, 480, [("ARMS + PEEL", "arms", 1.25), ("RIGHT HAND", "hand_r", 1), ("LEFT HAND", "hand_l", 1),
                ("PEEL - FRONT", "peel_front", 1.25), ("PEEL - SIDE", "peel_side", 0.75), ("LEGS + SHOES", "legs", 0.9),
                ("SHOE", "shoe", 1)])
card("MATERIAL + COLOR PALETTE", 20, 2284, W - 40, 456)
PALETTE = [("Cheese", "FFD550"), ("Baked spot", "EC8A1F"), ("Crust", "CF7F27"), ("Toasted", "A8561A"),
           ("Dough", "F5C266"), ("Sauce", "D2491C"), ("Pepperoni", "CC3420"), ("Basil", "4F9A22"),
           ("Scarf", "D72A1E"), ("Hat cloth", "F2EFEA"), ("Moustache", "4A2612"), ("Eye brown", "5A3016"),
           ("Skin", "F3B766"), ("Wood", "E3AC66"), ("Shoe", "F1EFEC"), ("Sole", "DCD8D2")]
step = (W - 40) / 8
for i, (label, hx) in enumerate(PALETTE):
    cx, cy = 20 + step * (i % 8 + 0.5), 2364 + 184 * (i // 8)
    d.ellipse((cx - 48, cy, cx + 48, cy + 96), fill="#" + hx, outline=(120, 110, 100), width=2)
    d.text((cx, cy + 122), label, font=font(24), fill=(235, 230, 222), anchor="mm")
    d.text((cx, cy + 152), "#" + hx, font=font(20), fill=(160, 152, 140), anchor="mm")

sheet.save(ROOT + "/PizzaChef_ReferenceSheet.png")
