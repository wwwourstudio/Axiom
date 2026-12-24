"""Automatic retake of failed Neo goals, inherited logs, generic tactics only."""
from pathlib import Path
import json,re,subprocess
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
prior=json.loads((root/'neo-ym-volume-obstruction-ledger.json').read_text())
failed=[x for x in prior['drafts'] if not x['verified']]
log=(root/'NeoYMVolumeObstruction-audit.txt').read_text()
src=(root/'NeoYMVolumeObstruction.lean').read_text()
head=src.split('set_option maxHeartbeats')[0].replace('namespace NeoYMVolumeObstruction','namespace NeoYMVolumeRetake')
parts=[head]
for row in prior['drafts']:
    if row['verified']:
        pattern=r'(set_option maxHeartbeats[^\n]*\ntheorem '+re.escape(row['declaration'])+r' : .*?\n#print axioms '+re.escape(row['declaration'])+r'\n)'
        parts.append(re.search(pattern,src,re.S).group(1))
# General tactic variants, not proof bodies crafted for the failed theorem.
grammar=[('intros; apply?',0),('intros; solve_by_elim',7),('intros; aesop',7),('intros; norm_num at *; exact?',0),('intros; first | exact? | positivity',0),('intros; grind',9),('intros; simp_all',4),('intros; nlinarith',8)]
# All accepted declarations are available in the retake notebook.
rows=[]
for row in failed:
    goal=row['statement'];score=mx.array(feature(goal+' '+log[-1000:]))@MXW.T;mx.eval(score);a=np.asarray(score)
    ranked=sorted([{'tactic':t,'modelScore':float(a[k])} for t,k in grammar],key=lambda x:x['modelScore'],reverse=True)
    for j,c in enumerate(ranked[:4]):
        d='retry_'+row['goal']+'_'+str(j)
        parts.append(f"set_option maxHeartbeats 75000 in\ntheorem {d} : {goal} := by\n  {c['tactic']}\n#print axioms {d}\n")
        rows.append({'goal':row['goal'],'parentTeam':row['team'],'declaration':d,**c})
parts.append('end NeoYMVolumeRetake\n')
out=root/'NeoYMVolumeRetake.lean';out.write_text('\n'.join(parts))
report={'checkpoint':CHECKPOINT,'inheritedDiagnostic':log[-3000:],'drafts':rows,'scope':'diagnostic only; no physical Wilson claim'}
(root/'neo-ym-volume-retake-ledger.json').write_text(json.dumps(report,indent=2))
print("RETAKE",len(rows),"candidates, prior verified proof bodies preserved",flush=True)
z=subprocess.run([str(LAKE),"env",str(LEAN),str(out)],cwd=MATHLIB,text=True,capture_output=True,timeout=120)
lg=z.stdout+z.stderr;(root/'NeoYMVolumeRetake-audit.txt').write_text(lg)
for row in rows:
    d='NeoYMVolumeRetake.'+row['declaration'];m=re.search(r"'"+re.escape(d)+r"' depends on axioms: \[([^\]]*)\]",lg)
    ax=[s.strip() for s in m[1].split(',')] if m else ([] if f"'{d}' does not depend on any axioms" in lg else None)
    row['verified']=ax is not None and all(x in ('propext','Classical.choice','Quot.sound') for x in ax)
    row['axioms']=ax
report['verifiedRetakes']=sum(x['verified'] for x in rows)
(root/'neo-ym-volume-retake-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'verifiedRetakes':report['verifiedRetakes'],'candidates':len(rows)}),flush=True)
