# Axiom handoff 0009 — adaptive classroom clock
Author: Uncle Ted.

Hypothesis: fixed 30-minute handoff cadence with adaptively assigned class content can improve throughput without sacrificing learning. Tested 2,000 triads/6,000 simulated learners, five policies, 36 attempts, block length 6, 1,080,000 attempts against previously Lean-checked bank. Same seeds and attempt budget, every capacity-constrained clock block assigns exactly one class to each of three learners using six possible permutations. Weakest clock maximizes summed mastery deficit, learned clock maximizes summed predictions from **actual saved fixed-encoder four-step teacher** (models/experimental-0001/teacher-checkpoint.json, version axiom-teacher-0002); use exact recorded weights with no retraining. Rigid clock rotates classes by phase; unrestricted adaptive changes each attempt, uniform samples. The actual agent here remains simulated Bayesian tactic learner, classes are topic proxies, and evaluation uses *retired* 11-theorem families as exploratory checks only, not blind novel proof success. Equal attempts do not guarantee equal CPU budget.

Results: rigid 73.8045%, weakest-clock 74.4939% (+0.6894 pp, paired SE 0.2364 pp), learned-clock 73.5939% (-0.2106 pp, SE 0.2491 pp), unrestricted adaptive 74.3985%, uniform 73.6273%. Small adaptive clock gain versus rigid, essentially tied with unrestricted adaptive; not a neural-teacher improvement. Keep weak-topic adaptive clock as research candidate alongside unrestricted rule; continue one teacher with learning-progress and cost objective. Build new theorem-family benchmark before more tuning; no automatic promotion or deployment. No paid compute or new compiler run in this block.

Reproduction: extract bank JSON from handoff 0005 and teacher checkpoint from committed model file; run below Node 24 with inputs bank and checkpoint. Raw measured result:
```json
{
  "triads": 2000,
  "learners": 6000,
  "policies": 5,
  "attempts": 1080000,
  "steps": 36,
  "classLength": 6,
  "means": {
    "rigid-clock": {
      "score": 0.7380454545454628,
      "deltaVsRigid": 0,
      "pairedSE": 0
    },
    "weakest-clock": {
      "score": 0.7449393939394037,
      "deltaVsRigid": 0.0068939393939393976,
      "pairedSE": 0.0023635143470837174
    },
    "learned-clock": {
      "score": 0.7359393939394028,
      "deltaVsRigid": -0.002106060606060607,
      "pairedSE": 0.0024905394688159613
    },
    "unrestricted-adaptive": {
      "score": 0.7439848484848575,
      "deltaVsRigid": 0.0059393939393939405,
      "pairedSE": 0.0030241288616560114
    },
    "uniform": {
      "score": 0.7362727272727342,
      "deltaVsRigid": -0.0017727272727272676,
      "pairedSE": 0.0031013695358927296
    }
  },
  "teacherVersion": "axiom-teacher-0002",
  "eval": "retired 11-theorem exploratory families; topic rotation proxy"
}
```
```js
function adaptiveClock(bank,checkpoint,N=2000,T=36,B=6) {
 const train=Array.from({length:3},(_,t)=>bank.rows.filter(r=>r.split==="train"&&r.topic===t)),test=bank.rows.filter(r=>r.split==="test"),[W,b,Q,c]=checkpoint.weights;
 const policies=["rigid-clock","weakest-clock","learned-clock","unrestricted-adaptive","uniform"],perms=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]];
 function rng(seed){let s=seed>>>0;return()=>{s=(Math.imul(s,1664525)+1013904223)>>>0;return s/4294967296}}
 function weak(s,k){let max=0;for(let a=0;a<6;a++){let i=k*6+a;max=Math.max(max,s.p[i]/(s.p[i]+s.n[i]))}return 1-max}
 function teacher(s,k){let x=Array(39).fill(0);for(let j=0;j<18;j++){let count=s.p[j]+s.n[j];x[j]=s.p[j]/count;x[18+j]=Math.log1p(count)/4} x[36+k]=1;
 let hidden=new Float64Array(32);for(let j=0;j<32;j++){let z=b[j];for(let a=0;a<39;a++)z+=W[a][j]*x[a];hidden[j]=Math.max(0,z)}
 let sum=0;for(let i=0;i<6;i++){let z=c[i];for(let j=0;j<32;j++)z+=Q[j][i]*hidden[j];sum+=z}return sum/6}
 let sums=Object.fromEntries(policies.map(p=>[p,{sum:0,diff:0,sq:0}]));
 for(let n=0;n<N;n++){
  const r=rng(7711+n*101),ds=Array.from({length:3},()=>Array.from({length:T+1},()=>Array.from({length:11},()=>r()))),scores=[];
  for(const p of policies){
   const students=Array.from({length:3},()=>({p:new Float64Array(18).fill(1),n:new Float64Array(18).fill(1)}));let topics=[0,1,2];
   for(let t=0;t<T;t++){
    if(t%B===0){let block=Math.floor(t/B);if(p==="rigid-clock")topics=[0,1,2].map(i=>(i+block)%3);
     else if(p==="weakest-clock"||p==="learned-clock"){let value=students.map(s=>[0,1,2].map(k=>p==="weakest-clock"?weak(s,k):teacher(s,k)));
      let best=-Infinity;for(const perm of perms){let v=perm.reduce((sum,k,i)=>sum+value[i][k],0)+1e-6*ds[0][t][perm[0]];if(v>best){best=v;topics=perm}}}
    }
    for(let g=0;g<3;g++){let s=students[g],d=ds[g][t],k=topics[g];if(p==="uniform"||p==="unrestricted-adaptive"){k=Math.floor(d[0]*3);if(p==="unrestricted-adaptive"&&t%4!==0){let best=-1;for(let j=0;j<3;j++){let v=weak(s,j)+.01*d[j+1];if(v>best){best=v;k=j}}}}
     let row=train[k][Math.floor(d[4]*train[k].length)],a=0,best=-1;for(let j=0;j<6;j++){let i=k*6+j,v=s.p[i]/(s.p[i]+s.n[i])+.15*d[5+j];if(v>best){best=v;a=j}}let i=k*6+a,success=row.success[a];s.p[i]+=success;s.n[i]+=1-success;
    }
   }
   let total=0;for(let g=0;g<3;g++){let s=students[g],a=[0,0,0];for(let k=0;k<3;k++){let best=-1;for(let j=0;j<6;j++){let i=k*6+j,v=s.p[i]/(s.p[i]+s.n[i])+1e-6*ds[g][T][5+j];if(v>best){best=v;a[k]=j}}}total+=test.reduce((sum,row)=>sum+row.success[a[row.topic]],0)/test.length}
   scores.push(total/3);
  }
  for(let i=0;i<policies.length;i++){let s=sums[policies[i]],d=scores[i]-scores[0];s.sum+=scores[i];s.diff+=d;s.sq+=d*d}
 }
return {triads:N,learners:3*N,policies:policies.length,attempts:3*N*T*policies.length,steps:T,classLength:B,means:Object.fromEntries(policies.map(p=>{let a=sums[p],d=a.diff/N;return[p,{score:a.sum/N,deltaVsRigid:d,pairedSE:Math.sqrt(Math.max(0,(a.sq/N-d*d)/N))}]})),teacherVersion:checkpoint.version,eval:"retired 11-theorem exploratory families; topic rotation proxy"}}

console.log(JSON.stringify(adaptiveClock(bank,checkpoint),null,2));
```
