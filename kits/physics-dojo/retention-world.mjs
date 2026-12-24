// Uncle Ted. Ten observer slots, one frame atlas and one shared pixel dataset.
// Cloth uses a reduced CPU Verlet spring grid inspired by Three.js r187 compute cloth.
// Reference source and MIT license in upstream-three-r187. Other lessons use the existing analytical dojo.
import * as THREE from 'three';
import {createDojoScene} from './three-physics-source.mjs';
export const hueLessons=Object.freeze(['pendulum','spring','collision','particles','wind','fluid','counterweight']);
export const kinds=['cloth','ballDrop','pendulum','spring','collision','particles','wind','balloon','fluid','counterweight'];
function cloth(seed,w,h){
 const scene=new THREE.Scene();scene.background=new THREE.Color(0x111827);scene.add(new THREE.HemisphereLight(0xffffff,0x334155,2));const light=new THREE.DirectionalLight(0xffffff,2);light.position.set(3,4,3);scene.add(light);
 const n=13,geometry=new THREE.PlaneGeometry(1.4,1.4,n-1,n-1),pos=geometry.attributes.position,pts=[],prev=[],springs=[];
 for(let j=0;j<n;j++)for(let i=0;i<n;i++){let p=new THREE.Vector3((i/(n-1)-.5)*1.4,.8-j/(n-1)*1.4,.015*Math.sin(i+j+seed));pts.push(p);prev.push(p.clone());}
 const add=(a,b)=>springs.push([a,b,pts[a].distanceTo(pts[b])]);for(let j=0;j<n;j++)for(let i=0;i<n;i++){const k=j*n+i;if(i)add(k,k-1);if(j)add(k,k-n);if(i&&j)add(k,k-n-1);if(i<n-1&&j)add(k,k-n+1)}
 const mesh=new THREE.Mesh(geometry,new THREE.MeshStandardMaterial({color:0xf97316,side:THREE.DoubleSide}));scene.add(mesh);
 const camera=new THREE.PerspectiveCamera(43,w/h,.05,20);let current=-1;const dt=1/90;const wind=.8+(seed%17)*.09;
 const fixed=i=>i<n;function advance(){for(let k=0;k<pts.length;k++)if(!fixed(k)){const p=pts[k],v=p.clone().sub(prev[k]).multiplyScalar(.992);prev[k].copy(p);p.add(v).addScaledVector(new THREE.Vector3(0,-3,wind*(.6+Math.sin(current*.15))),dt*dt);}
 for(let iter=0;iter<5;iter++)for(const [a,b,rest] of springs){const v=pts[b].clone().sub(pts[a]),len=v.length();if(len<1e-8)continue;v.multiplyScalar((len-rest)/len);if(!fixed(a)&&!fixed(b)){pts[a].addScaledVector(v,.5);pts[b].addScaledVector(v,-.5)}else if(!fixed(a))pts[a].add(v);else if(!fixed(b))pts[b].sub(v)}
 }
 function step(i){if(i<current)throw Error('cloth step must be monotone');while(current<i){current++;advance();advance();advance();}pts.forEach((p,i)=>pos.setXYZ(i,p.x,p.y,p.z));pos.needsUpdate=true;geometry.computeVertexNormals();return {frame:i,time:(i+1)*3*dt};}
 function setCamera(az,e=.2,d=3.2){camera.position.set(d*Math.sin(az)*Math.cos(e),d*Math.sin(e),d*Math.cos(az)*Math.cos(e));camera.lookAt(0,.1,0);return {azimuth:az,elevation:e,distance:d}}
 setCamera(.2);return{scene,camera,frameCount:48,step,setCamera,close(){geometry.dispose();mesh.material.dispose()}};
}
export function filmTen(renderer,seed,{frames=36,w=80,h=64,azimuth=.15}={}){
 if(!Number.isInteger(seed)||!Number.isInteger(frames)||frames<3||frames>48||w!==80||h!==64)throw Error('invalid replay');
 const worlds=kinds.map((kind,i)=>{let worldSeed=(Math.imul(seed+17,2654435761)+i*1103515245)>>>0;let scene=kind==='cloth'?cloth(worldSeed,w,h):createDojoScene(THREE,{kind,seed:worldSeed,width:w,height:h});return{...scene,id:seed+':'+i,kind,worldSeed}});
 const master=new THREE.Scene();master.background=new THREE.Color(0x111827);const hemi=new THREE.HemisphereLight(0xffffff,0x334155,2);hemi.layers.enableAll();master.add(hemi);const lamp=new THREE.DirectionalLight(0xffffff,2);lamp.position.set(3,5,4);lamp.layers.enableAll();master.add(lamp);for(let i=0;i<worlds.length;i++){const world=worlds[i],layer=i+1,group=new THREE.Group();group.name=world.kind;for(const child of [...world.scene.children]){if(child.isLight)continue;group.add(child)}group.traverse(x=>x.layers.set(layer));master.add(group);world.camera.layers.set(layer);world.group=group;}const cols=5,rows=2,W=w*cols,H=h*rows,gl=renderer.getContext(),pixels=new Uint8Array(W*H*4);renderer.setSize(W,H,false);renderer.autoClear=false;let sequences=worlds.map(x=>({worldId:x.id,kind:x.kind,observationVersion:hueLessons.includes(x.kind)?'hue-v2':'legacy-v1',frames:[]}));let start=performance.now();
 try{for(let frame=0;frame<frames;frame++){renderer.setScissorTest(false);renderer.clear();renderer.setScissorTest(true);for(let i=0;i<worlds.length;i++){const world=worlds[i],p=world.step(frame),pose=world.setCamera(azimuth+i*.13+.045*Math.sin(frame*.11),.18+(i%3)*.09,3.8);const x=(i%cols)*w,y=(rows-1-Math.floor(i/cols))*h;renderer.setViewport(x,y,w,h);renderer.setScissor(x,y,w,h);renderer.clear();renderer.render(master,world.camera);sequences[i].frames.push({frame,time:p.time,pose});}gl.readPixels(0,0,W,H,gl.RGBA,gl.UNSIGNED_BYTE,pixels);
 for(let i=0;i<worlds.length;i++){let x=(i%cols)*w,y=(rows-1-Math.floor(i/cols))*h,weight=0,cx=0,cy=0;let hsh=2166136261,colors=new Set(),sw=0,sx=0,sy=0,sxx=0,syy=0,sxy=0,lx=w,rx=0,ly=h,ry=0;for(let v=0;v<h;v++)for(let u=0;u<w;u++){let o=((y+v)*W+x+u)*4,R=pixels[o],G=pixels[o+1],B=pixels[o+2];hsh=Math.imul(hsh^R,16777619);hsh=Math.imul(hsh^G,16777619);hsh=Math.imul(hsh^B,16777619);colors.add((R<<16)|(G<<8)|B);if(R>G&&G>=B&&R-B>12&&(G-B)/(R-B)<.60){let q=((R-B)/255)**2;sw+=q;const ux=(u+.5)/w,vy=(v+.5)/h;sx+=(u+.5)*q;sy+=(v+.5)*q;sxx+=q*ux*ux;syy+=q*vy*vy;sxy+=q*ux*vy;lx=Math.min(lx,u);rx=Math.max(rx,u);ly=Math.min(ly,v);ry=Math.max(ry,v)}if(R>G*1.2&&R>B*1.35&&R>70){weight++;cx+=u;cy+=v}}
 Object.assign(sequences[i].frames[frame],{hash:hsh>>>0,visible:colors.size>8,shapeObs:worlds[i].kind==='cloth'&&sw>.1?(()=>{const x=sx/sw/w,y=sy/sw/h;return[x,y,(rx-lx+1)/w,(ry-ly+1)/h,sw/(w*h),Math.max(0,sxx/sw-x*x),Math.max(0,syy/sw-y*y),sxy/sw-x*y]})():null,observed:hueLessons.includes(worlds[i].kind)?(sw>.1?[sx/sw/w,sy/sw/h,sw/(w*h)]:null):(weight>1?[cx/weight/w,cy/weight/h,weight/(w*h)]:null)});}
 }}finally{renderer.setScissorTest(false);for(const world of worlds){world.close();if(world.kind!=='cloth')world.group.traverse(o=>{o.geometry?.dispose?.();if(Array.isArray(o.material))o.material.forEach(m=>m.dispose?.());else o.material?.dispose?.()})}}
 return {seed,masterScene:true,visibilityMasks:worlds.map(x=>x.camera.layers.mask),atlas:[W,H],frameBatches:frames,sequences,readbackMs:performance.now()-start};
}
export function evaluateSequences(train,holdout){
 const ids=new Set(train.flatMap(x=>x.sequences.map(s=>s.worldId)));if(holdout.some(x=>x.sequences.some(s=>ids.has(s.worldId))))throw Error('world leakage');
 function examples(replays){return replays.flatMap(r=>r.sequences.flatMap(s=>s.frames.slice(2).flatMap((f,i)=>{const a=s.frames[i].observed,b=s.frames[i+1].observed,c=f.observed;return a&&b&&c?[{kind:s.kind,input:[1,b[0]-a[0],b[1]-a[1],b[0],b[1],b[2]],target:[c[0]-b[0],c[1]-b[1]],base:[b[0]-a[0],b[1]-a[1]]}]:[]})))}
 const tr=examples(train),te=examples(holdout);if(!tr.length||!te.length)throw Error('missing observed transitions');
 // Shared residual candidate: zero initialization, predicts correction to constant velocity.
 const weights=new Float64Array(12);for(let ep=0;ep<35;ep++)for(const x of tr)for(let k=0;k<2;k++){let v=x.base[k];for(let j=0;j<6;j++)v+=weights[k*6+j]*x.input[j];let err=v-x.target[k];for(let j=0;j<6;j++)weights[k*6+j]-=.012*err*x.input[j]}
 function rms(xs,mode){let sum=0;for(const x of xs)for(let k=0;k<2;k++){let v=mode==='persist'?0:x.base[k];if(mode==='candidate')for(let j=0;j<6;j++)v+=weights[k*6+j]*x.input[j];sum+=(v-x.target[k])**2}return Math.sqrt(sum/(2*xs.length))}
 return {trainingTransitions:tr.length,heldTransitions:te.length,updates:tr.length*35,weights:Array.from(weights),baselinePersistence:rms(te,'persist'),baselineVelocity:rms(te,'velocity'),candidate:rms(te,'candidate'),perKind:kinds.map(kind=>{const xs=te.filter(x=>x.kind===kind);return{kind,n:xs.length,velocity:xs.length?rms(xs,'velocity'):null,candidate:xs.length?rms(xs,'candidate'):null}})};
}
