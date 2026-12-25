"""Minimal public source compatibility replay. Never executes archive scripts.
Only the dependency closure of two reference modules; no claims on open math.
"""
from pathlib import Path
import zipfile,re,subprocess,json,hashlib,concurrent.futures,time
root=Path.home()/'NeoRuntime'; archive=root/'ym-reference'/'conditional-archive.zip'
assert hashlib.file_digest(archive.open('rb'),'sha256').hexdigest()=='9823b58b2e788c9ce8f56d095c032837ce427bb02f69a735c6ca8348b0b6850e'
z=zipfile.ZipFile(archive);p='YM_Gap_CP120_B20_v001/'; names=set(z.namelist())
reference=root/'ym-reference'/'minimal-src';reference.mkdir(exist_ok=True)
objects=root/'ym-reference'/'minimal-objects';objects.mkdir(exist_ok=True)
dep={};todo=['CoarseProjection','DoobKernel']
while todo:
    n=todo.pop()
    if n in dep:continue
    f=p+n.replace('.','/')+'.lean'
    if f not in names:continue
    source=z.read(f).decode()
    # Refuse executable meta-programming commands in loaded third-party modules.
    if re.search(r'(?m)^\s*(#eval|run_cmd|unsafe\s|elab\s|macro\s)',source):
        raise RuntimeError('unreviewed metaprogramming: '+n)
    target=reference/(n.replace('.','/')+'.lean');target.parent.mkdir(parents=True,exist_ok=True);target.write_text(source)
    local=[q for line in re.findall(r'(?m)^import\s+([^\n]+)',source) for q in line.split() if p+q.replace('.','/')+'.lean' in names]
    dep[n]=local;todo.extend(local)
print('REFERENCE MODULES',len(dep),flush=True)
B=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin'
compiled={};failed={};records=[]
def check(n):
    s=reference/(n.replace('.','/')+'.lean');o=objects/(n.replace('.','/')+'.olean');o.parent.mkdir(parents=True,exist_ok=True)
    cmd=[str(B/'lake'),'env','/bin/bash','-c','export LEAN_PATH="$1:$LEAN_PATH"; shift; exec "$@"','bash',str(objects),str(B/'lean'),'-R',str(reference),'-o',str(o),str(s)]
    start=time.monotonic()
    try:
        r=subprocess.run(cmd,cwd=root/'mathlib4',capture_output=True,text=True,timeout=120)
        log=r.stdout+r.stderr;ok=r.returncode==0 and 'sorryAx' not in log and 'declaration uses \u0060sorry\u0060' not in log
    except subprocess.TimeoutExpired as e:log=str(e);ok=False
    (reference/(n+'.audit.txt')).write_text(log)
    return {'module':n,'compiled':ok,'seconds':time.monotonic()-start,'diagnostics':log[-1600:] if not ok else ''}
# Two actual native processes, parallel independent leaf modules. Children
# never claim success while a required import failed its replay.
pending=set(dep)
while pending:
    blocked=sorted(n for n in pending if any(q in failed for q in dep[n]))
    for n in blocked:
        failed[n]='dependency failed';records.append({'module':n,'compiled':False,'blockedBy':[q for q in dep[n] if q in failed]});pending.remove(n)
    ready=sorted(n for n in pending if all(q in compiled for q in dep[n]))
    if not ready:break
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        for row in pool.map(check,ready):
            records.append(row);n=row['module'];pending.remove(n)
            if row['compiled']:compiled[n]=True
            else:failed[n]=row['diagnostics']
            print(json.dumps(row),flush=True)
    (root/'neo-ym-reference-replay-ledger.json').write_text(json.dumps({'targetModules':['CoarseProjection','DoobKernel'],'records':records,'compiledModules':len(compiled),'failedModules':len(failed),'pending':sorted(pending),'scope':'compatibility replay, not a new physical proof'},indent=2))
print('REFERENCE REPLAY',len(compiled),'accepted',len(failed),'blocked or failed',flush=True)
