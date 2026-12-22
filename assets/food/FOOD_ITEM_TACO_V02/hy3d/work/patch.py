s=open('seg.py').read()
s=s.replace("seed=np.array([dist[i]>band[lab[i]] for i in range(n)])","""seed=np.array([dist[i]>band[lab[i]] for i in range(n)])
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
seed[topz&sauce&(ed>=13)]=True""")
s=s.replace("band={SHELL:0.014,","band={SHELL:0.022,")
s=s.replace("lab=out\n# smooth","""lab=out
for it in range(6):
    new=lab.copy()
    for a in range(n):
        l=[lab[b] for b,c,L in adj[a]]
        if l and l.count(lab[a])<2:
            new[a]=max(set(l),key=l.count)
    lab=new
# smooth""")
open('seg.py','w').write(s)
