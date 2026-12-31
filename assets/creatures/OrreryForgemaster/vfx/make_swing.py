"""The hammer's swept ribbon for Iron Bash: one mesh per drawn step, built along the real path of the
Apex hammer head (track_Ability_Melee.json). U runs along the sweep, V across it."""
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
SIM = Path.home() / ".claude/skills/roblox-vfx/sim/meshes"
track = json.loads((HERE / "track_Ability_Melee.json").read_text())
# frames 6, 7, (the front of the turn, which falls between two frames), 8 and 12
PTS = [track[5], [4.7, 2.6, 0.6], track[6], [0.2, 2.6, -4.8], [-2.4, 3.4, -4.3], track[7], track[11]]
box = json.loads((HERE / "meshes.json").read_text())


def at(u):
    """Catmull-Rom through PTS, u from 0 to 1."""
    n = len(PTS) - 1
    i = min(int(u * n), n - 1)
    f = u * n - i
    p = [PTS[max(0, min(n, i + k))] for k in (-1, 0, 1, 2)]
    return [0.5 * (2 * p[1][a] + (p[2][a] - p[0][a]) * f + (2 * p[0][a] - 5 * p[1][a] + 4 * p[2][a] - p[3][a]) * f * f
                   + (3 * p[1][a] - p[0][a] - 3 * p[2][a] + p[3][a]) * f ** 3) for a in range(3)]


def ribbon(name, u0, u1, n=36):
    """Pointed tail at u0, fullest near u1."""
    v, vt, fc = [], [], []
    for i in range(n + 1):
        s = i / n
        c = at(u0 + (u1 - u0) * s)
        w = (s ** 0.8) * (1 if s < 0.88 else max(0.0, (1 - s) / 0.12) ** 0.5)
        for side, k in ((0, 1 - 0.42 * w), (1, 1 + 0.16 * w)):
            v.append((c[0] * k, c[1] + (side - 0.6) * 0.5 * w, c[2] * k))
            vt.append((s, side))
        if i:
            a = 2 * i
            fc.append((a - 2, a - 1, a + 1, a))
    lines = ["v %.4f %.4f %.4f" % p for p in v] + ["vt %.4f %.4f" % p for p in vt] + ["f " + " ".join(f"{q + 1}/{q + 1}" for q in f) for f in fc]
    for out in (SIM, HERE / "meshes"):
        (out / f"{name}.obj").write_text("\n".join(lines) + "\n")
    lo, hi = [min(p[a] for p in v) for a in range(3)], [max(p[a] for p in v) for a in range(3)]
    box[name] = {"size": [round(h - l, 4) for l, h in zip(lo, hi)], "centre": [round((h + l) / 2, 4) for l, h in zip(lo, hi)], "tris": len(fc) * 2}


for k, (a, b) in enumerate(((0.0, 0.34), (0.02, 0.66), (0.1, 0.92), (0.34, 1.0), (0.62, 1.0))):
    ribbon(f"of_swing_{k}", a, b)
(HERE / "meshes.json").write_text(json.dumps(box, indent=0))
