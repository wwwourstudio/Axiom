import assert from "node:assert/strict";
import {createHash} from "node:crypto";
import {performance} from "node:perf_hooks";
import {VERSION,CHUNK_MM as D,CHUNK_M,ROAD_MM,SIDEWALK_MM,CURB_MM,DIR,CAPSULE,generateChunk,createWorld,plannerView,admitTurn,visibleChunks,moveCapsule,groundHeight,edgeSignature,observeWorld} from "./world-engine.mjs";
let checks=0;const check=(x,msg)=>{checks++;assert.ok(x,msg);};
const eq=(a,b,msg)=>{checks++;assert.deepEqual(a,b,msg);};
const overlap=(a,b)=>a.x0<b.x1&&a.x1>b.x0&&a.z0<b.z1&&a.z1>b.z0;
const sha=x=>createHash("sha256").update(JSON.stringify(x)).digest("hex");
const fixtures="qualification-v1";const seed=i=>fixtures+"-"+i;
const pointOnRoad=(c,x,z)=>c.surfaces.some(s=>s.kind==="road"&&x>=s.x0&&x<s.x1&&z>=s.z0&&z<s.z1);
let qualifiedChunks=0,qualifiedSeams=0,closedSeams=0,openSeams=0,maxSurfaces=0,minBuildings=Infinity,maxBuildings=0;
let sampleHashes=[];
function inspectChunk(c){
 qualifiedChunks++;eq(c.version,VERSION);eq(c.originMM,[c.cx*D,c.cz*D]);check(Object.isFrozen(c)&&Object.isFrozen(c.buildings));
 eq(c.portals.map(p=>p.direction),DIR);check(c.portals[1].open&&c.portals[3].open);
 if(c.cx%4===0)check(c.portals[0].open&&c.portals[2].open);
 let area=0;
 for(let i=0;i<c.surfaces.length;i++){
  const a=c.surfaces[i];check([a.x0,a.x1,a.z0,a.z1,a.yMM].every(Number.isInteger));check(a.x0>=0&&a.z0>=0&&a.x1<=D&&a.z1<=D&&a.x0<a.x1&&a.z0<a.z1);
  eq(a.yMM,a.kind==="sidewalk"?CURB_MM:0);
  area+=(a.x1-a.x0)*(a.z1-a.z0);for(let j=i+1;j<c.surfaces.length;j++)check(!overlap(a,c.surfaces[j]),"surface overlap");
 }
 eq(area,D*D,"complete exact partition");maxSurfaces=Math.max(maxSurfaces,c.surfaces.length);
 minBuildings=Math.min(minBuildings,c.buildings.length);maxBuildings=Math.max(maxBuildings,c.buildings.length);
 for(let i=0;i<c.buildings.length;i++){
  const b=c.buildings[i];check([b.x0,b.x1,b.z0,b.z1,b.heightMM].every(Number.isInteger));check(b.x0>=0&&b.z0>=0&&b.x1<=D&&b.z1<=D&&b.heightMM>=6400&&b.heightMM%b.floorMM===0);
  for(const s of c.surfaces)if(s.kind!=="ground")check(!overlap({x0:b.x0-500,x1:b.x1+500,z0:b.z0-500,z1:b.z1+500},s),"building clearance");
  for(let j=i+1;j<c.buildings.length;j++)check(!overlap(b,c.buildings[j]),"building overlap");
 }
 eq(c.paths.map(p=>p.direction),c.portals.filter(p=>p.open).map(p=>p.direction));
 for(const path of c.paths){
  eq(path.points.at(-1),[D/2,D/2],"common hub");let previous=path.points[0];
  for(const pt of path.points.slice(1)){check(previous[0]===pt[0]||previous[1]===pt[1],"axis-aligned path");
   const x=Math.max(1,Math.min(D-1,(previous[0]+pt[0])/2)),z=Math.max(1,Math.min(D-1,(previous[1]+pt[1])/2));check(pointOnRoad(c,x,z),"path inside road");previous=pt;}
 }
 const rebuilt=generateChunk({seed:c.seed,cx:c.cx,cz:c.cz});eq(sha(c),sha(rebuilt),"fresh deterministic replay");
}
const fresh=(s,x,z)=>generateChunk({seed:s,cx:x,cz:z});
function seam(c,n,dir,op){
 const a=c.portals[DIR.indexOf(dir)],b=n.portals[DIR.indexOf(op)];
 eq({key:a.key,open:a.open,offsetMM:a.offsetMM},{key:b.key,open:b.open,offsetMM:b.offsetMM},"canonical independent edge");
 const es=edgeSignature(c,dir);eq(es,edgeSignature(n,op),"physical seam surface");
 eq(es[0].lo,0);eq(es.at(-1).hi,D);
 for(let k=1;k<es.length;k++)eq(es[k-1].hi,es[k].lo);
 if(a.open){openSeams++;eq(es.filter(x=>x.kind==="road"),[{kind:"road",lo:a.offsetMM-ROAD_MM/2,hi:a.offsetMM+ROAD_MM/2,yMM:0}]);
 eq(es.filter(x=>x.kind==="sidewalk"),[{kind:"sidewalk",lo:a.offsetMM-ROAD_MM/2-SIDEWALK_MM,hi:a.offsetMM-ROAD_MM/2,yMM:CURB_MM},{kind:"sidewalk",lo:a.offsetMM+ROAD_MM/2,hi:a.offsetMM+ROAD_MM/2+SIDEWALK_MM,yMM:CURB_MM}]);}
 else {closedSeams++;eq(es,[{kind:"ground",lo:0,hi:D,yMM:0}]);}
 qualifiedSeams++;
}
for(let i=0;i<64;i++){
 const s=seed(i),cx=(i*13%19)-9,cz=(i*7%23)-11;
 const c=fresh(s,cx,cz);inspectChunk(c);sampleHashes.push(sha(c));
 for(const [dx,dz,dir,op] of [[1,0,"E","W"],[0,1,"S","N"],[-1,0,"W","E"],[0,-1,"N","S"]]){
  const n=fresh(s,cx+dx,cz+dz);inspectChunk(n);seam(c,n,dir,op);
 }
}
check(openSeams>0&&closedSeams>0);
let connectedSeeds=0;
for(let i=0;i<16;i++){
 const s="global-"+i,grid=new Map();for(let x=-4;x<=4;x++)for(let z=-4;z<=4;z++)grid.set(x+":"+z,fresh(s,x,z));
 const seen=new Set(["0:0"]),queue=[[0,0]],dv=[[0,-1],[1,0],[0,1],[-1,0]];
 while(queue.length){const [x,z]=queue.shift();const c=grid.get(x+":"+z);for(let h=0;h<4;h++)if(c.portals[h].open){const [dx,dz]=dv[h],nx=x+dx,nz=z+dz,k=nx+":"+nz;if(grid.has(k)&&!seen.has(k)){seen.add(k);queue.push([nx,nz]);}}}
 eq(seen.size,grid.size,"bounded connected spine topology");connectedSeeds++;
}
let plannerCases=0,plannerClosed=0,staleCases=0;
for(let i=0;i<64;i++){
 const world=createWorld({seed:"planner-held-"+i});let cx=i%8-4,cz=(i*3)%11-5;
 const c=world.getChunk(cx,cz);
 for(let heading=0;heading<4;heading++){
  const p=plannerView(c,heading);for(const [j,turn] of ["left","straight","right"].entries()){
   const result=admitTurn(world,p,{...p,turn});eq(+result.admitted,p.relativeOpen[j]);plannerCases++;
   if(!result.admitted){plannerClosed++;eq(result.reason,"edge_closed");}
   else {const n=world.getChunk(result.next.cx,result.next.cz);eq(n.portals[(result.next.heading+2)%4].offsetMM,result.portalMM);}
  }
 }
 eq(admitTurn(world,plannerView(c,0),{...plannerView(c,0),seed:"different",turn:"straight"}).admitted,false);
 eq(admitTurn(world,plannerView(c,0),{...plannerView(c,0),version:"unknown",turn:"straight"}).admitted,false);
 eq(admitTurn(world,plannerView(c,0),{...plannerView(c,0),turn:"build"}).admitted,false);
 const actual=plannerView(c,0);
 for(const change of [{cx:actual.cx+1},{cz:actual.cz-1},{heading:1},{seed:"other"},{version:"other"}]){
  eq(admitTurn(world,actual,{...actual,...change,turn:"straight"}),{admitted:false,reason:"invalid_or_stale_context"});staleCases++;
 }
 eq(admitTurn(world,null,{...actual,turn:"straight"}).admitted,false);
}
let cullingCases=0,visibleSamples=0,cullingExcluded=0;
for(let i=0;i<80;i++){
 const a=(i*.731)%(2*Math.PI),x=(i*17.3)%200-100,z=(i*29.7)%200-100,fovDeg=45+i%100,farM=40+i%89;
 const cam={x,z,dx:Math.cos(a),dz:Math.sin(a),fovDeg,farM},v=visibleChunks(cam),set=new Set(v.map(q=>q.cx+":"+q.cz));
 check(new Set(v.map(q=>q.cx+":"+q.cz)).size===v.length);
 for(const q of v){eq(q.lod,q.distanceM<=36?0:q.distanceM<=70?1:2);check(q.distanceM<=farM);}
 // Independent sampled ray point coverage: conservative culling must never lose visible point-containing chunks.
 for(let j=0;j<=20;j++)for(let k=1;k<=20;k++){
  const theta=a+(j/20-.5)*fovDeg*Math.PI/180,dist=farM*k/20*.999999;
  const xx=x+Math.cos(theta)*dist,zz=z+Math.sin(theta)*dist,cc=Math.floor(xx/CHUNK_M)+":"+Math.floor(zz/CHUNK_M);
  check(set.has(cc),"culling false negative sampled point");visibleSamples++;
 }
 const rear=Math.floor((x-Math.cos(a)*farM*.9)/CHUNK_M)+":"+Math.floor((z-Math.sin(a)*farM*.9)/CHUNK_M);
 if(!set.has(rear))cullingExcluded++;
 cullingCases++;
}
check(cullingExcluded>0);
let motionCases=0,faceStops=0,slideCases=0,seamWalks=0,curbSteps=0;
function noOverlapAt(w,r){
 const x=r.x,z=r.z,rr=CAPSULE.radiusM;
 for(let cx=Math.floor((x-rr)/CHUNK_M);cx<=Math.floor((x+rr)/CHUNK_M);cx++)for(let cz=Math.floor((z-rr)/CHUNK_M);cz<=Math.floor((z+rr)/CHUNK_M);cz++)for(const b of w.getChunk(cx,cz).buildings){
 // independent squared Euclidean distance to actual AABB: capsule circle must not intersect.
 const bx0=cx*CHUNK_M+b.x0/1000,bx1=cx*CHUNK_M+b.x1/1000,bz0=cz*CHUNK_M+b.z0/1000,bz1=cz*CHUNK_M+b.z1/1000;
 const xx=Math.max(bx0,Math.min(bx1,x)),zz=Math.max(bz0,Math.min(bz1,z));
 check((x-xx)**2+(z-zz)**2>=rr**2-1e-7,"circle overlap after sweep");
 }
}
for(let i=0;i<64;i++){
 const w=createWorld({seed:"physics-held-"+i}),c=w.getChunk(0,0),p=c.portals[1],z=p.offsetMM/1000;
 const from={x:31.45,z,y:groundHeight(w,31.45,z)};
 const r=moveCapsule(w,from,{vx:100,vz:0},.25);eq(r.status,"ok");check(r.x>32);check(Math.hypot(r.x-from.x,r.z-from.z)<=CAPSULE.maxSpeedMps*.25+1e-8);noOverlapAt(w,r);seamWalks++;motionCases++;
 const west=c.portals[3].offsetMM/1000,curb={x:.25,z:west+ROAD_MM/2000+.1,y:groundHeight(w,.25,west+ROAD_MM/2000+.1)};
 eq(curb.y,CURB_MM/1000);const stepped=moveCapsule(w,curb,{vx:0,vz:-5},.25);eq(stepped.y,0);check(Math.abs(stepped.y-curb.y)<=CAPSULE.maxStepM);noOverlapAt(w,stepped);curbSteps++;motionCases++;
 let tested=false;
 for(const b of c.buildings){
  const x=b.x0/1000-CAPSULE.radiusM-.55,zz=(b.z0+b.z1)/2000,from={x,z:zz,y:groundHeight(w,x,zz)};
  const hit=moveCapsule(w,from,{vx:5,vz:0},.25);if(hit.status==="blocked_start")continue;
  check(hit.status==="slid","known face hit");check(hit.x<=b.x0/1000-CAPSULE.radiusM+1e-8,"no tunneling");noOverlapAt(w,hit);faceStops++;motionCases++;
  const diag=moveCapsule(w,from,{vx:5,vz:2},.25);check(diag.status==="slid");check(diag.z>from.z);noOverlapAt(w,diag);slideCases++;motionCases++;
  tested=true;break;
 }
 check(tested,"each fixture has an independently testable facade");
 eq(moveCapsule(w,{x:16,z:16,y:0},{vx:0,vz:0},.3).status,"invalid_input");
 eq(moveCapsule(w,{x:16,z:16,y:10},{vx:0,vz:0},.1).status,"invalid_ground");
}
const w=createWorld({seed:"cache-test",maxCache:2});const first=w.getChunk(0,0);eq(first,w.getChunk(0,0));w.getChunk(1,0);w.getChunk(2,0);eq(w.stats(),{size:2,hits:1,misses:3,evictions:1,maxCache:2});eq(sha(w.getChunk(0,0)),sha(first));eq(w.identity(),{seed:"cache-test",version:VERSION});
assert.throws(()=>generateChunk({seed:"bad seed",cx:0,cz:0}));assert.throws(()=>generateChunk({seed:"ok",cx:0,cz:0,version:"other"}));assert.throws(()=>visibleChunks({x:0,z:0,dx:0,dz:0}));assert.throws(()=>visibleChunks({x:0,z:0,dx:1.7e308,dz:1.7e308}));assert.throws(()=>edgeSignature(first,"bogus"));checks+=5;
eq(moveCapsule(w,{x:16,z:16,y:0},{vx:1.7e308,vz:1.7e308},.1).status,"invalid_input");
const restored=createWorld(JSON.parse(JSON.stringify(w.identity())));eq(sha(restored.getChunk(0,0)),sha(first),"restored seed and version");
const obser=observeWorld(w,{x:16,z:16,dx:1,dz:0,farM:64});eq(obser.version,VERSION);eq(obser.seed,w.seed);check(obser.visible.every(v=>v.portals.length===4&&typeof v.fingerprint==="string"));eq(obser,observeWorld(w,{x:16,z:16,dx:1,dz:0,farM:64}));
const times=[];let t0=performance.now();for(let i=0;i<640;i++){let start=performance.now();fresh("perf-cold-"+i,i%20-10,(i*3)%17-8);times.push(performance.now()-start);}const totalCold=performance.now()-t0;
const cached=createWorld({seed:"perf-cache",maxCache:128});let locations=Array.from({length:100},(_,i)=>[i%10-5,Math.floor(i/10)-5]);for(const p of locations)cached.getChunk(...p);t0=performance.now();for(let i=0;i<10000;i++)cached.getChunk(...locations[i%100]);const cacheMs=performance.now()-t0;
times.sort((a,b)=>a-b);
const report={scope:"original deterministic structured truth/physics teacher only; no image generation, renderer, learned model, photorealism or external assets required",version:VERSION,checks,qualifiedChunks,qualifiedSeams,openSeams,closedSeams,connectedSeeds,maxSurfaces,minBuildings,maxBuildings,plannerCases,plannerClosed,staleCases,cullingCases,visibleSamples,cullingExcluded,motionCases,faceStops,slideCases,seamWalks,curbSteps,deterministicSha256Digest:sha(sampleHashes),performance:{uncachedChunkSamples:640,totalColdMs:totalCold,medianChunkMs:times[Math.floor(times.length*.5)],p95ChunkMs:times[Math.floor(times.length*.95)],cacheLookups:10000,cacheMs,cacheStats:cached.stats(),note:"uncached builds within warmed Node process; not device GPU or frame latency"},limitations:["culling conservative horizontal angle/range, not occlusion or vertical frustum","LOD is metadata only","capsule horizontal sweep uses conservative AABB expansion and ground following, no rigid-body dynamics/jumping or human physics review","seed hash repeatability is non-cryptographic; independent SHA used in tests","40+ disjoint synthetic seeds; no external data or visual quality claim"]};
console.log(JSON.stringify(report,null,2));

