/**
 * Original deterministic, renderer-independent street/chunk engine v1.
 * Geometry local integer millimeters; camera/capsule APIs world meters.
 * No external assets, ML or network. Road topology is authoritative.
 */
export const VERSION = "axiom-street-v1";
export const CHUNK_MM = 32000;
export const CHUNK_M = 32;
export const ROAD_MM = 6000, SIDEWALK_MM = 1800, CURB_MM = 150;
export const DIR = Object.freeze(["N","E","S","W"]);
const D = CHUNK_MM, C = D / 2, IN = 8000, HALF = ROAD_MM / 2;
const OUT = HALF + SIDEWALK_MM, MAX_COORD = 1000000;
const VEC = [[0,-1],[1,0],[0,1],[-1,0]];
const clamp=(v,lo,hi)=>Math.max(lo,Math.min(hi,v));
const validSeed=s=>typeof s==="string"&&/^[A-Za-z0-9_-]{1,64}$/.test(s);
const validCoord=n=>Number.isSafeInteger(n)&&Math.abs(n)<=MAX_COORD;
const checked=(seed,cx,cz)=>{if(!validSeed(seed)||!validCoord(cx)||!validCoord(cz))throw new TypeError("invalid seed or chunk coordinate");};
function hash32(s){let h=2166136261;for(let i=0;i<s.length;i++){h=Math.imul(h^s.charCodeAt(i),16777619)>>>0;}h^=h>>>16;h=Math.imul(h,0x85ebca6b)>>>0;h^=h>>>13;h=Math.imul(h,0xc2b2ae35)>>>0;return(h^(h>>>16))>>>0;}
const edgeKey=(axis,a,b)=>axis+":"+a+":"+b;
function edge(seed,axis,a,b){
 const key=edgeKey(axis,a,b),h=hash32(VERSION+"|"+seed+"|"+key);
 // E/W corridors always open; every fourth column is N/S spine.
 const open=axis==="X"||a%4===0||(h&3)!==0;
 return {key,open,offsetMM:12000+(h%9)*1000};
}
function portals(seed,cx,cz){
 const e=[edge(seed,"Z",cx,cz),edge(seed,"X",cx+1,cz),edge(seed,"Z",cx,cz+1),edge(seed,"X",cx,cz)];
 return e.map((p,i)=>({direction:DIR[i],...p}));
}
function centerPath(p){
 const u=p.offsetMM;
 switch(p.direction){
  case "N":return [[u,0],[u,IN],[C,IN],[C,C]];
  case "E":return [[D,u],[D-IN,u],[D-IN,C],[C,C]];
  case "S":return [[u,D],[u,D-IN],[C,D-IN],[C,C]];
  case "W":return [[0,u],[IN,u],[IN,C],[C,C]];
  default:throw new Error("invalid direction");
 }
}
const rect=(a,b,h)=>({x0:clamp(Math.min(a[0],b[0])-h,0,D),x1:clamp(Math.max(a[0],b[0])+h,0,D),z0:clamp(Math.min(a[1],b[1])-h,0,D),z1:clamp(Math.max(a[1],b[1])+h,0,D)});
const contains=(r,x,z)=>x>=r.x0&&x<r.x1&&z>=r.z0&&z<r.z1;
const overlap=(a,b)=>a.x0<b.x1&&a.x1>b.x0&&a.z0<b.z1&&a.z1>b.z0;
function partition(road,outer){
 const xx=[...new Set([0,D,...road.flatMap(r=>[r.x0,r.x1]),...outer.flatMap(r=>[r.x0,r.x1])])].sort((a,b)=>a-b);
 const zz=[...new Set([0,D,...road.flatMap(r=>[r.z0,r.z1]),...outer.flatMap(r=>[r.z0,r.z1])])].sort((a,b)=>a-b);
 const result=[];let previous=new Map();
 for(let zi=0;zi<zz.length-1;zi++){
  const z0=zz[zi],z1=zz[zi+1],zm=(z0+z1)/2;let row=[],active=null;
  for(let xi=0;xi<xx.length-1;xi++){
   const x0=xx[xi],x1=xx[xi+1],xm=(x0+x1)/2;
   const kind=road.some(r=>contains(r,xm,zm))?"road":outer.some(r=>contains(r,xm,zm))?"sidewalk":"ground";
   if(active&&active.kind===kind)active.x1=x1;
   else{active={kind,x0,x1,z0,z1,yMM:kind==="sidewalk"?CURB_MM:0};row.push(active);}
  }
  const next=new Map();
  for(const run of row){let k=run.kind+":"+run.x0+":"+run.x1;const prev=previous.get(k);
   if(prev&&prev.z1===z0){prev.z1=z1;next.set(k,prev);}else{result.push(run);next.set(k,run);}
  }previous=next;
 }return result;
}
function facades(seed,cx,cz,outer){
 const buildings=[];
 for(let i=0;i<5;i++)for(let j=0;j<5;j++){
  const h=hash32(VERSION+"|"+seed+"|lot|"+cx+"|"+cz+"|"+i+"|"+j);
  if((h>>>3)%7===0)continue; // occasional vacant parcel
  const x=3500+i*6000,z=3500+j*6000;
  const hw=1900+(h%6)*100,hd=1900+((h>>>8)%6)*100;
  const b={id:"lot-"+i+"-"+j,x0:x-hw,x1:x+hw,z0:z-hd,z1:z+hd,y0:0,heightMM:6400+((h>>>16)%4)*3200,floorMM:3200,material:["brick","stone","glass","stucco"][(h>>>24)%4]};
  const clear={x0:b.x0-500,x1:b.x1+500,z0:b.z0-500,z1:b.z1+500};
  if(!outer.some(r=>overlap(r,clear))&&b.x0>=0&&b.z0>=0&&b.x1<=D&&b.z1<=D)buildings.push(b);
 }return buildings;
}
function freeze(o){if(o&&typeof o==="object"&&!Object.isFrozen(o)){for(const x of Object.values(o))freeze(x);Object.freeze(o);}return o;}
export function generateChunk({seed,cx,cz,version=VERSION}){
 checked(seed,cx,cz);if(version!==VERSION)throw new Error("unsupported generator version");
 const edges=portals(seed,cx,cz),paths=edges.filter(p=>p.open).map(p=>({direction:p.direction,points:centerPath(p)}));
 const road=[],outer=[];
 for(const p of paths)for(let i=1;i<p.points.length;i++){road.push(rect(p.points[i-1],p.points[i],HALF));outer.push(rect(p.points[i-1],p.points[i],OUT));}
 const surfaces=partition(road,outer),buildings=facades(seed,cx,cz,outer);
 const value={version,seed,cx,cz,id:version+":"+seed+":"+cx+":"+cz,unit:"mm",chunkMM:D,
  originMM:[cx*D,cz*D],portals:edges,paths,surfaces,buildings};
 value.fingerprint=hash32(JSON.stringify(value)).toString(16).padStart(8,"0"); // repeatability, not cryptographic admission
 return freeze(value);
}
export function plannerView(chunk,heading){
 if(!Number.isInteger(heading)||heading<0||heading>3)throw new TypeError("heading must be 0..3 N/E/S/W");
 return freeze({version:chunk.version,seed:chunk.seed,cx:chunk.cx,cz:chunk.cz,heading,relativeOpen:[-1,0,1,2].map(k=>+chunk.portals[(heading+k+4)%4].open)});
}
export function admitTurn(world,current,proposal){
 // Current state is trusted controller input, never copied from a model proposal.
 const valid=v=>v&&v.version===VERSION&&v.seed===world.seed&&validCoord(v.cx)&&validCoord(v.cz)&&Number.isInteger(v.heading)&&v.heading>=0&&v.heading<=3;
 if(!valid(current)||!valid(proposal)||["version","seed","cx","cz","heading"].some(k=>current[k]!==proposal[k]))return {admitted:false,reason:"invalid_or_stale_context"};
 const delta={left:-1,straight:0,right:1};if(!Object.hasOwn(delta,proposal.turn))return {admitted:false,reason:"unknown_turn"};
 const h=(proposal.heading+delta[proposal.turn]+4)%4,chunk=world.getChunk(proposal.cx,proposal.cz),p=chunk.portals[h];
 if(!p.open)return {admitted:false,reason:"edge_closed"};
 const [dx,dz]=VEC[h],nx=chunk.cx+dx,nz=chunk.cz+dz;
 if(!validCoord(nx)||!validCoord(nz))return {admitted:false,reason:"world_bound"};
 const q=world.getChunk(nx,nz).portals[(h+2)%4];
 if(!q.open||q.key!==p.key||q.offsetMM!==p.offsetMM)return {admitted:false,reason:"seam_mismatch"};
 return {admitted:true,next:{cx:nx,cz:nz,heading:h},portalMM:p.offsetMM};
}
const finite=(...v)=>v.every(Number.isFinite);
function closestDistance(x,z,x0,z0,x1,z1){return Math.hypot(x-clamp(x,x0,x1),z-clamp(z,z0,z1));}
export function visibleChunks({x,z,dx,dz,fovDeg=90,farM=96}){
 if(!finite(x,z,dx,dz,fovDeg,farM)||Math.hypot(dx,dz)<1e-9||fovDeg<=0||fovDeg>150||farM<=0||farM>128||!validCoord(Math.floor(x/CHUNK_M))||!validCoord(Math.floor(z/CHUNK_M)))throw new TypeError("invalid bounded camera");
 const mag=Math.hypot(dx,dz);if(!Number.isFinite(mag))throw new TypeError("invalid camera direction magnitude"); const half=fovDeg*Math.PI/360,rad=CHUNK_M/Math.SQRT2,out=[];
 const a=Math.floor((x-farM)/CHUNK_M),b=Math.floor((x+farM)/CHUNK_M),c=Math.floor((z-farM)/CHUNK_M),d=Math.floor((z+farM)/CHUNK_M);
 for(let cx=a;cx<=b;cx++)for(let cz=c;cz<=d;cz++){
  if(!validCoord(cx)||!validCoord(cz))continue;
  const x0=cx*CHUNK_M,z0=cz*CHUNK_M,dist=closestDistance(x,z,x0,z0,x0+CHUNK_M,z0+CHUNK_M);
  if(dist>farM)continue;
  const vx=x0+CHUNK_M/2-x,vz=z0+CHUNK_M/2-z,dl=Math.hypot(vx,vz);
  if(dl>rad){const angle=Math.acos(clamp((vx*dx+vz*dz)/(dl*mag),-1,1));if(angle>half+Math.asin(rad/dl)+1e-10)continue;}
  out.push({cx,cz,distanceM:dist,lod:dist<=36?0:dist<=70?1:2});
 }
 return out.sort((a,b)=>a.distanceM-b.distanceM||a.cx-b.cx||a.cz-b.cz);
}
export function createWorld({seed,version=VERSION,maxCache=128}){
 if(!validSeed(seed)||version!==VERSION||!Number.isInteger(maxCache)||maxCache<1||maxCache>256)throw new TypeError("invalid world identity/cache");
 const cache=new Map();let hits=0,misses=0,evictions=0;
 const world={seed,version,getChunk(cx,cz){checked(seed,cx,cz);const k=cx+":"+cz;let v=cache.get(k);
   if(v){hits++;cache.delete(k);cache.set(k,v);return v;}misses++;v=generateChunk({seed,cx,cz});
   if(cache.size>=maxCache){cache.delete(cache.keys().next().value);evictions++;}cache.set(k,v);return v;
  },stats(){return {size:cache.size,hits,misses,evictions,maxCache};},identity(){return {seed,version};}};
 return Object.freeze(world);
}
export const CAPSULE=Object.freeze({radiusM:.35,heightM:1.8,maxSpeedMps:5,maxStepM:.20,maxDtS:.25});
function obstacles(world,x,z,ex,ez){
 const r=CAPSULE.radiusM,out=[];
 const ax=Math.floor((Math.min(x,ex)-r)/CHUNK_M),bx=Math.floor((Math.max(x,ex)+r)/CHUNK_M);
 const az=Math.floor((Math.min(z,ez)-r)/CHUNK_M),bz=Math.floor((Math.max(z,ez)+r)/CHUNK_M);
 for(let cx=ax;cx<=bx;cx++)for(let cz=az;cz<=bz;cz++){
  const chunk=world.getChunk(cx,cz);for(const b of chunk.buildings)out.push({x0:cx*CHUNK_M+b.x0/1000-r,x1:cx*CHUNK_M+b.x1/1000+r,z0:cz*CHUNK_M+b.z0/1000-r,z1:cz*CHUNK_M+b.z1/1000+r,id:chunk.id+":"+b.id});
 }return out;
}
function inBox(b,x,z){return x>b.x0+1e-8&&x<b.x1-1e-8&&z>b.z0+1e-8&&z<b.z1-1e-8;}
function sweep(x,z,dx,dz,b){
 let enter=0,leave=1,axis=null;
 for(const [p,v,lo,hi,k] of [[x,dx,b.x0,b.x1,"x"],[z,dz,b.z0,b.z1,"z"]]){
  if(Math.abs(v)<1e-12){if(p<=lo||p>=hi)return null;continue;}
  let e=(lo-p)/v,l=(hi-p)/v;if(e>l)[e,l]=[l,e];
  if(e>=enter){enter=e;axis=k;}leave=Math.min(leave,l);
  if(enter>leave)return null;
 }
 if(axis===null||leave<0||enter<0||enter>1)return null;
 return {t:enter,axis};
}
export function groundHeight(world,x,z){
 const cx=Math.floor(x/CHUNK_M),cz=Math.floor(z/CHUNK_M);
 const c=world.getChunk(cx,cz),lx=(x-cx*CHUNK_M)*1000,lz=(z-cz*CHUNK_M)*1000;
 const surface=c.surfaces.find(r=>contains(r,lx,lz));return (surface?.yMM??0)/1000;
}
export function moveCapsule(world,{x,z,y},{vx,vz},dt){
 if(!finite(x,z,y,vx,vz,dt)||dt<0||dt>CAPSULE.maxDtS||!validCoord(Math.floor(x/CHUNK_M))||!validCoord(Math.floor(z/CHUNK_M)))return {status:"invalid_input",moved:false};
 const speed=Math.hypot(vx,vz);if(!Number.isFinite(speed))return {status:"invalid_input",moved:false}; const k=speed>CAPSULE.maxSpeedMps?CAPSULE.maxSpeedMps/speed:1,dx0=vx*k*dt,dz0=vz*k*dt;
 // Keep candidate within bounded world coordinates, including capsule margin.
 if(!validCoord(Math.floor((Math.min(x,x+dx0)-CAPSULE.radiusM)/CHUNK_M))||!validCoord(Math.floor((Math.max(x,x+dx0)+CAPSULE.radiusM)/CHUNK_M))||!validCoord(Math.floor((Math.min(z,z+dz0)-CAPSULE.radiusM)/CHUNK_M))||!validCoord(Math.floor((Math.max(z,z+dz0)+CAPSULE.radiusM)/CHUNK_M)))return {status:"world_bound",moved:false};
 const originalY=groundHeight(world,x,z);
 if(Math.abs(y-originalY)>CAPSULE.maxStepM+1e-8)return {status:"invalid_ground",moved:false};
 const obs=obstacles(world,x,z,x+dx0,z+dz0);
 if(obs.some(b=>inBox(b,x,z)))return {status:"blocked_start",moved:false};
 let nx=x,nz=z,dx=dx0,dz=dz0,hits=[];
 for(let iter=0;iter<3&&(Math.abs(dx)+Math.abs(dz)>1e-12);iter++){
  let first=null;
  for(const b of obs){const h=sweep(nx,nz,dx,dz,b);if(h&&(!first||h.t<first.t)){first={...h,id:b.id};}}
  if(!first){nx+=dx;nz+=dz;break;}
  const t=Math.max(0,first.t-.0001/Math.max(Math.hypot(dx,dz),.0001));nx+=dx*t;nz+=dz*t;hits.push({id:first.id,axis:first.axis});
  const remain=1-t;dx=first.axis==="x"?0:dx*remain;dz=first.axis==="z"?0:dz*remain;
 }
 // Conservative horizontal sweep uses box-expanded capsule footprint. No jump or vertical dynamics.
 const ny=groundHeight(world,nx,nz);
 if(Math.abs(ny-originalY)>CAPSULE.maxStepM+1e-8||obs.some(b=>inBox(b,nx,nz)))return {status:"blocked",moved:false,x,z,y:originalY,hits};
 return {status:hits.length?"slid":"ok",moved:Math.hypot(nx-x,nz-z)>1e-9,x:nx,z:nz,y:ny,hits};
}
export function edgeSignature(chunk,direction){
 if(!DIR.includes(direction))throw new TypeError("invalid edge direction");
 const isX=direction==="W"||direction==="E",low=direction==="W"||direction==="N",key=isX?"x":"z",along=isX?"z":"x";
 const border=low?0:D,rows=chunk.surfaces.filter(r=>r[key+(low?"0":"1")]===border).map(r=>({kind:r.kind,lo:r[along+"0"],hi:r[along+"1"],yMM:r.yMM})).sort((a,b)=>a.lo-b.lo);let out=[];
 for(const r of rows){let p=out.at(-1);if(p&&p.kind===r.kind&&p.yMM===r.yMM&&p.hi===r.lo)p.hi=r.hi;else out.push({...r});}return out;
}


// Structured observation teacher for independent frame prediction; no pixels or render instructions.
export function observeWorld(world,camera){
 const v=visibleChunks(camera);
 return {version:world.version,seed:world.seed,units:"m",camera:{x:camera.x,z:camera.z,dx:camera.dx,dz:camera.dz,fovDeg:camera.fovDeg??90,farM:camera.farM??96},visible:v.map(info=>{const c=world.getChunk(info.cx,info.cz);return {...info,chunkId:c.id,fingerprint:c.fingerprint,portals:c.portals.map(p=>({direction:p.direction,open:p.open,offsetMM:p.offsetMM})),surfaceCount:c.surfaces.length,buildingCount:c.buildings.length};})};
}

