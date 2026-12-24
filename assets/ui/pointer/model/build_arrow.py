"""3D direction arrow for UI/Pointer. Run: blender -b -P build_arrow.py
Body: extruded arrow, edges bevelled a little, painted face and flat side
colours. Outline: the same body grown a little with its faces turned inside, so only a
dark rim shows (single-sided meshes). Units are studs; the tip points to +Y."""
import bpy, bmesh, math, os
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
SIZE, THICK, BEVEL, INK = 2.6, 0.62, 0.07, 0.07
ROUND, CORNER, STEPS = 0.09, 4, 3 # corner radius, pieces per corner, pieces per edge
PTS = [(256, 52), (446, 250), (344, 250), (344, 442), (168, 442), (168, 250), (66, 250)]

bpy.ops.wm.read_factory_settings(use_empty=True)
to = lambda p: ((p[0] / 512 - 0.5) * SIZE, (0.5 - p[1] / 512) * SIZE)

def outline():
    """Points of the arrow with rounded corners, each with its outward normal."""
    pts = [Vector(to(p)) for p in PTS]
    out = []
    for i, p in enumerate(pts):
        a, b = (pts[i - 1] - p).normalized(), (pts[(i + 1) % len(pts)] - p).normalized()
        half = a.angle(b) / 2
        mid = p + (a + b).normalized() * (ROUND / math.sin(half))
        t0, t1 = p + a * (ROUND / math.tan(half)) - mid, p + b * (ROUND / math.tan(half)) - mid
        # PTS runs clockwise: a left turn there is an inside corner.
        sign = 1 if a.cross(b) > 0 else -1
        for k in range(CORNER + 1):
            d = t0.normalized().slerp(t1.normalized(), k / CORNER)
            out.append((mid + d * ROUND, d * sign))
    return out

def body(grow=0.0):
    """Stacked rings: the outline drawn in towards the top and bottom faces."""
    bm = bmesh.new()
    line, rings = outline(), []
    for side in (-1, 1):
        steps = [k / STEPS * math.pi / 2 for k in range(STEPS + 1)]
        for t in (reversed(steps) if side < 0 else steps):
            inset = BEVEL * (1 - math.cos(t)) - grow
            z = side * (THICK / 2 - BEVEL * (1 - math.sin(t)) + grow * math.sin(t))
            rings.append([bm.verts.new((*(p - n * inset), z)) for p, n in line])
    for low, high in zip(rings, rings[1:]):
        for i in range(len(line)):
            j = (i + 1) % len(line)
            bm.faces.new((low[i], low[j], high[j], high[i]))
    bm.faces.new(rings[0]); bm.faces.new(rings[-1])
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    return bm

def paint(bm):
    uv = bm.loops.layers.uv.new("UVMap")
    for f in bm.faces:
        n = f.normal
        flat = abs(n.z) > 0.97
        band = 5 / 6 if abs(n.z) < 0.35 else 0.5
        if n.y < -0.9:
            band = 1 / 6
        for l in f.loops:
            x, y, _ = l.vert.co
            l[uv].uv = ((x / SIZE + 0.5) / 2, y / SIZE + 0.5) if flat else (0.75, band)

def add(name, bm, mat):
    bmesh.ops.triangulate(bm, faces=bm.faces)
    me = bpy.data.meshes.new(name); bm.to_mesh(me); bm.free()
    ob = bpy.data.objects.new(name, me); bpy.context.scene.collection.objects.link(ob)
    me.materials.append(mat)
    print(name, "tris", len(me.polygons), "size", tuple(round(v, 3) for v in ob.dimensions))
    return ob

mat = bpy.data.materials.new("ArrowPaint"); mat.use_nodes = True
nt = mat.node_tree; tex = nt.nodes.new("ShaderNodeTexImage"); tex.image = bpy.data.images.load(os.path.join(HERE, "arrow_tex.png"))
nt.links.new(tex.outputs[0], nt.nodes["Principled BSDF"].inputs["Base Color"]); nt.nodes["Principled BSDF"].inputs["Roughness"].default_value = 1
tex.image.pack()
ink = bpy.data.materials.new("ArrowInk"); ink.use_nodes = True
ink.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (0.012, 0.007, 0.06, 1)
ink.use_backface_culling = True

bm = body(); paint(bm); arrow = add("PointerArrowBody", bm, mat)
bm = body(INK)
bmesh.ops.reverse_faces(bm, faces=bm.faces)
hull = add("PointerArrowInk", bm, ink)

bpy.ops.wm.save_as_mainfile(filepath=os.path.join(HERE, "PointerArrow.blend"))
bpy.ops.export_scene.gltf(filepath=os.path.join(HERE, "PointerArrow.glb"), export_format="GLB")

sc = bpy.context.scene
cam = bpy.data.objects.new("Cam", bpy.data.cameras.new("Cam")); sc.collection.objects.link(cam); sc.camera = cam
sun = bpy.data.objects.new("Sun", bpy.data.lights.new("Sun", "SUN")); sun.data.energy = 3; sun.rotation_euler = (0.5, 0.3, 0); sc.collection.objects.link(sun)
w = bpy.data.worlds.new("W"); sc.world = w; w.use_nodes = True; w.node_tree.nodes["Background"].inputs[0].default_value = (0.5, 0.7, 0.9, 1)
sc.render.engine = "BLENDER_EEVEE"; sc.view_settings.view_transform = "Standard"
sc.render.resolution_x = sc.render.resolution_y = 420
for i, p in enumerate([(0, -4, 4.2), (4, -3, 3), (-4.5, 0.5, 1.5)]):
    cam.location = p; cam.rotation_euler = (Vector((0, 0, 0)) - Vector(p)).to_track_quat("-Z", "Y").to_euler()
    sc.render.filepath = os.path.join(HERE, f"view{i}.png"); bpy.ops.render.render(write_still=True)
