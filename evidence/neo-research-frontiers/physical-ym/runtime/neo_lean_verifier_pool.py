"""Bounded parallel native Lean verification on the Mac.
All workers use a common read-only Mathlib object cache and independent source
files. The process count is a hardware budget, not an artificial serial queue.
A declaration only passes if native compile succeeds and its axioms are audited.
"""
from pathlib import Path
import argparse, concurrent.futures, subprocess, re, time, json, hashlib
root=Path.home()/'NeoRuntime'
binpath=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin'
mathlib=root/'mathlib4'
p=argparse.ArgumentParser()
p.add_argument('--workers',type=int,default=2)
p.add_argument('files',nargs='*')
args=p.parse_args()
if not 1<=args.workers<=2:
    p.error('Default M1 8 GB capacity limit: 1–2 native workers')
files=[root/n for n in args.files] if args.files else [root/n for n in ['NeoYMConductanceFinalist2.lean','YangMillsToyGapCertificate.lean','YangMillsToyChain.lean','NeoYMVerifiedInstances.lean']]
assert all(x.is_file() for x in files)
out=root/'neo-verifier-pool-audits';out.mkdir(exist_ok=True)
start=time.monotonic()
def verify(path):
    begun=time.monotonic()
    cmd=['/usr/bin/time','-l',str(binpath/'lake'),'env',str(binpath/'lean'),str(path)]
    try:
        r=subprocess.run(cmd,cwd=mathlib,text=True,capture_output=True,timeout=90)
        log=r.stdout+r.stderr; code=r.returncode
    except subprocess.TimeoutExpired as e:
        log=str(e);code=124
    ax=[]
    for m in re.finditer(r"'([^']+)' depends on axioms: \[([^\]]*)\]",log):
        ax.append({'declaration':m[1],'axioms':[x.strip() for x in m[2].split(',') if x.strip()]})
    for m in re.finditer(r"'([^']+)' does not depend on any axioms",log):
        ax.append({'declaration':m[1],'axioms':[]})
    rss=re.search(r'(\d+)\s+maximum resident set size',log)
    cpu=re.search(r'([\d.]+) user\s+([\d.]+) sys',log)
    ok=code==0 and bool(ax) and 'sorryAx' not in log and all(a in ('propext','Classical.choice','Quot.sound') for row in ax for a in row['axioms'])
    (out/(path.name+'.txt')).write_text(log)
    return {'file':path.name,'sourceSHA256':hashlib.sha256(path.read_bytes()).hexdigest(),'startedAtSeconds':begun-start,'finishedAtSeconds':time.monotonic()-start,'wallSeconds':time.monotonic()-begun,'nativeExitCode':code,'verified':ok,'axiomAudits':len(ax),'peakRSSBytes':int(rss[1]) if rss else None,'cpuSeconds':sum(map(float,cpu.groups())) if cpu else None}
with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
    futures=[pool.submit(verify,path) for path in files]
    results=[]
    for x in concurrent.futures.as_completed(futures):
        row=x.result();results.append(row);print(json.dumps(row),flush=True)
report={'nativeWorkerLimit':args.workers,'filesChecked':len(files),'verifiedFiles':sum(x['verified'] for x in results),'elapsedSeconds':time.monotonic()-start,'sumJobWallSeconds':sum(x['wallSeconds'] for x in results),'jobs':results,'note':'Independent native Lean processes, shared on-disk Mathlib cache. This is compiler concurrency, not infinite compute or a mathematical breakthrough.'}
(root/'neo-verifier-pool-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report),flush=True)
