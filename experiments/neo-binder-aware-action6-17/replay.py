"""Replay exact isolated action6/17 candidate; no shared checkpoint writes.
Pass the pinned Axiom sources and base checkpoint explicitly. CPU NumPy only.
No Lean theorem is accepted by this numerical replay: run the native proof files.
"""
import argparse, ast, base64, hashlib, io, json, math, pathlib, re
import numpy as np
from binder_adapter import normalize, parse
H=lambda b:hashlib.sha256(b).hexdigest()
def git_blob(b):return hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()
def read_checkpoint(p):
    b=p.read_bytes()
    return base64.b64decode(b) if p.name.endswith(".b64") else b
def main():
    p=argparse.ArgumentParser()
    for name in ('feature','actions','base'):p.add_argument('--'+name,type=pathlib.Path,required=True)
    args=p.parse_args()
    here=pathlib.Path(__file__).parent
    feature=args.feature.read_bytes(); old=args.actions.read_bytes(); base_raw=read_checkpoint(args.base)
    assert git_blob(feature)=='ecf03360b5289182a6da723b78a3f7f4098f7259'
    assert git_blob(old)=='f4c7988e1c8d9ca3db0f06ed59552a13ac5f9141'
    assert H(base_raw)=='f44abf5f5316212319b29ec4b4dd5a94c5402cb421235d035180d81ddb1373e9'
    oldtree=ast.parse(old.decode())
    first=ast.literal_eval(next(n for n in oldtree.body if isinstance(n,ast.Assign) and any(isinstance(k,ast.Name) and k.id=='actions' for k in n.targets)).value)
    env={'spec':{'actions':first},'np':np,'math':math,'re':re}
    tree=ast.parse(feature.decode())
    nodes=[n for n in tree.body if (isinstance(n,ast.Assign) and any(isinstance(k,ast.Name) and k.id in {'names','actions','pre','samples'} for k in n.targets)) or (isinstance(n,ast.FunctionDef) and n.name in {'goal','oldfeat','abstract','feat'})]
    exec(compile(ast.Module(body=nodes,type_ignores=[]),'pinned-definitions-only','exec'),env)
    F=env['feat']; w0=np.load(io.BytesIO(base_raw),allow_pickle=False)['weights']; assert H(w0.tobytes())=='1b75fbd6af020e0920b67a360ea20ded03379dba42b2d648851a69c746fcabd9'
    m=json.loads((here/'manifest.json').read_text())
    train=m['train100']; held=m['held100']; retake=m['priorRetakes']
    native=json.loads((here/'prior-label-pool.json').read_text())
    assert native['filesChecked']==native['verifiedFiles']==2 and sum(j['axiomAudits'] for j in native['jobs'])==100
    for j in native['jobs']:assert H((here/j['file']).read_bytes())==j['sourceSHA256']
    x=np.array([F(normalize(r['statement']),r['n']) for r in train]); y=np.array([r['label'] for r in train]); w=w0.copy()
    for _ in range(6):
        z=x@w; z-=z.max(axis=1,keepdims=True); prob=np.exp(z); prob/=prob.sum(axis=1,keepdims=True); prob[np.arange(len(x)),y]-=1; w-=.35*(x.T@prob/len(x)+.0001*w)
    actual_raw=H(w.tobytes()); checkpoint=read_checkpoint(here/'adapted100.npz.b64')
    assert H(checkpoint)=='e606936a41aceb05a09635b73e5fde7f6eec04c770180fc4c01bbca72af54e0e'
    reference=np.load(io.BytesIO(checkpoint),allow_pickle=False)['weights']
    assert np.max(np.abs(w-reference))<1e-12
    def pick(rows,weights,adapt):return np.argmax(np.array([F(normalize(r['statement']) if adapt else r['statement'],r['n']) for r in rows])@weights,axis=1)
    orig=pick(held,w0,False); fitted=pick(held,w,True); ret=pick(retake,w,True); assert np.all(fitted==[r['label'] for r in held]) and ret.tolist()==[17,17,17]
    alias_old=[]; alias_new=[]
    for r in held:
        names,tokens=parse(r['statement'])
        aliases=['probe_holdout100_upperThreshold','probe_holdout100_lowerThreshold'] if len(names)==2 else ['trial_totalVariance','trial_withinVariance','trial_betweenVariance','trial_baseRate','trial_reducedRate','trial_referenceValue','trial_energyScale','trial_energyBound']
        mapping=dict(zip(names,aliases))
        alt='∀ ('+' '.join(aliases)+' : ℝ), '+' '.join(mapping.get(t,t) for t in tokens)
        assert normalize(alt)==normalize(r['statement'])
        a=F(normalize(r['statement']),r['n'])@w; b=F(normalize(alt),r['n'])@w; assert np.array_equal(a,b)
        alias_old.append(int(np.argmax(F(alt,r['n'])@w0)))
        alias_new.append(int(np.argmax(b)))
    labels=np.array([r['label'] for r in held]);assert int(np.sum(np.array(alias_new)==labels))==100
    print(json.dumps({'exactWeightBytes':actual_raw==H(reference.tobytes()),'numericWeightMaxDiff':float(np.max(np.abs(w-reference))),'lexicalFresh':int(np.sum(orig==labels)),'adaptedFresh':int(np.sum(fitted==labels)),'lexicalAlias':int(np.sum(np.array(alias_old)==labels)),'adaptedAlias':int(np.sum(np.array(alias_new)==labels)),'retakes':ret.tolist(),'nativeProofs':'separate Lean pool receipts; this script only verifies numeric replay'},indent=2))
if __name__=='__main__':main()
