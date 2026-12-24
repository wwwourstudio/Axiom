// Uncle Ted. 100-cloth-world, shared-renderer camera-only experiment. Reduced Verlet spring grid derived from the official Three.js demo.
import * as THREE from 'three';
function cloth(seed,w,h,style){
 const scene=new THREE.Scene();scene.background=new THREE.Color(0x111827);scene.add(new THREE.HemisphereLight(0xffffff,0x334155,2));const light=new THREE.DirectionalLight(0xffffff,2);light.position.set(3,4,3);scene.add(light);
 const n=13,geometry=new THREE.PlaneGeometry(1.4,1.4,n-1,n-1),pos=geometry.attributes.position,pts=[],prev=[],springs=[];
 for(let j=0;j<n;j++)for(let i=0;i<n;i++){let p=new THREE.Vector3((i/(n-1)-.5)*1.4,.8-j/(n-1)*1.4,.015*Math.sin(i+j+seed));pts.push(p);prev.push(p.clone());}
 const add=(a,b)=>springs.push([a,b,pts[a].distanceTo(pts[b])]);for(let j=0;j<n;j++)for(let i=0;i<n;i++){const k=j*n+i;if(i)add(k,k-1);if(j)add(k,k-n);if(i&&j)add(k,k-n-1);if(i<n-1&&j)add(k,k-n+1)}
 const mesh=new THREE.Mesh(geometry,new THREE.MeshStandardMaterial({color:0xf97316,side:THREE.DoubleSide}));scene.add(mesh);
 const camera=new THREE.PerspectiveCamera(43,w/h,.05,20);let current=-1;const dt=1/90;const wind=style===0?.4+(seed%11)*.02:style===1?1.0+(seed%13)*.04:2.1+(seed%17)*.06;
 const fixed=i=>i<n;function advance(){for(let k=0;k<pts.length;k++)if(!fixed(k)){const p=pts[k],v=p.clone().sub(prev[k]).multiplyScalar(.992);prev[k].copy(p);p.add(v).addScaledVector(new THREE.Vector3(0,-3,wind*(.6+Math.sin(current*(style===2?.26:.15)))),dt*dt);}
 for(let iter=0;iter<5;iter++)for(const [a,b,rest] of springs){const v=pts[b].clone().sub(pts[a]),len=v.length();if(len<1e-8)continue;v.multiplyScalar((len-rest)/len);if(!fixed(a)&&!fixed(b)){pts[a].addScaledVector(v,.5);pts[b].addScaledVector(v,-.5)}else if(!fixed(a))pts[a].add(v);else if(!fixed(b))pts[b].sub(v)}
 }
 function step(i){if(i<current)throw Error('cloth step must be monotone');while(current<i){current++;advance();advance();advance();}pts.forEach((p,i)=>pos.setXYZ(i,p.x,p.y,p.z));pos.needsUpdate=true;geometry.computeVertexNormals();return {frame:i,time:(i+1)*3*dt};}
 function setCamera(az,e=.2,d=3.2){camera.position.set(d*Math.sin(az)*Math.cos(e),d*Math.sin(e),d*Math.cos(az)*Math.cos(e));camera.lookAt(0,.1,0);return {azimuth:az,elevation:e,distance:d}}
 setCamera(.2);return{scene,camera,frameCount:48,step,setCamera,close(){geometry.dispose();mesh.material.dispose()}};
}

export function filmClothBatch(renderer,rootSeed,frames=36){
 const w=80,h=64,W=w*5,H=h*2,master=new THREE.Scene();master.background=new THREE.Color(0x111827);const hemi=new THREE.HemisphereLight(0xffffff,0x334155,2);hemi.layers.enableAll();master.add(hemi);const lamp=new THREE.DirectionalLight(0xffffff,2);lamp.position.set(3,5,4);lamp.layers.enableAll();master.add(lamp);
 const worlds=Array.from({length:10},(_,i)=>{const id=rootSeed*10+i,style=id%3,world=cloth(id,w,h,style),g=new THREE.Group();for(const c of [...world.scene.children])if(!c.isLight)g.add(c);g.traverse(o=>o.layers.set(i+1));master.add(g);world.camera.layers.set(i+1);return {world,worldId:String(id),style,frames:[]}});renderer.setSize(W,H,false);renderer.autoClear=false;const gl=renderer.getContext(),px=new Uint8Array(W*H*4);const start=performance.now();
 try{for(let f=0;f<frames;f++){renderer.setScissorTest(false);renderer.clear();renderer.setScissorTest(true);worlds.forEach(({world,worldId,style},i)=>{const t=world.step(f);const az=(Number(worldId)%19)*.10+.05*Math.sin(f*.11),el=.18+(Number(worldId)%3)*.08,pose=world.setCamera(az,el,3.6);worlds[i].frames.push({t:t.time,pose});const x=(i%5)*w,y=(1-Math.floor(i/5))*h;renderer.setViewport(x,y,w,h);renderer.setScissor(x,y,w,h);renderer.clear();renderer.render(master,world.camera);});gl.readPixels(0,0,W,H,gl.RGBA,gl.UNSIGNED_BYTE,px);
 for(let i=0;i<10;i++){let x0=(i%5)*w,y0=(1-Math.floor(i/5))*h,s=0,sx=0,sy=0,sxx=0,syy=0,sxy=0,lx=w,rx=0,ly=h,ry=0,hash=2166136261;for(let y=0;y<h;y++)for(let x=0;x<w;x++){const j=((y0+y)*W+x0+x)*4,R=px[j],G=px[j+1],B=px[j+2];hash=Math.imul(hash^R,16777619);hash=Math.imul(hash^G,16777619);hash=Math.imul(hash^B,16777619);if(R>G&&G>=B&&R-B>12&&(G-B)/(R-B)<.60){const a=((R-B)/255)**2,u=(x+.5)/w,v=(y+.5)/h;s+=a;sx+=a*u;sy+=a*v;sxx+=a*u*u;syy+=a*v*v;sxy+=a*u*v;lx=Math.min(lx,x);rx=Math.max(rx,x);ly=Math.min(ly,y);ry=Math.max(ry,y);}}let obs=null;if(s>.1){const u=sx/s,v=sy/s;obs=[u,v,(rx-lx+1)/w,(ry-ly+1)/h,s/(w*h),Math.max(0,sxx/s-u*u),Math.max(0,syy/s-v*v),sxy/s-u*v]}Object.assign(worlds[i].frames[f],{hash:hash>>>0,obs});}
 }}finally{renderer.setScissorTest(false);worlds.forEach(x=>x.world.close())}
 return {rootSeed,frames,readbackMs:performance.now()-start,worlds:worlds.map(({worldId,style,frames})=>({worldId,style,frames}))};
}
export function rows(batches){
 return batches.flatMap(b=>b.worlds.flatMap(w=>w.frames.slice(2).flatMap((c,i)=>{const a=w.frames[i].obs,p=w.frames[i+1].obs;if(!a||!p||!c.obs)return[];let v=p.map((x,k)=>x-a[k]),y=c.obs.map((x,k)=>x-p[k]);const cam=w.frames[i+1].pose.azimuth-w.frames[i].pose.azimuth;return [{worldId:w.worldId,style:w.style,prev:p,v,y,cam}]})));
}
function feat(r,shape){return shape?[1,...r.prev,...r.v,r.cam]:[1,r.prev[0],r.prev[1],r.v[0],r.v[1],r.cam]}
function fit(data,shape,lambda){const d=feat(data[0],shape).length,outputs=8,A=Array.from({length:d},()=>new Float64Array(d+outputs));for(let i=0;i<d;i++)A[i][i]=lambda;for(const r of data){const x=feat(r,shape);for(let i=0;i<d;i++){for(let j=0;j<d;j++)A[i][j]+=x[i]*x[j];for(let k=0;k<outputs;k++)A[i][d+k]+=x[i]*r.y[k]}}
 for(let i=0;i<d;i++){let j=i;for(let a=i+1;a<d;a++)if(Math.abs(A[a][i])>Math.abs(A[j][i]))j=a;[A[i],A[j]]=[A[j],A[i]];const p=A[i][i];if(Math.abs(p)<1e-12)throw Error('singular');for(let a=i;a<d+outputs;a++)A[i][a]/=p;for(let k=0;k<d;k++)if(k!==i){const m=A[k][i];for(let a=i;a<d+outputs;a++)A[k][a]-=m*A[i][a]}}
 return{shape,lambda,weights:Array.from({length:outputs},(_,k)=>A.map(row=>row[d+k]))};}
function predict(r,m){let x=feat(r,m.shape);return m.weights.map(w=>w.reduce((s,a,i)=>s+a*x[i],0))}
function error(data,p){let pos=0,shape=0;for(const r of data){const a=p(r);for(let j=0;j<8;j++){let e=(a[j]-r.y[j])**2;if(j<2)pos+=e;else shape+=e}}return{position:Math.sqrt(pos/(2*data.length)),shape:Math.sqrt(shape/(6*data.length))}}
export function audit(batches,oldClothWeights){
 const tr=rows(batches.slice(0,6)),val=rows(batches.slice(6,8)),test=rows(batches.slice(8));let t=new Set(tr.map(x=>x.worldId)),v=new Set(val.map(x=>x.worldId));if(val.some(x=>t.has(x.worldId))||test.some(x=>t.has(x.worldId)||v.has(x.worldId)))throw Error('world leakage');
 const choices=[];for(const shape of [false,true])for(const l of [.00001,.0001,.001,.01,.1]){const m=fit(tr,shape,l),loss=error(val,r=>predict(r,m));choices.push({shape,l,loss})}const bestFor=shape=>choices.filter(x=>x.shape===shape).sort((a,b)=>(a.loss.position+a.loss.shape)-(b.loss.position+b.loss.shape))[0];
 const best=bestFor(true),center=bestFor(false),m=fit(tr,true,best.l),c=fit(tr,false,center.l);const old=r=>[r.v[0]*oldClothWeights[0],r.v[1]*oldClothWeights[1],0,0,0,0,0,0];let scores={hold:error(test,()=>Array(8).fill(0)),velocity:error(test,r=>r.v),oldCenter:error(test,old),newCenter:error(test,r=>predict(r,c)),shapeAware:error(test,r=>predict(r,m))};
 // Teacher chooses one style by candidate improvement on disjoint validation worlds, then test only once.
 const byStyle=[0,1,2].map(style=>{const subset=tr.filter(x=>x.style===style);let b=fit(subset,true,best.l);let e=error(val,r=>predict(r,b));return{style,trainingRows:subset.length,validation:e}}).sort((a,b)=>(a.validation.position+a.validation.shape)-(b.validation.position+b.validation.shape));
 return{train:tr.length,validation:val.length,held:test.length,worlds:batches.flatMap(x=>x.worlds).length,observationCount:batches.flatMap(x=>x.worlds).flatMap(x=>x.frames).filter(f=>f.obs).length,modelParameters:m.weights.length*m.weights[0].length,scores,selected:{shape:best,center},teacherStyleRanking:byStyle,weights:m.weights,styleNames:['gentle','medium','gusting']};
}
