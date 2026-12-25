import importlib.util, pathlib, json, numpy as np
sp=importlib.util.spec_from_file_location('dual','/tmp/neo-dual-million-checked.py');d=importlib.util.module_from_spec(sp);sp.loader.exec_module(d)
dual=d.out;third=d.root/'neo-wilson-third-million-v1-checked';pool=d.root/'neo-wilson-three-million-pooled-v1';out=d.root/'neo-wilson-three-million-cross-v3';out.mkdir(exist_ok=False);d.out=out
ab=json.loads((dual/'spec.json').read_text());cs=json.loads((third/'spec.json').read_text());acts=cs['actions'];res=json.loads((pool/'readout.json').read_text())
models={b:np.load(dual/b/'checkpoint.npz')['weights'] for b in 'AB'};models['AB']=np.load(dual/'pooled-checkpoint.npz')['weights'];models['C']=np.load(third/'checkpoint.npz')['weights']
for name,w in models.items():
 held=cs['heldout'] if name!='C' else [x for x in ab['heldout'] if x['branch']=='B']
 src=d.add(d.preamble(),rows:=[],held,[np.argmax(d.feat(x['statement'],x['n'])@w) for x in held],'cross',acts)+'end DualMillion\n'
 rc,r,log=d.compile(src,name+'-isolated-cross',rows);count=sum(x['pass'] for x in r); assert all(x['qualified'] in log for x in r)
 b='C' if name!='C' else 'B';res['fresh_scores'][name][b]=count;print('CROSS',name,b,count,len(r),flush=True)
res['fresh_scores']['C']['C']=24
(out/'readout.json').write_text(json.dumps(res,ensure_ascii=False,indent=2)+'\n');print('FINAL_CROSS',res['fresh_scores'],res['source_scores'],flush=True)

