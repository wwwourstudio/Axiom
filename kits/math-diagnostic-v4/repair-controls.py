import json,pathlib,concurrent.futures,sys
sys.path.insert(0,'/tmp/neo-lean-exam')
from exam import attempt
root=pathlib.Path('/tmp/neo-lean-exam');rows=json.loads((root/'mixed100-results.json').read_text())
bad=[i for i,t in enumerate(rows) if t['control']['status']!='verified']
def fix(i):
 t=rows[i]; ref='intros; simp [List.length_append, Nat.add_assoc] <;> omega'
 t={**t,'referenceRepair':ref,'originalControl':t['control'],'control':attempt(t,ref),'attempts':[],'solved':False}
 if t['control']['status']=='verified':
  for tac in t['route']:
   a=attempt(t,tac);t['attempts'].append(a)
   if a['status']=='verified':t['solved']=True;break
 return i,t
with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:
 for i,t in ex.map(fix,bad):rows[i]=t
(root/'mixed100-final.json').write_text(json.dumps(rows,ensure_ascii=False))
for split in ('original-retake','fresh'):
 s=[r for r in rows if r['split']==split];print(json.dumps({'split':split,'n':len(s),'admitted':sum(r['control']['status']=='verified' for r in s),'solved':sum(r['solved'] for r in s),'attempts':sum(len(r['attempts']) for r in s),'first':sum(r['solved'] and len(r['attempts'])==1 for r in s)}),flush=True)
