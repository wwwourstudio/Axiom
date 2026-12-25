"""Ten million ordered candidate plans, 40 groups of 250k, ten diverse finalists.
Use only the accepted instance proof bodies as dependencies. The original
diagnostic remains fixed. Candidate ranking is not autonomous reasoning.
"""
from pathlib import Path
import json,re,subprocess,time
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
old=(root/'NeoYMVolumeObstruction.lean').read_text()
new=(root/'NeoYMTwoMillion.lean').read_text()
prior=json.loads((root/'neo-ym-two-million-ledger.json').read_text())
header=old.split('set_option maxHeartbeats')[0].replace('namespace NeoYMVolumeObstruction','namespace NeoYMTenMillion')
header+="\nset_option linter.unusedTactic false\nset_option linter.unreachableTactic false\n"
parts=[header]
def copy_verified(src,decl,rename):
    pat=r'(set_option maxHeartbeats[^\n]*\ntheorem '+re.escape(decl)+r' : .*?\n#print axioms '+re.escape(decl)+r'\n)'
    text=re.search(pat,src,re.S).group(1)
    return text.replace(decl,rename)
parts.append(copy_verified(old,'neo_vanishing_ratio','dep_convergence'))
for g,name in [('threshold_eventual','dep_threshold'),('eventual_witness','dep_witness')]:
    candidates=[r for r in prior['drafts'] if r['goal']==g and r['verified']]
    winner=max(candidates,key=lambda r:r['score'])
    parts.append(copy_verified(new,winner['declaration'],name))
goal="∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e"
# Generic dependency-composition grammar over the verified local declarations,
# plus existing model action families. No manually supplied proof term.
deps="dep_witness,dep_threshold,dep_convergence"
ops=[
 ("intros; exact?",0),("intros; apply?",0),("intros; solve_by_elim",7),("intros; aesop",7),
 ("intros; grind",9),("intros; simp_all",4),("intros; positivity",5),("intros; linarith",8),
 (f"intros; solve_by_elim [{deps}]",7),
 ("intros; apply dep_witness; solve_by_elim [dep_threshold,dep_convergence]",7),
 ("intros; apply dep_witness; apply dep_threshold <;> first | exact dep_convergence | assumption",7),
 ("intros; apply dep_witness; exact?",0),
 ("intros; apply dep_witness; aesop (add safe apply dep_threshold) (add safe apply dep_convergence)",7),
 ("intros; aesop (add safe apply dep_witness) (add safe apply dep_threshold) (add safe apply dep_convergence)",7),
 ("intros; first | exact? | assumption",0),("intros; first | solve_by_elim | exact?",7),
 ("intros; first | simp_all | exact?",4),("intros; first | grind | exact?",9),
 ("intros; apply dep_witness; apply dep_threshold <;> solve_by_elim [dep_convergence]",7),
 ("intros; apply dep_witness; apply dep_threshold <;> first | assumption | exact?",0),
 ("intros; apply dep_witness; apply dep_threshold <;> aesop",7),
 ("intros; apply dep_witness; solve_by_elim [dep_threshold,dep_convergence] (maxDepth := 6)",7),
 ("intros; solve_by_elim [dep_threshold,dep_convergence,dep_witness] (maxDepth := 8)",7),
 ("intros; first | apply? | solve_by_elim",0),
 ("intros; first | positivity | exact?",5)]
M=250000
base=mx.arange(M,dtype=mx.int32)
idx=mx.stack([(base//25000)%10,(base//2500)%10,(base//250)%10,(base//25)%10,base%25],axis=1)
s=mx.array(feature(goal))@MXW.T;mx.eval(s);score=np.asarray(s)
weights=mx.array(np.asarray([score[k] for _,k in ops],dtype=np.float32))
start=time.monotonic()
drafts=[]
for g in range(40):
    primary=g%25
    suffix=(g*7+g//25)%25
    vals=mx.sum(weights[idx],axis=1)+mx.where(idx[:,4]==suffix,9.,0.)
    for i in range(5):
      for j in range(i): vals=vals-mx.where(idx[:,i]==idx[:,j],3.,0.)
    # Each group votes by checkpoint score and generic diversity; one finalist
    # survives. The group specialty supplies the first route attempted.
    w=mx.argmax(vals);mx.eval(w)
    k=int(w.item());plan=list(dict.fromkeys([primary,*[int(v) for v in np.asarray(idx[k])]]))
    drafts.append({'group':g+1,'candidatePlans':M,'planId':k,'routeIds':plan,'routeGrammar':[ops[j][0] for j in plan],'score':float(vals[k].item())})
# Rank 40 submissions and choose distinct primary families first, then distinct
# full plans; ten independent finalists, not ten repeated copies.
choices=[];seen=set()
for r in sorted(drafts,key=lambda r:r['score'],reverse=True):
    primary=r['routeIds'][0]
    if primary in seen:continue
    choices.append(r);seen.add(primary)
    if len(choices)==10:break
assert len(choices)==10
rows=[]
for j,r in enumerate(choices):
    decl=f"neo_assembly_finalist_{j+1}"
    parts.append(f"set_option maxHeartbeats 75000 in\ntheorem {decl} : {goal} := by\n  first\n"+'\n'.join("    | ("+t+"; done)" for t in r['routeGrammar'])+f"\n#print axioms {decl}\n")
    rows.append({**r,'declaration':decl,'rank':j+1})
parts.append('end NeoYMTenMillion')
source=root/'NeoYMTenMillion.lean';source.write_text('\n'.join(parts))
report={'checkpoint':CHECKPOINT,'candidatePlans':40*M,'groups':40,'topTen':rows,'allGroupSubmissions':drafts,'candidateSeconds':time.monotonic()-start,'note':'Ordered generic tactic plans, one shared learned model; not ten million distinct reasoning agents. Diagnostic only.'}
(root/'neo-ym-ten-million-ledger.json').write_text(json.dumps(report,indent=2))
print("TEN MILLION",report['candidateSeconds'],"TEN FINALISTS SUBMITTED",flush=True)
z=subprocess.run([str(LAKE),"env",str(LEAN),str(source)],cwd=MATHLIB,text=True,capture_output=True,timeout=240)
log=z.stdout+z.stderr;(root/'NeoYMTenMillion-audit.txt').write_text(log)
for r in rows:
    d='NeoYMTenMillion.'+r['declaration'];m=re.search(r"'"+re.escape(d)+r"' depends on axioms: \[([^\]]*)\]",log)
    ax=[s.strip() for s in m[1].split(',')] if m else ([] if f"'{d}' does not depend on any axioms" in log else None)
    r['verified']=ax is not None and all(s in ('propext','Classical.choice','Quot.sound') for s in ax)
    r['axioms']=ax
report['verifiedFinalists']=sum(r['verified'] for r in rows)
(root/'neo-ym-ten-million-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'verifiedFinalists':report['verifiedFinalists'],'topTen':[{'rank':r['rank'],'group':r['group'],'primary':r['routeGrammar'][0],'verified':r['verified']} for r in rows]}))
