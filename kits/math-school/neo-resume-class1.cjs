// Neo persistent-resume training, author Uncle Ted.
// Uses cached native compiler observations. No new compiler calls.
const {createHash}=require('node:crypto');
const sha=x=>createHash('sha256').update(x).digest('hex');
function resumeNeo(raw,rows){
if(sha(raw)!=='90a09b4f9c4817dc8f40fd14101f2235a24835a6f877c662aec636eb282a7925')throw Error('parent hash mismatch');
const parent=JSON.parse(raw),candidate=JSON.parse(raw),A=parent.actions,P=parent.portfolio;
for(const r of rows){if(!r.admitted||r.control!=='verified'||r.attempts.length!==7||new Set(r.attempts.map(a=>a[0])).size!==7||r.attempts.some(a=>!A.includes(a[0])||!['verified','rejected'].includes(a[1])||!Number.isFinite(a[2])||a[2]<=0||a[1]==='verified'&&(!Array.isArray(a[3])||a[3].some(x=>!['propext','Classical.choice','Quot.sound'].includes(x)))))throw Error('invalid row '+r.id)}
function f(s){const v=Array(64).fill(0);s=s.toLowerCase();for(let i=0;i<s.length-2;i++){let h=2166136261;for(const c of s.slice(i,i+3))h=Math.imul(h^c.charCodeAt(0),16777619);v[(h>>>0)%64]++}const n=Math.max(1,Math.hypot(...v));return v.map(x=>x/n)}
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const order=x=>[x,...P.filter(y=>y!==x)];
function run(r,p){let ms=0,attempts=0,solved=0;for(const x of p){let a=r.attempts.find(a=>a[0]===x);ms+=a[2];attempts++;if(a[1]==='verified'){solved=1;break}}return {ms,attempts,solved,first:Number(r.attempts.find(a=>a[0]===p[0])[1]==='verified')}}
const train=rows.filter(r=>r.split==='train');if(train.length!==48)throw Error('wrong train count');
let data=train.map(r=>{let ms=run(r,P).ms;return {v:f(r.statement),target:A.map(a=>Math.max(-4,Math.min(1,(ms-run(r,order(a)).ms)/ms)))}})
const predict=(m,r)=>{const v=f(r.statement);let best=A.map((a,i)=>[a,dot(m.weights.w[i],v)+m.weights.b[i]]).filter(x=>x[0]!==P[0]).sort((a,b)=>b[1]-a[1])[0];return best[1]>m.threshold?order(best[0]):P};
const loss=m=>data.reduce((s,x)=>s+A.reduce((y,a,i)=>y+(dot(m.weights.w[i],x.v)+m.weights.b[i]-x.target[i])**2,0),0)/(data.length*A.length);
const before=loss(candidate),start=performance.now();let rng=20261224;const rand=()=>{rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng/4294967296};
for(let e=0;e<30;e++){let idx=data.map((_,i)=>i);for(let i=idx.length-1;i>0;i--){let j=Math.floor(rand()*(i+1));[idx[i],idx[j]]=[idx[j],idx[i]]}for(let i of idx){let x=data[i];for(let a=0;a<A.length;a++){let w=candidate.weights.w[a],err=dot(w,x.v)+candidate.weights.b[a]-x.target[a];for(let j=0;j<64;j++)w[j]-=.02*(err*x.v[j]+.012*w[j]);candidate.weights.b[a]-=.02*err}}}
const trainMs=performance.now()-start,after=loss(candidate);
function summary(rs,policy){let v={ms:0,attempts:0,solved:0,first:0};for(let r of rs){const x=run(r,policy(r));for(let k in v)v[k]+=x[k]}return v}
const historical=rows.filter(r=>r.bank===1&&r.split==='test'),oldTest=rows.filter(r=>r.bank===0&&r.split==='test');
const checkpoint={...candidate,student:'Neo',cycle:1,parentSha256:sha(raw),status:'candidate-not-promoted',trainingRowsSha256:sha(JSON.stringify(train))};
return {platform:process.platform,arch:process.arch,node:process.version,trainingRows:train.length,actualCachedLabels:train.length*7,updates:train.length*7*30,trainMs,before,after,expandedHistorical:{count:historical.length,parent:summary(historical,r=>predict(parent,r)),candidate:summary(historical,r=>predict(candidate,r)),staticGrind:summary(historical,()=>order('grind'))},originalHistorical:{count:oldTest.length,parent:summary(oldTest,r=>predict(parent,r)),candidate:summary(oldTest,r=>predict(candidate,r))},checkpoint,checkpointSha256:sha(JSON.stringify(checkpoint)+'\n')};
}
module.exports={resumeNeo};
if(require.main===module){const fs=require('node:fs');const paths=['corpus/math-school-core-search-v1.json','corpus/math-school-expanded-core-v1.json'];const expected=['d100a772ebc3b4bcb26ab2aa3e63be9fd17d40062d4f7da7c5130878509cd95e','fa4528ac2ada70efcc02fe7608a11486ed752f7226799361f24f06d75c2cfd45'];const raw=fs.readFileSync('models/math-school-v1/core-cost-learner.json','utf8');const rows=paths.flatMap((p,i)=>{const data=fs.readFileSync(p,'utf8');if(sha(data)!==expected[i])throw Error('corpus digest mismatch');return JSON.parse(data).rows.map(r=>({bank:i,id:r.id,split:r.split,statement:r.statement,family:r.family,admitted:r.admitted,control:r.control.status,attempts:r.attempts.map(a=>[a.tactic,a.status,a.ms,a.axioms])}));});console.log(JSON.stringify(resumeNeo(raw,rows)));}
