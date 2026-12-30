"""One timing table for every creature clip and effect.

Each clip was drawn on a 30 FPS sheet (frame 1..N). PACE says at which second each drawn frame is shown now.
Hits land exactly on Config.Arena.Attack.Windup (Free 0.6, Melee 0.7, Ranged 0.75, AoE 0.8)."""
import bisect

FPS = 60
PACE = {
    "Idle": [(1, 0), (61, 3.6)], "Walk": [(1, 0), (31, 1.4)], "Run": [(1, 0), (21, 0.9)], "Happy": [(1, 0), (46, 2.6)], "Eat": [(1, 0), (50, 3.2)],
    "Ability_Free": [(1, 0), (5, 0.36), (6, 0.48), (7, 0.60), (8, 0.68), (11, 0.88), (15, 1.05), (24, 1.6)],
    "Ability_Melee": [(1, 0), (6, 0.40), (7, 0.53), (8, 0.70), (12, 1.02), (17, 1.4), (24, 1.9)],
    "Ability_Ranged": [(1, 0), (6, 0.40), (9, 0.64), (10, 0.75), (12, 0.84), (15, 1.1), (24, 1.9)],
    "Ability_AoE": [(1, 0), (8, 0.48), (9, 0.60), (11, 0.80), (17, 1.3), (24, 2.0)],
    "Ability_Ultimate": [(1, 0), (6, 0.6), (8, 0.78), (12, 1.15), (18, 1.95), (22, 2.4), (28, 3.05), (36, 4.0)],
    "Egg_Idle": [(1, 0), (41, 2.6)], "Egg_Wobble": [(1, 0), (24, 1.7)], "Egg_Hatch": [(1, 0), (15, 1.5), (17, 1.72), (18, 1.8), (20, 1.92), (30, 3.0)],
}
LOOPS = {"Idle", "Walk", "Run", "Happy", "Egg_Idle"}


def curve(xs, ys):
    """Monotone cubic through the points: speed changes smoothly, never overshoots (Fritsch-Carlson)."""
    n = len(xs)
    h = [xs[i + 1] - xs[i] for i in range(n - 1)]
    d = [(ys[i + 1] - ys[i]) / h[i] for i in range(n - 1)]
    m = [d[0]] + [0 if d[i - 1] * d[i] <= 0 else (3 * (h[i - 1] + h[i])) / ((2 * h[i] + h[i - 1]) / d[i - 1] + (h[i] + 2 * h[i - 1]) / d[i]) for i in range(1, n - 1)] + [d[-1]]

    def at(x):
        if x <= xs[0]:
            return ys[0] + (x - xs[0]) * m[0]
        if x >= xs[-1]:
            return ys[-1] + (x - xs[-1]) * m[-1]
        i = min(bisect.bisect_right(xs, x) - 1, n - 2)
        s = (x - xs[i]) / h[i]
        return ((1 + 2 * s) * (1 - s) ** 2 * ys[i] + s * (1 - s) ** 2 * h[i] * m[i] + s * s * (3 - 2 * s) * ys[i + 1] + s * s * (s - 1) * h[i] * m[i + 1])
    return at


def drawn(clip):
    """second -> drawn frame"""
    p = PACE[clip]
    return curve([s for _, s in p], [f for f, _ in p])


def second(clip, frame):
    """drawn frame -> second"""
    at, lo, hi = drawn(clip), 0.0, PACE[clip][-1][1]
    for _ in range(40):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if at(mid) < frame else (lo, mid)
    return lo


def seconds(clip):
    return PACE[clip][-1][1]


def frames(clip):
    """Exported frames: a loop leaves out the last one, which is its first again."""
    return round(seconds(clip) * FPS) + (0 if clip in LOOPS else 1)


if __name__ == "__main__":
    for c in PACE:
        at = drawn(c)
        v = [at(i / 60) for i in range(frames(c))]
        assert all(b > a for a, b in zip(v, v[1:])), c
        print(f"{c:17} {seconds(c):.2f}s {frames(c)} frames")
    for c, f, s in (("Ability_Free", 7, 0.6), ("Ability_Melee", 8, 0.7), ("Ability_Ranged", 10, 0.75), ("Ability_AoE", 11, 0.8)):
        assert abs(second(c, f) - s) < 1e-6
