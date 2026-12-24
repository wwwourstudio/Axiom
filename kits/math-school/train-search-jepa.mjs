// Axiom: actual two-class JEPA-style curriculum objective, same budget for learner policies.
// Author: Uncle Ted. No pretrained weights, population simulation, or automatic promotion.
import fs from 'node:fs';
import {createHash} from 'node:crypto';
import {pathToFileURL} from 'node:url';
import {actions,partitions,validateCoreLessonReadout} from './core-search-lessons.mjs';
const subjects=Object.keys(partitions).filter(k=>partitions[k]==='train');
const K=subjects.length,F=32*actions.length,S=K*2,L=12,BLOCKS=15,MIN_BLOCKS=2;
const sha=s=>createHash('sha256').update(s).digest('hex');
const avg=a=>a.reduce((x,y)=>x+y,0)/Math.max(1,a.length),dot=(a,b)=>a.reduce((n,v,i)=>n+v*b[i],0);
const sigmoid=x=>1/(1+Math.exp(-Math.max(-50,Math.min(50,x)))),clamp=x=>Math.max(0,Math.min(1,x));
function rng(seed){let x=seed>>>0;return ()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296;};}
const matrix=(r,n,m,scale)=>Array.from({length:n},()=>Array.from({length:m},()=>scale*(r()-.5)));
const forward=(w,b,x)=>w.map((row,i)=>dot(row,x)+b[i]);
function features(statement,tactic){
 const f=Array(F).fill(0),s=statement.toLowerCase(),a=actions.indexOf(tactic);
 for(let i=0;i<s.length-2;i++){let h=2166136261;for(const c of s.slice(i,i+3))h=Math.imul(h^c.charCodeAt(0),16777619);f[32*a+(h>>>0)%32]++;}
 const n=Math.max(1,Math.sqrt(f.reduce((a,b)=>a+b*b,0)));return f.map(v=>v/n);
}
function unpack(row){return row.attempts.map(a=>({id:row.id,family:row.family,tactic:a.tactic,f:features(row.statement,a.tactic),y:Number(a.status==='verified'),status:a.status,ms:a.ms}));}
function initial(seed){const r=rng(seed);return Array.from({length:F},()=>.08*(r()-.5));}
function median(a){const s=a.slice().sort((a,b)=>a-b);return Math.max(1,s[Math.floor(s.length/2)]??1);}
function prepare(rows){
 // Only admitted TRAIN rows can enter learner/teacher features, lesson/probe labels and cost estimates.
 const tr=rows.filter(x=>x.admitted&&x.split==='train');
 const costs=actions.map(a=>median(tr.flatMap(r=>r.attempts.filter(x=>x.tactic===a).map(x=>x.ms))));
 const practice=[],probes=[];
 for(const family of subjects){
  const group=tr.filter(r=>r.family===family);if(group.length!==6)throw Error('Training family admission incomplete: '+family);
  practice.push(group.slice(0,4).flatMap(unpack).filter(a=>a.status!=='unavailable'));
  probes.push(group.slice(4).flatMap(unpack));
 }
 const batch=Math.min(...practice.map(p=>p.length));if(batch<12)throw Error('Insufficient available lessons');
 return {practice,probes,costs,batch};
}
function lesson(w,d,a,c){
 const rows=d.practice[a],start=(c*d.batch)%rows.length;
 for(let q=0;q<d.batch;q++){const x=rows[(start+q)%rows.length],e=x.y-sigmoid(dot(w,x.f));for(let k=0;k<F;k++)w[k]+=.17*(e*x.f[k]-.0005*w[k]);}
}
function rank(w,r,costs){return sigmoid(dot(w,r.f))/costs[actions.indexOf(r.tactic)];}
function evalRows(rows,score){
 const ids=[...new Set(rows.map(x=>x.id))];let first=0,solved=0,attempts=0,cachedMs=0;
 for(const id of ids){const a=rows.filter(r=>r.id===id).sort((x,y)=>score(y)-score(x)||actions.indexOf(x.tactic)-actions.indexOf(y.tactic));first+=a[0].y;for(const r of a){attempts++;cachedMs+=r.ms;if(r.y){solved++;break;}}}
 return {n:ids.length,first,solved,attempts,cachedMs};
}
function state(w,d){
 const loss=d.probes.map(rs=>avg(rs.filter(x=>x.status!=='unavailable').map(x=>{const p=Math.max(1e-7,Math.min(1-1e-7,sigmoid(dot(w,x.f))));return -x.y*Math.log(p)-(1-x.y)*Math.log(1-p);})));
 return [...loss.map(x=>1/(1+x)),...d.probes.map(rs=>{const v=evalRows(rs,x=>rank(w,x,d.costs));return v.first/v.n;})];
}
function applyBlock(w,d,a,c){lesson(w,d,a,c*2);lesson(w,d,a,c*2+1);}
function trajectory(seed,d){const w=initial(seed),r=rng(seed^19),out=[];for(let c=0;c<BLOCKS;c++){const s=state(w,d),a=Math.floor(r()*K);applyBlock(w,d,a,c);out.push({s,a,y:state(w,d)});}return out;}
function initTeacher(){const r=rng(731),e=matrix(r,L,S,.25),eb=Array(L).fill(0);return {e,eb,t:e.map(a=>a.slice()),tb:eb.slice(),p:matrix(r,L,L+K,.25),pb:Array(L).fill(0),d:matrix(r,S,L,.25),db:Array(S).fill(0)};}
const latent=(w,b,s)=>forward(w,b,s).map(Math.tanh);
function advance(t,s,a){const z=latent(t.e,t.eb,s),input=[...z,...subjects.map((_,i)=>+(i===a))],pred=latent(t.p,t.pb,input);return {z,input,pred,yhat:forward(t.d,t.db,pred)};}
function update(t,x){
 const {z,input,pred,yhat}=advance(t,x.s,x.a),target=latent(t.t,t.tb,x.y),rec=forward(t.d,t.db,z);
 const gy=yhat.map((v,i)=>.8*(v-x.y[i])/S),gr=rec.map((v,i)=>.8*(v-x.s[i])/S);
 const gpred=pred.map((v,i)=>(2*(v-target[i])/L+gy.reduce((n,g,k)=>n+g*t.d[k][i],0))*(1-v*v));
 const gz=z.map((v,i)=>(gpred.reduce((n,g,k)=>n+g*t.p[k][i],0)+gr.reduce((n,g,k)=>n+g*t.d[k][i],0))*(1-v*v));
 const lr=.035;
 for(let k=0;k<S;k++){for(let i=0;i<L;i++)t.d[k][i]-=lr*(gy[k]*pred[i]+gr[k]*z[i]);t.db[k]-=lr*(gy[k]+gr[k]);}
 for(let k=0;k<L;k++){for(let i=0;i<input.length;i++)t.p[k][i]-=lr*gpred[k]*input[i];t.pb[k]-=lr*gpred[k];for(let i=0;i<S;i++)t.e[k][i]-=lr*gz[k]*x.s[i];t.eb[k]-=lr*gz[k];}
 for(let k=0;k<L;k++){for(let i=0;i<S;i++)t.t[k][i]=.995*t.t[k][i]+.005*t.e[k][i];t.tb[k]=.995*t.tb[k]+.005*t.eb[k];}
}
function feasible(count,last,left){
 const need=count.map(n=>Math.max(0,MIN_BLOCKS-n));
 if(need.reduce((a,b)=>a+b,0)>left)return false;
 if(need.every(n=>n===0))return true;
 if(left===0)return false;
 for(let k=0;k<K;k++){if(k===last)continue;const next=count.slice();next[k]++;if(feasible(next,k,left-1))return true;}
 return false;
}
function allowedClasses(count,last,c){return subjects.map((_,i)=>i).filter(i=>{if(i===last)return false;const next=count.slice();next[i]++;return feasible(next,i,BLOCKS-c-1);});}
function value(s,next){
 const a=next.map(clamp),gain=avg(a.map((x,i)=>x-s[i])),forget=avg(a.map((x,i)=>Math.max(0,s[i]-x)));
 return gain+.25*Math.min(...a.slice(0,K))-.75*forget;
}
export function experiment(raw,readout){
 const rows=validateCoreLessonReadout(raw,readout),d=prepare(rows);
 const begin=performance.now(),transitions=Array.from({length:48},(_,i)=>trajectory(103+i*701,d)).flat(),valid=Array.from({length:12},(_,i)=>trajectory(202019+i*619,d)).flat();
 const teacher=initTeacher();for(let ep=0;ep<24;ep++)for(const x of transitions)update(teacher,x);
 const teacherTrainMs=performance.now()-begin;
 const pMSE=avg(valid.map(x=>avg(advance(teacher,x.s,x.a).yhat.map((v,i)=>(v-x.y[i])**2)))),bMSE=avg(valid.map(x=>avg(x.s.map((v,i)=>(v-x.y[i])**2))));
 const zs=valid.map(x=>latent(teacher.t,teacher.tb,x.y)),latentVariance=avg(Array.from({length:L},(_,i)=>{const m=avg(zs.map(z=>z[i]));return avg(zs.map(z=>(z[i]-m)**2));}));
 // Teacher and all training decisions frozen here. Evaluation labels only now unpacked.
 const test=rows.filter(x=>x.admitted&&x.split==='test').flatMap(unpack);
 const dev=rows.filter(x=>x.admitted&&x.split==='dev').flatMap(unpack);
 if(!test.length||!dev.length)throw Error('Independent evaluation missing');
 const results={};let exampleStudent;
 for(const policy of ['rotation','random','weakest','jepa-two-class']){
  const run=Array.from({length:24},(_,i)=>{
   const seed=900001+i*733,w=initial(seed),r=rng(seed^37),count=Array(K).fill(0),history=[],before=state(w,d);let selectionMs=0;
   for(let c=0;c<BLOCKS;c++){
    const s=state(w,d),then=performance.now(),eligible=allowedClasses(count,history.at(-1),c);let a;
    if(policy==='rotation')a=c%K;
    else if(policy==='random')a=eligible[Math.floor(r()*eligible.length)];
    else if(policy==='weakest')a=eligible.slice().sort((x,y)=>s[x]-s[y]||x-y)[0];
    else a=eligible.slice().sort((x,y)=>value(s,advance(teacher,s,y).yhat)-value(s,advance(teacher,s,x).yhat)||x-y)[0];
    if(!eligible.includes(a))throw Error('Coverage gate failure');selectionMs+=performance.now()-then;
    applyBlock(w,d,a,c);count[a]++;history.push(a);
   }
   if(count.some(n=>n<MIN_BLOCKS))throw Error('Coverage minimum failure');
   const after=state(w,d);
   if(policy==='jepa-two-class'&&i===0)exampleStudent=w.slice();
   return {test:evalRows(test,x=>rank(w,x,d.costs)),dev:evalRows(dev,x=>rank(w,x,d.costs)),count,firstHistory:history,retention:after.map((x,i)=>x-before[i]),selectionMs};
  });
  results[policy]={testFirst:avg(run.map(r=>r.test.first)),testSolved:avg(run.map(r=>r.test.solved)),testAttempts:avg(run.map(r=>r.test.attempts)),cachedTestMs:avg(run.map(r=>r.test.cachedMs)),devFirst:avg(run.map(r=>r.dev.first)),meanSelectionMs:avg(run.map(r=>r.selectionMs)),lessonBlocks:subjects.map((_,i)=>run.reduce((n,r)=>n+r.count[i],0)),retention:run[0].retention.map((_,i)=>avg(run.map(r=>r.retention[i]))),seedFirst:run.map(r=>r.test.first),seedSolved:run.map(r=>r.test.solved),firstSeedHistory:run[0].firstHistory};
 }
 const fixedOrder=['simp','exact?','grind','rfl','decide','intros; omega','simp_all; omega'];
 const fixed={single:Object.fromEntries(actions.map(a=>[a,test.filter(x=>x.tactic===a&&x.y).length])),portfolio:evalRows(test,x=>-fixedOrder.indexOf(x.tactic))};
 const paired=results['jepa-two-class'].seedFirst.map((v,i)=>v-results.rotation.seedFirst[i]),mean=avg(paired),sd=Math.sqrt(paired.reduce((a,b)=>a+(b-mean)**2,0)/(paired.length-1));
 return {subjects,actions,trainTransitions:transitions.length,validationTransitions:valid.length,teacherUpdates:transitions.length*24,teacherTrainMs,studentUpdatesPerPolicy:BLOCKS*2*d.batch,batch:d.batch,blocks:BLOCKS,costs:d.costs,predictionMSE:pMSE,persistenceMSE:bMSE,latentVariance,evalTaskCount:new Set(test.map(r=>r.id)).size,results,fixed,pairedVsRotation:{mean,approximate95CI:[mean-2.069*sd/Math.sqrt(paired.length),mean+2.069*sd/Math.sqrt(paired.length)],wins:paired.filter(x=>x>0).length,ties:paired.filter(x=>x===0).length,losses:paired.filter(x=>x<0).length},checkpoint:{version:'axiom-core-search-two-class-jepa-v1-experimental',teacher,student:exampleStudent,studentSeed:900001,trainSelectionSha256:sha(JSON.stringify(rows.filter(r=>r.split==='train').map(r=>r.statementHash))),trainEvidenceSha256:sha(JSON.stringify(rows.filter(r=>r.split==='train').map(r=>[r.id,r.attempts.map(a=>[a.tactic,a.status,a.sourceHash,a.ms])])) )}};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href){
 const raw=fs.readFileSync(process.argv[2]||'corpus/lean-core-4.37-rc2-sample.jsonl','utf8'),dataRaw=fs.readFileSync(process.argv[3]||'corpus/math-school-core-search-v1.json','utf8');
 const result=experiment(raw,JSON.parse(dataRaw));result.dataSha256=sha(dataRaw);console.log(JSON.stringify(result,null,2));
}
