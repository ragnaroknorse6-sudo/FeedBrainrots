import bpy, bmesh, math, heapq, numpy as np, random
from mathutils import Vector
from mathutils.bvhtree import BVHTree
W=r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/food/FOOD_ITEM_TACO_V02/hy3d/work"
bpy.ops.wm.open_mainfile(filepath=W+"/high.blend")
ob=bpy.data.objects['Taco']; me=ob.data
SHELL,LET,SAUCE,MEAT,FLOOR=range(5)
bm=bmesh.new(); bm.from_mesh(me); bmesh.ops.triangulate(bm,faces=bm.faces); bm.verts.ensure_lookup_table(); bm.faces.ensure_lookup_table(); bm.normal_update()
C=np.array([f.calc_center_median() for f in bm.faces]); N=np.array([f.normal for f in bm.faces]); n=len(C)
X,Y,Z=C[:,0],C[:,1],C[:,2]

def inpoly(px,py,poly):
    ins=np.zeros(len(px),bool); P=np.array(poly,float); j=len(P)-1
    for i in range(len(P)):
        xi,yi=P[i]; xj,yj=P[j]
        c=((yi>py)!=(yj>py))
        with np.errstate(divide='ignore',invalid='ignore'):
            ins^= c & (px < (xj-xi)*(py-yi)/(yj-yi)+xi)
        j=i
    return ins
# shell: outside the inner U seen from the ends (end render: u=450+Y*1000, v=1050-1000Z)
U=[(143,40),(148,170),(168,400),(182,600),(203,800),(228,905),(262,940),(330,953),(450,958),(570,953),(638,940),(672,905),(697,800),(718,600),(732,400),(752,170),(757,40)]
shell=~inpoly(450+Y*1000,1050-1000*Z,U) | (Z>1.02)&False
# top view: u=800+X*1000, v=450-Y*1000
tu,tv=800+X*1000,450-Y*1000
SA=[(175,330),(200,285),(245,268),(285,285),(302,325),(335,285),(390,265),(470,255),(540,260),(590,300),(615,370),(640,420),(665,420),(700,310),(750,260),(810,240),(860,260),(900,310),(930,380),(960,450),(990,440),(1010,370),(1035,300),(1070,258),(1110,255),(1150,275),(1180,320),(1215,287),(1245,300),(1270,330),(1290,300),(1320,270),(1370,268),(1400,300),(1415,350),(1422,430),(1448,470),(1464,525),(1456,598),(1418,636),(1360,638),(1315,615),(1296,560),(1292,505),(1270,540),(1230,572),(1190,575),(1150,540),(1125,480),(1102,410),(1087,397),(1072,440),(1052,530),(1022,590),(970,606),(920,592),(890,540),(860,470),(822,390),(792,380),(767,420),(740,500),(700,550),(640,570),(580,567),(545,530),(527,450),(502,380),(480,362),(465,385),(472,450),(462,530),(430,592),(380,626),(330,610),(297,560),(277,500),(272,560),(242,620),(200,627),(172,592),(160,530),(165,430),(170,370)]
HOLE=[(378,398),(402,400),(412,440),(398,485),(375,490),(365,450)]
FL=[(230,285),(360,272),(565,262),(590,245),(700,275),(745,262),(860,262),(880,278),(1000,252),(1030,265),(1180,265),(1240,272),(1370,275),(1385,330),(1400,420),(1400,590),(1375,628),(1240,632),(1200,642),(1030,655),(990,645),(860,630),(740,612),(700,628),(640,632),(575,655),(555,632),(380,638),(280,632),(235,620),(215,590),(215,330)]
def zb(y):
    u=450+y*1000
    v=np.interp(u,[150,200,260,345,440,545,650,700,750],[550,545,592,578,612,578,600,560,550])
    return (1050-v)/1000
top=Z>zb(Y)
sauce=inpoly(tu,tv,SA)&~inpoly(tu,tv,HOLE)&top&(N[:,2]>-0.6)
floor=(inpoly(tu,tv,FL)|inpoly(tu,tv,HOLE))&~sauce&top
lab=np.full(n,LET); lab[~top]=MEAT; lab[floor]=FLOOR; lab[sauce]=SAUCE; lab[shell]=SHELL

# adjacency + crease-aware cost
adj=[[] for _ in range(n)]
for e in bm.edges:
    if len(e.link_faces)==2:
        a,b=(f.index for f in e.link_faces)
        d=C[b]-C[a]; L=np.linalg.norm(d)
        ang=math.acos(max(-1,min(1,float(N[a]@N[b]))))
        conc=ang if float((N[b]-N[a])@d)<0 else 0.0
        cost=L*(0.05+25*conc*conc+2*conc)+conc*0.004
        adj[a].append((b,cost,L)); adj[b].append((a,cost,L))
# erode each region by a radius, then watershed back along grooves
band={SHELL:0.022,LET:0.016,SAUCE:0.016,MEAT:0.012,FLOOR:0.014}
dist=np.full(n,1e9); h=[]
for a in range(n):
    for b,c,L in adj[a]:
        if lab[b]!=lab[a] and L<dist[a]: dist[a]=L/2; heapq.heappush(h,(L/2,a,lab[a]))
while h:
    d,a,l=heapq.heappop(h)
    if d>dist[a] or d>0.03: continue
    for b,c,L in adj[a]:
        if lab[b]==l and d+L<dist[b]: dist[b]=d+L; heapq.heappush(h,(d+L,b,l))
seed=np.array([dist[i]>band[lab[i]] for i in range(n)])
# around the sauce outline let the grooves decide, not the painted polygon
def edged(poly):
    P=np.array(poly,float); d=np.full(n,1e9); q=np.stack([tu,tv],1)
    for i in range(len(P)):
        a,b=P[i-1],P[i]; ab=b-a; t=np.clip((q-a)@ab/(ab@ab),0,1); d=np.minimum(d,np.linalg.norm(q-a-t[:,None]*ab,axis=1))
    return d
ed=np.minimum(edged(SA),edged(HOLE))
topz=(Z>0.62)&~shell
seed[topz&(ed<34)&(lab!=SAUCE)]=False
seed[topz&(ed<13)]=False
seed[topz&sauce&(ed>=13)]=True
q=np.stack([450+Y*1000,1050-1000*Z],1); eu=np.full(n,1e9); P_=np.array(U,float)
for i in range(1,len(P_)-1):
    a,b=P_[i],P_[i+1]; ab=b-a; t=np.clip((q-a)@ab/(ab@ab),0,1); eu=np.minimum(eu,np.linalg.norm(q-a-t[:,None]*ab,axis=1))
seed[eu<20]=False
out=np.where(seed,lab,-1); h=[]
for a in np.nonzero(seed)[0]:
    for b,c,L in adj[a]:
        if out[b]<0: heapq.heappush(h,(c,int(b),int(out[a])))
while h:
    d,a,l=heapq.heappop(h)
    if out[a]>=0: continue
    out[a]=l
    for b,c,L in adj[a]:
        if out[b]<0: heapq.heappush(h,(d+c,b,l))
out=np.where(out<0,lab,out)
# drop tiny islands into the surrounding label
seen=np.zeros(n,bool)
for s in range(n):
    if seen[s]: continue
    comp=[s]; seen[s]=True; border=[]
    for a in comp:
        for b,c,L in adj[a]:
            if out[b]==out[s]:
                if not seen[b]: seen[b]=True; comp.append(b)
            else: border.append(out[b])
    if len(comp)<350 and border: out[comp]=np.bincount(border).argmax()
lab=out
spill=(lab==SAUCE)&~sauce&(ed>7)&(N[:,2]>-0.2)
lab[spill]=np.where(inpoly(tu,tv,FL),FLOOR,LET)[spill]
for it in range(6):
    new=lab.copy()
    for a in range(n):
        l=[lab[b] for b,c,L in adj[a]]
        if l and l.count(lab[a])<2:
            new[a]=max(set(l),key=l.count)
    lab=new
# smooth away voxel banding on the shell only (interior shell verts)
sv=[v for v in bm.verts if all(lab[f.index]==SHELL for f in v.link_faces)]
for it in range(12):
    bmesh.ops.smooth_vert(bm,verts=sv,factor=0.5,use_axis_x=True,use_axis_y=True,use_axis_z=True)
bm.normal_update()
# AO per high-res vertex
bvh=BVHTree.FromBMesh(bm); random.seed(1)
dirs=[]
while len(dirs)<40:
    v=Vector((random.uniform(-1,1),random.uniform(-1,1),random.uniform(-1,1)))
    if 0.1<v.length<=1: dirs.append(v.normalized())
ao=np.ones(len(bm.verts))
for i,v in enumerate(bm.verts):
    nv=v.normal; o=v.co+nv*0.003; hit=tot=0.0
    for d in dirs:
        w=d.dot(nv)
        if w<0: d=-d; w=-w
        tot+=w
        r=bvh.ray_cast(o,d,0.12)
        if r[0] is not None: hit+=w*(1-r[3]/0.12*0.5)
    ao[i]=1-hit/tot
C=np.array([f.calc_center_median() for f in bm.faces]); N=np.array([f.normal for f in bm.faces])
fao=np.array([np.mean([ao[v.index] for v in f.verts]) for f in bm.faces])
np.savez(W+"/high.npz",C=C,N=N,lab=lab,ao=fao)
bm.to_mesh(me); bm.free()
# label preview colours on high mesh
cols=np.array([(1,.57,.01,1),(.12,.6,.01,1),(.7,.01,0,1),(.16,.05,.01,1),(.45,.2,.03,1)])
ca=me.color_attributes.new('lab','FLOAT_COLOR','CORNER')
ca.data.foreach_set('color',np.repeat(cols[lab],3,axis=0).ravel())
bpy.ops.wm.save_as_mainfile(filepath=W+"/high_lab.blend")
s=bpy.context.scene; s.render.engine='BLENDER_WORKBENCH'; sh=s.display.shading; sh.light='STUDIO'; sh.color_type='VERTEX'; sh.show_cavity=True
s.view_settings.view_transform='Standard'
cam=bpy.data.cameras.new('c'); cam.type='ORTHO'; co=bpy.data.objects.new('c',cam); s.collection.objects.link(co); s.camera=co
for nm,d,sc_,w,hh in [('lab_top',(0,0,1),1.6,1600,900),('lab_end',(1,0,0),1.1,900,1100),('lab_q',(-1,-.8,.8),1.9,1100,900),('lab_q2',(1,.8,.8),1.9,1100,900)]:
    d=Vector(d).normalized(); cam.ortho_scale=sc_; co.location=Vector((0,0,.5))+d*5
    co.rotation_euler=(-d).to_track_quat('-Z','Y').to_euler() if abs(d.z)<.99 else (0,0,0)
    s.render.resolution_x=w; s.render.resolution_y=hh; s.render.filepath=f"{W}/{nm}.png"; bpy.ops.render.render(write_still=True)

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
