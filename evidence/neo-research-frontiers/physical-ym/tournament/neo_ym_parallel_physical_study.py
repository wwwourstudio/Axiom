"""Two independent physical premise-study targets. Five million scored
premise triples per target, five different review policies over a common
one-million-triple pool. Inherit existing J.18 notebook and study results.
No source proof executed and no physical estimate declared proved.
"""
import re,zipfile,json,time
from pathlib import Path
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
z=zipfile.ZipFile(root/'ym-reference'/'conditional-archive.zip')
p='YM_Gap_CP120_B20_v001/'
notebooks=json.loads((root/'neo-ym-physical-frontier-fork.json').read_text())['notebooks']
prior=json.loads((root/'neo-ym-physical-study-ledger.json').read_text())
def tok(s):return set(re.findall(r'[A-Za-z][A-Za-z0-9_]{2,}',s.lower()))
targets=[next(n for n in notebooks if n['obligation']==q) for q in ['J.18','H.33']]
query=[tok(n['localReferenceStatement']+' '+n['topic']) for n in targets]
# Scope-specific terms are provided as goal context, not selected premises.
query[0]|=tok('ProjectedConductance Wilson transfer stationary vacuum kernel cut flow cell uniform largefield')
query[1]|=tok('eliminated complementary projection Wilson transfer Hamiltonian uniform coercivity blocking physical time')
indexes=[[],[]]
for name in z.namelist():
 if not(name.startswith(p) and name.count('/')==1 and name.endswith('.lean')):continue
 s=z.read(name).decode(errors='replace')
 for m in re.finditer(r'(?m)^(?:protected )?(?:theorem|lemma)\s+([\w.\u0080-\uffff]+)\b([\s\S]{0,2400}?)(?:[:]=\s*by|:=\s*\n)',s):
    decl=m[1];sig=(decl+' '+m[2]).strip();words=tok(sig+' '+name)
    for k,q in enumerate(query):
       match=words&q
       if len(match)<2:continue
       val=len(match)/(1+len(words))**0.35
       indexes[k].append({'file':name[len(p):],'name':decl,'line':s.count('\n',0,m.start())+1,'signature':sig,'tokens':words,'coverage':len(match),'lexical':val})
result=[]
arr=mx.arange(1000000,dtype=mx.int32);i=arr//10000;j=arr//100%100;k=arr%100
for kx,rows in enumerate(indexes):
 rows.sort(key=lambda x:x['lexical'],reverse=True);pool=rows[:100];assert len(pool)==100
 score=mx.array(np.stack([feature(x['signature']) for x in pool]))@MXW.T;mx.eval(score)
 a=np.asarray(score)
 lex=mx.array(np.array([r['lexical'] for r in pool],dtype=np.float32));model=mx.array(np.max(a,axis=1).astype(np.float32))
 words=sorted(query[kx]);v=np.array([[float(w in r['tokens']) for w in words] for r in pool],dtype=np.float32)
 overlap=mx.array(v@v.T)
 start=time.monotonic();finalists=[];seen=set()
 for round,(mw,pen) in enumerate([(0.03,0.1),(0.10,0.15),(0.15,0.2),(0.05,0.35),(0.20,0.3)]):
    rank=lex+mw*model
    total=rank[i]+rank[j]+rank[k]-pen*(overlap[i,j]+overlap[i,k]+overlap[j,k])-1000*mx.where((i==j)|(i==k)|(j==k),1.,0.)
    order=mx.argsort(-total)[:100];mx.eval(order)
    for ix in np.asarray(order):
       n=int(ix);tri=(n//10000,n//100%100,n%100);key=tuple(sorted(tri))
       if key in seen:continue
       seen.add(key);finalists.append({'policy':round+1,'candidateIndex':n,'score':float(total[n].item()),'premises':[{q:v for q,v in pool[x].items() if q not in ('tokens','signature')} for x in tri],'status':'unverified_retrieval'})
       if sum(r['policy']==round+1 for r in finalists)==2:break
 r={'target':targets[kx]['obligation'],'topic':targets[kx]['topic'],'sourceDeclarationsIndexed':len(rows),'newCandidateEvaluations':5000000,'totalCandidateEvaluations':6000000 if kx==0 else 5000000,'reviewPolicies':5,'seconds':time.monotonic()-start,'topTen':finalists,'inheritedPreviousCandidates':kx==0,'verifiedPhysicalObligations':0}
 result.append(r)
 print(json.dumps({q:r[q] for q in ['target','topic','sourceDeclarationsIndexed','newCandidateEvaluations','totalCandidateEvaluations','seconds','verifiedPhysicalObligations']}),flush=True)
report={'checkpoint':CHECKPOINT,'newCandidateEvaluations':10000000,'totalCandidateEvaluations':11000000,'targets':result,'note':'Five review policies score ordered premise triples; not unique mathematical proofs or autonomous agents. Physical Wilson estimates remain open.'}
(root/'neo-ym-parallel-physical-study-ledger.json').write_text(json.dumps(report,indent=2))
