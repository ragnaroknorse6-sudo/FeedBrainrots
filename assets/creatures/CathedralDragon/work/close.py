"""Quick close-up checks.  blender --background ../CathedralDragon.blend --python close.py -- <out_dir>"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from studio import shot  # noqa: E402

out = Path(sys.argv[sys.argv.index("--") + 1])
for i, (view, target, scale) in enumerate((
        ("front", (0, -2.4, 8.7), 3.4), ("headside", (0, -2.3, 8.7), 3.4), ("cathrear", (0, 0.1, 6.9), 6.0),
        ("chest", (0, -2.4, 4.0), 3.8), ("hero", (0, 0.9, 5.1), 11.6), ("left", (0, 1.5, 5.1), 11.2))):
    shot(out / f"c{i}.png", view, target, scale, (900, 900))
