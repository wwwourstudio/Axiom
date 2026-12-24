import json,pathlib,concurrent.futures,sys
sys.path.insert(0,'/tmp/neo-lean-exam')
from exam import attempt
root=pathlib.Path('/tmp/neo-lean-exam')
tasks=json.loads((root/'ineq-strict-full-output.json').read_text())
def go(t):
 if not t['generated']:return {**t,'attempt':{'status':'abstained'}}
 return {**t,'attempt':attempt(t,t['generated'])}
with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:
 rows=list(ex.map(go,tasks))
(root/'ineq-strict-full-results.json').write_text(json.dumps(rows,ensure_ascii=False))
print(json.dumps({split:{'total':sum(x['split']==split for x in rows),'verified':sum(x['split']==split and x['attempt']['status']=='verified' for x in rows)} for split in sorted(set(x['split'] for x in rows))}),flush=True)
