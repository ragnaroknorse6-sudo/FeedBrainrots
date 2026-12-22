"""Renders the baked model. Usage: blender -b FOOD_ITEM_TACO_V02.blend -P render_taco.py -- view [view...]
   or `-- sheet` to tile the eight views into renders/turnaround_sheet.png (run after the views)."""
import bpy, sys, os, math
import numpy as np
from mathutils import Vector as V
OUT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
args = sys.argv[sys.argv.index("--") + 1:]
BG = np.array([233, 232, 247], np.float32) / 255
sc = bpy.context.scene
RD = os.path.join(OUT, "renders")

def load(p):
    im = bpy.data.images.load(p); w, h = im.size
    a = np.array(im.pixels[:], np.float32).reshape(h, w, 4).copy(); bpy.data.images.remove(im); return a
def save(a, p):
    h, w = a.shape[:2]
    im = bpy.data.images.new("o", w, h, alpha=True); im.pixels = a.ravel(); im.filepath_raw = p; im.file_format = 'PNG'; im.save()
    bpy.data.images.remove(im)

def setup():
    sc.render.engine = 'CYCLES'; sc.cycles.samples = 24; sc.cycles.use_denoising = True
    sc.render.film_transparent = True; sc.view_settings.view_transform = 'Standard'
    sc.render.image_settings.file_format = 'PNG'; sc.render.image_settings.color_mode = 'RGBA'
    w = bpy.data.worlds.new("w"); sc.world = w; w.use_nodes = True
    bg = w.node_tree.nodes["Background"]; bg.inputs["Color"].default_value = (0.92, 0.91, 1.0, 1); bg.inputs["Strength"].default_value = 0.68
    def sun(d, e):
        l = bpy.data.lights.new("s", 'SUN'); l.energy = e; l.angle = 0.5
        o = bpy.data.objects.new("s", l); sc.collection.objects.link(o)
        o.rotation_euler = (-V(d)).to_track_quat('-Z', 'Y').to_euler(); return o
    # backface culling in Cycles too, so any hole or flipped face shows
    for m in bpy.data.materials:
        if m.name != "MAT_TACO_ATLAS": continue
        nt = m.node_tree; b = nt.nodes["Principled BSDF"]; o = nt.nodes["Material Output"]
        b.inputs["Specular IOR Level"].default_value = 0.25
        g = nt.nodes.new("ShaderNodeNewGeometry"); tr = nt.nodes.new("ShaderNodeBsdfTransparent"); mx = nt.nodes.new("ShaderNodeMixShader")
        nt.links.new(g.outputs["Backfacing"], mx.inputs[0]); nt.links.new(b.outputs[0], mx.inputs[1])
        nt.links.new(tr.outputs[0], mx.inputs[2]); nt.links.new(mx.outputs[0], o.inputs["Surface"])
    cam = bpy.data.cameras.new("c"); cam.type = 'ORTHO'
    co = bpy.data.objects.new("c", cam); sc.collection.objects.link(co); sc.camera = co
    return co, cam, sun

VIEWS = {  # camera direction (from target), ortho scale, resolution, target
 "front": ((0,-1,0.02), 1.72), "back": ((0,1,0.02), 1.72), "left": ((-1,0,0.02), 1.35), "right": ((1,0,0.02), 1.35),
 "top": ((0,-0.001,1), 1.72), "bottom": ((0,-0.001,-1), 1.72),
 "front_three_quarter": ((-.74,-.62,.46), 1.68), "back_three_quarter": ((.74,.62,.46), 1.68),
 "closeup_shell": ((-.25,-1,.18), .62, (.30,-.3,.38)), "closeup_lettuce": ((-.45,-.7,.65), .5, (-.45,-.15,.62)),
 "closeup_meat": ((-1,-.3,.28), .6, (-.65,0,.3)), "closeup_sauce": ((-.25,-.55,.8), .68, (0,0,.85)),
 "exploded": ((-.62,-.72,.42), 3.0, (0,0,.95)), "final": ((-.68,-.68,.42), 1.7),
}

if args == ["sheet"]:
    ims = [load(os.path.join(RD, n + ".png")) for n in list(VIEWS)[:8]]
    for o in list(sc.collection.all_objects): bpy.data.objects.remove(o)
    s2 = bpy.data.scenes.new("sheet"); bpy.context.window.scene = s2
    s2.render.engine = 'CYCLES'; s2.cycles.samples = 4; s2.view_settings.view_transform = 'Standard'
    CW, CH = 4.0, 4.0
    def emit(name, color=None, image=None):
        m = bpy.data.materials.new(name); m.use_nodes = True; nt = m.node_tree
        e = nt.nodes.new("ShaderNodeEmission")
        if image:
            t = nt.nodes.new("ShaderNodeTexImage"); t.image = image; nt.links.new(t.outputs[0], e.inputs[0])
        else:
            e.inputs[0].default_value = tuple(((c/255) ** 2.2) for c in color) + (1,)
        nt.links.new(e.outputs[0], nt.nodes["Material Output"].inputs[0]); return m
    def plane(cx, cy, w, h, m, z=0, radius=0):
        pts = []
        if radius:
            for ox, oy, a0 in [(w/2-radius, h/2-radius, 0), (-w/2+radius, h/2-radius, 90), (-w/2+radius, -h/2+radius, 180), (w/2-radius, -h/2+radius, 270)]:
                pts += [(cx+ox+radius*math.cos(math.radians(a0+i*15)), cy+oy+radius*math.sin(math.radians(a0+i*15)), z) for i in range(7)]
        else:
            pts = [(cx-w/2, cy-h/2, z), (cx+w/2, cy-h/2, z), (cx+w/2, cy+h/2, z), (cx-w/2, cy+h/2, z)]
        me = bpy.data.meshes.new("p"); me.from_pydata(pts, [], [list(range(len(pts)))])
        uv = me.uv_layers.new()
        for li, p in enumerate(pts): uv.data[li].uv = ((p[0]-cx)/w+.5, (p[1]-cy)/h+.5)
        me.materials.append(m); o = bpy.data.objects.new("p", me); s2.collection.objects.link(o)
    def text(t, x, y, size, m):
        cu = bpy.data.curves.new("t", 'FONT'); cu.body = t; cu.size = size; cu.align_x = 'CENTER'; cu.align_y = 'CENTER'
        cu.offset = size * 0.012
        o = bpy.data.objects.new("t", cu); o.location = (x, y, .1); cu.materials.append(m); s2.collection.objects.link(o)
    bgm = emit("bg", (233,232,247)); pm = emit("pill", (90,48,200)); wm = emit("white", (255,255,255)); dk = emit("dk", (60,30,150))
    plane(8, 4.4, 16.4, 9.8, bgm, -.1)
    labels = ["Front View","Back View","Left Side View","Right Side View","Top View","Bottom View","Front Three-Quarter","Back Three-Quarter"]
    for i, a in enumerate(ims):
        im = bpy.data.images.new("v%d" % i, a.shape[1], a.shape[0], alpha=True); im.pixels = a.ravel(); im.pack()
        x = (i % 4) * CW + 2; y = 6.45 if i < 4 else 2.0
        plane(x, y, 3.9, 3.9, emit("i%d" % i, image=im))
        plane(x, y - 1.75, 2.9, .48, pm, .05, .12); text(labels[i], x, y - 1.75, .27, wm)
    text("FOOD_ITEM_TACO_V02  -  TURNAROUND", 8, 8.85, .46, dk)
    c = bpy.data.cameras.new("s"); c.type = 'ORTHO'; c.ortho_scale = 16
    co = bpy.data.objects.new("s", c); co.location = (8, 4.6, 10); s2.collection.objects.link(co); s2.camera = co
    s2.render.resolution_x = 2000; s2.render.resolution_y = 1175
    s2.render.filepath = os.path.join(RD, "turnaround_sheet.png"); bpy.ops.render.render(write_still=True)
    sys.exit(0)

co, cam, sun = setup()
key = sun((-.4,-.8,1), 1.5); fill = sun((.8,.5,.5), .55)
objs = {o.name: o for o in sc.objects if o.type == 'MESH'}
base = {n: o.location.copy() for n, o in objs.items()}
for name in args:
    spec = VIEWS[name]; d = V(spec[0]).normalized(); scale = spec[1]
    tgt = V(spec[2]) if len(spec) > 2 else V((0, 0, .5))
    for n, o in objs.items(): o.location = base[n]
    if name == "exploded":
        off = {"TACO_SHELL": (0,0,0), "TACO_DECORATION": (0,-.65,0),
               "TACO_MEAT_FILLING": (0,0,.6), "TACO_LETTUCE": (0,0,1.05), "TACO_SAUCE": (0,0,1.4)}
        for n, v in off.items(): objs[n].location = V(v)
        tgt = V((0, -.35, 1.05))
    co.location = tgt + d * 8
    co.rotation_euler = (-d).to_track_quat('-Z', 'Y').to_euler(); cam.ortho_scale = scale
    # lights follow the camera so every view is lit alike
    right = co.rotation_euler.to_matrix() @ V((1,0,0)); up = co.rotation_euler.to_matrix() @ V((0,1,0))
    for l, dv in [(key, d * .8 - right * .35 + up * .75), (fill, d * .2 + right * 1.0 + up * .1)]:
        l.rotation_euler = (-dv).to_track_quat('-Z', 'Y').to_euler()
    sc.render.resolution_x = sc.render.resolution_y = 700
    p = os.path.join(RD, name + ".png"); sc.render.filepath = p; bpy.ops.render.render(write_still=True)
    a = load(p); al = a[..., 3:4]
    a[..., :3] = a[..., :3] * al + BG * (1 - al); a[..., 3] = 1
    save(a, p)
    print("RENDERED", name)
