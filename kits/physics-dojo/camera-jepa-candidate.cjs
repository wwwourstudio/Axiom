// Uncle Ted. Experimental Axiom camera adapter; virtual scenes only.
// Same 6->8 latent teacher architecture, separate camera-state semantics.
const ACTIONS=[10,45,90];
const rng=seed=>{let x=seed>>>0;return()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296}};
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const mean=a=>a.reduce((s,x)=>s+x,0)/a.length;
const forward=(w,b,x)=>w.map((r,i)=>dot(r,x)+b[i]);
const latent=(w,b,x)=>forward(w,b,x).map(Math.tanh);
function advance(t,s,a){let z=latent(t.e,t.eb,s),input=[...z,...ACTIONS.map((_,i)=>+(i===a))],pred=forward(t.p,t.pb,input).map(Math.tanh);return{z,input,pred,yhat:forward(t.d,t.db,pred)}}
function update(t,x){
 const {z,input,pred,yhat}=advance(t,x.s,x.action),target=latent(t.t,t.tb,x.y),rec=forward(t.d,t.db,z);
 const gy=yhat.map((v,i)=>.8*(v-x.y[i])/6),gr=rec.map((v,i)=>.8*(v-x.s[i])/6);
 const gp=pred.map((v,i)=>(2*(v-target[i])/8+gy.reduce((n,g,k)=>n+g*t.d[k][i],0))*(1-v*v));
 const gz=z.map((v,i)=>(gp.reduce((n,g,k)=>n+g*t.p[k][i],0)+gr.reduce((n,g,k)=>n+g*t.d[k][i],0))*(1-v*v));
 const lr=.015;
 for(let k=0;k<6;k++){for(let i=0;i<8;i++)t.d[k][i]-=lr*(gy[k]*pred[i]+gr[k]*z[i]);t.db[k]-=lr*(gy[k]+gr[k])}
 for(let k=0;k<8;k++){for(let i=0;i<11;i++)t.p[k][i]-=lr*gp[k]*input[i];t.pb[k]-=lr*gp[k];for(let i=0;i<6;i++)t.e[k][i]-=lr*gz[k]*x.s[i];t.eb[k]-=lr*gz[k];t.t[k]=t.t[k].map((v,i)=>.995*v+.005*t.e[k][i]);t.tb[k]=.995*t.tb[k]+.005*t.eb[k]}
}
function covariance(angles,sigmas,ys=[]){
 let a=1,b=0,c=1,r=0,s=0;
 for(let j=0;j<angles.length;j++){let t=angles[j]*Math.PI/180,u=Math.cos(t),v=-Math.sin(t),iv=1/(sigmas[j]**2);a+=u*u*iv;b+=u*v*iv;c+=v*v*iv;r+=u*(ys[j]??0)*iv;s+=v*(ys[j]??0)*iv}
 const d=a*c-b*b;return {vx:c/d,vz:a/d,trace:(a+c)/d,x:(c*r-b*s)/d,z:(a*s-b*r)/d}
}
const quality=t=>1/(1+t/.02);
function state(c,hints){return [quality(c.trace),quality(c.vx),quality(c.vz),...hints.map(s=>1/(1+s/.05))]}
function scene(r,ood=false){
 const normal=()=>Math.sqrt(-2*Math.log(Math.max(r(),1e-12)))*Math.cos(2*Math.PI*r());
 const theta=Math.floor(r()*36)*10,s0=.02+r()*.04,x=normal(),z=normal();
 const sigmas=ACTIONS.map(()=>.018+r()*.09+(r()<(ood?.38:.20)?r()*.3:0));
 const hints=sigmas.map(q=>Math.max(.01,q*Math.exp((ood?.5:.22)*normal())));
 const current= Math.cos(theta*Math.PI/180)*x-Math.sin(theta*Math.PI/180)*z+s0*normal();
 const obs=ACTIONS.map((a,k)=>Math.cos((theta+a)*Math.PI/180)*x-Math.sin((theta+a)*Math.PI/180)*z+sigmas[k]*normal());
 const start=state(covariance([theta],[s0]),hints);
 return {theta,s0,x,z,sigmas,hints,current,obs,start,targets:ACTIONS.map((a,k)=>state(covariance([theta,theta+a],[s0,sigmas[k]]),hints))};
}
function selectCamera(teacher,s){const predictions=ACTIONS.map((_,a)=>advance(teacher,s,a).yhat[0]);if(predictions.some(x=>!Number.isFinite(x)))throw Error('invalid camera prediction');return ACTIONS[predictions.indexOf(Math.max(...predictions))]}
function applyVirtualCamera(camera,target,radius,yawDegrees,elevation=.15){
 if(!camera||typeof camera.position?.set!=='function'||typeof camera.lookAt!=='function'||!Array.isArray(target)||target.length!==3||!target.every(Number.isFinite)||!Number.isFinite(radius)||radius<=0||!Number.isFinite(yawDegrees)||!Number.isFinite(elevation))throw Error('invalid virtual camera');
 const yaw=yawDegrees*Math.PI/180;
 camera.position.set(target[0]+radius*Math.sin(yaw)*Math.cos(elevation),target[1]+radius*Math.sin(elevation),target[2]+radius*Math.cos(yaw)*Math.cos(elevation));
 camera.lookAt(...target);
}
function experiment(checkpoint){
 const teacher=JSON.parse(JSON.stringify(checkpoint.teacher)),frozen=JSON.parse(JSON.stringify(teacher)),r=rng(2041),train=Array.from({length:1500},()=>scene(r)),vr=rng(34521),valid=Array.from({length:500},()=>scene(vr)),tr=rng(88127),test=Array.from({length:1000},()=>scene(tr)),or=rng(63271),ood=Array.from({length:1000},()=>scene(or,true));
 const mse=(t,rows)=>mean(rows.flatMap(x=>ACTIONS.map((_,a)=>mean(advance(t,x.start,a).yhat.map((z,i)=>(z-x.targets[a][i])**2)))));
 const persist=rows=>mean(rows.flatMap(x=>ACTIONS.map((_,a)=>mean(x.start.map((z,i)=>(z-x.targets[a][i])**2)))));
 const before=mse(teacher,valid);
 for(let ep=0;ep<12;ep++)for(const x of train)for(let a=0;a<3;a++)update(teacher,{s:x.start,action:a,y:x.targets[a]});
 function evaluate(rows){
  const policies={random:[],fixed90:[],geometry:[],jepa:[],oracle:[]},counts={random:[0,0,0],fixed90:[0,0,0],geometry:[0,0,0],jepa:[0,0,0],oracle:[0,0,0]},rr=rng(815);
  for(const x of rows){const geo=ACTIONS.map((a,i)=>covariance([x.theta,x.theta+a],[x.s0,x.hints[i]]).trace),trueTr=ACTIONS.map((a,i)=>covariance([x.theta,x.theta+a],[x.s0,x.sigmas[i]]).trace);
   const sel={random:Math.floor(rr()*3),fixed90:2,geometry:geo.indexOf(Math.min(...geo)),jepa:ACTIONS.indexOf(selectCamera(teacher,x.start)),oracle:trueTr.indexOf(Math.min(...trueTr))};
   for(const [name,a] of Object.entries(sel)){const c=covariance([x.theta,x.theta+ACTIONS[a]],[x.s0,x.hints[a]],[x.current,x.obs[a]]);policies[name].push({square:((c.x-x.x)**2+(c.z-x.z)**2)/2,risk:trueTr[a]});counts[name][a]++}
  }
  return Object.fromEntries(Object.entries(policies).map(([k,v])=>[k,{rmse:Math.sqrt(mean(v.map(x=>x.square))),expectedRisk:mean(v.map(x=>x.risk)),counts:counts[k]}]));
 }
 return {trainScenes:train.length,updates:train.length*3*12,validationScenes:valid.length,testScenes:test.length,oodScenes:ood.length,validationMSE:{before,after:mse(teacher,valid),persistence:persist(valid)},testMSE:{frozen:mse(frozen,test),trained:mse(teacher,test),persistence:persist(test)},test:evaluate(test),ood:evaluate(ood),cameraAdapter:{version:'experimental-camera-6x8-v1',actionDegrees:ACTIONS,state:'posterior quality x/z/trace and candidate view-noise hints; different from curriculum progress',teacher}};
}
module.exports={experiment,selectCamera,applyVirtualCamera};
