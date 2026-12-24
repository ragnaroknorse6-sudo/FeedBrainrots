"""blender -b --python sheet.py -- <renders dir> <out.png> <columns> <names...>. Tiles renders on a pale ground."""
import bpy, sys, os
import numpy as np
a = sys.argv[sys.argv.index("--") + 1:]
d, out, cols, names = a[0], a[1], int(a[2]), a[3:]
S = 640; rows = -(-len(names) // cols)
sheet = np.ones((rows * S, cols * S, 4), np.float32); sheet[..., :3] = (.93, .93, .98)
for i, n in enumerate(names):
    im = bpy.data.images.load(os.path.join(d, n + ".png")); im.scale(S, S)
    p = np.array(im.pixels[:], np.float32).reshape(S, S, 4)
    r, c = rows - 1 - i // cols, i % cols
    t = sheet[r * S:(r + 1) * S, c * S:(c + 1) * S]
    t[..., :3] = p[..., :3] * p[..., 3:] + t[..., :3] * (1 - p[..., 3:])
o = bpy.data.images.new("sheet", cols * S, rows * S); o.pixels = sheet.ravel()
o.filepath_raw = out; o.file_format = "PNG"; o.save()
