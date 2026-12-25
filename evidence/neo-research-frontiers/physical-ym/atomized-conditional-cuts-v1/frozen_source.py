import pathlib,sys,json,hashlib,subprocess,os,time,concurrent.futures
root=pathlib.Path.home()/'NeoRuntime'
out=root/'neo-wilson-heldout-0420';out.mkdir(exist_ok=False)
tasks=[["weaken_conductance","∀ c d : ℝ, d ≤ c → C.ProjectedConductance K c → C.ProjectedConductance K d","A valid lower conductance certificate must monotonically weaken, on exact source predicate."],["minorization_to_half_rate","∀ ε : ℝ, 0 < ε → (∀ A : Set I, 0 < cutMass C A → cutMass C A ≤ 1/2 → ε * cutMass C A * (1 - cutMass C A) ≤ cutFlow C K A) → C.ProjectedConductance K (ε / 2)","A uniform product minorization (not proved for Wilson) gives a half-rate all-cut bound."],["relative_flow_transfer","∀ c δ : ℝ, δ < c → C.ProjectedConductance K0 c → (∀ A : Set I, 0 < cutMass C A → cutMass C A ≤ 1/2 → cutFlow C K0 A - δ * cutMass C A ≤ cutFlow C K A) → 0 < c - δ ∧ C.ProjectedConductance K (c - δ)","Reference-to-physical transfer with relative error proportional to each cut mass; absolute error cannot suffice for arbitrarily small cuts."],["obstructed_cut","∀ (c : ℝ) (A : Set I), 0 < cutMass C A → cutMass C A ≤ 1/2 → cutFlow C K A < c * cutMass C A → ¬ C.ProjectedConductance K c","Exact witness rejects a claimed uniform rate; helpful for certifying failing cut."],["normalized_cut_rate","∀ (c : ℝ) (A : Set I), 0 < cutMass C A → cutMass C A ≤ 1/2 → C.ProjectedConductance K c → c ≤ cutFlow C K A / cutMass C A","Converts actual projected-conductance bound to escape ratio with positive mass."],["within_coarse_absorption","∀ (V W Q c δ E : ℝ), V = W + Q → 0 ≤ Q → 0 ≤ δ → δ < c → c * V ≤ E + δ * W → 0 < c - δ ∧ (c - δ) * V ≤ E","Scalar margin from total variance and energy domination in finite gluing; no physical energy comparison assumed proven."]]
common="import CoarseProjection\nimport DoobKernel\nimport Mathlib.Tactic.Linarith\nopen MeasureTheory ProbabilityTheory Set\nopen scoped ProbabilityTheory ENNReal\nnoncomputable section\nset_option maxHeartbeats 100000\nnamespace NeoHeldoutWilson\nvariable {X I : Type*} [MeasurableSpace X] {μ : Measure X}\n  (C : YM.Variance.Cells μ I) (K K0 : Kernel X X)\ndef cutMass (A : Set I) : ℝ := μ.real (C.label ⁻¹' A)\ndef cutFlow (A : Set I) : ℝ := (μ ⊗ₘ K).real ((C.label ⁻¹' A) ×ˢ (C.label ⁻¹' A)ᶜ)\n"
canonical=json.dumps({'preamble':common,'tasks':tasks},ensure_ascii=False,sort_keys=True,indent=2)+'\n'
(out/'questions.json').write_text(canonical)
print('Frozen question hash',hashlib.sha256(canonical.encode()).hexdigest(),flush=True)
b=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin'
obj=root/'ym-reference'/'minimal-objects'
cmd=[str(b/'lake'),'env','/bin/bash','-c','export LEAN_PATH="$1:$LEAN_PATH"; shift; exec "$@"','bash',str(obj),str(b/'lean'),'--stdin']
env={**os.environ,'PATH':str(b)+':'+os.environ.get('PATH',''),'PYTHONDONTWRITEBYTECODE':'1','OPENBLAS_NUM_THREADS':'1'}
sys.path.insert(0,str(root/'axiom-core-v1'))
from axiom_core import Core,FILES
core=Core(root/'axiom-core-v1')
# Exactly one frozen selected action per statement. No repair, teacher hints, alternate attempts or updates.
choices=[core.dispatch({'kind':'math_proposal','goal':statement}) for _,statement,_ in tasks]
(out/'frozen-proposals.json').write_text(json.dumps(choices,indent=2)+'\n')
print('Frozen tactics',[(t[0],v.get('tactic')) for t,v in zip(tasks,choices)],flush=True)
def run(s):
 try:
  p=subprocess.run(cmd,cwd=root/'mathlib4',env=env,input=s,text=True,capture_output=True,timeout=45)
  return {'code':p.returncode,'stdout':p.stdout,'stderr':p.stderr}
 except subprocess.TimeoutExpired:
  return {'code':124,'stdout':'','stderr':'45s timeout'}
def check(pair):
 t,choice=pair; name,statement,why=t
 admit=run(common+'\n#check ('+statement+')\nend NeoHeldoutWilson\n')
 source=common+'\ntheorem '+name+' : '+statement+' := by '+choice['tactic']+'\n#print axioms '+name+'\nend NeoHeldoutWilson\n'
 (out/(name+'.lean')).write_text(source)
 result=run(source) if admit['code']==0 else {'code':125,'stdout':'','stderr':'statement failed elaboration'}
 ax=None
 import re
 match=re.search(r"depends on axioms: \[([^\]]*)\]",result['stdout'])
 if match: ax=[x.strip() for x in match.group(1).split(',') if x.strip()]
 no_axioms='does not depend on any axioms' in result['stdout']
 ok=admit['code']==0 and result['code']==0 and (no_axioms or (ax is not None and set(ax)<={'propext','Classical.choice','Quot.sound'})) and 'sorryAx' not in result['stdout'] and 'warning:' not in result['stdout'] and 'error:' not in result['stdout'] and 'warning:' not in result['stderr']
 r={'name':name,'statement':statement,'relevance':why,'tactic':choice['tactic'],'admitted':admit['code']==0,'admit_audit':admit,'native_result':result,'axioms':ax,'pass':ok}
 print(name, 'admitted',r['admitted'],'pass',ok,choice['tactic'], (result['stdout']+result['stderr'])[:1000].replace('\n',' '),flush=True)
 return r
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool: records=list(pool.map(check,zip(tasks,choices)))
readout={'question_sha256':hashlib.sha256(canonical.encode()).hexdigest(),'checkpoint_sha256':FILES,'one_attempt_per_goal':True,'admitted':sum(r['admitted'] for r in records),'pass':sum(r['pass'] for r in records),'records':records,'scope':'Only explicit conditional consequences of source conductance and gluing predicates; no physical Wilson lower bound proved.'}
(out/'audit.json').write_text(json.dumps(readout,indent=2,ensure_ascii=False)+'\n')
print('SUMMARY',readout['admitted'],readout['pass'],flush=True)
