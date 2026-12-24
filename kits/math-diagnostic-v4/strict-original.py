import json,pathlib,concurrent.futures,sys
sys.path.insert(0,'/tmp/neo-lean-exam');from exam import attempt
root=pathlib.Path('/tmp/neo-lean-exam');tasks=json.loads((root/'strict-original-routed.json').read_text())
def go(t):
 a=[]
 for tac in t['route']:
  r=attempt(t,tac);a.append(r)
  if r['status']=='verified':break
 return {**t,'attempts':a,'solved':any(x['status']=='verified' for x in a)}
with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:rows=list(ex.map(go,tasks))
(root/'strict-original-results.json').write_text(json.dumps(rows,ensure_ascii=False))
print(json.dumps({'total':len(rows),'solved':sum(r['solved'] for r in rows),'first':sum(r['solved'] and len(r['attempts'])==1 for r in rows),'missed':[{'id':r['id'],'family':r['family'],'statement':r['statement']} for r in rows if not r['solved']],'attempts':sum(len(r['attempts']) for r in rows)}),flush=True)
