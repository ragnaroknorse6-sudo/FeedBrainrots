"""Game copy: the visible components joined into one mesh (one MeshPart, one texture).
The .blend keeps them separate. Run: blender -b FOOD_ITEM_TACO_V02.blend -P scripts/export_game.py"""
import bpy, os
here = os.path.dirname(bpy.data.filepath)
names = ["TACO_SHELL", "TACO_LETTUCE", "TACO_MEAT_FILLING", "TACO_SAUCE", "TACO_DECORATION"]
copies = []
for name in names:
    src = bpy.data.objects[name]
    ob = src.copy(); ob.data = src.data.copy(); ob.parent = None
    ob.matrix_world = src.matrix_world.copy()
    bpy.context.scene.collection.objects.link(ob); copies.append(ob)
# one material: the baked atlas
img = bpy.data.images.load(os.path.join(here, "textures", "FOOD_TACO_V02_Color.png"))
mat = bpy.data.materials.new("Taco_Game"); mat.use_nodes = True
t = mat.node_tree.nodes.new("ShaderNodeTexImage"); t.image = img
mat.node_tree.links.new(t.outputs[0], mat.node_tree.nodes["Principled BSDF"].inputs["Base Color"])
for ob in copies:
    ob.data.materials.clear(); ob.data.materials.append(mat)
    for p in ob.data.polygons: p.material_index = 0
    if ob.data.uv_layers: ob.data.uv_layers[0].name = "UVMap"
bpy.ops.object.select_all(action="DESELECT")
for ob in copies: ob.select_set(True)
bpy.context.view_layer.objects.active = copies[0]
bpy.ops.object.join()
game = bpy.context.object; game.name = game.data.name = "Taco"
game.data.calc_loop_triangles()
bpy.ops.export_scene.fbx(filepath=os.path.join(here, "Taco.fbx"), use_selection=True, path_mode="COPY", embed_textures=True)
print("GAME tris", len(game.data.loop_triangles), "dims", [round(v, 3) for v in game.dimensions], "uvs", len(game.data.uv_layers))
