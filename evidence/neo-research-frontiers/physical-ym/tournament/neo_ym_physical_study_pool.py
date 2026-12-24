"""One million premise-triple candidates for the actual Wilson conductance gap.
Search the verified-hash public archive, using declarations and statements
rather than theorem proofs. Frozen Neo action scores plus lexical coverage
rank candidates automatically. Not a training run or a proof.
"""
import re,zipfile,hashlib,json,time
from pathlib import Path
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
z=zipfile.ZipFile(root/'ym-reference'/'conditional-archive.zip')
p='YM_Gap_CP120_B20_v001/'
notebooks=json.loads((root/'neo-ym-physical-frontier-fork.json').read_text())['notebooks']
target=next(x for x in notebooks if x['obligation']=='J.18')
goal=target['localReferenceStatement']
# Only theorem/lemma signature up to the opening proof. Index actual archive
# source locations, not synthesized citations.
def tok(s):
    return set(re.findall(r'[A-Za-z][A-Za-z0-9_]{2,}',s.lower()))
query=tok(goal+' ProjectedConductance Wilson transfer stationary vacuum kernel cut flow cell uniform largefield')
rows=[]
for name in z.namelist():
    if not(name.startswith(p) and name.count('/')==1 and name.endswith('.lean')):continue
    data=z.read(name).decode(errors='replace')
    for m in re.finditer(r'(?m)^(?:protected )?(?:theorem|lemma)\s+([\w.\u0080-\uffff]+)\b([\s\S]{0,2400}?)(?:[:]=\s*by|:=\s*\n)',data):
        decl=m.group(1); signature=(decl+' '+m.group(2)).strip()
        words=tok(signature+' '+name)
        common=words & query
        if len(common)<2:continue
        # Index scoring uses only semantic anchors in the requested target
        # and small length normalization; no proof body is extracted.
        sim=len(common)/(1+len(words))**0.35
        rows.append({'file':name[len(p):],'name':decl,'line':data.count('\n',0,m.start())+1,'signature':signature,'tokens':words,'coverage':len(common),'lexical':sim})
rows.sort(key=lambda r:r['lexical'],reverse=True)
pool=rows[:100]
assert len(pool)==100,len(pool)
scores=mx.array(np.stack([feature(r['signature']) for r in pool]))@MXW.T
mx.eval(scores); a=np.asarray(scores)
# Project each premise to the frozen model's best available retrieval, order,
# algebra or simplifier action. It does not invent novel theorem statements.
for i,r in enumerate(pool):
    r['actionScore']=float(np.max(a[i]))
    r['actionIndex']=int(np.argmax(a[i]))
    r['score']=r['lexical']+0.05*r['actionScore']
# 100^3 ordered triples, one million candidate premise combinations.
# Complementary coverage and distinct-premise review are deterministic.
start=time.monotonic()
base=mx.arange(1000000,dtype=mx.int32)
i=(base//10000)%100;j=(base//100)%100;k=base%100
arr=mx.array(np.array([r['score'] for r in pool],dtype=np.float32))
terms=sorted(query)
vectors=np.array([[float(t in r['tokens']) for t in terms] for r in pool],dtype=np.float32)
# Coverage pairwise overlap penalizes duplicate/redundant premises without
# allocating a million large feature tensors.
overlap=mx.array(vectors@vectors.T)
rank=arr[i]+arr[j]+arr[k]-0.20*(overlap[i,j]+overlap[i,k]+overlap[j,k])
rank=rank-1000*mx.where((i==j)|(i==k)|(j==k),1.,0.)
order=mx.argsort(-rank)[:120];mx.eval(order)
top=[];seen=set()
for x in np.asarray(order):
    ix=int(x);tri=(ix//10000%100,ix//100%100,ix%100)
    key=tuple(sorted(tri))
    if key in seen:continue
    seen.add(key)
    rr=[{l:v for l,v in pool[t].items() if l not in ('tokens','signature')} for t in tri]
    top.append({'rank':len(top)+1,'candidateIndex':ix,'score':float(rank[ix].item()),'premises':rr,'status':'candidate_retrieval_only'})
    if len(top)==10:break
report={'checkpoint':CHECKPOINT,'target':target['obligation'],'targetTitle':target['topic'],'candidatePremisesIndexed':len(rows),'poolSize':len(pool),'candidateTriplesEvaluated':1000000,'studySeconds':time.monotonic()-start,'topTen':top,'warning':'Statement-only source retrieval and learned action ranking. Candidate combinations have not been elaborated into proof terms; actual Wilson all-cut estimate remains unproved.'}
(root/'neo-ym-physical-study-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report),flush=True)
