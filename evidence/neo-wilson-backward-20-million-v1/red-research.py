import importlib.util, pathlib,json,hashlib,numpy as np
p=pathlib.Path('/tmp/neo-packet20-v1.py')
sp=importlib.util.spec_from_file_location('packet20',p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
out=m.out;checkpoint=out/'checkpoint.npz';W=np.load(checkpoint)['weights'];sha=hashlib.sha256(checkpoint.read_bytes()).hexdigest();spec=json.loads((out/'spec.json').read_text())
assert W.shape==(268,119) and sha==json.loads((out/'result.json').read_text())['checkpoint_sha256']
# Human-authored compatibility and proxy relation only. Physical targets
# are not Lean-proved or inferred from the scalar model. Registry contains
# research directions, never action-body proof answers.
packets=[
 {'id':'R-THICK-RECOVERY','actual_red':'Reduced gauge-invariant thick observation must detect actual full low states uniformly in cutoff/volume, retaining winding sectors; finite full mesh already huge.',
  'proxy':'∀ weight lost err:ℝ, weight + lost = 1 → lost ≤ err → 1-err ≤ weight',
  'registry':{103:'Actual Casimir tail relative to vacuum; look for reduced physical degree/support bound.',104:'Actual conditional variance / projection overlap; independently seek a stronger omission estimate on thick labels.',106:'Find a genuine nonlinear invisibility obstruction for proposed sparse thick labels.',108:'Construct gauge-covariant thick recovery and bound nonlinear error.'}},
 {'id':'R-FORCE-AT','actual_red':'For exact conditional Wilson fiber, uniform force-class AT C=o(L/β²) (not all functions) or exact obstruction; single-coordinate vMF PI and affine gain proved, worst-boundary Dobrushin fails.',
  'proxy':'∀ fluctuation localSum scale stiffness:ℝ, 0 ≤ scale → fluctuation ≤ scale * localSum → localSum ≤ stiffness → fluctuation ≤ scale*stiffness',
  'registry':{101:'Seek a non-volume-growing sum of actual conditional coarse force contributions.',102:'Seek force-specific conditional variance via exact Jensen/orthogonal decomposition, not arbitrary-function PI.',113:'Seek a connecting marked influence estimate or genuine counterexample.',116:'Attack exact force-class tensorization with local vMF gains, averaged influence or projected resolvent, not generic AT.'}},
 {'id':'R-MARKED-TRANSPORT','actual_red':'Actual weak-coupling matching-scale normalized marked source transport and double-source localization, including generated interactions and large fields. No unmarked RG inference.',
  'proxy':'∀ w markA markB total:ℝ, markA = total → markB = total → (1-w)*markA+w*markB = total',
  'registry':{112:'Attack exact marked transport and conditional source disintegration; seek quantitative localization through actual elimination.',113:'Attack true connected double-mark coefficient domination and weighted tails; no invented polymers.',115:'Attack physical-time geometry after true support propagation; distinguish unresolved weight estimate.'}},
 {'id':'R-HIDDEN-CENTER','actual_red':'Actual full periodic center/winding hidden sectors need independent low-mode detection or positive physical threshold. Twist trace identity alone insufficient.',
  'proxy':'∀ corr signedOverlap:ℝ, corr = -corr → signedOverlap + corr = signedOverlap',
  'registry':{105:'Attack genuine center-sector symmetry and detectable winding observables; seek nontrivial spectral lower bound or explicit obstruction.',107:'Attack quantitative overlap exclusion for actual center-charged low states.',117:'Attack center-odd spectral weight via actual temporal twist and charged observable detection.'}}
]
def save(path,x):path.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n')
frozen=out/'red_research_packets.json'
save(frozen,{'version':1,'scope':'human-frozen actual physical target descriptions, proxy scalar statements and compatible technique-family registry; not model-derived physical proof', 'packets':packets})
direct=[]
for i,p in enumerate(packets):
 logits=m.d.feat(p['proxy'],23000001+100*i)@W
 allowed=sorted(p['registry'])
 rank=sorted(allowed,key=lambda k:(-logits[k],k))
 chosen=int(rank[0])
 direct.append({'id':p['id'],'checkpoint_sha256':sha,'frozen_input_sha256':hashlib.sha256(frozen.read_bytes()).hexdigest(),'proxy_statement':p['proxy'],'proxy_n':23000001+100*i,'compatible_rank':[{'action_id':int(k),'score':float(logits[k]),'family_label':spec['labels'][k-99]} for k in rank],'global_top_action':int(np.argmax(logits)),'selected_action':chosen,'selected_family':spec['labels'][chosen-99],'actual_red':p['actual_red'],'worker_instruction':p['registry'][chosen], 'fixed_worker_scope':'independent mathematical attack on stated physical red leaf: derive genuinely new exact proof/obstruction or report failure; no prewritten tactic answer, no assumption of unresolved result; preserve measure, time, gauge quotient and normalization; no paid compute','limitation':'classifier ranks scalar proxies only; compatible research families human-authored; no general physical-reasoning or creativity credit to model'})
save(out/'red_research_directives.json',direct)
for x in direct:print(json.dumps(x,ensure_ascii=False))

