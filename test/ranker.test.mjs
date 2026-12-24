import test from 'node:test';
import assert from 'node:assert/strict';
import {extract,benchmark} from '../src/ranker.mjs';
test('extracts lemmas but excludes admitted proofs',()=>{const out=extract('theorem first_one : True := by\n  trivial\ntheorem second_one : True := by\n  sorry\n');assert.equal(out.length,1);assert.equal(out[0].name,'first_one');});
test('rejects too-small corpus rather than inventing accuracy',()=>assert.throws(()=>benchmark([]),/Insufficient/));

