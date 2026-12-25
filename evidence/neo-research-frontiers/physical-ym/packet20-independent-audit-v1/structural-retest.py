import importlib.util,json,hashlib,re,numpy as np,sys
sp=importlib.util.spec_from_file_location('packet','/tmp/neo-packet20-v1.py');p=importlib.util.module_from_spec(sp);sp.loader.exec_module(p);d=p.d;w=p.w
root=p.out;out=p.home/'neo-wilson-packet20-independent-structural-v1';out.mkdir(exist_ok=False);d.out=out
trained=np.load(root/'checkpoint.npz')['weights'];assert hashlib.sha256((root/'checkpoint.npz').read_bytes()).hexdigest()=='835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81';base=p.base
def reverse_relation(s):
 for op,flip in [('≤','≥'),('<','>'),('=','=')]:
  if op in s:
   left,right=s.split(op,1);return right.strip()+flip+left.strip()
 return s
def variant(j,n,k):
 src=p.g(j,n);prefix,tail=src.split(',',1);m=re.match(r'∀\s+(.+?):\s*ℝ\s*$',prefix)
 if not m:raise ValueError(prefix)
 vars=m.group(1).split();parts=tail.strip().split(' → ');prem=parts[:-1];concl=parts[-1];action=p.new[j]
 mm=re.match(r'intro\s+([^;]+);(.*)',action,re.S)
 if not mm:raise ValueError(action)
 names=mm.group(1).split();assert len(names)==len(vars)+len(prem),(j,names,vars,prem)
 if k==0:
  final=reverse_relation(concl);gold=action
  if final!=concl and '=' in concl and '≤' not in concl and '<' not in concl:gold='intro '+' '.join(names)+'; symm;'+mm.group(2)
  return prefix+', '+(' → '.join(prem+[final])),gold
 revvars=list(reversed(vars));revprem=list(reversed(prem));revnames=list(reversed(names[:len(vars)]))+list(reversed(names[len(vars):]))
 return '∀ '+' '.join(revvars)+':ℝ, '+' → '.join(revprem+[concl]),'intro '+' '.join(revnames)+';'+mm.group(2)
records=[]
for j in range(20):
 for k in range(2):
  n=24000001+j*1000+k*37;g,a=variant(j,n,k);records.append({'name':f'struct_{j}_{k}','family':j,'n':n,'statement':g,'transformation':'reverse conclusion orientation' if k==0 else 'reverse quantifier and premise order','gold':a})
spec={'source_spec_sha':hashlib.sha256((root/'spec.json').read_bytes()).hexdigest(),'checkpoint_sha':'835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81','records':records,'scope':'40 structural rephrasings of known conditional schemas; no new physical theorem or training'}
(out/'spec.json').write_text(json.dumps(spec,ensure_ascii=False,indent=2)+'\n')
src=p.pre;rows=[]
for x in records:
 name='gold_'+x['name'];line=src.count('\n')+1;src+='theorem '+name+' : '+x['statement']+' := by '+x['gold']+'\n#print axioms '+name+'\n';rows.append({**x,'qualified':'DualMillion.'+name,'line':line,'action':x['gold']})
src+='end DualMillion\n';rc,gold,log=d.compile(src,'gold',rows);print('STRUCT_GOLD',sum(x['pass'] for x in gold),len(gold),rc,flush=True)
if rc or not all(x['pass'] for x in gold):sys.exit(2)
results={}
for mode,W in [('frozen',base),('trained',trained)]:
 allrows=[]
 for start in [0,20]:
  src=w.pre();rows=[]
  for x in records[start:start+20]:
   scores=d.feat(x['statement'],x['n'])@W;rank=np.argsort(scores)[-2:][::-1]
   for k,i in enumerate(rank):
    action=p.acts[int(i)];name=f'{mode}_{k}_{x["name"]}';line=src.count('\n')+1;src+='theorem '+name+' : '+x['statement']+' := by '+action+'\n#print axioms '+name+'\n';rows.append({**x,'rank':k+1,'score':float(scores[i]),'action_id':int(i),'qualified':'DualMillion.'+name,'line':line,'action':action})
  src+='end DualMillion\n';_,rr,log=d.compile(src,mode+'_'+str(start),rows);allrows+=rr
  print(mode,start,'complete',sum(x['pass'] for x in rr),len(rr),flush=True)
 names={x['name'] for x in allrows};assert len(names)==40
 results[mode]={'top1':sum(any(x['pass'] and x['rank']==1 for x in allrows if x['name']==n) for n in names),'top2':sum(any(x['pass'] for x in allrows if x['name']==n) for n in names),'count':len(names),'records':allrows}
(out/'readout.json').write_text(json.dumps(results,ensure_ascii=False,indent=2)+'\n');print('STRUCT_RESULT',{k:{a:b for a,b in v.items() if a!='records'} for k,v in results.items()},flush=True)

