"""Run after exporting kits with studio_kit.js: swaps the physics throw of debris for debris.luau. Safe to run twice."""
import re, sys
from pathlib import Path

HERE = Path(__file__).parent
HELPER = (HERE / "debris.luau").read_text(encoding="utf-8")
THROW = re.compile(
    r"local x = find\(h, (\"[^\"]+\")\); x\.Anchored = false; x\.CanCollide = true; "
    r"x\.AssemblyLinearVelocity = (Vector3\.new\([^)]*\)); x\.AssemblyAngularVelocity = (Vector3\.new\([^)]*\)) end\)"
)
total = 0
for kit in sorted(HERE.parent.glob("*/vfx/kit/*.luau")):
    src = kit.read_bytes().decode("utf-8")
    src, n = THROW.subn(r"toss(h, \1, \2, \3) end)", src)
    if n and "local function toss(" not in src:
        src = src.replace("function M.play(h)", HELPER + "function M.play(h)", 1)
    assert "Anchored = false" not in src, kit
    if n:
        kit.write_bytes(src.encode("utf-8"))
        print(n, kit.name)
        total += n
print("throws replaced:", total)
