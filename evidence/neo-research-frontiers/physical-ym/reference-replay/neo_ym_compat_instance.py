"""Compatibility instance team: generate edits only from the actual compiler
deprecation diagnostic. No theorem statements changed, no instructor mathematical
proofs, no archive modification. Native checks two candidate files concurrently.
"""
from pathlib import Path
import json, re, subprocess, concurrent.futures
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
p=root/'ym-reference';src=p/'minimal-src'/'PositiveType.lean';old=src.read_text()
diagnostic=(src.parent/'PositiveType.audit.txt').read_text()
m=re.search(r'`([^\x60]+)` has been deprecated: Use `([^\x60]+)` instead',diagnostic)
assert m,m
deprecated,replacement=m.groups()
# Actual diagnostic tells us the rewrite cannot match. Generic compatibility
# repair actions: replace deprecated token, delete a redundant rewrite, or
# make only that rewrite optional. Do not edit any statement.
variants=[
 ('recommended_name',old.replace(deprecated,replacement,1)),
 ('remove_unmatched_rewrite',old.replace(','+deprecated+',',',',1)),
 ('normalize_then_optional',old.replace(','+deprecated+',',',',1).replace('exact quad x.ofLp','try rw ['+replacement+']\n    exact quad x.ofLp',1))
]
scores=mx.array(np.stack([feature(diagnostic+'\n'+v[0]) for v in variants]))@MXW.T;mx.eval(scores);a=np.asarray(scores)
# Preserve all ten logical member votes, choose distinct options for the three
# verifier submissions; no claim of ten independent language agents.
members=[{'member':i,'candidate':variants[i%3][0],'score':float(max(a[i%3]))} for i in range(10)]
rank=sorted(range(len(variants)),key=lambda i:float(max(a[i])),reverse=True)
B=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin'
def check(k):
    name,body=variants[k]; d=p/'compat-candidates'/name;d.mkdir(parents=True,exist_ok=True)
    f=d/'PositiveType.lean';f.write_text(body)
    cmd=[str(B/'lake'),'env',str(B/'lean'),'-R',str(d),'-o',str(d/'PositiveType.olean'),str(f)]
    z=subprocess.run(cmd,cwd=root/'mathlib4',capture_output=True,text=True,timeout=90);lg=z.stdout+z.stderr
    (d/'audit.txt').write_text(lg)
    return {'candidate':name,'verified':z.returncode==0 and 'sorryAx' not in lg and 'declaration uses `sorry`' not in lg,'diagnostic':lg[-1200:] if z.returncode else ''}
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    results=list(pool.map(check,rank))
report={'checkpoint':CHECKPOINT,'teamSize':10,'members':members,'compilerDiagnostic':diagnostic[-2000:],'finalists':results,'scope':'reference version compatibility only, no physical theorem'}
(p/'neo-ym-compat-instance-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps(results),flush=True)
