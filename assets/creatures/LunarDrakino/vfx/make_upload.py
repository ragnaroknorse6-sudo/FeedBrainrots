"""Collects the Star Drop kit's textures for upload.
<id>__vt = transposed (Studio runs beam textures down the image), <id>__em = colour x alpha."""
import json
import shutil
from pathlib import Path
from PIL import Image, ImageChops

SIM = Path.home() / ".claude/skills/roblox-vfx/sim"
KIT = Path(__file__).parent / "kit"
OUT = KIT / "upload"
OUT.mkdir(parents=True, exist_ok=True)
for ref in json.loads((KIT / "drakino_star_drop.assets.json").read_text())["textures"]:
    name = ref[4:]
    base = SIM / "textures" / f"{name.split('__')[0]}.png"
    dst = OUT / f"{name}.png"
    if name.endswith("__vt"):
        Image.open(base).convert("RGBA").transpose(Image.TRANSPOSE).save(dst)
    elif name.endswith("__em"):
        im = Image.open(base).convert("RGBA")
        a = im.getchannel("A")
        Image.merge("RGB", [ImageChops.multiply(c, a) for c in im.split()[:3]]).save(dst)
    else:
        shutil.copy(base, dst)
    print(name, Image.open(dst).size)
