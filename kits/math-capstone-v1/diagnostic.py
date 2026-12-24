import json,pathlib,subprocess,tempfile,re,time,concurrent.futures,hashlib
root=pathlib.Path('/tmp/neo-lean-exam');lean=root/'lean-4.37.0-rc2-linux/bin/lean'
pre=(root/'capstone-prelude.txt').read_text();ls=json.loads((root/'capstone-routed.json').read_text());by={x['id']:x for x in ls}
def closure(t):
 seen=set()
 def go(x):
  for d in x['deps']:
   if d not in seen:seen.add(d);go(by[d])
 go(t);return [x for x in ls if x['id'] in seen]
def run(t,tactic):
 deps=closure(t)
 s=pre+'\n'+''.join(f"theorem {d['id']} {d['signature']} := by\n  {d['proof']}\n" for d in deps)+f"\ntheorem {t['id']} {t['signature']} := by\n  {tactic}\n#print axioms {t['id']}\nend NeoCapstone\n"
 with tempfile.TemporaryDirectory(dir=root) as td:
  p=pathlib.Path(td)/'Task.lean';p.write_text(s);start=time.monotonic()
  try:
   r=subprocess.run([str(lean),str(p)],capture_output=True,text=True,timeout=25);out=r.stdout+'\n'+r.stderr
   match=re.search(r"'NeoCapstone\."+re.escape(t['id'])+r"' depends on axioms: \[([^\]]*)\]",out)
   ax=[x.strip() for x in match.group(1).split(',') if x.strip()] if match else ([] if f"'NeoCapstone.{t['id']}' does not depend on any axioms" in out else None)
   ok=r.returncode==0 and ax is not None and all(a in ['propext','Quot.sound','Classical.choice'] for a in ax)
   return {'tactic':tactic,'verified':ok,'ms':(time.monotonic()-start)*1000,'axioms':ax,'sourceHash':hashlib.sha256(s.encode()).hexdigest(),'diagnostic':out[-900:] if not ok else ''}
  except subprocess.TimeoutExpired:return {'tactic':tactic,'verified':False,'ms':25000,'timeout':True}
def go(t):
 a=[]
 for tactic in t['route']:
  r=run(t,tactic);a.append(r)
  if r['verified']:break
 return {**t,'verified':any(x['verified'] for x in a),'attempts':a,'scaffold':[x['id'] for x in closure(t)]}
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
 rows=[]
 for i,t in enumerate(ex.map(go,ls)):
  rows.append(t);print(t['id'],t['verified'],len(t['attempts']),flush=True)
(root/'capstone-diagnostic.json').write_text(json.dumps(rows,ensure_ascii=False))
print(json.dumps({'n':len(rows),'passed':sum(t['verified'] for t in rows),'attempts':sum(len(t['attempts']) for t in rows),'missed':[t['id'] for t in rows if not t['verified']],'scaffolded':True}),flush=True)
