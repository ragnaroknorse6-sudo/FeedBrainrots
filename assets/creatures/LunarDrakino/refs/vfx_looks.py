import sys
from PIL import Image, ImageDraw, ImageFont
d = sys.argv[1] + "/mcp-Claude_Browser-blob-"
met, grav, beam, hit = [Image.open(d + n + ".jpg").convert("RGB") for n in
    ("1798548731451-zpm820", "1798548748566-ud8r27", "1798548748566-v99y3g", "1798548748566-uaozd0")]
rows = [
 ("A  Anime cosmic: swirling ribbons, dark core, thin bright streaks, rings on the floor",
  [(grav,(24,548,231,764)), (grav,(477,548,673,764)), (beam,(296,247,597,464)), (beam,(520,548,846,764))]),
 ("B  Cartoon pop: chunky hard-edged stars, round bursts, outlines, very readable on a phone",
  [(hit,(717,247,1044,464)), (hit,(24,247,322,464)), (hit,(24,548,304,764))]),
 ("C  Heavy meteor: fiery trails, real crater, flying rocks, ground glow",
  [(met,(14,149,224,278)), (met,(236,149,444,278)), (met,(447,329,635,458))]),
]
W, H, T = 1400, 300, 44
out = Image.new("RGB", (W, len(rows) * (H + T)), (18, 18, 24))
draw = ImageDraw.Draw(out)
font = ImageFont.truetype("C:/Windows/Fonts/segoeuib.ttf", 24)
for i, (name, cells) in enumerate(rows):
    y = i * (H + T)
    draw.text((12, y + 8), name, font=font, fill=(255, 255, 255))
    x = 8
    for img, box in cells:
        c = img.crop(box)
        c = c.resize((round(c.width * (H - 8) / c.height), H - 8), Image.LANCZOS)
        if x + c.width > W: c = c.crop((0, 0, W - x, H - 8))
        out.paste(c, (x, y + T)); x += c.width + 8
out.save("vfx_looks.png")
