# Author: Uncle Ted.
# Prepare isolated exact organizer Tcl PPA job; never substitute a different engine.
import argparse,hashlib,json,pathlib,re,shutil,subprocess,sys
p=argparse.ArgumentParser()
p.add_argument('--route',default='ranked-a1.route')
p.add_argument('--job',default='ppa-winner')
p.add_argument('--openroad',help='explicit executable from verified organizer fork')
p.add_argument('--prepare-only',action='store_true')
a=p.parse_args()
root=pathlib.Path.cwd()
route=(root/a.route).resolve()
job=(root/a.job).resolve()
assert job.parent==root and job!=root and route.is_file()
def digest(path):
 h=hashlib.sha256()
 with open(path,'rb') as f:
  for buf in iter(lambda:f.read(1048576),b''):h.update(buf)
 return h.hexdigest()
manifest=json.loads((root/'ppa-inputs'/'sha256.json').read_text())
for name,ref in manifest.items():
 f=root/'ppa-inputs'/name
 assert f.stat().st_size==ref['bytes'] and digest(f)==ref['sha256'],name
tcl=(root/'official'/'openroad_evaluation.tcl').read_text()
for file in re.findall(r'\$\{(?:libdir|lefdir)\}/([^\s\\]+)',tcl):
 assert any(name.endswith('/'+file) for name in manifest),file
check={'route_sha256':digest(route),'input_manifest_sha256':digest(root/'ppa-inputs'/'sha256.json'),
 'organizer_tcl_sha256':digest(root/'official'/'openroad_evaluation.tcl'),'expected_fork_head':'1a29dadda2c06e2cb2f5b09b8f7425778dd88b47'}
if a.route=='ranked-a1.route':
 assert check['route_sha256']=='a41eb54335d001c034145bab6f12669c78b0ff052e9a6a01118664413bd5824c'
if job.exists():raise SystemExit('use a fresh --job folder to preserve evidence')
(job/'benchmarks'/'mempool_tile_wrap').mkdir(parents=True)
(job/'results').mkdir()
for s in ('def','v.gz','sdc','cap','net'):
 name=f'mempool_tile_wrap.{s}'
 (job/'benchmarks'/'mempool_tile_wrap'/name).symlink_to(root/'official'/name)
(job/'NanGate45').symlink_to(root/'ppa-inputs'/'NanGate45',target_is_directory=True)
(job/'results'/'mempool_tile_wrap.route').symlink_to(route)
(job/'run.tcl').write_text('set DESIGN_NAME mempool_tile_wrap\n'+tcl)
(job/'preflight.json').write_text(json.dumps(check,indent=2)+'\n')
if a.prepare_only:
 print('PPA inputs verified and isolated; not executed.')
 sys.exit(0)
if not a.openroad:raise SystemExit('BLOCKED: explicit verified organizer OpenROAD executable required')
exe=pathlib.Path(a.openroad).resolve()
if not exe.is_file():raise SystemExit('BLOCKED: organizer executable absent')
check['executable_sha256']=digest(exe)
check['version']=subprocess.check_output([str(exe),'-version'],text=True).strip()
(job/'preflight.json').write_text(json.dumps(check,indent=2)+'\n')
with open(job/'ppa.log','x') as log:
 rc=subprocess.run([str(exe),'-no_init','-threads','2','-exit','run.tcl'],cwd=job,stdout=log,stderr=subprocess.STDOUT).returncode
if rc:raise SystemExit(f'PPA failed ({rc}); inspect ppa.log')
print('PPA process finished; independently validate reported metrics and provenance in ppa.log')
