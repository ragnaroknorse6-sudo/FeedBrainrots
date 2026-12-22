"""Taco (step 2.6a): one mesh, one baked texture, under 1,500 triangles.
Run: blender -b -P build_taco.py   (writes next to this file)
Shape: a flat round tortilla (R) bent round a U, like a real fried shell. 1 unit = 1 stud.
X = along the fold, Y = across the opening, Z = up."""
import bpy, math, os, random
from mathutils import Vector, noise

HERE = os.path.dirname(os.path.abspath(__file__))
R, BEND, FLARE, THICK = 0.80, 0.17, math.radians(11), 0.045
random.seed(4)
bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene

def bend(t, inset=0.0):
    """Distance t from the fold line, measured on the tortilla -> (y, z)."""
    side, t = (1 if t >= 0 else -1), abs(t)
    r, turn = BEND - inset, math.pi / 2 - FLARE
    arc = BEND * turn
    a = min(t, arc) / BEND
    y, z = r * math.sin(a), BEND - r * math.cos(a)
    if t > arc:
        y += (t - arc) * math.sin(FLARE); z += (t - arc) * math.cos(FLARE)
    return side * y, z

def rim(x):
    return math.sqrt(max(R * R - x * x, 0))

def material(name, base, dark, scale, lo, hi):
    m = bpy.data.materials.new(name); m.use_nodes = True
    n, l = m.node_tree.nodes, m.node_tree.links; n.clear()
    co = n.new("ShaderNodeTexCoord"); no = n.new("ShaderNodeTexNoise"); no.inputs["Scale"].default_value = scale
    ra = n.new("ShaderNodeValToRGB"); ra.color_ramp.elements[0].position = lo; ra.color_ramp.elements[1].position = hi
    ra.color_ramp.elements[0].color = (*dark, 1); ra.color_ramp.elements[1].color = (*base, 1)
    ao = n.new("ShaderNodeAmbientOcclusion"); ao.inputs["Distance"].default_value = 0.22; ao.samples = 32
    mr = n.new("ShaderNodeMapRange"); mr.inputs["To Min"].default_value = 0.42
    mx = n.new("ShaderNodeMix"); mx.data_type = "RGBA"; mx.blend_type = "MULTIPLY"; mx.inputs["Factor"].default_value = 1
    em = n.new("ShaderNodeEmission"); out = n.new("ShaderNodeOutputMaterial")
    l.new(co.outputs["Object"], no.inputs["Vector"]); l.new(no.outputs["Fac"], ra.inputs[0])
    l.new(ao.outputs["AO"], mr.inputs["Value"]); l.new(ra.outputs[0], mx.inputs[6]); l.new(mr.outputs[0], mx.inputs[7])
    l.new(mx.outputs[2], em.inputs[0]); l.new(em.outputs[0], out.inputs[0])
    return m

MATS = {
    "Shell": material("Shell", (.93, .56, .13), (.62, .25, .035), 7, .36, .50),
    "Beef": material("Beef", (.30, .10, .035), (.13, .035, .012), 9, .35, .62),
    "Lettuce": material("Lettuce", (.30, .72, .08), (.10, .42, .03), 5, .35, .62),
    "Cheese": material("Cheese", (1, .60, .05), (.95, .42, .02), 5, .3, .6),
    "Tomato": material("Tomato", (.88, .07, .035), (.62, .025, .015), 5, .3, .6),
}
parts = []
def add(name, verts, faces, mat, smooth=True):
    me = bpy.data.meshes.new(name); me.from_pydata(verts, [], faces); me.update()
    ob = bpy.data.objects.new(name, me); scene.collection.objects.link(ob); me.materials.append(MATS[mat])
    for p in me.polygons: p.use_smooth = smooth
    parts.append(ob); return ob

def fix_normals(ob):
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.mode_set(mode="EDIT"); bpy.ops.mesh.select_all(action="SELECT")
    bpy.ops.mesh.normals_make_consistent(inside=False); bpy.ops.object.mode_set(mode="OBJECT")

# Shell: a closed skin (outside, inside, rim).
COLS, ROWS = 15, 10
xs = [R * .992 * math.sin(math.pi / 2 * (2 * i / COLS - 1)) for i in range(COLS + 1)]
us = [-1, -.72, -.45, -.27, -.12, 0, .12, .27, .45, .72, 1]
verts = []
for inset in (0, THICK):
    for i, x in enumerate(xs):
        for u in us:
            t = u * rim(x)
            y, z = bend(t, inset)
            wave = .016 * math.sin(x * 7 + (2 if u > 0 else 0)) * abs(u) ** 3  # a fried edge is never flat
            verts.append((x, y + wave, z))
W = ROWS + 1; N = (COLS + 1) * W; faces = []
for i in range(COLS):
    for j in range(ROWS):
        a, b, c, d = i * W + j, (i + 1) * W + j, (i + 1) * W + j + 1, i * W + j + 1
        faces += [(a, b, c, d), (N + d, N + c, N + b, N + a)]
    for j in (0, ROWS):
        faces.append((i * W + j, (i + 1) * W + j, N + (i + 1) * W + j, N + i * W + j))
for i in (0, COLS):
    for j in range(ROWS):
        faces.append((i * W + j, i * W + j + 1, N + i * W + j + 1, N + i * W + j))
fix_normals(add("Shell", verts, faces, "Shell"))

def level(x):
    """Rim height at x, and half the opening there."""
    y, z = bend(rim(x), THICK)
    return z, y

# Beef: the lumpy top of the filling; the rest is hidden in the shell.
C, D = 14, 5; verts, faces = [], []
for i in range(C + 1):
    x = -.70 + 1.40 * i / C; z, y = level(x)
    for j in range(D + 1):
        v = 2 * j / D - 1
        lump = .05 * noise.noise(Vector((x * 6, v * 2.5, 3)))
        verts.append((x, v * y * 1.0, z - .05 + .07 * (1 - v * v) + lump))
for i in range(C):
    for j in range(D):
        a = i * (D + 1) + j; faces.append((a, a + D + 1, a + D + 2, a + 1))
# End faces down to the fold, so nobody sees through under the filling.
for i in (0, C):
    x = -.70 + 1.40 * i / C; y = level(x)[1]; k = len(verts)
    verts += [(x, .85 * y, .13), (x, 0, THICK - .01), (x, -.85 * y, .13)]
    row = [i * (D + 1) + j for j in range(D + 1)] + [k, k + 1, k + 2]
    faces.append(row[::-1] if i == 0 else row)
add("Beef", verts, faces, "Beef")

# Lettuce: a frilly leaf against each wall, leaning out over the rim.
for side in (-1, 1):
    verts, faces = [], []; S = 28
    for i in range(S + 1):
        f = i / S; x = -.71 + 1.42 * f; z, y = level(x)
        frill = math.sin(f * math.pi * 13 + side) ; tall = .115 + .035 * math.sin(f * 23 + side * 2)
        tall *= min(1, 4.5 * min(f, 1 - f) + .35)
        for dy, dz in ((-.10, -.05), (.0 + .055 * frill, tall), (.015, -.07)):
            verts.append((x, side * (y - .035 + dy), z + dz))
    for i in range(S):
        a = i * 3
        faces += [(a, a + 3, a + 4, a + 1), (a + 1, a + 4, a + 5, a + 2)]
    ob = add("Lettuce", verts, faces, "Lettuce")
    if side > 0:
        ob.data.flip_normals()

def box(name, mat, size, at, rot, bevel):
    bpy.ops.mesh.primitive_cube_add(size=1, location=at, rotation=rot)
    ob = bpy.context.object; ob.name = name; ob.scale = size; bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    ob.data.materials.append(MATS[mat])
    if bevel:
        b = ob.modifiers.new("b", "BEVEL"); b.width = bevel; b.segments = 1; bpy.ops.object.modifier_apply(modifier="b")
        for p in ob.data.polygons: p.use_smooth = True
    parts.append(ob)

for k, x in enumerate((-.50, -.27, -.03, .22, .47)):      # diced tomato
    z, _ = level(x)
    box("Tomato", "Tomato", (.135, .125, .115), (x, (-1) ** k * .045, z + .085), (.35 * (-1) ** k, .3, k * .9), .022)
for k in range(15):                                          # grated cheese
    x = -.60 + 1.2 * k / 14 + random.uniform(-.02, .02); z, y = level(x)
    box("Cheese", "Cheese", (.20, .034, .034), (x, random.uniform(-.6, .6) * y, z + random.uniform(.075, .125)),
        (0, random.uniform(-.45, .45), random.uniform(-1.3, 1.3)), 0)

bpy.ops.object.select_all(action="DESELECT")
for ob in parts: ob.select_set(True)
bpy.context.view_layer.objects.active = parts[0]
bpy.ops.object.join(); taco = bpy.context.object; taco.name = taco.data.name = "Taco"
bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
bpy.ops.object.mode_set(mode="EDIT"); bpy.ops.mesh.select_all(action="SELECT")
bpy.ops.uv.smart_project(angle_limit=math.radians(60), island_margin=.012)
bpy.ops.object.mode_set(mode="OBJECT")
taco.data.calc_loop_triangles(); tris = len(taco.data.loop_triangles)

# Bake colour and contact shadow into one texture.
img = bpy.data.images.new("Taco_Color", 512, 512)
for m in taco.data.materials:
    t = m.node_tree.nodes.new("ShaderNodeTexImage"); t.image = img; m.node_tree.nodes.active = t
scene.render.engine = "CYCLES"; scene.cycles.samples = 48
scene.render.bake.margin = 6
bpy.ops.object.bake(type="EMIT")
img.filepath_raw = os.path.join(HERE, "Taco_Color.png"); img.file_format = "PNG"; img.save(); img.pack()
final = bpy.data.materials.new("Taco"); final.use_nodes = True
bs = final.node_tree.nodes["Principled BSDF"]; bs.inputs["Roughness"].default_value = .65
t = final.node_tree.nodes.new("ShaderNodeTexImage"); t.image = img; final.node_tree.links.new(t.outputs[0], bs.inputs[0])
final.use_backface_culling = True  # Roblox culls back faces: show holes here too
taco.data.materials.clear(); taco.data.materials.append(final)
for p in taco.data.polygons: p.material_index = 0
bpy.ops.export_scene.gltf(filepath=os.path.join(HERE, "Taco.glb"), use_selection=True, export_format="GLB")
bpy.ops.export_scene.fbx(filepath=os.path.join(HERE, "Taco.fbx"), use_selection=True, path_mode="COPY", embed_textures=True)

# Preview: four views on one sheet.
w = bpy.data.worlds.new("w"); scene.world = w; w.use_nodes = True
w.node_tree.nodes["Background"].inputs[0].default_value = (.75, .85, 1, 1); w.node_tree.nodes["Background"].inputs[1].default_value = .7
sun = bpy.data.objects.new("Sun", bpy.data.lights.new("Sun", "SUN")); sun.data.energy = 3; sun.rotation_euler = (.7, .3, .5); scene.collection.objects.link(sun)
cam = bpy.data.objects.new("Cam", bpy.data.cameras.new("Cam")); scene.collection.objects.link(cam); scene.camera = cam
cam.data.type = "ORTHO"; cam.data.ortho_scale = 2.0
scene.view_settings.view_transform = "Standard"; scene.cycles.samples = 24
scene.render.resolution_x = scene.render.resolution_y = 480
mid = Vector((0, 0, .45))
for name, d in (("a", (1.3, -2, 1.2)), ("side", (0, -3, .1)), ("end", (3, 0, .15)), ("top", (.01, -.6, 3))):
    cam.location = mid + Vector(d); cam.rotation_euler = (-Vector(d)).to_track_quat("-Z", "Y").to_euler()
    scene.render.filepath = os.path.join(HERE, f"view_{name}.png"); bpy.ops.render.render(write_still=True)
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "Taco.blend"))
import numpy as np
rows = [np.array(bpy.data.images.load(os.path.join(HERE, f"view_{n}.png")).pixels).reshape(480, 480, 4) for n in ("a", "side", "end", "top")]
sheet = np.vstack([np.hstack(rows[2:]), np.hstack(rows[:2])])
s = bpy.data.images.new("sheet", 960, 960); s.pixels = sheet.ravel().tolist(); s.filepath_raw = os.path.join(HERE, "Taco_preview.png"); s.file_format = "PNG"; s.save()
for n in ("a", "side", "end", "top"): os.remove(os.path.join(HERE, f"view_{n}.png"))
print("TACO tris", tris, "dims", [round(v, 3) for v in taco.dimensions])
