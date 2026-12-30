"""Frames -> labelled 60 fps MP4, loops repeated: python movie.py <frames dir> <out.mp4> <title>"""
import glob
import os
import subprocess
import sys

from PIL import Image, ImageDraw, ImageFont

src, out, title = sys.argv[1:4]
TIMES = {"Idle": 2, "Walk": 4, "Run": 5, "Happy": 2, "Eat": 1, "Egg_Idle": 2, "Egg_Wobble": 2}
clips = {}
for p in sorted(glob.glob(os.path.join(src, "*.png"))):
    # frame names are "00012__Clip.png" or "00012__Clip__07.png"
    clips.setdefault(os.path.basename(p)[:-4].split("__")[1], []).append(p)
size = Image.open(p).size
font = ImageFont.truetype("arialbd.ttf", 22)
ff = subprocess.Popen(["ffmpeg", "-y", "-loglevel", "error", "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", "%dx%d" % size, "-r", "60", "-i", "pipe:0", "-c:v", "libx264", "-crf", "18", "-pix_fmt", "yuv420p", out],
                      stdin=subprocess.PIPE, creationflags=0x08000000)
for clip, ps in clips.items():
    frames = []
    for p in ps:
        im = Image.open(p).convert("RGB")
        ImageDraw.Draw(im).text((14, 12), f"{title}: {clip.replace('_', ' ')}", font=font, fill="white")
        frames.append(im.tobytes())
    for _ in range(TIMES.get(clip, 2)):
        for b in frames:
            ff.stdin.write(b)
        for _ in range(0 if clip in ("Idle", "Walk", "Run", "Happy", "Egg_Idle") else 24):
            ff.stdin.write(frames[-1])
ff.stdin.close()
sys.exit(ff.wait())
