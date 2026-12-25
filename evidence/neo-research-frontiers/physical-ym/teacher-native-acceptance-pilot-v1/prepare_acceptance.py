"""Fresh native conditional acceptance pilot (prepare only, not training claim).
Author: Uncle Ted. All lesson/retake math remains conditional. No old final
assessment input. Proposed trajectory labels must be revalidated by exact Lean.
"""
import pathlib,json,hashlib,re
import numpy as np
from conditional_teacher import env,BASE,names,actions,F
P=pathlib.Path(__file__).parent
H=lambda s:hashlib.sha256(s.encode()).hexdigest()
# Full original weaker expanded pretraining initialization from pinned source
# (earlier saved readout baseline, reproducible seed, not a trained checkpoint).
WEAK=np.random.default_rng(44202).normal(0,.02,(260,18))
BOUND=[['c','d','m','f'],['m','c','f','q'],['m','ref','flow','c','delta'],['m','c','f'],['m','f','c'],['V','W','Q','c','d','E'],['c','d'],['e','i'],['c','d','i'],['c','i'],['c','i'],['x','y'],['x','y','i'],['payload','α','overlap'],['M','ell','r','n'],['w','ell','r','n','i'],['m','ref','mid','f','c','d1','d2'],['V','W','Q','b','d','R','A','E']]
SEM={'c':'referenceRate','d':'reducedRate','m':'positiveMass','f':'observedFlow','q':'cutMassCap','ref':'referenceFlow','flow':'measuredFlow','delta':'discrepancy','V':'totalVariance','W':'withinVariance','Q':'betweenVariance','E':'energyBound','e':'minorizationRate','i':'cellIndex','x':'firstValue','y':'secondValue','payload':'payloadAmount','α':'minimalOverlap','overlap':'actualOverlap','M':'nonnegativeWeight','ell':'spectralLower','r':'spectralUpper','n':'powerIndex','w':'spectralWeight','mid':'intermediateFlow','d1':'firstLoss','d2':'secondLoss','b':'baseRate','R':'referenceValue','A':'energyScale'}
def make(f,j,kind):
    n=(4100000 if kind=='practice' else 4200000)+f*103+j*17
    s=env['goal'](f,n)
    prefix=['lesson','sample','retake'][j if kind=='practice' else 2]
    replacements={k:prefix+'_'+SEM[k] for k in BOUND[f]}
    # Simultaneous capture-free replacement of the declared bound names only.
    for k in sorted(replacements,key=len,reverse=True):
        s=re.sub(r'(?<![\w])'+re.escape(k)+r'(?![\w])',replacements[k],s)
    return {'family':f,'n':n,'statement':s,'kind':kind,'id':f'{kind}_{f}_{j}'}
PRACTICE=[make(i,j,'practice') for i in range(18) for j in range(2)]
CAL_IDS=[0,2,6,8,14,17]
CAL=[make(i,0,'calibration') for i in CAL_IDS]
PX=np.array([[F(PRACTICE[2*i+j]['statement'],PRACTICE[2*i+j]['n']) for j in [0,1]] for i in range(18)])
CX=np.array([F(t['statement'],t['n']) for t in CAL])
def update(w,a):
    x=PX[a];w=w.copy()
    for _ in range(6):
        z=x@w;z-=z.max(axis=1,keepdims=True);p=np.exp(z);p/=p.sum(axis=1,keepdims=True);p[:,a]-=1;w-=.35*(x.T@p/len(x)+.0001*w)
    return w
def ranks(w):
    z=CX@w; return np.argmax(z,axis=1).tolist()
def trace(kind,seed,split):
    w=(WEAK if kind=='weak_seeded_initial' else BASE).copy()
    order=np.random.default_rng(seed).permutation(18)[:8].tolist();rows=[]
    for step,a in enumerate(order):
        before=ranks(w);h=H(w.tobytes().hex());w=update(w,a);after=ranks(w)
        rows.append({'base_kind':kind,'seed':seed,'split':split,'step':step,'action':a,'before_top1':before,'after_top1':after,'before_weight_hash_hex':h,'after_weight_hash_hex':H(w.tobytes().hex())})
    return rows
# Predeclare entire episode splits and separate machine-choice initial states.
def proposals():
    rows=[]
    for j,kind in enumerate(['weak_seeded_initial','strong_saved_million']):
        for split,start,count in [('train',31000,6),('validation',32000,2),('test',33000,2)]:
            for seed in range(start+j*100,start+j*100+count):rows.extend(trace(kind,seed,split))
    pairs={(i,a) for r in rows for key in ['before_top1','after_top1'] for i,a in enumerate(r[key])}
    warm=[]
    for j,kind in enumerate(['weak_seeded_initial','strong_saved_million']):
        for seed in [34000+j*100,34001+j*100]:
            w=(WEAK if kind=='weak_seeded_initial' else BASE).copy();order=np.random.default_rng(seed).permutation(18)[:6].tolist()
            for a in order:w=update(w,a)
            top=ranks(w);alts=[ranks(update(w,a)) for a in range(18)]
            pairs.update((i,a) for r in [top]+alts for i,a in enumerate(r))
            warm.append({'base_kind':kind,'seed':seed,'warmup_actions':order,'before_top1':top,'all_candidate_after_top1':alts})
    pairs.update((i,t['family']) for i,t in enumerate(CAL))
    return rows,warm,sorted(pairs)
def build():
    rows,warm,pairs=proposals();src=env['pre'];manifest=[]
    def one(name,t,action,kind):
        nonlocal src
        line=src.count('\n')+1;src+='theorem '+name+' : '+t['statement']+' := by '+actions[action]+'\n#print axioms '+name+'\n'
        manifest.append({'name':name,'qualified':'WilsonMillion.'+name,'line':line,'statement':t['statement'],'statement_sha256':H(t['statement']),'action':action,'tactic':actions[action],'kind':kind,'family':t['family']})
    for t in PRACTICE:one('pilot_'+t['id'],t,t['family'],'practice')
    for i,a in pairs:one(f'pilot_cal_{i}_act_{a}',CAL[i],a,'calibration_candidate')
    src+='end WilsonMillion\n'
    out={'source_sha256':H(src),'scope':'provisional routing enumeration using intended actions; no training/grade claim until all practice native labels pass; exact outcomes to be collected once; final prior assessments never accessed','practice':PRACTICE,'calibration':CAL,'candidate_pairs':pairs,'manifest':manifest,'provisional_trajectories':rows,'machine_candidate_states':warm,'base_sha':H(BASE.tobytes().hex()),'weaker_initial_sha':H(WEAK.tobytes().hex())}
    (P/'acceptance-pilot.lean').write_text(src);(P/'acceptance-pilot-manifest.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n')
    print(json.dumps({'practice':len(PRACTICE),'calibration':len(CAL),'unique_pairs':len(pairs),'total_declarations':len(manifest),'transition_rows':len(rows),'source_sha256':out['source_sha256']}))
if __name__=='__main__':build()
