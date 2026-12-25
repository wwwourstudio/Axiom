import test from 'node:test';
import assert from 'node:assert/strict';
import { layout, traces, type Point } from '../src/lib/traces.ts';
import { branches, START_OVERFLOW } from '../src/data/branches.ts';

const values = branches.map((b) => START_OVERFLOW - b.total_overflow);
const side = (a: Point, b: Point, c: Point) => Math.sign((b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x));
const cross = (a: Point, b: Point, c: Point, d: Point) => side(a, b, c) * side(a, b, d) < 0 && side(c, d, a) * side(c, d, b) < 0;

for (const [w, h] of [[320, 440], [390, 440], [768, 440], [1024, 700], [1440, 820], [2200, 900]]) test(`${w}x${h}: routes stay in bounds and never cross`, () => {
  const all = traces(values, layout(w, h));
  assert.equal(all.length, 32);
  for (const p of all.flat()) assert.ok(p.x >= 0 && p.x <= w && p.y >= 0 && p.y <= h, JSON.stringify(p));
  for (let i = 0; i < all.length; i++) for (let j = i + 1; j < all.length; j++)
    for (let a = 1; a < all[i].length; a++) for (let b = 1; b < all[j].length; b++)
      assert.ok(!cross(all[i][a - 1], all[i][a], all[j][b - 1], all[j][b]), `routes ${i} and ${j} cross`);
});
