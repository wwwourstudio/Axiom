// Author: Uncle Ted. Independent sequential native replay of fixed held-out task IDs.
import fs from 'node:fs';import {createHash} from 'node:crypto';
import {prepareLessons,replayCostOrder} from './core-cost-exam.mjs';
import {PORTFOLIO,predictCostOrder} from './train-cost-learner.mjs';
const raw=fs.readFileSync(process.argv[2]||'corpus/lean-core-4.37-rc2-sample.jsonl','utf8');
const modelRaw=fs.readFileSync(process.argv[3]||'models/math-school-v1/core-cost-learner.json','utf8');
const digest=createHash('sha256').update(modelRaw).digest('hex');
if(digest!=='90a09b4f9c4817dc8f40fd14101f2235a24835a6f877c662aec636eb282a7925')throw Error('Frozen first-seed checkpoint digest mismatch');
const model=JSON.parse(modelRaw),tasks=prepareLessons(raw).filter(x=>x.split==='test'),results=[];
const lean=process.env.AXIOM_LEAN_BIN||'lean';
for(let i=0;i<tasks.length;i++){
 const t=tasks[i],orders={fixed:PORTFOLIO,candidate:predictCostOrder(model,t.statement)},pair={};
 for(const policy of i%2?['candidate','fixed']:['fixed','candidate'])pair[policy]=await replayCostOrder(raw,t.id,orders[policy],lean);
 results.push({id:t.id,family:t.family,...pair});
}
const summary=Object.fromEntries(['fixed','candidate'].map(p=>[p,{solved:results.filter(r=>r[p].solved).length,attempts:results.reduce((n,r)=>n+r[p].attempts.length,0),elapsedMs:results.reduce((n,r)=>n+r[p].elapsedMs,0),unavailable:results.reduce((n,r)=>n+r[p].attempts.filter(a=>a.status==='unavailable').length,0)}]));
console.log(JSON.stringify({modelSha256:digest,summary,results}));
