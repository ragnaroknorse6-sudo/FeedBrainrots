"""Rebuilds the whole duel arena (walk and slide checks: verify.py):
blender -b --python build_arena.py -- [--export] [--render main,top,back,podium,slide,far]
"""
import os, sys, json, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.dont_write_bytecode = True
import bpy
from dlib import *
import random
import mods, scene, logo
from mods import ROW_D

ARGS = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
BLEND = os.path.join(OUT, "02_Blender", "DuelArena.blend")
for d in ("02_Blender", "03_FBX", "04_Textures", "05_Renders"):
    os.makedirs(os.path.join(OUT, d), exist_ok=True)


def far_version():
    """Outline of the whole arena in one mesh: same origin and size, under 8,000 triangles."""
    p = Part(1)
    rng = random.Random(4)
    for x, y, rx, ry, z in scene.lobe_list():
        n = 11
        pts = [(x + rx * math.cos(math.tau * i / n), y + ry * math.sin(math.tau * i / n)) for i in range(n)]
        side = [(x + (rx + rng.uniform(-1, 2.5)) * math.cos(math.tau * (i + .5) / n), y + (ry + rng.uniform(-1, 2.5)) * math.sin(math.tau * (i + .5) / n)) for i in range(n)]
        prism(p, side, -22, z - 8, "Far_Rock")
        prism(p, pts, z - 9, z - 1.2, "Far_Rock")
        prism(p, pts, z - 1.2, z, "Far_Grass")
    sector(p, 58, 84, 0, 360, -3, "Far_Water", 32, 0, 2)
    for a0, a1, m, rm in ((90, 270, "FloorBlue", "DeepBlue"), (-90, 90, "FloorRed", "DeepRed")):
        sector(p, 0, 55, a0, a1, 0, m, 16)
        sector(p, 55, 60, a0, a1, .9, rm, 16)
    prism(p, circle(60, 24), -8, -.1, "Stone")
    # mountain, screen, side wings, arch
    for x, y, r, top in ((2, 134, 32, 84), (-24, 130, 22, 66), (24, 132, 22, 72), (-44, 124, 17, 48), (45, 124, 17, 52), (-6, 150, 15, 40)):
        p.lathe([(r, -10), (r * .72, top * .45), (r * .42, top * .75), (0, top)], "Far_Rock", T((x, y, 0)), 7)
    a, b = ony(567, 140, 93), ony(777, 227, 93)
    p.box((b.x - a.x, 2.4, a.z - b.z), "Navy", T((0, 93, (a.z + b.z) / 2)), 0)
    for s in (-1, 1):
        p.box((12, 2, 24), "Navy", T((s * (b.x + 8), 91, (a.z + b.z) / 2)) @ R(math.radians(-24 * s), 4, "Z"), 0)
    foot, top = ony(490, 212, 99), ony(672, 82, 99)
    for s, col in ((-1, "Yellow"), (1, "Red")):
        pts = [V((-s * -foot.x * math.cos(math.pi / 2 * i / 7) * 1, 99, foot.z + (top.z - foot.z) * math.sin(math.pi / 2 * i / 7))) for i in range(8)]
        pts = [V((s * abs(q.x), q.y, q.z)) for q in pts]
        mods.arc_tube(p, pts, [2.6] * len(pts), col, 5)
    for x in (-9, 9):
        sheet(p, [[(x - 6, 87, 26), (x + 6, 87, 26)], [(x - 6.5, 83, -3), (x + 6.5, 83, -3)]], "Fall")
    # slides
    for name, path in scene.SLIDE_PATHS.items():
        tubular = "TUBE" in name
        red = name.endswith("RED")
        col = ("SlideRed" if tubular else "SlidePink") if red else "SlideBlue"
        pts = path[::4] + [path[-1]]
        r = scene.TUBE_R + .7 if tubular else scene.OPEN_R
        mods.arc_tube(p, [q + V((0, 0, r)) for q in pts], [r] * len(pts), col, 7 if tubular else 5)
    # towers
    for s, col in ((-1, "Blue"), (1, "Red")):
        cx, cy, z = s * 122.0, 63.0, 10.0
        for dx in (-6, 6):
            for dy in (-6, 6):
                p.box((1.6, 1.6, 36), "Wood", T((cx + dx, cy + dy, z + 18)), 0)
        for dz in (14, 33):
            p.box((14, 14, 1.4), "Wood", T((cx, cy, z + dz)), 0)
        p.lathe([(12, z + 42), (0, z + 52)], "Roof", T((cx, cy, 0)), 4)
    # bleachers, podiums, lights, trees, underside
    for q in [q for q in PLACEMENTS if q["module"].startswith("BLEACHER")]:
        x, y, z = q["position"]
        a = math.radians(q["rotation"][2])
        out = V((-math.sin(a), math.cos(a), 0))
        rows, rise = (6, 2.75) if q["module"].endswith("HIGH") else (3, 2.4)
        for i in (0, rows // 2):
            h = rise * (i + rows // 2)
            c = V((x, y, z)) + out * (ROW_D * (i + rows / 4))
            p.box((22 * q["scale"][0], ROW_D * rows / 2, h + 4), "Stone", T((c.x, c.y, z + h / 2 - 2)) @ R(a, 4, "Z"), 0)
    for s, col in ((-1, "Blue"), (1, "Red")):
        p.lathe([(13, -5), (13, 3), (0, 3)], col, T((s * 64, -68.5, 0)), 14)
    for q in [q for q in PLACEMENTS if q["module"] == "LIGHT_MAST"]:
        x, y, z = q["position"]
        k = q["scale"][2]
        p.lathe([(1.8, 0), (1.0, 30 * k)], "Metal", T((x, y, z)), 4)
        p.box((16, 2, 10), "Light", T((x, y, z + 30 * k + 5)), 0)
    for q in [q for q in PLACEMENTS if q["module"] in ("TREE", "PINE")]:
        x, y, z = q["position"]
        k = q["scale"][2]
        if q["module"] == "PINE":
            p.lathe([(5 * k, 2.5 * k), (0, 14 * k)], "Pine", T((x, y, z)), 5)
        else:
            ico(p, (x, y, z + 8.5 * k), 5 * k, "Leaf", 0, .9)
    n = 18
    rows = []
    for k, z in ((1.0, -22), (.75, -55), (.42, -84), (.04, -120)):
        rows.append([(155 * k * math.cos(math.tau * i / n), 22 + 122 * k * math.sin(math.tau * i / n), z) for i in range(n)])
    t = bmesh.new()
    L = [[t.verts.new(v) for v in row] for row in rows]
    t.faces.new(L[0])
    for a_, b_ in zip(L, L[1:]):
        for i in range(n):
            t.faces.new((a_[i], b_[i], b_[(i + 1) % n], a_[(i + 1) % n]))
    t.faces.new(L[-1][::-1])
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    p._add(t, "Far_Rock", Matrix(), 0)
    module("DUEL_ARENA_FAR", p, flat=True)
    place("DUEL_ARENA_FAR", (0, 0, 0), name="DUEL_ARENA_FAR", group="FAR")
    bpy.data.collections["FAR"].hide_render = True
    bpy.data.collections["FAR"].hide_viewport = True


def stage_setup():
    s = bpy.context.scene
    s.render.engine = "BLENDER_EEVEE"
    s.view_settings.view_transform = "Standard"
    s.render.resolution_x, s.render.resolution_y = IMG_W, IMG_H
    w = bpy.data.worlds.new("sky")
    s.world = w
    w.use_nodes = True
    bg = w.node_tree.nodes["Background"]
    bg.inputs["Color"].default_value = (*lin("#BFE4F5"), 1)
    bg.inputs["Strength"].default_value = .72
    sun = bpy.data.lights.new("sun", "SUN")
    sun.energy, sun.angle, sun.color = 2.7, math.radians(6), (1, .95, .86)
    o = bpy.data.objects.new("sun", sun)
    o.rotation_euler = (math.radians(38), math.radians(-28), 0)
    coll("RENDER_ONLY").objects.link(o)
    p = Part(1)
    p.box((5000, 5000, .2), "Sea", T((0, 0, scene.SEA_Z - .1)), 0)
    sea = p.object("SEA_render_only", "RENDER_ONLY")
    sm = material("Sea").copy()                    # render only: ripples
    sea.data.materials[0] = sm
    nt = sm.node_tree
    tc, mp, no, bu = (nt.nodes.new(t) for t in ("ShaderNodeTexCoord", "ShaderNodeMapping", "ShaderNodeTexNoise", "ShaderNodeBump"))
    nt.links.new(tc.outputs["Object"], mp.inputs[0])
    mp.inputs["Scale"].default_value = (.05, .11, .08)
    nt.links.new(mp.outputs[0], no.inputs["Vector"])
    nt.links.new(no.outputs["Fac"], bu.inputs["Height"])
    bu.inputs["Strength"].default_value, bu.inputs["Distance"].default_value = .3, 5
    nt.links.new(bu.outputs[0], nt.nodes["Principled BSDF"].inputs["Normal"])
    cam = bpy.data.cameras.new("cam")
    c = bpy.data.objects.new("CAM_REFERENCE", cam)
    coll("RENDER_ONLY").objects.link(c)
    cam.sensor_width = 36
    cam.lens = CAM_F * 36 / IMG_W
    cam.shift_y = (CAM_CY - IMG_H / 2) / IMG_W
    cam.clip_end = 6000
    c.location = CAM_POS
    c.rotation_euler = (math.radians(90) - CAM_PITCH, 0, 0)
    s.camera = c


def look(pos, target, lens):
    c = bpy.context.scene.camera
    c.data.lens, c.data.shift_y = lens, 0
    c.location = V(pos)
    c.rotation_euler = (V(target) - V(pos)).to_track_quat("-Z", "Y").to_euler()


VIEWS = {"front": ((0, -720, 105), (0, 30, 16), 72), "back": ((0, 760, 130), (0, 25, 14), 72),
         "left": ((-760, 25, 130), (0, 25, 14), 72), "right": ((760, 25, 130), (0, 25, 14), 72),
         "top": ((0, 24.9, 800), (0, 25, 0), 63), "podium": ((-22, -112, 26), (-64, -69, 4), 45),
         "slide": ((-22, -38, 46), (-100, 40, 12), 46), "below": ((-260, -420, -95), (0, 25, -28), 48),
         "far": ((420, -780, 190), (0, 10, 5), 70)}
SEEN = ("ARENA", "ISLAND", "WATER", "FLOATS", "STANDS", "FLAGS", "DRESS")


def render(names):
    s = bpy.context.scene
    col = bpy.data.collections
    main = (s.camera.location.copy(), s.camera.rotation_euler.copy(), s.camera.data.lens, s.camera.data.shift_y)
    for n in names:
        far = n == "far"
        col["FAR"].hide_render = not far
        for c in SEEN:
            col[c].hide_render = far
        # main: sea, no underside (as on the sheet). below: underside, no sea, no water edge.
        col["UNDERSIDE"].hide_render = n != "below"
        col["WATER_EDGE"].hide_render = n in ("below", "far")
        bpy.data.objects["SEA_render_only"].hide_render = n == "below"
        if n == "main":
            s.camera.location, s.camera.rotation_euler, s.camera.data.lens, s.camera.data.shift_y = main
        else:
            look(*VIEWS[n])
        s.render.filepath = os.path.join(OUT, "05_Renders", f"{n}.png")
        bpy.ops.render.render(write_still=True)
    col["FAR"].hide_render = True
    col["UNDERSIDE"].hide_render = True
    col["WATER_EDGE"].hide_render = False
    bpy.data.objects["SEA_render_only"].hide_render = False
    for c in SEEN:
        col[c].hide_render = False
    s.camera.location, s.camera.rotation_euler, s.camera.data.lens, s.camera.data.shift_y = main


logo.draw()
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.context.scene.unit_settings.system = "NONE"
for n in ("ARENA", "ISLAND", "WATER", "FLOATS", "STANDS", "FLAGS", "DRESS", "COLLISION", "MARKERS", "UNDERSIDE", "WATER_EDGE", "RENDER_ONLY", "FAR", "COLLISION_MESHES"):
    coll(n)
mods.build_all()
scene.build()
far_version()
bpy.data.collections["UNDERSIDE"].hide_render = True
bpy.data.collections["COLLISION"].hide_render = True
for o in bpy.data.collections["COLLISION"].objects:
    o.display_type = "WIRE"
stage_setup()


def mesh_tris(me):
    me.calc_loop_triangles()
    return len(me.loop_triangles)


vis = [p for p in PLACEMENTS if not p["collision"] and p["module"] != "DUEL_ARENA_FAR"]
total = sum(mesh_tris(MODULES[p["module"]]) for p in vis)
used = sorted({p["module"] for p in PLACEMENTS})
mods_info = {}
for n in used:
    me = MODULES[n]
    cos = [v.co for v in me.vertices]
    mods_info[n] = dict(triangles=mesh_tris(me), size=[round(max(c[i] for c in cos) - min(c[i] for c in cos), 3) for i in range(3)],
                        materials=[m.name for m in me.materials], copies=sum(1 for p in PLACEMENTS if p["module"] == n),
                        collision=n.endswith("_COL"))
palette = {k: {"hex": v[0], "alpha": v[2], "emission": v[3]} for k, v in PAL.items()}
json.dump(dict(units="1 unit = 1 stud; Blender axes (X right, Y back, Z up); rotation = XYZ Euler degrees; TEAM material slot takes the placement team colour; cannon and podium markers face along their local +Y",
               triangles_assembled=total, modules=mods_info, placements=PLACEMENTS, markers=MARKERS, palette=palette),
          open(os.path.join(HERE, "manifest.json"), "w"), indent=1)
drawn = [n for n in used if not n.endswith("_COL") and n != "DUEL_ARENA_FAR"]
big = max(used, key=lambda n: mods_info[n]["triangles"])
print("SUMMARY tris", total, "modules", len(drawn), "collision", len([n for n in used if n.endswith("_COL")]),
      "largest", big, mods_info[big]["triangles"], "far", mods_info["DUEL_ARENA_FAR"]["triangles"], "placements", len(vis))
bpy.ops.wm.save_as_mainfile(filepath=BLEND)

if "--render" in ARGS:
    render(ARGS[ARGS.index("--render") + 1].split(","))
if "--export" in ARGS:
    import export
    export.run(used)
