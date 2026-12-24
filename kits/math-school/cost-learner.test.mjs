// Author: Uncle Ted. Cost-aware learner assurance on fixed real native readouts.
import test from 'node:test';import assert from 'node:assert/strict';import fs from 'node:fs';
import {prepareLessons as previous} from './core-search-lessons.mjs';
import {prepareLessons as older} from './core-exact-lessons.mjs';
import {prepareLessons,validateCoreLessonReadout} from './core-cost-exam.mjs';
import {experiment,PORTFOLIO,predictCostOrder} from './train-cost-learner.mjs';
const raw=fs.readFileSync('corpus/lean-core-4.37-rc2-sample.jsonl','utf8'),train=fs.readFileSync('corpus/math-school-core-search-v1.json','utf8'),fresh=fs.readFileSync('corpus/math-school-core-cost-exam-v1.json','utf8'),old=fs.readFileSync('models/math-school-v1/core-search-two-class-teacher.json','utf8'),metrics=fs.readFileSync('models/math-school-v1/core-search-two-class-readout.json','utf8');
test('fresh cost exam has no prior evaluation declaration or training family',()=>{
 const prev=new Set([...previous(raw),...older(raw)].filter(x=>x.split!=='train').map(x=>x.sourceDeclaration));
 const rows=prepareLessons(raw);assert.equal(rows.length,24);
 assert.ok(rows.every(x=>x.split!=='train'&&!prev.has(x.sourceDeclaration)));
 assert.equal(validateCoreLessonReadout(raw,JSON.parse(fresh)).length,24);
});
test('actual gradient updates, fixed fallback, no lost proof coverage and deterministic weights',()=>{
 const r=experiment(raw,train,fresh,old,metrics);
 assert.equal(r.trainTasks,30);assert.equal(r.gradientUpdates,604800);assert.equal(r.seeds,24);
 assert.deepEqual(r.checkpoint.portfolio,PORTFOLIO);
 assert.equal(r.candidate.solved,r.fixed.solved);assert.equal(r.checkpoint.seed,12001);
 assert.ok(r.checkpoint.weights.w.every(w=>w.every(Number.isFinite)));
});
test('changing held-out measured costs does not change trained weights or dev threshold',()=>{
 const a=experiment(raw,train,fresh,old,metrics),b=JSON.parse(fresh);
 // Altered fixture ONLY for leakage regression; never use these as actual compiler measurements.
 for(const r of b.rows.filter(x=>x.split==='test'))for(const x of r.attempts)x.ms+=10000;
 const c=experiment(raw,train,JSON.stringify(b),old,metrics);assert.deepEqual(c.checkpoint.weights,a.checkpoint.weights);assert.equal(c.threshold,a.threshold);
});
test('mutated prior training evidence or teacher checkpoint refused before learning',()=>{
 assert.throws(()=>experiment(raw,train+'\n',fresh,old,metrics),/digest mismatch/);
 assert.throws(()=>experiment(raw,train,fresh,old+'\n',metrics),/digest mismatch/);
});

test('local inference emits only a permutation of the fixed allowed actions and rejects malformed weights',()=>{
 const r=experiment(raw,train,fresh,old,metrics),m=r.checkpoint;
 const order=predictCostOrder(m,'∀ n : Nat, n = n');
 assert.equal(order.length,PORTFOLIO.length);assert.deepEqual(new Set(order),new Set(PORTFOLIO));
 const bad=structuredClone(m);bad.weights.w[0][0]=NaN;assert.throws(()=>predictCostOrder(bad,'True'),/Invalid/);
});
