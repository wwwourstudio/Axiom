"""Rotate inherited notes between 33 target teams; ten logical members per team.
One action-scoring checkpoint with distinct preferences and deterministic peer
review. Outputs ranked plans, not new mathematical proof terms.
"""
import json,hashlib
from pathlib import Path
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
prior=json.loads((root/'neo-ym-full-goal-notebooks.json').read_text())
notes=prior['notebooks']
ops=['premise retrieval','introduce hypotheses','constructor','normalization','ring normalization','positivity','split structures','dependency search','linear inequalities','automation']
prompts=[];members=[]
for i,n in enumerate(notes):
    # Rotate notes deterministically, preserving the original current goal.
    parent=notes[(i+11)%len(notes)]
    last=n['returnedActionRankings'][0]['action']
    for m in range(10):
        role=(m+i)%10
        prompts.append(prior['brief']+'\n'+n['localReferenceStatement']+'\nInherited previous candidate: '+parent['returnedActionRankings'][0]['action']+'\nDistinct preference: '+ops[role]+'\nAvoid failed prior action: '+last)
        members.append((i,m,role,parent['obligation'],last))
scores=mx.array(np.stack([feature(x) for x in prompts]))@MXW.T;mx.eval(scores);a=np.asarray(scores)
teams=[]
for i,n in enumerate(notes):
    proposals=[]
    for row in range(i*10,i*10+10):
        _,m,role,parent,last=members[row]
        # One different role per member, with a learned score. A team can rank
        # these ten actions; there is no independent language-model conversation.
        action=ops[role]
        proposals.append({'member':m,'action':action,'modelScore':float(a[row,role]),'priorTeam':parent,'previousChoice':last,'novel':action!=last})
    ballots=[]
    for v in range(10):
        own=a[i*10+v]
        ranks=sorted(range(10),key=lambda r:(float(own[ops.index(proposals[r]['action'])])+2.0*int(proposals[r]['novel'])),reverse=True)
        ballots.append(ranks[0])
    winner=max(range(10),key=lambda k:(ballots.count(k),int(proposals[k]['novel']),proposals[k]['modelScore']))
    teams.append({'obligation':n['obligation'],'members':proposals,'ballots':ballots,'finalist':proposals[winner],'votes':ballots.count(winner),'state':'ranked_plan_not_proof'})
report={'checkpoint':CHECKPOINT,'teams':len(teams),'membersPerTeam':10,'logicalInstances':len(members),'teamSubmissions':len(teams),'changedFinalists':sum(t['finalist']['novel'] for t in teams),'verifiedPhysicalObligations':0,'teamsData':teams}
(root/'neo-ym-reshuffled-ten-ledger.json').write_text(json.dumps(report,indent=2))
from collections import Counter
print(json.dumps({'teams':len(teams),'instances':len(members),'changedFinalists':report['changedFinalists'],'finalistActions':dict(Counter(t['finalist']['action'] for t in teams)),'verifiedPhysicalObligations':0}))
