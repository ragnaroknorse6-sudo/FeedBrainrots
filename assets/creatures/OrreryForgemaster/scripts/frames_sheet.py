"""One row per clip from rendered frames: python frames_sheet.py <frames dir> <out.png> <columns> <tile>"""
import glob
import os
import sys

from PIL import Image, ImageDraw

src, out, cols, t = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
rows = {}
for p in sorted(glob.glob(os.path.join(src, "*.png"))):
    rows.setdefault(os.path.basename(p).split("__")[1], []).append(p)
im = Image.new("RGB", (cols * t, len(rows) * t))
d = ImageDraw.Draw(im)
for y, (clip, ps) in enumerate(rows.items()):
    for x in range(cols):
        p = ps[round(x * (len(ps) - 1) / (cols - 1))]
        im.paste(Image.open(p).convert("RGB").resize((t, t)), (x * t, y * t))
        d.text((x * t + 6, y * t + 4), f"{clip} {os.path.basename(p)[-6:-4]}", fill="white")
im.save(out)
