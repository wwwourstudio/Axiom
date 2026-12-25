import json, re, subprocess, tempfile, pathlib, math
MODEL=json.loads(pathlib.Path(__file__).with_name("base-plus-adapter.json").read_text())
LEAN="/tmp/neo-lean/lean-4.37.0-rc2-linux/bin/lean"
def choose(goal):
    v=[0.0]*64
    s=goal.lower()
    for i in range(len(s)-2):
        h=2166136261
        for c in s[i:i+3]: h=((h^ord(c))*16777619)&0xffffffff
        v[h%64]+=1
    n=max(1,math.hypot(*v)); v=[x/n for x in v]
    p,a=MODEL["base"],MODEL["adapter"]
    scores=[p["weights"]["b"][i]+sum(w*x for w,x in zip(p["weights"]["w"][i],v))+a[i][-1]+sum(w*x for w,x in zip(a[i],v)) for i in range(7)]
    return p["actions"][max(range(7),key=lambda i:scores[i])]
def normalize(q):
    s=q.lower().strip()
    words="zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty".split()
    for i,w in enumerate(words): s=re.sub(r"\b"+w+r"\b",str(i),s)
    return s
def translate(q):
    s=normalize(q)
    m=re.fullmatch(r"(\d+) tables seat (\d+) people each[.!] can (\d+) people sit\?",s)
    if m:
        t,k,n=map(int,m.groups()); total=t*k
        proposition=f"({n} : Nat) ≤ {t} * {k}"
        return ("seating",proposition if n<=total else f"¬ ({proposition})",f"{'Yes' if n<=total else 'No'}. There are {total} seats for {n} people.")
    m=re.fullmatch(r"(\d+) boxes contain (\d+) items each[.!] how many items are there\?",s)
    if m:
        x,y=map(int,m.groups());return ("total",f"({x} : Nat) * {y} = {x*y}",f"There are {x*y} items.")
    m=re.fullmatch(r"there are (\d+) tickets[,.] (\d+) are sold[.!] how many remain\?",s)
    if m:
        x,y=map(int,m.groups())
        if y>x:return None
        return ("remaining",f"({x} : Nat) - {y} = {x-y}",f"{x-y} tickets remain.")
    return None
def respond(question):
    plan=translate(question)
    if not plan: return {"question":question,"status":"unsupported","answer":"I need a different task specialist or more information."}
    kind,goal,answer=plan; tactic=choose(goal)
    source=f"import Lean\nset_option maxHeartbeats 50000 in\ntheorem response : {goal} := by\n  {tactic}\n#print axioms response\n"
    with tempfile.TemporaryDirectory() as tmp:
        file=pathlib.Path(tmp)/"Answer.lean";file.write_text(source)
        run=subprocess.run([LEAN,str(file)],capture_output=True,text=True,timeout=10)
    output=run.stdout+run.stderr
    ok=run.returncode==0 and "sorryAx" not in output and "error:" not in output and "'response' depends on axioms:" in output
    return {"question":question,"kind":kind,"lean":goal,"neoTactic":tactic,"verified":ok,"status":"verified" if ok else "failed","answer":answer if ok else "I could not verify the answer.","audit":output.strip()}
if __name__=="__main__":
    tests=[
      ("Four tables seat six people each. Can 23 people sit?","Yes. There are 24 seats for 23 people."),
      ("Three tables seat eight people each. Can 25 people sit?","No. There are 24 seats for 25 people."),
      ("7 tables seat 9 people each. Can 63 people sit?","Yes. There are 63 seats for 63 people."),
      ("Six boxes contain twelve items each. How many items are there?","There are 72 items."),
      ("13 boxes contain 5 items each. How many items are there?","There are 65 items."),
      ("There are 87 tickets, 39 are sold. How many remain?","48 tickets remain."),
      ("There are 20 tickets. 20 are sold. How many remain?","0 tickets remain."),
      ("What goes in a hot dog bun?",None),
      ("Create an image of a garden.",None),
      ("There are 8 tickets, 12 are sold. How many remain?",None)
    ]
    results=[respond(q) for q,_ in tests]
    for result,(_,expected) in zip(results,tests): result["expected"]=expected;result["passed"]=result["answer"]==expected if expected is not None else result["status"]=="unsupported"
    print(json.dumps({"results":results,"verified":sum(r["status"]=="verified" for r in results),"correct":sum(r["passed"] for r in results)},indent=2))

