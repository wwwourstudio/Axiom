import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {prepareLessons,validateCoreLessonReadout,trainingExamples,actions} from './expanded-core-exam.mjs';
import {verifyInventorySeparation,evaluateFrozen} from './evaluate-expanded-frozen.mjs';
const read=p=>fs.readFileSync(p,'utf8');
const old=read('corpus/lean-core-4.37-rc2-sample.jsonl'),raw=read('corpus/lean-core-expanded-4.37-rc2.jsonl'),exam=read('corpus/math-school-expanded-core-v1.json'),checkpoint=read('models/math-school-v1/core-cost-learner.json');
test('expanded 559 kernel inventory is disjoint from 520 prior names and display types',()=>{
 assert.deepEqual(verifyInventorySeparation(old,raw),{old:520,new:559,total:1079});
 assert.throws(()=>prepareLessons(raw.replace('Function','Malformed')),/digest mismatch/);
 const rows=prepareLessons(raw),sets=Object.fromEntries(['train','dev','test'].map(s=>[s,new Set(rows.filter(r=>r.split===s).map(r=>r.family))]));
 assert.equal(rows.length,42);assert.equal(new Set(rows.map(r=>r.sourceDeclaration)).size,42);assert.equal(new Set(rows.map(r=>r.statementHash)).size,42);
 assert.deepEqual([...sets.train],['Function','Decidable','Except']);assert.deepEqual([...sets.dev],['Rat']);assert.deepEqual([...sets.test],['Char','Vector','BitVec']);
});
test('native exam requires exact source, action matrix and strict allowed axioms',()=>{
 const r=JSON.parse(exam),rows=validateCoreLessonReadout(raw,r);assert.equal(rows.length,42);
 assert.equal(rows.reduce((n,r)=>n+r.attempts.length,0),42*actions.length);
 assert.ok(rows.every(r=>r.admitted));
 const bad=structuredClone(r);bad.rows[0].control.sourceHash='0'.repeat(64);assert.throws(()=>validateCoreLessonReadout(raw,bad),/Invalid attempt evidence/);
 const bad2=structuredClone(r);bad2.rows[0].attempts[0].status='verified';bad2.rows[0].attempts[0].axioms=['sorryAx'];assert.throws(()=>validateCoreLessonReadout(raw,bad2),/Invalid attempt evidence/);
});
test('training labels contain only newly admitted training family outcomes, not test or diagnostics',()=>{
 const data=trainingExamples(raw,JSON.parse(exam));
 assert.ok(data.length>0);assert.ok(data.every(r=>['Function','Decidable','Except'].includes(r.family)&&!('sourceDeclaration' in r)&&!('control' in r)&&!('diagnostic' in r)));
 assert.ok(data.every(r=>['verified','rejected'].includes(r.status)));
});
test('frozen evaluation refuses checkpoint changes and unknown native results',()=>{
 const r=JSON.parse(exam);const copy=JSON.parse(checkpoint);copy.threshold=.35;
 assert.throws(()=>evaluateFrozen(old,raw,exam,JSON.stringify(copy)),/checkpoint digest mismatch/);
 const bad=structuredClone(r);bad.rows[0].attempts[0].status='unavailable';bad.rows[0].attempts[0].axioms=null;
 assert.throws(()=>evaluateFrozen(old,raw,JSON.stringify(bad),checkpoint),/Incomplete native matrix/);
 if(r.rows.every(x=>x.admitted&&x.attempts.every(a=>a.status!=='unavailable'))){
  const m=evaluateFrozen(old,raw,exam,checkpoint);assert.equal(m.perTask.frozenCost.length,18);assert.ok(actions.includes(m.staticChosen));
 }
});
