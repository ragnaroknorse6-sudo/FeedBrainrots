"""manifest.json -> a folder module Studio can require: python make_place_data.py <out folder>. Delete the folder after use."""
import json, os, sys, shutil
HERE = os.path.dirname(os.path.abspath(__file__))
man = json.load(open(os.path.join(HERE, "..", "manifest.json")))
SKIP = {"WATER_EDGE", "DUEL_ARENA_FAR"}    # sea foam: this island floats; far copy: the big groups are always loaded instead


def lua(v):
    if v is None:
        return "nil"
    if isinstance(v, bool):
        return str(v).lower()
    if isinstance(v, (int, float)):
        return f"{v:g}" if abs(v) < 1e5 else str(v)
    if isinstance(v, str):
        return json.dumps(v)
    if isinstance(v, dict):
        return "{" + ",".join(f"[{json.dumps(k)}]={lua(x)}" for k, x in v.items() if x is not None) + "}"
    return "{" + ",".join(lua(x) for x in v) + "}"


scale = lambda s: s if isinstance(s, list) else [s] * 3
data = {
    "palette": {k: v["hex"] for k, v in man["palette"].items()} | {"ScreenLogo": "#FFFFFF"},
    "modules": {k: {"names": list(v["parts"]), "centres": {n: p["centre"] for n, p in v["parts"].items()}} for k, v in man["modules"].items()},
    "placements": [[p["object"], p["module"], p["team"] or False, p["position"] + p["rotation"] + scale(p["scale"])]
                   for p in man["placements"] if p["module"] not in SKIP],
    "markers": [],
}
for m in man["markers"]:
    e = {"name": m["name"], "at": m["position"] + m["rotation"], "path": m.get("floor_path"),
         "half": [m["half_x"], m["half_y"], m["half_z"]] if "half_x" in m else None,
         "attributes": {k: v for k, v in m.items() if isinstance(v, (str, int, float)) and k != "name" and not k.startswith("half_")}}
    data["markers"].append(e)
out = sys.argv[1]
os.makedirs(out, exist_ok=True)
shutil.copy(os.path.join(HERE, "PlaceArena.luau"), os.path.join(out, "init.luau"))
# one placement per line; Luau allows large tables but not very long constant lists in one function, so split them
rows = data.pop("placements")
with open(os.path.join(out, "Data.luau"), "w", newline="\n") as f:
    f.write("local D=" + lua(data) + "\nlocal P={}\nD.placements=P\nlocal function a(...) for _,r in {...} do table.insert(P,r) end end\n")
    for i in range(0, len(rows), 100):
        f.write("(function()\na(" + ",\n".join(lua(r) for r in rows[i:i + 100]) + ")\nend)();\n")
    f.write("return D\n")
print(len(rows), "placements", len(data["markers"]), "markers")
