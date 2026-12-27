import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
import {performance} from 'node:perf_hooks';
const C=Object.freeze({version:"living-street-synthetic-v1",length:60000,dtMs:100,laneWidth:3048,clearPath:1524,roadHalf:3048,laneCenter:1524,walkCenter:3810,carLen:4200,carWidth:1800,pedRadius:220,minCarGap:5700,minPedGap:650,crossX:30000,crossZone:4000,walkerEdge:3268,crossStep:140,maxAgents:15});
const hash=x=>createHash('sha256').update(JSON.stringify(x)).digest('hex');
const mod=(x,m=C.length)=>((x%m)+m)%m;
const ahead=(a,b)=>mod(b-a);
const cyc=(a,b)=>Math.min(ahead(a,b),ahead(b,a));
const onZone=q=>cyc(q,C.crossX)<=C.crossZone;
const rng=seed=>()=>{seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed};
const group=(a)=>a.kind+':'+a.lane;
function make(seed){
 const r=rng(seed),agents=[];
 for(let lane of [-1,1]) {
  const delta=r()%1800;
  for(let i=0;i<4;i++)agents.push({id:'car:'+lane+':'+i,kind:'car',lane,q:mod(i*15000+delta+(r()%500)),max:600+(r()%501),step:0});
  for(let i=0;i<3;i++)agents.push({id:'ped:'+lane+':'+i,kind:'ped',lane,q:mod(i*20000+delta+(r()%500)),max:90+(r()%91),step:0});
 }
 return {version:C.version,seed,tick:0,agents,gate:{phase:'idle',dir:1,y:-C.walkerEdge,completed:0}};
}
function crossRequest(state){return state.gate.phase==='idle'&&state.tick%100===20}
function step(s){
 assert.equal(s.version,C.version);
 const req=crossRequest(s);
 const gate={...s.gate,phase:req?'waiting':s.gate.phase};
 const red=gate.phase!=='idle';
 const out=s.agents.map(a=>{
  const minGap=a.kind==='car'?C.minCarGap:C.minPedGap;
  const distances=s.agents.filter(b=>b.id!==a.id&&group(b)===group(a)).map(b=>ahead(a.q,b.q));
  const gap=Math.min(...distances);
  let d=Math.max(0,Math.min(a.max,gap-minGap));
  if(a.kind==='car'&&red&&!onZone(a.q))d=Math.min(d,ahead(a.q,C.crossX-C.crossZone-1));
  return {...a,q:mod(a.q+d),step:d}
 });
 // Existing crossing occupant moves; reserve only after cars have cleared.
 if(gate.phase==='waiting'&&out.filter(a=>a.kind==='car').every(a=>!onZone(a.q)))gate.phase='crossing';
 else if(gate.phase==='crossing'){
  const target=gate.dir*C.walkerEdge;
  gate.y+=gate.dir*Math.min(C.crossStep,Math.abs(target-gate.y));
  if(gate.y===target){gate.phase='idle';gate.dir=-gate.dir;gate.completed++}
 }
 return{...s,tick:s.tick+1,agents:out,gate};
}
const worldX=a=>a.lane===1?a.q:mod(-a.q);
const worldY=a=>a.lane*(a.kind==='car'?C.laneCenter:C.walkCenter);
function dynamicRecipe(s){
 return{worldVersion:s.version,seed:s.seed,tick:s.tick,stateHash:hash(s),agents:[...s.agents.map(a=>({id:a.id,kind:a.kind,xMm:worldX(a),yMm:worldY(a),orientation:a.lane===1?'east':'west'})),{id:'crossing-ped',kind:'ped',xMm:C.crossX,yMm:s.gate.y,orientation:s.gate.dir===1?'north':'south'}],signal:s.gate.phase};
}
// Independent continuous path checks. Entity coordinates are periodic only at the bounded
// street segment's offscreen boundary. All in-world movements are exact mm/tick.
function sweptZone(q,d){
 for(const offset of [-C.length,0,C.length]){
  const lo=C.crossX-C.crossZone+offset,hi=C.crossX+C.crossZone+offset;
  if(q<=hi&&q+d>=lo)return true;
 }
 return false;
}
function verify(prev,next,stats){
 assert.equal(next.tick,prev.tick+1);assert.equal(next.version,prev.version);assert.equal(next.seed,prev.seed);
 assert.equal(next.agents.length+1,C.maxAgents);assert.equal(new Set(next.agents.map(a=>a.id)).size,next.agents.length);
 const pmap=new Map(prev.agents.map(a=>[a.id,a]));const nmap=new Map(next.agents.map(a=>[a.id,a]));
 for(const a of next.agents){
  const p=pmap.get(a.id);assert(p);assert.equal(a.lane,p.lane);assert.equal(a.kind,p.kind);assert.equal(a.max,p.max);
  assert(Number.isInteger(a.q)&&a.q>=0&&a.q<C.length);assert(Number.isInteger(a.step)&&a.step>=0&&a.step<=a.max);
  assert.equal(a.q,mod(p.q+a.step));
  const y=Math.abs(worldY(a)),half=a.kind==='car'?C.carWidth/2:C.pedRadius;
  if(a.kind==='car'){assert(y-half>=0&&y+half<=C.roadHalf);}else{assert(y-half>=C.roadHalf&&y+half<=C.roadHalf+C.clearPath);}
  if(a.step>0)stats.moved++;
  if(a.q<p.q)stats.wraps++;
  if(a.kind==='car'&&a.step===0)stats.stoppedCars++;
  stats.entitySteps++;
 }
 // Same direction track: unwrapped relative center gap evolves linearly, hence its
 // minimum over this tick is at one of the endpoints. No order crossing/tunneling.
 for(const a of prev.agents){
  const peers=prev.agents.filter(b=>a.id!==b.id&&group(a)===group(b));
  for(const b of peers){
   const gap=ahead(a.q,b.q),end=gap+nmap.get(b.id).step-nmap.get(a.id).step;
   const minGap=a.kind==='car'?C.minCarGap:C.minPedGap;
   assert(gap>=minGap&&gap<=C.length-minGap);assert(end>=minGap&&end<=C.length-minGap);
   assert.equal(ahead(nmap.get(a.id).q,nmap.get(b.id).q),end);
   stats.sweptPairChecks++;
  }
 }
 // Opposing lane bodies and sidewalk bodies are laterally separated.
 assert(C.laneWidth>C.carWidth);assert(C.walkCenter-C.pedRadius>C.roadHalf);
 const gp=prev.gate,gn=next.gate;
 assert(['idle','waiting','crossing'].includes(gn.phase));assert(Math.abs(gn.y)<=C.walkerEdge);
 assert(Math.abs(gn.y-gp.y)<=C.crossStep);assert(Number.isInteger(gn.y));
 assert(C.walkCenter-C.walkerEdge>2*C.pedRadius); // crossing endpoints clear of sidewalk centers.
 if(gp.phase!=='crossing')assert.equal(gn.y,gp.y);
 if(gp.phase==='crossing'){
  assert.equal(gn.y,gp.y+gp.dir*Math.min(C.crossStep,Math.abs(gp.dir*C.walkerEdge-gp.y)));
  for(const a of prev.agents.filter(x=>x.kind==='car')){
    assert(!sweptZone(a.q,nmap.get(a.id).step));stats.crossingSweptChecks++;
  }
  stats.crossingTicks++;
 }
 if(gp.phase!=='crossing'&&gn.phase==='crossing'){
  assert(gp.phase==='waiting'||crossRequest(prev)); // direct grant permitted only for a new scheduled request and cleared road
  assert(next.agents.filter(a=>a.kind==='car').every(a=>!onZone(a.q)));
  stats.reservations++;
 }
 const red=gp.phase!=='idle'||crossRequest(prev);
 if(red)for(const a of prev.agents.filter(x=>x.kind==='car'&&!onZone(x.q))){
   assert(!sweptZone(a.q,nmap.get(a.id).step));stats.redSweptChecks++;
 }
 if(gn.completed>gp.completed){assert.equal(gn.completed,gp.completed+1);assert.equal(gn.phase,'idle');assert.equal(gn.y,gp.dir*C.walkerEdge);stats.completedCrossings++}
 for(const a of next.agents){
  if(a.kind==='car'&&Math.abs(gn.y-worldY(a))<C.carWidth/2+C.pedRadius)
   assert(cyc(worldX(a),C.crossX)>C.carLen/2+C.pedRadius);
 }
}
function snapshot(s){const payload=JSON.stringify(s);return{version:C.version,seed:s.seed,payload,sha256:createHash('sha256').update(payload).digest('hex')}}
function restore(b,seed,version=C.version){assert.equal(b.version,version);assert.equal(version,C.version);assert.equal(seed,b.seed);assert.equal(createHash('sha256').update(b.payload).digest('hex'),b.sha256);const s=JSON.parse(b.payload);assert.equal(s.version,version);assert.equal(s.seed,seed);return s}
function blank(){return{entitySteps:0,moved:0,wraps:0,stoppedCars:0,sweptPairChecks:0,crossingSweptChecks:0,redSweptChecks:0,crossingTicks:0,reservations:0,completedCrossings:0}}
const seeds=Array.from({length:24},(_,i)=>21001+i);
let stats=blank(),stepMs=0,checkMs=0,replayMs=0,views=0,restores=0,paused=0;
const t0=performance.now();
for(const seed of seeds){
 let s=make(seed),saved=null;
 for(let i=0;i<1200;i++){
  const a=performance.now(),n=step(s);stepMs+=performance.now()-a;
  const b=performance.now();verify(s,n,stats);checkMs+=performance.now()-b;
  s=n;if(i===599){saved=snapshot(s);const pauseHash=hash(s);assert.equal(hash(s),pauseHash);paused++}
 }
 let r=restore(saved,seed),oldRecipe=dynamicRecipe(r);restores++;
 assert.deepEqual(dynamicRecipe(restore(saved,seed)),oldRecipe);views++;
 const t=performance.now();for(let i=0;i<600;i++)r=step(r);replayMs+=performance.now()-t;
 assert.deepEqual(r,s);assert.deepEqual(dynamicRecipe(r),dynamicRecipe(s));views++;
}
let negative=0;const expectReject=fn=>{assert.throws(fn);negative++};
const sample=make(99),b=snapshot(sample);
expectReject(()=>restore({...b,version:'wrong'},99));expectReject(()=>restore(b,100));expectReject(()=>restore({...b,payload:b.payload+' '},99));
let next=step(sample);next.agents[0].q=next.agents[1].q;expectReject(()=>verify(sample,next,blank()));
next=step(sample);next.agents[0].step=9000;next.agents[0].q=mod(sample.agents[0].q+9000);expectReject(()=>verify(sample,next,blank()));
next=step(sample);next.agents[0].lane=0;expectReject(()=>verify(sample,next,blank()));
const tunnel=make(202);tunnel.gate={phase:'crossing',dir:1,y:0,completed:0};
const lane=tunnel.agents.filter(a=>a.kind==='car'&&a.lane===1);
for(let i=0;i<lane.length;i++)lane[i].q=mod(C.crossX-C.crossZone-1+i*15000);
let illegal=step(tunnel);
const bad=illegal.agents.find(a=>a.id===lane[0].id);bad.step=100;bad.q=mod(lane[0].q+100);
expectReject(()=>verify(tunnel,illegal,blank()));
const report={version:C.version,seeds:seeds.length,ticksPerSeed:1200,simulatedSecondsPerSeed:120,geometry:C,stats,restores,exactRecipeRevisits:views,exactPausedSnapshots:paused,negativeControls:negative,cpuStepMs:stepMs,cpuIndependentCheckMs:checkMs,cpuReplayMs:replayMs,totalWallMs:performance.now()-t0,scope:'fictional fixed-route integer-tick simulation only; periodic offscreen street, no real traffic model, tracking, driver control, animation renderer, image or 3D world qualification'};
assert(stats.completedCrossings>0&&stats.crossingSweptChecks>0&&stats.wraps>0&&stats.stoppedCars>0);
console.log(JSON.stringify(report,null,2));
