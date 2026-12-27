#!/usr/bin/env python3
"""Parse independently executed pinned Lean action matrix. Fail closed on absent audits."""
import argparse, collections, hashlib, json, re, pathlib
p=argparse.ArgumentParser()
p.add_argument("manifest"); p.add_argument("source"); p.add_argument("native_log"); p.add_argument("output")
p.add_argument("--native-exit",type=int,required=True)
p.add_argument("--model-sha256",default="d6d49848c573438edfbc6aaf28c2e3c6011b17ad170bfb3416c423596ee7c299")
a=p.parse_args()
m=json.loads(pathlib.Path(a.manifest).read_text())
s=pathlib.Path(a.source).read_bytes(); log=pathlib.Path(a.native_log).read_bytes(); text=log.decode("utf-8","replace")
def blob(b): return hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()
assert blob(s)=="945153c43655c6f63e577346051c1cda302d1ab7", "unexpected frozen source"
assert m["actions"]==["rfl","simp","intros; omega","decide","simp_all; omega","exact?","grind"]
lines=s.decode().splitlines()
audits=collections.defaultdict(list)
for q in re.finditer(r"'([^']+)' (?:depends on axioms: \[([\s\S]*?)\]|does not depend on any axioms)",text):
    axioms=[x.strip() for x in (q.group(2) or "").split(",") if x.strip()]
    audits[q.group(1)].append(axioms)
errors=collections.defaultdict(list)
for q in re.finditer(r"(?m)^.*?\.lean:(\d+):(\d+):\s*error:\s*(.*)$",text):
    errors[int(q.group(1))].append(q.group(3)[:240])
# A global import/parser diagnostic prevents labeling any absent per-theorem trace as failure.
case_lines={j for row in m["rows"] for t in row["tests"] for j in range(t["line"]-1,t["line"]+3)}
post_lines={t["postIsolationLine"] for row in m["rows"] for t in row["tests"]}
global_errors=[(n,v) for n,v in errors.items() if n not in case_lines or n in post_lines]
if "CURRICULUM ISOLATION FAIL" in text: global_errors.append(("isolation",["named practice declaration retained"]))
allowed={"propext","Classical.choice","Quot.sound"}
seen=set(); family_split={}; summary=collections.Counter(); actions=[collections.Counter() for _ in m["actions"]]
receipt={"sourceBlob":blob(s),"sourceSHA256":hashlib.sha256(s).hexdigest(),"logBlob":blob(log),"logSHA256":hashlib.sha256(log).hexdigest(),"nativeExit":a.native_exit,"toolchain":m["toolchain"],"modelSHA256":a.model_sha256}
for row in m["rows"]:
    assert row["id"] not in seen;seen.add(row["id"])
    old=family_split.setdefault(row["family"],row["split"]);assert old==row["split"],"family leakage"
    matrix=[]; details=[]
    assert len(row["tests"])==7
    for i,t in enumerate(row["tests"]):
        assert t["action"]==i and t["label"]==m["actions"][i]
        name=t["name"];n=t["line"]; local=name.split(".")[-1]
        assert lines[n-1].strip().startswith("theorem "+local+" ") and lines[n-1].endswith(" := by "+t["label"])
        assert lines[n].strip()== "#print axioms "+local
        assert "getEnv).contains `"+name in lines[t["postIsolationLine"]-1]
        es=[e for j in range(n-1,n+3) for e in errors.get(j,[])]
        ax=audits.get(name,[])
        if global_errors or len(ax)>1:
            v=None;status="unknown_global_or_repeated_audit"
        elif ax and set(ax[0])<=allowed and not es:
            v=True;status="native_accepted"
        elif es or (ax and not set(ax[0])<=allowed):
            v=False;status="native_rejected"
        else:
            v=None;status="unknown_missing_audit"
        matrix.append(v); details.append({"action":i,"status":status,"axioms":ax[0] if len(ax)==1 else None,"diagnostic":es})
        summary[status]+=1;actions[i][status]+=1
    row["nativeAccepted"]=matrix;row["nativeDetails"]=details;row["nativeReceipt"]=receipt
    if row["split"]=="negative-control" and any(x is True for x in matrix):
        raise AssertionError("negative control unexpectedly accepted; inspect actual declaration")
m["receipt"]=receipt;m["globalNativeErrors"]=global_errors;m["matrixSummary"]=dict(summary)
m["byAction"]={k:dict(v) for k,v in zip(m["actions"],actions)}
m["bySplit"]={}
for split in sorted(set(r["split"] for r in m["rows"])):
    rs=[r for r in m["rows"] if r["split"]==split]
    m["bySplit"][split]={"goals":len(rs),"atLeastOneAccepted":sum(any(x is True for x in r["nativeAccepted"]) for r in rs),"allSevenKnown":sum(all(x is not None for x in r["nativeAccepted"]) for r in rs)}
pathlib.Path(a.output).write_text(json.dumps(m,ensure_ascii=False,indent=2)+"\n")
print(json.dumps({"receipt":receipt,"matrixSummary":m["matrixSummary"],"byAction":m["byAction"],"bySplit":m["bySplit"]},indent=2))
