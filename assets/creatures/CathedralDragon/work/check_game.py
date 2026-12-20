"""Render the game model: blender --background ../CathedralDragon_Game.blend --python check_game.py -- <out_dir>"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from studio import shot  # noqa: E402

out = Path(sys.argv[sys.argv.index("--") + 1])
for i, (view, target, scale) in enumerate((("hero", (0, 0.9, 5.1), 15.0), ("front", (0, 0, 5.1), 14.3),
                                           ("left", (0, 1.7, 5.1), 11.4), ("head34", (0, -2.3, 8.7), 3.8),
                                           ("cathrear", (0, 0.1, 6.9), 6.0), ("back", (0, 0, 5.1), 14.3))):
    shot(out / f"c{i}.png", view, target, scale, (900, 900))
