// One frozen causal-history correction; no actual site controls or media.
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
const hash=x=>createHash('sha256').update(JSON.stringify(x)).digest('hex');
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
const splits={train:timelines(111,500),cal:timelines(222,100),hold:timelines(333,1000),stress:timelines(444,200,.60)};
const splitHashes=Object.fromEntries(Object.entries(splits).map(([k,x])=>[k,hash(x)]));
function features(seq,t){
 const row=seq[t],p2=t>=2?seq[t-2].current:[0,0,0];
 return [...row.x,...p2,...row.current.map((v,i)=>v-Math.max(...row.current.filter((_,j)=>j!==i))),...row.previous.map((v,i)=>(v+p2[i])/2)];
}
function train(dim,enhanced){
 const w=Array.from({length:4},()=>new Float64Array(dim));
 const infer=x=>{const z=w.map(v=>v.reduce((s,a,j)=>s+a*x[j],0)),m=Math.max(...z),p=z.map(v=>Math.exp(v-m)),s=p.reduce((a,b)=>a+b,0);return p.map(v=>v/s)};
 let steps=0;
 for(let epoch=0;epoch<12;epoch++)for(const seq of splits.train)for(let t=0;t<seq.length;t++){
  const row=seq[t],x=enhanced?features(seq,t):row.x,p=infer(x);
  for(let k=0;k<4;k++){const err=(k===row.label?1:0)-p[k];for(let j=0;j<dim;j++)w[k][j]+=.04*err*x[j]}steps++;
 }
 return {w:w.map(v=>Array.from(v)),steps,infer};
}
const original=train(10,false),corrected=train(19,true);
function classify(method,seq,t,threshold){
 const row=seq[t];
 if(method==='none')return 0;
 const learned=method==='original'||method==='corrected';
 const vals=method==='original'?original.infer(row.x):method==='corrected'?corrected.infer(features(seq,t)):method==='current'?row.current:row.current.map((v,i)=>(v+row.previous[i])/2);
 const m=Math.max(...vals),k=vals.indexOf(m);
 return learned?(k!==0&&m>=threshold?k:0):(m>=threshold?k+1:0);
}
function score(rows,method,threshold){
 const confusion=Array.from({length:4},()=>Array(4).fill(0));
 for(const seq of rows)for(let t=0;t<seq.length;t++)confusion[seq[t].label][classify(method,seq,t,threshold)]++;
 const n=confusion.flat().reduce((a,b)=>a+b,0),correct=confusion.reduce((s,x,i)=>s+x[i],0);
 const trueActive=confusion.slice(1).flat().reduce((a,b)=>a+b,0),predictedActive=confusion.reduce((s,x)=>s+x.slice(1).reduce((a,b)=>a+b,0),0);
 const correctActive=confusion.slice(1).reduce((s,x,i)=>s+x[i+1],0),falseChange=confusion[0].slice(1).reduce((a,b)=>a+b,0),actualNoChange=confusion[0].reduce((a,b)=>a+b,0);
 return {n,correct,accuracy:correct/n,confusion,actualNoChange,falseChange,falseChangeRate:falseChange/actualNoChange,predictedActive,coverage:predictedActive/n,
 exactActionPrecision:predictedActive?correctActive/predictedActive:0,exactActionRecall:correctActive/trueActive};
}
// Exact prior calibration winners reproduced without inspecting v2 held-out metrics.
const methods=['original','current','mean','corrected'];
const calibration=Object.fromEntries(methods.map(m=>[m,grid.map(threshold=>({threshold,metrics:score(splits.cal,m,threshold)}))]));
const best=list=>list.slice().sort((a,b)=>b.metrics.accuracy-a.metrics.accuracy||b.threshold-a.threshold)[0];
const thresholds=Object.fromEntries(methods.slice(0,3).map(m=>[m,best(calibration[m]).threshold]));
assert.deepEqual(thresholds,{original:.45,current:.75,mean:.65});
const ceiling=score(splits.cal,'current',thresholds.current).falseChangeRate;
const admissible=calibration.corrected.filter(x=>x.metrics.falseChangeRate<=ceiling);
thresholds.corrected=admissible.length?best(admissible).threshold:1.01;
thresholds.none=1.01;
const scores=Object.fromEntries([...methods,'none'].map(m=>[m,{threshold:thresholds[m],normal:score(splits.hold,m,thresholds[m]),heavyNoise:score(splits.stress,m,thresholds[m])}]));
// Original prior results reproduced exactly; original data/code lineage is checkable.
assert.equal(scores.original.normal.correct,13240);assert.equal(scores.current.normal.correct,13477);assert.equal(scores.mean.normal.correct,12318);
assert.equal(scores.original.heavyNoise.correct,2011);assert.equal(scores.current.heavyNoise.correct,2002);assert.equal(scores.mean.heavyNoise.correct,2005);
console.log(JSON.stringify({protocol:'469d6769e80436e09657863daa97927e8a78b385',node:process.version,splitHashes,originalParameters:40,correctedParameters:76,originalSteps:original.steps,correctedSteps:corrected.steps,weights:corrected.w,calibrationCeiling:ceiling,calibration,thresholds,scores,originalReplayPassed:true,productionAuthorized:false,execution:'none'},null,2));
