// Uncle Ted. Experimental Axiom camera adapter; virtual scenes only.
// Same 6->8 latent teacher architecture, separate camera-state semantics.
const ACTIONS=[1,2,4];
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

// Inputs and targets derive from actual offscreen camera pixel readbacks.
// This is an experimental view-motion adapter initialized from the single existing teacher,
// not a claim of semantic equivalence with its previous math-curriculum state.
function trainViewAdapter(checkpoint,dataset){
 const teacher=JSON.parse(JSON.stringify(checkpoint.teacher)),frozen=JSON.parse(JSON.stringify(teacher));
 const clip=v=>Math.max(0,Math.min(1,v)),normVel=v=>clip(.5+5*v);
 function state(frames,i){if(i<1||!frames[i]||!frames[i-1])return null;const p=frames[i],q=frames[i-1];return [...p,...p.map((x,j)=>normVel(x-q[j]))]}
 function examples(episodes){const x=[];for(const e of episodes){for(let i=1;i<e.states.length-4;i++){const s=state(e.states,i);if(!s)continue;for(let a=0;a<3;a++){const y=state(e.states,i+ACTIONS[a]);if(y)x.push({s,action:a,y,episode:e.kind+':'+e.seed,frame:i})}}}return x}
 const train=examples(dataset.episodes.filter(e=>e.split==='train')),test=examples(dataset.episodes.filter(e=>e.split==='test')),ood=examples(dataset.episodes.filter(e=>e.split==='ood'));
 if(!train.length||!test.length||!ood.length)throw Error('missing disjoint split');
 const r=rng(20261224),idx=train.map((_,i)=>i),start=performance.now();for(let epoch=0;epoch<36;epoch++){for(let i=idx.length-1;i>0;i--){const j=Math.floor(r()*(i+1));[idx[i],idx[j]]=[idx[j],idx[i]]}for(const i of idx)update(teacher,train[i])}
 const elapsedMs=performance.now()-start;
 function evaluated(rows,fn){let mse=0,px=0,by={};for(const x of rows){const p=fn(x),m=mean(p.map((z,i)=>(z-x.y[i])**2)),e=(160*(p[0]-x.y[0]))**2+(120*(p[1]-x.y[1]))**2;mse+=m;px+=e;const family=x.episode.split(':')[0];(by[family]??=[]).push(e)}return {count:rows.length,mse:mse/rows.length,positionRMSEpx:Math.sqrt(px/rows.length),familyRMSEpx:Object.fromEntries(Object.entries(by).map(([k,v])=>[k,Math.sqrt(mean(v))]))}}
 const compare=rows=>({frozen:evaluated(rows,x=>advance(frozen,x.s,x.action).yhat),candidate:evaluated(rows,x=>advance(teacher,x.s,x.action).yhat),persistence:evaluated(rows,x=>x.s),constantVelocity:evaluated(rows,x=>[...x.s.slice(0,3).map((v,i)=>clip(v+(x.s[i+3]-.5)/5*ACTIONS[x.action])),...x.s.slice(3)])});
 function describe(e){const pts=e.states.filter(Boolean);if(!pts.length)return {kind:e.kind,seed:e.seed,split:e.split,note:'No marker visible; request a different angle before drawing conclusions.'};
 const ranges=[0,1,2].map(i=>Math.max(...pts.map(p=>p[i]))-Math.min(...pts.map(p=>p[i])));
 const dx=160*(pts.at(-1)[0]-pts[0][0]),dy=120*(pts.at(-1)[1]-pts[0][1]);const changes=pts.slice(1).map((v,i)=>v[1]-pts[i][1]).filter(v=>Math.abs(v)>1/120).map(Math.sign);
 const reversals=changes.slice(1).filter((v,i)=>v!==changes[i]).length;return {kind:e.kind,seed:e.seed,split:e.split,frames:e.states.length,visible:pts.length,source:'actual synthetic Three.js raster marker centroid; camera moving',observations:{horizontalRangePx:+(ranges[0]*160).toFixed(2),verticalRangePx:+(ranges[1]*120).toFixed(2),netHorizontalPx:+dx.toFixed(2),netVerticalPx:+dy.toFixed(2),observedVerticalReversals:reversals,areaProxyRange:+ranges[2].toFixed(5)},description:`The tracked marker moved across about ${Math.round(ranges[0]*160)} horizontal and ${Math.round(ranges[1]*120)} vertical pixels; ${reversals} vertical direction changes exceeded the one-pixel threshold. Camera also moved, so this does not identify the physical force by itself.`,next:`Predict the next marker positions with perspective fixed and then from an unseen camera angle. Compare to actual frames before assigning a physical law.`}}
 return {platform:process.platform,arch:process.arch,trainExamples:train.length,testExamples:test.length,oodExamples:ood.length,updates:train.length*36,elapsedMs,test:compare(test),ood:compare(ood),notes:dataset.episodes.map(describe),candidate:{version:'experimental-view-motion-adapter-v1',teacher,actions:ACTIONS,state:'three normalized pixel centroid/size features, and three finite-difference features; action horizon in captured frames',parent:'experimental existing single math teacher weights, not same state semantics'}};
}
module.exports={trainViewAdapter};
