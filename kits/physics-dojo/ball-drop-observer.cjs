// Uncle Ted. Synthetic observation-first ball drop and bounce benchmark.
// Frames are pixel masks rendered from a calibrated virtual orthographic camera;
// the estimator receives only tracked centroids and timestamps, not simulated y or g/e.
function experiment(N=128,seed=20261224){
 let s=seed>>>0;const rand=()=>{s=(Math.imul(s,1664525)+1013904223)>>>0;return s/4294967296};
 const W=112,H=192,fps=120,dt=1/fps,px=65,ground=H-15,radius=.075;let count=0,feats=[],errG=[],errE=[],linear=[],quadratic=[],missed=0;
 function frame(x,y,z,yaw,occlude=false){
   const image=new Uint8Array(W*H),tx=W/2+px*(Math.cos(yaw)*x-Math.sin(yaw)*z),ty=ground-px*y;
   const r=px*radius;
   for(let j=Math.max(0,Math.floor(ty-r-1));j<=Math.min(H-1,Math.ceil(ty+r+1));j++)for(let i=Math.max(0,Math.floor(tx-r-1));i<=Math.min(W-1,Math.ceil(tx+r+1));i++){
    if((i+.5-tx)**2+(j+.5-ty)**2<=r*r && !(occlude&&i<tx))image[j*W+i]=255;
   }
   return image;
 }
 function observe(image){
   let sy=0,sx=0,n=0;for(let i=0;i<image.length;i++)if(image[i]>127){n++;sx+=(i%W)+.5;sy+=Math.floor(i/W)+.5}
   if(!n)return null;
   return {x:sx/n,y:(ground-sy/n)/px,pixels:n};
 }
 function fit(rows,degree){
  const k=degree+1,M=Array.from({length:k},()=>Array(k+1).fill(0));
  for(const p of rows){const b=Array.from({length:k},(_,j)=>p.t**j);for(let i=0;i<k;i++){for(let j=0;j<k;j++)M[i][j]+=b[i]*b[j];M[i][k]+=b[i]*p.y}}
  for(let i=0;i<k;i++){let q=i;for(let j=i+1;j<k;j++)if(Math.abs(M[j][i])>Math.abs(M[q][i]))q=j;[M[q],M[i]]=[M[i],M[q]];let z=M[i][i];if(Math.abs(z)<1e-12)return null;M[i]=M[i].map(x=>x/z);for(let j=0;j<k;j++)if(j!==i){let a=M[j][i];M[j]=M[j].map((x,l)=>x-a*M[i][l])}}
  return M.map(r=>r[k])
 }
 const rmse=(a,b)=>Math.sqrt(a.reduce((s,x,i)=>s+(x-b[i])**2,0)/a.length);
 function infer(rows){
   let impact=rows.findIndex((r,i)=>i>3&&r.y<=radius+1.5/px&&rows[i+1]?.y>r.y-1/px);
   if(impact<8)return null;
   const fall=rows.slice(0,impact-2);
   const cut=Math.floor(fall.length*.65),learn=fall.slice(0,cut),held=fall.slice(cut);
   const L=fit(learn,1),Q=fit(learn,2);if(!L||!Q)return null;
   const g=-2*Q[2],pred=(c,t)=>c.reduce((s,x,i)=>s+x*t**i,0);
   // Infer peak of first bounce from observed frames (not the simulator collision flag).
   let second=rows.findIndex((r,i)=>i>impact+4&&r.y<=radius+1.5/px);
   if(second===-1)second=rows.length;
   const bounce=rows.slice(impact+1,second);
   if(bounce.length<6)return null;
   const top=Math.max(...bounce.map(r=>r.y));
   const third=rows.findIndex((r,i)=>i>second+4&&r.y<=radius+1.5/px);
   const secondBounce=rows.slice(second+1,third<0?rows.length:third);
   if(secondBounce.length<4)return null;
   const nextTop=Math.max(...secondBounce.map(r=>r.y));
   const release=Q[0],e=Math.sqrt(Math.max(0,(top-radius)/(release-radius)));
   return {g,e,linearRMSE:rmse(held.map(r=>r.y),held.map(r=>pred(L,r.t))),quadRMSE:rmse(held.map(r=>r.y),held.map(r=>pred(Q,r.t))),fallFrames:fall.length,bounceFrames:bounce.length,impactTime:rows[impact].t,h0:release-radius,h1:top-radius,h2:nextTop-radius};
 }
 for(let j=0;j<N;j++){
  const g=9.65+.3*rand(),e=.35+.55*rand(),drop=.65+1.25*rand(),x=.55*(rand()-.5),z=.55*(rand()-.5),yaw0=2*Math.PI*rand();
  // Exact flight segments with instantaneous energy-loss reflection. No camera labels include g/e.
  const tImpact=Math.sqrt(2*drop/g),speed=g*tImpact,bounceT=2*e*speed/g,bounce2T=2*e*e*speed/g;
  let rows=[];
  for(let i=0;i<=Math.ceil((tImpact+bounceT+bounce2T+.025)*fps);i++){
   let t=i*dt,h;if(t<tImpact)h=drop-.5*g*t*t;else if(t<tImpact+bounceT){let a=t-tImpact;h=Math.max(0,e*speed*a-.5*g*a*a)}else{let a=t-tImpact-bounceT;h=Math.max(0,e*e*speed*a-.5*g*a*a)}
   const im=frame(x,radius+h,z,yaw0+.35*t),o=observe(im);count++;
   if(o)rows.push({t,y:o.y});
  }
  const a=infer(rows);if(!a){missed++;continue}
  errG.push(Math.abs(a.g-g));errE.push(Math.abs(a.e-e));linear.push(a.linearRMSE);quadratic.push(a.quadRMSE);
  feats.push({id:j,actualG:g,estimatedG:a.g,actualE:e,estimatedE:a.e,linearRMSE:a.linearRMSE,quadRMSE:a.quadRMSE,fallFrames:a.fallFrames,bounceFrames:a.bounceFrames,h0:a.h0,h1:a.h1,h2:a.h2});
 }
 const avg=a=>a.reduce((s,x)=>s+x,0)/Math.max(1,a.length),med=a=>[...a].sort((a,b)=>a-b)[Math.floor(a.length/2)];
 return {source:'Synthetic physically modeled drop-and-bounce footage; orthographic virtual camera rotates with time; no direct state to estimator',N,renderedFrames:count,success:N-missed,missed,gMAE:avg(errG),eMAE:avg(errE),gMedianAE:med(errG),eMedianAE:med(errE),linearHeldoutRMSEm:avg(linear),quadraticHeldoutRMSEm:avg(quadratic),rows:feats};
}

function learnBounce(result){const rows=result.rows.filter(r=>r.h0>0&&r.h1>0&&r.h2>0),train=rows.filter(r=>r.id%4!==0),test=rows.filter(r=>r.id%4===0);const avg=a=>a.reduce((s,x)=>s+x,0)/a.length;const x=train.map(r=>Math.log(r.h1/r.h0)),y=train.map(r=>Math.log(r.h2/r.h0)),mx=avg(x),my=avg(y);const slope=x.reduce((s,v,i)=>s+(v-mx)*(y[i]-my),0)/x.reduce((s,v)=>s+(v-mx)**2,0),intercept=my-slope*mx;const factor=avg(train.map(r=>r.h2/r.h1));const predict=r=>r.h0*Math.exp(intercept)*(r.h1/r.h0)**slope;function score(f){return Math.sqrt(avg(test.map(r=>(f(r)-r.h2)**2)))}return {train:train.length,heldout:test.length,learnedExponent:slope,learnedScale:Math.exp(intercept),heldoutNaiveRMSEm:score(r=>factor*r.h1),heldoutLearnedRMSEm:score(predict),heldoutPhysicsRMSEm:score(r=>r.h1*r.h1/r.h0)}}
module.exports={experiment,learnBounce};

