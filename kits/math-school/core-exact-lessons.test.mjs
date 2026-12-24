// Author: Uncle Ted. Reproducible provenance and fail-closed training admission tests.
import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {prepareLessons,validateCoreLessonReadout,trainingExamples,partitions,actions} from './core-exact-lessons.mjs';
const raw=fs.readFileSync('corpus/lean-core-4.37-rc2-sample.jsonl','utf8');
const result=JSON.parse(fs.readFileSync('corpus/math-school-core-exact-v1.json','utf8'));
test('fixed corpus and deterministic family partition select 54 unique exact types',()=>{
 const a=prepareLessons(raw);assert.deepEqual(a,prepareLessons(raw));assert.equal(a.length,54);assert.equal(new Set(a.map(x=>x.statement)).size,54);
 for(const [family,split] of Object.entries(partitions))assert.equal(a.filter(x=>x.family===family&&x.split===split).length,6);
 assert.throws(()=>prepareLessons(raw+'\n'),/digest mismatch/);
});
test('native readout validates source hashes and excludes holdout and controls from teacher input',()=>{
 const rows=validateCoreLessonReadout(raw,result),train=trainingExamples(raw,result);
 assert.equal(train.length,rows.filter(x=>x.admitted&&x.split==='train').length*actions.length);
 assert.ok(train.length>0);
 for(const r of train){assert.equal(partitions[r.family],'train');assert.ok(actions.includes(r.tactic));assert.notEqual(r.status,'unavailable');assert.equal('sourceDeclaration' in r,false);assert.equal('control' in r,false);}
});
test('invalid admission, altered statement, and unapproved proof axes are rejected',()=>{
 for(const mutate of [
  r=>{r.rows[0].admitted=!r.rows[0].admitted;},
  r=>{r.rows[0].statement+=' -- modified';},
  r=>{const a=r.rows.find(t=>t.control.status==='verified');a.control.axioms=['sorryAx'];},
  r=>{r.rows[0].attempts[0].sourceHash='0'.repeat(64);},
  r=>{r.rows[0].attempts.pop();},
 ]){const bad=structuredClone(result);mutate(bad);assert.throws(()=>validateCoreLessonReadout(raw,bad));}
});
