import assert from "node:assert/strict";
import {createHash} from "node:crypto";
import {performance} from "node:perf_hooks";
import {createPersistentWorld,IDENTITY} from "../structured-street-world-teacher-v1/persistent-world.mjs";
import {DIR,CHUNK_M} from "../structured-street-world-teacher-v1/world-engine.mjs";
import {createRecipeCache,makeViewRequest,predictViews,predictConservative,recipeDelta} from "./view-recipe-cache.mjs";
let checks=0;const eq=(a,b,m)=>{checks++;assert.deepEqual(a,b,m);};const check=(v,m)=>{checks++;assert.ok(v,m);};
const sha=o=>createHash("sha256").update(JSON.stringify(o)).digest("hex");
const bytes=o=>Buffer.byteLength(JSON.stringify(o));
const a=makeViewRequest({x:10,z:16,dx:1,dz:0}),b=makeViewRequest({...a.camera,x:12}),c=makeViewRequest({...a.camera,x:14});
eq(predictConservative(c,b,a)[0].camera.x,16);eq(predictConservative(c,b,null),[]);
eq(predictConservative(makeViewRequest({...c.camera,x:15}),b,a),[]);
eq(predictConservative(makeViewRequest({...c.camera,dx:0,dz:1}),b,a),[]);
eq(predictConservative(makeViewRequest(c.camera,{...c.lighting,mode:"night"}),b,a),[]);
const ta=makeViewRequest({x:16,z:16,dx:1,dz:0}),tb=makeViewRequest({...ta.camera,dx:0,dz:1}),tc=makeViewRequest({...ta.camera,dx:-1,dz:0});
eq(predictConservative(tc,tb,ta)[0].camera.dx,0);eq(predictConservative(tc,tb,ta)[0].camera.dz,-1);eq(predictConservative(ta,tb,ta),[]);
// Disjoint held itinerary: different north/south spine section, distinct travel directions and pose schedule.
const world=createPersistentWorld(),route=[[-3,-2],[-2,-2],[-1,-2],[0,-2],[0,-1],[0,0],[0,1],[1,1],[2,1],[3,1]],dir=[[0,-1],[1,0],[0,1],[-1,0]],forward=[];
for(let i=0;i<route.length-1;i++){
 const [cx,cz]=route[i],[nx,nz]=route[i+1],h=dir.findIndex(([dx,dz])=>cx+dx===nx&&cz+dz===nz);
 const p=world.getChunk(cx,cz).paths.find(x=>x.direction===DIR[h]),n=world.getChunk(nx,nz).paths.find(x=>x.direction===DIR[(h+2)%4]);check(p&&n);
 let xy=[...p.points].reverse().map(([x,z])=>[cx*CHUNK_M+x/1000,cz*CHUNK_M+z/1000]).concat(n.points.map(([x,z])=>[nx*CHUNK_M+x/1000,nz*CHUNK_M+z/1000]));
 xy=xy.filter((v,j)=>j===0||v[0]!==xy[j-1][0]||v[1]!==xy[j-1][1]);
 for(let j=1;j<xy.length;j++){
  const [x,z]=xy[j-1],[ex,ez]=xy[j],dx=ex-x,dz=ez-z,L=Math.hypot(dx,dz);if(!L)continue;
  for(let s=0;s<L;s+=2)forward.push(makeViewRequest({x:x+dx/L*s,z:z+dz/L*s,dx:dx/L,dz:dz/L,fovDeg:70,farM:48,focalMM:40}));
 }
}
const requests=[];for(let i=0;i<forward.length;i++){
 const r=forward[i];requests.push(r);
 if(i%13===0){const turn=makeViewRequest({...r.camera,dx:r.camera.dz,dz:-r.camera.dx},r.lighting);requests.push(turn);requests.push(r);}
}
for(let i=forward.length-1;i>=0;i--)requests.push(forward[i]);
const eventAt=Math.floor(requests.length/2),event={cx:0,cz:0,kind:"local_door_toggle",doorId:"demo-door",state:"open"};
const modes={baseline:{maxViewEntries:0,maxViewBytes:0,maxRegionEntries:0,maxRegionBytes:0,maxTasks:0,maxInFlight:0},cache:{},aggressive:{},conservative:{}};
function run(mode){
 const cache=createRecipeCache(modes[mode]),keys=[];let prevReq=null,olderReq=null,previousRecipe=null,fullBytes=0,deltaBytes=0;
 const start=performance.now();
 for(let i=0;i<requests.length;i++){
  if(i===eventAt)cache.applyRegionEvent(event);
  const request=requests[i],{recipe}=cache.getView(request);keys.push(sha(recipe));
  const full=recipe.visible.reduce((n,r)=>n+bytes(r.region),0);fullBytes+=full;deltaBytes+=previousRecipe?recipeDelta(previousRecipe,recipe).updated.reduce((n,r)=>n+bytes(r),0):full;
  if(mode==="aggressive"||mode==="conservative"){
   const proposals=mode==="aggressive"?predictViews(request,prevReq):predictConservative(request,prevReq,olderReq),budget=mode==="aggressive"?2:1;
   let sent=0;for(const p of proposals){if(cache.enqueue(p).queued)sent++;if(sent>=budget)break;}
   for(let k=0;k<budget;k++){const job=cache.take();if(!job)break;const r=cache.prepare(job);if(r)cache.complete(job,r);}
  }
  olderReq=prevReq;prevReq=request;previousRecipe=recipe;
 }
 return {mode,elapsedMs:performance.now()-start,keys,fullBytes,deltaBytes,stats:cache.stats()};
}
const r=["baseline","cache","aggressive","conservative"].map(run),[base,only,agg,cons]=r;
for(const v of r){eq(v.keys,base.keys);eq(v.fullBytes,base.fullBytes);eq(v.deltaBytes,base.deltaBytes);check(v.stats.views.bytes<=v.stats.views.maxBytes);check(v.stats.regions.bytes<=v.stats.regions.maxBytes);eq(v.stats.world.outsideRejections,0);}
check(cons.stats.demandHits>only.stats.demandHits,"conservative must improve demand hits over cache-only");
check(cons.stats.viewBuilds<agg.stats.viewBuilds,"less total speculative work");
check(cons.stats.prefetchUsed>0);
check(cons.stats.prefetchUsed/cons.stats.prefetchAccepted>agg.stats.prefetchUsed/agg.stats.prefetchAccepted,"better useful fraction");
const clean=x=>{const {keys,...v}=x;return v;};
console.log(JSON.stringify({scope:"fresh held-out one-world trajectory, retake deterministic prefetch budget; no models/images/agent execution",identity:IDENTITY,checks,trajectory:{forwardPoses:forward.length,requests:requests.length,eventAt,observationDigest:sha(base.keys)},policy:"one candidate only after two identical position steps and unchanged optics/direction, or two consecutive same-direction quarter turns in place; otherwise no prefetch",comparisons:r.map(clean),qualification:"reduce speculative work vs aggressive while improving demand hits over cache-only; total elapsed timing is CPU-host one-run comparison and may remain slower than no-speculation cache; no energy claim"},null,2));

