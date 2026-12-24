"""python compose_sheets.py <viewdir> <project> <ID> <title>: labelled turnaround, components and close-up sheets."""
import sys, json, glob, os
from PIL import Image, ImageDraw, ImageFont
d, proj, ID, title = sys.argv[1:5]
BG, INK, ACC = "#EAEEF1", "#1B2430", "#2E8E99"
F = lambda n, b=True: ImageFont.truetype("C:/Windows/Fonts/" + ("arialbd.ttf" if b else "arial.ttf"), n)
def cell(g, dr, name, x, y, n, label, fs=30):
    im = Image.open(os.path.join(d, name + ".png")).convert("RGBA").resize((n, n), Image.LANCZOS); g.paste(im, (x, y), im)
    dr.text((x + n / 2, y + n + 8), label, INK, F(fs), "ma")
def page(w, h, sub):
    g = Image.new("RGB", (w, h), BG); dr = ImageDraw.Draw(g)
    dr.text((w / 2, 50), ID, INK, F(60), "ma"); dr.text((w / 2, 128), f"{title}: {sub}", ACC, F(38), "ma"); return g, dr
info = json.load(open(d + "/info.json")); sz = info["size"]
V = [("FRONT", "FRONT VIEW"), ("BACK", "BACK VIEW"), ("LEFT", "LEFT SIDE VIEW"), ("RIGHT", "RIGHT SIDE VIEW"), ("TOP", "TOP VIEW"), ("BOTTOM", "BOTTOM VIEW"), ("FRONT34", "FRONT THREE-QUARTER VIEW"), ("BACK34", "BACK THREE-QUARTER VIEW")]
g, dr = page(3400, 2020, "eight views")
for i, (n, l) in enumerate(V): cell(g, dr, n, 60 + (i % 4) * 830, 210 + (i // 4) * 870, 790, l)
dr.text((1700, 1970), f"Size: {sz[0]:.1f} wide x {sz[1]:.1f} deep x {sz[2]:.1f} high (studs). All views share one scale.", INK, F(30, False), "ma")
g.save(f"{proj}/01_Reference_Images/Individual_Asset_Turnarounds/{ID}_TURNAROUND.png")
# labelled view and separate pieces
g, dr = page(3400, 1960, "components")
n, ox, oy = 1500, 330, 230
im = Image.open(d + "/FRONT34.png").convert("RGBA").resize((n, n), Image.LANCZOS); g.paste(im, (ox, oy), im)
L = sorted(((ox + x * n, oy + (1 - y) * n, k) for k, (x, y) in info["labels"]["FRONT34"].items()))
half = len(L) // 2
for side, items in ((0, sorted(L[:half], key=lambda t: t[1])), (1, sorted(L[half:], key=lambda t: t[1]))):
    for i, (x, y, k) in enumerate(items):
        ty = 430 + i * 330; tx = 60 if side == 0 else 1870
        w = dr.textlength(k, F(32)); ex = tx + w + 12 if side == 0 else tx - 12
        dr.line((ex, ty + 18, x, y), ACC, 4); dr.ellipse((x - 9, y - 9, x + 9, y + 9), ACC, "white", 3)
        dr.rectangle((tx - 8, ty - 8, tx + w + 8, ty + 44), BG); dr.text((tx, ty), k, INK, F(32))
for i, f in enumerate(sorted(glob.glob(d + "/DT_*.png"))):
    b = os.path.basename(f)[:-4]; cell(g, dr, b, 2260 + (i % 2) * 560, 300 + (i // 2) * 780, 520, b.replace("DT_" + ID + "_", "").replace("DT_WATERPARK_", "").replace("_V01", ""), 32)
g.save(f"{proj}/01_Reference_Images/Individual_Asset_Turnarounds/{ID}_COMPONENTS.png")
c = sorted(glob.glob(d + "/CU_*.png")); g, dr = page(3000, 230 + 1010 * -(-len(c) // 3), "close-ups")
for i, f in enumerate(c): b = os.path.basename(f)[:-4]; cell(g, dr, b, 60 + (i % 3) * 980, 210 + (i // 3) * 1000, 920, b[3:], 34)
g.save(f"{proj}/01_Reference_Images/Closeup_Details/{ID}_CLOSEUPS.png")
