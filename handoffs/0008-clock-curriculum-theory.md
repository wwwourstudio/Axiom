# Axiom handoff 0008 — clock-oriented learning-progress JEPA
Author: Uncle Ted.

## Research hypothesis and primary literature
Axiom should predict expected durable proof-learning gain per compiler-second, not merely next-state error. Recent [Language-Reasoning JEPA, Dec 21 2026](https://arxiv.org/abs/2612.35332) is particularly relevant: action-conditioned latent reasoning transitions plus a temporal-difference goal-distance head. Its experiments concern deduction and arithmetic tasks; transfer to Lean is not demonstrated. [LeJEPA](https://arxiv.org/abs/2511.08544) proposes regularization toward isotropic latent embeddings; compare against EMA target encoder, do not assume either wins. [S-JEPA](https://arxiv.org/abs/2611.09302) motivates predictive uncertainty (in images, not proof tasks). [I-JEPA](https://arxiv.org/abs/2301.08243) motivates structured masking; [V-JEPA 2](https://arxiv.org/abs/2506.09985) motivates action-conditioned planning; [Teacher-Student Curriculum Learning](https://arxiv.org/abs/1707.00183) motivates measured progress and forgetting; [LeanDojo](https://arxiv.org/abs/2306.15626) motivates extracted dependency retrieval; [STP](https://arxiv.org/abs/2502.00212) and [DeepSeek-Prover-V2](https://arxiv.org/abs/2504.21801) motivate checked subgoal construction and frontier practice. Adopt methods, no pretrained weights, no outside training texts; only licensed compiled Lean core and Mathlib, and derived verified outcomes.

Define a learner state z comprising proof-goal dependencies, skill uncertainty, and recent verified ability, lesson a, cost C(a)>0 (actual compiler time plus compute) and h-step verified gain Delta in a dedicated training probe set excluding final heldout theorem families. Hypothesize selecting actions maximizing E[Delta | z,a]/C(a) + beta*uncertainty - lambda*forgetting risk; constrain exploration, attempt budget and training scope. Use learner improvement, not proof-checker success on one easy exercise, as teacher target. One shared learner network with specialty heads and one teacher/controller initially, rotating classes (premise, proof, repair) every 30 minutes, measured handoff and 90-minute full cohort cycle. Try learned context/target encoders (EMA or SIGReg comparison), hard negatives and dependency masks, multi-step outcome/value predictions, reuse exact compiled checks, sparse exploratory trials; only independent Lean authorizes proof acceptance. Compare independent specialist teacher variants under equal total compute as research, not deployed hierarchy.

## Clock simulation
Using previous handoff 0005's verified outcome bank, 12,000 identical seeded simulated tactic learners across 4 curricula, 36 attempts each. Three topic groups (Nat/List/logic) are a **proxy**, not actual premise/proof/repair stations nor three trained JEPA instructors. Each cohort starts at a different phase, clock6 rotates after 6 attempts, interleave1 rotates after each attempt, uniform samples topics, adaptive targets lowest estimated max tactic reliability with periodic uniform exploration. Old 11-theorem held-out results are now exploratory only, not fresh blind evaluation. 48,000 sessions, 1,728,000 attempts. Uniform 73.8765%, clock6 73.8242%, interleaved 73.5485%, adaptive 74.8303%. Clock difference -0.0523 pp vs uniform (paired MC SE .2239 pp); adaptive +0.9538 pp (SE .1873 pp), sampling variation over simulated learners only. Rigid rotation no significant improvement in this toy test. Keep adaptive baseline; benchmark adaptive clock where progress controls class content/review, and compare actual shared network and separate specialty heads on new verified theorem families at matched FLOPs/seconds. No promotion, no guarantee.

## Raw and reproducible
```json
{
  "learners": 12000,
  "steps": 36,
  "policies": 4,
  "rollouts": 48000,
  "attempts": 1728000,
  "exploratoryFamilies": 11,
  "means": {
    "uniform": {
      "score": 0.7387651515152428,
      "deltaVsUniform": 0,
      "pairedSE": 0,
      "tieInclusiveWinRate": 0.6066666666666667
    },
    "clock6": {
      "score": 0.7382424242425154,
      "deltaVsUniform": -0.0005227272727272719,
      "pairedSE": 0.0022394098705968745,
      "tieInclusiveWinRate": 0.61075
    },
    "interleave1": {
      "score": 0.7354848484849414,
      "deltaVsUniform": -0.0032803030303030375,
      "pairedSE": 0.00213218719099426,
      "tieInclusiveWinRate": 0.6009166666666667
    },
    "adaptive": {
      "score": 0.7483030303031308,
      "deltaVsUniform": 0.009537878787878713,
      "pairedSE": 0.001873050102063755,
      "tieInclusiveWinRate": 0.6275
    }
  }
}
```
Extract bank JSON from handoffs/0005-lean-verified-rollouts.md; save bank.json. Run below with Node 24.x by defining bank = JSON.parse(readFileSync('bank.json','utf8')). No new compiler outcomes or actual neural teacher training occurred in this particular simulation.
```js
function clockTest(bank,N=12000,T=36){
const rows=bank.rows,train=Array.from({length:3},(_,t)=>rows.filter(r=>r.split==="train"&&r.topic===t)),dev=rows.filter(r=>r.split==="test");
const policies=["uniform","clock6","interleave1","adaptive"];
function rng(seed){let s=seed>>>0;return()=>{s=(Math.imul(s,1664525)+1013904223)>>>0;return s/4294967296}}
let stats=Object.fromEntries(policies.map(p=>[p,{sum:0,sq:0,paired:0,pairedSq:0,wins:0}]));
for(let n=0;n<N;n++){
 const r=rng(n*31+20261224),phase=n%3,draw=Array.from({length:T+1},()=>Array.from({length:11},()=>r())),scores=[];
 for(const policy of policies){
  let pos=new Float64Array(18).fill(1),neg=new Float64Array(18).fill(1);
  for(let t=0;t<T;t++){
   const d=draw[t];let topic=Math.floor(3*d[0]);
   if(policy==="clock6")topic=(phase+Math.floor(t/6))%3;
   if(policy==="interleave1")topic=(phase+t)%3;
   if(policy==="adaptive"&&t%4!==0){let best=Infinity;for(let k=0;k<3;k++){let m=0;for(let a=0;a<6;a++){let i=k*6+a;m=Math.max(m,pos[i]/(pos[i]+neg[i]))}m+=.01*d[k+1];if(m<best){best=m;topic=k}}}
   let id=train[topic][Math.floor(d[4]*train[topic].length)],a=0,best=-1;
   for(let j=0;j<6;j++){let i=topic*6+j,v=pos[i]/(pos[i]+neg[i])+.15*d[5+j];if(v>best){best=v;a=j}}
   let i=topic*6+a,s=id.success[a];pos[i]+=s;neg[i]+=1-s;
  }
  const bestTactics=Array(3).fill(0);for(let k=0;k<3;k++){let best=-1;for(let j=0;j<6;j++){let i=k*6+j,v=pos[i]/(pos[i]+neg[i])+1e-6*draw[T][5+j];if(v>best){best=v;bestTactics[k]=j}}}
  const score=dev.reduce((s,x)=>s+x.success[bestTactics[x.topic]],0)/dev.length; scores.push(score);
 }
 const max=Math.max(...scores);for(let i=0;i<policies.length;i++){let s=scores[i],d=s-scores[0],x=stats[policies[i]];x.sum+=s;x.sq+=s*s;x.paired+=d;x.pairedSq+=d*d;x.wins+=s===max?1:0}
}
return {learners:N,steps:T,policies:policies.length,rollouts:N*4,attempts:N*T*4,exploratoryFamilies:dev.length,means:Object.fromEntries(policies.map(p=>{let s=stats[p],m=s.paired/N;return[p,{score:s.sum/N,deltaVsUniform:m,pairedSE:Math.sqrt(Math.max(0,(s.pairedSq/N-m*m)/N)),tieInclusiveWinRate:s.wins/N}]}))}}

console.log(JSON.stringify(clockTest(bank),null,2));
```
