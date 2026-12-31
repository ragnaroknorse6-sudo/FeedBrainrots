# Bleed each view's colours outward so projection never samples the background.
import os, numpy as np
from PIL import Image
from scipy import ndimage
os.chdir(os.path.dirname(os.path.abspath(__file__)))
for n in ("baby", "grown", "apex"):
    for v in ("front", "right", "back", "left"):
        a = np.array(Image.open(f"{n}_{v}{'_body' if n == 'apex' else ''}.png").convert("RGBA"))
        solid = ndimage.binary_erosion(a[..., 3] > 200, iterations=3)
        i = ndimage.distance_transform_edt(~solid, return_distances=False, return_indices=True)
        out = a.copy(); out[..., :3] = a[..., :3][i[0], i[1]]
        Image.fromarray(out).save(f"{n}_{v}_fill.png")
