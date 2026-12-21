import bpy, math, mathutils, sys
glb, out = sys.argv[-2], sys.argv[-1]
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=glb)
obs=[o for o in bpy.context.scene.objects if o.type=="MESH"]
pts=[o.matrix_world@mathutils.Vector(c) for o in obs for c in o.bound_box]
mn=mathutils.Vector([min(p[i] for p in pts) for i in range(3)]); mx=mathutils.Vector([max(p[i] for p in pts) for i in range(3)])
print("BOUNDS",tuple(mn),tuple(mx))
c=(mn+mx)/2; size=max(mx-mn)
s=bpy.context.scene
s.render.engine="BLENDER_WORKBENCH"; s.display.shading.light="STUDIO"; s.display.shading.color_type="TEXTURE"
s.display.shading.show_cavity=True
s.render.resolution_x=s.render.resolution_y=700
cam=bpy.data.cameras.new("c"); cam.type="ORTHO"; cam.ortho_scale=size*1.15
co=bpy.data.objects.new("c",cam); s.collection.objects.link(co); s.camera=co
for n,d in [("negY",(0,-1,0)),("posY",(0,1,0)),("posX",(1,0,0)),("negX",(-1,0,0)),("top",(0,0,1)),("q",(1,-1,.5))]:
    d=mathutils.Vector(d).normalized(); co.location=c+d*size*4
    co.rotation_euler=(-d).to_track_quat("-Z","Y").to_euler()
    s.render.filepath=f"{out}_{n}.png"; bpy.ops.render.render(write_still=True)
