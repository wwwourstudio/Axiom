"""Audit genuine frozen Axiom teacher -> action -> ranked worker tactics -> checked archive feedback.
Author: Uncle Ted.
No new Lean compilation. Archive grading exact pinned prior native outcomes; no
physical adapter, free-form reasoning or teacher model modification. No tool access.
"""
import hashlib,json,pathlib,sys,copy,base64
import numpy as np
from jepa_package import Package,SUBJECTS,ACTIONS,feature,sigmoid,sha,BLOBS,git_blob
from axiom_core import Core,FILES
ROOT=pathlib.Path(__file__).parent
ALLOWED={'propext','Classical.choice','Quot.sound'}
def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def load_rows():
    rows=[json.loads(l) for l in (ROOT/'math-school-hard-v1.jsonl').read_text().splitlines() if l.strip()]
    assert len(rows)==120
    return rows
def archive_grade(rows,task,tactic):
    # No fuzzy matching or grade inference. Unknown action is ungraded.
    matches=[r for r in rows if r['id']==task['id'] and r['statement']==task['statement'] and r['tactic']==tactic]
    if len(matches)!=1:return {'status':'unavailable','reason':'No unique archived native attempt for this exact statement and tactic.'}
    r=matches[0]; assert r['status'] in ('verified','rejected')
    if r['status']=='verified': assert set(r['axioms'])<=ALLOWED and 'sorryAx' not in r['diagnostic']
    return {k:r[k] for k in ['status','axioms','statementHash','sourceHash','diagnostic','ms']}
def learner_rank(student,task):
    # Same features and deterministic tie break as original teacher calibration learner.
    scores=[float(student@feature({'statement':task['statement'],'tactic':action})) for action in ACTIONS]
    return [{'action_id':i,'tactic':ACTIONS[i],'score':scores[i]} for i in sorted(range(len(scores)),key=lambda i:(-scores[i],i))]
def typed_neo_rank(core,task):
    # Exact already-shipped typed Neo math head, not the teacher's learner.
    goal=task['statement'];v=core.neo.features(goal,64);cfg=core.neo.heads['math'];p=cfg['base'];a=np.asarray(cfg['adapter'])
    q=np.asarray(p['weights']['w'])@v+np.asarray(p['weights']['b'])+a@np.r_[v,1]
    ranking=[{'action_id':i,'tactic':p['actions'][i],'score':float(q[i])} for i in sorted(range(len(q)),key=lambda i:(-q[i],i))]
    result=core.dispatch({'kind':'math_proposal','goal':goal})
    assert result['status']=='proposal' and result['verified'] is False and result['tactic']==ranking[0]['tactic']
    return ranking,result
def tasks(rows,split,family=None):
    # Freeze candidate corpus ordering and no relevance/grade filter; grades not supplied to selectors.
    view=[r for r in rows if r['split']==split and (family is None or r['family']==family)]
    return [{'id':r['id'],'family':r['family'],'statement':r['statement']} for r in dict((r['id'],r) for r in view).values()]
def heldout(package,rows):
    result=[]
    for t in tasks(rows,'test'):
        ranking=learner_rank(package.student,t)
        result.append({'task':t,'ranked':ranking,'first_grade':archive_grade(rows,t,ranking[0]['tactic'])})
    return {'total':len(result),'first_verified':sum(x['first_grade']['status']=='verified' for x in result),'tasks':result}
def run():
    raw=base64.b64decode(b''.join((ROOT/'neo-visual-adapter.npz.b64').read_bytes().split()),validate=True)
    path=ROOT/'neo-visual-adapter.npz'
    if path.exists():assert path.read_bytes()==raw
    else:path.write_bytes(raw) # Isolated exact checkpoint reconstruction only.
    names=(*BLOBS,'neo-visual-adapter.npz','jepa_package.py','axiom_core.py')
    before={name:digest(ROOT/name) for name in names}
    for name,expected in BLOBS.items():assert git_blob((ROOT/name).read_bytes())==expected
    for name,expected in FILES.items():assert before[name]==expected
    p=Package(ROOT,'audit-actual-teacher');core=Core(ROOT);rows=load_rows()
    initial=heldout(p,rows);rounds=[]
    for n in range(3):
        # No caller-specified subject or action: actual saved teacher alone selects.
        measured=p.state().tolist();plan=core.dispatch({'kind':'teacher_plan','state':measured})
        assert plan==p.plan()
        assert plan['action']==int(np.argmax(plan['scores'])) and plan['subject']==SUBJECTS[plan['action']]
        directive={'round':n+1,'teacher_checkpoint_sha256':p.teacher_hash,'state':measured,'teacher_ranking':[{'action_id':i,'subject':SUBJECTS[i],'score':plan['scores'][i],'predicted_state':plan['predicted_states'][i]} for i in sorted(range(3),key=lambda i:(-plan['scores'][i],i))],'selected_action':plan['action'],'selected_subject':plan['subject'],'selected_task_ids':[t['id'] for t in tasks(rows,'train',plan['subject'])[:3]]}
        # Execute independent logical worker records in the teacher-chosen subject.
        # Only the historical exact checker status is retrieved; not a new proof execution.
        workers=[]
        selected=tasks(rows,'train',plan['subject'])[:3]
        assert [t['id'] for t in selected]==directive['selected_task_ids']
        w0=p.student.copy()
        for i,t in enumerate(selected):
            rank=learner_rank(w0,t);neo_ranking,neo_result=typed_neo_rank(core,t)
            attempts=[{**a,'archive_grade':archive_grade(rows,t,a['tactic'])} for a in rank]
            assert all(a['archive_grade']['status']!='unavailable' for a in attempts)
            workers.append({'worker_id':f'round-{n+1}-worker-{i+1}','task':t,'actual_calibration_learner_ranked_attempts':attempts,'typed_neo_ranked_proposals':neo_ranking,'typed_neo_selected':neo_result,'typed_neo_archive_grade':archive_grade(rows,t,neo_result['tactic'])})
        # Use the exact original curriculum_step implementation and its canonical
        # update order; archive grades were not part of worker ranking. Replay each
        # row independently against our exact checker before accepting the update.
        rehearsal=w0.copy(); teach=p.teach[plan['action']]
        group=[r for r in rows if r['split']=='train' and r['family']==plan['subject'] and r['id'] in directive['selected_task_ids']]
        assert len(group)==len(teach)==15
        for (f,y,_),row in zip(teach,group):
            assert y==float(archive_grade(rows,row,row['tactic'])['status']=='verified')
            rehearsal+=.2*((y-sigmoid(rehearsal@f))*f-.0005*rehearsal)
        feedback=p.dispatch({'kind':'curriculum_step'})
        assert feedback['plan']==plan and np.array_equal(p.student,rehearsal)
        rounds.append({'directive':directive,'workers':workers,'checked_feedback':{'actual_package_result':feedback,'archive_rows_used':len(group),'update_order':'original canonical corpus order, not worker rank','student_before_sha256':sha(w0.tobytes()),'student_after_sha256':sha(p.student.tobytes()),'note_copy_count':len(p.notes)}})
    final=heldout(p,rows)
    unsupported=core.dispatch({'kind':'physical_ym_task','goal':'physical Wilson gap uniform covariance'})
    assert unsupported['status']=='unsupported'
    # Generic math head accepts any nonempty text and returns an unverifiable action.
    physical_text=core.dispatch({'kind':'math_proposal','goal':'Prove uniform physical time covariance decay for the actual Wilson retained gauge-invariant observable algebra.'})
    assert physical_text['status']=='proposal' and physical_text['verified'] is False
    after={name:digest(ROOT/name) for name in names};assert before==after
    return {'author':'Uncle Ted.','checkpoint_sha256':p.teacher_hash,'pinned_file_sha256':before,'teacher_parameter_count':sum(v.size for v in p._teacher.values()),'teacher_action_schema':['Nat','Int','Bool'],'state_schema':['Nat inverse probe loss','Int inverse probe loss','Bool inverse probe loss','Nat first choice verified','Int first choice verified','Bool first choice verified'],'initial_heldout':initial,'rounds':rounds,'final_heldout':final,'unsupported_physical_request':unsupported,'unverified_generic_physical_text_proposal':physical_text,'scope':'fixed trained teacher selecting existing curriculum family, isolated original learner updates from previously native-checked archive, typed Neo frozen separately; no native Lean invocation in this audit, no physical descriptor adapter, no novel proof claim, no teacher training, no promoted checkpoint, no free-form invention'}
if __name__=='__main__':
    out=run();print(json.dumps(out,indent=2,allow_nan=False))
