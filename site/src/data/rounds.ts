import type { Bar } from './results.ts';
/** Adaptec1 checkpoints, in order. Source: evidence/neo-chip-routing/adaptec1/ROUND8.md */
const rows: [string, number][] = [
  ['First attempt', 4741898], ['Targeted repair', 877748], ['Detours', 618336], ['Maze routing', 515742],
  ['Best of 4 layouts', 498086], ['Merge and repair', 430100], ['8 layouts', 277444], ['16 layouts', 249602], ['32 layouts', 230090],
];
export const rounds: Bar[] = rows.map(([label, value], i) => ({ label, value, shown: value.toLocaleString('en-US'), now: i === rows.length - 1 }));
