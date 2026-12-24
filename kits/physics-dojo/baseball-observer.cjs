// Uncle Ted. Simplified civilian sports simulation only; not a measured batting model.
function experiment(N=4000){
 let seed=20261224;const rand=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296};
 const normal=()=>Math.sqrt(-2*Math.log(Math.max(rand(),1e-12)))*Math.cos(2*Math.PI*rand());
 const types=['fastball','curve','slider'],dt=.002,plate=18;
 function pitch(type){
  const v=type===0?39+5*rand():type===1?31+5*rand():34+5*rand();
  let pos=[0,1.85+.25*(rand()-.5),.18*(rand()-.5)],vel=[v,1.9+(rand()-.5)*1.6,.7*(rand()-.5)];
  const spin=[0,type===2?180+80*rand():30*(rand()-.5),type===0?180+80*rand():type===1?-190-80*rand():-70-100*rand()];
  const drag=.0065+.0015*rand(),mag=.0007+.00025*rand();
  let last=0,samples=[],times=[.04,.08,.12,.16,.20,.24],k=0;
  for(let i=1;i<=500;i++){
   const t=i*dt,speed=Math.hypot(...vel),[vx,vy,vz]=vel,[wx,wy,wz]=spin;
   const acc=[-drag*speed*vx+mag*(wy*vz-wz*vy),-9.81-drag*speed*vy+mag*(wz*vx-wx*vz),-drag*speed*vz+mag*(wx*vy-wy*vx)];
   const prev=pos.slice();vel=vel.map((v,j)=>v+acc[j]*dt);pos=pos.map((p,j)=>p+vel[j]*dt);
   if(k<times.length&&t+1e-10>=times[k]){samples.push(pos.slice());k++}
   if(pos[0]>=plate){const f=(plate-prev[0])/(pos[0]-prev[0]);return {samples,times,truth:[t-dt+f*dt,prev[1]+f*(pos[1]-prev[1]),prev[2]+f*(pos[2]-prev[2])],type,spin}}
  }throw Error('missed plate')
 }
 const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
 function reconstruct(obs,angles,noise0=.015){
   const [a,b]=angles.map(x=>x*Math.PI/180),u=Math.cos(a),v=-Math.sin(a),s=Math.cos(b),t=-Math.sin(b);
   // Ridge inversion with a weak physical workspace prior; no true trajectory used.
   const ridge=1e-5,A=u*u+s*s+ridge,B=u*v+s*t,C=v*v+t*t+ridge,det=A*C-B*B;
   const U=u*obs[0][0]+s*obs[1][0],V=v*obs[0][0]+t*obs[1][0];
   return [(C*U-B*V)/det,(obs[0][1]+obs[1][1])/2,(A*V-B*U)/det];
 }
 function observe(P,seedAngle,delta,noises){return P.samples.map((p,i)=>{
   let angles=[seedAngle,seedAngle+delta];const o=angles.map((a,j)=>{let t=a*Math.PI/180;return [Math.cos(t)*p[0]-Math.sin(t)*p[2]+noises[i][(j===0?0:1)],p[1]+noises[i][(j===0?2:3)]]});return reconstruct(o,angles);
 })}
 function coefficients(ts,ys,degree){
  const k=degree+1,M=Array.from({length:k},()=>Array(k+1).fill(0));
  for(let i=0;i<ts.length;i++){const f=Array.from({length:k},(_,j)=>ts[i]**j);for(let a=0;a<k;a++){for(let b=0;b<k;b++)M[a][b]+=f[a]*f[b];M[a][k]+=f[a]*ys[i]}}
  for(let i=0;i<k;i++){let p=i;for(let j=i+1;j<k;j++)if(Math.abs(M[j][i])>Math.abs(M[p][i]))p=j;[M[i],M[p]]=[M[p],M[i]];const v=M[i][i];if(Math.abs(v)<1e-15)return null;M[i]=M[i].map(x=>x/v);for(let j=0;j<k;j++)if(j!==i){const a=M[j][i];M[j]=M[j].map((x,b)=>x-a*M[i][b])}}
  return M.map(a=>a[k]);
 }
 function predict(samples,times,degree){
  const C=[0,1,2].map(j=>coefficients(times,samples.map(x=>x[j]),degree));if(C.some(x=>!x))return null;
  const value=(c,t)=>c.reduce((s,v,i)=>s+v*t**i,0);
  let low=.24,high=.85;if(value(C[0],low)>plate||value(C[0],high)<plate)return null;
  for(let k=0;k<30;k++){let m=(low+high)/2;if(value(C[0],m)<plate)low=m;else high=m}
  const t=(low+high)/2;return [t,value(C[1],t),value(C[2],t)];
 }

// Pitcher and hitter are independent simulated actors; observer only chooses camera.
function physicalForecast(samples,times,spin){
 const C=[0,1,2].map(j=>coefficients(times,samples.map(x=>x[j]),2));if(C.some(x=>!x))return null;let t=times.at(-1);
 let pos=C.map(c=>c[0]+c[1]*t+c[2]*t*t),vel=C.map(c=>c[1]+2*c[2]*t);
 const drag=.00725,mag=.000825;
 for(let i=0;i<400;i++){
  const speed=Math.hypot(...vel),[vx,vy,vz]=vel,[wx,wy,wz]=spin;
  const a=[-drag*speed*vx+mag*(wy*vz-wz*vy),-9.81-drag*speed*vy+mag*(wz*vx-wx*vz),-drag*speed*vz+mag*(wx*vy-wy*vx)];
  const prev=pos.slice();vel=vel.map((v,j)=>v+a[j]*dt);pos=pos.map((p,j)=>p+vel[j]*dt);t+=dt;
  if(pos[0]>=plate){let f=(plate-prev[0])/(pos[0]-prev[0]);if(f<0||f>1)return null;return [t-dt+f*dt,prev[1]+f*(pos[1]-prev[1]),prev[2]+f*(pos[2]-prev[2])]}
 }
 return null
}
const actualContact=(ball,bat)=>Math.abs(ball[0]-bat[0])<.025&&Math.hypot(ball[1]-bat[1],ball[2]-bat[2])<.09;
const counters={};for(const method of ['randomQuadratic','observerQuadratic','observerPhysicsNoSpin','observerPhysicsWithSpin','alwaysMiss'])counters[method]={n:0,correct:0,truePos:0,falsePos:0,falseNeg:0,invalid:0,timeSquared:0,spatialSquared:0};
let contacts=0;
for(let i=0;i<N;i++){
 const P=pitch(i%3),angle=Math.floor(rand()*36)*10,delta=10+Math.floor(rand()*35)*10;
 const noise=P.samples.map(()=>Array.from({length:4},()=>.015*normal()));
 // A scripted hitter with imperfect aim/timing, not a model of a human or a Neo action.
 const hitter=[P.truth[0]+.035*normal(),P.truth[1]+.13*normal(),P.truth[2]+.13*normal()];
 const seenBat=[hitter[0]+.008*normal(),hitter[1]+.025*normal(),hitter[2]+.025*normal()];
 const seenSpin=P.spin.map(x=>x+12*normal());
 const truth=actualContact(P.truth,hitter);contacts+=Number(truth);
 const active=observe(P,angle,90,noise),random=observe(P,angle,delta,noise);
 const predictions={randomQuadratic:predict(random,P.times,2),observerQuadratic:predict(active,P.times,2),observerPhysicsNoSpin:physicalForecast(active,P.times,[0,0,0]),observerPhysicsWithSpin:physicalForecast(active,P.times,seenSpin),alwaysMiss:null};
 for(const [k,pred] of Object.entries(predictions)){const a=counters[k];a.n++;const decision=pred?actualContact(pred,seenBat):false;a.correct+=Number(decision===truth);a.truePos+=Number(decision&&truth);a.falsePos+=Number(decision&&!truth);a.falseNeg+=Number(!decision&&truth);if(!pred){if(k!=='alwaysMiss')a.invalid++;continue}a.timeSquared+=(pred[0]-P.truth[0])**2;a.spatialSquared+=(pred[1]-P.truth[1])**2+(pred[2]-P.truth[2])**2;}
}
return {N,contacts,contactRate:contacts/N,model:'synthetic pitchers and scripted hitters; observer never swings; simple geometric contact label, spin observation from simulated sensor',results:Object.fromEntries(Object.entries(counters).map(([k,a])=>[k,{accuracy:a.correct/a.n,contactRecall:a.truePos/Math.max(1,a.truePos+a.falseNeg),contactPrecision:a.truePos/Math.max(1,a.truePos+a.falsePos),invalid:a.invalid,timingRMSEms:k==='alwaysMiss'?null:1000*Math.sqrt(a.timeSquared/Math.max(1,a.n-a.invalid)),spatialRMSEm:k==='alwaysMiss'?null:Math.sqrt(a.spatialSquared/Math.max(1,a.n-a.invalid))}]))};
}
module.exports={experiment};
