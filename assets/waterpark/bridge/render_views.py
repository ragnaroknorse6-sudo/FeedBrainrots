"""blender -b asset.blend --python render_views.py -- <outdir>. Renders 8 views, close-ups and label positions."""
import bpy, sys, os, math, json
from mathutils import Vector
from bpy_extras.object_utils import world_to_camera_view as w2c
out = sys.argv[sys.argv.index("--") + 1]; os.makedirs(out, exist_ok=True)
s = bpy.context.scene
s.render.engine = "BLENDER_EEVEE"
s.eevee.taa_render_samples = 48
s.render.film_transparent = True
s.view_settings.view_transform = "Standard"
w = bpy.data.worlds.new("Sheet"); s.world = w; w.use_nodes = True
w.node_tree.nodes["Background"].inputs[0].default_value = (.80, .88, 1, 1)
w.node_tree.nodes["Background"].inputs[1].default_value = .62
rig = bpy.data.objects.new("SheetRig", None); s.collection.objects.link(rig)
for rot, e, a in (((-38, -32, 0), 2.7, 4), ((25, 50, 0), .5, 30)):
    l = bpy.data.lights.new("Sun", "SUN"); l.energy, l.angle = e, math.radians(a)
    o = bpy.data.objects.new("Sun", l); o.rotation_euler = [math.radians(r) for r in rot]; o.parent = rig
    s.collection.objects.link(o)
objs = [o for o in s.objects if o.type == "MESH" and not o.hide_render]
bpy.context.view_layer.update()
pts = [o.matrix_world @ Vector(c) for o in objs for c in o.bound_box]
# tight centre from real vertices
vs = [o.matrix_world @ v.co for o in objs for v in o.data.vertices]
lo = Vector([min(v[i] for v in vs) for i in range(3)]); hi = Vector([max(v[i] for v in vs) for i in range(3)])
c = (lo + hi) / 2; size = (hi - lo).length
cam = bpy.data.objects.new("SheetCam", bpy.data.cameras.new("SheetCam")); s.collection.objects.link(cam)
cam.data.type = "ORTHO"; cam.data.clip_end = 5000; s.camera = cam
def aim(d, target, scale):
    d = Vector(d).normalized()
    cam.location = target + d * size * 3
    cam.rotation_euler = (-d).to_track_quat("-Z", "Y").to_euler()
    cam.data.ortho_scale = scale
    rig.rotation_euler = cam.rotation_euler      # light follows the camera: every view is lit alike
    bpy.context.view_layer.update()
def shot(name, res):
    s.render.resolution_x = s.render.resolution_y = res
    s.render.filepath = os.path.join(out, name + ".png"); bpy.ops.render.render(write_still=True)
views = dict(FRONT=(0, -1, 0), BACK=(0, 1, 0), LEFT=(-1, 0, 0), RIGHT=(1, 0, 0), TOP=(0, -.0001, 1), BOTTOM=(0, -.0001, -1),
             FRONT34=(-.75, -1, .55), BACK34=(.75, 1, .55))
scale = 0
for d in views.values():                    # one shared scale, so sizes compare across views
    aim(d, c, 1); inv = cam.matrix_world.inverted()
    q = [inv @ v for v in vs]
    scale = max(scale, 2.08 * max(max(abs(p.x), abs(p.y)) for p in q))
labels = json.loads(s.get("labels", "{}")); proj = {}
for n, d in views.items():
    aim(d, c, scale); shot(n, 900)
    proj[n] = {k: list(w2c(s, cam, Vector(v)))[:2] for k, v in labels.items()}
for n, (t, d, sc) in json.loads(s.get("closeups", "{}")).items():
    aim(d, Vector(t), sc); shot("CU_" + n.replace(":", " -"), 1000)
for n in json.loads(s.get("detached", "[]")):
    for o in objs:
        o.hide_render = o.name != n
    o = s.objects[n]; q = [o.matrix_world @ v.co for v in o.data.vertices]
    a = Vector([min(v[i] for v in q) for i in range(3)]); b = Vector([max(v[i] for v in q) for i in range(3)])
    aim(views["FRONT34"], (a + b) / 2, (b - a).length * 1.05); shot("DT_" + n, 700)
json.dump(dict(size=list(hi - lo), labels=proj), open(os.path.join(out, "info.json"), "w"))
