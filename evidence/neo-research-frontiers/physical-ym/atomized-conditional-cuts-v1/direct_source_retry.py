import pathlib,sys,json,subprocess,os,re,hashlib
root=pathlib.Path.home()/'NeoRuntime';fold=root/'neo-wilson-heldout-0420'
f=json.loads((fold/'questions.json').read_text());proposals=json.loads((fold/'frozen-proposals.json').read_text())
before=json.loads((fold/'audit.json').read_text());ids=[i for i,r in enumerate(before['records']) if not r['admitted']]
src=f['preamble']
for i in ids:
 n,g,_=f['tasks'][i]
 src+='\n#check ('+g+')\ntheorem '+n+' : '+g+' := by '+proposals[i]['tactic']+'\n#print axioms '+n+'\n'
src+='end NeoHeldoutWilson\n'
(fold/'direct-source-retry.lean').write_text(src)
b=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin';mathlib=root/'mathlib4';obj=root/'ym-reference'/'minimal-objects'
env={**os.environ,'LEAN_PATH':':'.join(map(str,[obj,mathlib/'.lake/build/lib/lean',*sorted((mathlib/'.lake/packages').glob('*/.lake/build/lib/lean'))]))}
try:
 p=subprocess.run([str(b/'lean'),'--stdin'],input=src,text=True,cwd=mathlib,env=env,capture_output=True,timeout=150)
 r={'code':p.returncode,'stdout':p.stdout,'stderr':p.stderr}
except subprocess.TimeoutExpired as e:r={'code':124,'stdout':(e.stdout or b'').decode(),'stderr':(e.stderr or b'').decode()}
(fold/'direct-source-retry-audit.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2),flush=True)
