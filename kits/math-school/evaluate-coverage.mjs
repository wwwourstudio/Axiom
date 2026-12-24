// Axiom coverage gate: reproduce frozen teacher experiment and optional native replay.
// Author: Uncle Ted. No automatic promotion or external model calls.
import fs from 'node:fs';
import {createHash} from 'node:crypto';
import {coverageExperiment} from './train-curriculum-jepa.mjs';
import {runExam} from './fresh-coverage-exam.mjs';
const read=(p,digest)=>{
 const b=fs.readFileSync(p);if(createHash('sha256').update(b).digest('hex')!==digest)throw Error('Digest mismatch: '+p);return b.toString('utf8');
};
const jsonl=s=>s.trim().split('\n').map(JSON.parse);
const rows=jsonl(read('corpus/math-school-hard-v1.jsonl','2a9b903d15e9663c099619140091dd136cc4fa0d66fb9e144ea7d73a50de6339'));
const fresh=jsonl(read('corpus/math-school-coverage-exam-v1.jsonl','79fd31cd15ab3b5601eac7036f1fdbaf5efa870094a78bbd581f19fdba128c21'));
const checkpoint=JSON.parse(read('models/math-school-v1/teacher-checkpoint.json','4d78593fa9b1851af418bf2c50d5bcfc4bfe8841e3396d09b805a3f3ae494565'));
const result=coverageExperiment(rows,fresh,checkpoint);
if(process.argv.includes('--live')){
 const live=await runExam({lean:process.env.AXIOM_LEAN_BIN||'lean'});
 const identity=r=>JSON.stringify([r.id,r.family,r.split,r.statement,r.tactic,r.status,r.axioms,r.statementHash,r.sourceHash]);
 if(live.rows.length!==fresh.length||live.rows.some((r,i)=>identity(r)!==identity(fresh[i])))throw Error('Native replay disagrees with frozen labels');
 result.liveReplay={compiler:live.version,attempts:live.rows.length,verified:live.rows.filter(r=>r.status==='verified').length,unavailable:live.rows.filter(r=>r.status==='unavailable').length};
}
const paired=result.results['jepa-coverage'].seedFirst.map((v,i)=>v-result.results.rotation.seedFirst[i]);
const mean=paired.reduce((a,b)=>a+b,0)/paired.length;
const sd=Math.sqrt(paired.reduce((a,b)=>a+(b-mean)**2,0)/(paired.length-1));
result.pairedVsRotation={mean,sd,approximate95CI:[mean-2.069*sd/Math.sqrt(paired.length),mean+2.069*sd/Math.sqrt(paired.length)],wins:paired.filter(x=>x>0).length,ties:paired.filter(x=>x===0).length,losses:paired.filter(x=>x<0).length};
console.log(JSON.stringify(result,null,2));
