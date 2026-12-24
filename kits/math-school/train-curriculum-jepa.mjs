// Axiom small JEPA-style curriculum teacher on actual Lean-checked student updates.
// Author: Uncle Ted. No simulated outcomes; learning transitions arise from real SGD on verified labels.
import fs from 'node:fs';
import {pathToFileURL} from 'node:url';
const subjects=['Nat','Int','Bool'],actions=['rfl','simp','intros; omega','decide','simp_all; omega'];
const F=160,S=6,L=8,CLASSES=12;
function rng(seed){let x=seed>>>0;return ()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296;};}
const sigmoid=x=>1/(1+Math.exp(-Math.max(-50,Math.min(50,x))));
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const avg=a=>a.reduce((s,x)=>s+x,0)/Math.max(1,a.length);
const matrix=(r,n,m,scale)=>Array.from({length:n},()=>Array.from({length:m},()=>scale*(r()-.5)));
const forward=(w,b,x)=>w.map((row,i)=>dot(row,x)+b[i]);
const clamp=x=>Math.max(0,Math.min(1,x));
function makeFeatures(row){
 const f=Array(F).fill(0),s=row.statement.toLowerCase(),a=actions.indexOf(row.tactic);
 let n=0;
 for(let i=0;i<s.length-2;i++){let h=2166136261;for(const c of s.slice(i,i+3))h=Math.imul(h^c.charCodeAt(0),16777619);f[32*a+(h>>>0)%32]++;n++;}
 const norm=Math.max(1,Math.sqrt(f.reduce((s,x)=>s+x*x,0)));return f.map(x=>x/norm);
}
function validate(rows){
 if(rows.length!==120||rows.some(x=>!actions.includes(x.tactic)||!['verified','rejected'].includes(x.status)||x.status==='verified'&&(!Array.isArray(x.axioms)||x.axioms.some(a=>!['propext','Classical.choice','Quot.sound'].includes(a)))))throw Error('Invalid verified bank');
 const train=rows.filter(x=>x.split==='train'),dev=rows.filter(x=>x.split==='dev'),test=rows.filter(x=>x.split==='test');
 if(train.length!==60||dev.length!==20||test.length!==40)throw Error('Unexpected family split');
 const read=a=>a.map(x=>({...x,f:makeFeatures(x),y:Number(x.status==='verified')}));
 const teach=[],probes=[];
 for(const name of subjects){const sub=train.filter(x=>x.family===name),ids=[...new Set(sub.map(x=>x.id))];if(ids.length!==4)throw Error('Unexpected train-family structure');
   teach.push(read(sub.filter(x=>ids.slice(0,3).includes(x.id))));probes.push(read(sub.filter(x=>x.id===ids[3])));
 }
 return {teach,probes,dev:read(dev),test:read(test)};
}
function initStudent(seed){const r=rng(seed);return Array.from({length:F},()=>.08*(r()-.5));}
function lesson(w,rows){
 for(const a of rows){const e=a.y-sigmoid(dot(w,a.f));for(let j=0;j<F;j++)w[j]+=.2*(e*a.f[j]-.0005*w[j]);}
}
function evaluate(w,rows){
 const ids=[...new Set(rows.map(x=>x.id))];
 let first=0,solved=0,attempts=0,cost=0;
 for(const id of ids){const sorted=rows.filter(x=>x.id===id).sort((a,b)=>dot(w,b.f)-dot(w,a.f)||actions.indexOf(a.tactic)-actions.indexOf(b.tactic));first+=sorted[0].y;for(const a of sorted){attempts++;cost+=a.ms;if(a.y){solved++;break;}}}
 return {n:ids.length,first,solved,attempts,cachedMs:cost};
}
function state(w,probes){
 const loss=probes.map(rows=>avg(rows.map(a=>{const p=Math.max(1e-7,Math.min(1-1e-7,sigmoid(dot(w,a.f))));return -a.y*Math.log(p)-(1-a.y)*Math.log(1-p);})));
 const first=probes.map(rows=>evaluate(w,rows).first);
 return [...loss.map(x=>1/(1+x)),...first];
}
function trajectory(seed,data){
 const w=initStudent(seed),r=rng(seed^19381),out=[];
 for(let i=0;i<CLASSES;i++){const s=state(w,data.probes),action=Math.floor(r()*3);lesson(w,data.teach[action]);out.push({s,action,y:state(w,data.probes)});}
 return out;
}
function initTeacher(){
 const r=rng(987),e=matrix(r,L,S,.25),eb=Array(L).fill(0);
 return {e,eb,t:e.map(a=>a.slice()),tb:eb.slice(),p:matrix(r,L,L+3,.25),pb:Array(L).fill(0),d:matrix(r,S,L,.25),db:Array(S).fill(0)};
}
function latent(w,b,s){return forward(w,b,s).map(Math.tanh);}
function advance(t,s,action){const z=latent(t.e,t.eb,s),input=[...z,...subjects.map((_,i)=>+(i===action))],pred=forward(t.p,t.pb,input).map(Math.tanh);return {z,input,pred,yhat:forward(t.d,t.db,pred)};}
function update(t,x){
 const {z,input,pred,yhat}=advance(t,x.s,x.action),target=latent(t.t,t.tb,x.y);
 const rec=forward(t.d,t.db,z),gy=yhat.map((v,i)=>.8*(v-x.y[i])/S),gr=rec.map((v,i)=>.8*(v-x.s[i])/S);
 const gpred=pred.map((v,i)=>(2*(v-target[i])/L+gy.reduce((n,g,k)=>n+g*t.d[k][i],0))*(1-v*v));
 const gz=z.map((v,i)=>(gpred.reduce((n,g,k)=>n+g*t.p[k][i],0)+gr.reduce((n,g,k)=>n+g*t.d[k][i],0))*(1-v*v));
 const lr=.035;
 for(let k=0;k<S;k++){for(let i=0;i<L;i++)t.d[k][i]-=lr*(gy[k]*pred[i]+gr[k]*z[i]);t.db[k]-=lr*(gy[k]+gr[k]);}
 for(let k=0;k<L;k++){for(let i=0;i<input.length;i++)t.p[k][i]-=lr*gpred[k]*input[i];t.pb[k]-=lr*gpred[k];for(let i=0;i<S;i++)t.e[k][i]-=lr*gz[k]*x.s[i];t.eb[k]-=lr*gz[k];}
 // Slowly moving target encoder; reconstruction term anchors measured state and monitors collapse.
 for(let k=0;k<L;k++){for(let i=0;i<S;i++)t.t[k][i]=.995*t.t[k][i]+.005*t.e[k][i];t.tb[k]=.995*t.tb[k]+.005*t.eb[k];}
}
export function experiment(rows){
 const d=validate(rows),train=Array.from({length:64},(_,i)=>trajectory(301+i*701,d)).flat(),validation=Array.from({length:16},(_,i)=>trajectory(200003+i*619,d)).flat();
 const t=initTeacher();for(let ep=0;ep<24;ep++)for(const x of train)update(t,x);
 const pMSE=avg(validation.map(x=>avg(advance(t,x.s,x.action).yhat.map((v,i)=>(v-x.y[i])**2))));
 const bMSE=avg(validation.map(x=>avg(x.s.map((v,i)=>(v-x.y[i])**2))));
 const latentStates=validation.map(x=>latent(t.t,t.tb,x.y));
 const latentVar=avg(Array.from({length:L},(_,i)=>{const m=avg(latentStates.map(z=>z[i]));return avg(latentStates.map(z=>(z[i]-m)**2));}));
 function run(seed,strategy){const w=initStudent(seed),r=rng(seed^37);const history=[];for(let c=0;c<CLASSES;c++){
  let s=state(w,d.probes),a;
  if(strategy==='random')a=Math.floor(r()*3);
  else if(strategy==='rotation')a=c%3;
  else if(strategy==='weakest')a=s.slice(0,3).indexOf(Math.min(...s.slice(0,3)));
  else {const scores=subjects.map((_,action)=>{const next=advance(t,s,action).yhat.map(clamp);return avg(next.slice(0,3))+.25*avg(next.slice(3));});a=scores.indexOf(Math.max(...scores));}
  lesson(w,d.teach[a]);history.push(a);
 }return {dev:evaluate(w,d.dev),test:evaluate(w,d.test),history,student:w};}
 const results={};for(const policy of ['random','rotation','weakest','jepa']){const rr=Array.from({length:24},(_,i)=>run(400009+i*733,policy));results[policy]={
  devFirst:avg(rr.map(x=>x.dev.first)),testFirst:avg(rr.map(x=>x.test.first)),testSolved:avg(rr.map(x=>x.test.solved)),testAttempts:avg(rr.map(x=>x.test.attempts)),cachedTestMs:avg(rr.map(x=>x.test.cachedMs)),lessonCounts:subjects.map((_,k)=>rr.reduce((n,x)=>n+x.history.filter(a=>a===k).length,0))
 };}
 return {trainTransitions:train.length,validationTransitions:validation.length,gradientUpdates:train.length*24,studentUpdatesPerComparison:CLASSES*15,predictionMSE:pMSE,persistenceMSE:bMSE,meanTargetLatentVariance:latentVar,results,checkpoint:{version:'experimental-actual-math-curriculum-jepa-v1',teacher:t}};
}

/** Frozen-policy experiment: no teacher retraining, no fresh test labels used in assignment. */
export function coverageExperiment(rows, freshRows, checkpoint) {
 const d=validate(rows);
 if(checkpoint.version!=='experimental-actual-math-curriculum-jepa-v1')throw Error('Wrong teacher version');
 const t=checkpoint.teacher;
 for(const [k,shape] of Object.entries({e:[8,6],eb:[8],t:[8,6],tb:[8],p:[8,11],pb:[8],d:[6,8],db:[6]})){
  const check=(v,sh)=>sh.length?Array.isArray(v)&&v.length===sh[0]&&v.every(x=>check(x,sh.slice(1))):Number.isFinite(v);
  if(!check(t[k],shape))throw Error('Malformed teacher '+k);
 }
 if(freshRows.length!==60||freshRows.some(x=>x.split!=='test'||!['Prod','Sum','String'].includes(x.family)||!actions.includes(x.tactic)||!['verified','rejected'].includes(x.status)||x.status==='verified'&&(!Array.isArray(x.axioms)||x.axioms.some(a=>!['propext','Classical.choice','Quot.sound'].includes(a)))))throw Error('Invalid follow-up exam');
 const ids=[...new Set(freshRows.map(x=>x.id))];
 if(ids.length!==12||ids.some(id=>{const rs=freshRows.filter(x=>x.id===id);return rs.length!==5||new Set(rs.map(x=>x.tactic)).size!==5||new Set(rs.map(x=>x.statement)).size!==1||new Set(rs.map(x=>x.family)).size!==1||!rs.some(x=>x.status==='verified');}))throw Error('Incomplete fresh task matrix');
 const test=freshRows.map(x=>({...x,f:makeFeatures(x),y:Number(x.status==='verified')}));
 const families=['Prod','Sum','String'];
 const scores=(s)=>subjects.map((_,action)=>{const next=advance(t,s,action).yhat.map(clamp);return avg(next.slice(0,3))+.25*avg(next.slice(3));});
 function run(seed,policy){
  const w=initStudent(seed),r=rng(seed^37),history=[],count=[0,0,0],start=state(w,d.probes);
  let policyMs=0;
  for(let c=0;c<CLASSES;c++){
   const s=state(w,d.probes);let a;const then=performance.now();
   if(policy==='random')a=Math.floor(r()*3);
   else if(policy==='rotation')a=c%3;
   else if(policy==='weakest')a=s.slice(0,3).indexOf(Math.min(...s.slice(0,3)));
   else {
    const rank=scores(s).map((score,i)=>({score,i})).sort((a,b)=>b.score-a.score||a.i-b.i);
    if(policy==='jepa')a=rank[0].i;
    else {
     // Three lessons minimum per subject; forbid three consecutive lessons.
     // Enumerate remaining short sequences to ensure the live choice never makes coverage infeasible.
     function feasible(cs,h,left){
      if(left===0)return cs.every(n=>n>=3);
      if(cs.reduce((a,n)=>a+Math.max(0,3-n),0)>left)return false;
      for(let k=0;k<3;k++){if(h.at(-1)===k&&h.at(-2)===k)continue;const next=cs.slice();next[k]++;if(feasible(next,[...h,k].slice(-2),left-1))return true;}
      return false;
     }
     const allowed=rank.filter(({i})=>{if(history.at(-1)===i&&history.at(-2)===i)return false;const next=count.slice();next[i]++;return feasible(next,[...history,i].slice(-2),CLASSES-c-1);});
     if(!allowed.length)throw Error('Impossible coverage state');a=allowed[0].i;
    }
   }
   policyMs+=performance.now()-then;lesson(w,d.teach[a]);history.push(a);count[a]++;
  }
  if(policy==='jepa-coverage'&&(count.some(n=>n<3)||history.some((n,i)=>i>=2&&history[i-1]===n&&history[i-2]===n)))throw Error('Coverage constraint violated');
  return {history,count,retention:state(w,d.probes).map((x,i)=>x-start[i]),test:evaluate(w,test),byFamily:families.map(f=>evaluate(w,test.filter(x=>x.family===f))),policyMs,firstChoices:ids.map(id=>{const a=test.filter(x=>x.id===id).sort((a,b)=>dot(w,b.f)-dot(w,a.f)||actions.indexOf(a.tactic)-actions.indexOf(b.tactic))[0];return {id,tactic:a.tactic,status:a.status};})};
 }
 const results={};
 for(const policy of ['random','rotation','weakest','jepa','jepa-coverage']){
  const rr=Array.from({length:24},(_,i)=>run(700001+i*733,policy));
  results[policy]={first:avg(rr.map(x=>x.test.first)),solved:avg(rr.map(x=>x.test.solved)),attempts:avg(rr.map(x=>x.test.attempts)),cachedMs:avg(rr.map(x=>x.test.cachedMs)),meanPolicyMs:avg(rr.map(x=>x.policyMs)),lessonCounts:subjects.map((_,k)=>rr.reduce((n,x)=>n+x.count[k],0)),meanRetention:rr[0].retention.map((_,i)=>avg(rr.map(x=>x.retention[i]))),familyFirst:families.map((_,i)=>avg(rr.map(x=>x.byFamily[i].first))),seedFirst:rr.map(x=>x.test.first),firstSeedSelections:rr[0].firstChoices,firstSeedHistory:rr[0].history};
 }
 const fixed=Object.fromEntries(actions.map(a=>[a,test.filter(x=>x.tactic===a&&x.y).length]));
 return {families,subjects,seeds:24,classes:CLASSES,studentUpdates:CLASSES*15,results,fixed};
}

if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href){const rows=fs.readFileSync(process.argv[2]||'corpus/math-school-hard-v1.jsonl','utf8').trim().split('\n').map(JSON.parse);console.log(JSON.stringify(experiment(rows),null,2));}
