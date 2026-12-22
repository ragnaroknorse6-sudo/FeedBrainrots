import bpy, bmesh, math, sys, random
import numpy as np
from mathutils import Vector
S=r"C:/Users/Krishive/AppData/Local/Temp/claude/s/868729464110/scratchpad"
ROOT=r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/food"
NAME=sys.argv[-1]
KEY,H={'GoldenBurger':('GOLDEN_BURGER',1.3),'IceCream':('ICE_CREAM',2.0),'HotSauce':('HOT_SAUCE',1.8),'BreadCrumb':('BREAD_CRUMB',0.8)}[NAME]
OUT=f"{ROOT}/FOOD_ITEM_{KEY}_V01"
D=np.load(f"{S}/{KEY}.npz"); PH=D['front'].shape[0]; s=H/PH
random.seed(3)
bpy.ops.wm.read_factory_settings(use_empty=True)
V=[];F=[];T=[]   # verts (px units), faces, face tag
def add(vs,fs,tag):
    n=len(V); V.extend(vs)
    for f in fs: F.append([n+i for i in f]); T.append(tag)
def lathe(prof,seg,tag,fn=None,phase=0.0):
    vs=[]
    for r,z in prof:
        for i in range(seg):
            a=2*math.pi*(i+phase)/seg   # angle 0 = front (-Y)
            rr,zz=(fn(a,r,z) if fn else (r,z))
            vs.append((rr*math.sin(a),-rr*math.cos(a),zz))
    fs=[]
    for k in range(len(prof)-1):
        for i in range(seg):
            j=(i+1)%seg
            fs.append((k*seg+i,k*seg+j,(k+1)*seg+j,(k+1)*seg+i))
    fs.append(tuple(range(seg))[::-1]); fs.append(tuple((len(prof)-1)*seg+i for i in range(seg)))
    add(vs,fs,tag)
def blob(c,rx,ry,rz,tag,u=8,v=5,rot=None):
    vs=[];fs=[]
    for k in range(v+1):
        p=math.pi*(k/v)-math.pi/2
        p=max(min(p,1.45),-1.45)
        for i in range(u):
            a=2*math.pi*i/u
            q=Vector((rx*math.cos(p)*math.cos(a),ry*math.cos(p)*math.sin(a),rz*math.sin(p)))
            if rot: q=rot@q
            vs.append(tuple(Vector(c)+q))
    for k in range(v):
        for i in range(u):
            j=(i+1)%u; fs.append((k*u+i,k*u+j,(k+1)*u+j,(k+1)*u+i))
    fs.append(tuple(range(u))[::-1]); fs.append(tuple(v*u+i for i in range(u)))
    add(vs,fs,tag)
def tube(pts,radii,seg,tag):
    vs=[]
    for k,p in enumerate(pts):
        p=Vector(p); t=(Vector(pts[min(k+1,len(pts)-1)])-Vector(pts[max(k-1,0)])).normalized()
        a=t.orthogonal().normalized() if k==0 else (a-t*a.dot(t)).normalized(); b=t.cross(a)
        for i in range(seg):
            g=2*math.pi*i/seg; vs.append(tuple(p+(a*math.cos(g)+b*math.sin(g))*radii[k]))
    fs=[(k*seg+i,k*seg+(i+1)%seg,(k+1)*seg+(i+1)%seg,(k+1)*seg+i) for k in range(len(pts)-1) for i in range(seg)]
    fs.append(tuple(range(seg))[::-1]); fs.append(tuple((len(pts)-1)*seg+i for i in range(seg)))
    add(vs,fs,tag)

if NAME=='GoldenBurger':
    lathe([(68,0),(88,4),(97,13),(99,27),(95,40),(84,50)],40,'bunb')
    def cheese(z0,droop,R,off,tag,lift):
        seg=64;rin=92
        def edge(a):
            d=((a-off)%(math.pi/2))-math.pi/4
            return R*math.cos(math.pi/4)/math.cos(d)
        vs=[];rings=6
        for side in (0,1):
            for k in range(1,rings+1):
                for i in range(seg):
                    a=2*math.pi*i/seg; e=edge(a); r=e*[0,.4,.68,.78,.86,.93,1][k]
                    o=min(1,max(0,(r-rin)/(R-rin)))
                    z=z0-droop*o**0.8-(7 if side else 0)
                    r2=min(r,rin+(r-rin)*0.92) if r>rin else r
                    vs.append((r2*math.sin(a),-r2*math.cos(a),z))
        fs=[]
        n=rings*seg
        for side in (0,1):
            b=side*n
            for k in range(rings-1):
                for i in range(seg):
                    j=(i+1)%seg; q=(b+k*seg+i,b+(k+1)*seg+i,b+(k+1)*seg+j,b+k*seg+j)
                    fs.append(q[::-1] if not side else q)
            cap=tuple(b+i for i in range(seg)); fs.append(cap if not side else cap[::-1])
        for i in range(seg):
            j=(i+1)%seg; o=(rings-1)*seg
            fs.append((o+i,n+o+i,n+o+j,o+j)[::-1])
        add(vs,fs,tag)
    cheese(55,29,123,math.pi/4,'cheese',0)
    def pn(a,r,z):
        return r+3.2*math.sin(a*13+z*.7)*math.sin(z*.45+a*5)+random.uniform(-2,2),z+random.uniform(-1.2,1.2)
    lathe([(86,52),(100,57),(106,66),(106,76),(100,85),(88,90)],48,'patty',pn)
    cheese(96,27,126,0.0,'cheese',0)
    lathe([(92,93),(101,96),(103,105),(98,111),(80,113)],40,'tomato')
    # wavy lettuce
    seg=96;vs=[]
    prof=[(70,112,0),(100,117,.6),(115,120,1),(117,116,1),(100,108,.6),(70,106,0)]
    for r,z,w in prof:
        for i in range(seg):
            a=2*math.pi*i/seg; wv=math.sin(a*15)+0.25*math.sin(a*7+1)
            rr=r+w*4*math.sin(a*15+1.3); vs.append((rr*math.sin(a),-rr*math.cos(a),z+w*7*wv))
    fs=[(k*seg+i,k*seg+(i+1)%seg,(k+1)*seg+(i+1)%seg,(k+1)*seg+i) for k in range(len(prof)-1) for i in range(seg)]
    add(vs,fs,'lettuce')
    lathe([(86,115),(100,121),(105,136),(103,153),(96,169),(83,184),(64,197),(40,205),(18,208)],40,'bunt')

elif NAME=='IceCream':
    lathe([(27,0),(30,3),(39,72)],12,'cone')
    lathe([(37,71),(42,73),(42,80),(38,82)],12,'cone')
    lathe([(40,81),(46,84),(50,108),(55,110),(55,121),(50,123),(42,120)],12,'cone')
    def tier(z0,z1,rm,ph,cx):
        def fn(a,r,z):
            k=1+0.085*math.sin(4*a+(z-z0)*0.16+ph)
            return r*k, z+5*math.sin(a+ph)*(r/rm)+2*math.sin(3*a+ph)
        h=z1-z0
        lathe([(rm*f,z0+h*g) for f,g in [(.55,0),(.9,.04),(1.04,.22),(.98,.45),(.82,.66),(.58,.82),(.34,.92),(.12,1.0)]],40,'cream',fn)
    tier(117,160,56,0,0); tier(148,190,47,2.0,0); tier(178,214,35,4.0,0)
    tube([(3,0,205),(-3,0,216),(-10,0,225),(-12,0,234),(-8,0,241)],[20,15,10,5,1],14,'cream')
    blob((10,-4,222),13,13,12.5,'cherry',16,10)
    tube([(10,-4,232),(12,-4,240),(16,-4,246),(22,-4,248)],[2,1.8,1.7,1.7],7,'stem')
    # sprinkles on the cream surface
    bm=bmesh.new(); vv=[bm.verts.new(v) for v in V]
    faces=[]
    for f,t in zip(F,T):
        if t=='cream':
            try: faces.append(bm.faces.new([vv[i] for i in f]))
            except ValueError: pass
    bm.normal_update()
    from mathutils.bvhtree import BVHTree
    bvh=BVHTree.FromBMesh(bm)
    cols=['sp_r','sp_y','sp_b']
    n=0
    for z in (130,143,163,173,194,203):
        cnt=6 if z<185 else 4
        for i in range(cnt):
            a=2*math.pi*(i+random.random()*.5+(z%7)/7)/cnt
            d=Vector((math.sin(a),-math.cos(a),0)); zz=z+random.uniform(-3,3)
            hit=bvh.ray_cast(Vector((0,0,zz))+d*120,-d)
            if hit[0] is None: continue
            p,nr=hit[0],hit[1]
            if nr.dot(d)<0: nr=-nr
            t=nr.orthogonal().normalized(); t=(Vector((0,0,1)).cross(nr).normalized()*math.cos(u:=random.uniform(-1,1))+nr.cross(Vector((0,0,1)).cross(nr)).normalized()*math.sin(u))
            c=p+nr*1.0
            tube([c-t*5,c-t*3.5,c+t*3.5,c+t*5],[1,2.3,2.3,1],6,cols[n%3]); n+=1
    bm.free()

elif NAME=='HotSauce':
    lathe([(38,0),(46,6),(46,9)],8,'body',phase=.5)
    lathe([(49,8),(49,27)],8,'body',phase=.5)
    lathe([(46,26),(46,105)],8,'body',phase=.5)
    lathe([(49,104),(49,119)],8,'body',phase=.5)
    lathe([(46,118),(42,126),(30,140),(24,150),(23,166)],8,'body',phase=.5)
    lathe([(23,164),(28,168),(28,172),(23,174),(23,180)],24,'neck')
    lathe([(25,178),(27,181),(27,199),(25,201)],48,'cap',lambda a,r,z:(r-(1.6 if int(round(a/(2*math.pi)*48))%2 else 0),z))
    lathe([(21,200),(21,206),(18,207),(17,209),(10,228)],24,'cap')
    lathe([(8,227),(8,230),(4.5,246),(3,249)],16,'tip')
    for z in (17.5,112):
        for i in range(8):
            a=2*math.pi*i/8
            for t in (-10,10):
                ap=49*math.cos(math.pi/8)
                p=(ap*math.sin(a)+t*math.cos(a),-ap*math.cos(a)+t*math.sin(a),z)
                blob(p,3.6,3.6,3.6,'rivet',8,4)

else:  # BreadCrumb
    m=D['front_m']; h,w=m.shape
    ys,xs=np.nonzero(m); cx,cy=w/2,h/2
    pts=[]
    for i in range(240):
        a=2*math.pi*i/240; dx,dz=math.sin(a),-math.cos(a); r=0
        while True:
            x=int(cx+dx*(r+1)); y=int(cy-dz*(r+1))
            if not(0<=x<w and 0<=y<h) or not m[y,x]: break
            r+=1
        pts.append((dx*r,dz*r+(h-cy)))
    def rdp(p,e):
        a,b=np.array(p[0]),np.array(p[-1]); ab=b-a
        d=[abs(ab[0]*(q[1]-a[1])-ab[1]*(q[0]-a[0]))/(np.linalg.norm(ab)+1e-9) for q in p]
        i=int(np.argmax(d))
        return rdp(p[:i+1],e)[:-1]+rdp(p[i:],e) if d[i]>e else [p[0],p[-1]]
    P=rdp(pts[:121],2.6)[:-1]+rdp(pts[120:]+pts[:1],2.6)[:-1]
    n=len(P); C=(0,h*0.5); Dp=128
    rings=[(.22,-.56,5),(.55,-.50,5),(.80,-.50,2),(.87,-.50,1),(.99,-.36,2),(1.02,-.05,3),(1.0,.36,2),(.87,.50,1),(.80,.50,2),(.55,.50,5),(.22,.56,5)]
    vs=[]
    for f,y,j in rings:
        for x,z in P:
            vs.append((C[0]+(x-C[0])*f+random.uniform(-j,j)*.5,y*Dp+random.uniform(-j,j)*(.4 if abs(y)>.4 else 1),max(0,C[1]+(z-C[1])*f)))
    fs=[(k*n+i,(k+1)*n+i,(k+1)*n+(i+1)%n,k*n+(i+1)%n) for k in range(len(rings)-1) for i in range(n)]
    a=len(vs); vs.append((C[0],-.54*Dp,C[1])); vs.append((C[0],.54*Dp,C[1]))
    for i in range(n):
        j=(i+1)%n; fs.append((a,i,j)); o=(len(rings)-1)*n; fs.append((a+1,o+j,o+i))
    n0=len(F); add(vs,fs,'bread')
    for q in range(n0,len(F)):
        k=(q-n0)//n
        if q-n0 < (len(rings)-1)*n: T[q]='breadf' if k<=3 else 'breadb' if k>=6 else 'bread'
        else: T[q]='breadf' if (q-n0-(len(rings)-1)*n)%2==0 else 'breadb'
    for x,z,r in [(97,8,10),(125,7,7)]:
        vs=[];
        blob((x,-30,z*.0+r*.75),r,r*.85,r*.75,'crumb',6,4)

# ---- mesh
me=bpy.data.meshes.new(NAME); me.from_pydata([(x*s,y*s,z*s) for x,y,z in V],[],F); me.update()
ob=bpy.data.objects.new(NAME,me); bpy.context.scene.collection.objects.link(ob)
tags=sorted(set(T)); att=me.attributes.new('tag','INT','FACE')
att.data.foreach_set('value',[tags.index(t) for t in T])
bm=bmesh.new(); bm.from_mesh(me); bmesh.ops.recalc_face_normals(bm,faces=bm.faces)
bmesh.ops.triangulate(bm,faces=bm.faces); bm.to_mesh(me); bm.free()
zmin=min(v.co.z for v in me.vertices); zmax=max(v.co.z for v in me.vertices)
for v in me.vertices: v.co.z=(v.co.z-zmin)*H/(zmax-zmin)
for p in me.polygons: p.use_smooth=True
me.set_sharp_from_angle(angle=math.radians(20 if NAME in('BreadCrumb','HotSauce','IceCream') else 45))
if NAME=='IceCream':
    tg=[d.value for d in me.attributes['tag'].data]
bpy.context.view_layer.objects.active=ob; ob.select_set(True)
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=math.radians(66),island_margin=0.004)
bpy.ops.object.mode_set(mode='OBJECT')
me=ob.data

# ---- texture bake
def smp(view,col,row):
    a=D[view].astype(float); h,w=a.shape[:2]
    col=np.clip(col,0,w-1.001); row=np.clip(row,0,h-1.001)
    c=col.astype(int); r=row.astype(int); fc=(col-c)[:,None]; fr=(row-r)[:,None]
    return (a[r,c]*(1-fc)*(1-fr)+a[r,c+1]*fc*(1-fr)+a[r+1,c]*(1-fc)*fr+a[r+1,c+1]*fc*fr)
def front(x,z,view='front'):
    h,w=D[view].shape[:2]; return smp(view,w/2+x,h-z-0.5)
def tri(th,A): return np.abs(((th-A)%(4*A))-2*A)-A
def hx(v): return np.array([int(v[i:i+2],16) for i in (0,2,4)],float)
def mix(a,b,t):
    t=np.clip(t,0,1)[:,None]; return a*(1-t)+b*t
def sm(x,a,b):
    t=np.clip((x-a)/(b-a),0,1); return t*t*(3-2*t)
def noise(x,y,z,f):
    return np.sin(x*f+1.7*np.sin(y*f*1.3))*np.sin(z*f*1.1+1.3*np.sin(x*f*.7))*np.sin(y*f*.9+z*f*.5)
def color(tag,P,N):
    x,y,z=P.T; nx,ny,nz=N; k=len(x)
    r=np.hypot(x,y); th=np.arctan2(x,-y); fth=math.atan2(nx,-ny)
    one=np.ones((k,1))
    light=max(0,nz)
    if tag=='bunt':
        a=tri(th,math.radians(45)); c=front(r*np.sin(a),np.clip(z,132,207))
        h,w=D['top'].shape[:2]; t=smp('top',w/2+x*.90,h/2-y*.90)
        return mix(c,t,sm(z,183,199))
    if tag=='bunb':
        if nz<-.7:
            h,w=D['bottom'].shape[:2]; return smp('bottom',w/2+x*.95,h/2+y*.95)
        c=mix(one*hx('B97418'),hx('E9AC38'),sm(z,3,22))
        c=mix(c,hx('F6CB62'),sm(z,30,46))
        return mix(c,hx('FFE29A'),sm(noise(x,y,z,.09),.4,.8)*.45)
    if tag=='patty':
        c=mix(one*hx('6E3820'),hx('8A4A28'),sm(z,56,84))
        c=mix(c,hx('BC7A48'),sm(noise(x,y,z,.23),.18,.34))
        c=mix(c,hx('4A2010'),sm(noise(x+31,y+17,z+5,.19),.22,.38))
        return mix(c,hx('D89A64'),sm(noise(x+7,y+53,z+11,.3),.5,.65)*.8)
    if tag=='cheese':
        c=mix(one*hx('F2B529'),hx('FFDD55'),sm(r,55,110))
        c=mix(c,hx('E59A17'),sm(-z,-60,-30)*(z<60)*.5+(.45 if nz<.3 else 0)*np.ones(k))
        return mix(c,hx('FFF0A0'),sm(noise(x,y,z,.11),.45,.8)*.6)
    if tag=='tomato':
        c=mix(one*hx('C9301F'),hx('F25A3C'),sm(z,95,108))
        return mix(c,hx('FF8A66'),sm(noise(x,y,z,.16),.4,.75)*.7)
    if tag=='lettuce':
        c=mix(one*hx('4F8F22'),hx('A9D64A'),sm(r,92,114))
        c=mix(c,hx('D2EE80'),sm(noise(x,y,z,.13),.35,.8)*.55)
        return mix(c,hx('3C6E1A'),(1-sm(nz,-.6,.4))*np.ones(k)*.5)
    if tag=='cone':
        if nz>.6: return mix(one*hx('E0A55A'),hx('F0BE74'),sm(noise(x,y,z,.2),0,.6))
        if nz<-.8:
            h,w=D['bottom'].shape[:2]; return smp('bottom',w/2+x*1.3,h/2+y*1.3)
        a=tri(th,math.radians(45)); c=front(r*np.sin(a),np.clip(z,4,116))
        if z.mean()>81:
            c=mix(one*hx('D9A055'),hx('EDBE72'),sm(z,82,108))
            c=mix(c,hx('F6D08C'),sm(z,109,112)); c=mix(c,hx('9A6428'),1-sm(np.abs(z-108.5),.8,2))
            u=((np.degrees(th)+15)%30-15)*math.pi/180*r; d=np.hypot(u,z-96)
            c=mix(c,hx('9A6428'),1-sm(np.abs(d-6),.7,2)); c=mix(c,hx('F8D595'),1-sm(np.hypot(u+1.5,z-98),1.5,4))
        return c*(1.0 if abs((math.degrees(fth)%60)-30)<16 else .95)
    if tag=='cream':
        u=(th/(2*math.pi)*2+(z-118)/52+.02*np.sin(th*4))%1
        pal=[hx('7FD3DE'),hx('FBF1E2'),hx('F2A2B8'),hx('FBF1E2')]
        sh=[hx('55B4C6'),hx('E2CFC0'),hx('D9788F'),hx('E2CFC0')]
        i=(u*4).astype(int)%4; f=(u*4)%1
        c=np.array(pal)[i]; d=np.array(sh)[i]
        groove=np.sin(4*th+(z-117)*.16)
        c=mix(c,d,sm(-groove,.3,1)*.7+sm(np.abs(f-.5),.38,.5)*.55)
        c=mix(c,d,np.full(k,max(0,-nz+.15)))
        return mix(c,hx('FFFFFF'),sm(f,.18,.28)*(1-sm(f,.3,.4))*.45)
    if tag.startswith('sp_'):
        b=hx({'sp_r':'D84A6A','sp_y':'F6D253','sp_b':'2FA9BF'}[tag]); return one*(b*(.8+.25*max(0,nz+.4)))
    if tag=='cherry':
        c=mix(one*hx('A8122A'),hx('E63248'),sm(z,212,230))
        d=np.sqrt((x-5)**2+(y+15)**2+(z-227)**2); return mix(c,hx('FFC0C4'),1-sm(d,3,7))
    if tag=='stem': return mix(one*hx('6B3A1C'),hx('A0672F'),np.full(k,light+.2))
    if tag=='body':
        if nz<-.8:
            h,w=D['bottom'].shape[:2]; return smp('bottom',w/2+x*1.2,h/2+y*1.2)
        a=tri(th,math.radians(45))
        back=front(r*np.sin(a),z,'back')
        if abs(fth)<math.radians(70): return front(np.clip(x*np.where(z<100,1.18,1.0),-43,43),z)
        return back
    if tag=='rivet':
        d=np.hypot(x-np.round(x),0)
        return mix(one*hx('B52A1C'),hx('F0705A'),np.full(k,.25+.6*nz))
    if tag in('neck','tip'):
        a=tri(th,math.radians(45)); return front(r*np.sin(a),np.clip(z,166 if tag=='neck' else 230,179 if tag=='neck' else 246))
    if tag=='cap':
        a=tri(th,math.radians(45)); c=front(r*np.sin(a),np.clip(z,181,224))
        if nz>.8: return mix(one*hx('F0B92E'),hx('FFD85A'),sm(r,8,20))
        return c
    if tag=='crumb':
        c=hx('E3AE66') if nz>.3 else hx('C4853F') if nz>-.3 else hx('9C6330'); return one*c
    if tag=='breadf': return front(x,z)
    if tag=='breadb': return front(-x,z,'back')
    if tag=='bread':
        h,w=D['left'].shape[:2]; side=smp('left',w/2-y*(1 if nx<0 else -1),h-z-.5)
        h2,w2=D['top'].shape[:2]; top=smp('top',w2/2+x*.97,h2*.45-y*.8)
        return top if nz>.6 else side
    return one*np.array([255,0,255.])
TS=1024
img=np.zeros((TS,TS,3)); M=np.zeros((TS,TS),bool)
uv=me.uv_layers.active.data
tg=[d.value for d in me.attributes['tag'].data]
for p in me.polygons:
    q=np.array([uv[i].uv[:] for i in p.loop_indices])*TS-0.5
    P=np.array([me.vertices[i].co[:] for i in p.vertices])/s
    x0,y0=np.maximum(np.floor(q.min(0)-1).astype(int),0); x1,y1=np.minimum(np.ceil(q.max(0)+1).astype(int),TS-1)
    d=(q[1,1]-q[2,1])*(q[0,0]-q[2,0])+(q[2,0]-q[1,0])*(q[0,1]-q[2,1])
    if abs(d)<1e-9 or x1<x0 or y1<y0: continue
    xs,ys=np.meshgrid(np.arange(x0,x1+1),np.arange(y0,y1+1))
    a=((q[1,1]-q[2,1])*(xs-q[2,0])+(q[2,0]-q[1,0])*(ys-q[2,1]))/d
    b=((q[2,1]-q[0,1])*(xs-q[2,0])+(q[0,0]-q[2,0])*(ys-q[2,1]))/d
    W=np.stack([a,b,1-a-b],-1)
    edges=[np.linalg.norm(q[1]-q[2]),np.linalg.norm(q[2]-q[0]),np.linalg.norm(q[0]-q[1])]
    alt=abs(d)/np.array(edges)
    dist=(W*alt).min(-1)
    m=(dist>=-1.2)&((dist>=0)|~M[ys,xs])
    if not m.any(): continue
    img[ys[m],xs[m]]=color(tags[tg[p.index]],W[m]@P,tuple(p.normal)); M[ys[m],xs[m]]=True
for _ in range(10):
    for ax,sh in ((0,1),(0,-1),(1,1),(1,-1)):
        nm=np.roll(M,sh,ax)&~M; img[nm]=np.roll(img,sh,ax)[nm]; M|=nm
im=bpy.data.images.new(NAME+'_Color',TS,TS,alpha=True)
rgba=np.ones((TS,TS,4),np.float32); rgba[...,:3]=np.clip(img/255,0,1)
im.pixels.foreach_set(rgba.ravel()); im.filepath_raw=f"{OUT}/{NAME}_Color.png"; im.file_format='PNG'; im.save()
bpy.data.images.remove(im)
im=bpy.data.images.load(f"{OUT}/{NAME}_Color.png"); im.pack()
mt=bpy.data.materials.new(NAME); mt.use_nodes=True; nt=mt.node_tree
b=nt.nodes['Principled BSDF']; t=nt.nodes.new('ShaderNodeTexImage'); t.image=im
nt.links.new(t.outputs['Color'],b.inputs['Base Color']); b.inputs['Roughness'].default_value=0.45
b.inputs['Specular IOR Level'].default_value=0.25
me.materials.append(mt); me.attributes.remove(me.attributes['tag'])
bpy.ops.wm.save_as_mainfile(filepath=f"{OUT}/{NAME}.blend")
g={'NAME':NAME,'OUT':OUT}
exec(open(r"C:/Users/Krishive/.claude/skills/blender-creature/scripts/export_roblox_fbx.py").read(),g)
import shutil,os
os.makedirs(ROOT+"/bulk_import",exist_ok=True); shutil.copy(f"{OUT}/{NAME}.fbx",ROOT+"/bulk_import/")
print("FINAL",NAME,"tris",len(me.polygons),"dims",[round(v,3) for v in ob.dimensions],"minz",round(min(v.co.z for v in me.vertices),4))
# renders
sc=bpy.context.scene
sc.render.engine='BLENDER_EEVEE'; sc.view_settings.view_transform='Standard'
w=bpy.data.worlds.new('w'); sc.world=w; w.use_nodes=True
bg=w.node_tree.nodes['Background']; bg.inputs[0].default_value=(.8,.8,.82,1); bg.inputs[1].default_value=0.85
l=bpy.data.lights.new('s','SUN'); l.energy=1.1; l.angle=.4; o=bpy.data.objects.new('s',l); sc.collection.objects.link(o)
o.rotation_euler=(-Vector((-.4,-.7,.8)).normalized()).to_track_quat('-Z','Y').to_euler()
sc.render.film_transparent=True
cam=bpy.data.cameras.new('c'); cam.type='ORTHO'; co=bpy.data.objects.new('c',cam); sc.collection.objects.link(co); sc.camera=co
sc.render.resolution_x=sc.render.resolution_y=700
def az(a,e): a=math.radians(a); e=math.radians(e); return (-math.sin(a)*math.cos(e),-math.cos(a)*math.cos(e),math.sin(e))
for nm,d in [('front',az(0,0)),('tq',az(-35,22)),('tqb',az(145,22)),('side',az(90,0)),('top',(0,0,1))]:
    d=Vector(d).normalized(); cam.ortho_scale=max(H,ob.dimensions.x)*1.3; co.location=Vector((0,0,H/2))+d*8
    co.rotation_euler=(-d).to_track_quat('-Z','Y').to_euler() if d.z<.99 else (0,0,0)
    sc.render.filepath=f"{S}/r_{NAME}_{nm}.png"; bpy.ops.render.render(write_still=True)
# reimport check
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=f"{OUT}/{NAME}.fbx")
o=[o for o in bpy.data.objects if o.type=='MESH']; bpy.context.view_layer.update()
print("REIMPORT",len(o),tuple(round(v,5) for v in o[0].dimensions),tuple(round(v,3) for v in o[0].scale),[i.size[:] for i in bpy.data.images])
