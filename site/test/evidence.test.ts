import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { results } from '../src/data/results.ts';
import { agents } from '../src/data/agents.ts';
import { runs } from '../src/data/runs.ts';
import { rounds } from '../src/data/rounds.ts';
import { branches, START_OVERFLOW, MERGED_OVERFLOW, roundPasses } from '../src/data/branches.ts';

const read = (p: string) => readFileSync(new URL(`../../${p}`, import.meta.url), 'utf8');

for (const r of results) test(`${r.id}: every quoted figure is in its source`, () => {
  for (const s of r.sources) {
    const text = read(s.path);
    for (const q of s.quotes) assert.ok(text.includes(q), `"${q}" is not in ${s.path}`);
  }
  assert.ok(r.limit && r.check && r.hardware);
});

test('each displayed bar value is backed by a quote', () => {
  for (const r of results) {
    const quotes = r.sources.flatMap((s) => s.quotes).join(' ').replaceAll(',', '');
    for (const b of r.bars) {
      const shown = b.shown.match(/[\d.,]+/g)!.map((n) => n.replaceAll(',', ''));
      const digits = String(b.value).replace(/^0/, '');
      const ok = quotes.includes(digits) || quotes.includes(shown.join('/')) || (b.value === 0 && quotes.includes('0px')) || quotes.includes(`${shown[0]}/${shown[1]}`);
      assert.ok(ok, `${r.id}: ${b.shown} has no matching quote`);
    }
  }
});

test('routing checkpoints match the record, in order', () => {
  const text = read('evidence/neo-chip-routing/adaptec1/ROUND8.md');
  let at = 0;
  for (const r of rounds) { const i = text.indexOf(r.shown, r.value === 249602 ? text.indexOf('16-layout bracket') : at); assert.ok(i > at, r.shown); at = i; }
});

test('hero branches come from round 8 and the result is not shown as a pass', () => {
  assert.equal(branches.length, 32);
  assert.ok(branches.every((b) => b.total_overflow < START_OVERFLOW));
  assert.equal(MERGED_OVERFLOW, rounds.at(-1)!.value);
  assert.equal(roundPasses, false);
});

test('agents and demo runs point at real results, and quote their sources', () => {
  const ids = new Set(results.map((r) => r.id));
  for (const a of agents) for (const id of a.results) assert.ok(ids.has(id), id);
  for (const r of runs) {
    assert.ok(ids.has(r.resultId), r.resultId);
    for (const s of r.sources) for (const q of s.quotes) assert.ok(read(s.path).includes(q), `"${q}" is not in ${s.path}`);
  }
});
