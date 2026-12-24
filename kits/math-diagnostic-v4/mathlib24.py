import json, pathlib, concurrent.futures,sys
sys.path.insert(0,'/tmp/neo-lean-exam')
from mathlib_exam import attempt
root=pathlib.Path('/tmp/neo-lean-exam')
tasks=json.loads((root/'mathlib24-routed.json').read_text())
def go(t):
 c=attempt(t,t['reference'])
 if c['status']!='verified':return {**t,'control':c,'attempts':[],'solved':False}
 a=[]
 for tac in t['route']:
  r=attempt(t,tac);a.append(r)
  if r['status']=='verified':break
 return {**t,'control':c,'attempts':a,'solved':any(x['status']=='verified' for x in a)}
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
 rows=[]
 for i,r in enumerate(ex.map(go,tasks)):
  rows.append(r)
  if (i+1)%20==0:print('checked',i+1,'solved',sum(t['solved'] for t in rows),flush=True)
(root/'mathlib24-results.json').write_text(json.dumps(rows,ensure_ascii=False))
for split in ('fresh',):
 subset=[r for r in rows if r['split']==split];print(json.dumps({'split':split,'total':len(subset),'admitted':sum(r['control']['status']=='verified' for r in subset),'solved':sum(r['solved'] for r in subset),'attempts':sum(len(r['attempts']) for r in subset),'first':sum(r['solved'] and len(r['attempts'])==1 for r in subset),'families':{k:{'n':sum(r['family']==k for r in subset),'solved':sum(r['family']==k and r['solved'] for r in subset)} for k in sorted(set(r['family'] for r in subset))}}),flush=True)
