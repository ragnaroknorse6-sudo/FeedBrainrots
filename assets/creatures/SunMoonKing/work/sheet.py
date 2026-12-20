"""Render every panel of the reference sheet. Run inside Blender (rebuilds the model first)."""
import bpy, math
from mathutils import Vector

W = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/SunMoonKing/work"
P = W + "/panels"


def load(name):
    ns = {}
    exec(compile(open(f"{W}/{name}", encoding="utf-8").read(), name, "exec"), ns)
    return ns


for n in ("COL_SunMoonKing_Display",):
    c = bpy.data.collections.get(n)
    if c:
        for o in list(c.objects):
            bpy.data.objects.remove(o, do_unlink=True)
        bpy.data.collections.remove(c)

B = load("build.py")
S = load("studio.py")
shot = S["shot"]

# ------------------------------------------------- loose ornaments and material balls
display = bpy.data.collections.new("COL_SunMoonKing_Display")
S["sc"].collection.children.link(display)
B["group"] = lambda name: display
M, prism, tube, crescent = B["M"], B["prism"], B["tube"], B["crescent"]
flat, star_outline, circle_outline = B["flat_mapper"], B["star_outline"], B["circle_outline"]


def at(x, z=0.0):
    return flat((40 + x, 0, z), (1, 0, 0), (0, 0, 1), (0, -1, 0))


# sun emblem
mp = at(0)
prism("OrnSunDisc", circle_outline(0.20, 32), mp, 0.06, M["gold_orn"], "d", bevel=0.015)
tube("OrnSunRing", [mp(0.265 * math.cos(math.tau * i / 48), 0.265 * math.sin(math.tau * i / 48), 0.03) for i in range(48)],
     0.022, M["gold"], "d", closed=True)
for i in range(10):
    a = math.tau * i / 10 + math.pi / 2
    ca, sa = math.cos(a), math.sin(a)
    tri = [(0.31, -0.065), (0.52, 0.0), (0.31, 0.065)]
    prism(f"OrnSunRay{i}", [(x * ca - y * sa, x * sa + y * ca) for x, y in tri], mp, 0.055, M["gold_orn"], "d", bevel=0.012)
# moon emblem
crescent("OrnCrescent", B["crescent_outline"](0.46, 0.52, 0.82, math.pi + 0.5), at(1.3), 0.08, M["ivory_orn"], "d", bevel=0.025)
# stars
prism("OrnStar4", star_outline(4, 0.46, 0.15), at(2.55), 0.07, M["ivory_orn"], "d", bevel=0.015)
B["puffy_star"]("OrnStar5", (43.75, 0, 0), 5, 0.46, 0.22, 0.17, M["gold_orn"], "d")
# hem scrollwork sample
mp = at(5.45)
tube("OrnScroll", [mp(-0.75 + 1.5 * j / 90, 0.12 * math.sin(j / 90 * 3 * math.tau), 0.02) for j in range(91)],
     0.035, M["gold"], "d")
for k in range(3):
    for phase, up in ((0.25, -1), (0.75, 1)):
        x0 = -0.75 + (k + phase) / 3 * 1.5
        curl = []
        for i in range(24):
            a = i / 23 * math.tau * 1.15
            r = 0.12 * (1 - 0.7 * i / 23)
            curl.append(mp(x0 + r * math.sin(a), up * 0.09 + up * r * math.cos(a), 0.02))
        tube(f"OrnCurl{k}{up}", curl, 0.025, M["gold"], "d")
for z, r in ((0.34, 0.06), (-0.34, 0.04)):
    tube(f"OrnBorder{int(z * 100)}", [mp(-0.78, z, 0), mp(0.78, z, 0)], r, M["gold"], "d", sides=12)
# clasp
mp = at(6.95)
prism("OrnClasp", star_outline(8, 0.45, 0.30), mp, 0.14, M["gold"], "d", bevel=0.03)
B["ellipsoid"]("OrnClaspGem", mp(0, 0, 0.16), (0.2, 0.11, 0.2), M["gold_orn"], "d", 32, 18)

# material balls
BALLS = (("gold", 0), ("sun_fabric", 1), ("moon_fabric", 2), ("moon_skin", 3), ("ivory_orn", 4), ("sun_core", 5))
for key, i in BALLS:
    B["ellipsoid"]("Ball" + key, (60 + i * 1.3, 0, 0), (0.55, 0.55, 0.55), M[key], "d", 64, 40)
for o in display.objects:
    o.hide_render = True
bpy.context.view_layer.update()


def display_shot(path, x, scale, res, pattern):
    for o in display.objects:
        o.hide_render = not o.name.startswith("SMK_" + pattern)
    shot(path, "front", (x, 0, 0), scale, res, only=[])
    for o in display.objects:
        o.hide_render = True


# ------------------------------------------------- orthographic turnaround
for view in ("front", "left", "back", "right"):
    shot(f"{P}/view_{view}.png", view, (0, 0, 3.1), 6.45, (640, 900))
shot(f"{P}/view_top.png", "top", (0, -0.1, 3.0), 6.45, (640, 900))

# ------------------------------------------------- head and crown
head = ["Head", "FaceMask*", "FaceDivider", "Ear*", "Eye*", "Iris", "Pupil", "Glint*", "UpperLid", "ClosedEye",
        "Lash*", "Brow*", "Nose", "Cheek*", "Mouth*", "Tongue", "Teeth"]
crown = ["Crown*", "Spike*", "Cap*", "FloatStar*"]
shot(f"{P}/face.png", "front", (0, 0, 4.02), 2.22, (640, 640), only=head)
shot(f"{P}/head.png", "hero", (0, 0, 4.7), 3.35, (640, 640), only=head + crown)
shot(f"{P}/crown.png", "crown", (0.05, 0, 5.4), 2.55, (640, 640), only=crown)
shot(f"{P}/crown_back.png", "backq", (0, 0, 5.4), 2.55, (640, 640), only=crown)
shot(f"{P}/crown_under.png", "crown_under", (0, 0, 5.3), 2.55, (640, 640), only=crown, hide=["CrownCap", "Cap*"])

# ------------------------------------------------- robe and body
no_arms = ["Sleeve*", "Cuff*", "Hand*", "SunCore", "SunRimRing", "SunRay*", "SunLight", "MoonCrescent"]
no_top = head + crown + no_arms
shot(f"{P}/robe_sun.png", "sunrobe", (-0.7, -0.5, 1.25), 1.95, (640, 700), hide=no_top)
shot(f"{P}/robe_moon.png", "moonrobe", (0.7, -0.5, 1.25), 1.95, (640, 700), hide=no_top)
shot(f"{P}/robe_back.png", "back", (0, 0, 1.75), 3.35, (640, 700), hide=no_top)
shot(f"{P}/cape.png", "high_front", (0, 0, 2.92), 2.45, (640, 700), hide=no_top)
shot(f"{P}/body.png", "hero", (0, 0, 2.6), 5.7, (640, 700), include_hidden=True,
     only=head + ["Hidden*", "Hand*", "Foot*", "Sole*", "ToeStitch*"])

# ------------------------------------------------- hands and feet
shot(f"{P}/hand_sun.png", "sunhand", (-1.62, -0.6, 3.08), 1.95, (640, 640),
     only=["HandSun", "SleeveSun", "Cuff*Sun", "CuffDotSun*", "SunCore", "SunRimRing", "SunRay*", "SunLight"])
shot(f"{P}/hand_moon.png", "moonhand", (1.62, -0.6, 2.95), 1.8, (640, 640),
     only=["HandMoon", "SleeveMoon", "Cuff*Moon", "CuffDotMoon*", "MoonCrescent"])
shot(f"{P}/cuff.png", "front", (-1.42, -0.5, 2.58), 1.15, (640, 640),
     only=["SleeveSun", "Cuff*Sun", "CuffDotSun*", "HandSun"])
feet = ["Foot*", "Sole*", "ToeStitch*"]
shot(f"{P}/feet.png", "feet", (0, -0.93, 0.22), 1.85, (640, 640), only=feet)
shot(f"{P}/feet_side.png", "left", (-0.47, -0.93, 0.22), 1.25, (640, 640), only=["FootSun", "SoleSun", "ToeStitchSun"])

# ------------------------------------------------- ornaments, materials, hero
display_shot(f"{P}/ornaments.png", 43.55, 8.4, (1960, 340), "Orn")
display_shot(f"{P}/materials.png", 63.25, 7.8, (1200, 260), "Ball")
shot(f"{P}/hero.png", "hero", (0, 0, 3.1), 6.45, (1200, 1350))

# leave the sheet scene showing the hero framing
result = {"ok": True, "panels": P}
