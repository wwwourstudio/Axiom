"""Axiom compact research inference runtime. Author: Uncle Ted.
The teacher predicts from an explicitly supplied measured student state; no
local training corpus, no automatic curriculum updates, no proof claims.
"""
import hashlib, json, pathlib, sys
import numpy as np

FILES = {"teacher-checkpoint.json":"4d78593fa9b1851af418bf2c50d5bcfc4bfe8841e3396d09b805a3f3ae494565","heads.json":"d6d49848c573438edfbc6aaf28c2e3c6011b17ad170bfb3416c423596ee7c299","neo-visual-adapter.npz":"65811958fd2090b12f20293e90c6c1fd62114439e7e56b2b13874be790910d1c","neo_runtime.py":"9aae69118804c7e2abf73c41befbd09232214cf7747491fd17bcfb4e83611a2f"}
SUBJECTS = ('Nat','Int','Bool')
def digest(path): return hashlib.sha256(path.read_bytes()).hexdigest()

class Core:
    def __init__(self, directory=None):
        self.path=pathlib.Path(directory or pathlib.Path(__file__).parent).resolve()
        for name, expected in FILES.items():
            if digest(self.path/name)!=expected: raise ValueError("Pinned artifact mismatch: "+name)
        cp=json.loads((self.path/'teacher-checkpoint.json').read_bytes())
        if cp['version']!='experimental-actual-math-curriculum-jepa-v1': raise ValueError("Unexpected teacher version")
        self.teacher={k:np.frombuffer(np.asarray(v,dtype=np.float64).tobytes(),dtype=np.float64).reshape(np.asarray(v).shape) for k,v in cp['teacher'].items()}
        # Load only the exact verified sibling module, not a module elsewhere on sys.path.
        import importlib.util
        spec=importlib.util.spec_from_file_location('axiom_pinned_neo_runtime',self.path/'neo_runtime.py')
        module=importlib.util.module_from_spec(spec); spec.loader.exec_module(module)
        self.neo=module.Neo(self.path)
    def plan(self,state):
        state=np.asarray(state,dtype=np.float64)
        if state.shape!=(6,) or not np.isfinite(state).all() or (state<0).any() or (state>1).any():
            return {'status':'unsupported','reason':'Supply six measured student state values in [0,1].'}
        t=self.teacher; z=np.tanh(t['e']@state+t['eb'])
        preds=[t['d']@np.tanh(t['p']@np.r_[z,np.eye(3)[a]]+t['pb'])+t['db'] for a in range(3)]
        scores=[float(np.mean(np.clip(v[:3],0,1))+.25*np.mean(np.clip(v[3:],0,1))) for v in preds]
        action=int(np.argmax(scores))
        return {'measured_state':state.tolist(),'predicted_states':[v.tolist() for v in preds],'scores':scores,'subject':SUBJECTS[action],'action':action}
    def dispatch(self,request):
        if not isinstance(request,dict): return {'status':'unsupported'}
        kind=request.get('kind')
        if kind=='teacher_plan': return self.plan(request.get('state'))
        if kind=='curriculum_step':
            return {'status':'unsupported','reason':'Use the separately preserved curriculum package with explicit verified lesson source. Compact inference never trains.'}
        if kind=='vision_reconstruct':
            try: return self.neo.dispatch(request)
            except (TypeError,ValueError): return {'status':'unsupported','reason':'Requires 64 normalized grayscale pixels.'}
        return self.neo.dispatch(request)

def main():
    # Bound input to keep the local interface inexpensive; no autonomous tools.
    data=sys.stdin.buffer.read(65537)
    if len(data)>65536: raise ValueError('Request exceeds 64 KiB')
    print(json.dumps(Core().dispatch(json.loads(data)),allow_nan=False))
if __name__=='__main__': main()
