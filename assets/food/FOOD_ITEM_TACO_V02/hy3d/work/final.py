import bpy, math, os
from mathutils import Vector
W=r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/food/FOOD_ITEM_TACO_V02/hy3d"
bpy.ops.wm.open_mainfile(filepath=W+"/work/low.blend")
ob=bpy.data.objects['Taco']; me=ob.data
for o in list(bpy.data.objects):
    if o!=ob: bpy.data.objects.remove(o)
def mat(img):
    m=bpy.data.materials.new('Taco'); m.use_nodes=True; nt=m.node_tree
    b=nt.nodes['Principled BSDF']; t=nt.nodes.new('ShaderNodeTexImage'); t.image=img
    nt.links.new(t.outputs['Color'],b.inputs['Base Color']); b.inputs['Roughness'].default_value=0.45
    b.inputs['Specular IOR Level'].default_value=0.25
    return m
img=bpy.data.images.load(W+"/Taco_Color.png"); img.pack()
me.materials.clear(); me.materials.append(mat(img))
for p in me.polygons: p.material_index=0
ob.name=me.name='Taco'
import mathutils
me.transform(mathutils.Matrix.Rotation(math.pi,4,'Z'))
bpy.ops.wm.save_as_mainfile(filepath=W+"/Taco.blend")
NAME="Taco"; OUT=W
exec(open(r"C:/Users/Krishive/.claude/skills/blender-creature/scripts/export_roblox_fbx.py").read())
print("FINAL tris",sum(len(p.vertices)-2 for p in me.polygons),"dims",tuple(ob.dimensions),"minz",min(v.co.z for v in me.vertices))
# renders
s=bpy.context.scene
s.render.engine='BLENDER_EEVEE'
s.view_settings.view_transform='Standard'
w=bpy.data.worlds.new('w'); s.world=w; w.use_nodes=True
bg=w.node_tree.nodes['Background']; bg.inputs[0].default_value=(.6,.6,.68,1); bg.inputs[1].default_value=0.6
def sun(d,e):
    l=bpy.data.lights.new('s','SUN'); l.energy=e; l.angle=0.4; o=bpy.data.objects.new('s',l); s.collection.objects.link(o)
    o.rotation_euler=(-Vector(d).normalized()).to_track_quat('-Z','Y').to_euler()
sun((-.4,-.6,.8),2.0); sun((.8,.3,.4),0.7)
s.render.film_transparent=True
cam=bpy.data.cameras.new('c'); cam.type='ORTHO'; co=bpy.data.objects.new('c',cam); s.collection.objects.link(co); s.camera=co
s.render.resolution_x=s.render.resolution_y=900
def rend(n,d):
    d=Vector(d).normalized(); cam.ortho_scale=1.85; co.location=Vector((0,0,.5))+d*5
    co.rotation_euler=(-d).to_track_quat('-Z','Y').to_euler() if d.z<.99 else (0,0,0)
    s.render.filepath=f"{W}/renders/{n}.png"; bpy.ops.render.render(write_still=True)
rend('front',(0,-1,0)); rend('side',(-1,0,0)); rend('top',(0,0,1))
rend('three_quarter',(-.82,-.62,.55)); rend('three_quarter_back',(.82,.62,.55))
# scale check by re-import
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=W+"/Taco.fbx")
o=[o for o in bpy.data.objects if o.type=='MESH']
bpy.context.view_layer.update()
print("REIMPORT",len(o),[x.name for x in o],tuple(o[0].dimensions),tuple(o[0].scale),[i.size[:] for i in bpy.data.images])
