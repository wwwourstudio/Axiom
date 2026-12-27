import { trainPredictor,evaluatePredictor } from '../../src/teacher.mjs';
import { VERSION,edgeBits,chunk,passable,transition,lesson,guardProposal,makeCache } from './chunks.mjs';
import { createHash } from 'node:crypto';
import { writeFileSync,readFileSync } from 'node:fs';
import { performance } from 'node:perf_hooks';
import assert from 'node:assert/strict';

const digest=x=>createHash('sha256').update(typeof x==='string'?x:JSON.stringify(x)).digest('hex');
assert.equal(digest(readFileSync(new URL('../../src/teacher.mjs',import.meta.url),'utf8')),'d49a0e0421409cc17a394aba5809d5b13eeae666a76aaecccc3e958d2656e03a');
const seedRng=seed=>()=>{seed=(1664525*seed+1013904223)>>>0;return seed/4294967296;};
// Predeclared distinct seed cohorts, not split across rows of the same seed.
const seeds={train:Array.from({length:64},(_,i)=>1001+i),development:Array.from({length:16},(_,i)=>3001+i),holdout:Array.from({length:32},(_,i)=>5001+i),fresh:Array.from({length:32},(_,i)=>9001+i)};
assert.equal(new Set(Object.values(seeds).flat()).size,Object.values(seeds).flat().length);
function records(cohort){
 return cohort.flatMap(seed=>{
  const rng=seedRng(seed);return Array.from({length:12},()=>[Math.floor(rng()*41)-20,Math.floor(rng()*41)-20,Math.floor(rng()*4)]).flatMap(([x,z,heading])=>[0,1,2].map(action=>({seed,x,z,heading,action,lesson:lesson(seed,x,z,heading,action)})));
 });
}
const cohorts=Object.fromEntries(Object.entries(seeds).map(([k,ss])=>[k,records(ss)]));
// Exact pinned learner initialization (same seed, shape and constants as source)
// used only to evaluate the untrained comparison, not to alter the learner.
function initial(seed){const rng=seedRng(seed),rand=()=>.2*(rng()-.5);return {w:Array.from({length:8},()=>Array.from({length:7},rand)),b:Array(8).fill(0),v:Array.from({length:4},()=>Array.from({length:8},rand)),c:Array(4).fill(.5)};}
const config={synthetic:true,seed:1234,epochs:100,learningRate:.025};
const result=trainPredictor(cohorts.train.map(r=>r.lesson),cohorts.development.map(r=>r.lesson),config);
assert.equal(result.kind,'simulation-only');assert.equal(result.eligibleForRelease,false);
const encode=x=>[(x[0]+x[1])/2,(x[0]-x[1]+1)/2,(x[2]+x[3])/2,(x[2]-x[3]+1)/2];
const decode=z=>[z[0]+z[1]-.5,z[0]-z[1]+.5,z[2]+z[3]-.5,z[2]-z[3]+.5];
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
function predict(model,r){
 const x=[...encode(r.before),...r.action];
 const h=model.w.map((w,i)=>Math.tanh(dot(w,x)+model.b[i]));
 return decode(model.v.map((w,i)=>dot(w,h)+model.c[i]));
}
// Scores are latent arithmetic estimates, NOT calibrated probabilities.
// Fixed BEFORE evaluation; ambiguous or invalid returns null, not nearest repair.
export function choose(scores){
 if(!Array.isArray(scores)||scores.length!==4||!scores.every(Number.isFinite))return null;
 const ranked=scores.map((v,i)=>({v,i})).sort((a,b)=>b.v-a.v);
 if(ranked[0].v<.70||ranked[0].v-ranked[1].v<.45)return null;
 return ranked[0].i;
}
const request=r=>({version:VERSION,seed:r.seed,x:r.x,z:r.z,heading:r.heading,action:r.action,featureAuthorized:true,visibleNeighborOnly:true});
function assess(model,rows){
 let rawCorrect=0,proposed=0,abstained=0,wrongProposals=0,guardAccepted=0,guardRejected=0,wrongAccepted=0,oracleCorrect=0;
 for(const r of rows){
  const expected=r.lesson.after.indexOf(1),scores=predict(model,r.lesson);
  const raw=scores.indexOf(Math.max(...scores));if(raw===expected)rawCorrect++;
  const oracle=transition(r.seed,r.x,r.z,r.heading,r.action);if(oracle&&(oracle.kind==='blocked'?3:r.action)===expected)oracleCorrect++;
  const picked=choose(scores);if(picked===null){abstained++;continue}
  proposed++;if(picked!==expected)wrongProposals++;
  const verified=guardProposal(request(r),picked);
  if(verified){guardAccepted++;if(picked!==expected)wrongAccepted++;}else guardRejected++;
 }
 return {rows:rows.length,rawCorrect,proposed,abstained,wrongProposals,guardAccepted,guardRejected,wrongAccepted,oracleCorrect};
}
const evaluate=(m,rows)=>evaluatePredictor(m,rows.map(r=>r.lesson),{synthetic:true});
const metrics={};
for(const split of ['development','holdout','fresh']){
 const rows=cohorts[split],i=initial(config.seed);
 metrics[split]={before:evaluate(i,rows),after:evaluate(result.model,rows),initialExact:assess(i,rows),trainedExact:assess(result.model,rows)};
}
assert.equal(metrics.holdout.trainedExact.wrongAccepted,0);assert.equal(metrics.fresh.trainedExact.wrongAccepted,0);
// Negative admission controls independent of learner.
assert.equal(choose([.5,.5,.5,.5]),null);assert.equal(choose([.8,.8,0,0]),null);assert.equal(choose([NaN,1,0,0]),null);assert.equal(choose([1,0,0]),null);
const example=cohorts.fresh[0],correct=example.lesson.after.indexOf(1);
for(const patch of [{version:'changed'},{featureAuthorized:false},{visibleNeighborOnly:false},{seed:-1},{x:NaN},{heading:4},{action:3}])assert.equal(guardProposal({...request(example),...patch},correct),null);
for(const wrong of [0,1,2,3].filter(i=>i!==correct))assert.equal(guardProposal(request(example),wrong),null);
// Discrete deterministic recipe benchmark, independent of learned selection.
let seams=0,revisit=0,blocked=0,pass=0,invalidCache=0;
for(const seed of seeds.fresh)for(let x=-4;x<=4;x++)for(let z=-4;z<=4;z++){
 const t=chunk(seed,x,z),n=chunk(seed,x,z-1),e=chunk(seed,x+1,z);
 assert.equal(t.edges[0],n.edges[2]);assert.equal(t.edges[1],e.edges[3]);seams+=2;
 assert.equal(passable(t,3,0),Boolean(t.edges[0]));assert.equal(passable(n,3,7),Boolean(n.edges[2]));
 assert.equal(passable(t,7,3),Boolean(t.edges[1]));assert.equal(passable(e,0,3),Boolean(e.edges[3]));seams+=4;
 assert.equal(digest(t),digest(chunk(seed,x,z)));revisit++;
 for(let a=0;a<3;a++){const r=transition(seed,x,z,0,a);if(r.kind==='blocked')blocked++;else pass++;}
}
const cache=makeCache(16),route=Array.from({length:6000},(_,i)=>({seed:seeds.fresh[Math.floor(i/100)%32],x:Math.floor(i/4)%9-4,z:Math.floor(i/40)%9-4}));
const routeTimes=[],coldTimes=[];
for(const r of route){
 let t=performance.now();const direct=chunk(r.seed,r.x,r.z);coldTimes.push((performance.now()-t)*1000);
 t=performance.now();const cached=cache.get(r.seed,r.x,r.z,true);routeTimes.push((performance.now()-t)*1000);
 assert.equal(digest(cached),digest(direct));
 const before=cache.stats();assert.equal(cache.get(r.seed,r.x,r.z,false),null);assert.deepEqual(cache.stats(),before);invalidCache++;
 assert(cache.stats().tiles<=16);
}
const q=(a,p)=>a.slice().sort((x,y)=>x-y)[Math.min(a.length-1,Math.floor(a.length*p))];
const evalRows=cohorts.fresh;let t=performance.now();for(let i=0;i<25;i++)for(const r of evalRows)transition(r.seed,r.x,r.z,r.heading,r.action);const oracleUs=(performance.now()-t)*1000/(25*evalRows.length);
t=performance.now();for(let i=0;i<25;i++)for(const r of evalRows)choose(predict(result.model,r.lesson));const learnedUs=(performance.now()-t)*1000/(25*evalRows.length);
const output={kind:'synthetic-latent-world-transition-study',teacherSha256:digest(readFileSync(new URL('../../src/teacher.mjs',import.meta.url),'utf8')),teacherGitBlob:'39e35f637896057ed6af8025d55e915fec3dd50f',teacherRef:'dba8d53dbb3ecf5047e5c4ed6bd4c652241fb99d',config,seeds,counts:Object.fromEntries(Object.entries(cohorts).map(([k,v])=>[k,v.length])),selectedEpoch:result.selectedEpoch,modelSha256:result.modelSha256,metrics,deterministic:{seams,revisit,blocked,pass,invalidCache,routeReads:route.length,cache:cache.stats(),coldP50Us:q(coldTimes,.5),coldP95Us:q(coldTimes,.95),cacheP50Us:q(routeTimes,.5),cacheP95Us:q(routeTimes,.95),oracleMeanUs:oracleUs,learnedMeanUs:learnedUs},note:'No visual model, rendering, physical location, or production authorization. Seed splits disjoint but finite recipe families overlap intentionally; no broader generalization.'};
writeFileSync('results.json',JSON.stringify(output,null,2));writeFileSync('model.json',JSON.stringify(result.model));
console.log(JSON.stringify({...output,seeds:undefined},null,2));
