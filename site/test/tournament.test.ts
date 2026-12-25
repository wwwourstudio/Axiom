import test from 'node:test';
import assert from 'node:assert/strict';
import { mkdtempSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { beats } from '../tournament/judge.ts';
import { candidatesFor, type Champion } from '../tournament/candidates.ts';
import { load, promote, rollback } from '../tournament/store.ts';

const base = { failures: [], height: 1000, measureError: 10 };
test('a challenger needs a real gain, no regression and no failed check', () => {
  assert.equal(beats({ ...base, height: 950 }, base).wins, true);
  assert.equal(beats(base, base).wins, false);
  assert.equal(beats({ ...base, height: 995 }, base).wins, false);
  assert.equal(beats({ ...base, height: 500, measureError: 10.1 }, base).wins, false);
  assert.equal(beats({ ...base, height: 500, failures: ['contrast'] }, base).wins, false);
  assert.equal(beats(base, { ...base, failures: ['contrast'] }).wins, true);
});
test('ten candidates, repeatable from a seed and inside the limits', () => {
  const s = { pad: 0.6, gap: 1, measure: 76, lead: 1 };
  const a = candidatesFor(s, 4);
  assert.equal(a.length, 10);
  assert.deepEqual(a, candidatesFor(s, 4));
  assert.notDeepEqual(a, candidatesFor(s, 5));
  for (const c of a) assert.ok(c.pad >= 0.6 && c.measure <= 76 && c.lead >= 1);
});
test('promotion keeps the old champion, and rollback can be undone', () => {
  const dir = mkdtempSync(join(tmpdir(), 'axiom-store-'));
  const modules = (pad: number) => ({ hero: { pad, gap: 1, measure: 60, lead: 1 } }) as unknown as Champion['modules'];
  writeFileSync(join(dir, 'champion.json'), JSON.stringify({ version: 1, modules: modules(1) }));
  assert.throws(() => rollback(dir), /no earlier version/);
  assert.equal(promote(dir, modules(2)).version, 2);
  assert.equal(rollback(dir).version, 1);
  assert.deepEqual(load(dir).modules, modules(1));
  assert.equal(rollback(dir, 2).version, 2);
  rollback(dir, 1);
  assert.equal(promote(dir, modules(3)).version, 3, 'version numbers are never reused');
});
