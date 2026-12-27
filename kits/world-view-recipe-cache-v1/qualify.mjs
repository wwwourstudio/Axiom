import assert from "node:assert/strict";
import {createHash} from "node:crypto";
import {performance} from "node:perf_hooks";
import {IDENTITY,createPersistentWorld} from "../structured-street-world-teacher-v1/persistent-world.mjs";
import {DIR,CHUNK_M} from "../structured-street-world-teacher-v1/world-engine.mjs";
import {createRecipeCache,makeViewRequest,predictViews,recipeDelta,DEFAULT_LIGHTING} from "./view-recipe-cache.mjs";
let checks=0;const eq=(a,b,msg)=>{checks++;assert.deepEqual(a,b,msg);};const check=(v,msg)=>{checks++;assert.ok(v,msg);};const throws=f=>{checks++;assert.throws(f);};
const sha=x=>createHash("sha256").update(JSON.stringify(x)).digest("hex");
const bytes=x=>Buffer.byteLength(JSON.stringify(x));
const A=makeViewRequest({x:16,z:16,dx:1,dz:0,farM:64}),B=makeViewRequest({x:-80,z:-80,dx:-1,dz:0,farM:24});
const C=makeViewRequest({...A.camera,x:17}),D=makeViewRequest({...B.camera,z:-79});
const cache=createRecipeCache(),first=cache.getView(A).recipe,unaffected=cache.getView(B).recipe;
check(first.visible.some(v=>v.region.id==="0:0"));check(!unaffected.visible.some(v=>v.region.id==="0:0"));
eq(cache.getView(A).cacheHit,true);eq(cache.getView(A).recipe,first);
const baseKey=cache.key(A),keys=new Set([baseKey]);
for(const change of [{x:16.0001},{y:1.7},{z:16.1},{dx:0,dz:1},{pitchDeg:1},{rollDeg:1},{fovDeg:81},{farM:65},{focalMM:50},{frameWidth:640},{frameHeight:480}]){
 const k=cache.key(makeViewRequest({...A.camera,...change},A.lighting));check(k!==baseKey);keys.add(k);
}
for(const change of [{mode:"night"},{sunAzimuthDeg:151},{sunElevationDeg:36},{exposureEV:1},{temperatureK:4500}]){
 const k=cache.key(makeViewRequest(A.camera,{...A.lighting,...change}));check(k!==baseKey);keys.add(k);
}
eq(keys.size,17);eq(cache.key(makeViewRequest(A.camera,A.lighting)),baseKey);
throws(()=>cache.key({...A,worldId:"other"}));throws(()=>makeViewRequest({...A.camera,x:128}));throws(()=>makeViewRequest({...A.camera,extra:"ambiguous"}));throws(()=>makeViewRequest(A.camera,{...A.lighting,mode:"invalid"}));
check(cache.enqueue(C).queued);eq(cache.enqueue(C).reason,"duplicate_or_cached");const j=cache.take();check(j);
eq(cache.prepare({...j}),null,"forged cloned job");const oldDoor=cache.prepare(j);check(oldDoor);eq(cache.prepare(j),null,"duplicate prepare");
check(cache.enqueue(D).queued);const jd=cache.take();const unaffectedPrepared=cache.prepare(jd);check(unaffectedPrepared);
eq(cache.complete(jd,JSON.parse(JSON.stringify(unaffectedPrepared))).accepted,false,"forged cloned result");
const ev=cache.applyRegionEvent({cx:0,cz:0,kind:"local_door_toggle",doorId:"demo-door",state:"open"});
eq(ev.changed,true);eq(ev.cancelledTasks,1);eq(ev.invalidatedViews,1);eq(ev.invalidatedRegions,1);
eq(cache.complete(j,oldDoor).accepted,false,"stale closed-view cannot be accepted");
eq(cache.complete(jd,unaffectedPrepared).accepted,true,"unaffected in-flight result remains valid");
eq(cache.complete(jd,unaffectedPrepared).accepted,false,"duplicate completion");
eq(cache.getView(B).cacheHit,true);eq(cache.getView(B).recipe,unaffected);
const before=cache.stats().regionBuilds,opened=cache.getView(A).recipe;eq(cache.stats().regionBuilds-before,1,"only affected region rebuilt");
const delta=recipeDelta(first,opened);eq(delta.updated.length,1);eq(delta.updated[0].id,"0:0");eq(delta.updated[0].door.state,"open");eq(delta.retained.length,first.visible.length-1);eq(delta.removed,[]);eq(delta.viewChanged,false);
eq(cache.getView(A).cacheHit,true);eq(cache.getView(A).recipe,opened);
eq(cache.applyRegionEvent({cx:0,cz:0,kind:"local_door_toggle",doorId:"demo-door",state:"open"}).changed,false);
const close=cache.applyRegionEvent({cx:0,cz:0,kind:"local_door_toggle",doorId:"demo-door",state:"closed"});
eq(close.revision,2);const reclosed=cache.getView(A).recipe;eq(reclosed.visible.find(x=>x.region.id==="0:0").region.door.state,"closed");check(reclosed.key!==first.key,"monotonic revision, no stale first key");
throws(()=>cache.applyRegionEvent({cx:0,cz:1,kind:"local_door_toggle",doorId:"demo-door",state:"open"}));throws(()=>cache.applyRegionEvent({cx:0,cz:0,kind:"local_door_toggle",doorId:"not-existing",state:"open"}));
const lightBefore=cache.getView(A).recipe;cache.applyRegionEvent({cx:0,cz:0,kind:"local_light_note",state:"warm"});const lightAfter=cache.getView(A).recipe;const lightDelta=recipeDelta(lightBefore,lightAfter);eq(lightDelta.updated.length,1);eq(lightDelta.updated[0].door.state,"closed");eq(lightDelta.updated[0].lightNote,"warm");
const q=createRecipeCache({maxTasks:2,maxInFlight:1});check(q.enqueue(A).queued);check(q.enqueue(B).queued);eq(q.enqueue(C).reason,"capacity");const jq=q.take();eq(q.take(),null,"in-flight bound");check(q.cancel(jq.id));eq(q.prepare(jq),null,"explicit canceled");const bq=q.take();const bp=q.prepare(bq);check(bp);eq(q.getView(bq.request).cacheHit,false,"demand wins, cancels prefetch");eq(q.complete(bq,bp).accepted,false,"late foreground race");
const tiny=createRecipeCache({maxViewEntries:2,maxViewBytes:80000,maxRegionEntries:3,maxRegionBytes:18000,maxTasks:2,maxInFlight:1,maxTaskBytes:8000});
for(const x of [A,B,C,D])tiny.getView(x);let ts=tiny.stats();check(ts.views.entries<=2&&ts.views.bytes<=80000);check(ts.regions.entries<=3&&ts.regions.bytes<=18000);check(ts.views.evictions>0||ts.views.rejected>0);check(ts.regions.evictions>0||ts.regions.rejected>0);
const noTask=createRecipeCache({maxTaskBytes:1});eq(noTask.enqueue(A).reason,"byte_capacity");const noView=createRecipeCache({maxViewBytes:1});eq(noView.getView(A).cacheHit,false);eq(noView.getView(A).cacheHit,false);eq(noView.stats().views.entries,0);
eq(predictViews(A,null).length,2);const forward=predictViews(C,A);eq(forward[0].camera.x,18);eq(forward[1].camera.x,19);eq(new Set(forward.map(x=>JSON.stringify(x))).size,forward.length);
// Generate a previously untested sequence along authoritative fixed-world road centerline paths.
const world=createPersistentWorld(),route=[[-2,1],[-1,1],[0,1],[0,0],[0,-1],[1,-1],[2,-1]],dirs=[[0,-1],[1,0],[0,1],[-1,0]],forwardPoses=[];
for(let i=0;i<route.length-1;i++){
 const [cx,cz]=route[i],[nx,nz]=route[i+1],h=dirs.findIndex(([dx,dz])=>cx+dx===nx&&cz+dz===nz);
 const p=world.getChunk(cx,cz).paths.find(x=>x.direction===DIR[h]),n=world.getChunk(nx,nz).paths.find(x=>x.direction===DIR[(h+2)%4]);check(p&&n);
 let coord=[...p.points].reverse().map(([x,z])=>[cx*CHUNK_M+x/1000,cz*CHUNK_M+z/1000]).concat(n.points.map(([x,z])=>[nx*CHUNK_M+x/1000,nz*CHUNK_M+z/1000]));
 coord=coord.filter((x,j)=>j===0||x[0]!==coord[j-1][0]||x[1]!==coord[j-1][1]);
 for(let j=1;j<coord.length;j++){
  const [x,z]=coord[j-1],[ex,ez]=coord[j],dx=ex-x,dz=ez-z,L=Math.hypot(dx,dz);if(!L)continue;
  for(let s=0;s<L;s+=2)forwardPoses.push(makeViewRequest({x:x+dx/L*s,z:z+dz/L*s,dx:dx/L,dz:dz/L,farM:56,fovDeg:75}));
 }
}
// Exact return visits repeat identical poses; rotate camera at selected poses (same fixed optical center).
const requests=[];for(let i=0;i<forwardPoses.length;i++){
 const r=forwardPoses[i];requests.push(r);
 if(i%17===0){requests.push(makeViewRequest({...r.camera,dx:-r.camera.dz,dz:r.camera.dx},r.lighting));requests.push(r);}
}
for(let i=forwardPoses.length-1;i>=0;i--)requests.push(forwardPoses[i]);
const eventAt=Math.floor(requests.length/2),event={cx:0,cz:0,kind:"local_door_toggle",doorId:"demo-door",state:"open"};
const modeConfig={
 baseline:{maxViewEntries:0,maxViewBytes:0,maxRegionEntries:0,maxRegionBytes:0,maxTasks:0,maxInFlight:0},
 cache:{maxViewEntries:96,maxViewBytes:8*1024*1024},
 prefetch:{maxViewEntries:96,maxViewBytes:8*1024*1024}
};
function run(mode){
 const c=createRecipeCache(modeConfig[mode]),hashes=[];let fullRegionBytes=0,deltaRegionBytes=0,prevRecipe=null,prevReq=null,deltaRetained=0,eventReceipt=null;
 const start=performance.now();
 for(let i=0;i<requests.length;i++){
  if(i===eventAt)eventReceipt=c.applyRegionEvent(event);
  const request=requests[i],{recipe}=c.getView(request);hashes.push(sha(recipe));fullRegionBytes+=recipe.visible.reduce((acc,v)=>acc+bytes(v.region),0);
  if(prevRecipe){const d=recipeDelta(prevRecipe,recipe);deltaRegionBytes+=d.updated.reduce((acc,v)=>acc+bytes(v),0);deltaRetained+=d.retained.length;}else deltaRegionBytes+=recipe.visible.reduce((acc,v)=>acc+bytes(v.region),0);
  if(mode==="prefetch"){
   let scheduled=0;for(const req of predictViews(request,prevReq)){if(c.enqueue(req).queued)scheduled++;if(scheduled>=2)break;}
   for(let n=0;n<2;n++){const job=c.take();if(!job)break;const result=c.prepare(job);if(result)c.complete(job,result);}
  }
  prevRecipe=recipe;prevReq=request;
 }
 return {mode,elapsedMs:performance.now()-start,hashes,fullRegionBytes,deltaRegionBytes,deltaRetained,eventReceipt,stats:c.stats()};
}
const base=run("baseline"),only=run("cache"),ahead=run("prefetch");
eq(only.hashes,base.hashes,"cached exact observations");eq(ahead.hashes,base.hashes,"prefetched exact observations");
eq(only.fullRegionBytes,base.fullRegionBytes);eq(ahead.deltaRegionBytes,base.deltaRegionBytes);
check(ahead.stats.prefetchUsed>0);check(only.stats.regionBuilds<base.stats.regionBuilds);check(ahead.stats.regionBuilds<base.stats.regionBuilds);
for(const r of [base,only,ahead]){const s=r.stats;check(s.views.entries<=s.views.maxEntries&&s.views.bytes<=s.views.maxBytes);check(s.regions.entries<=s.regions.maxEntries&&s.regions.bytes<=s.regions.maxBytes);check(s.queue.tasks<=s.queue.maxTasks&&s.queue.bytes<=s.queue.maxTaskBytes);eq(s.world.outsideRejections,0);}
const clean=r=>{const {hashes,...rest}=r;return rest;};
console.log(JSON.stringify({scope:"deterministic structured view recipe, simulated worker queue; no images/renderer/ML or real agent execution",identity:IDENTITY,checks,trajectory:{forwardPoses:forwardPoses.length,requests:requests.length,eventAt,event,observationDigest:sha(base.hashes)},localEvent:{event:ev,regionRebuilds:1,retained:delta.retained.length,updated:delta.updated.map(v=>v.id),unaffectedCachedViewRetained:true,staleClosedViewRejected:true,unchangedRepeatRejected:true,doorFixture:"metadata only, no physical door mesh/raycast/hand animation"},comparisons:[clean(base),clean(only),clean(ahead)],limitations:["CPU elapsed includes all selected view construction, hashing, deltas and synchronous speculative work; not frame timing or energy","structured region JSON bytes only, not image tiles, GPU transfer or encoded network bytes","one fixed source world and synthetic local semantic event","no actual Neo jobs or learned prediction; forward-biased deterministic candidate policy","exact camera key; no approximate pose equivalence, no learned renderer"]},null,2));

