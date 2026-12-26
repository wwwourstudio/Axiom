import ast,base64,hashlib,json,pathlib,re,os, numpy as np
R=pathlib.Path(os.environ['NEO_RUNTIME']); H=pathlib.Path(__file__).parent
src=(R/'neo_rh_ordered.py').read_text()
mod=ast.parse(src)
# Read exact original weights using the literal encoded data, never execute legacy runtime side effects.
wn=next(n for n in mod.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='W' for t in n.targets))
b64=next(n.args[0].value for n in ast.walk(wn) if isinstance(n,ast.Call) and isinstance(n.func,ast.Attribute) and n.func.attr=='b64decode')
W=np.frombuffer(base64.b64decode(b64),dtype=np.float32).reshape(10,129)
feature_node=next(n for n in mod.body if isinstance(n,ast.FunctionDef) and n.name=='feature')
exec(compile(ast.Module(body=[feature_node],type_ignores=[]),'<original-feature>','exec'))
feature0=feature
def feature(s):
 return np.r_[feature0(s),np.float32(bool(re.search(r"Matrix\s*\(Fin\s+2\)\s*\(Fin\s+2\)",s)))]
sha=lambda b:hashlib.sha256(b).hexdigest()
teacher=(H.parent/'initial'/'Teacher.lean').read_text()
norm=(H.parent/'SU2NormOnly.lean').read_text()
assert sha(teacher.encode())=='e67df9ad944d617ee52518cba464ed30634e8f03d98838301e272183c7683673'
assert sha(norm.encode())=='f1e08b28c2fdb3b99ce55bb799427c668f68f0b378aaff2b7a68f3ac72e7ed2a'
assert "'source_entry_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]" in (H.parent/'initial'/'teacher.log').read_text()
def statement(s,name):
  return s.split('theorem '+name,1)[1].split(':= by',1)[0].strip()
def body(s,name):
  return s.split('theorem '+name,1)[1].split(':= by',1)[1].split('#print axioms',1)[0].rstrip()
train=[{'statement':statement(norm,'su2_norm_source'),'label':0,'source':'native verified standalone Lumenary same-source scalar norm; prior native exit0'}, {'statement':statement(teacher,'source_entry_reduction'),'label':1,'source':'native verified extracted public matrix subgoal; independent teacher exit0'}]
actions=[body(norm,'su2_norm_source'),body(teacher,'source_entry_reduction')]
X=np.stack([feature(n['statement']) for n in train]).astype(np.float32); Y=np.eye(2,dtype=np.float32)[[n['label'] for n in train]]
weights=np.zeros((130,2),dtype=np.float32)
def prob(w):
 z=X@w; z-=z.max(axis=1,keepdims=True); p=np.exp(z);return p/p.sum(axis=1,keepdims=True)
def loss(w):return float(-np.mean(np.sum(Y*np.log(prob(w)),axis=1)))
l0=loss(weights)
for k in range(600): weights-=np.float32(.4)*(X.T@(prob(weights)-Y)/np.float32(len(train)))
lf=loss(weights)
np.savez(H/'matrix-adapter.npz',weights=weights)
# Heldout targets exactly source-backed Samelson basis convention, not training rows.
I='(!![Complex.I, 0; 0, -Complex.I] : Matrix (Fin 2) (Fin 2) ℂ)'
J='(!![0, -1; 1, 0] : Matrix (Fin 2) (Fin 2) ℂ)'
K='(!![0, -Complex.I; -Complex.I, 0] : Matrix (Fin 2) (Fin 2) ℂ)'
goals=[('held_i_sq',f'{I} * {I} = -1'),('held_j_sq',f'{J} * {J} = -1'),('held_ij',f'{I} * {J} = {K}'),('held_ji',f'{J} * {I} = -{K}')]
goals=goals[:1]
assert not any(g==x['statement'] for _,g in goals for x in train)
rows=[]
header=teacher.split('theorem source_entry_reduction',1)[0]+'\n'
for j,(name,g) in enumerate(goals):
 f=feature(g); z=f@weights; route=int(np.argmax(z)); orig=feature0(g)@W.T
 text=header+f'theorem {name} : {g} := by'+actions[route]+f'\n#print axioms {name}\n'
 path=H/(name+'.lean');path.write_text(text)
 rows.append({'target':name,'statement':g,'choice':route,'scores':z.tolist(),'original10ClassScores':orig.tolist(),'originalTopClass':int(np.argmax(orig)),'actionSHA256':sha(actions[route].encode()),'fileSHA256':sha(text.encode()),'source':path.name})
report={'originalCheckpoint':'711be30503480132536b5e0fcd8188a1430af025314537c36bd821fef31367ab','originalRuntimeSourceSHA256':sha(src.encode()),'optimizer':'same 600-step .4 learning-rate linear softmax objective and original trigram feature plus one explicitly typed finite-matrix signature feature (not label) as existing Neo exponential route lesson; NumPy CPU port (Metal inaccessible), not same original weights or new canonical model','training':train,'lossBefore':l0,'lossAfter':lf,'trainingAccuracy':float(np.mean(np.argmax(X@weights,axis=1)==np.argmax(Y,axis=1))),'heldoutRows':rows,'adapterSHA256':sha((H/'matrix-adapter.npz').read_bytes()),'actions':actions,'classificationNotProof':'Failure-localized retake I-squared only; two original source-derived verified teacher examples, no previous heldout labels or successful proofs in training, not independent broad generalization or genuine new physical proof. Native gate separate.'}
(H/'model-selection.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'lossBefore':l0,'lossAfter':lf,'choices':[(x['target'],x['choice'],x['scores'],x['originalTopClass']) for x in rows]},indent=2))

