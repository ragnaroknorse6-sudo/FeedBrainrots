# Shop pictures of the real models: blender -b model.blend -P render.py -- job.json
# job: {out, only:[prefix], hide:[prefix], dir:[x,y,z], roll, tints:{name:[r,g,b]}}
import bpy, sys, json, math
from mathutils import Vector, Matrix
job = json.load(open(sys.argv[sys.argv.index("--") + 1], encoding="utf8"))
sc = bpy.context.scene
keep = []
for o in list(bpy.data.objects):
    if o.type in ("LIGHT", "CAMERA"):
        bpy.data.objects.remove(o)
        continue
    ok = o.type == "MESH" and (not job.get("only") or any(o.name.startswith(p) for p in job["only"]))
    ok = ok and not any(o.name.startswith(p) for p in job.get("hide", []))
    o.hide_render = not ok
    if ok:
        keep.append(o)
        for c in o.users_collection: c.hide_render = False
bpy.context.view_layer.update()
dg = bpy.context.evaluated_depsgraph_get()
pts = []
for o in keep:
    e = o.evaluated_get(dg); m = e.to_mesh()
    step = max(1, len(m.vertices) // 4000)
    pts += [e.matrix_world @ m.vertices[i].co for i in range(0, len(m.vertices), step)]
    e.to_mesh_clear()
d = Vector(job["dir"]).normalized()
rot = (d.to_track_quat("Z", "Y").to_matrix() @ Matrix.Rotation(math.radians(job.get("roll", 0)), 3, "Z"))
inv = rot.transposed()
loc = [inv @ p for p in pts]
lo = Vector([min(p[i] for p in loc) for i in range(3)]); hi = Vector([max(p[i] for p in loc) for i in range(3)])
size = max(hi.x - lo.x, hi.y - lo.y); mid = rot @ ((lo + hi) / 2)
cam = bpy.data.objects.new("Cam", bpy.data.cameras.new("Cam")); sc.collection.objects.link(cam)
cam.data.type = "ORTHO"; cam.data.ortho_scale = size * 1.06
cam.data.clip_end = size * 40; cam.data.clip_start = size * .01
cam.matrix_world = Matrix.Translation(mid + d * size * 6) @ rot.to_4x4(); sc.camera = cam
def light(x, y, z, power, s, col):
    l = bpy.data.lights.new("L", "AREA"); l.energy = power * size * size; l.size = s * size; l.color = col
    o = bpy.data.objects.new("L", l); sc.collection.objects.link(o)
    o.location = mid + rot @ Vector((x, y, z)) * size
    o.rotation_euler = (o.location - mid).to_track_quat("Z", "Y").to_euler()
light(-1.4, 1.8, 2, 120, 1.6, (1, .97, .92)); light(1.8, .2, 1.6, 45, 2, (.85, .92, 1)); light(.6, 1.4, -2, 130, 1.2, (1, 1, 1))
w = bpy.data.worlds.new("W"); sc.world = w; w.use_nodes = True
w.node_tree.nodes["Background"].inputs[0].default_value = (.8, .86, 1, 1); w.node_tree.nodes["Background"].inputs[1].default_value = .55
sc.render.engine = "CYCLES"; sc.cycles.samples = 96; sc.cycles.use_denoising = True
sc.render.film_transparent = True; sc.view_settings.view_transform = "Standard"; sc.view_settings.look = "None"
sc.view_settings.exposure = job.get("exposure", 0); sc.view_settings.gamma = 1
sc.render.resolution_x = sc.render.resolution_y = 512; sc.render.resolution_percentage = 100
sc.use_nodes = False if hasattr(sc, "use_nodes") else None
sc.render.image_settings.file_format = "PNG"; sc.render.image_settings.color_mode = "RGBA"
sc.frame_set(sc.frame_current)
mixes = []
if job.get("tints"):
    for m in {s.material for o in keep for s in o.material_slots if s.material and s.material.use_nodes}:
        nt = m.node_tree
        for b in [n for n in nt.nodes if n.type == "BSDF_PRINCIPLED"]:
            i = b.inputs["Base Color"]; x = nt.nodes.new("ShaderNodeMix"); x.data_type = "RGBA"; x.inputs[0].default_value = 0
            if i.is_linked: nt.links.new(i.links[0].from_socket, x.inputs[6])
            else: x.inputs[6].default_value = i.default_value
            nt.links.new(x.outputs[2], i); mixes.append(x)
def shot(name):
    sc.render.filepath = job["out"] + "/" + name + ".png"; bpy.ops.render.render(write_still=True)
shot(job["name"])
for k, c in job.get("tints", {}).items():
    for x in mixes:
        x.inputs[0].default_value = .7
        x.inputs[7].default_value = [((v / 255) ** 2.2) for v in c] + [1]
    shot(k)
