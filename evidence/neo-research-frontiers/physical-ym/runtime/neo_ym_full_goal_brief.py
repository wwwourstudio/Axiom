"""Return full physical goal and recorded open estimates to Neo instance notebooks.
The frozen classifier outputs tactic rankings only. This is not a natural-language
agent and its ranked suggestions are not newly invented lemmas.
"""
import json
from pathlib import Path
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
base=json.loads((root/'neo-ym-physical-frontier-fork.json').read_text())
study=json.loads((root/'neo-ym-parallel-physical-study-ledger.json').read_text())
brief=("Goal: establish existence of a nontrivial four-dimensional quantum Yang–Mills theory "
       "for each compact simple gauge group, with a strictly positive physical spectral mass gap "
       "above its vacuum. Work toward the exact uniform Wilson transfer cut bound and the "
       "independent lower bound on the discarded physical sectors. Use the same calibrated family, "
       "physical time units and continuum identification. No assumption of the conclusion. "
       "Return what you can prove, where you fail, and candidate next steps.")
notes=base['notebooks']
scores=mx.array(np.stack([feature(brief+'\n'+n['localReferenceStatement']) for n in notes]))@MXW.T;mx.eval(scores);a=np.asarray(scores)
ops=['premise retrieval','introduce hypotheses','constructor','normalization','ring normalization','positivity','split structures','dependency search','linear inequalities','automation']
for i,n in enumerate(notes):
    n['fullGoalBrief']=brief
    n['physicalStudyCandidates']=[t['topTen'] for t in study['targets'] if t['target']==n['obligation']]
    n['returnedActionRankings']=[{'action':ops[j],'score':float(a[i,j])} for j in np.argsort(-a[i])]
    n['status']='ranked_actions_only_no_new_proof'
base['brief']=brief
base['verifiedPhysicalObligations']=0
base['limitations']='The actual 1,290-parameter action scorer cannot autonomously invent a research plan or produce arbitrary Lean code from this natural-language question. Rankings are not a solution.'
(root/'neo-ym-full-goal-notebooks.json').write_text(json.dumps(base,indent=2))
print(json.dumps({'briefDeliveredToLogicalTeams':len(notes),'rankedActions':sum(len(n['returnedActionRankings']) for n in notes),'firstChoices':[{'obligation':n['obligation'],'action':n['returnedActionRankings'][0]['action']} for n in notes],'verifiedPhysicalObligations':0},indent=2))
