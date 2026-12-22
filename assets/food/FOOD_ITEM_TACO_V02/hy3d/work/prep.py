import bpy, mathutils, math, numpy as np, bmesh
W=r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/food/FOOD_ITEM_TACO_V02/hy3d/work"
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=W+"/s1234.glb")
ob=[o for o in bpy.data.objects if o.type=='MESH'][0]
ob.data.transform(ob.matrix_world); ob.parent=None; ob.matrix_world=mathutils.Matrix.Identity(4)
for o in list(bpy.data.objects):
    if o!=ob: bpy.data.objects.remove(o)
me=ob.data
me.transform(mathutils.Matrix.Rotation(math.radians(90),4,'Z'))
bm=bmesh.new(); bm.from_mesh(me); bmesh.ops.remove_doubles(bm,verts=bm.verts,dist=1e-5); bmesh.ops.recalc_face_normals(bm,faces=bm.faces); bm.to_mesh(me); bm.free()
v=np.array([p.co for p in me.vertices]); mn=v.min(0); mx=v.max(0)
sc=np.array([1.5,0.8,1.0])/(mx-mn); v=(v-np.array([(mn[0]+mx[0])/2,(mn[1]+mx[1])/2,mn[2]]))*sc
me.vertices.foreach_set('co',v.ravel().astype(np.float32)); me.update()
me.materials.clear(); ob.name=me.name='Taco'
bpy.ops.wm.save_as_mainfile(filepath=W+"/high.blend")
s=bpy.context.scene; s.render.engine='BLENDER_WORKBENCH'
sh=s.display.shading; sh.light='STUDIO'; sh.show_cavity=True; sh.cavity_type='BOTH'; sh.color_type='SINGLE'
s.view_settings.view_transform='Standard'
cam=bpy.data.cameras.new('c'); cam.type='ORTHO'; co=bpy.data.objects.new('c',cam); s.collection.objects.link(co); s.camera=co
def rend(n,loc,rot,sc_,w,h):
    cam.ortho_scale=sc_; co.location=loc; co.rotation_euler=rot; s.render.resolution_x=w; s.render.resolution_y=h
    s.render.filepath=f"{W}/{n}.png"; bpy.ops.render.render(write_still=True)
# top: image x = +X, image y = +Y ; 1000 px per stud
rend('top',(0,0,5),(0,0,0),1.6,1600,900)
# +X end: image right = +Y
rend('endP',(5,0,0.5),(math.pi/2,0,math.pi/2),1.1,900,1100)
rend('endM',(-5,0,0.5),(math.pi/2,0,-math.pi/2),1.1,900,1100)
