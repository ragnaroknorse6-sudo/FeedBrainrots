s=open('seg.py').read()
s=s.replace("(1432,480),(1444,525),(1438,585),(1405,622),(1360,634)","(1448,470),(1464,525),(1456,598),(1418,636),(1360,638)")
s=s.replace("seed[topz&sauce&(ed>=13)]=True","""seed[topz&sauce&(ed>=13)]=True
q=np.stack([450+Y*1000,1050-1000*Z],1); eu=np.full(n,1e9); P_=np.array(U,float)
for i in range(1,len(P_)-1):
    a,b=P_[i],P_[i+1]; ab=b-a; t=np.clip((q-a)@ab/(ab@ab),0,1); eu=np.minimum(eu,np.linalg.norm(q-a-t[:,None]*ab,axis=1))
seed[eu<20]=False""")
open('seg.py','w').write(s)
f=open('final.py').read()
f=f.replace("ob.name=me.name='Taco'\n","""ob.name=me.name='Taco'
import mathutils
me.transform(mathutils.Matrix.Rotation(math.pi,4,'Z'))
""")
f=f.replace("(.75,.75,.82,1)","(.6,.6,.68,1)").replace("2.2)","2.0)")
open('final.py','w').write(f)
