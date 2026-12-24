// Axiom shared model local-pilot, Author: Uncle Ted.
import fs from 'node:fs';
const rows=fs.readFileSync('corpus/lean-core-4.37-rc2-sample.jsonl','utf8').trim().split('\n').map(JSON.parse);
const held=new Set(["Array","Fin","Sum"]);const train=rows.filter(x=>!held.has(x.family));const test=rows.filter(x=>x.family==="Array"||x.family==="Fin");
const names=new Map(rows.map(r=>[r.name,r]));
const set=s=>new Set(s.toLowerCase().match(/[a-z0-9_]+|[∀∃≤≥≠→∧∨=+*]/g)||[]);
const meta=new Map(rows.map(r=>[r.name,[set(r.name.replace(/[._]/g," ")),set(r.type)]]));
const overlap=(a,b)=>{let n=0;for(const x of a)if(b.has(x))n++;return n/Math.max(1,a.size+b.size-n)};
const f=(a,b)=>{const [n,t]=meta.get(a.name),[m,u]=meta.get(b.name);return [overlap(t,u),overlap(n,m),overlap(t,m),overlap(n,u),+(a.family===b.family),Math.min(a.type.length,b.type.length)/Math.max(a.type.length,b.type.length),1].map(v=>+v.toFixed(3));};
let state=37123;const rand=()=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return state/4294967296;};
function pairs(qs,pool){const avail=new Set(pool.map(x=>x.name)),out=[];for(const q of qs){const pos=q.dependencies.filter(n=>avail.has(n)&&n!==q.name);if(!pos.length)continue;const neg=pool.filter(r=>r.name!==q.name&&!pos.includes(r.name));for(let i=0;i<4;i++){const p=names.get(pos[Math.floor(rand()*pos.length)]),n=neg[Math.floor(rand()*neg.length)];out.push([f(q,p),f(q,n)]);}}return out;}
const data={train:pairs(train,train),test:pairs(test,rows)};
const D=7,H=64,N=10;let st=90;const rng=()=>{st=(Math.imul(st,1664525)+1013904223)>>>0;return st/4294967296;};
const start=performance.now();const trunk=new Float32Array(D*H),bias=new Float32Array(H),head=new Float32Array(H);for(let i=0;i<trunk.length;i++)trunk[i]=(rng()-.5)*.2;for(let i=0;i<H;i++)head[i]=(rng()-.5)*.1;
const hidden=f=>Float32Array.from({length:H},(_,i)=>Math.tanh(bias[i]+f.reduce((s,v,j)=>s+v*trunk[i*D+j],0)));
const dot=(a,b)=>a.reduce((s,v,i)=>s+v*b[i],0);
function baseTrain(){for(let epoch=0;epoch<18;epoch++)for(const [p,n] of data.train){const a=hidden(p),b=hidden(n),g=1/(1+Math.exp(Math.max(-50,Math.min(50,dot(head,a)-dot(head,b))))),lr=.015;for(let i=0;i<H;i++){const da=g*head[i]*(1-a[i]**2),db=-g*head[i]*(1-b[i]**2);for(let j=0;j<D;j++)trunk[i*D+j]+=lr*(da*p[j]+db*n[j]);bias[i]+=lr*(da+db);head[i]+=lr*g*(a[i]-b[i]);}}}
baseTrain();const baseMs=performance.now()-start;
const before=Buffer.concat([Buffer.from(trunk.buffer),Buffer.from(bias.buffer),Buffer.from(head.buffer)]).toString('hex');
const tr=data.train.map(([a,b])=>[hidden(a),hidden(b)]),te=data.test.map(([a,b])=>[hidden(a),hidden(b)]);
const accuracy=(delta)=>te.filter(([a,b])=>dot(head,a)-dot(head,b)+dot(delta,a)-dot(delta,b)>0).length/te.length;
const fixed=new Float32Array(H);const baseline=accuracy(fixed),adapters=[];
const s=performance.now();for(let k=0;k<N;k++){const delta=new Float32Array(H);for(let ep=0;ep<8;ep++)for(let j=0;j<tr.length;j++){const [a,b]=tr[(j+17*k)%tr.length];const g=1/(1+Math.exp(Math.max(-50,Math.min(50,dot(head,a)-dot(head,b)+dot(delta,a)-dot(delta,b)))));for(let i=0;i<H;i++)delta[i]+=.008*(g*(a[i]-b[i])-.002*delta[i]);}adapters.push(delta);}
const after=Buffer.concat([Buffer.from(trunk.buffer),Buffer.from(bias.buffer),Buffer.from(head.buffer)]).toString('hex');const baseBytes=trunk.byteLength+bias.byteLength+head.byteLength,adapterBytes=adapters.reduce((s,a)=>s+a.byteLength,0),scores=adapters.map(accuracy);
if(before!==after)throw Error('base changed');console.log(JSON.stringify({arch:process.arch,platform:process.platform,node:process.version,trainPairs:data.train.length,testPairs:data.test.length,baseMs,adapterMs:performance.now()-s,baseBytes,adapterBytes,sharedWeightBytes:baseBytes+adapterBytes,tenFullWeightBytes:N*baseBytes,weightSavings:1-(baseBytes+adapterBytes)/(N*baseBytes),baseline,mean:scores.reduce((a,b)=>a+b,0)/N,best:Math.max(...scores),baseUnchanged:before===after,rssBytes:process.memoryUsage().rss}));
