"""Resume public reference compatibility replay with accepted generated edit.
No changes to source archive. Independent native worker checks, no physical proof.
"""
from pathlib import Path
import json,re,subprocess,concurrent.futures,shutil,time
root=Path.home()/'NeoRuntime';p=root/'ym-reference'
src=p/'minimal-src';obj=p/'minimal-objects';B=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin'
prior=json.loads((root/'neo-ym-reference-replay-ledger.json').read_text())
compat=json.loads((p/'neo-ym-compat-instance-ledger.json').read_text())
winner=next(r['candidate'] for r in compat['finalists'] if r['verified'])
# Keep the original source untouched in the original archive; only update
# our version-specific source copy and recompile that copy.
shutil.copyfile(p/'compat-candidates'/winner/'PositiveType.lean',src/'PositiveType.lean')
allmods={f.stem for f in src.glob('*.lean')}
dep={}
for n in allmods:
 s=(src/(n+'.lean')).read_text()
 dep[n]=[q for line in re.findall(r'(?m)^import\s+([^\n]+)',s) for q in line.split() if q in allmods]
compiled={r['module'] for r in prior['records'] if r.get('compiled') and (obj/(r['module']+'.olean')).exists()}
pending=allmods-compiled;failed={};records=[r for r in prior['records'] if r.get('compiled')]
def check(n):
 f=src/(n+'.lean');o=obj/(n+'.olean');start=time.monotonic()
 cmd=[str(B/'lake'),'env','/bin/bash','-c','export LEAN_PATH="$1:$LEAN_PATH"; shift; exec "$@"','bash',str(obj),str(B/'lean'),'-R',str(src),'-o',str(o),str(f)]
 try:
  z=subprocess.run(cmd,cwd=root/'mathlib4',capture_output=True,text=True,timeout=120);log=z.stdout+z.stderr;good=z.returncode==0 and 'sorryAx' not in log and 'declaration uses `sorry`' not in log
 except subprocess.TimeoutExpired as e:log=str(e);good=False
 (src/(n+'.audit.txt')).write_text(log)
 return {'module':n,'compiled':good,'seconds':time.monotonic()-start,'diagnostics':log[-1800:] if not good else ''}
while pending:
 # Transitively mark dependents, without exiting while newly blocked nodes remain.
 changed=True
 while changed:
  blocked=sorted(n for n in pending if any(q in failed for q in dep[n]));changed=bool(blocked)
  for n in blocked:
   failed[n]='dependency failed';records.append({'module':n,'compiled':False,'blockedBy':[q for q in dep[n] if q in failed]});pending.remove(n)
 ready=sorted(n for n in pending if all(q in compiled for q in dep[n]))
 if not ready:break
 with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
  for r in pool.map(check,ready):
   records.append(r);n=r['module'];pending.remove(n)
   if r['compiled']:compiled.add(n)
   else:failed[n]=r['diagnostics']
   print(json.dumps(r),flush=True)
 (root/'neo-ym-reference-resume-ledger.json').write_text(json.dumps({'records':records,'compiledModules':len(compiled),'failedModules':len(failed),'pending':sorted(pending),'scope':'compatibility replay only'},indent=2))
print('RESUME',len(compiled),'compiled',len(failed),'failed or blocked',flush=True)
