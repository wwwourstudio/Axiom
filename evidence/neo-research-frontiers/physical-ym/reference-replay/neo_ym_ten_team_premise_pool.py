"""One million distinct premise triples, ten groups of exactly 100k.
Only declarations in the local minimal reference closure are eligible.
No proof body is generated or claimed; finalists wait for compatible imports.
"""
import re,json,time
from pathlib import Path
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
basedir=root/'ym-reference'/'minimal-src'
notes=json.loads((root/'neo-ym-full-goal-notebooks.json').read_text())
goal=next(x for x in notes['notebooks'] if x['obligation']=='J.18')['localReferenceStatement']
def tok(s):return set(re.findall(r'[A-Za-z][A-Za-z0-9_]{2,}',s.lower()))
query=tok(goal+' projected conductance edge law crossing measure kernel vacuum stationary transfer uniform cell variance')
rows=[]
for f in sorted(basedir.glob('*.lean')):
    text=f.read_text()
    # Source location and declaration signature only. The replay worker will
    # verify that these source entries really import before any proof attempt.
    for m in re.finditer(r'(?m)^(theorem|lemma|def)\s+([\w.\u0080-\uffff]+)\b([\s\S]{0,1600}?)(?:[:]=\s*by|:=\s*\n)',text):
        sig=m[2]+' '+m[3];words=tok(sig+' '+f.name);match=words&query
        rows.append({'file':f.name,'name':m[2],'line':text.count('\n',0,m.start())+1,'sig':sig,'words':words,'coverage':len(match),'lexical':len(match)/(1+len(words))**0.35})
rows.sort(key=lambda x:x['lexical'],reverse=True)
pool=rows[:100]
assert len(pool)==100,(len(rows),len(pool))
sc=mx.array(np.stack([feature(x['sig']) for x in pool]))@MXW.T;mx.eval(sc);s=np.asarray(sc)
a=mx.array(np.array([x['lexical'] for x in pool],dtype=np.float32))
vec=np.array([[float(w in r['words']) for w in sorted(query)] for r in pool],dtype=np.float32);overlap=mx.array(vec@vec.T)
base=mx.arange(100000,dtype=mx.int32);j=base//100%100;k=base%100
out=[];start=time.monotonic()
for g in range(10):
    i=g*10+base//10000
    # Each team covers a disjoint first-premise block and reviews all three
    # members for source coverage and low redundant statement content.
    rank=a+0.05*mx.array(np.max(s,axis=1).astype(np.float32))
    val=rank[i]+rank[j]+rank[k]-0.2*(overlap[i,j]+overlap[i,k]+overlap[j,k])-1000*mx.where((i==j)|(i==k)|(j==k),1.,0.)
    w=mx.argmax(val);mx.eval(w);n=int(w.item());tri=(g*10+n//10000,n//100%100,n%100)
    out.append({'team':g+1,'candidatePlans':100000,'score':float(val[n].item()),'premises':[{k:v for k,v in pool[x].items() if k not in ('sig','words')} for x in tri],'status':'candidate_premises_waiting_compatibility'})
report={'checkpoint':CHECKPOINT,'target':'J.18','sourceDeclarationsIndexed':len(rows),'candidatePlans':1000000,'teams':10,'candidateSeconds':time.monotonic()-start,'finalists':out,'physicalObligationsVerified':0,'note':'Premise combinations, not actual independent proof agents or completed proofs. Reference import compatibility is being checked separately.'}
(root/'neo-ym-ten-team-premise-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'teams':10,'candidatePlans':1000000,'sourceDeclarationsIndexed':len(rows),'candidateSeconds':report['candidateSeconds'],'physicalObligationsVerified':0}))
