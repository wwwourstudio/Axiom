import json,pathlib,concurrent.futures,sys
sys.path.insert(0,'/tmp/neo-lean-exam');from exam import attempt
root=pathlib.Path('/tmp/neo-lean-exam');tasks=json.loads((root/'strict-all-routed.json').read_text())
def go(t):
 a=[]
 for tac in t['route']:
  r=attempt(t,tac);a.append(r)
  if r['status']=='verified':break
 return {**t,'attempts':a,'solved':any(x['status']=='verified' for x in a)}
with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:
 rows=[]
 for i,t in enumerate(ex.map(go,tasks)):
  rows.append(t)
  if (i+1)%24==0:print('checked',i+1,flush=True)
(root/'strict-all-results.json').write_text(json.dumps(rows,ensure_ascii=False))
for split in dict.fromkeys(t['split'] for t in rows):
 s=[x for x in rows if x['split']==split];print(json.dumps({'split':split,'n':len(s),'solved':sum(t['solved'] for t in s),'first':sum(t['solved'] and len(t['attempts'])==1 for t in s),'misses':[t['id'] for t in s if not t['solved']],'attempts':sum(len(t['attempts']) for t in s)}),flush=True)
