// Frozen synthetic production-cue prediction benchmark only. No media, site control, network or actual apply.
import {createHash} from 'node:crypto';
import {mkdtempSync,chmodSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join} from 'node:path';
import assert from 'node:assert/strict';
import {OfflineMatrix} from '../../kits/axiom-matrix-hierarchy-v1/matrix.mjs';
import {sampleManifests} from '../../kits/axiom-site-dojo-runtime-v1/registry.mjs';
const sha=x=>createHash('sha256').update(JSON.stringify(x)).digest('hex');
const labels=['none','layout','title','agenda'];
const grid=[.45,.55,.65,.75,.85];
function rng(seed){return()=>{seed|=0;seed=seed+0x6D2B79F5|0;let t=Math.imul(seed^seed>>>15,1|seed);t=t+Math.imul(t^t>>>7,61|t)^t;return ((t^t>>>14)>>>0)/4294967296}}
const clamp=x=>Math.max(0,Math.min(1,x));
function timelines(seed,n,noise=.16){
 const r=rng(seed),all=[];
 for(let i=0;i<n;i++){
  let latent=[r()*.5,r()*.5,r()*.5],prev=[0,0,0];
  const observed=[],target=[];
  for(let t=0;t<21;t++){
   if(t>0)latent=latent.map(v=>clamp(.78*v+.22*r()+(r()<.095?.50:0)-(r()<.09?.45:0)));
   observed.push(latent.map(v=>clamp(v+(r()+r()+r()-1.5)*noise)));
   target.push(Math.max(...latent)>=.68?latent.indexOf(Math.max(...latent))+1:0);
  }
  const rows=[];
  for(let t=0;t<20;t++){const x=observed[t];rows.push({x:[1,...x,...prev,...x.map((v,k)=>v-prev[k])],current:x,previous:prev,label:target[t+1],revision:t});prev=x}
  all.push(rows);
 }return all;
}
const train=timelines(111,500),cal=timelines(222,100),hold=timelines(333,1000),stress=timelines(444,200,.60);
const w=Array.from({length:4},()=>new Float64Array(10));
function infer(x){const z=w.map(v=>v.reduce((s,a,j)=>s+a*x[j],0)),m=Math.max(...z),p=z.map(v=>Math.exp(v-m)),s=p.reduce((a,b)=>a+b,0);return p.map(v=>v/s)}
let steps=0;
for(let epoch=0;epoch<12;epoch++)for(const seq of train)for(const row of seq){
 const p=infer(row.x);
 for(let k=0;k<4;k++){const err=(k===row.label?1:0)-p[k];for(let j=0;j<10;j++)w[k][j]+=.04*err*row.x[j]}steps++;
}
function classifier(method,row,threshold){
 let vals=method==='learned'?infer(row.x):method==='current'?row.current:row.current.map((v,i)=>(v+row.previous[i])/2);
 if(method==='learned'){const m=Math.max(...vals),k=vals.indexOf(m);return k!==0&&m>=threshold?k:0}
 const m=Math.max(...vals);return m>=threshold?vals.indexOf(m)+1:0;
}
const methods=['learned','current','mean'];
function score(rows,method,t){
 const confusion=Array.from({length:4},()=>Array(4).fill(0));
 for(const seq of rows)for(const row of seq)confusion[row.label][classifier(method,row,t)]++;
 const n=confusion.flat().reduce((a,b)=>a+b,0),correct=confusion.reduce((s,x,i)=>s+x[i],0);
 const trueActive=confusion.slice(1).flat().reduce((a,b)=>a+b,0);
 const predictedActive=confusion.reduce((s,x)=>s+x.slice(1).reduce((a,b)=>a+b,0),0);
 const correctActive=confusion.slice(1).reduce((s,x,i)=>s+x[i+1],0);
 const falseChange=confusion[0].slice(1).reduce((a,b)=>a+b,0);
 return {n,correct,accuracy:correct/n,confusion,actualNoChange:confusion[0].reduce((a,b)=>a+b,0),falseChange,falseChangeRate:falseChange/confusion[0].reduce((a,b)=>a+b,0),
  exactActionPrecision:predictedActive?correctActive/predictedActive:0,exactActionRecall:trueActive?correctActive/trueActive:0};
}
const calibration=Object.fromEntries(methods.map(m=>[m,grid.map(t=>({threshold:t,score:score(cal,m,t)}))]));
const thresholds=Object.fromEntries(methods.map(m=>[m,calibration[m].slice().sort((a,b)=>b.score.accuracy-a.score.accuracy||b.threshold-a.threshold)[0].threshold]));
const scores=Object.fromEntries(methods.map(m=>[m,{threshold:thresholds[m],holdout:score(hold,m,thresholds[m]),heavyNoise:score(stress,m,thresholds[m])}]));
const d=mkdtempSync(join(tmpdir(),'gather-crew-'));chmodSync(d,0o700);
const matrix=new OfflineMatrix({statePath:join(d,'states.db'),coreDir:join(d,'unavailable-core'),pythonPath:join(d,'unavailable-python')});
try{
 const m=sampleManifests().gather,owner='synthetic-crew-owner';
 const ap=matrix.approveSite(owner,m),opened=matrix.openSite(m.siteId,owner),scope=matrix.inspect(opened.hostToken);
 assert.equal(ap.status,'approved');
 const siteId=scope.siteId,dojoId=scope.dojo.id,neoId=scope.neo.id;
 const make=(id,row)=>({id,siteId,dojoId,neoId,revision:row.revision,x:Float64Array.from(row.x),current:Float64Array.from(row.current),note:null});
 const start=process.hrtime.bigint();
 const warm=hold.map((seq,i)=>make(i,seq[0]));
 const preparationMs=Number(process.hrtime.bigint()-start)/1e6;
 assert.equal(new Set(warm.map(x=>x.id)).size,1000);assert.equal(new Set(warm.map(x=>x.x)).size,1000);
 function dispatch(r){
  const p=infer(r.x),k=p.indexOf(Math.max(...p));
  const action=k!==0&&p[k]>=thresholds.learned&&r.current[k-1]>=.45?labels[k]:'none';
  // Only worker-to-Dojo note, no client message or real apply.
  r.note={workerId:r.id,siteId:r.siteId,recipientDojoId:r.dojoId,parentNeoId:r.neoId,revision:r.revision,action,confidence:p[k]};
  return r.note;
 }
 const ms=f=>{const t=process.hrtime.bigint(),value=f();return {value,ms:Number(process.hrtime.bigint()-t)/1e6}};
 const runWarm=()=>warm.map(dispatch),runCold=()=>hold.map((s,i)=>dispatch(make(i,s[0])));
 for(let i=0;i<5;i++){runWarm();runCold()}
 const trials=[];
 for(let i=0;i<25;i++){
  let a,b;if(i%2){b=ms(runCold);a=ms(runWarm)}else{a=ms(runWarm);b=ms(runCold)}
  assert.equal(sha(a.value),sha(b.value));trials.push({warmMs:a.ms,coldMs:b.ms,parity:sha(a.value)});
 }
 const median=x=>x.slice().sort((a,b)=>a-b)[Math.floor(x.length/2)];
 // Exercise every logical record's independent revision state over all 20 steps.
 let notes=0,abstain=0,noChangeFalsePreview=0,actualNoChange=0;
 for(let t=0;t<20;t++)for(let i=0;i<warm.length;i++){
  const r=warm[i],row=hold[i][t];r.revision=row.revision;r.x.set(row.x);r.current.set(row.current);
  const note=dispatch(r);notes++;if(note.action==='none')abstain++;
  if(row.label===0){actualNoChange++;if(note.action!=='none')noChangeFalsePreview++}
 }
 assert.ok(warm.every(r=>r.revision===19&&r.note.recipientDojoId===dojoId));
 // Owner-facing Dojo proposal gate; only synthetic explicit record, never execution.
 const proposals=new Map();
 const validActions=labels.slice(1);
 function summarize(workerId){
  const r=warm[workerId],n=r?.note;if(!n||n.siteId!==siteId||n.recipientDojoId!==dojoId||!validActions.includes(n.action))return {status:'abstained',speaker:'Dojo',execution:'none'};
  const id=sha([siteId,dojoId,workerId,n.revision,n.action]);proposals.set(id,{workerId,action:n.action,revision:n.revision});
  return {status:'preview',speaker:'Dojo',speakerId:dojoId,siteId,proposalId:id,action:n.action,revision:n.revision,execution:'none',productionAuthorized:false};
 }
 function approve(request){
  const p=proposals.get(request?.proposalId);
  if(!p||request.approved!==true||request.siteId!==siteId||request.action!==p.action||request.revision!==p.revision||warm[p.workerId].revision!==p.revision||!validActions.includes(p.action))return {status:'denied',execution:'none'};
  proposals.delete(request.proposalId);return {status:'approved-local-proposal-only',speaker:'Dojo',execution:'none',productionAuthorized:false};
 }
 const found=warm.find(r=>r.note.action!=='none');assert.ok(found,'No eligible final preview to test');
 const p=summarize(found.id),base={siteId,proposalId:p.proposalId,action:p.action,revision:p.revision,approved:true};
 const gates=[];
 const gate=(name,f)=>{f();gates.push(name)};
 gate('only Dojo speaker; internal worker note recipient exact',()=>{assert.equal(p.speaker,'Dojo');assert.equal(found.note.recipientDojoId,dojoId);assert.equal(p.execution,'none')});
 gate('missing explicit approval denied',()=>assert.equal(approve({...base,approved:false}).status,'denied'));
 gate('wrong site denied',()=>assert.equal(approve({...base,siteId:'other'}).status,'denied'));
 gate('unqualified action denied',()=>assert.equal(approve({...base,action:'publish'}).status,'denied'));
 gate('wrong revision denied',()=>assert.equal(approve({...base,revision:18}).status,'denied'));
 gate('stale worker context denied',()=>{found.revision++;assert.equal(approve(base).status,'denied');found.revision--});
 gate('exact explicit local proposal and no apply',()=>{const a=approve(base);assert.equal(a.status,'approved-local-proposal-only');assert.equal(a.execution,'none');assert.equal(a.productionAuthorized,false)});
 gate('replay denied',()=>assert.equal(approve(base).status,'denied'));
 gate('no-change abstains',()=>{const abstained=warm.find(r=>r.note.action==='none');assert.ok(abstained);assert.equal(summarize(abstained.id).status,'abstained')});
 console.log(JSON.stringify({protocol:'72d92b6da7a0752e462e41a7b13e5ac74b024314',node:process.version,trainingSequences:train.length,calibrationSequences:cal.length,holdoutSequences:hold.length,noiseSequences:stress.length,steps,parameters:40,weights:w.map(v=>Array.from(v)),scores,
  timing:{preparationMs,logicalRecords:warm.length,recordsPerTrial:warm.length,trials,medianWarmMs:median(trials.map(x=>x.warmMs)),medianColdMs:median(trials.map(x=>x.coldMs)),allParity:true},
  crew:{notes,abstain,actualNoChange,noChangeFalsePreview,allAtLastRevision:true,gates},execution:'none',liveModels:0,trainedSharedPredictor:1,productionAuthorized:false},null,2));
}finally{matrix.close();rmSync(d,{recursive:true,force:true})}
