import pathlib,subprocess,os,json,hashlib,sys,re,time
root=pathlib.Path.home()/'NeoRuntime'
folder=root/'neo-wilson-atomized-0430-double'; folder.mkdir(exist_ok=False)
b=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin';ml=root/'mathlib4'
env={**os.environ,'LEAN_PATH':':'.join(map(str,[ml/'.lake/build/lib/lean',*sorted((ml/'.lake/packages').glob('*/.lake/build/lib/lean'))])),'OPENBLAS_NUM_THREADS':'1'}
pre='import Mathlib.Basic.Real.Basic\nimport Mathlib.Tactic.Linarith\nset_option maxHeartbeats 120000\nnamespace WilsonAtomizedLessons\n'
names=['weaken','minorization','relative','obstruction','normalization','absorption']
# The actions are explicit generic scalar proof primitives, written before
# fitting. No claim that a learner invented them; the learned task is action
# selection. The exact source-level six-goal assessment is not a training set.
actions=[
'intro c d m f hm hd hf; have hmul := mul_nonneg (sub_nonneg.mpr hd) (le_of_lt hm); nlinarith',
'intro m c f q hm hc hq hf; have hmul := mul_nonneg (mul_nonneg (le_of_lt hc) (le_of_lt hm)) (sub_nonneg.mpr hq); nlinarith',
'intro m ref flow c delta hm hd hc h1 h2; constructor; linarith; nlinarith',
'intro m c f hm hf hc; linarith',
'intro m f c hm hf; exact (le_div_iff₀ hm).2 hf',
'intro V W Q c d E hV hQ hd hm hE; constructor; linarith; have hmul := mul_nonneg hd hQ; nlinarith'
]
def goal(i,k):
 if i==0:return f'∀ (c d m f : ℝ), 0 < m → d ≤ c → c*m + {k} ≤ f → d*m + {k} ≤ f'
 if i==1:return f'∀ (m c f q : ℝ), 0 < m → 0 < c → m ≤ q → c*m*(1-m) + {k} ≤ f → c*(1-q)*m + {k} ≤ f'
 if i==2:return f'∀ (m ref flow c delta : ℝ), 0 < m → 0 ≤ delta → delta < c → c*m + {k} ≤ ref → ref - delta*m - {k} ≤ flow → 0 < c-delta ∧ (c-delta)*m ≤ flow'
 if i==3:return f'∀ (m c f : ℝ), 0 < m → f + {k} < c*m → ¬ c*m ≤ f + {k}'
 if i==4:return f'∀ (m f c : ℝ), 0 < m → c*m ≤ f + {k} → c ≤ (f + {k}) / m'
 return f'∀ (V W Q c d E : ℝ), V = W+Q → 0 ≤ Q → 0 ≤ d → d < c → c*V + {k} ≤ E+d*W + {k} → 0 < c-d ∧ (c-d)*V ≤ E'
# Reserve values 1001..1100 for retakes, disjoint from training 1..100.
train=[{'name':f'lesson_{names[i]}_{k:03d}','family':i,'statement':goal(i,k)} for i in range(6) for k in range(101,201)]
test=[{'name':f'heldout_{names[i]}','family':i,'statement':goal(i,1001+i*17)} for i in range(6)]
# Freeze statements and action library before any native labeling or fitting.
spec={'train':train,'heldout':test,'actions':actions,'scope':'Second 600 distinct indexed scalar variants in 6 conditional families; shares the frozen action vocabulary; not independent new physics. Heldout source-level original not included.'}
raw=json.dumps(spec,ensure_ascii=False,indent=2)+'\n';(folder/'spec.json').write_text(raw);print('FROZEN_SPEC',hashlib.sha256(raw.encode()).hexdigest(),flush=True)
def check_batch(rows,tactics,tag):
 src=pre
 for x,t in zip(rows,tactics):
  src+='\ntheorem '+x['name']+' : '+x['statement']+' := by '+t+'\n#print axioms '+x['name']+'\n'
 src+='end WilsonAtomizedLessons\n';(folder/(tag+'.lean')).write_text(src)
 p=subprocess.run([str(b/'lean'),'--stdin'],input=src,text=True,cwd=ml,env=env,capture_output=True,timeout=240)
 (folder/(tag+'.log')).write_text(p.stdout+'\n'+p.stderr)
 results=[]
 for x,t in zip(rows,tactics):
  n='WilsonAtomizedLessons.'+x['name'];match=re.search(r"'"+re.escape(n)+r"' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",p.stdout)
  ax=[] if not match or match.group(1) is None else [a.strip() for a in match.group(1).split(',')]
  results.append({**x,'action':t,'axioms':ax,'pass':bool(match) and set(ax)<={'propext','Classical.choice','Quot.sound'}})
 print(tag,'code',p.returncode,'checked',sum(x['pass'] for x in results),'/',len(rows),flush=True)
 if p.returncode!=0:print((p.stdout+p.stderr)[:2500],flush=True)
 return results
prototype=check_batch([train[i*100] for i in range(6)],actions,'prototype')
if not all(x['pass'] for x in prototype) or 'error:' in (folder/'prototype.log').read_text() or 'error(' in (folder/'prototype.log').read_text():sys.exit(2)
# Actual native training labels, every lesson independently checked.
r=check_batch(train,[actions[x['family']] for x in train],'training')
(folder/'lessons.json').write_text(json.dumps(r,ensure_ascii=False,indent=2)+'\n')
if not all(x['pass'] for x in r) or 'error:' in (folder/'training.log').read_text() or 'error(' in (folder/'training.log').read_text():sys.exit(3)
print('ALL_LESSONS_VERIFIED',flush=True)
