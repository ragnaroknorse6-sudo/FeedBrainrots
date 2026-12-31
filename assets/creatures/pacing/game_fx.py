"""Turns the Studio kits (<Creature>/vfx/kit/*.luau) into small timelines for the game
(<Creature>/vfx/game/*.luau), played by src/client/Creatures/FxPlayer.luau.

python game_fx.py        run after studio_kit.js and debris.py

A timeline holds the same events as the kit's play(), without its code, template builder,
camera moves or screen effects. Per effect:
  hit    kit time the blow lands (0 = none); the player stretches the time before it to fit the fight
  reach  studs from the caster to the target
  stand  how far behind the kit's origin the caster stands
  leap   the creature jumps to the foe, so the effect is not stretched
  made   the stage size the kit was built round
"""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
# hit, reach, stand, lead (seconds the clip runs before the kit starts), leap (the creature jumps to the foe),
# made (the stage size the kit was built round: 1 Baby, 1.5 Grown, 2 Apex)
AIM = {
    "cometclaw_bonk": (0.6, 5.7, 0, 0, True, 2), "cometclaw_big_clap": (0.875, 10, 0, 0, True, 2),
    "cometclaw_icicle_toss": (1.195, 18, 0, 0, False, 2), "cometclaw_deep_freeze": (1.105, 11.5, 0, 0, False, 2),
    "cometclaw_ultimate": (2.4, 6, 0, 0, True, 2), "cometclaw_happy": (0, 0, 0, 0, False, 1.5),
    "cometclaw_evolve_grown": (2.2, 0, 0, 0, False, 1.5), "cometclaw_evolve_apex": (2.6, 0, 0, 0, False, 2),
    "orrery_bonk": (0.6, 6.4, 0, 0, True, 2), "orrery_iron_bash": (0.7, 6.4, 0, 0, True, 2),
    "orrery_forge_throw": (1.3, 18.8, 0, 0, False, 2), "orrery_ground_slam": (0.983, 6, 0, 0, True, 2),
    "orrery_ultimate": (2.509, 13, 0, 0, False, 2), "orrery_happy": (0, 0, 0, 0, False, 1.5),
    "orrery_evolve_grown": (2.0, 0, 0, 0, False, 1.5), "orrery_evolve_apex": (2.2, 0, 0, 0, False, 2),
    "drakino_bonk": (0.6, 4.6, 4.6, 0.6, True, 2), "drakino_star_drop": (1.28, 11, 11, 0, False, 2),
    "drakino_ultimate": (2.4, 20, 0, 0, False, 2), "drakino_happy_burst": (0, 0, 0, 0.636, False, 1.5),
    "drakino_evolve_grown": (1.9, 0, 0, 0, False, 1.5), "drakino_evolve_apex": (1.9, 0, 0, 0, False, 2),
    "drakino_egg_hatch": (0, 0, 0, 1.8, False, 1), "cometclaw_egg_hatch": (0, 0, 0, 0, False, 1),
    "orrery_egg_hatch": (0, 0, 0, 0, False, 1), "drakino_evolve_baby": (1.9, 0, 0, 0, False, 1),
    "cometclaw_evolve_baby": (2.1, 0, 0, 0, False, 1), "orrery_evolve_baby": (2.0, 0, 0, 0, False, 1),
}
N = r"(-?[\d.]+(?:e-?\d+)?)"
S = r'"([^"]+)"'
V3 = rf"Vector3\.new\(({N}, {N}, {N})\)".replace(N, r"-?[\d.]+(?:e-?\d+)?")
CF = r"CFrame\.new\(([-\d., e]+)\)"
AT = rf"task\.delay\({N}, function\(\) "
X = rf"local x = find\(h, {S}\); "
G = r"if not x then return end; "
TW = rf"TweenService:Create\(x, TweenInfo\.new\({N}, Enum\.EasingStyle\.(\w+), Enum\.EasingDirection\.(\w+), 0, false\), "


def num(v):
    v = round(float(v), 4)
    return str(int(v)) if v == int(v) else repr(v)


def nums(text):
    return ",".join(num(v) for v in text.split(","))


def style(a, b):
    return f'"{a}","{b}"'


RULES = [
    (AT + X + G + rf"x\.(Transparency|Rate|Brightness) = {N} end\)", lambda t, p, k, v: f'{t},"=","{p}","{k}",{num(v)}'),
    (AT + X + G + r"x\.Enabled = (true|false) end\)", lambda t, p, v: f'{t},"=","{p}","Enabled",{v}'),
    (AT + X + G + rf"x\.Enabled = true task\.delay\({N}, .*", lambda t, p, d: f'{t},"on","{p}",{num(d)}'),
    (AT + X + G + rf"x\.CFrame = h\.origin \* {CF} end\)", lambda t, p, c: f'{t},"at","{p}",{{{nums(c)}}}'),
    (AT + X + rf'if x then if x:IsA\("ParticleEmitter"\) then x:Emit\({N}\).*', lambda t, p, n: f'{t},"emit","{p}",{num(n)}'),
    (AT + X + rf"(?:x\.(?:Size) = {V3}; )?" + TW + rf"\{{Size = {V3}\}}\):Play\(\) end\)",
     lambda t, p, f, d, a, b, v: f'{t},"tw","{p}","Size",{num(d)},{style(a, b)},{{{nums(v)}}}' + (f",{{{nums(f)}}}" if f else "")),
    (AT + X + rf"(?:x\.\w+ = {N}; )?" + TW + rf"\{{(\w+) = {N}\}}\):Play\(\) end\)",
     lambda t, p, f, d, a, b, k, v: f'{t},"tw","{p}","{k}",{num(d)},{style(a, b)},{num(v)}' + (f",{num(f)}" if f else "")),
    (AT + X + TW + rf"\{{CFrame = h\.origin and h\.origin \* {CF} or .*", lambda t, p, d, a, b, c: f'{t},"move","{p}",{num(d)},{style(a, b)},{{{nums(c)}}}'),
    (AT + rf"toss\(h, {S}, {V3}, {V3}\) end\)", lambda t, p, v, w: f'{t},"toss","{p}",{{{nums(v)}}},{{{nums(w)}}}'),
    (AT + X + G + rf"local t0 = os\.clock\(\); local last.*?os\.clock\(\) - t0, {N}\); local ang = math\.rad\({N} \* a\).*local out = base \* CFrame\.Angles\(0, (0, ang|ang, 0)\).*",
     lambda t, p, d, r, ax: f'{t},"spin","{p}","{"z" if ax == "0, ang" else "y"}",{num(d)},{num(r)}'),
    (AT + X + r"local P = \{(.*?)\}; local pts.*?os\.clock\(\) - t0\) / " + N + r", 0, 1\); local d = TweenService:GetValue\(a, Enum\.EasingStyle\.(\w+), Enum\.EasingDirection\.(\w+)\) \* total - " + N
     + r"; .*?math\.rad\(" + N + r" \+ " + N + r" \* \(os\.clock\(\) - t0\)\)\) \* " + CF + r" \* CFrame\.Angles\(math\.rad\(hv\.Value\), 0, 0\) \* " + CF + r";.*",
     lambda t, p, pts, d, a, b, lag, r0, r1, o1, o2: path(t, p, pts, d, a, b, lag, r0, r1, o1, o2)),
    (AT + r"if h\.screen == false.*", lambda t: None),
]
SKIP = ("  do local UIS", "  if h.caster", "  for _, d in h.folder", "  if h.screen ~= false", "end", "return M", "")
SAME = "1,0,0,0,1,0,0,0,1"


def path(t, p, pts, d, a, b, lag, r0, r1, o1, o2):
    flat = ",".join(nums(v) for v in re.findall(r"Vector3\.new\(([^)]*)\)", pts))
    off = [nums(o) for o in (o1, o2)]
    tail = "" if all(o == "0,0,0," + SAME for o in off) else f",{{{off[0]}}},{{{off[1]}}}"
    return f'{t},"path","{p}",{num(d)},{style(a, b)},{num(lag)},{num(r0)},{num(r1)},{{{flat}}}{tail}'


total = 0
for who in ("Cometclaw", "OrreryForgemaster", "LunarDrakino"):
    out = ROOT / who / "vfx" / "game"
    out.mkdir(exist_ok=True)
    for f in sorted((ROOT / who / "vfx" / "kit").glob("*.luau")):
        text = f.read_text(encoding="utf-8")
        hit, reach, stand, lead, leap, made = AIM.get(f.stem, (0, 0, 0, 0, False, 2))
        dur = float(re.search(r"DURATION = ([\d.]+)", text)[1]) + lead
        rows = []
        for line in text[text.index("function M.play(h)"):].split("\n")[1:]:
            if line.startswith("  task.delay("):
                for pattern, make in RULES:
                    m = re.fullmatch(pattern, line.strip())
                    if m:
                        g = m.groups()
                        at = float(g[0]) + lead
                        row = make(num(at), *g[1:])
                        if row:
                            rows.append((at, row))
                        break
                else:
                    if "h.folder:Destroy()" not in line:
                        raise SystemExit(f"{f.name}: no rule for {line[:300]}")
            elif not line.startswith(SKIP[:4]) and line not in SKIP[4:]:
                raise SystemExit(f"{f.name}: {line[:200]}")
        rows.sort(key=lambda r: r[0])
        body = "\n".join("\t{" + r + "}," for _, r in rows)
        text = (f"-- Generated by assets/creatures/pacing/game_fx.py from {f.name}; do not edit.\n"
                f"return {{ seconds = {num(dur)}, hit = {hit}, reach = {reach}, stand = {stand}, "
                f"leap = {str(leap).lower()}, made = {made}, events = {{\n{body}\n}} }}\n")
        (out / f.name).write_text(text, encoding="utf-8", newline="\n")
        total += len(text)
        print(f"{f.stem:26} {len(rows):5} events {len(text):7} bytes")
print("total", total)
