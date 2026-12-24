# Axiom handoff 0005 — Lean-core-checked curriculum rollout benchmark
Author: Uncle Ted.

## Abstract
200,000 simulated agent sessions and 3,600,000 practice attempts using an audited proof-outcome bank from Lean 4.19.0. Each distinct proof attempt was evaluated in its own compiler process. Adaptive rule-based tutoring beat uniform practice by 1.867 percentage points on an 11-theorem holdout. This is a real Lean-checked exercise bank combined with simulated learners, NOT a trained JEPA or independent novel theorem-solving.

## Methods
Official Lean Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release). 42 source declaration types obtained with #check from installed Lean core, audited transitive axioms from #print axioms, 21 train / 10 dev / 11 test by theorem family. 6 permitted tactics, 252 separate compiler jobs, 118 accepted (exit zero and approved axiom dependencies, no sorryAx). Existing core library remains accessible to tactics; this is recovering established theorems, not proving unseen mathematical truths. Development bank was reserved, not used to select this fixed rule. Topic labels are manually assigned metadata. Exactly 100,000 paired sessions per policy, 18 attempts with shared RNG schedule, same Bayesian tactic learner, uniform topic versus adaptive weakest estimated topic with periodic uniform review. Data are compiled core declarations only; no external pretraining. Scores evaluate one selected tactic per held-out theorem via cached exact compiler outcomes.

## Results and audit
Uniform 71.3387%; adaptive 73.2061%; difference 1.8674 points, paired Monte Carlo SE 0.0696 points (reflects sampling over toy learners only, not generalization over the 11 theorem tasks). Better 22.79%; worse 17.83%; ties 59.38%. Initial single-file compilation produced different 101/252 and 47.49% vs 46.03% scores; explicitly superseded by isolated runs. No claim of training from the entire Mathlib corpus. No paid compute.

## Next experiment
The training intervention establishes genuine checker feedback. Fit one fresh-weight residual JEPA-style teacher on observed learner-state/action/next-state transitions from TRAIN families only, then choose lessons based on predicted progress; compare against uniform and rule-based adaptive on fresh disjoint theorem families, equal attempt and compute budgets. Since results of this test are known, retire the 11-task holdout to development before tuning. Build larger verified core/Mathlib corpus from an audited compatible pin. Never promote solely on this simple exercise. All source and receipts below; reproduction requires Lean v4.19.0 and Python NumPy 2.3.5, mkdir -p /tmp/axiom-lean, set LEAN to the compiler executable, run script. 

## Results and per-declaration receipts
```json
{
  "compiler": "Lean (version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release)",
  "corpus_sha256": "fb99eda9b81b8a54c828861d24d94f5db271939f7f5b2cb5722a2f68e3a52158",
  "attempt_source_sha256": "490f4b8bdacb62b5ca1069712961d97068a4085b4fae36d8291eb9a48ca73353",
  "tactics": [
    "intros; rfl",
    "intros; simp",
    "intros; omega",
    "intros; simp_all",
    "intros; exact?",
    "intros; first | assumption | contradiction | decide"
  ],
  "rows": [
    {
      "name": "Nat.zero_add",
      "family": "nat_identity",
      "split": "train",
      "type": "∀ (n : Nat), 0 + n = n",
      "topic": 0,
      "success": [
        0,
        1,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.add_zero",
      "family": "nat_identity",
      "split": "train",
      "type": "∀ (n : Nat), n + 0 = n",
      "topic": 0,
      "success": [
        1,
        1,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.mul_one",
      "family": "nat_identity",
      "split": "train",
      "type": "∀ (n : Nat), n * 1 = n",
      "topic": 0,
      "success": [
        0,
        1,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.one_mul",
      "family": "nat_identity",
      "split": "train",
      "type": "∀ (n : Nat), 1 * n = n",
      "topic": 0,
      "success": [
        0,
        1,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.mul_zero",
      "family": "nat_identity",
      "split": "train",
      "type": "∀ (n : Nat), n * 0 = 0",
      "topic": 0,
      "success": [
        1,
        1,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.zero_mul",
      "family": "nat_identity",
      "split": "train",
      "type": "∀ (n : Nat), 0 * n = 0",
      "topic": 0,
      "success": [
        0,
        1,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.add_comm",
      "family": "nat_algebra",
      "split": "train",
      "type": "∀ (n m : Nat), n + m = m + n",
      "topic": 0,
      "success": [
        0,
        0,
        1,
        0,
        1,
        0
      ]
    },
    {
      "name": "Nat.add_assoc",
      "family": "nat_algebra",
      "split": "train",
      "type": "∀ (n m k : Nat), n + m + k = n + (m + k)",
      "topic": 0,
      "success": [
        0,
        0,
        1,
        0,
        1,
        0
      ]
    },
    {
      "name": "Nat.mul_comm",
      "family": "nat_algebra",
      "split": "train",
      "type": "∀ (n m : Nat), n * m = m * n",
      "topic": 0,
      "success": [
        0,
        0,
        0,
        0,
        1,
        0
      ]
    },
    {
      "name": "Nat.mul_assoc",
      "family": "nat_algebra",
      "split": "train",
      "type": "∀ (n m k : Nat), n * m * k = n * (m * k)",
      "topic": 0,
      "success": [
        0,
        0,
        0,
        0,
        1,
        0
      ]
    },
    {
      "name": "Nat.mul_add",
      "family": "nat_algebra",
      "split": "train",
      "type": "∀ (n m k : Nat), n * (m + k) = n * m + n * k",
      "topic": 0,
      "success": [
        0,
        0,
        0,
        0,
        1,
        0
      ]
    },
    {
      "name": "Nat.add_mul",
      "family": "nat_algebra",
      "split": "train",
      "type": "∀ (n m k : Nat), (n + m) * k = n * k + m * k",
      "topic": 0,
      "success": [
        0,
        0,
        0,
        0,
        1,
        0
      ]
    },
    {
      "name": "Nat.le_refl",
      "family": "nat_order",
      "split": "dev",
      "type": "∀ (n : Nat), n ≤ n",
      "topic": 0,
      "success": [
        0,
        1,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.le_succ",
      "family": "nat_order",
      "split": "dev",
      "type": "∀ (n : Nat), n ≤ n.succ",
      "topic": 0,
      "success": [
        0,
        1,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.zero_le",
      "family": "nat_order",
      "split": "dev",
      "type": "∀ (n : Nat), 0 ≤ n",
      "topic": 0,
      "success": [
        0,
        1,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.add_le_add_right",
      "family": "nat_order",
      "split": "dev",
      "type": "∀ {n m : Nat}, n ≤ m → ∀ (k : Nat), n + k ≤ m + k",
      "topic": 0,
      "success": [
        0,
        0,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.add_le_add_left",
      "family": "nat_order",
      "split": "dev",
      "type": "∀ {n m : Nat}, n ≤ m → ∀ (k : Nat), k + n ≤ k + m",
      "topic": 0,
      "success": [
        0,
        0,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.le_trans",
      "family": "nat_order",
      "split": "dev",
      "type": "∀ {n m k : Nat}, n ≤ m → m ≤ k → n ≤ k",
      "topic": 0,
      "success": [
        0,
        0,
        1,
        0,
        1,
        0
      ]
    },
    {
      "name": "Nat.add_left_cancel",
      "family": "nat_cancel",
      "split": "test",
      "type": "∀ {n m k : Nat}, n + m = n + k → m = k",
      "topic": 0,
      "success": [
        0,
        0,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.add_right_cancel",
      "family": "nat_cancel",
      "split": "test",
      "type": "∀ {n m k : Nat}, n + m = k + m → n = k",
      "topic": 0,
      "success": [
        0,
        0,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "Nat.sub_add_cancel",
      "family": "nat_cancel",
      "split": "test",
      "type": "∀ {n m : Nat}, m ≤ n → n - m + m = n",
      "topic": 0,
      "success": [
        0,
        0,
        1,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.nil_append",
      "family": "list_append",
      "split": "train",
      "type": "∀ {α : Type u_1} (as : List α), [] ++ as = as",
      "topic": 1,
      "success": [
        1,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.append_nil",
      "family": "list_append",
      "split": "train",
      "type": "∀ {α : Type u_1} (as : List α), as ++ [] = as",
      "topic": 1,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.append_assoc",
      "family": "list_append",
      "split": "train",
      "type": "∀ {α : Type u_1} (as bs cs : List α), as ++ bs ++ cs = as ++ (bs ++ cs)",
      "topic": 1,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.map_append",
      "family": "list_append",
      "split": "train",
      "type": "∀ {α : Type u_1} {β : Type u_2} {f : α → β} {l₁ l₂ : List α},\n  List.map f (l₁ ++ l₂) = List.map f l₁ ++ List.map f l₂",
      "topic": 1,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.length_append",
      "family": "list_size",
      "split": "dev",
      "type": "∀ {α : Type u_1} {as bs : List α}, (as ++ bs).length = as.length + bs.length",
      "topic": 1,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.length_reverse",
      "family": "list_size",
      "split": "dev",
      "type": "∀ {α : Type u_1} {as : List α}, as.reverse.length = as.length",
      "topic": 1,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.length_cons",
      "family": "list_size",
      "split": "dev",
      "type": "∀ {α : Type u_1} {a : α} {as : List α}, (a :: as).length = as.length + 1",
      "topic": 1,
      "success": [
        1,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.length_nil",
      "family": "list_size",
      "split": "dev",
      "type": "∀ {α : Type u_1}, [].length = 0",
      "topic": 1,
      "success": [
        0,
        0,
        0,
        0,
        0,
        0
      ]
    },
    {
      "name": "List.reverse_reverse",
      "family": "list_reverse",
      "split": "test",
      "type": "∀ {α : Type u_1} (as : List α), as.reverse.reverse = as",
      "topic": 1,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.reverse_append",
      "family": "list_reverse",
      "split": "test",
      "type": "∀ {α : Type u_1} {as bs : List α}, (as ++ bs).reverse = bs.reverse ++ as.reverse",
      "topic": 1,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.reverse_cons",
      "family": "list_reverse",
      "split": "test",
      "type": "∀ {α : Type u_1} {a : α} {as : List α}, (a :: as).reverse = as.reverse ++ [a]",
      "topic": 1,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "List.map_id",
      "family": "list_reverse",
      "split": "test",
      "type": "∀ {α : Type u_1} (l : List α), List.map id l = l",
      "topic": 1,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "and_self",
      "family": "logic_easy",
      "split": "train",
      "type": "∀ (p : Prop), (p ∧ p) = p",
      "topic": 2,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "or_self",
      "family": "logic_easy",
      "split": "train",
      "type": "∀ (p : Prop), (p ∨ p) = p",
      "topic": 2,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "true_and",
      "family": "logic_easy",
      "split": "train",
      "type": "∀ (p : Prop), (True ∧ p) = p",
      "topic": 2,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "false_or",
      "family": "logic_easy",
      "split": "train",
      "type": "∀ (p : Prop), (False ∨ p) = p",
      "topic": 2,
      "success": [
        0,
        1,
        0,
        1,
        1,
        0
      ]
    },
    {
      "name": "not_false",
      "family": "logic_easy",
      "split": "train",
      "type": "¬False",
      "topic": 2,
      "success": [
        0,
        1,
        0,
        1,
        1,
        1
      ]
    },
    {
      "name": "and_comm",
      "family": "logic_symmetry",
      "split": "test",
      "type": "∀ {a b : Prop}, a ∧ b ↔ b ∧ a",
      "topic": 2,
      "success": [
        0,
        0,
        0,
        0,
        1,
        0
      ]
    },
    {
      "name": "or_comm",
      "family": "logic_symmetry",
      "split": "test",
      "type": "∀ {a b : Prop}, a ∨ b ↔ b ∨ a",
      "topic": 2,
      "success": [
        0,
        0,
        0,
        0,
        1,
        0
      ]
    },
    {
      "name": "and_assoc",
      "family": "logic_symmetry",
      "split": "test",
      "type": "∀ {a b c : Prop}, (a ∧ b) ∧ c ↔ a ∧ b ∧ c",
      "topic": 2,
      "success": [
        0,
        0,
        0,
        0,
        1,
        0
      ]
    },
    {
      "name": "or_assoc",
      "family": "logic_symmetry",
      "split": "test",
      "type": "∀ {a b c : Prop}, (a ∨ b) ∨ c ↔ a ∨ b ∨ c",
      "topic": 2,
      "success": [
        0,
        0,
        0,
        0,
        1,
        0
      ]
    }
  ],
  "core_declarations": 42,
  "distinct_compiler_attempts": 252,
  "verified_attempts": 118,
  "split_counts": {
    "train": 21,
    "dev": 10,
    "test": 11
  },
  "rollouts": 200000,
  "attempts": 3600000,
  "steps_per_session": 18,
  "heldout_tasks": 11,
  "uniform": 0.7133872727272726,
  "adaptive": 0.7320609090909092,
  "paired_difference": 0.01867363636363636,
  "paired_mc_se": 0.0006962790948713529,
  "better": 0.22791,
  "worse": 0.17827,
  "tied": 0.59382,
  "note": "Actual pinned Lean core proof outcome bank; repeated rollouts simulate a simple tactic learner and adaptive curriculum, not JEPA weights or novel theorem proving. exact? and simp can retrieve existing library theorems."
}
```

## Tested reproduction script
```python
import os, re, json, subprocess, tempfile, pathlib, hashlib, sys
import numpy as np
LEAN=os.environ.get("LEAN","/tmp/axiom-lean/lean-4.19.0-linux/bin/lean")
groups={
"nat_identity":["Nat.zero_add","Nat.add_zero","Nat.mul_one","Nat.one_mul","Nat.mul_zero","Nat.zero_mul"],
"nat_algebra":["Nat.add_comm","Nat.add_assoc","Nat.mul_comm","Nat.mul_assoc","Nat.mul_add","Nat.add_mul"],
"nat_order":["Nat.le_refl","Nat.le_succ","Nat.zero_le","Nat.add_le_add_right","Nat.add_le_add_left","Nat.le_trans"],
"nat_cancel":["Nat.add_left_cancel","Nat.add_right_cancel","Nat.sub_add_cancel"],
"list_append":["List.nil_append","List.append_nil","List.append_assoc","List.map_append"],
"list_size":["List.length_append","List.length_reverse","List.length_cons","List.length_nil"],
"list_reverse":["List.reverse_reverse","List.reverse_append","List.reverse_cons","List.map_id"],
"logic_easy":["and_self","or_self","true_and","false_or","not_false"],
"logic_symmetry":["and_comm","or_comm","and_assoc","or_assoc"]}
split={"nat_identity":"train","nat_algebra":"train","nat_order":"dev","nat_cancel":"test","list_append":"train","list_size":"dev","list_reverse":"test","logic_easy":"train","logic_symmetry":"test"}
tactics=["intros; rfl","intros; simp","intros; omega","intros; simp_all","intros; exact?","intros; first | assumption | contradiction | decide"]
allowed={"propext","Classical.choice","Quot.sound"}
def run(s,p):
 p.write_text(s)
 return subprocess.run([LEAN,str(p)],capture_output=True,text=True,timeout=120)
def axiom_line(out,name):
 m=re.search(r"'"+re.escape(name)+r"' (does not depend on any axioms|depends on axioms: \[([^\]]*)\])",out)
 return m is not None and set((m.group(2) or "").replace(" ","").split(","))- {""} <= allowed
with tempfile.TemporaryDirectory() as td:
 p=pathlib.Path(td)/"Corpus.lean"
 names=[(g,n) for g,ns in groups.items() for n in ns]
 # Extract exactly the installed core declaration types; no fabricated statements.
 src="import Lean\n"+"\n".join(f"#check @{n}\n#print axioms {n}" for g,n in names)
 check=run(src,p)
 if check.returncode: raise RuntimeError(check.stdout+check.stderr)
 out=check.stdout
 rows=[]
 for g,n in names:
  m=re.search(r"^@?"+re.escape(n)+r" : (.*?)(?=^'"+re.escape(n)+r"' )",out,re.M|re.S)
  if not m or not axiom_line(out,n): raise RuntimeError("Unapproved or missing source "+n)
  rows.append({"name":n,"family":g,"split":split[g],"type":m.group(1).strip(),"topic":0 if g.startswith("nat") else 1 if g.startswith("list") else 2})
 from concurrent.futures import ThreadPoolExecutor
 tasks=[(i,j,row,t) for i,row in enumerate(rows) for j,t in enumerate(tactics)]
 def isolated(task):
  i,j,row,t=task
  name=f"trial_{i}_{j}"
  source=f"import Lean\nuniverse u_1 u_2\nset_option maxHeartbeats 100000\ntheorem {name} : {row['type']} := by {t}\n#print axioms {name}\n"
  p=pathlib.Path(td)/f"{name}.lean"
  trial=run(source,p)
  return i,j,source,trial.stdout+trial.stderr,int(trial.returncode==0 and axiom_line(trial.stdout,name))
 for row in rows:row["success"]=[0]*len(tactics)
 with ThreadPoolExecutor(max_workers=4) as pool:
  checked=list(pool.map(isolated,tasks))
 for i,j,source,log,ok in checked:rows[i]["success"][j]=ok
 attempts_source="\n".join(x[2] for x in checked)
 if not any(sum(r["success"])==0 for r in rows): pass
 # Strict checker evidence retained; failed proofs may produce sorryAx, never count.
 bank=np.array([r["success"] for r in rows],dtype=np.float32)
 topic=np.array([r["topic"] for r in rows])
 trainids=[np.where(np.array([r["split"]=="train" for r in rows])&(topic==k))[0] for k in range(3)]
 testids=np.where(np.array([r["split"]=="test" for r in rows]))[0]
 dev_ids=np.where(np.array([r["split"]=="dev" for r in rows]))[0]
 if not all(len(x) for x in trainids): raise RuntimeError("Missing topic")
 N=100000; T=18; rng=np.random.default_rng(20261224)
 # Each rollout is a tiny Bayesian tactic learner; identical seeds across conditions.
 seed=20261224
 def rollout(policy):
  rng=np.random.default_rng(seed)
  pos=np.ones((N,3,len(tactics)),np.float32); neg=pos.copy()
  for t in range(T):
   mean=pos/(pos+neg)
   randomtopic=rng.integers(0,3,N)
   # Teacher policy: target weakest estimated skill, alternate uniform/review;
   # deterministic comparator, not a trained JEPA.
   if policy=="adaptive":
    chosen=np.argmin(np.max(mean,axis=2)+.01*rng.random((N,3)),axis=1)
    k=np.where(t%4==0,randomtopic,chosen)
   else:
    rng.random((N,3));k=randomtopic
   rr=rng.random(N); ids=np.empty(N,dtype=int)
   for z in range(3):
    mask=k==z; ids[mask]=trainids[z][np.minimum((rr[mask]*len(trainids[z])).astype(int),len(trainids[z])-1)]
   idx=np.arange(N); action=np.argmax(mean[idx,k]+.15*rng.random((N,len(tactics))),axis=1)
   success=bank[ids,action];pos[idx,k,action]+=success;neg[idx,k,action]+=1-success
  best=np.argmax(pos/(pos+neg)+1e-6*rng.random(pos.shape),axis=2)
  scores=np.zeros(N)
  for i in testids:scores+=bank[i,best[:,topic[i]]]
  return scores/len(testids)
 u=rollout("uniform");a=rollout("adaptive");delta=a-u
 result={"compiler":subprocess.check_output([LEAN,"--version"],text=True).strip(),"corpus_sha256":hashlib.sha256(src.encode()).hexdigest(),"attempt_source_sha256":hashlib.sha256(attempts_source.encode()).hexdigest(),"tactics":tactics,"rows":rows,"core_declarations":len(rows),"distinct_compiler_attempts":len(rows)*len(tactics),"verified_attempts":int(bank.sum()),"split_counts":{s:sum(r["split"]==s for r in rows) for s in ("train","dev","test")},"rollouts":2*N,"attempts":2*N*T,"steps_per_session":T,"heldout_tasks":len(testids),"uniform":float(u.mean()),"adaptive":float(a.mean()),"paired_difference":float(delta.mean()),"paired_mc_se":float(delta.std(ddof=1)/np.sqrt(N)),"better":float((delta>0).mean()),"worse":float((delta<0).mean()),"tied":float((delta==0).mean()),"note":"Actual pinned Lean core proof outcome bank; repeated rollouts simulate a simple tactic learner and adaptive curriculum, not JEPA weights or novel theorem proving. exact? and simp can retrieve existing library theorems."}
 pathlib.Path("/tmp/axiom-lean/receipts.json").write_text(json.dumps(result,indent=2))
 pathlib.Path("/tmp/axiom-lean/compiler-proof-log.txt").write_text("\n".join(x[3] for x in checked))
 print(json.dumps({k:v for k,v in result.items() if k!="rows"},indent=2))

```
