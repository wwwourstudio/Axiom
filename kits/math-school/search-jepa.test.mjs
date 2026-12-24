// Author: Uncle Ted. Actual data/eval isolation and curriculum constraint regression tests.
import test from 'node:test';import assert from 'node:assert/strict';import fs from 'node:fs';
import {prepareLessons as earlier} from './core-exact-lessons.mjs';
import {prepareLessons,validateCoreLessonReadout,trainingExamples,partitions} from './core-search-lessons.mjs';
import {experiment} from './train-search-jepa.mjs';
const raw=fs.readFileSync('corpus/lean-core-4.37-rc2-sample.jsonl','utf8');
const data=JSON.parse(fs.readFileSync('corpus/math-school-core-search-v1.json','utf8'));
test('all new evaluation declarations are disjoint from previous 0025 evaluation',()=>{
 const old=new Set(earlier(raw).filter(x=>x.split!=='train').map(x=>x.sourceDeclaration));
 const tasks=prepareLessons(raw);assert.equal(tasks.length,54);
 assert.ok(tasks.filter(x=>x.split!=='train').every(x=>!old.has(x.sourceDeclaration)));
});
test('training input has no test families, target declaration names, unavailable attempts or control proof',()=>{
 const rs=validateCoreLessonReadout(raw,data),tr=trainingExamples(raw,data);
 assert.equal(tr.length,rs.filter(x=>x.admitted&&x.split==='train').reduce((n,x)=>n+x.attempts.filter(a=>a.status!=='unavailable').length,0));
 for(const r of tr){assert.equal(partitions[r.family],'train');assert.notEqual(r.status,'unavailable');assert.equal('sourceDeclaration' in r,false);assert.equal('control' in r,false);}
});
test('actual two-class learner policies use equal training budget, bounded coverage and finite teacher weights',()=>{
 const a=experiment(raw,data);assert.equal(a.trainTransitions,720);assert.equal(a.validationTransitions,180);
 assert.equal(a.teacherUpdates,17280);assert.equal(a.studentUpdatesPerPolicy,30*a.batch);
 assert.ok(Number.isFinite(a.predictionMSE));assert.ok(Number.isFinite(a.latentVariance));
 for(const r of Object.values(a.results)){assert.equal(r.lessonBlocks.reduce((x,y)=>x+y,0),24*15);assert.ok(r.lessonBlocks.every(n=>n>=24*2));assert.ok(r.firstSeedHistory.every((x,i,h)=>i===0||h[i-1]!==x));}
 assert.ok(a.checkpoint.student.every(Number.isFinite));
});
test('controlled held-out label mutation cannot change teacher or representative learner weights',()=>{
 const a=experiment(raw,data),b=structuredClone(data);
 const held=b.rows.find(r=>r.split==='test'&&r.attempts.some(x=>x.status==='verified'));
 const action=held.attempts.find(x=>x.status==='verified');action.status='rejected';action.axioms=null;
 // This altered fixture is NOT an accepted compiler record; it is solely a
 // leakage regression test, never stored, never promoted or used as training data.
 const r=experiment(raw,b);assert.deepEqual(r.checkpoint,a.checkpoint);
});
