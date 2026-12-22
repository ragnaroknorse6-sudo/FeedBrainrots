s=open('seg.py').read()
s=s.replace("(1102,410),(1125,480),(1150,540),(1190,575),(1230,572)","(1098,425),(1110,500),(1135,562),(1180,594),(1232,592)")
s=s.replace("lab=out\nfor it in range(6):","""lab=out
spill=(lab==SAUCE)&~sauce&(ed>7)&(N[:,2]>-0.2)
lab[spill]=np.where(inpoly(tu,tv,FL),FLOOR,LET)[spill]
for it in range(6):""")
s+='''
# decimate + UV for the game mesh
bpy.ops.wm.open_mainfile(filepath=W+"/high_lab.blend")
ob=bpy.data.objects['Taco']; me=ob.data
while me.color_attributes: me.color_attributes.remove(me.color_attributes[0])
bpy.context.view_layer.objects.active=ob; ob.select_set(True)
tris=sum(len(p.vertices)-2 for p in me.polygons)
m=ob.modifiers.new('d','DECIMATE'); m.ratio=7900/tris; bpy.ops.object.modifier_apply(modifier=m.name)
me=ob.data
v=np.array([p.co for p in me.vertices]); mn=v.min(0); mx=v.max(0)
v=(v-[(mn[0]+mx[0])/2,(mn[1]+mx[1])/2,mn[2]])*(np.array([1.5,0.8,1.0])/(mx-mn))
me.vertices.foreach_set('co',v.ravel().astype(np.float32)); me.update()
bpy.ops.object.shade_smooth(); bpy.ops.object.shade_auto_smooth(angle=math.radians(40))
for mm in list(ob.modifiers): bpy.ops.object.modifier_apply(modifier=mm.name)
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.mesh.quads_convert_to_tris()
bpy.ops.uv.smart_project(angle_limit=math.radians(66),island_margin=0.004,margin_method='FRACTION')
bpy.ops.object.mode_set(mode='OBJECT')
me=ob.data; uv=me.uv_layers.active.data
T=np.array([[me.vertices[i].co for i in p.vertices] for p in me.polygons])
TN=np.array([[me.corner_normals[l].vector for l in p.loop_indices] for p in me.polygons])
TU=np.array([[uv[l].uv for l in p.loop_indices] for p in me.polygons])
np.savez(W+"/low.npz",P=T,N=TN,U=TU)
bpy.ops.wm.save_as_mainfile(filepath=W+"/low.blend")
print("TRIS",len(me.polygons))
'''
open('seg.py','w').write(s)
