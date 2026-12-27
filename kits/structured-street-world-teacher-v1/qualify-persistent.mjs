import assert from "node:assert/strict";
import {createHash} from "node:crypto";
import {performance} from "node:perf_hooks";
import {CHUNK_M,DIR,CAPSULE} from "./world-engine.mjs";
import {IDENTITY,DOJO_ZONE,createPersistentWorld,persistentPlannerView,admitPersistentTurn,observePersistent,movePersistent,persistentGround} from "./persistent-world.mjs";
let checks=0;const eq=(a,b,msg)=>{checks++;assert.deepEqual(a,b,msg);};const check=(v,msg)=>{checks++;assert.ok(v,msg);};
const sha=x=>createHash("sha256").update(JSON.stringify(x)).digest("hex");
const world=createPersistentWorld({maxCache:8}),identity=world.identity();
eq(identity,IDENTITY);eq(JSON.parse(JSON.stringify(identity)),IDENTITY);
assert.throws(()=>createPersistentWorld({identity:{...identity,seed:"different"}}));assert.throws(()=>createPersistentWorld({identity:{...identity,bounds:{...identity.bounds,maxCx:4}}}));checks+=2;
const before=world.stats();assert.throws(()=>world.getChunk(4,0));assert.throws(()=>world.getChunk(-4,0));assert.throws(()=>world.getChunk(0,4));assert.throws(()=>world.getChunk(0,-4));checks+=4;eq(world.stats().uniqueChunks,before.uniqueChunks);eq(world.stats().misses,before.misses);
// One held trajectory on the fixed world. It follows exact open centerlines, never invents more chunks.
const itinerary=[[-2,1],[-1,1],[0,1],[0,0],[0,-1],[1,-1],[2,-1],[1,-1],[0,-1],[0,0],[0,1],[-1,1],[-2,1]];
const v=[[0,-1],[1,0],[0,1],[-1,0]],poses=[];
let routeTransitions=0;
for(let i=0;i<itinerary.length-1;i++){
 const [cx,cz]=itinerary[i],[nx,nz]=itinerary[i+1],h=v.findIndex(([dx,dz])=>cx+dx===nx&&cz+dz===nz);check(h>=0);
 const cur=persistentPlannerView(world,cx,cz,h),admission=admitPersistentTurn(world,cur,{...cur,turn:"straight"});check(admission.admitted);eq(admission.next,{cx:nx,cz:nz,heading:h});routeTransitions++;
 const p=world.getChunk(cx,cz).paths.find(x=>x.direction===DIR[h]),q=world.getChunk(nx,nz).paths.find(x=>x.direction===DIR[(h+2)%4]);
 check(p&&q);let coords=[...p.points].reverse().map(([x,z])=>[cx*CHUNK_M+x/1000,cz*CHUNK_M+z/1000]).concat(q.points.map(([x,z])=>[nx*CHUNK_M+x/1000,nz*CHUNK_M+z/1000]));
 coords=coords.filter((p,k)=>k===0||p[0]!==coords[k-1][0]||p[1]!==coords[k-1][1]);
 for(let j=1;j<coords.length;j++){
  const [x0,z0]=coords[j-1],[x1,z1]=coords[j],dx=x1-x0,dz=z1-z0,d=Math.hypot(dx,dz);if(!d)continue;
  const steps=Math.ceil(d/4);
  for(let step=0;step<steps;step++){
   const t=step/steps,x=x0+dx*t,z=z0+dz*t;eq(persistentGround(world,x,z),0,"camera centerline ground");
   poses.push({x,z,dx:dx/d,dz:dz/d,farM:72,fovDeg:80});
  }
 }
}
let samples=0,visibleRecords=0;const hashes=[],t0=performance.now();
for(const camera of poses){const o=observePersistent(world,camera);hashes.push(sha(o));samples++;for(const c of o.visible){check(c.cx>=-3&&c.cx<=3&&c.cz>=-3&&c.cz<=3);for(const p of c.portals)if(p.boundary)eq(p.open,false);visibleRecords++;}}
const sampleMs=performance.now()-t0,afterPath=world.stats();check(afterPath.evictions>0);check(afterPath.uniqueChunks<=49);eq(afterPath.outsideRejections,4);
let returnChecks=0;for(let i=poses.length-1;i>=0;i-=3){eq(sha(observePersistent(world,poses[i])),hashes[i],"same camera revisit after eviction");returnChecks++;}
const restored=createPersistentWorld({identity:JSON.parse(JSON.stringify(identity)),maxCache:5});let restartChecks=0;for(let i=0;i<poses.length;i+=5){eq(sha(observePersistent(restored,poses[i])),hashes[i],"cold world restore same observation");restartChecks++;}
eq(restored.stats().outsideRejections,0);check(restored.stats().uniqueChunks<=49);
const fullCache=createPersistentWorld(),stressCache=createPersistentWorld({maxCache:8}),touched=new Set();let fullCacheChecks=0,stressCacheChecks=0;
const stressStart=performance.now();for(let i=0;i<poses.length;i++){eq(sha(observePersistent(stressCache,poses[i])),hashes[i]);stressCacheChecks++;}
const stressMs=performance.now()-stressStart,stressStats=stressCache.stats();check(stressStats.evictions>0);
const fullStart=performance.now();for(let i=0;i<poses.length;i++){const o=observePersistent(fullCache,poses[i]);eq(sha(o),hashes[i]);eq(o.semanticZones,[DOJO_ZONE]);for(const v of o.visible)touched.add(v.cx+":"+v.cz);fullCacheChecks++;}
const fullMs=performance.now()-fullStart,fullStats=fullCache.stats();eq(fullStats.maxCache,49);eq(fullStats.evictions,0);eq(fullStats.misses,fullStats.uniqueChunks);check(fullStats.uniqueChunks<=49);eq(fullStats.uniqueChunks,stressStats.uniqueChunks);
let serializedTouchedGeometryBytes=0;for(const key of touched){const [cx,cz]=key.split(":").map(Number);serializedTouchedGeometryBytes+=Buffer.byteLength(JSON.stringify(fullCache.getChunk(cx,cz)));}
check(serializedTouchedGeometryBytes>0);eq(fullCache.stats().uniqueChunks,fullStats.uniqueChunks);

let boundaryRoutes=0,boundaryMotion=0;
for(const [cx,cz,h] of [[3,0,1],[-3,0,3],[0,3,2],[0,-3,0]]){
 const cur=persistentPlannerView(world,cx,cz,h);eq(cur.relativeOpen[1],0);eq(admitPersistentTurn(world,cur,{...cur,turn:"straight"}),{admitted:false,reason:"finite_world_boundary"});boundaryRoutes++;
 const portal=world.getChunk(cx,cz).portals[h],offset=portal.offsetMM/1000,clear=CAPSULE.radiusM+.1;
 const x=h===1?(cx+1)*32-clear:h===3?cx*32+clear:cx*32+offset,z=h===2?(cz+1)*32-clear:h===0?cz*32+clear:cz*32+offset;
 const y=persistentGround(world,x,z),[dx,dz]=v[h],r=movePersistent(world,{x,z,y},{vx:5*dx,vz:5*dz},.25);eq(r.status,"finite_world_boundary");eq(r.moved,false);boundaryMotion++;
}
const c=world.getChunk(0,0),z=c.portals[1].offsetMM/1000,at={x:31.45,z,y:persistentGround(world,31.45,z)};
const moved=movePersistent(world,at,{vx:5,vz:0},.25);eq(moved.status,"ok");check(moved.x>32);
const stale=persistentPlannerView(world,0,0,1);eq(admitPersistentTurn(world,stale,{...stale,worldId:"different",turn:"straight"}).admitted,false);
assert.throws(()=>observePersistent(world,{x:128,z:0,dx:1,dz:0}));checks++;
const final=world.stats();eq(final.outsideRejections,4,"only explicit controlled out-of-bounds calls; no implicit requests");check(final.uniqueChunks<=49);
console.log(JSON.stringify({scope:"one fixed, finite structured city teacher; no rendering, learned pixels or broad new worlds",identity,meters:{width:224,depth:224},checks,routeTransitions,cameraPoses:samples,visibleChunkRecords:visibleRecords,returnChecks,restartChecks,boundaryRoutes,boundaryMotion,interiorSeamWalks:1,fullCacheChecks,stressCacheChecks,fullCacheComparison:{stressed8:stressStats,default49:fullStats,stressed8Ms:stressMs,default49Ms:fullMs,serializedTouchedGeometryBytes,note:"JSON payload bytes, not exact JS heap or frame memory"},semanticDojoAnchor:DOJO_ZONE,uniqueChunks:final.uniqueChunks,maxUniqueChunks:49,cacheAfterTrajectory:afterPath,cacheAfterReturn:final,coldRestoreCache:restored.stats(),observationSha256:sha(hashes),trajectoryObservationCpuMs:sampleMs,limitations:["camera poses follow deterministic centerlines, not renderer/actual frame output","finite perimeter is a navigation/motion boundary; underlying local road geometry may terminate there, frame learner must observe boundary flags","single fixed world identity, no persistence server or user account","numerical toy motion only"]},null,2));

