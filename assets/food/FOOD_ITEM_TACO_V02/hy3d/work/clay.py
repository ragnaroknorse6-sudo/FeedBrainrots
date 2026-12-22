import bpy, mathutils, math, sys
W=r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/food/FOOD_ITEM_TACO_V02/hy3d/work"
for s in (1234,7,42):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.gltf(filepath=f"{W}/s{s}.glb")
    ob=[o for o in bpy.data.objects if o.type=='MESH'][0]
    v=[ob.matrix_world@p.co for p in ob.data.vertices]
    mn=mathutils.Vector([min(p[i] for p in v) for i in range(3)]); mx=mathutils.Vector([max(p[i] for p in v) for i in range(3)])
    print(s,"BOUNDS",mn,mx)
    c=(mn+mx)/2; d=max(mx-mn)
    sc=bpy.context.scene; sc.render.engine='BLENDER_WORKBENCH'
    sh=sc.display.shading; sh.light='STUDIO'; sh.show_cavity=True; sh.cavity_type='BOTH'
    sc.render.resolution_x=sc.render.resolution_y=500
    cam=bpy.data.cameras.new('c'); cam.type='ORTHO'; cam.ortho_scale=d*1.2
    co=bpy.data.objects.new('c',cam); sc.collection.objects.link(co); sc.camera=co
    for n,dr in [('mY',(0,-1,0)),('pY',(0,1,0)),('mX',(-1,0,0)),('pX',(1,0,0)),('top',(0,0,1)),('q',(-1,-1,.8))]:
        dr=mathutils.Vector(dr).normalized()
        co.location=c+dr*d*4; co.rotation_euler=(-dr).to_track_quat('-Z','Y').to_euler()
        sc.render.filepath=f"{W}/clay_{s}_{n}.png"; bpy.ops.render.render(write_still=True)
