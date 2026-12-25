"""Read-only original-versus-compact parity and independent native Lean test."""
import argparse, hashlib, importlib.util, json, pathlib, subprocess, sys
import numpy as np

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def load_module(name,p):
 spec=importlib.util.spec_from_file_location(name,p); m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
def test(source,compact,lean,mathlib):
 source=pathlib.Path(source).resolve();compact=pathlib.Path(compact).resolve()
 saved={p.name:sha(p) for p in source.iterdir() if p.is_file()}
 sys.path.insert(0,str(source));original=load_module('original_jepa',source/'jepa_package.py').Package(source,'baseline')
 core=load_module('compact_axiom',compact/'axiom_core.py').Core(compact)
 assert original.plan()==core.dispatch({'kind':'teacher_plan','state':original.state().tolist()})
 for state in ([0]*6,[1]*6,[.1,.2,.3,.4,.5,.6]):
  for action in range(3):
   np.testing.assert_array_equal(original.predict(np.asarray(state),action),core.plan(state)['predicted_states'][action])
 requests=[{'kind':'math_proposal','goal':'∀ a b cap : Nat, a + b ≤ cap → a ≤ cap ∧ b ≤ cap'},{'kind':'rust_proposal','question':'Validate matching nested parentheses, square brackets, and braces.'},{'kind':'vision_reconstruct','pixels':[0.0]*64},{'kind':'vision_reconstruct','pixels':np.linspace(0,1,64).tolist()},{'kind':'vision_reconstruct','pixels':[0]},{'kind':'unknown'}]
 for request in requests: assert original.dispatch(request)==core.dispatch(request), request['kind']
 assert core.dispatch({'kind':'curriculum_step'})['status']=='unsupported'
 assert core.dispatch({'kind':'teacher_plan','state':[0]})['status']=='unsupported'
 assert not (compact/'math-school-hard-v1.jsonl').exists() and not (compact/'neo-visual-adapter.npz.b64').exists()
 assert set(p.name for p in compact.iterdir())=={'axiom_core.py','manifest.json','neo_runtime.py','teacher-checkpoint.json','heads.json','neo-visual-adapter.npz'}
 tactic=core.dispatch(requests[0])['tactic']
 proof='import Mathlib.Tactic.Linarith\ntheorem axiom_core_smoke (a b cap : Nat) (h : a + b ≤ cap) : a ≤ cap ∧ b ≤ cap := by '+tactic+'\n#print axioms axiom_core_smoke\n'
 import os
 env={**os.environ,'PATH':str(pathlib.Path(lean).parent)+':'+os.environ.get('PATH','')}
 r=subprocess.run([str(lean),'env','lean','--stdin'],cwd=mathlib,input=proof,text=True,capture_output=True,timeout=90,env=env)
 assert r.returncode==0 and not r.stderr.strip() and 'sorryAx' not in r.stdout and 'warning:' not in r.stdout and 'error:' not in r.stdout and "depends on axioms: [propext, Classical.choice, Quot.sound]" in r.stdout,(r.returncode,r.stdout,r.stderr)
 assert all(sha(source/n)==h for n,h in saved.items())
 print(json.dumps({'teacher_parity_states':4,'teacher_parity_actions':12,'typed_dispatch_parity':len(requests),'negative_controls':2,'native_lean':r.stdout.strip(),'rust':'exact original proposal parity; not executed as compiled Rust','vision':'exact original tensor output parity on two synthetic 8x8 fixtures','source_files_unchanged':len(saved),'compact_files':6,'original_bytes':sum((source/n).stat().st_size for n in saved),'compact_bytes':sum(p.stat().st_size for p in compact.iterdir())},indent=2))
if __name__=='__main__':
 p=argparse.ArgumentParser(); p.add_argument('source');p.add_argument('compact');p.add_argument('lake');p.add_argument('mathlib');a=p.parse_args();test(a.source,a.compact,a.lake,a.mathlib)
