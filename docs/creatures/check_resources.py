"""Lists every resource of every creature by its right name, and which ones exist.

    python docs/creatures/check_resources.py

Writes RESOURCES.md in each creature's folder and README.md here, and prints
files whose name is not on the list. Never renames or deletes anything.
"""

import re
import sys
from pathlib import Path

HERE = Path(__file__).parent
FREE = ["Overgrown", "Gilded", "Toxic", "Ancient", "Frozen", "Mecha", "Voidtouched", "Cosmic", "Prismatic", "Celestial"]
LEGENDARY = ["Genesis", "Supernova", "Eclipse", "Nebula", "Singularity"]  # only Legendary and rarer creatures
STAGES = ["Egg", "Stage1", "Stage2", "Stage3"]
CLIPS = ["Egg_Idle", "Egg_Wobble", "Egg_Hatch", "Idle", "Walk", "Run", "Happy", "Eat", "Ability_Free", "Ability_Melee",
         "Ability_Ranged", "Ability_AoE", "Ability_Ultimate", "Evolve_Stage1", "Evolve_Stage2", "Evolve_Stage3"]
MAPS = ["Color", "NormalMap", "Roughness", "Metalness", "Emissive"]


def tiers():
    text = (HERE.parent / "DESIGN_BOOK.md").read_text(encoding="utf-8")
    return {m[1]: (m[2], m[3]) for m in re.finditer(r"^## (\d{3}) .+? — (\w+), (\w+),", text, flags=re.M)}


def names(number, looks):
    """section -> [(file, what it is)], all relative to the creature's folder"""
    out = {"Your pictures": [("images/%s_Reference.png" % number, "your master picture of the creature")]}
    out["Your pictures"] += [(f"images/{number}_{s}_Base{e}.png", w) for s in STAGES
                             for e, w in (("", "normal look"), ("_Clean", "model sheet, what I build from"))]
    out["Your pictures, mutations"] = [(f"images/{number}_{s}_{m}.png", f"{m} look") for m in looks for s in STAGES]
    out["Models"] = [(f"models/{number}_Line.blend", "Blender file with all stages and the rig")]
    out["Models"] += [(f"models/{number}_{s}_Base.fbx", "normal model") for s in STAGES]
    out["Models, mutation parts"] = [(f"models/{number}_{s}_{m}.fbx", f"{m} pieces") for m in looks for s in STAGES]
    out["Animations"] = [(f"models/{number}_Anim_{c}.fbx", "clip") for c in CLIPS]
    out["Effects"] = [(f"vfx/{number}_VFX.jpg", "preview of every built effect")]
    return out


def optional(number):
    """Names that are right but not needed, so not on the list."""
    look = "(Base|%s)" % "|".join(FREE + LEGENDARY)
    return re.compile(rf"images/{number}_((Egg|Stage[123])_{look}(_(Clean|Front|Side|Back|Top))?|Reference(_\w+)?|Keyframes)\.(png|jpg|webp)"
                      rf"|models/{number}_(Egg|Stage[123])_{look}_({'|'.join(MAPS)})\.png"
                      rf"|models/{number}_Anim_({'|'.join(CLIPS)})_Stage[123]\.fbx")


def main():
    tier = tiers()
    index = ["# Creature files", "",
             "One folder for each creature. In it: its file (`NNN_NAME.md`), `RESOURCES.md` (every picture, model and clip by its right name, "
             "ticked when it is there), and the folders `images`, `models` and `vfx`.", "",
             "**Naming:** `number_stage_look.ending`, for example `004_Stage1_Gilded.png`.", "",
             "- **Stage:** `Egg`, `Stage1` (Baby), `Stage2` (Grown), `Stage3` (Apex).",
             "- **Look:** `Base` is the normal look; otherwise the name of the mutation.",
             "- **Extra words at the end:** `_Clean` (model sheet), `_Front`, `_Side`, `_Back`, `_Top` for more views; "
             "`_Color`, `_NormalMap`, `_Roughness`, `_Metalness`, `_Emissive` for textures (png, in `models`).",
             "- **Clips:** `004_Anim_Walk.fbx`, or `004_Anim_Walk_Stage1.fbx` when one stage moves differently.",
             "- **In Studio:** the models are called `OrreryForgemaster_Egg`, `OrreryForgemaster_Stage1` and so on.", "",
             "After adding files, run `python docs/creatures/check_resources.py`. It updates the ticks and tells you about wrong names.", "",
             "The effects themselves are shared and stay in `assets/vfx/creatures` (`CreatureVfx.rbxm`, and 88 pictures in `sprites`).", "",
             "| Creature | Tier, element | File | Pictures | Models | Clips |", "|---|---|---|---|---|---|"]
    wrong = []
    for folder in sorted(p for p in HERE.iterdir() if re.match(r"\d{3}_", p.name)):
        number = folder.name[:3]
        rank, element = tier[number]
        looks = FREE + (LEGENDARY if rank in ("Legendary", "Mythic", "Secret") else [])
        model = "".join(w.capitalize() for w in folder.name[4:].split("_"))
        title = " ".join(w.capitalize() for w in folder.name[4:].split("_"))
        lists = names(number, looks)
        there = {p.relative_to(folder).as_posix() for p in folder.rglob("*") if p.is_file() and p.name != ".gitkeep"}
        known = {f for files in lists.values() for f, _ in files} | {f"{folder.name}.md", "RESOURCES.md"}
        extra = sorted(there - known)
        bad = [f for f in extra if not optional(number).fullmatch(f)]
        wrong += [f"{folder.name}/{f}" for f in bad]
        out = [f"# {number} {title}: resources", "",
               "Written by `docs/creatures/check_resources.py`; run it again after adding files. A tick means the file is here. "
               "The naming rules are in [README.md](../README.md).", "",
               f"Creature file: [{folder.name}.md]({folder.name}.md). Names in Studio: `{model}_Egg`, `{model}_Stage1`, `{model}_Stage2`, `{model}_Stage3`.", ""]
        for section, files in lists.items():
            out += [f"## {section} ({sum(f in there for f, _ in files)} of {len(files)})"]
            out += [f"- [{'x' if f in there else ' '}] `{f}`: {what}" for f, what in files] + [""]
        if extra:
            out += ["## Also here"] + [f"- `{f}`{': **name not on the list**' if f in bad else ''}" for f in extra] + [""]
        (folder / "RESOURCES.md").write_text("\n".join(out), encoding="utf-8", newline="\n")
        full = "GENERATED by" not in (folder / f"{folder.name}.md").read_text(encoding="utf-8")

        def count(*sections):
            files = [f for s in sections for f, _ in lists[s]]
            return f"{sum(f in there for f in files)} of {len(files)}"

        index.append(f"| [{number} {title}]({folder.name}/{folder.name}.md) | {rank}, {element} | {'complete' if full else 'effects only'} | "
                     f"{count('Your pictures', 'Your pictures, mutations')} | {count('Models', 'Models, mutation parts')} | {count('Animations')} |")
    (HERE / "README.md").write_text("\n".join(index) + "\n", encoding="utf-8", newline="\n")
    for f in wrong:
        print("name not on the list:", f)
    print("done,", len(wrong), "wrong names")
    return 1 if wrong else 0


if __name__ == "__main__":
    sys.exit(main())
