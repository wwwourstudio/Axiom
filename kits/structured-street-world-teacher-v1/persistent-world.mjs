import {VERSION,CHUNK_M,DIR,CAPSULE,createWorld,plannerView,admitTurn,visibleChunks,moveCapsule,groundHeight} from "./world-engine.mjs";
// One explicit city. The underlying engine is reusable, but this application wrapper never generates outside this identity/bounds.
export const DOJO_ZONE=Object.freeze({id:"dojo-hub-concept",kind:"semantic_anchor",centerM:Object.freeze({x:16,z:16}),panoramaAnglesDeg:Object.freeze([0,45,90,135,180,225,270,315]),geometryStatus:"not_modeled",scope:"360-degree narrative orientation anchor only; no building/visual/collision change"});
export const IDENTITY=Object.freeze({worldId:"axiom-one-world-v1",seed:"axiom-one-world-v1",version:VERSION,bounds:Object.freeze({minCx:-3,maxCx:3,minCz:-3,maxCz:3})});
const B=IDENTITY.bounds,VEC=[[0,-1],[1,0],[0,1],[-1,0]];
const insideChunk=(cx,cz)=>Number.isSafeInteger(cx)&&Number.isSafeInteger(cz)&&cx>=B.minCx&&cx<=B.maxCx&&cz>=B.minCz&&cz<=B.maxCz;
const boundsM=Object.freeze({minX:B.minCx*CHUNK_M,maxX:(B.maxCx+1)*CHUNK_M,minZ:B.minCz*CHUNK_M,maxZ:(B.maxCz+1)*CHUNK_M});
const sameIdentity=v=>v&&v.worldId===IDENTITY.worldId&&v.seed===IDENTITY.seed&&v.version===IDENTITY.version&&v.bounds&&Object.keys(B).every(k=>B[k]===v.bounds[k]);
const insideCamera=(x,z)=>Number.isFinite(x)&&Number.isFinite(z)&&x>=boundsM.minX&&x<boundsM.maxX&&z>=boundsM.minZ&&z<boundsM.maxZ;
const insideCapsule=(x,z)=>insideCamera(x,z)&&x-CAPSULE.radiusM>boundsM.minX+1e-7&&x+CAPSULE.radiusM<boundsM.maxX-1e-7&&z-CAPSULE.radiusM>boundsM.minZ+1e-7&&z+CAPSULE.radiusM<boundsM.maxZ-1e-7;
const effective=(cx,cz,h)=>{const [dx,dz]=VEC[h];return insideChunk(cx+dx,cz+dz);};
export function createPersistentWorld({identity=IDENTITY,maxCache=49}={}){
 if(!sameIdentity(identity)||!Number.isInteger(maxCache)||maxCache<1||maxCache>49)throw new TypeError("invalid fixed world identity/cache");
 const core=createWorld({seed:IDENTITY.seed,version:IDENTITY.version,maxCache}),visited=new Set();let outsideRejections=0;
 return Object.freeze({worldId:IDENTITY.worldId,seed:IDENTITY.seed,version:IDENTITY.version,bounds:B,
  identity(){return JSON.parse(JSON.stringify(IDENTITY));},
  getChunk(cx,cz){if(!insideChunk(cx,cz)){outsideRejections++;throw new RangeError("finite_world_boundary");}visited.add(cx+":"+cz);return core.getChunk(cx,cz);},
  stats(){return {...core.stats(),uniqueChunks:visited.size,outsideRejections,maxUniqueChunks:49};}});
}
export function persistentPlannerView(world,cx,cz,heading){
 const c=world.getChunk(cx,cz),base=plannerView(c,heading);
 return {...base,worldId:world.worldId,relativeOpen:base.relativeOpen.map((bit,i)=>bit&&+effective(cx,cz,(heading+[-1,0,1,2][i]+4)%4))};
}
export function admitPersistentTurn(world,current,proposal){
 if(!current||!proposal||current.worldId!==IDENTITY.worldId||proposal.worldId!==IDENTITY.worldId||!insideChunk(current.cx,current.cz)||!insideChunk(proposal.cx,proposal.cz)||current.seed!==IDENTITY.seed||proposal.seed!==IDENTITY.seed||current.version!==VERSION||proposal.version!==VERSION||["cx","cz","heading"].some(k=>current[k]!==proposal[k])||!Number.isInteger(current.heading)||current.heading<0||current.heading>3)return {admitted:false,reason:"invalid_or_stale_context"};
 const turns={left:-1,straight:0,right:1};if(!Object.hasOwn(turns,proposal.turn))return {admitted:false,reason:"unknown_turn"};
 const heading=(current.heading+turns[proposal.turn]+4)%4;
 if(!effective(current.cx,current.cz,heading))return {admitted:false,reason:"finite_world_boundary"};
 return admitTurn(world,current,proposal);
}
export function observePersistent(world,camera){
 if(!insideCamera(camera.x,camera.z))throw new RangeError("camera outside finite world");
 const shown=visibleChunks(camera).filter(c=>insideChunk(c.cx,c.cz));
 return {identity:world.identity(),boundsM,semanticZones:[DOJO_ZONE],units:"m",camera:{x:camera.x,z:camera.z,dx:camera.dx,dz:camera.dz,farM:camera.farM??96,fovDeg:camera.fovDeg??90},visible:shown.map(info=>{
  const c=world.getChunk(info.cx,info.cz);
  return {...info,chunkId:c.id,fingerprint:c.fingerprint,portals:c.portals.map((p,h)=>({direction:p.direction,sourceOpen:p.open,open:p.open&&effective(c.cx,c.cz,h),offsetMM:p.offsetMM,boundary:!effective(c.cx,c.cz,h)})),surfaceCount:c.surfaces.length,buildingCount:c.buildings.length};
 })};
}
export function movePersistent(world,state,action,dt){
 const {x,z,y}=state,{vx,vz}=action;
 if(![x,z,y,vx,vz,dt].every(Number.isFinite)||dt<0||dt>CAPSULE.maxDtS)return {status:"invalid_input",moved:false};
 const speed=Math.hypot(vx,vz);if(!Number.isFinite(speed))return {status:"invalid_input",moved:false};
 const k=speed>CAPSULE.maxSpeedMps?CAPSULE.maxSpeedMps/speed:1;
 if(!insideCapsule(x,z)||!insideCapsule(x+vx*k*dt,z+vz*k*dt))return {status:"finite_world_boundary",moved:false,x,z,y};
 return moveCapsule(world,state,action,dt);
}
export function persistentGround(world,x,z){if(!insideCamera(x,z))throw new RangeError("outside finite world");return groundHeight(world,x,z);}

