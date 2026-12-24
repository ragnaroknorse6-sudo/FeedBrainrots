# Anime pictures of a creature: cel shading, dark outline. Same job file as render.py.
import bpy, sys, json, math
from mathutils import Vector, Matrix
job = json.load(open(sys.argv[sys.argv.index("--") + 1], encoding="utf8"))
sc = bpy.context.scene
keep = []
for o in list(bpy.data.objects):
    if o.type in ("LIGHT", "CAMERA"): bpy.data.objects.remove(o); continue
    n = o.name.lower()
    ok = o.type == "MESH" and not o.hide_render and not any(w in n for w in ("ground", "floor", "backdrop", "plane", "collision", "ref"))
    if job.get("only") and not any(c.name == job["only"] for c in o.users_collection): ok = False
    o.hide_render = not ok
    if ok: keep.append(o)
bpy.context.view_layer.update()
dg = bpy.context.evaluated_depsgraph_get(); pts = []
for o in keep:
    e = o.evaluated_get(dg); m = e.to_mesh(); st = max(1, len(m.vertices) // 4000)
    pts += [e.matrix_world @ m.vertices[i].co for i in range(0, len(m.vertices), st)]; e.to_mesh_clear()
d = Vector(job["dir"]).normalized(); rot = d.to_track_quat("Z", "Y").to_matrix(); inv = rot.transposed()
loc = [inv @ p for p in pts]
lo = Vector([min(p[i] for p in loc) for i in range(3)]); hi = Vector([max(p[i] for p in loc) for i in range(3)])
size = max(hi.x - lo.x, hi.y - lo.y); mid = rot @ ((lo + hi) / 2)
cam = bpy.data.objects.new("Cam", bpy.data.cameras.new("Cam")); sc.collection.objects.link(cam)
cam.data.type = "ORTHO"; cam.data.ortho_scale = size * 1.08; cam.data.clip_end = size * 40; cam.data.clip_start = size * .01
cam.matrix_world = Matrix.Translation(mid + d * size * 6) @ rot.to_4x4(); sc.camera = cam
def sun(v, e):
    l = bpy.data.lights.new("S", "SUN"); l.energy = e; l.angle = .02; l.use_shadow = False
    o = bpy.data.objects.new("S", l); sc.collection.objects.link(o); o.rotation_euler = (rot @ Vector(v)).to_track_quat("Z", "Y").to_euler()
sun((-.6, .8, .7), math.pi)
w = bpy.data.worlds.new("W"); sc.world = w; w.use_nodes = True; w.node_tree.nodes["Background"].inputs[1].default_value = 0
done = set()
for o in keep:
    if not o.material_slots: o.data.materials.append(bpy.data.materials.new("Plain"))
    for s in o.material_slots:
        m = s.material
        if m is None: m = s.material = bpy.data.materials.new("Plain")
        if m in done: continue
        done.add(m); m.use_nodes = True; nt = m.node_tree
        out = next((n for n in nt.nodes if n.type == "OUTPUT_MATERIAL"), None) or nt.nodes.new("ShaderNodeOutputMaterial")
        b = next((n for n in nt.nodes if n.type == "BSDF_PRINCIPLED"), None)
        src = b.inputs["Base Color"] if b else None; glow = 0
        if b and "Emission Strength" in b.inputs and max(b.inputs["Emission Color"].default_value[:3]) > .1: glow = b.inputs["Emission Strength"].default_value
        A = nt.nodes.new
        hsv = A("ShaderNodeHueSaturation"); hsv.inputs["Saturation"].default_value = 1.22; hsv.inputs["Value"].default_value = 1.12
        if src and src.is_linked: nt.links.new(src.links[0].from_socket, hsv.inputs["Color"])
        else: hsv.inputs["Color"].default_value = src.default_value if src else m.diffuse_color
        df = A("ShaderNodeBsdfDiffuse"); df.inputs[0].default_value = (1, 1, 1, 1)
        rgb = A("ShaderNodeShaderToRGB"); nt.links.new(df.outputs[0], rgb.inputs[0])
        r = A("ShaderNodeValToRGB"); r.color_ramp.interpolation = "LINEAR"; e = r.color_ramp.elements
        e[0].position = .16; e[0].color = (.5, .44, .74, 1); e[1].position = .2; e[1].color = (1, 1, 1, 1)
        nt.links.new(rgb.outputs[0], r.inputs[0])
        x = A("ShaderNodeMix"); x.data_type = "RGBA"; x.blend_type = "MULTIPLY"; x.inputs[0].default_value = 0 if glow > .3 else 1
        nt.links.new(hsv.outputs[0], x.inputs[6]); nt.links.new(r.outputs[0], x.inputs[7])
        em = A("ShaderNodeEmission"); nt.links.new(x.outputs[2], em.inputs[0]); nt.links.new(em.outputs[0], out.inputs["Surface"])
        out.is_active_output = True
line = bpy.data.materials.new("Line"); line.use_nodes = True; nt = line.node_tree; nt.nodes.clear()
em = nt.nodes.new("ShaderNodeEmission"); em.inputs[0].default_value = (.022, .008, .06, 1); ou = nt.nodes.new("ShaderNodeOutputMaterial")
nt.links.new(em.outputs[0], ou.inputs[0]); line.use_backface_culling = True
for o in keep:
    n = len(o.material_slots); o.data.materials.append(line)
    s = o.modifiers.new("Line", "SOLIDIFY"); s.offset = 1; s.use_flip_normals = True; s.use_rim = False; s.material_offset = n
    s.thickness = size * .008 / max(1e-6, sum(abs(v) for v in o.matrix_world.to_scale()) / 3)
sc.render.engine = "BLENDER_EEVEE" if "BLENDER_EEVEE" in [i.identifier for i in sc.render.bl_rna.properties["engine"].enum_items] else "BLENDER_EEVEE_NEXT"
sc.eevee.taa_render_samples = 64; sc.render.film_transparent = True
sc.view_settings.view_transform = "Standard"; sc.view_settings.look = "None"; sc.view_settings.exposure = 0; sc.view_settings.gamma = 1
sc.render.resolution_x = sc.render.resolution_y = 512; sc.render.resolution_percentage = 100
sc.render.image_settings.file_format = "PNG"; sc.render.image_settings.color_mode = "RGBA"
sc.render.filepath = job["out"] + "/" + job["name"] + ".png"; bpy.ops.render.render(write_still=True)
print("MESHES", len(keep), [o.name[:20] for o in keep][:12])
