import pathlib,json,os,signal
R=pathlib.Path.home()/'NeoRuntime'
s=(R/'neo_log_fork_teams.py').read_text()
exec(s[:s.index('# Independently validate')])
prior=json.loads((R/'neo-log-team-ledger.json').read_text())
assert prior['verified']['Q18']['verified']
D='(Set.Ioi (0.5:ℝ))';G='(fun x : ℝ => Real.sqrt x * Real.log x)';H='(fun x : ℝ => Real.sqrt (2*x) * Real.log (2*x))';L='((2:ℝ) • (LinearMap.id : ℝ →ₗ[ℝ] ℝ))'
C='(fun x : ℝ => Real.log 4 / 3 * x)';A='(fun x : ℝ => Real.log x + Real.sqrt (2*x) * Real.log (2*x))';F='(fun x : ℝ => Real.log x + Real.sqrt (2*x) * Real.log (2*x) - Real.log 4 / 3 * x)'
nodes={
 'Q19':{'statement':f'ConcaveOn ℝ {D} {F}','children':['Q19sum','Q19lin']},
 'Q19sum':{'statement':f'ConcaveOn ℝ {D} {A}','children':['Q19log','Q19sqrtlog']},
 'Q19log':{'statement':f'ConcaveOn ℝ {D} Real.log','children':['Q19log0','Q19subset','Q19convexdomain']},
 'Q19log0':{'statement':'ConcaveOn ℝ (Set.Ioi (0:ℝ)) Real.log','children':['Q19strictlog']},
 'Q19strictlog':{'statement':'StrictConcaveOn ℝ (Set.Ioi (0:ℝ)) Real.log','children':[]},
 'Q19subset':{'statement':f'{D} ⊆ Set.Ioi (0:ℝ)','children':[]},
 'Q19convexdomain':{'statement':f'Convex ℝ {D}','children':[]},
 'Q19sqrtlog':{'statement':f'ConcaveOn ℝ {D} {H}','children':['Q19comp','Q19preimage','Q19fun']},
 'Q19comp':{'statement':f'ConcaveOn ℝ ({L} ⁻¹\' Set.Ioi (1:ℝ)) ({G} ∘ {L})','children':['Q19sqrt1']},
 'Q19sqrt1':{'statement':f'ConcaveOn ℝ (Set.Ioi (1:ℝ)) {G}','children':['Q19strictsqrt']},
 'Q19strictsqrt':{'statement':f'StrictConcaveOn ℝ (Set.Ioi (1:ℝ)) {G}','children':[]},
 'Q19preimage':{'statement':f'{L} ⁻¹\' Set.Ioi (1:ℝ) = {D}','children':[]},
 'Q19fun':{'statement':f'({G} ∘ {L}) = {H}','children':[]},
 'Q19lin':{'statement':f'ConvexOn ℝ {D} {C}','children':['Q19nonneg','Q19id']},
 'Q19nonneg':{'statement':'0 ≤ Real.log (4:ℝ) / 3','children':[]},
 'Q19id':{'statement':f'ConvexOn ℝ {D} (id : ℝ → ℝ)','children':['Q19convexdomain']},
}





import concurrent.futures
from neo_distinct_routes import assign_routes
# Teacher-assisted reconstruction of the lost Q1–17 local proof files.
# Mathematical route adapted from Mathlib, Bertrand.lean, Patrick Stevens and Bolton Bailey,
# Apache-2.0. Do not import the completed Bertrand theorem or invoke it by name.
base_imports='import NeoVerified22\nimport NeoVerified23\nimport Mathlib.NumberTheory.Primorial\nset_option linter.all false\nopen Nat Finset\nopen scoped Finset\n'
imports=base_imports
P='∀ n : ℕ, 2 < n → (∀ p : ℕ, p.Prime → n < p → 2*n < p) → '
R='(Finset.range (2*n/3+1))'
S=f'({R}.filter Nat.Prime)'
L=f'({S}.filter (fun p => p ≤ Nat.sqrt (2*n)))'
H=f'({S}.filter (fun p => ¬ p ≤ Nat.sqrt (2*n)))'
F='(fun p : ℕ => p ^ (Nat.centralBinom n).factorization p)'
def prod(S):return f'(∏ p ∈ {S}, {F} p)'
nodes={}
def add(k,statement,deps,routes):
 nodes[k]={'statement':statement,'children':deps,'routes':[(f'route-{i}',t) for i,t in enumerate(routes)]}
add('Q24lower','∀ n : ℕ, 512 ≤ n → 4^n < n * n.centralBinom',[],['intro n hn; exact Nat.four_pow_lt_mul_centralBinom n (by omega)'])
add('Q24positive','∀ n : ℕ, 2 < n → 0 < n',[],['intros; omega'])
add('Q24noFactor','∀ n p : ℕ, ¬ p.Prime → p ^ (n.centralBinom).factorization p = 1',[],['intro n p hp; rw [Nat.factorization_eq_zero_of_not_prime n.centralBinom hp, Nat.pow_zero]','intro n p hp; simp [Nat.factorization_eq_zero_of_not_prime n.centralBinom hp]'])
add('Q24range',P+f'n.centralBinom = {prod(R)}',['Q24noFactor'],["""intro n n_large no_prime
  refine (Eq.trans ?_ n.prod_pow_factorization_centralBinom).symm
  apply Finset.prod_subset
  · grw [Nat.div_le_self]
  intro x hx h2x
  rw [Finset.mem_range, Nat.lt_succ_iff] at hx h2x
  rw [not_le, div_lt_iff_lt_mul three_pos, mul_comm x] at h2x
  obtain h | h : ¬ x.Prime ∨ x ≤ n := by simpa [imp_iff_not_or, hx.not_gt] using no_prime x
  · exact neo_Q24noFactor n x h
  · rw [factorization_centralBinom_of_two_mul_self_lt_three_mul n_large h h2x, Nat.pow_zero]"""])
add('Q24filter',f'∀ n : ℕ, {prod(S)} = {prod(R)}',['Q24noFactor'],["""intro n
  refine Finset.prod_filter_of_ne fun p _ h => ?_
  contrapose h
  exact neo_Q24noFactor n p h"""])
add('Q24partition',f'∀ n : ℕ, {prod(S)} = {prod(L)} * {prod(H)}',[],['intro n; symm; exact Finset.prod_filter_mul_prod_filter_not _ _ _'])
add('Q24smallPoint','∀ n p : ℕ, 0 < n → p ^ n.centralBinom.factorization p ≤ 2*n',[],['intro n p hn; exact pow_factorization_choose_le (mul_pos two_pos hn)'])
add('Q24count',f'∀ n : ℕ, {L}.card ≤ Nat.sqrt (2*n)',[],["""intro n
  have h : #(Finset.Icc 1 (Nat.sqrt (2*n))) = Nat.sqrt (2*n) := by rw [Nat.card_Icc, Nat.add_sub_cancel]
  refine (Finset.card_le_card fun x hx => ?_).trans h.le
  obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hx
  exact Finset.mem_Icc.mpr ⟨(Finset.mem_filter.1 h1).2.one_lt.le, h2⟩"""])
add('Q24smallProduct',f'∀ n : ℕ, 2 < n → {prod(L)} ≤ (2*n)^Nat.sqrt (2*n)',['Q24positive','Q24smallPoint','Q24count'],["""intro n hn
  refine (Finset.prod_le_prod fun p _ => neo_Q24smallPoint n p (neo_Q24positive n hn)).trans ?_
  rw [Finset.prod_const]
  exact pow_right_mono₀ (by omega : 1 ≤ 2*n) (neo_Q24count n)"""])
add('Q24largePoint','∀ n p : ℕ, p.Prime → Nat.sqrt (2*n) < p → p ^ n.centralBinom.factorization p ≤ p',[],["""intro n p hp hs
  refine (pow_right_mono₀ hp.one_lt.le ?_).trans (pow_one p).le
  exact Nat.factorization_choose_le_one (sqrt_lt'.mp hs)"""])
add('Q24largeProduct',f'∀ n : ℕ, {prod(H)} ≤ 4^(2*n/3)',['Q24largePoint'],["""intro n
  refine le_trans ?_ (primorial_le_four_pow (2*n/3))
  refine (Finset.prod_le_prod fun p hp => (?_ : p ^ n.centralBinom.factorization p ≤ p)).trans ?_
  · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hp
    exact neo_Q24largePoint n p (Finset.mem_filter.1 h1).2 (not_le.1 h2)
  refine Finset.prod_le_prod_of_subset_of_one_le (Finset.filter_subset _ _) ?_
  exact fun p hp _ => (Finset.mem_filter.1 hp).2.one_lt.le"""])
add('Q24upper',P+'n.centralBinom ≤ (2*n)^Nat.sqrt (2*n) * 4^(2*n/3)',['Q24range','Q24filter','Q24partition','Q24smallProduct','Q24largeProduct'],["""intro n hn hprime
  rw [neo_Q24range n hn hprime, ← neo_Q24filter n, neo_Q24partition n]
  exact Nat.mul_le_mul (neo_Q24smallProduct n hn) (neo_Q24largeProduct n)"""])
add('Q24large','∀ n : ℕ, 512 ≤ n → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n',['Q24upper','Q24lower'],["""intro n hn
  have hlow := neo_Q24lower n hn
  by_contra h
  push_neg at h
  have hup := neo_Q24upper n (by omega) (fun p hp hnp => h p hp hnp)
  have hmul := Nat.mul_le_mul_left n hup
  rw [← Nat.mul_assoc] at hmul
  exact (not_lt_of_ge (hmul.trans (neo_Q22 n hn))) hlow"""])
add('Q24','∀ n : ℕ, n ≠ 0 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n',['Q24large'],['intro n hn\n  by_cases h : 512 ≤ n\n  · exact neo_Q24large n h\n  · exact neo_Q23 n hn (by omega)','intro n hn\n  rcases lt_or_ge n 512 with h | h\n  · exact neo_Q23 n hn h\n  · exact neo_Q24large n h'])
old=json.loads((ROOT/'neo-bertrand-resume-ledger.json').read_text());ledger=old['verified'];board=old['events']
def save_log():
 (ROOT/'neo-bertrand-complete-ledger.json').write_text(json.dumps({'checkpoint':CHECKPOINT,'nodes':nodes,'verified':ledger,'events':board,'maxParallelNativeChecks':2,'timeoutSeconds':10,'mode':'reference-assisted reconstruction of lost proofs, not independent Neo exam'},indent=2))
def verify(goal,candidate,proof_imports=None):
 text=(proof_imports if proof_imports is not None else imports)+'\nset_option maxHeartbeats 220000\ntheorem neo_team_goal : '+goal+' := by\n  '+candidate['tactic']+'\n#print axioms neo_team_goal\n'
 with tempfile.TemporaryDirectory(dir=ROOT) as d:
  path=pathlib.Path(d)/'Goal.lean';path.write_text(text)
  start=time.monotonic()
  p=subprocess.Popen(['/usr/bin/time','-l',str(LAKE),'env','/bin/bash','-c','export LEAN_PATH="$HOME/NeoRuntime/proofcache:$LEAN_PATH"; exec "$@"','bash',str(LEAN),str(path)],cwd=MATHLIB,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True,start_new_session=True)
  try:stdout,stderr=p.communicate(timeout=json.loads((ROOT/'neo-proof-budget.json').read_text())['proofSearchSeconds'])
  except subprocess.TimeoutExpired:
   os.killpg(p.pid,signal.SIGKILL);stdout,stderr=p.communicate()
   return {**candidate,'verified':False,'timeout':True,'seconds':time.monotonic()-start,'diagnostic':stdout[:1000]}
  log=stdout+stderr
  m=re.search(r"'neo_team_goal' depends on axioms: \[([^\]]*)\]",log)
  ax=[a.strip() for a in m[1].split(',') if a.strip()] if m else ([] if "'neo_team_goal' does not depend on any axioms" in log else None)
  ok=p.returncode==0 and ax is not None and 'sorryAx' not in log and all(a in ('propext','Classical.choice','Quot.sound') for a in ax)
  rss=re.search(r'(\d+)\s+maximum resident set size',log);cpu=re.search(r'([\d.]+) user\s+([\d.]+) sys',log)
  return {**candidate,'verified':ok,'axioms':ax,'seconds':time.monotonic()-start,'cpuSeconds':sum(map(float,cpu.groups())) if cpu else None,'peakRSSBytes':int(rss[1]) if rss else None,'sourceHash':hashlib.sha256(text.encode()).hexdigest(),'diagnostic':stdout[:1600]+stderr[:200] if not ok else ''}






board.append({'event':'reassign-all-completed-teams','teams':list(ledger),'target':['Q24'],'inheritedNotes':list(range(len(board)))});save_log()
board.append({'event':'assign-all-teams','teams':{k:{'statement':v['statement'],'dependencySlots':v['children']} for k,v in nodes.items()}});save_log()
def scope(k,passed):
 needed=set()
 def visit(d):
  if d in needed:return
  for c in nodes[d]['children']:visit(c)
  needed.add(d)
 for d in nodes[k]['children']:visit(d)
 return (base_imports if k in ('Q24large','Q24') else 'import Mathlib.Data.Nat.Choose.Factorization\nimport Mathlib.NumberTheory.Primorial\nset_option linter.all false\nopen Nat Finset\nopen scoped Finset\n')+''.join(f'\ntheorem neo_{d} : {nodes[d]["statement"]} := by\n  {v["result"]["tactic"]}\n' for d,v in passed.items() if d in needed)
def run_team(k,passed):
 sc=scope(k,passed);results=[]
 for typ,t in nodes[k]['routes']:
  result=verify(nodes[k]['statement'],{'team':k,'routeType':typ,'tactic':t},sc);results.append(result)
  if result['verified']:break
 return k,results
attempted=set();running={}
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
 while 'Q24' not in ledger:
  for k,v in nodes.items():
   if k not in ledger and k not in attempted and k not in running.values() and all(d in ledger for d in v['children']):
    board.append({'node':k,'event':'slots-resolved','dependencies':v['children']});running[pool.submit(run_team,k,dict(ledger))]=k
  save_log()
  if not running:break
  done,_=concurrent.futures.wait(running,return_when=concurrent.futures.FIRST_COMPLETED)
  for f in done:
   k,results=f.result();running.pop(f);attempted.add(k)
   for result in results:
    board.append({'node':k,'proofCheck':result})
    if result['verified']:ledger[k]={'verified':True,'result':result}
   if k in ledger:board.append({'node':k,'event':'dependency-verified'})
   save_log();print('Q24',k,k in ledger,flush=True)
print('RESULT','Q24','verified' if 'Q24' in ledger else 'blocked',len(ledger),len(nodes),flush=True)
if 'Q24' in ledger:
 lean=base_imports+''.join(f'\ntheorem neo_{k} : {nodes[k]["statement"]} := by\n  {v["result"]["tactic"]}\n#print axioms neo_{k}\n' for k,v in ledger.items())
 (ROOT/'proofcache/NeoBertrandFinal.lean').write_text(lean)
