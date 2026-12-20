"""Lay the rendered panels out as one labelled reference sheet (needs Pillow + numpy)."""
from pathlib import Path
import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

WORK = Path(__file__).resolve().parent
P = WORK / "panels"
OUT = WORK.parent / "SunMoonKing_ReferenceSheet.png"
GOLD, TEXT, PAGE = (190, 150, 70), (240, 214, 150), (14, 13, 16)


def font(size, bold=True):
    return ImageFont.truetype("C:/Windows/Fonts/" + ("georgiab.ttf" if bold else "georgia.ttf"), size)


def backdrop(w, h):
    yy, xx = np.mgrid[0:h, 0:w]
    d = np.clip(np.hypot((xx - w / 2) / (w * 0.72), (yy - h * 0.48) / (h * 0.72)), 0, 1)[..., None]
    rgb = np.array((46, 41, 50)) * (1 - d) + np.array((22, 20, 25)) * d
    return Image.fromarray(rgb.astype(np.uint8), "RGB").convert("RGBA")


def with_glow(img, strength=0.55):
    a = np.asarray(img.convert("RGBA")).astype(np.float32)
    mask = (a[..., 0] > 250) & (a[..., 1] > 185) & (a[..., 2] < 150) & (a[..., 3] > 200)
    m = Image.fromarray((mask * 255).astype(np.uint8), "L")
    r = max(6, img.width // 40)
    wide = np.asarray(m.filter(ImageFilter.GaussianBlur(r))).astype(np.float32) / 255
    near = np.asarray(m.filter(ImageFilter.GaussianBlur(r // 3))).astype(np.float32) / 255
    glow = np.clip(wide * 1.3 + near * 0.5, 0, 1)[..., None] * strength
    return glow * np.array((255, 165, 35), np.float32)


def panel(name, w=None, h=None):
    fg = Image.open(P / f"{name}.png").convert("RGBA")
    if w:
        fg = fg.resize((w, h or round(fg.height * w / fg.width)), Image.LANCZOS)
    bg = backdrop(fg.width, fg.height)
    bg.alpha_composite(fg)
    rgb = np.asarray(bg.convert("RGB")).astype(np.float32)
    glow = with_glow(fg)
    rgb = 255 - (255 - rgb) * (255 - glow) / 255  # screen blend
    return Image.fromarray(rgb.astype(np.uint8), "RGB")


def label(draw, cx, y, text, size=28):
    f = font(size)
    tw = draw.textlength(text, font=f)
    box = (cx - tw / 2 - 18, y, cx + tw / 2 + 18, y + size + 18)
    draw.rectangle(box, fill=(20, 17, 14), outline=GOLD, width=2)
    draw.text((cx, y + (size + 18) / 2), text, font=f, fill=TEXT, anchor="mm")


W, M = 3200, 12
rows = [
    (900, [("view_front", "FRONT VIEW"), ("view_left", "LEFT SIDE (SUN)"), ("view_back", "BACK VIEW"),
           ("view_right", "RIGHT SIDE (MOON)"), ("view_top", "TOP VIEW")]),
    (640, [("face", "FACE CLOSE-UP"), ("head", "HEAD DETAIL"), ("crown", "CROWN DETAIL"),
           ("crown_back", "CROWN REAR"), ("crown_under", "CROWN UNDERSIDE")]),
    (700, [("robe_sun", "ROBE DETAIL (SUN)"), ("robe_moon", "ROBE DETAIL (MOON)"), ("robe_back", "BACK ROBE"),
           ("cape", "CAPE & COLLAR"), ("body", "BODY UNDER ROBE")]),
    (640, [("hand_sun", "SUN HAND & ORB"), ("hand_moon", "MOON HAND & ORB"), ("cuff", "SLEEVE & CUFF"),
           ("feet", "FEET"), ("feet_side", "FOOT PROFILE")]),
]

HEAD_H, BOTTOM_H = 150, 1360
H = HEAD_H + sum(r[0] for r in rows) + BOTTOM_H + M
sheet = Image.new("RGB", (W, H), PAGE)
d = ImageDraw.Draw(sheet)
d.text((W / 2, 62), "SUN & MOON KING", font=font(72), fill=TEXT, anchor="mm")
d.text((W / 2, 122), "3D modelling and texturing reference  \u2022  1 unit = 1 stud  \u2022  6.2 studs tall",
       font=font(28, False), fill=(175, 160, 130), anchor="mm")

y = HEAD_H
for h, items in rows:
    cw = W // len(items)
    for i, (name, title) in enumerate(items):
        x = i * cw
        img = panel(name)
        sheet.paste(img.crop((M // 2, M // 2, cw - M // 2, h - M // 2)), (x + M // 2, y + M // 2))
        d.rectangle((x + M // 2, y + M // 2, x + cw - M // 2 - 1, y + h - M // 2 - 1), outline=GOLD, width=2)
        label(d, x + cw / 2, y + 18, title)
    y += h

# bottom left: hero render
hero = panel("hero")
sheet.paste(hero.crop((M // 2, M // 2, 1200 - M // 2, 1350)), (M // 2, y + M // 2))
d.rectangle((M // 2, y + M // 2, 1200 - M // 2 - 1, y + BOTTOM_H - M), outline=GOLD, width=2)
label(d, 600, y + 18, "THREE-QUARTER VIEW")

X0, WR = 1200 + M // 2, 2000 - M


def box(top, height, title):
    d.rectangle((X0, top, X0 + WR - 1, top + height - 1), outline=GOLD, width=2)
    label(d, X0 + WR / 2, top + 12, title)


# ornaments
top = y + M // 2
orn = panel("ornaments")
sheet.paste(orn, (X0 + (WR - orn.width) // 2, top + 56))
box(top, 450, "ORNAMENTS")
for x, name in ((0, "Sun engraving"), (1.3, "Crescent"), (2.55, "Four-point star"), (3.75, "Faceted star"),
                (5.45, "Hem scroll & border"), (6.95, "Collar clasp")):
    px = X0 + (WR - orn.width) // 2 + 980 + (x - 3.55) * (1960 / 8.4)
    d.text((px, top + 420), name, font=font(24, False), fill=TEXT, anchor="mm")

# materials
top += 450 + M
mats = panel("materials", 1920)
sheet.paste(mats, (X0 + (WR - mats.width) // 2, top + 50))
box(top, 510, "MATERIAL REFERENCE")
NAMES = (("Polished gold", "metal 1.0 / rough 0.28"), ("Matte sun fabric", "rough 0.82 / woven bump"),
         ("Navy velvet", "rough 0.88 / sheen"), ("Ivory skin", "rough 0.55"),
         ("Glossy ornament", "clearcoat 0.6"), ("Emissive glow", "emission 1.25"))
for i, (name, spec) in enumerate(NAMES):
    px = X0 + (WR - mats.width) // 2 + (600 + (i * 1.3 - 3.25) * (1200 / 7.8)) * 1.6
    d.text((px, top + 448), name, font=font(24), fill=TEXT, anchor="mm")
    d.text((px, top + 482), spec, font=font(19, False), fill=(175, 160, 130), anchor="mm")

# palette
top += 510 + M
box(top, BOTTOM_H - 450 - 510 - 3 * M, "COLOUR PALETTE")
SWATCHES = [("#E58A12", "Sun fabric"), ("#FBB53C", "Sun face"), ("#EF9A1F", "Sun head"), ("#262B63", "Navy velvet"),
            ("#2C316B", "Moon head"), ("#F4E6CB", "Ivory skin"), ("#EBD6A8", "Cream panel"), ("#E8B23E", "Gold"),
            ("#F2DFAE", "Ivory trim"), ("#FFC028", "Sun glow"), ("#A55F0E", "Iris"), ("#5C180F", "Mouth")]
sw = (WR - 40) / len(SWATCHES)
for i, (hexcode, name) in enumerate(SWATCHES):
    x = X0 + 20 + i * sw
    d.rectangle((x + 8, top + 80, x + sw - 8, top + 230), fill=hexcode, outline=GOLD, width=2)
    d.text((x + sw / 2, top + 260), name, font=font(20), fill=TEXT, anchor="mm")
    d.text((x + sw / 2, top + 292), hexcode, font=font(19, False), fill=(175, 160, 130), anchor="mm")

sheet.save(OUT)
print(OUT, sheet.size)
