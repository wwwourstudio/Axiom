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

// Neo moves the virtual camera. Axiom's experimental JEPA scores learning feedback,
// but does not choose the student's action. Fit a small residual policy over the geometric baseline.
function neoCameraExperiment(){
 const r=rng(2041),train=Array.from({length:1500},()=>scene(r)),tr=rng(88127),test=Array.from({length:1000},()=>scene(tr)),or=rng(63271),ood=Array.from({length:1000},()=>scene(or,true));
 function features(x,a){const predicted=covariance([x.theta,x.theta+ACTIONS[a]],[x.s0,x.hints[a]]).trace;return {base:quality(predicted),v:[1,quality(predicted),x.start[0],x.start[1],x.start[2],x.start[3+a],x.start[3],x.start[4],x.start[5]]}}
 const w=ACTIONS.map(()=>Array(9).fill(0));for(let e=0;e<40;e++)for(const x of train)for(let a=0;a<3;a++){const f=features(x,a),err=f.base+dot(w[a],f.v)-x.targets[a][0];for(let j=0;j<9;j++)w[a][j]-=.01*(err*f.v[j]+.005*w[a][j])}
 function run(rows){const policies={random:[],fixed90:[],geometry:[],neo:[],oracle:[]},counts=Object.fromEntries(Object.keys(policies).map(k=>[k,[0,0,0]])),rr=rng(815);
 for(const x of rows){const f=ACTIONS.map((_,i)=>features(x,i)),q=f.map(x=>x.base),v=f.map((x,i)=>x.base+dot(w[i],x.v)),truth=x.targets.map(x=>x[0]);const sel={random:Math.floor(rr()*3),fixed90:2,geometry:q.indexOf(Math.max(...q)),neo:v.indexOf(Math.max(...v)),oracle:truth.indexOf(Math.max(...truth))};
 for(const [name,a] of Object.entries(sel)){const c=covariance([x.theta,x.theta+ACTIONS[a]],[x.s0,x.hints[a]],[x.current,x.obs[a]]);policies[name].push(((c.x-x.x)**2+(c.z-x.z)**2)/2);counts[name][a]++}
 }
 return Object.fromEntries(Object.keys(policies).map(k=>[k,{rmse:Math.sqrt(mean(policies[k])),counts:counts[k]}]));}
 return {trainScenes:1500,updates:1500*3*40,test:run(test),ood:run(ood),cameraPolicy:{version:'neo-experimental-residual-camera-policy-v1',weights:w,actions:ACTIONS}};
}
module.exports={neoCameraExperiment,applyVirtualCamera};
