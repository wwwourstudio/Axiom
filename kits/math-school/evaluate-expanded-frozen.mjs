// Frozen prior learner evaluated on the newly expanded exact core exam.
// Author: Uncle Ted. No learner fitting, no teacher promotion, no simulated proof.
import fs from 'node:fs';
import {createHash} from 'node:crypto';
import {pathToFileURL} from 'node:url';
import {actions,validateCoreLessonReadout} from './expanded-core-exam.mjs';
import {predictCostOrder,PORTFOLIO} from './train-cost-learner.mjs';
const OLD_MODEL='90a09b4f9c4817dc8f40fd14101f2235a24835a6f877c662aec636eb282a7925';
const OLD_CORPUS='da4d334b7575c10054b8cc23021c7f0396d2e373b0b3dc77b8231529ec5d8975';
const sha=s=>createHash('sha256').update(s).digest('hex');
function order(first,base=PORTFOLIO){return [first,...base.filter(a=>a!==first)];}
function perTask(r,policy){
 const by=new Map(r.attempts.map(a=>[a.tactic,a]));let ms=0,attempts=0;
 for(const a of policy){const x=by.get(a);ms+=x.ms;attempts++;if(x.status==='verified')return {id:r.id,first:Number(attempts===1),solved:1,attempts,ms,action:policy[0]};}
 return {id:r.id,first:0,solved:0,attempts,ms,action:policy[0]};
}
function summary(rows){return Object.fromEntries(['first','solved','attempts','ms'].map(k=>[k,rows.reduce((n,r)=>n+r[k],0)]));}
export function verifyInventorySeparation(prior,expanded){
 if(sha(prior)!==OLD_CORPUS)throw Error('Prior inventory hash mismatch');
 const old=prior.trim().split('\n').map(JSON.parse),fresh=expanded.trim().split('\n').map(JSON.parse);
 const names=new Set(old.map(r=>r.name)),types=new Set(old.map(r=>r.type));
 if(fresh.some(r=>names.has(r.name)||types.has(r.type)))throw Error('Inventory overlap');
 return {old:old.length,new:fresh.length,total:old.length+fresh.length};
}
export function evaluateFrozen(prior,raw,examRaw,checkpointRaw){
 if(sha(checkpointRaw)!==OLD_MODEL)throw Error('Frozen checkpoint digest mismatch');
 const inventory=verifyInventorySeparation(prior,raw),checkpoint=JSON.parse(checkpointRaw);
 const rows=validateCoreLessonReadout(raw,JSON.parse(examRaw));
 if(rows.some(r=>!r.admitted||r.attempts.some(a=>a.status==='unavailable')))throw Error('Incomplete native matrix; review rather than report point comparison');
 const dev=rows.filter(r=>r.split==='dev'),test=rows.filter(r=>r.split==='test');
 if(dev.length!==6||test.length!==18)throw Error('Incorrect held-out counts');
 const devStatic=actions.map(a=>({action:a,...summary(dev.map(r=>perTask(r,order(a))))}));
 const maxSolved=Math.max(...devStatic.map(r=>r.solved));
 const staticChosen=devStatic.filter(r=>r.solved===maxSolved).sort((a,b)=>a.ms-b.ms||actions.indexOf(a.action)-actions.indexOf(b.action))[0].action;
 // Frozen single earlier checkpoint; no test-oriented training or selection.
 const policies={
  original:test.map(r=>perTask(r,PORTFOLIO)),
  priorGrind:test.map(r=>perTask(r,order('grind'))),
  exactFirst:test.map(r=>perTask(r,order('exact?'))),
  devSelected:test.map(r=>perTask(r,order(staticChosen))),
  frozenCost:test.map(r=>perTask(r,predictCostOrder(checkpoint,r.statement))),
 };
 return {inventory,checkpointSha256:OLD_MODEL,examSha256:sha(examRaw),devStatic,staticChosen,metrics:Object.fromEntries(Object.entries(policies).map(([k,v])=>[k,summary(v)])),perTask:policies};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href){
 const paths=['corpus/lean-core-4.37-rc2-sample.jsonl','corpus/lean-core-expanded-4.37-rc2.jsonl','corpus/math-school-expanded-core-v1.json','models/math-school-v1/core-cost-learner.json'];
 console.log(JSON.stringify(evaluateFrozen(...paths.map(p=>fs.readFileSync(p,'utf8'))),null,2));
}
