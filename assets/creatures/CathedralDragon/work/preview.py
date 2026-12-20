"""Quick check renders: front, left, back, top and 3/4.

blender --background ../CathedralDragon.blend --python preview.py -- <out_dir>
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from studio import shot  # noqa: E402

out = Path(sys.argv[sys.argv.index("--") + 1])
for view, target, scale in (("front", (0, 0, 5.1), 14.2), ("left", (0, 1.5, 5.1), 11.2), ("hero", (0, 0.9, 5.1), 11.6),
                            ("back", (0, 0, 5.1), 10.6), ("top", (0, 1.6, 5), 11.2)):
    shot(out / f"pre_{view}.png", view, target, scale, (900, 900))
