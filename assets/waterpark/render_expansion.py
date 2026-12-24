"""Quick looks at Island_Expansion.blend. blender -b --python render_expansion.py -- <out folder> view [view ...]"""
import bpy, sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mathutils import Vector as V
from wp_lib import PROJECT
out, *want = sys.argv[sys.argv.index("--") + 1:]
bpy.ops.wm.open_mainfile(filepath=os.path.join(PROJECT, "02_Blender_Project", "Island_Expansion.blend")); s = bpy.context.scene
VIEWS = {"aerial": ((0, -560, 520), (0, 0, -10), 35), "front": ((0, -820, 60), (0, 0, -40), 38), "under": ((-420, -560, -190), (0, 0, -60), 35), "road": ((-70, -125, 24), (-56, -80, 4), 28), "plot": ((-150, -235, 55), (-160, -185, 4), 24), "falls": ((-90, 20, 40), (-60, 105, 18), 28), "top": ((0, 0, 900), (0, 0, 0), 38), "tree": ((22, -26, 76), (0, 0, 69), 35)}
w = bpy.data.worlds.new("W"); s.world = w; w.use_nodes = True; w.node_tree.nodes["Background"].inputs[0].default_value = (.55, .75, .95, 1); w.node_tree.nodes["Background"].inputs[1].default_value = .7
l = bpy.data.objects.new("SUN", bpy.data.lights.new("SUN", "SUN")); l.data.energy = 3.2; l.rotation_euler = (.75, .2, -.5); s.collection.objects.link(l)
m = bpy.data.materials.new("W"); m.use_nodes = True; b = next(n for n in m.node_tree.nodes if n.type == "BSDF_PRINCIPLED"); b.inputs["Base Color"].default_value = (.05, .4, .5, 1); b.inputs["Roughness"].default_value = .15
bpy.ops.mesh.primitive_cylinder_add(vertices=96, radius=1, depth=.02); o = bpy.context.object; o.scale = (293, 272, 1); o.location.z = -.5; o.data.materials.append(m)
c = bpy.data.objects.new("CAM", bpy.data.cameras.new("CAM")); s.collection.objects.link(c); s.camera = c; c.data.clip_end = 3000; s.render.resolution_x, s.render.resolution_y = 960, 600; s.render.engine = "BLENDER_EEVEE"; s.eevee.taa_render_samples = 16
for v in want:
    p, t, f = VIEWS[v]; c.location = p; c.rotation_euler = (V(t) - V(p)).to_track_quat("-Z", "Y").to_euler(); c.data.lens = f
    for o in s.objects:
        if "TREE_V02" in o.name: o.location.x = (-7 if "_A_" in o.name else 7) if v == "tree" else 0
        if o.name.startswith(("WATERPARK_ENV_TREE", "WATERPARK_ENV_BUSH")): o.hide_render = v != "tree"
        if "BUSH_V02" in o.name: o.location = (0, -7, 60)
    s.render.filepath = os.path.join(out, "exp_" + v + ".png"); bpy.ops.render.render(write_still=True)
