// Actual tiny classifier on independently checked Lean outcomes. Not a JEPA.
// Author: Uncle Ted.
import fs from 'node:fs';
import {pathToFileURL} from 'node:url';
const D=68,H=16,tactics=['rfl','simp','intros; omega','decide'];
function features(a){const f=Array(D).fill(0),s=a.statement.toLowerCase();for(let i=0;i<s.length-2;i++){let h=2166136261;for(const c of s.slice(i,i+3))h=Math.imul(h^c.charCodeAt(0),16777619);f[(h>>>0)%64]++;}const norm=Math.max(1,Math.sqrt(f.slice(0,64).reduce((z,v)=>z+v*v,0)));for(let i=0;i<64;i++)f[i]/=norm;f[64+tactics.indexOf(a.tactic)]=1;return f;}
function rng(seed){let x=seed>>>0;return ()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296;};}
const sigmoid=x=>1/(1+Math.exp(-Math.max(-50,Math.min(50,x))));
const dot=(a,b)=>a.reduce((z,v,i)=>z+v*b[i],0);
export function trainSchool(rows){
 const train=rows.filter(a=>a.split==='train'),test=rows.filter(a=>a.split==='test');
 if(train.length!==48||test.length!==32||rows.some(a=>!tactics.includes(a.tactic)||!['verified','rejected'].includes(a.status)||a.status==='verified'&&(!Array.isArray(a.axioms)||a.axioms.some(x=>!['propext','Classical.choice','Quot.sound'].includes(x)))))throw Error('Invalid training bank');
 const r=rng(42),w=Array.from({length:H},()=>Array.from({length:D},()=>.2*(r()-.5))),b=Array(H).fill(0),v=Array.from({length:H},()=>.2*(r()-.5));let c=0;
 const hidden=f=>w.map((a,i)=>Math.tanh(dot(a,f)+b[i]));
 for(let epoch=0;epoch<80;epoch++)for(const a of train){const f=features(a),h=hidden(f),err=(a.status==='verified'?1:0)-sigmoid(dot(h,v)+c),lr=.035;for(let i=0;i<H;i++){const d=err*v[i]*(1-h[i]**2);for(let j=0;j<D;j++)w[i][j]+=lr*d*f[j];b[i]+=lr*d;v[i]+=lr*err*h[i];}c+=lr*err;}
 const base={w,b,v,c},frozen=JSON.stringify(base),adapters=[];
 for(let k=0;k<10;k++){const delta=Array(H).fill(0);let offset=0;for(let ep=0;ep<20;ep++)for(let j=0;j<train.length;j++){
  const a=train[(j+k*7)%train.length],h=hidden(features(a)),err=(a.status==='verified'?1:0)-sigmoid(dot(h,v)+c+dot(h,delta)+offset);
  for(let i=0;i<H;i++)delta[i]+=.02*(err*h[i]-.002*delta[i]);offset+=.02*err;
 }adapters.push({id:'experimental-'+(k+1),delta,offset});}
 if(frozen!==JSON.stringify(base))throw Error('Shared base mutated');
 function score(a,adapter){const h=hidden(features(a));return sigmoid(dot(h,v)+c+(adapter?dot(h,adapter.delta)+adapter.offset:0));}
 const tasks=Array.from(new Set(test.map(x=>x.id)));
 function evaluate(rank){let success=0,solved=0,time=0,attempts=0;for(const id of tasks){const options=rank(test.filter(x=>x.id===id));success+=Number(options[0].status==='verified');for(const a of options){attempts++;time+=a.ms;if(a.status==='verified'){solved++;break;}}}return {n:tasks.length,firstTry:success,solved,attempts,cachedCompilerMs:time};}
 const baseline=evaluate(a=>[...a].sort((x,y)=>(x.tactic==='simp'?-1:0)-(y.tactic==='simp'?-1:0)));
 const fixed=evaluate(a=>[...a].sort((x,y)=>tactics.indexOf(x.tactic)-tactics.indexOf(y.tactic)));
 const model=evaluate(a=>[...a].sort((x,y)=>score(y)-score(x)));
 const results=adapters.map(adapter=>({id:adapter.id,...evaluate(a=>[...a].sort((x,y)=>score(y,adapter)-score(x,adapter)))}));
 return {train:train.length,test:test.length,baseline,fixed,model,results,checkpoint:{version:'experimental-checked-tactics-v1',base,adapters}};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href){const source=JSON.parse(fs.readFileSync(process.argv[2]||'corpus/math-school-checked-v1.json','utf8'));console.log(JSON.stringify(trainSchool(source.attempts),null,2));}
