"""preview.png -> front, right, iso / back, left at full size. sheet.py folder out.png"""
import sys
from PIL import Image
a = Image.open(sys.argv[1] + "/preview.png").convert("RGB"); r = a.height
o = Image.new("RGB", (3 * r, 2 * r), (60, 60, 65))
for k, i in enumerate((0, 1, 4, 2, 3)): o.paste(a.crop((i * r, 0, i * r + r, r)), (k % 3 * r, k // 3 * r))
o.save(sys.argv[2])
