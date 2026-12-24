// Uncle Ted. Reusable Three.js dojo scene adapter. Simulated educational scenes, no physical controls.
export const sceneKinds=['pendulum','spring','circular','rolling','counterweight','collision','fluid','particles','balloon','wind','ballDrop'];
const finite=x=>typeof x==='number'&&Number.isFinite(x);
const clamp=(x,a,b)=>Math.max(a,Math.min(b,x));
function seeded(seed){let s=seed>>>0;return()=>{s=(Math.imul(s,1664525)+1013904223)>>>0;return s/4294967296}}
const physicsBounds={pendulum:{frequency:[.85,1.7]},spring:{frequency:[.85,1.7]},circular:{frequency:[.85,1.7]},rolling:{acceleration:[.16,.48]},counterweight:{acceleration:[.16,.48]},collision:{restitution:[.3,.9]},fluid:{maxFlow:[.3,.65]},particles:{diffusion:[.0015,.0045]},balloon:{terminalVelocity:[.24,.49],dragRate:[1.25,2.25]},wind:{windSpeed:[.18,.43]},ballDrop:{dropHeight:[.6,1.8],gravity:[9.5,10.1],restitution:[.3,.9]}};
for(const v of Object.values(physicsBounds)){for(const range of Object.values(v))Object.freeze(range);Object.freeze(v)}
export const PHYSICS_BOUNDS=Object.freeze(physicsBounds);
export function checkedPhysics(kind,proposal={}){if(!sceneKinds.includes(kind)||proposal===null||typeof proposal!=='object'||Array.isArray(proposal))throw Error('invalid scene recipe');const bounds=PHYSICS_BOUNDS[kind],out={};for(const [key,v] of Object.entries(proposal)){const b=bounds[key];if(!Object.hasOwn(bounds,key)||!Array.isArray(b)||!finite(v)||v<b[0]||v>b[1])throw Error('unsupported physics parameter: '+key);out[key]=v}return out;}
export function createTrajectory(kind,seed=1,physics={}){
 if(!sceneKinds.includes(kind)||!Number.isSafeInteger(seed))throw Error('invalid scene');
 const settings=checkedPhysics(kind,physics),r=seeded(seed),dt=kind==='balloon'?.12:.055,F=kind==='ballDrop'?140:48;
 let w=.85+.85*r(),a=.25+.35*r(),phase=r()*Math.PI*2,param=.16+.32*r(),points=[];
 w=settings.frequency??w;param=settings.acceleration??param;
 const normal=()=>Math.sqrt(-2*Math.log(Math.max(r(),1e-12)))*Math.cos(2*Math.PI*r());
 let particles=Array.from({length:9},(_,k)=>[(k%3-1)*.7,0,(Math.floor(k/3)-1)*.7]);
 const defaultDiff=.0015+.003*r(),defaultFlow=.3+.35*r(),defaultWind=.18+.25*r(),defaultLimit=.24+.25*r(),defaultRate=1.25+r(),defaultE=.3+.6*r(),defaultHeight=.6+1.2*r();
 const diff=settings.diffusion??defaultDiff,maxFlow=settings.maxFlow??defaultFlow,wind=settings.windSpeed??defaultWind,limit=settings.terminalVelocity??defaultLimit,rate=settings.dragRate??defaultRate,e=settings.restitution??defaultE,height=settings.dropHeight??defaultHeight,g=settings.gravity??9.81,tImpact=Math.sqrt(2*height/g),bounce=2*e*g*tImpact/g;
 for(let i=0;i<F;i++){const t=i*dt,k=a*Math.cos(w*t+phase),d=.5*param*t*t+.03*t;
  if(kind==='pendulum')points.push([[.9*Math.sin(k),.7-.9*Math.cos(k),0]]);
  else if(kind==='spring')points.push([[k,0,0]]);
  else if(kind==='circular')points.push([[a*Math.cos(w*t+phase),.1,a*Math.sin(w*t+phase)]]);
  else if(kind==='rolling')points.push([[-.7+d,.65-.35*d,0]]);
  else if(kind==='counterweight')points.push([[-.58,.55-d,0],[.58,-.55+d,0]]);
  else if(kind==='collision'){let u=.5,v=-.28,rel=t-1.25,u2=(u+v-e*(u-v))/2,v2=(u+v+e*(u-v))/2;points.push([[-.12+(rel<0?u:u2)*rel,-.3,0],[.12+(rel<0?v:v2)*rel,-.3,0]])}
  else if(kind==='fluid')points.push([-.8,-.4,0,.4,.8].map((y,j)=>[-.8+maxFlow*(1-y*y)*t,y,.04*j]));
  else if(kind==='wind')points.push([-.7,-.35,0,.35,.7].map((y,j)=>[-.65+wind*((1+.35*y)*t-.5*.35*.05*t*t),y-.05*t,.06*j]));
  else if(kind==='particles'){points.push(particles.map(p=>p.slice()));particles=particles.map(p=>[p[0]+Math.sqrt(2*diff*dt)*normal(),0,p[2]+Math.sqrt(2*diff*dt)*normal()]);}
  else if(kind==='balloon')points.push([[.08*t,-1.3+limit*(t-(1-Math.exp(-rate*t))/rate),.02*t]]);
  else if(kind==='ballDrop'){let h=t<tImpact?height-.5*g*t*t:t<tImpact+bounce?e*g*tImpact*(t-tImpact)-.5*g*(t-tImpact)**2:0;points.push([[0,-1.1+.075+Math.max(0,h),0]])}
 }
 return {kind,seed,dt,points,physics:settings};
}
export function createDojoScene(THREE,{kind='ballDrop',seed=1,width=160,height=120,physics={}}={}){
 if(!Number.isSafeInteger(width)||!Number.isSafeInteger(height)||width<32||height<32||width>2048||height>2048)throw Error('invalid render size');
 const trajectory=createTrajectory(kind,seed,physics),scene=new THREE.Scene();
 scene.background=new THREE.Color(0x111827);
 const camera=new THREE.PerspectiveCamera(45,width/height,.05,30);const target=new THREE.Vector3(0,0,0);
 const colors=[0xf97316,0x22d3ee,0xe879f9,0xfacc15,0xa3e635,0x60a5fa,0xfb7185,0x2dd4bf,0xc084fc];
 const floor=new THREE.Mesh(new THREE.PlaneGeometry(8,8),new THREE.MeshStandardMaterial({color:0x263244,roughness:1})); floor.rotation.x=-Math.PI/2;floor.position.y=-1.15;scene.add(floor);
 const grid=new THREE.GridHelper(8,16,0x64748b,0x334155);grid.position.y=-1.145;scene.add(grid);
 scene.add(new THREE.HemisphereLight(0xffffff,0x334155,2));
 const light=new THREE.DirectionalLight(0xffffff,2);light.position.set(3,5,4);scene.add(light);
 const markers=trajectory.points[0].map((_,i)=>{const obj=new THREE.Mesh(new THREE.SphereGeometry(kind==='balloon'?.16:.075,16,10),new THREE.MeshStandardMaterial({color:colors[i%colors.length],roughness:.6}));scene.add(obj);return obj});
 let frame=0,dispose=false;
 function assertOpen(){if(dispose)throw Error('scene disposed')}
 function setCamera(azimuth,elevation=.25,distance=4){
  assertOpen();if(![azimuth,elevation,distance].every(finite))throw Error('invalid camera action');elevation=clamp(elevation,-.25,1.2);distance=clamp(distance,2,8);
  camera.position.set(Math.sin(azimuth)*distance*Math.cos(elevation),Math.sin(elevation)*distance,Math.cos(azimuth)*distance*Math.cos(elevation));camera.lookAt(target);camera.updateMatrixWorld();return{azimuth,elevation,distance};
 }
 function step(index){assertOpen();if(!Number.isSafeInteger(index)||index<0||index>=trajectory.points.length)throw Error('frame out of range');frame=index;trajectory.points[index].forEach((p,i)=>markers[i].position.set(...p));scene.updateMatrixWorld(true);return {frame,time:index*trajectory.dt}}
 function project(){assertOpen();return markers.map((m,id)=>{const p=m.getWorldPosition(new THREE.Vector3()).project(camera);return{id,u:(p.x+1)/2*width,v:(1-p.y)/2*height,inside:p.z>=-1&&p.z<=1&&Math.abs(p.x)<=1&&Math.abs(p.y)<=1}})}
 let renderTarget=null;
 function film(renderer){assertOpen();if(!renderer?.setRenderTarget||!renderer?.readRenderTargetPixels||!renderer?.render)throw Error('WebGL renderer required');renderTarget??=new THREE.WebGLRenderTarget(width,height);const old=renderer.getRenderTarget();const pixels=new Uint8Array(width*height*4);try{renderer.setRenderTarget(renderTarget);renderer.render(scene,camera);renderer.readRenderTargetPixels(renderTarget,0,0,width,height,pixels);return{width,height,frame,time:frame*trajectory.dt,pixels,origin:'bottom-left'}}finally{renderer.setRenderTarget(old)}}
 function close(){if(dispose)return;dispose=true;renderTarget?.dispose();scene.traverse(o=>{o.geometry?.dispose?.();if(Array.isArray(o.material))o.material.forEach(m=>m.dispose?.());else o.material?.dispose?.()})}
 setCamera(0);step(0);return{scene,camera,kind,seed,frameCount:trajectory.points.length,setCamera,step,project,film,close};
}
