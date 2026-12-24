"""Double the open physical-hypothesis proposal pool with inherited notebooks.
No external code or unproved physical estimates are declared as proofs.
"""
import json,time
from pathlib import Path
root=Path.home()/'NeoRuntime'
prior=json.loads((root/'neo-ym-physical-frontier-notebooks.json').read_text())
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
from mlx import core as mx
import numpy as np
start=time.monotonic()
notes=prior['notebooks']
# Every fork gets the original goal and inherited rankings; these are different
# generic candidate action classes, not claims of autonomous reasoning.
new=[('monotonicity','gcongr',7),('nonlinear comparison','nlinarith',8),('explicit lemma application','apply?',0),('nonnegativity','positivity',5)]
mat=mx.array(np.stack([feature(n['localReferenceStatement']+' '+route+' '+t) for n in notes for route,t,_ in new]))@MXW.T
mx.eval(mat); scores=np.asarray(mat)
for i,n in enumerate(notes):
    for j,(route,tactic,col) in enumerate(new):
        src=n['drafts'][j]
        n['drafts'].append({'instance':j+4,'parentInstance':src['instance'],'route':route,'tactic':tactic,'modelScore':float(scores[4*i+j,col]),'state':'prepared_not_executed','inheritedNotes':True})
prior['candidateRankings']=sum(len(n['drafts']) for n in notes)
prior['forkedNewRankings']=len(notes)*4
prior['forkSeconds']=time.monotonic()-start
prior['policy']='Double existing logical candidates, inherit notebooks, distinct tactic categories; no check until concrete formal statement exists.'
assert prior['candidateRankings']==264
(root/'neo-ym-physical-frontier-fork.json').write_text(json.dumps(prior,indent=2))
print(json.dumps({k:prior[k] for k in ['preparedLogicalTeams','candidateRankings','forkedNewRankings','forkSeconds','verifiedPhysicalObligations','warning']}))
