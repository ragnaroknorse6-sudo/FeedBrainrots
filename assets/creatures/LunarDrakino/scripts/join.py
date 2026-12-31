import sys, glob, os, subprocess
from PIL import Image, ImageDraw, ImageFont
src, dst, title = sys.argv[1:]
font = ImageFont.truetype("arialbd.ttf", 30)
files = sorted(glob.glob(os.path.join(src, "*.png")))
clips = []
for f in files:
    c = os.path.basename(f).split("__")[1][:-4]
    if not clips or clips[-1][0] != c: clips.append((c, []))
    clips[-1][1].append(f)
ff = subprocess.Popen(["ffmpeg","-y","-loglevel","error","-f","rawvideo","-pix_fmt","rgb24","-s","540x540","-r","30","-i","-","-pix_fmt","yuv420p","-crf","20",dst], stdin=subprocess.PIPE)
for name, fs in clips:
    loop = name in ("Idle", "Walk", "Run", "Egg_Idle")
    times = max(2, 90 // len(fs)) if loop else 2
    frames = []
    for f in fs:
        im = Image.open(f).convert("RGB"); ImageDraw.Draw(im).text((16, 12), f"{title}: {name}", font=font, fill=(255, 255, 255))
        frames.append(im.tobytes())
    for t in range(times):
        for x in frames: ff.stdin.write(x)
        if not loop:
            for _ in range(8): ff.stdin.write(frames[-1])
ff.stdin.close(); ff.wait(); print(dst)
