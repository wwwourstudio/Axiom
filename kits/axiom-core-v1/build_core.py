"""Build a versioned, no-overwrite compact local copy from pinned Axiom artifacts.
Author: Uncle Ted. No download, no deletion, no automatic migration."""
import argparse, base64, hashlib, json, pathlib, shutil
from axiom_core import FILES, digest

SOURCE = '08ef45e11f914ca382a41cb1e9c137e0a3282c3c'
ORIGINAL = {
 **FILES,
 'neo-visual-adapter.npz.b64':'97e8606bf8086bfcbaac0207523c417f80de7cd51ff8cff8421500850b3ddf39',
 'jepa_package.py':'4e70717fa042ccc9ff4aad149b45b370d7fad1c20961f30734444bba2a6faa07',
 'math-school-hard-v1.jsonl':'2a9b903d15e9663c099619140091dd136cc4fa0d66fb9e144ea7d73a50de6339'}
def build(source,dest):
 source=pathlib.Path(source).resolve(); dest=pathlib.Path(dest).resolve()
 if dest==source or source in dest.parents or dest in source.parents: raise ValueError('Use a separate sibling destination')
 # The source corpus is checked by hash only, never copied to compact runtime.
 # All original files must remain available for rollback and curriculum replay.
 before={n:digest(source/n) for n in ORIGINAL if n!='neo-visual-adapter.npz'}
 for n,h in before.items():
  if h!=ORIGINAL[n]: raise ValueError('Original artifact mismatch: '+n)
 raw=base64.b64decode(b''.join((source/'neo-visual-adapter.npz.b64').read_bytes().split()),validate=True)
 if hashlib.sha256(raw).hexdigest()!=FILES['neo-visual-adapter.npz']: raise ValueError('Encoded checkpoint mismatch')
 binary=source/'neo-visual-adapter.npz'
 if binary.exists() and binary.read_bytes()!=raw: raise ValueError('Decoded checkpoint differs from original binary')
 dest.mkdir(exist_ok=False)
 for n,h in FILES.items():
  data=raw if n=='neo-visual-adapter.npz' else (source/n).read_bytes()
  if hashlib.sha256(data).hexdigest()!=h: raise ValueError('Copy mismatch: '+n)
  with (dest/n).open('xb') as f: f.write(data)
 shutil.copyfile(pathlib.Path(__file__).with_name('axiom_core.py'),dest/'axiom_core.py')
 manifest={'schema':'axiom-core-runtime-v1','source_commit':SOURCE,'source_package':'evidence/neo-research-frontiers/jepa-neo-package','artifacts':{n:{'sha256':digest(dest/n),'bytes':(dest/n).stat().st_size} for n in (*FILES,'axiom_core.py')},'required_runtime':'Python 3.12 + NumPy; use existing installation','verification':{'mathlib_commit':'0c200c9b54fe785fbaeea52be8f47c60245788bc','lean':'4.37.0-rc2','local_reference':'../lean and ../mathlib4; no bundled compiler'},'optional_curriculum':'Keep original jepa-neo-package-test and math-school-hard-v1.jsonl; run explicitly there. Evidence and experiments never loaded by default.', 'scope':'Typed research inference only; no general intelligence, independent proof guarantee, or joint multimodal training.'}
 with (dest/'manifest.json').open('x') as f: json.dump(manifest,f,indent=2); f.write('\n')
 if any(digest(source/n)!=h for n,h in before.items()) or (binary.exists() and binary.read_bytes()!=raw): raise ValueError('Source changed during build')
 print(json.dumps({'destination':str(dest),'compact_bytes':sum(p.stat().st_size for p in dest.iterdir()),'original_bytes':sum(p.stat().st_size for p in source.iterdir() if p.is_file()),'original_retained':True}))
if __name__=='__main__':
 p=argparse.ArgumentParser(); p.add_argument('source'); p.add_argument('destination'); a=p.parse_args(); build(a.source,a.destination)
