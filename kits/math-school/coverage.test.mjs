// Author: Uncle Ted. Coverage and evaluation fail-closed regression tests.
import test from 'node:test';import assert from 'node:assert/strict';import fs from 'node:fs';
import {coverageExperiment,experiment} from './train-curriculum-jepa.mjs';
const read=p=>fs.readFileSync(p,'utf8').trim().split('\n').map(JSON.parse);
const old=read('corpus/math-school-hard-v1.jsonl'),fresh=read('corpus/math-school-coverage-exam-v1.jsonl'),checkpoint=JSON.parse(fs.readFileSync('models/math-school-v1/teacher-checkpoint.json','utf8'));
test('frozen teacher remains unchanged and every learner satisfies coverage',()=>{
 const before=JSON.stringify(checkpoint),r=coverageExperiment(old,fresh,checkpoint),c=r.results['jepa-coverage'];
 assert.equal(JSON.stringify(checkpoint),before);assert.equal(r.seeds,24);assert.equal(r.studentUpdates,180);
 assert.deepEqual(c.lessonCounts,[144,72,72]);assert.ok(c.firstSeedHistory.every((v,i,a)=>i<2||v!==a[i-1]||v!==a[i-2]));
 assert.equal(c.solved,12);assert.equal(r.results.jepa.first,6);assert.ok(c.first>r.results.jepa.first);
});
test('reject malformed weights',()=>{const c=structuredClone(checkpoint);c.teacher.e[0][0]=NaN;assert.throws(()=>coverageExperiment(old,fresh,c),/Malformed teacher/);});
test('reject unavailable or duplicated exam labels',()=>{const a=structuredClone(fresh);a[0].status='unavailable';assert.throws(()=>coverageExperiment(old,a,checkpoint),/Invalid follow-up/);const b=structuredClone(fresh);b[0]=structuredClone(b[1]);assert.throws(()=>coverageExperiment(old,b,checkpoint),/Incomplete fresh/);});
test('original experiment still reproduces teacher prediction and outcome',()=>{const a=experiment(old);assert.ok(Math.abs(a.predictionMSE-.0352609)<1e-6);assert.equal(a.results.jepa.testFirst,4);assert.deepEqual(a.results.jepa.lessonCounts,[288,0,0]);});
