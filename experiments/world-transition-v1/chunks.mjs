// ORIGINAL synthetic discrete world. No real geographic, personal or film/game data.
export const VERSION='axiom.synthetic-chunk.v1';
const DIR=Object.freeze([[0,-1],[1,0],[0,1],[-1,0]].map(Object.freeze)); // N,E,S,W
function uint(seed){return Number.isSafeInteger(seed)&&seed>=0&&seed<=0xffffffff}
function coord(n){return Number.isSafeInteger(n)&&Math.abs(n)<=1000000}
export function validPosition(seed,x,z){return uint(seed)&&coord(x)&&coord(z)}
function mix(v){v=Math.imul(v^(v>>>16),0x7feb352d);v=Math.imul(v^(v>>>15),0x846ca68b);return (v^(v>>>16))>>>0;}
function edgeBit(seed,x,z,axis){return +(mix(seed^Math.imul(x,0x9e3779b1)^Math.imul(z,0x85ebca6b)^Math.imul(axis+1,0xc2b2ae35))%5<3);}
export function edgeBits(seed,x,z){
 if(!validPosition(seed,x,z))throw Error('Invalid synthetic world position');
 // One canonical boundary integer for both neighboring tiles.
 return [edgeBit(seed,x,z-1,0),edgeBit(seed,x,z,1),edgeBit(seed,x,z,0),edgeBit(seed,x-1,z,1)];
}
export function chunk(seed,x,z){
 const edges=edgeBits(seed,x,z),cells=Array(64).fill(1); // 1 occupied synthetic cell
 const open=(cx,cz)=>{cells[cz*8+cx]=0};
 open(3,3);
 if(edges[0])for(let zz=0;zz<=3;zz++)open(3,zz);
 if(edges[1])for(let xx=3;xx<8;xx++)open(xx,3);
 if(edges[2])for(let zz=3;zz<8;zz++)open(3,zz);
 if(edges[3])for(let xx=0;xx<=3;xx++)open(xx,3);
 return Object.freeze({version:VERSION,seed,x,z,edges:Object.freeze(edges),cells:Object.freeze(cells)});
}
export function passable(tile,cx,cz){
 return !!tile&&Number.isInteger(cx)&&Number.isInteger(cz)&&cx>=0&&cx<8&&cz>=0&&cz<8&&tile.cells[cz*8+cx]===0;
}
const headingOk=h=>Number.isInteger(h)&&h>=0&&h<4;
const actionOk=a=>Number.isInteger(a)&&a>=0&&a<3; // left, forward, right
export function transition(seed,x,z,heading,action){
 if(!validPosition(seed,x,z)||!headingOk(heading)||!actionOk(action))return null;
 const absolute=(heading+action+3)%4;
 const edges=edgeBits(seed,x,z);
 if(!edges[absolute])return Object.freeze({kind:'blocked',version:VERSION,seed,x,z,heading,action});
 const [dx,dz]=DIR[absolute],nx=x+dx,nz=z+dz;
 if(!validPosition(seed,nx,nz))return null;
 return Object.freeze({kind:'neighbor',version:VERSION,seed,x:nx,z:nz,heading:absolute,action});
}
export function lesson(seed,x,z,heading,action){
 if(!validPosition(seed,x,z)||!headingOk(heading)||!actionOk(action))return null;
 const edges=edgeBits(seed,x,z);
 const before=[edges[(heading+3)%4],edges[heading],edges[(heading+1)%4],edges[(heading+2)%4]];
 const a=[0,0,0];a[action]=1;
 const after=[0,0,0,0];after[before[action]?action:3]=1;
 return {source:'synthetic-test',before,action:a,after};
}
// Independent exact guard: a proposal is an advisory label, never authority.
// No cache or recipe output from an invalid/ambiguous/unauthorized candidate.
export function guardProposal(request,proposal){
 if(!request||request.version!==VERSION||request.featureAuthorized!==true||request.visibleNeighborOnly!==true||
   !validPosition(request.seed,request.x,request.z)||!headingOk(request.heading)||!actionOk(request.action)||
   !Number.isInteger(proposal)||proposal<0||proposal>3)return null;
 const expected=transition(request.seed,request.x,request.z,request.heading,request.action);
 if(!expected)return null;
 if((expected.kind==='blocked'?3:request.action)!==proposal)return null;
 return expected;
}
export function makeCache(maxTiles=16){
 if(!Number.isInteger(maxTiles)||maxTiles<1||maxTiles>64)throw Error('invalid cache cap');
 const map=new Map();let hits=0,misses=0,evictions=0,bytes=0;
 return Object.freeze({
  get(seed,x,z,admitted){
   if(admitted!==true||!validPosition(seed,x,z))return null;
   const key=[VERSION,seed,x,z].join(':');
   if(map.has(key)){const item=map.get(key);map.delete(key);map.set(key,item);hits++;return item.tile}
   misses++;const tile=chunk(seed,x,z),size=JSON.stringify(tile).length;map.set(key,{tile,size});bytes+=size;
   if(map.size>maxTiles){const k=map.keys().next().value;bytes-=map.get(k).size;map.delete(k);evictions++;}
   return tile;
  },
  stats(){return Object.freeze({hits,misses,evictions,tiles:map.size,approxSerializedBytes:bytes});}
 });
}
