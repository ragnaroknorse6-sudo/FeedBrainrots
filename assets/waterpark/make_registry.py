"""Stage 11: writes the asset list, motion table, material list and guides from the exported files.  python make_registry.py"""
import json, re, csv, glob, os
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.normpath(os.path.join(HERE, "../..")); P = os.path.join(os.path.expanduser("~"), "Downloads", "Brainrot Models", "Floating_Waterpark_Project")
MAN = P + "/03_FBX_Exports/_manifest/"; load = lambda f: json.load(open(f, encoding="utf8")); J = load(P + "/04_Textures/palette_cells.json")
plan = open(ROOT + "/docs/waterpark/PRODUCTION_PLAN.md", encoding="utf8").read(); A, coll = [], None
for l in plan.split("## 3. Style rules")[0].splitlines():
    m = re.match(r"### (\w+)$", l); coll = m[1] if m else coll; m = re.match(r"\| (WATERPARK_\w+_V01) \| (.+?) \| [\d, ]+ \| (.*?) ?\|", l)
    if m: A.append((m[1], m[2], coll))
FB = {os.path.basename(f)[:-4]: os.path.relpath(f, P).replace("\\", "/") for f in glob.glob(P + "/03_FBX_Exports/**/*.fbx", recursive=True)}; RG = {os.path.basename(f)[:-8] for f in glob.glob(P + "/05_Animations/Roblox_Rigs/*.fbx")}
SYS = [("BRIDGE_LANTERN|LANTERN_POST", "Scenery light"), ("BRIDGE_BUNTING", "Scenery"), ("BRIDGE", "Walkway"), ("WATER_WHEEL", "Turning scenery; can push players"), ("RIVER_SURFACE", "Swimmable river"), ("RAPIDS|EDGE_FALL|WATERFALL", "Moving water; edge falls lead off the island"), ("SLIDE", "Water slide ride"), ("INFLATABLE", "Floating ring"), ("DIVING", "Diving and jumping"), ("TRAMPOLINE|JUMP_MAT", "Trampoline launch"), ("CARGO", "Climbing"), ("OBBY", "Obstacle course"), ("DOCK_LADDER", "Climbing"), ("DOCK", "Fishing"), ("SNACKS", "Snack counter buffs"), ("PICNIC|BENCH|SEAT_LOG", "Seating"), ("CAMPFIRE", "Campfire hangout"), ("BUBBLE", "Bubble cannon and scoring"), ("TECH", "Jetpack fuel and launch"), ("SKY|CLOUD|MINI", "Sky scenery"), ("ISLAND|CLIFF|PATH|GRASS|ROCK_|ENV_ROCK", "Ground to walk on"), ("", "Scenery")]
LOC = {"ENVIRONMENT": "Terrain", "BRIDGES": "Bridges", "WATER_SYSTEM": "Water", "WATER_ACTIVITIES": "WaterActivities", "OBBY": "Obby", "SOCIAL_ZONES": "SocialZones", "INTERACTIVE_OBJECTS": "Interactive", "DECORATION": "Decoration"}
rows, motion, missing = [], [], []; num = lambda v: "(" + ", ".join(f"{c:g}" for c in (round(x, 2) + 0 for x in v)) + ")"
for ID, name, c in A:
    if ID not in FB: missing.append(ID); continue
    d = load(MAN + ID + ".json"); mv = load(MAN + ID + ".motion.json"); motion += mv; vis = {k: v for k, v in d.items() if "__" in k}; col = [k for k in d if "__" not in k]; tex = set()
    for v in vis.values():
        for m in v["mat"]: tex.add("Palette" if m == "Palette" else m if "WP_" + m not in J["solo"] or os.path.exists(P + f"/04_Textures/BaseColor/WP_{m}_BaseColor.png") else "")
    piv = {}; [piv.setdefault(k.split("__")[0], v["pivot"]) for k, v in vis.items()]; mo = sorted({r["object"] for r in mv}); short = lambda n: n.replace(ID, "").strip("_") or "whole asset"
    rows.append({"Asset ID": ID, "Asset Name": name, "Blender Collection": c, "FBX File": FB[ID][15:], "Texture Folder": "04_Textures: " + ", ".join(sorted("WP_" + t for t in tex if t)) if tex - {""} else "none (plain colour)",
        "Pivot": "; ".join(f"{short(o)} turns/moves about {num(piv[o])}" for o in mo if o in piv) or "asset origin (0, 0, 0)", "Collision": f"{len(col)} shape{'s' * (len(col) != 1)}: " + ", ".join(short(k) for k in col) if col else "none needed" if c == "DECORATION" or re.search("BUNTING|LANTERN|ROD|FALL_V01|RIVER_SURFACE|AIRCON|PROJECTILE", ID) else "none; use its parts' shapes",
        "Animation": (f"05_Animations/Roblox_Rigs/{ID}_RIG.fbx; " if ID in RG else "") + (f"{len(mo)} moving part{'s' * (len(mo) != 1)}, see MOTION_TABLE.csv" if mo else "none"), "Game System": next(v for k, v in SYS if re.search(k, ID)), "Roblox Location": f"Workspace/Waterpark/{LOC[c]}/{ID}" if "PROJECTILE" not in ID else f"ReplicatedStorage/Waterpark/{ID}",
        "Triangles": sum(v["tris"] for v in vis.values()), "Parts": len(vis)})
extra = [k for k in FB if k not in {a[0] for a in A} and "ISLAND_" not in k or k.startswith("WATERPARK_ISLAND_") and 0]
R = P + "/07_Documentation/Asset_Registry/"; F = list(rows[0]); os.makedirs(R, exist_ok=True)
def table(path, rs, f):
    with open(path, "w", newline="", encoding="utf-8-sig") as h: w = csv.DictWriter(h, f); w.writeheader(); w.writerows(rs)
table(R + "ASSET_REGISTRY.csv", rows, F); table(R + "MOTION_TABLE.csv", motion, list(motion[0]))
with open(R + "ASSET_REGISTRY.md", "w", encoding="utf8") as h:
    h.write(f"# Waterpark asset list\n\n{len(rows)} assets. IDs are permanent. Positions are in studs, Blender axes (Z up). None of these files has been imported into Roblox Studio yet.\n")
    for c in LOC: h.write(f"\n## {c}\n\n| " + " | ".join(F) + " |\n|" + "---|" * len(F) + "\n" + "".join("| " + " | ".join(str(r[k]) for k in F) + " |\n" for r in rows if r["Blender Collection"] == c))
hx = lambda c: "#%02X%02X%02X" % tuple(c)
with open(P + "/04_Textures/MATERIALS.md", "w", encoding="utf8") as h:
    h.write("# Materials\n\nTextures are PNG, 512 x 512 or smaller (the fading fall is 512 x 1024). Normal maps are the OpenGL kind Roblox asks for.\n\n## Textured materials (SurfaceAppearance)\n\n| Material | Colour | Roughness | Normal |\n|---|---|---|---|\n")
    for n in sorted(J["solo"]):
        e = lambda d, k: (lambda f: f if os.path.exists(P + f"/04_Textures/{d}/{f}") else "")(f"{n}_{k}.png")
        if e("BaseColor", "BaseColor"): h.write(f"| {n} | {'WP_FallFadeRoblox_BaseColor.png (has see-through)' if n == 'WP_FallFade' else e('BaseColor', 'BaseColor')} | {e('Roughness', 'Roughness')} | {e('Normal', 'Normal')} |\n")
    h.write("\n## Glow, glass and mist (no texture)\n\n| Material | Colour | Roblox material |\n|---|---|---|\n"); [h.write(f"| {n} | {hx(v['color'])} | {'Neon' if 'Glow' in n else 'Glass, transparency 0.6' if 'Glass' in n else 'Replace with a ParticleEmitter'} |\n") for n, v in sorted(J["solo"].items()) if not os.path.exists(P + f"/04_Textures/BaseColor/{n}_BaseColor.png")]
    h.write("\n## Shared palette\n\nEvery plain colour lives in `WP_Palette_BaseColor.png` with matching roughness. `WP_Palette_EmissiveMask.png` marks the crystals: set it as the emissive mask on crystal parts if you want them to glow. Nothing in the park is modelled as real metal, so the metalness map is black.\n\n| Colour name | Value |\n|---|---|\n"); [h.write(f"| {n} | {hx(c)} |\n") for n, c in sorted(J["colors"].items())]
neon = "".join(f"\t{n[3:]} = Color3.fromRGB({', '.join(map(str, v['color']))}),\n" for n, v in sorted(J["solo"].items()) if "Glow" in n); t = open(HERE + "/studio/SetupWaterparkImport.luau", encoding="utf8").read()
if "--NEON--" in t: open(HERE + "/studio/SetupWaterparkImport.luau", "w", encoding="utf8", newline="\n").write(t.replace("--NEON--\n", neon))
print("REG", len(rows), "missing fbx", missing, "fbx not in plan", [k for k in FB if k not in {a[0] for a in A} and not k.startswith("WATERPARK_ISLAND_")], "motion rows", len(motion), "rigs", len(RG))
