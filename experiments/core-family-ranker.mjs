// Axiom dependency ranking on the kernel-audited Lean core sample.
// Author: Uncle Ted. This is not a proof solver.
export function benchmark(rows){
 const held=new Set(['Array','Fin','Sum']), train=rows.filter(r=>!held.has(r.family)), dev=rows.filter(r=>r.family==='Sum'), test=rows.filter(r=>r.family==='Array'||r.family==='Fin');
 const asSet=x=>new Set(x.toLowerCase().replace(/([a-z])([A-Z])/g,'$1 $2').match(/[a-z0-9_]+|[∀∃≤≥≠→∧∨=+*]/g)||[]);
 const trig=x=>{let s=x.replace(/\s+/g,' ').toLowerCase();return new Set(Array.from({length:Math.max(0,s.length-2)},(_,i)=>s.slice(i,i+3)));};
 const m=new Map(rows.map(r=>[r.name,{r,typ:asSet(r.type),name:asSet(r.name.replace(/[._]/g,' ')),tri:trig(r.type)}]));
 const jac=(a,b)=>{let n=0;for(const x of a)if(b.has(x))n++;return n/Math.max(1,a.size+b.size-n);};
 function features(q,c){const a=m.get(q.name),b=m.get(c.name);return [jac(a.typ,b.typ),jac(a.name,b.name),jac(a.typ,b.name),jac(a.name,b.typ),jac(a.tri,b.tri),Number(q.family===c.family),Math.min(q.type.length,c.type.length)/Math.max(q.type.length,c.type.length)];}
 function tasks(queries,pool){const available=new Set(pool.map(p=>p.name));return queries.flatMap(q=>{const pos=new Set(q.dependencies.filter(n=>n!==q.name&&available.has(n)));if(!pos.size)return [];return [{q,pos,cands:pool.filter(c=>c.name!==q.name).map(c=>({name:c.name,f:features(q,c),positive:pos.has(c.name)}))}];});}
 const A=tasks(train,train),B=tasks(dev,rows),C=tasks(test,rows);
 const raw=(w,f)=>w.reduce((s,v,i)=>s+v*f[i],0);
 const lexical=[1,1,0,0,0,0,0], baseline=[1,1,.3,.3,.5,.5,0];
 function evaluate(ts,w){let top1=0,top5=0,mrr=0;for(const t of ts){const sorted=[...t.cands].sort((a,b)=>raw(w,b.f)-raw(w,a.f)||a.name.localeCompare(b.name));const rank=sorted.findIndex(x=>x.positive)+1;top1+=Number(rank===1);top5+=Number(rank<=5);mrr+=1/rank;}return {n:ts.length,top1:top1/ts.length,top5:top5/ts.length,mrr:mrr/ts.length};}
 const out={splits:{train:train.length,dev:dev.length,test:test.length,trainQueries:A.length,devQueries:B.length,testQueries:C.length},baseline:{lexical:evaluate(C,lexical),stronger:evaluate(C,baseline)},runs:[]};
 for(const seed of [17,29,43,71,103]){
   let x=seed;const rng=()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296;};
   let w=Array(7).fill(0).map(()=>.02*(rng()-.5));
   for(let ep=0;ep<25;ep++){
     for(const t of A){const p=t.cands.filter(x=>x.positive),n=t.cands.filter(x=>!x.positive);for(const good of p)for(let i=0;i<40;i++){
       const bad=n[Math.floor(rng()*n.length)],delta=good.f.map((f,j)=>f-bad.f[j]),scale=1/(1+Math.exp(Math.max(-50,Math.min(50,raw(w,delta)))));w=w.map((v,j)=>v+.04*(scale*delta[j]-.0005*v));}}
   }
   out.runs.push({seed,weights:w,dev:evaluate(B,w),test:evaluate(C,w)});
 }
 return out;
}

// CLI: node experiments/core-family-ranker.mjs from repository root.
import fs from 'node:fs';
import {pathToFileURL} from 'node:url';
if(process.argv[1] && import.meta.url===pathToFileURL(process.argv[1]).href){const data=fs.readFileSync('corpus/lean-core-4.37-rc2-sample.jsonl','utf8').trim().split('\n').map(JSON.parse);if(data.length!==520||new Set(data.map(r=>r.name)).size!==520)throw new Error('Unexpected corpus size');console.log(JSON.stringify(benchmark(data),null,2));}
