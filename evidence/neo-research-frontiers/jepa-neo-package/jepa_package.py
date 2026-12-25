"""Author: Uncle Ted.
A frozen actual curriculum-JEPA teacher package with one typed Neo worker.
The original teacher's logistic learner measurements are preserved as a distinct
calibration task; the separately trained Neo specialist heads are not jointly trained.
"""
import base64, copy, hashlib, json, pathlib, sys
import numpy as np
from types import MappingProxyType
from neo_runtime import Neo

SUBJECTS = ('Nat','Int','Bool')
ACTIONS = ('rfl','simp','intros; omega','decide','simp_all; omega')
PIN = '08ef45e11f914ca382a41cb1e9c137e0a3282c3c'
BLOBS = {"teacher-checkpoint.json":"c6b793652e75eebaa1b9cd4b21362bb754f73bd7","neo_runtime.py":"7e607d9163d6d3deab06a54b7363b6ed582c5292","heads.json":"64933740e41a6f9dc5083a2a36360c62eb3176a2","neo-visual-adapter.npz.b64":"3139ba9e17fa348b64a628d10c3e60898f7c66e4","math-school-hard-v1.jsonl":"ffc1dc11b31b0788355466078e6d65c847067530"}
def git_blob(raw): return hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()
def sha(raw): return hashlib.sha256(raw).hexdigest()
def immutable(x):
    v=np.asarray(x,dtype=np.float64)
    return np.frombuffer(v.tobytes(),dtype=v.dtype).reshape(v.shape)
def feature(row):
    f=np.zeros(160); s=row['statement'].lower()
    a=ACTIONS.index(row['tactic'])
    # JS original indexes UTF-16 code units; preserve its exact trigram iteration.
    raw=s.encode('utf-16-le','surrogatepass')
    for i in range(len(raw)//2-2):
        part=raw[2*i:2*i+6].decode('utf-16-le','surrogatepass'); h=2166136261
        for c in part:
            u=int.from_bytes(c.encode('utf-16-le','surrogatepass')[:2],'little')
            h=((h^u)*16777619)&0xffffffff
        f[32*a+h%32]+=1
    return f/max(1,np.linalg.norm(f))
def sigmoid(x): return 1/(1+np.exp(-np.clip(x,-50,50)))
def learner(seed):
    w=[]; x=seed
    for _ in range(160):
        x=(1664525*x+1013904223)&0xffffffff; w.append(.08*(x/4294967296-.5))
    return np.array(w)
class Package:
    def __init__(self,directory,instance,seed=400009):
        self.path=pathlib.Path(directory); self.name=instance; self.notes=[]
        for name,digest in BLOBS.items():
            assert git_blob((self.path/name).read_bytes())==digest,name
        raw=(self.path/'teacher-checkpoint.json').read_bytes()
        cp=json.loads(raw); assert cp['version']=='experimental-actual-math-curriculum-jepa-v1'
        self.teacher_hash=sha(raw)
        self._teacher=MappingProxyType({k:immutable(v) for k,v in cp['teacher'].items()})
        self.neo=Neo(self.path)
        rows=[json.loads(l) for l in (self.path/'math-school-hard-v1.jsonl').read_text().splitlines() if l.strip()]
        assert len(rows)==120
        self.teach=[]; self.probes=[]
        for family in SUBJECTS:
            group=[r for r in rows if r['split']=='train' and r['family']==family]
            ids=list(dict.fromkeys(r['id'] for r in group)); assert len(ids)==4
            assert all(r['status'] in ('verified','rejected') and (r['status']!='verified' or set(r['axioms']) <= {'propext','Classical.choice','Quot.sound'}) for r in group)
            read=lambda seq: [(feature(r),float(r['status']=='verified'),ACTIONS.index(r['tactic'])) for r in seq]
            self.teach.append(read([r for r in group if r['id'] in ids[:3]]))
            self.probes.append(read([r for r in group if r['id']==ids[3]]))
        self.student=learner(seed)
    def state(self):
        losses=[]; first=[]
        for rows in self.probes:
            ps=np.clip([sigmoid(self.student@f) for f,y,a in rows],1e-7,1-1e-7)
            y=np.array([y for f,y,a in rows])
            losses.append(float(1/(1+np.mean(-y*np.log(ps)-(1-y)*np.log(1-ps)))))
            first.append(float(max(rows,key=lambda row:(self.student@row[0],-row[2]))[1]))
        return np.array(losses+first)
    def predict(self,state,action):
        t=self._teacher
        z=np.tanh(t['e']@state+t['eb'])
        pred=np.tanh(t['p']@np.r_[z,np.eye(3)[action]]+t['pb'])
        return t['d']@pred+t['db']
    def plan(self):
        state=self.state(); predictions=[self.predict(state,a) for a in range(3)]
        scores=[float(np.mean(np.clip(v[:3],0,1))+.25*np.mean(np.clip(v[3:],0,1))) for v in predictions]
        action=int(np.argmax(scores))
        return {'measured_state':state.tolist(),'predicted_states':[v.tolist() for v in predictions],'scores':scores,'subject':SUBJECTS[action],'action':action}
    def dispatch(self,request):
        if request.get('kind')=='curriculum_step':
            p=self.plan()
            for f,y,_ in self.teach[p['action']]:
                self.student+=.2*((y-sigmoid(self.student@f))*f-.0005*self.student)
            result={'status':'checked_fixture_learning','plan':p,'after':self.state().tolist(),'student_updates':len(self.teach[p['action']])}
        else:
            result=self.neo.dispatch(request)
        self.notes.append({'kind':request.get('kind'),'result':copy.deepcopy(result)})
        return result
    def fork(self,instance):
        child=Package(self.path,instance)
        child.student=self.student.copy()
        child.notes=copy.deepcopy(self.notes)
        return child
def smoke(directory):
    a=Package(directory,'jepa-A'); b=Package(directory,'jepa-B')
    initial=a.plan(); assert initial==b.plan()
    assert a.neo is not b.neo and a.neo.heads is not b.neo.heads
    assert a.teacher_hash==b.teacher_hash and all(not v.flags.writeable for v in a._teacher.values())
    proof={'kind':'math_proposal','goal':'∀ a b cap : Nat, a + b ≤ cap → a ≤ cap ∧ b ≤ cap'}
    rust={'kind':'rust_proposal','question':'Validate matching nested parentheses, square brackets, and braces.'}
    m=a.dispatch(proof); assert m['tactic']=='grind' and m['verified'] is False
    r=a.dispatch(rust); assert r['routine']=='balanced' and r['verified'] is False
    assert a.dispatch({'kind':'vision_reconstruct','pixels':[0]})['status']=='unsupported'
    v=a.dispatch({'kind':'vision_reconstruct','pixels':[0.0]*64}); assert v['shape']==[8,8] and np.isfinite(v['pixels']).all()
    assert a.dispatch({'kind':'unknown'})['status']=='unsupported'
    before_hash=sha(a.student.tobytes()); step=a.dispatch({'kind':'curriculum_step'})
    assert sha(a.student.tobytes())!=before_hash and sha(b.student.tobytes())==before_hash
    assert not b.notes and b.plan()==initial
    assert a.teacher_hash==b.teacher_hash and all(np.array_equal(a._teacher[k],b._teacher[k]) for k in a._teacher)
    c=a.fork('jepa-copy'); assert c.notes==a.notes and c.plan()==a.plan()
    c.dispatch(proof); assert len(c.notes)==len(a.notes)+1 and len(b.notes)==0
    return {'source_commit':PIN,'teacher_checkpoint_sha256':a.teacher_hash,'input_git_blobs':BLOBS,'teacher_weight_count':sum(v.size for v in a._teacher.values()),'initial_teacher_output':initial,'one_curriculum_step':step,'instance_notes':{'A':len(a.notes),'B':len(b.notes),'copy':len(c.notes)},'specialist_outputs':{'math':m,'rust':{k:x for k,x in r.items() if k!='source'},'vision_synthetic_shape_only':v['shape']},'isolation_verified':True,'frozen_teacher_weights_verified':True,'copy_inherits_independent_notes_and_learner':True,'scope':'Actual saved research JEPA teacher predicts measured outcomes for the original logistic curriculum learner; typed Neo is separate saved specialist weights; no joint training, production readiness, general proof, or visual ground-truth claim.'}
if __name__=='__main__':
    base=pathlib.Path(sys.argv[1])
    print(json.dumps(smoke(base),indent=2))
