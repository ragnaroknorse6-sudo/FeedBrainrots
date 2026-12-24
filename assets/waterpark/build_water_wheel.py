"""WATERPARK_WATER_WHEEL_AFRAME_V01: PDF page 6. Water flows along local +X, so the bottom moves with it."""
import sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wp_lib import *

ID = "WATERPARK_WATER_WHEEL_AFRAME_V01"
Part.stud = lambda *a, **k: None      # no studs on the wheel; the calls stay so they can come back
R_OUT, R_IN, HALF_W, SPOKES = 16.0, 12.6, 5.0, 8
AXLE_Z = 12.5            # above the water: the lowest quarter-ish of the wheel is submerged
BED = -7.0               # river bed the stand sits on, relative to the water
REV_FRAMES = 360         # 12 s per turn at 30 fps

s = new_scene()
root = bpy.data.objects.new(ID, None)
root.empty_display_size = 4
bpy.data.collections["WATER_SYSTEM"].objects.link(root)
Y = Matrix.Rotation(math.radians(-90), 4, "X")      # local Z -> +Y
def face(side):                                    # local Z points outwards on that side
    return Matrix.Rotation(math.radians(-90 * side), 4, "X")
def spin(a):
    return Matrix.Rotation(a, 4, "Y")

# rotor: rims, teal bands, spokes, plates, hub drum
p = Part(3)
for side in (-1, 1):
    y = side * HALF_W
    at = Matrix.Translation((0, y, 0)) @ face(side)
    b = .18
    p.lathe([(R_IN, -.6 + b), (R_IN + b, -.6), (R_OUT - .3, -.6), (R_OUT - .3, .6), (R_IN + b, .6), (R_IN, .6 - b)], "WP_Wood", at, 40, True)
    p.lathe([(R_OUT - .42, -.85), (R_OUT + .1, -.85), (R_OUT + .3, -.65), (R_OUT + .3, .65), (R_OUT + .1, .85), (R_OUT - .42, .85)], "WP_Teal", at, 40, True)
    p.lathe([(0, -.9), (4.0, -.9), (4.3, -.6), (4.3, .9), (4.0, 1.25), (0, 1.25)], "WP_Teal", at, 32)
    for k in range(SPOKES):
        a = 2 * math.pi * k / SPOKES
        m = spin(a) @ Matrix.Translation((0, y, 0))
        p.box((1.7, 1.0, R_IN + .6 - 3.4), "WP_Wood", m @ Matrix.Translation((0, 0, (R_IN + .6 + 3.4) / 2)))
        for z in (5.2, 11.4):
            p.stud("WP_Steel", m @ Matrix.Translation((0, side * .5, z)) @ face(side), .34, .24, 8)
        # studded plate over the spoke joint
        zc = (R_IN + R_OUT) / 2 + .15
        p.box((3.7, .55, R_OUT - R_IN + .9), "WP_Teal", m @ Matrix.Translation((0, side * .95, zc)))
        for x in (-.95, .95):
            for z in (-1.0, 1.0):
                p.stud("WP_Teal", m @ Matrix.Translation((x, side * 1.22, zc + z)) @ face(side), .56, .46)
        for da in (-.13, .13):
            q = spin(a + math.pi / SPOKES + da)
            p.stud("WP_Gold", q @ Matrix.Translation((0, y + side * .6, (R_IN + R_OUT) / 2)) @ face(side), .42, .3)
p.cyl(2.3, 2 * HALF_W, "WP_WoodDark", Y, 20)
rotor = p.object(ID + "_ROTOR", "WATER_SYSTEM", root, (0, 0, AXLE_Z))

# axle, turns with the rotor
p = Part(4)
p.cyl(1.05, 2 * HALF_W + 9.0, "WP_Steel", Y, 12, .22)
axle = p.object(ID + "_AXLE", "WATER_SYSTEM", rotor)

# one paddle mesh, eight linked copies
p = Part(5)
L = 2 * HALF_W - 1.2
for i, z in enumerate((9.35, 11.65, 13.95)):
    p.box((.75, L, 2.2), "WP_Wood", Matrix.Translation((0, 0, z)), .14)
for yy in (-2.6, 2.6):
    p.box((.5, 1.0, 6.4), "WP_WoodDark", Matrix.Translation((-.6, yy, 11.65)), .12)
    for z in (9.35, 11.65, 13.95):
        p.stud("WP_Gold", Matrix.Translation((-.85, yy, z)) @ Matrix.Rotation(math.radians(-90), 4, "Y"), .3, .2, 8)
first = p.object(ID + "_PADDLE_01", "WATER_SYSTEM", rotor)
paddles = [first]
for k in range(1, SPOKES):
    o = bpy.data.objects.new(f"{ID}_PADDLE_{k + 1:02d}", first.data)
    o.rotation_euler = (0, 2 * math.pi * k / SPOKES, 0)
    o.parent = rotor
    bpy.data.collections["WATER_SYSTEM"].objects.link(o)
    paddles.append(o)

# stand: gold bearings, legs, feet, ties under the wheel
p = Part(6)
foot = BED - AXLE_Z
for side in (-1, 1):
    y = side * (HALF_W + 3.4)
    at = Matrix.Translation((0, y, 0)) @ face(side)
    p.lathe([(1.15, -1.5), (2.7, -1.5), (3.0, -1.2), (3.0, 1.2), (2.7, 1.5), (1.15, 1.5)], "WP_Gold", at, 24, True)
    for k in range(8):
        a = 2 * math.pi * (k + .5) / 8
        p.stud("WP_Gold", at @ Matrix.Translation((2.05 * math.cos(a), 2.05 * math.sin(a), 1.5)), .3, .22, 8)
    p.stud("WP_Steel", Matrix.Translation((0, y, 2.95)), .55, .5, 8)
    for sx in (-1, 1):
        p.beam((sx * 1.5, y, -2.3), (sx * 7.6, y, foot + 1.3), 2.3, 2.0, "WP_Wood")
        p.box((4.6, 4.0, 1.5), "WP_Wood", Matrix.Translation((sx * 7.9, y, foot + .75)), .2)
        for x in (-1.75, 1.75):
            for yy in (-1.4, 1.4):
                p.stud("WP_Wood", Matrix.Translation((sx * 7.9 + x, y + yy, foot + 1.5)))
for sx in (-1, 1):
    p.box((2.2, 2 * (HALF_W + 3.4) - 3.6, 1.1), "WP_Wood", Matrix.Translation((sx * 7.9, 0, foot + .55)))
stand = p.object(ID + "_STAND", "WATER_SYSTEM", root, (0, 0, AXLE_Z))

# simple collider: wheel drum and four legs
p = Part(7)
def raw(o):
    o.display_type = "WIRE"; o.hide_render = True; o.data.materials.clear(); return o
p.lathe([(0, -HALF_W - 1), (R_OUT, -HALF_W - 1), (R_OUT, HALF_W + 1), (0, HALF_W + 1)], "WP_Steel", Y, 12)
raw(p.object(ID + "_ROTOR_COL", "COLLISION_MESHES", rotor))
p = Part(8)
for side in (-1, 1):
    for sx in (-1, 1):
        p.beam((sx * 1.2, side * (HALF_W + 3.4), 1.5), (sx * 7.9, side * (HALF_W + 3.4), foot), 2.6, 3.0, "WP_Steel", bevel=0)
raw(p.object(ID + "_STAND_COL", "COLLISION_MESHES", root, (0, 0, AXLE_Z)))

# continuous spin
rotor.rotation_euler = (0, 0, 0); rotor.keyframe_insert("rotation_euler", index=1, frame=1)
rotor.rotation_euler = (0, -2 * math.pi, 0); rotor.keyframe_insert("rotation_euler", index=1, frame=REV_FRAMES + 1)
rotor.animation_data.action.name = ID + "_SPIN"
ad = rotor.animation_data
for fc in ad.action.layers[0].strips[0].channelbag(ad.action_slot).fcurves:
    for k in fc.keyframe_points:
        k.interpolation = "LINEAR"
s.frame_start, s.frame_end = 1, REV_FRAMES
s.frame_set(1)
import json
s["labels"] = json.dumps({
    "Teal rim band": (-6.2, -5.9, AXLE_Z + 14.9), "Studded joint plate": (0, -6.5, AXLE_Z + 14.4), "Spoke": (8.3, -5.6, AXLE_Z),
    "Gold bearing": (1.2, -9.9, AXLE_Z + 1.7), "Paddle (1 of 8)": (8.2, 0, AXLE_Z + 8.2), "A-frame leg": (4.6, -9.4, AXLE_Z - 11),
    "Studded foot": (-7.9, -10, BED + 1.5), "Axle": (0, -9.5, AXLE_Z)})
s["closeups"] = json.dumps({
    "Studs": ((0, -6.3, AXLE_Z + 14.4), (-.5, -1, .45), 7), "Joint: spoke, plate and rim": ((9.9, -5.6, AXLE_Z + 9.9), (-.3, -1, .3), 9),
    "Mechanical: bearing, axle and hub": ((0, -7.5, AXLE_Z), (-.9, -1, .4), 12), "Materials: wood, teal and gold": ((-6, -6, AXLE_Z + 12.8), (-.2, -1, .2), 8),
    "Moving part: paddle": ((11, 0, AXLE_Z + 1), (.5, -.7, 1), 15), "Stand foot": ((-7.9, -8.4, BED + 1.6), (-.6, -1, .7), 9)})
s["detached"] = json.dumps([rotor.name, axle.name, first.name, stand.name])
for o in (rotor, axle, first, stand):
    print("TRIS", o.name, tris(o))
print("TRIS total", tris(rotor) + tris(axle) + 8 * tris(first) + tris(stand))
out = os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", ID + ".blend")
bpy.ops.file.make_paths_absolute()
bpy.ops.wm.save_as_mainfile(filepath=out)
