"""Strict consolidated exam replay: reject any source-located compiler error
as well as nonstandard axioms. Select only truly accepted original candidates
or individually clean post-lesson retakes."""
from pathlib import Path
import json,re,subprocess
root=Path.home()/'NeoRuntime'
initial=json.loads((root/'neo-ym-novel-route-ledger.json').read_text())
src=(root/'NeoYMNovelRoutes.lean').read_text();lines=src.splitlines()
log=(root/'NeoYMNovelRoutes-audit.txt').read_text()
error_lines={int(m[1]) for m in re.finditer(r"NeoYMNovelRoutes.lean:(\d+):\d+: error",log)}
def accepted(r):
 if not r['verified']:return False
 n=r['declaration'];a=next(i+1 for i,l in enumerate(lines) if l.startswith('theorem '+n+' :')); b=next(i+1 for i,l in enumerate(lines) if l=='#print axioms '+n)
 return not any(a-1<=e<=b for e in error_lines)
valid=[r for r in initial['drafts'] if accepted(r)]
head="""import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.FieldSimp
namespace NeoYMExamStrict
"""
parts=[head];orig=[]
for name in sorted({r['goal'] for r in valid}):
 r=max([x for x in valid if x['goal']==name],key=lambda r:r['finalist']['score'])
 d=r['declaration'];pat=r'(set_option maxHeartbeats[^\n]*\ntheorem '+re.escape(d)+r' : .*?\n#print axioms '+re.escape(d)+r'\n)'
 parts.append(re.search(pat,src,re.S).group(1).replace(d,'exam_'+name));orig.append(name)
files=[('exponential_contraction','NeoYMMillionLessonRetake.lean'),('transfer_semigroup','NeoYMSemigroupRetake.lean'),('generator_dominance','NeoYMGeneratorBoundRetake.lean'),('sector_norm_coercivity','NeoYMSectorCoercivityRetake.lean'),('perturbation_margin','NeoYMPerturbationRetake.lean'),('two_step_loss','NeoYMReverseLossRetake.lean'),('reversible_balance','NeoYMBalanceRetake.lean'),('scaled_time_order','NeoYMScaledTimeRetake.lean')]
for name,p in files:
 s=(root/p).read_text();body=s[s.index('theorem '):];d=re.search(r'^theorem\s+(\w+)',body).group(1)
 parts.append(body.replace(d,'exam_'+name))
parts.append('end NeoYMExamStrict')
f=root/'NeoYMExamStrict.lean';f.write_text('\n'.join(parts))
B=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin'
z=subprocess.run([str(B/'lake'),'env',str(B/'lean'),str(f)],cwd=root/'mathlib4',capture_output=True,text=True,timeout=120)
lg=z.stdout+z.stderr;(root/'NeoYMExamStrict-audit.txt').write_text(lg)
rows=[]
for m in re.finditer(r"'(NeoYMExamStrict\.exam_[^']+)' depends on axioms: \[([^\]]*)\]",lg):
 rows.append({'declaration':m[1],'axioms':[a.strip() for a in m[2].split(',')]})
for m in re.finditer(r"'(NeoYMExamStrict\.exam_[^']+)' does not depend on any axioms",lg):
 rows.append({'declaration':m[1],'axioms':[]})
ok=z.returncode==0 and 'error:' not in lg and 'sorryAx' not in lg and len(rows)==12 and all(a in ('propext','Classical.choice','Quot.sound') for r in rows for a in r['axioms'])
report={'strictVerified':ok,'nativeExitCode':z.returncode,'originalAcceptedGoals':orig,'postLessonRetakes':[n for n,_ in files],'axiomAudits':rows,'scope':'Known-math skills, separate route adapters, original base frozen; not physical mass-gap proof.'}
(root/'neo-ym-exam-strict-ledger.json').write_text(json.dumps(report,indent=2))
print(lg)
print(json.dumps(report))
assert ok
