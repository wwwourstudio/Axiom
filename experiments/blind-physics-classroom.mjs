// Axiom Academy blind observation pilot. Separate experimental physics coursework.
// Author: Uncle Ted. Procedural synthetic 1D motion, not real-world evidence or JEPA training.
const W=192, N=8, H=12;
function rng(seed){let x=seed>>>0;return ()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296;};}
export function classroom(seed,count,split){
 const random=rng(seed),data=[];
 for(let i=0;i<count;i++){
  const x=(random()-.5)*.8,v=(random()-.5)*.070;
  const magnitude=split==='train'?.001+random()*.003:split==='dev'?.004+random()*.001:.005+random()*.002;
  const a=(random()<.5?-1:1)*magnitude;
  const world=t=>x+v*t+.5*a*t*t;
  const pixel=t=>Math.max(0,Math.min(W-1,Math.round((world(t)+1)*(W-1)/2)));
  // Frames are the only learner inputs. The hidden acceleration and seed are not in an episode payload.
  const frames=Array.from({length:N},(_,t)=>{const p=new Uint8Array(W);p[pixel(t)]=255;return p;});
  data.push({frames,target:world(N+2)});
 }
 return data;
}
function observations(frames){return frames.map(z=>(2*z.indexOf(255)/(W-1))-1);}
function features(frames){
 const xs=observations(frames),last=xs[N-1];
 return {xs,last,f:xs.map(x=>5*(x-last))};
}
export function report(frames){
 const {xs}=features(frames),d=xs.slice(1).map((v,i)=>v-xs[i]);
 return {observed:xs,firstStep:d[0],lastStep:d[d.length-1],description:`Observed marker at ${xs[0].toFixed(3)} initially and ${xs[N-1].toFixed(3)} after seven intervals; final displacement per interval ${d.at(-1).toFixed(3)}. The acceleration hypothesis requires testing.`};
}
function linear(frames){const {xs}=features(frames);return xs[N-1]+3*(xs[N-1]-xs[0])/(N-1);}
function quad(frames){
 // Least-squares quadratic model from observed pixels only; independent from hidden generator.
 const y=observations(frames),m=Array.from({length:3},(_,i)=>Array.from({length:4},(_,j)=>j===3?y.reduce((s,v,t)=>s+v*t**i,0):y.reduce((s,_,t)=>s+t**(i+j),0)));
 for(let i=0;i<3;i++){const v=m[i][i];for(let j=i;j<4;j++)m[i][j]/=v;for(let k=0;k<3;k++)if(k!==i){const f=m[k][i];for(let j=i;j<4;j++)m[k][j]-=f*m[i][j];}}
 return m[0][3]+(N+2)*m[1][3]+(N+2)**2*m[2][3];
}
function init(seed){const r=rng(seed);return {w:Array.from({length:H},()=>Array.from({length:N},()=>.2*(r()-.5))),b:Array(H).fill(0),v:Array.from({length:H},()=>.2*(r()-.5)),c:0};}
function forward(model,f){const h=model.w.map((w,i)=>Math.tanh(model.b[i]+w.reduce((s,a,j)=>s+a*f[j],0)));return {h,y:model.c+h.reduce((s,a,i)=>s+a*model.v[i],0)};}
function predict(model,frames){const {f,last}=features(frames);return last+forward(model,f).y/5;}
function train(seed,data){
 const model=init(seed);
 for(let epoch=0;epoch<16;epoch++)for(const {frames,target} of data){
  const {f,last}=features(frames),{h,y}=forward(model,f),delta=y-5*(target-last),lr=.006;
  for(let i=0;i<H;i++){const dh=delta*model.v[i]*(1-h[i]*h[i]);for(let j=0;j<N;j++)model.w[i][j]-=lr*dh*f[j];model.b[i]-=lr*dh;model.v[i]-=lr*delta*h[i];}model.c-=lr*delta;
 }
 return model;
}
function metric(data,pred){const e=data.map(d=>Math.abs(pred(d.frames)-d.target));return {n:e.length,mae:e.reduce((a,b)=>a+b,0)/e.length,rmse:Math.sqrt(e.reduce((a,b)=>a+b*b,0)/e.length),withinPixel:e.filter(x=>x<=2/(W-1)).length/e.length};}
export function experiment(){
 const trainData=classroom(391,384,'train'),dev=classroom(891,128,'dev'),test=classroom(1591,256,'test');
 const trained=Array.from({length:24},(_,i)=>{const seed=1701+17*i,model=train(seed,trainData);return {seed,model,dev:metric(dev,f=>predict(model,f))};});
 trained.sort((a,b)=>a.dev.mae-b.dev.mae);
 const selected=trained[0],testResult=metric(test,f=>predict(selected.model,f));
 const out={train:trainData.length,dev:dev.length,test:test.length,baseline:{constantVelocity:metric(test,linear),quadratic:metric(test,quad)},candidate:{seed:selected.seed,dev:selected.dev,test:testResult,weights:selected.model},devCandidates:trained.map(x=>({seed:x.seed,dev:x.dev})),exampleObservation:report(test[0].frames)};
 return out;
}

import {pathToFileURL} from 'node:url';
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href)console.log(JSON.stringify(experiment(),null,2));
