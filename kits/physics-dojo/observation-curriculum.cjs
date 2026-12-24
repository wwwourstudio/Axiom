// Uncle Ted. Nine synthetic three-dimensional physics observation classrooms.
// Camera rasterizes colored balls/markers from two virtual azimuths; the estimators see only pixels.
function runDojo(n=24,seed=20261224){
 let z=seed>>>0;const rand=()=>{z=(Math.imul(z,1664525)+1013904223)>>>0;return z/4294967296};
 const normal=()=>Math.sqrt(-2*Math.log(Math.max(rand(),1e-12)))*Math.cos(2*Math.PI*rand());
 const W=128,H=128,scale=27,cx=W/2,cy=H/2,F=48;
 let frames=0,missing=0;
 const avg=x=>x.reduce((a,b)=>a+b,0)/Math.max(1,x.length);
 function camera(points,theta){
  const image=new Uint8Array(W*H);
  for(let k=0;k<points.length;k++){const p=points[k],x=cx+scale*(Math.cos(theta)*p[0]-Math.sin(theta)*p[2]),y=cy-scale*p[1],r=2.5;
   for(let yy=Math.max(0,Math.floor(y-r));yy<=Math.min(H-1,Math.ceil(y+r));yy++)for(let xx=Math.max(0,Math.floor(x-r));xx<=Math.min(W-1,Math.ceil(x+r));xx++)if((xx+.5-x)**2+(yy+.5-y)**2<=r*r)image[yy*W+xx]=k+1;
  }
  let count=Array(points.length).fill(0),ux=count.slice(),uy=count.slice();
  for(let i=0;i<image.length;i++){const id=image[i]-1;if(id>=0){count[id]++;ux[id]+=(i%W)+.5;uy[id]+=Math.floor(i/W)+.5}}
  frames++;return count.map((n,k)=>n>=4?[(ux[k]/n-cx)/scale,(cy-uy[k]/n)/scale]:null)
 }
 function film(scene){
  const yaw=rand()*2*Math.PI;
  return scene.points.map((P,i)=>{const a=yaw+.018*i,b=a+Math.PI/2,L=camera(P,a),R=camera(P,b);return L.map((l,k)=>{const r=R[k];if(!l||!r){missing++;return null};return [Math.cos(a)*l[0]+Math.cos(b)*r[0],(l[1]+r[1])/2,-Math.sin(a)*l[0]-Math.sin(b)*r[0]]})})
 }
 function fit(ts,ys,degree){const k=degree+1,M=Array.from({length:k},()=>Array(k+1).fill(0));for(let i=0;i<ts.length;i++){const f=Array.from({length:k},(_,j)=>ts[i]**j);for(let j=0;j<k;j++){for(let h=0;h<k;h++)M[j][h]+=f[j]*f[h];M[j][k]+=f[j]*ys[i]}}
  for(let j=0;j<k;j++){let p=j;for(let q=j+1;q<k;q++)if(Math.abs(M[q][j])>Math.abs(M[p][j]))p=q;[M[j],M[p]]=[M[p],M[j]];const d=M[j][j];if(Math.abs(d)<1e-10)return null;M[j]=M[j].map(x=>x/d);for(let q=0;q<k;q++)if(q!==j){const a=M[q][j];M[q]=M[q].map((x,i)=>x-a*M[j][i])}}return M.map(r=>r[k])}
 const pred=(c,t)=>c.reduce((a,x,i)=>a+x*t**i,0);
 const rms=(a,b)=>Math.sqrt(avg(a.map((x,i)=>(x-b[i])**2)));
 function frequency(y,dt){let p=0,q=0,lag=5;for(let i=lag;i<31-lag;i++){if(y[i]===null||y[i-lag]===null||y[i+lag]===null)continue;const v=y[i];p+=v*(y[i-lag]+y[i+lag]);q+=2*v*v}return q>0?Math.acos(Math.max(-1,Math.min(1,p/q)))/(lag*dt):NaN}
 function harmonic(y,dt,w){const p=[],q=[];for(let i=0;i<32;i++)if(y[i]!==null){p.push([Math.cos(w*i*dt),Math.sin(w*i*dt)]);q.push(y[i])}let a=0,b=0,c=0,u=0,v=0;for(let i=0;i<p.length;i++){let [x,z]=p[i];a+=x*x;b+=x*z;c+=z*z;u+=x*q[i];v+=z*q[i]}const d=a*c-b*b;return (t)=>(c*u-b*v)/d*Math.cos(w*t)+(a*v-b*u)/d*Math.sin(w*t)}
 function make(kind){
  let dt=.055,param,points=[],w=.85+rand()*.85,phase=rand()*Math.PI*2,A=.25+.35*rand();
  if(kind==='pendulum'||kind==='spring'){param=w;for(let i=0;i<F;i++){const k=A*Math.cos(w*i*dt+phase);points.push(kind==='pendulum'?[[Math.sin(k)*.9,.7-Math.cos(k)*.9,0]]:[[k,0,0]])}}
  else if(kind==='circular'){param=w;for(let i=0;i<F;i++){let a=w*i*dt+phase;points.push([[A*Math.cos(a),.1,A*Math.sin(a)]])}}
  else if(kind==='rolling'||kind==='counterweight'){param=.16+rand()*.32;for(let i=0;i<F;i++){const t=i*dt,d=.5*param*t*t+.03*t;points.push(kind==='rolling'?[[-.7+d,.65-.35*d,0]]:[[-.58,.55-d,0],[.58,-.55+d,0]])}}
  else if(kind==='collision'){param=.2+.7*rand();let v=.42+.13*rand(),u=-.22-.12*rand(),a=(v+u-param*(v-u))/2,b=(v+u+param*(v-u))/2;for(let i=0;i<F;i++){let t=i*dt-1.25;points.push([[-.12+(t<0?v:a)*t,-.3,0],[.12+(t<0?u:b)*t,-.3,0]])}}
  else if(kind==='fluid'){param=.3+.35*rand();for(let i=0;i<F;i++){let t=i*dt;points.push([-.8,-.4,0,.4,.8].map((y,k)=>[-.8+param*(1-y*y)*t,y,.04*k]))}}
  else if(kind==='wind'){param=.18+.25*rand();for(let i=0;i<F;i++){let t=i*dt;points.push([-.7,-.35,0,.35,.7].map((y,k)=>[-.65+param*((1+.35*y)*t-.5*.35*.05*t*t),y-.05*t,.06*k]))}}
  else if(kind==='particles'){param=.0015+.003*rand();let P=Array.from({length:9},(_,k)=>[(k%3-1)*.7,0,(Math.floor(k/3)-1)*.7]);for(let i=0;i<F;i++){points.push(P.map(p=>p.slice()));P=P.map(p=>[p[0]+Math.sqrt(2*param*dt)*normal(),0,p[2]+Math.sqrt(2*param*dt)*normal()])}}
  else if(kind==='balloon'){dt=.12;param=.24+.25*rand();let k=1.25+rand();for(let i=0;i<F;i++){let t=i*dt;points.push([[.08*t,-1.3+param*(t-(1-Math.exp(-k*t))/k),.02*t]])}}
  return {param,dt,points}
 }
 function estimate(kind,S,V){
  const dt=S.dt,t=Array.from({length:F},(_,i)=>i*dt);
  const series=(k,axis)=>V.map(p=>p[k]?.[axis]??null);
  const early=Array.from({length:32},(_,i)=>i),late=Array.from({length:16},(_,i)=>i+32);
  function line(y,indices,d=1){const j=indices.filter(i=>y[i]!==null);return j.length>d+1?fit(j.map(i=>t[i]),j.map(i=>y[i]),d):null}
  if(kind==='spring'||kind==='pendulum'||kind==='circular'){
   const y=kind==='pendulum'?V.map(p=>p[0]?Math.atan2(p[0][0],.7-p[0][1]):null):series(0,0);
   const w=frequency(y,dt);if(!Number.isFinite(w)||w<.001)return null;
   const model=harmonic(y,dt,w),test=late.filter(i=>y[i]!==null);return {estimate:w,heldout:rms(test.map(i=>y[i]),test.map(i=>model(t[i])))}
  }
  if(kind==='rolling'||kind==='counterweight'){let y=series(0,kind==='rolling'?0:1),c=line(y,early,2);if(!c)return null;let test=late.filter(i=>y[i]!==null);return {estimate:Math.abs(2*c[2]),heldout:rms(test.map(i=>y[i]),test.map(i=>pred(c,t[i])))}}
  if(kind==='collision'){let X=series(0,0),Y=series(1,0);let a=line(X,t.map((_,i)=>i).slice(0,16)),b=line(Y,t.map((_,i)=>i).slice(0,16)),c=line(X,t.map((_,i)=>i).slice(32)),d=line(Y,t.map((_,i)=>i).slice(32));if([a,b,c,d].some(x=>!x))return null;return {estimate:Math.abs((d[1]-c[1])/(a[1]-b[1])),heldout:null}}
  if(kind==='fluid'){let speeds=[],weights=[],lateErrors=[];for(let k=0;k<5;k++){let x=series(k,0),y=series(k,1),fitx=line(x,early);if(!fitx)continue;let yy=avg(y.filter(v=>v!==null)),q=1-yy*yy;weights.push(q);speeds.push(fitx[1]);let jj=late.filter(i=>x[i]!==null);lateErrors.push(rms(jj.map(i=>x[i]),jj.map(i=>pred(fitx,t[i]))))}
   if(!weights.length)return null;return {estimate:speeds.reduce((s,v,i)=>s+v*weights[i],0)/weights.reduce((s,x)=>s+x*x,0),heldout:avg(lateErrors)}}
  if(kind==='wind'){let vals=[],errors=[];for(let k=0;k<5;k++){const x=series(k,0),y=series(k,1),fy=line(y,early);if(!fy)continue;const q=t.map(s=>(1+.35*fy[0])*s+.5*.35*fy[1]*s*s),j=early.filter(i=>x[i]!==null),fx=fit(j.map(i=>q[i]),j.map(i=>x[i]),1);if(!fx)continue;vals.push(fx[1]);const l=late.filter(i=>x[i]!==null);if(l.length)errors.push(rms(l.map(i=>x[i]),l.map(i=>pred(fx,q[i]))))}return vals.length?{estimate:avg(vals),heldout:avg(errors)}:null}
  if(kind==='particles'){let squares=[];for(let k=0;k<9;k++)for(let i=0;i<28;i+=4){const a=V[i][k],b=V[i+4][k];if(a&&b)squares.push((b[0]-a[0])**2+(b[2]-a[2])**2)}if(!squares.length)return null;return {estimate:avg(squares)/(4*4*dt),heldout:null}}
  if(kind==='balloon'){const y=series(0,1),j=early.filter(i=>y[i]!==null);let best;
   for(let k=.6;k<=3.2;k+=.05){let f=j.map(i=>t[i]-(1-Math.exp(-k*t[i]))/k),yy=j.map(i=>y[i]),c=fit(f,yy,1);if(!c)continue;let error=rms(yy,f.map(x=>pred(c,x)));if(!best||error<best.error)best={k,c,error}}
   if(!best)return null;let l=late.filter(i=>y[i]!==null);return {estimate:best.c[1],heldout:rms(l.map(i=>y[i]),l.map(i=>pred(best.c,t[i]-(1-Math.exp(-best.k*t[i]))/best.k)))}}
 }
 const kinds=['pendulum','spring','circular','rolling','counterweight','collision','fluid','particles','balloon','wind'],out={};
 for(const k of kinds){const rows=[];for(let i=0;i<n;i++){let S=make(k),V=film(S),a=estimate(k,S,V);if(a&&Number.isFinite(a.estimate)&& (a.heldout===null||Number.isFinite(a.heldout)))rows.push({truth:S.param,estimate:a.estimate,heldout:a.heldout})}
 out[k]={n,accepted:rows.length,meanAbsoluteParameterError:avg(rows.map(r=>Math.abs(r.estimate-r.truth))),meanRelativeParameterError:avg(rows.map(r=>Math.abs(r.estimate-r.truth)/r.truth)),heldoutTrajectoryRMSE:rows.some(r=>r.heldout!==null)?avg(rows.filter(r=>r.heldout!==null).map(r=>r.heldout)):null,rows}}
 return {source:'synthetic model primitives, camera raster masks, paired azimuth views; no actual footage or neural vision',trials:kinds.length*n,renderedCameraFrames:frames,missingObjectViewPairs:missing,results:out};
}
module.exports={runDojo};
