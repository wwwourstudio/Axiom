import assert from 'node:assert/strict';
import {evaluateBrief} from './brief-readiness.mjs';
const fields=Array.from({length:6},(_,i)=>({id:'p'+i,question:'Confirm input '+i+'?'}));
for(let n=0;n<64;n++){
 const bits=Object.fromEntries(fields.map((f,i)=>[f.id,!!(n&(1<<i))]));
 const actual=evaluateBrief(fields,bits),missing=fields.filter(f=>!bits[f.id]);
 assert.deepEqual(actual.questions,missing);
 assert.equal(actual.missing,missing.length);
 assert.equal(actual.status,n===63?'ready_for_validation':'needs_input');
}
assert.deepEqual(evaluateBrief(fields,{p0:true,p1:true,p3:true,p5:true}).questions,[fields[2],fields[4]]);
assert.throws(()=>evaluateBrief(fields,{p0:'true'}),/flag/);
assert.throws(()=>evaluateBrief(fields,{unknown:true}),/flag/);
assert.throws(()=>evaluateBrief([...fields,fields[0]],{}),/schema/);
console.log('64 exhaustive six-input states, sparse four-of-six, and 3 invalid input controls passed.');
