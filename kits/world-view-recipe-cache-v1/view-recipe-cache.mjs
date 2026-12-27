/** Source-only deterministic view/region recipe cache for one fixed world.
 * No rendering, pixel model, network, external worker execution or user actions.
 */
import {visibleChunks, CHUNK_M} from "../structured-street-world-teacher-v1/world-engine.mjs";
import {IDENTITY, DOJO_ZONE, createPersistentWorld} from "../structured-street-world-teacher-v1/persistent-world.mjs";
const SCHEMA="axiom-view-recipe-v1";
export const DEFAULT_LIGHTING=Object.freeze({mode:"day",sunAzimuthDeg:150,sunElevationDeg:35,exposureEV:0,temperatureK:5600});
const DEFAULT_CAMERA=Object.freeze({x:16,y:1.65,z:16,dx:1,dz:0,pitchDeg:0,rollDeg:0,fovDeg:80,farM:72,focalMM:35,frameWidth:1280,frameHeight:720});
const B=IDENTITY.bounds,X0=B.minCx*CHUNK_M,X1=(B.maxCx+1)*CHUNK_M,Z0=B.minCz*CHUNK_M,Z1=(B.maxCz+1)*CHUNK_M;
const regionId=(cx,cz)=>cx+":"+cz, validRegion=(cx,cz)=>Number.isSafeInteger(cx)&&Number.isSafeInteger(cz)&&cx>=B.minCx&&cx<=B.maxCx&&cz>=B.minCz&&cz<=B.maxCz;
const byteSize=v=>new TextEncoder().encode(JSON.stringify(v)).byteLength;
const freeze=v=>{if(v&&typeof v==="object"&&!Object.isFrozen(v)){for(const x of Object.values(v))freeze(x);Object.freeze(v);}return v;};
const canonicalNumber=n=>Object.is(n,-0)?0:n;
const num=(n,min,max)=>typeof n==="number"&&Number.isFinite(n)&&n>=min&&n<=max;
const strict=(o,fields)=>o&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).every(k=>fields.includes(k));
function normalizeCamera(input){
 if(!strict(input,Object.keys(DEFAULT_CAMERA)))throw new TypeError("unexpected camera fields");
 const c={...DEFAULT_CAMERA,...input};
 if(!num(c.x,X0,X1-1e-9)||!num(c.z,Z0,Z1-1e-9)||!num(c.y,0,30)||!num(c.dx,-1,1)||!num(c.dz,-1,1)||Math.hypot(c.dx,c.dz)<1e-6||!num(c.pitchDeg,-89,89)||!num(c.rollDeg,-180,180)||!num(c.fovDeg,1,150)||!num(c.farM,1,128)||!num(c.focalMM,1,200)||!Number.isInteger(c.frameWidth)||!num(c.frameWidth,16,8192)||!Number.isInteger(c.frameHeight)||!num(c.frameHeight,16,8192))throw new TypeError("invalid bounded camera");
 return Object.fromEntries(Object.keys(DEFAULT_CAMERA).map(k=>[k,canonicalNumber(c[k])]));
}
function normalizeLighting(input){
 if(!strict(input,Object.keys(DEFAULT_LIGHTING)))throw new TypeError("unexpected lighting fields");
 const l={...DEFAULT_LIGHTING,...input};
 if(!["day","dusk","night"].includes(l.mode)||!num(l.sunAzimuthDeg,0,360)||!num(l.sunElevationDeg,-90,90)||!num(l.exposureEV,-16,16)||!num(l.temperatureK,1000,15000))throw new TypeError("invalid lighting");
 return {mode:l.mode,sunAzimuthDeg:canonicalNumber(l.sunAzimuthDeg),sunElevationDeg:canonicalNumber(l.sunElevationDeg),exposureEV:canonicalNumber(l.exposureEV),temperatureK:canonicalNumber(l.temperatureK)};
}
export function makeViewRequest(camera={},lighting={}){
 return freeze({worldId:IDENTITY.worldId,seed:IDENTITY.seed,version:IDENTITY.version,camera:normalizeCamera(camera),lighting:normalizeLighting(lighting)});
}
function normalizeRequest(r){
 if(!strict(r,["worldId","seed","version","camera","lighting"])||r.worldId!==IDENTITY.worldId||r.seed!==IDENTITY.seed||r.version!==IDENTITY.version||!r.camera||!r.lighting)throw new TypeError("invalid or stale world request");
 return makeViewRequest(r.camera,r.lighting);
}
class ByteLRU{
 constructor(maxCount,maxBytes){if(!Number.isSafeInteger(maxCount)||maxCount<0||!Number.isSafeInteger(maxBytes)||maxBytes<0)throw new TypeError("invalid cache bound");this.maxCount=maxCount;this.maxBytes=maxBytes;this.map=new Map();this.bytes=0;this.evictions=0;this.rejected=0;this.invalidated=0;}
 has(key){return this.map.has(key);}
 get(key){const r=this.map.get(key);if(r){this.map.delete(key);this.map.set(key,r);}return r?.value;}
 delete(key){const r=this.map.get(key);if(!r)return false;this.map.delete(key);this.bytes-=r.bytes;return true;}
 set(key,value){const bytes=byteSize({key,value});if(this.maxCount===0||bytes>this.maxBytes){this.rejected++;return false;}
  this.delete(key);while(this.map.size>=this.maxCount||this.bytes+bytes>this.maxBytes){const oldest=this.map.keys().next().value;if(oldest===undefined){this.rejected++;return false;}this.delete(oldest);this.evictions++;}
  this.map.set(key,{bytes,value});this.bytes+=bytes;return true;}
 dropWhere(fn){let n=0;for(const [k,r] of this.map)if(fn(r.value,k)){this.delete(k);n++;}this.invalidated+=n;return n;}
 stats(){return {entries:this.map.size,bytes:this.bytes,maxEntries:this.maxCount,maxBytes:this.maxBytes,evictions:this.evictions,rejected:this.rejected,invalidated:this.invalidated};}
}
const neighborOpen=(cx,cz,idx)=>{const [dx,dz]=[[0,-1],[1,0],[0,1],[-1,0]][idx];return validRegion(cx+dx,cz+dz);};
const regionKey=(cx,cz,revision)=>JSON.stringify([SCHEMA,IDENTITY.worldId,IDENTITY.seed,IDENTITY.version,cx,cz,revision]);
export function createRecipeCache({maxViewEntries=96,maxViewBytes=8*1024*1024,maxRegionEntries=49,maxRegionBytes=512*1024,maxTasks=8,maxTaskBytes=256*1024,maxInFlight=2}={}){
 for(const [n,m] of [[maxViewEntries,256],[maxRegionEntries,49],[maxTasks,16],[maxInFlight,4]])if(!Number.isInteger(n)||n<0||n>m)throw new TypeError("invalid bounded capacity");
 for(const [n,m] of [[maxViewBytes,16*1024*1024],[maxRegionBytes,2*1024*1024],[maxTaskBytes,512*1024]])if(!Number.isSafeInteger(n)||n<0||n>m)throw new TypeError("invalid bounded bytes");
 if(maxInFlight>maxTasks)throw new TypeError("in-flight capacity exceeds total");
 const world=createPersistentWorld(),views=new ByteLRU(maxViewEntries,maxViewBytes),regions=new ByteLRU(maxRegionEntries,maxRegionBytes);
 const revisionState=new Map(),tasks=new Map(),byKey=new Map(),prepared=new WeakMap();let taskBytes=0,nextId=0;
 const m={regionBuilds:0,regionHits:0,viewBuilds:0,demandRequests:0,demandHits:0,demandMisses:0,prefetchEnqueued:0,prefetchDedup:0,queueRejected:0,prefetchPrepared:0,prefetchAccepted:0,prefetchUsed:0,cancelled:0,staleOrForgedRejected:0,events:0};
 const state=(cx,cz)=>revisionState.get(regionId(cx,cz))??{revision:0,lightNote:"default",doorState:"closed"};
 function context(req){
  const r=normalizeRequest(req),visible=visibleChunks(r.camera).filter(c=>validRegion(c.cx,c.cz)).map(c=>({...c,id:regionId(c.cx,c.cz),revision:state(c.cx,c.cz).revision}));
  // Region revisions are sorted by coordinates rather than culling iteration/order.
  const revisions=visible.map(c=>[c.cx,c.cz,c.revision]).sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
  const key=JSON.stringify([SCHEMA,r.worldId,r.seed,r.version,r.camera,r.lighting,revisions]);
  return freeze({key,request:r,visible,revisions});
 }
 function regionRecipe(v){
  const k=regionKey(v.cx,v.cz,v.revision),hit=regions.get(k);
  if(hit){m.regionHits++;return hit;}
  const s=state(v.cx,v.cz);if(s.revision!==v.revision)throw new Error("stale region revision");
  const chunk=world.getChunk(v.cx,v.cz);m.regionBuilds++;
  // Fixed structured geometry; the local event modifies only per-region semantic metadata.
  const value=freeze({key:k,id:v.id,cx:v.cx,cz:v.cz,revision:v.revision,lightNote:s.lightNote,door:v.cx===0&&v.cz===0?{id:"demo-door",state:s.doorState,geometryStatus:"not_modeled"}:null,fingerprint:chunk.fingerprint,originMM:chunk.originMM,
    surfaces:chunk.surfaces,buildings:chunk.buildings,portals:chunk.portals.map((p,i)=>({...p,sourceOpen:p.open,open:p.open&&neighborOpen(v.cx,v.cz,i),boundary:!neighborOpen(v.cx,v.cz,i)}))});
  regions.set(k,value);return value;
 }
 function build(ctx){
  if(context(ctx.request).key!==ctx.key)throw new Error("stale recipe context");
  m.viewBuilds++;
  return freeze({schema:SCHEMA,key:ctx.key,request:ctx.request,regionRevisionSignature:ctx.revisions,semanticZones:[DOJO_ZONE],visible:ctx.visible.map(v=>({cx:v.cx,cz:v.cz,distanceM:v.distanceM,lod:v.lod,region:regionRecipe(v)}))});
 }
 function remove(id){const t=tasks.get(id);if(!t)return false;tasks.delete(id);byKey.delete(t.job.key);taskBytes-=t.bytes;return true;}
 function cancel(id){if(remove(id)){m.cancelled++;return true;}return false;}
 function getView(req){
  const ctx=context(req);m.demandRequests++;
  const cached=views.get(ctx.key);
  if(cached){m.demandHits++;if(cached.prefetch&&!cached.used){cached.used=1;m.prefetchUsed++;}return {recipe:cached.recipe,cacheHit:true};}
  m.demandMisses++;
  if(byKey.has(ctx.key))cancel(byKey.get(ctx.key));
  const recipe=build(ctx);
  views.set(ctx.key,{recipe,prefetch:false,used:1});
  return {recipe,cacheHit:false};
 }
 function enqueue(req){
  const ctx=context(req);
  if(views.has(ctx.key)||byKey.has(ctx.key)){m.prefetchDedup++;return {queued:false,reason:"duplicate_or_cached"};}
  if(tasks.size>=maxTasks||nextId>=Number.MAX_SAFE_INTEGER){m.queueRejected++;return {queued:false,reason:"capacity"};}
  const job=freeze({id:++nextId,key:ctx.key,request:ctx.request,revisions:ctx.revisions});
  const bytes=byteSize(job);if(taskBytes+bytes>maxTaskBytes){m.queueRejected++;return {queued:false,reason:"byte_capacity"};}
  const record={job,bytes,status:"queued"};tasks.set(job.id,record);byKey.set(job.key,job.id);taskBytes+=bytes;m.prefetchEnqueued++;return {queued:true,id:job.id};
 }
 function take(){
  if([...tasks.values()].filter(t=>t.status==="running").length>=maxInFlight)return null;
  for(const t of tasks.values())if(t.status==="queued"){t.status="running";return t.job;}return null;
 }
 function prepare(job){
  const t=tasks.get(job?.id);if(!t||t.job!==job||t.status!=="running"||context(job.request).key!==job.key){m.staleOrForgedRejected++;return null;}
  if(t.prepared){m.staleOrForgedRejected++;return null;}
  const recipe=build(context(job.request));m.prefetchPrepared++;t.prepared=true;
  // Internal immutable result identity, no trust in externally supplied/copy data.
  prepared.set(recipe,job);return recipe;
 }
 function complete(job,recipe){
  const t=tasks.get(job?.id);
  if(!t||t.job!==job||t.status!=="running"||!recipe||prepared.get(recipe)!==job||context(job.request).key!==job.key){
   m.staleOrForgedRejected++;return {accepted:false,reason:"stale_cancelled_or_unverified"};
  }
  remove(job.id);
  if(!views.set(job.key,{recipe,prefetch:true,used:0})){return {accepted:false,reason:"view_cache_capacity"};}
  m.prefetchAccepted++;return {accepted:true};
 }
 function applyRegionEvent(event){
  if(!event||!validRegion(event.cx,event.cz))throw new TypeError("invalid scoped synthetic event");
  const light=event.kind==="local_light_note"&&strict(event,["cx","cz","kind","state"])&&["default","warm","dim"].includes(event.state);
  const door=event.kind==="local_door_toggle"&&strict(event,["cx","cz","kind","state","doorId"])&&event.cx===0&&event.cz===0&&event.doorId==="demo-door"&&["open","closed"].includes(event.state);
  if(!light&&!door)throw new TypeError("invalid scoped synthetic event");
  const s=state(event.cx,event.cz),id=regionId(event.cx,event.cz),field=light?"lightNote":"doorState";
  if(s[field]===event.state)return {changed:false,id,revision:s.revision,invalidatedViews:0,invalidatedRegions:0,cancelledTasks:0};
  if(s.revision>=Number.MAX_SAFE_INTEGER)throw new RangeError("revision exhausted");
  const revision=s.revision+1;revisionState.set(id,{...s,revision,[field]:event.state});m.events++;
  const invalidatedRegions=regions.dropWhere(r=>r.id===id),invalidatedViews=views.dropWhere(v=>v.recipe.visible.some(x=>x.region.id===id));
  let cancelledTasks=0;for(const t of tasks.values())if(t.job.revisions.some(([cx,cz])=>cx===event.cx&&cz===event.cz)){cancel(t.job.id);cancelledTasks++;}
  return {changed:true,id,revision,invalidatedViews,invalidatedRegions,cancelledTasks};
 }
 function stats(){return {...m,views:views.stats(),regions:regions.stats(),queue:{tasks:tasks.size,bytes:taskBytes,maxTasks,maxTaskBytes,inFlight:[...tasks.values()].filter(t=>t.status==="running").length,maxInFlight},world:world.stats()};}
 return Object.freeze({getView,enqueue,take,prepare,complete,cancel,applyRegionEvent,stats,key:req=>context(req).key});
}
export function predictViews(current,previous){
 const c=normalizeRequest(current),p=previous?normalizeRequest(previous):null,out=[],seen=new Set([JSON.stringify(c)]);
 function add(camera,lighting=c.lighting){try{const v=makeViewRequest(camera,lighting),k=JSON.stringify(v);if(!seen.has(k)){seen.add(k);out.push(v);}}catch{/* out-of-bounds candidate dropped */}}
 if(p){const dx=c.camera.x-p.camera.x,dz=c.camera.z-p.camera.z,step=Math.hypot(dx,dz);
  if(step>1e-6&&step<=4){for(const n of [1,2])add({...c.camera,x:c.camera.x+dx*n,z:c.camera.z+dz*n});}
 }
 // View rotation hypotheses, never actual movement. Candidate order is forward-biased.
 add({...c.camera,dx:-c.camera.dz,dz:c.camera.dx});
 add({...c.camera,dx:c.camera.dz,dz:-c.camera.dx});
 if(p)add(p.camera,p.lighting);
 return out;
}
export function recipeDelta(previous,next){
 if(previous?.schema!==SCHEMA||next?.schema!==SCHEMA)throw new TypeError("invalid view recipe");
 const old=new Map(previous.visible.map(v=>[v.region.id,v.region])),now=new Map(next.visible.map(v=>[v.region.id,v.region]));
 return {retained:[...now].filter(([id,r])=>old.get(id)?.key===r.key).map(([id])=>id),
  updated:[...now].filter(([id,r])=>old.get(id)?.key!==r.key).map(([,r])=>r),
  removed:[...old.keys()].filter(id=>!now.has(id)),
  viewChanged:JSON.stringify(previous.request.camera)!==JSON.stringify(next.request.camera)||JSON.stringify(previous.request.lighting)!==JSON.stringify(next.request.lighting)};
}


// Evidence-gated one-step speculative policy. It never reads future requests.
export function predictConservative(current,previous,older){
 const c=normalizeRequest(current);if(!previous||!older)return [];
 const p=normalizeRequest(previous),o=normalizeRequest(older);
 const optics=r=>JSON.stringify([r.camera.y,r.camera.pitchDeg,r.camera.rollDeg,r.camera.fovDeg,r.camera.farM,r.camera.focalMM,r.camera.frameWidth,r.camera.frameHeight,r.lighting]);
 if(optics(c)!==optics(p)||optics(c)!==optics(o))return [];
 const x=c.camera.x-p.camera.x,z=c.camera.z-p.camera.z,ax=p.camera.x-o.camera.x,az=p.camera.z-o.camera.z;
 const sameDir=(a,b)=>a.camera.dx===b.camera.dx&&a.camera.dz===b.camera.dz;
 let next=null;
 if(x===ax&&z===az&&Math.hypot(x,z)>1e-6&&Math.hypot(x,z)<=4&&sameDir(c,p)&&sameDir(p,o)){
  next={...c.camera,x:c.camera.x+x,z:c.camera.z+z};
 }else if(x===0&&z===0&&ax===0&&az===0){
  const rot=(a,sign)=>[sign===1?-a.camera.dz:a.camera.dz,sign===1?a.camera.dx:-a.camera.dx];
  for(const sign of [1,-1]){
   const [pdx,pdz]=rot(o,sign),[cdx,cdz]=rot(p,sign);
   if(p.camera.dx===pdx&&p.camera.dz===pdz&&c.camera.dx===cdx&&c.camera.dz===cdz){
    const [dx,dz]=rot(c,sign);next={...c.camera,dx,dz};break;
   }
  }
 }
 if(!next)return [];
 try{return [makeViewRequest(next,c.lighting)];}catch{return [];}
}

