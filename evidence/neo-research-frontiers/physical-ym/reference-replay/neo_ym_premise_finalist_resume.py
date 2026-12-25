"""Validate shortlisted reference names and their axioms with two native
compilers. Missing modules are blockers, not failed mathematical proofs.
"""
from pathlib import Path
import json,re,subprocess,concurrent.futures,time
root=Path.home()/'NeoRuntime';p=root/'ym-reference'
source=p/'minimal-src';objects=p/'minimal-objects'
data=json.loads((root/'neo-ym-ten-team-premise-ledger.json').read_text())
compat=json.loads((root/'neo-ym-reference-resume-ledger.json').read_text())
okmods={r['module'] for r in compat['records'] if r.get('compiled')}
ns={'Blocking':'YM.Blocking','WilsonHaar':'YM.Wilson','FiniteGluing':'YM.Variance.Cells','CoarseProjection':'YM.Variance.Cells','GroundUnitary':'YM.Wilson','DoobKernel':'YM.Doob','DoobUnitary':'YM.Doob'}
B=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin'
out=root/'ym-reference'/'team-finalists';out.mkdir(exist_ok=True)
previous=json.loads((root/"neo-ym-premise-finalist-check-ledger.json").read_text()); records=[x for x in previous["records"] if x["status"]=="source_premises_elaborated"]; finished={x["team"] for x in records}; jobs=[]
for team in data['finalists']:
    modules={Path(p['file']).stem for p in team['premises']}
    missing=sorted(modules-okmods)
    if missing:
        records.append({'team':team['team'],'status':'blocked_imports','missing':missing})
        continue
    names=[ns[Path(p['file']).stem]+'.'+p['name'] for p in team['premises']]
    text='\n'.join('import '+m for m in sorted(modules))+'\n'+''.join('#check '+n+'\n#print axioms '+n+'\n' for n in names)
    path=out/f'Team{team["team"]}.lean';path.write_text(text)
    jobs.append((team['team'],path,names))
def check(job):
    t,path,names=job;start=time.monotonic()
    cmd=[str(B/'lake'),'env','/bin/bash','-c','export LEAN_PATH="$1:$LEAN_PATH"; shift; exec "$@"','bash',str(objects),str(B/'lean'),str(path)]
    try:
        z=subprocess.run(cmd,cwd=root/'mathlib4',capture_output=True,text=True,timeout=90);log=z.stdout+z.stderr;rc=z.returncode
    except subprocess.TimeoutExpired as e:
        log=str(e);rc=124
    (path.with_suffix('.audit.txt')).write_text(log)
    accepted=rc==0 and 'sorryAx' not in log and bool(re.search(r'depends on axioms|does not depend on any axioms',log))
    return {'team':t,'status':'source_premises_elaborated' if accepted else 'failed_reference_check','names':names,'seconds':time.monotonic()-start,'diagnostic':log[-1200:] if not accepted else ''}
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    for r in pool.map(check,jobs):
        records.append(r);print(json.dumps(r),flush=True)
report={'teams':10,'candidatePlans':1000000,'checkedTeams':len(jobs),'records':records,'sourcePremiseTeamsAccepted':sum(r['status']=='source_premises_elaborated' for r in records),'physicalObligationsVerified':0,'scope':'Checks availability of source references only; no new lower-bound theorem.'}
(root/'neo-ym-premise-finalist-check-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report),flush=True)
