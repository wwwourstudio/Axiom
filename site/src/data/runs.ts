import { branches, START_OVERFLOW, MERGED_OVERFLOW } from './branches.ts';
import type { Bar } from './results.ts';
import { num } from '../lib/html.ts';

export interface Unit { label: string; detail: string; state: 'done' | 'missed' | 'chosen' }
export interface Stage { name: string; kind: 'recorded' | 'illustration'; heading: string; body: string; facts?: [string, string][]; units?: Unit[]; bars?: Bar[]; better?: 'lower' | 'higher'; outcome?: 'pass' | 'fail' }
export interface Run {
  id: string; title: string; problem: string; keywords: string[]; resultId: string; stages: Stage[];
  sources: { path: string; quotes: string[] }[];
}
const best = branches.reduce((a, b) => (b.total_overflow < a.total_overflow ? b : a));
const lab = 'evidence/neo-research-frontiers/';

const rust: [string, boolean][] = [
  ['Unique values', true], ['Frequency', false], ['Runner-up', true], ['Even sum', false], ['Median', true], ['Reverse', true],
  ['Palindrome', true], ['Shortest path', true], ['Fibonacci', true], ['Merge', true], ['Dependency order', true], ['Balanced brackets', true],
  ['Recent-use cache', true], ['Longest substring', false], ['Two-sum', false], ['Run-length', true], ['Intervals', true], ['Edit distance', false],
];
const proof = ['Lower bound', 'Positivity', 'Unused factors', 'Range', 'Filter', 'Partition', 'Small primes, one', 'Small primes, count', 'Small primes, product', 'Large primes, one', 'Large primes, product', 'Upper bound', 'Large numbers', 'Full theorem'];
const screens: [string, string | null][] = [
  ['Responsive only', 'contrast'], ['Compact controls', 'target size'], ['No focus ring', 'focus'], ['Auto-height status', 'stable layout'], ['Rigid row', 'overflow'],
  ['Spacious', null], ['Compact', null], ['Stacked actions', null], ['Dark palette', null], ['Larger type', null],
];

export const runs: Run[] = [
  {
    id: 'routing', title: 'Route a crowded chip', resultId: 'adaptec1',
    problem: 'Connect 219,794 nets on a chip grid without overfilling any edge.',
    keywords: ['chip', 'route', 'routing', 'net', 'nets', 'wire', 'wires', 'circuit', 'layout', 'congestion', 'overflow', 'board', 'pcb', 'asic', 'grid'],
    stages: [
      { name: 'Plan', kind: 'recorded', heading: 'Start from the best layout so far', body: `Round 8 began with a verified layout at ${num(START_OVERFLOW)} overflow and a budget of 8 million scored moves. A person set this plan. JEPA did not.`,
        facts: [['Nets to connect', '219,794'], ['Overflow at the start', num(START_OVERFLOW)], ['Moves to score', '8 million'], ['Overflow needed to pass', '0']] },
      { name: 'Roles', kind: 'illustration', heading: 'Four search styles, dealt across 32 branches', body: 'We show each branch as a worker. In the real run they were 32 copies of one search program with different settings, not separate AI agents.' },
      { name: 'Modules', kind: 'recorded', heading: 'Each branch improves its own copy', body: `Every branch spent 240,000 moves on a full layout. Branch ${best.branch + 1} did best, at ${num(best.total_overflow)}.`,
        units: branches.map((b) => ({ label: String(b.branch + 1), detail: `${num(b.total_overflow)} overflow`, state: b === best ? 'chosen' : 'done' })) },
      { name: 'Result', kind: 'recorded', heading: 'The best changes merge into one layout', body: 'Compatible moves from other branches were added to the winner, then refined.', better: 'lower',
        bars: [{ label: 'Start of round', value: START_OVERFLOW, shown: num(START_OVERFLOW) }, { label: 'Best single branch', value: best.total_overflow, shown: num(best.total_overflow) }, { label: 'Merged layout', value: MERGED_OVERFLOW, shown: num(MERGED_OVERFLOW), now: true }] },
      { name: 'Check', kind: 'recorded', outcome: 'fail', heading: 'Every net connects, but the layout does not pass', body: 'The official evaluator confirmed the score and a second check found no disconnected nets. Passing needs zero overflow, so this result stands as a miss.',
        facts: [['Disconnected nets', '0'], ['Overflow left', num(MERGED_OVERFLOW)], ['Crowded edges', '45,246'], ['Overflow needed to pass', '0']] },
    ],
    sources: [{ path: 'evidence/neo-chip-routing/adaptec1/ROUND8.md', quotes: ['Each branch spent 240,000 exact evaluations', 'not 32 operating-system processes or trained agents', '230,090', 'eight million scored proposals', '45,246 overloaded edges'] }],
  },
  {
    id: 'proof', title: 'Prove a theorem', resultId: 'bertrand',
    problem: 'Prove that there is always a prime between any number and its double.',
    keywords: ['prove', 'proof', 'theorem', 'lemma', 'prime', 'primes', 'math', 'mathematics', 'lean', 'number', 'algebra', 'equation', 'divisible', 'verify', 'logic'],
    stages: [
      { name: 'Plan', kind: 'recorded', heading: 'Follow the published proof, one part at a time', body: 'The route was adapted from an existing proof in Mathlib. A programmed controller split the final step into 14 smaller parts. JEPA did not plan it.',
        facts: [['Goal', 'One theorem'], ['Parts in the final step', '14'], ['Route', 'Adapted from a published proof'], ['Checker', 'Lean 4.37.0-rc2']] },
      { name: 'Roles', kind: 'illustration', heading: 'One team per part', body: 'We show a team on each part. In the record, teams are scheduled copies of one small proof model, and the controller supplied the step templates.' },
      { name: 'Modules', kind: 'recorded', heading: 'Lean checks every part separately', body: 'A part that depends on another waits until the earlier one is verified.', units: proof.map((label) => ({ label, detail: 'Accepted by Lean', state: 'done' })) },
      { name: 'Result', kind: 'recorded', heading: 'All 14 parts join into the full theorem', body: 'The standalone file compiles from scratch in 20.58 seconds.', better: 'higher', bars: [{ label: 'Parts verified', value: 14, shown: '14 of 14', now: true }] },
      { name: 'Check', kind: 'recorded', outcome: 'pass', heading: 'Lean accepts the whole proof', body: 'It uses only the three standard axioms. The proof is correct, but it was guided, so it does not count as an independent pass.',
        facts: [['Unproved gaps', 'None'], ['Added axioms', 'None'], ['Compile time', '20.58 seconds'], ['Independent of a teacher', 'No']] },
    ],
    sources: [{ path: 'handoffs/0069-neo-bertrand-complete.md', quotes: ['20.58 s wall', 'Q24 14/14', 'no sorryAx, no custom axioms', 'Lean 4.37.0-rc2', 'adapted from the published Mathlib Bertrand.lean proof'] }, { path: 'handoffs/0068-neo-atomic-dependency-teams.md', quotes: ['The controller supplies decompositions and proof-action templates', 'programmed coordinator'] }],
  },
  {
    id: 'code', title: 'Solve a coding task', resultId: 'rust-fresh',
    problem: 'Read 18 freshly worded tasks and pick working Rust code for each.',
    keywords: ['code', 'coding', 'rust', 'program', 'function', 'algorithm', 'sort', 'array', 'string', 'software', 'bug', 'script', 'app', 'compile', 'graph', 'cache'],
    stages: [
      { name: 'Plan', kind: 'recorded', heading: 'Freeze the learner, then change the wording', body: 'Both the untrained and trained selectors faced the same new questions and inputs. No practice or repairs were allowed during the test.',
        facts: [['Task families', '18'], ['Routines to choose from', '18'], ['Repairs allowed', 'None'], ['Checker', 'Rust 1.85.1']] },
      { name: 'Roles', kind: 'illustration', heading: 'One worker per task family', body: 'We show 18 workers. The real run used one small selector that answered 18 questions in turn.' },
      { name: 'Modules', kind: 'recorded', heading: 'Thirteen families solved, five missed', body: 'A miss means it picked the wrong routine.', units: rust.map(([label, ok]) => ({ label, detail: ok ? 'Solved' : 'Missed', state: ok ? 'done' : 'missed' })) },
      { name: 'Result', kind: 'recorded', heading: 'Practice added six families', body: 'The selector solved 7 before its lessons and 13 after.', better: 'higher', bars: [{ label: 'Before practice', value: 7, shown: '7 of 18' }, { label: 'After practice', value: 13, shown: '13 of 18', now: true }] },
      { name: 'Check', kind: 'recorded', outcome: 'fail', heading: 'The compiler confirms 13 of 18', body: 'Every chosen routine was compiled and run by Rust 1.85.1. Five wrong answers mean it is not reliable enough to use alone.',
        facts: [['Solved', '13'], ['Missed', '5']] },
    ],
    sources: [{ path: lab + 'rust-fresh-transfer/README.md', quotes: ['Baseline 7/18, trained 13/18', 'No training or repairs during evaluation', 'rustc 1.85.1', 'final 18-action pooled'] }],
  },
  {
    id: 'screen', title: 'Fix a web page module', resultId: 'ui-tournament',
    problem: 'Repair a panel that overflows on phones and is hard to read.',
    keywords: ['web', 'website', 'page', 'design', 'interface', 'ui', 'screen', 'mobile', 'button', 'layout', 'accessible', 'accessibility', 'css', 'form', 'panel', 'landing'],
    stages: [
      { name: 'Plan', kind: 'recorded', heading: 'Fix the checks before making candidates', body: 'Ten checks were set in advance, including contrast, focus, target size, overflow and keyboard use. A script ran the comparison. JEPA did not.',
        facts: [['Candidates', '10'], ['Checks', '10'], ['Screen widths', '320, 768 and 1280 pixels'], ['Content', 'Short and long']] },
      { name: 'Roles', kind: 'illustration', heading: 'Ten designers, one panel', body: 'We show a designer per candidate. In the record, candidates are preset style variations written in advance.' },
      { name: 'Modules', kind: 'recorded', heading: 'Five candidates pass every check', body: 'Each version ran at three widths with short and long content.', units: screens.map(([label, miss], i) => ({ label, detail: miss ? `Failed on ${miss}` : 'Passed all ten', state: miss ? 'missed' : i === 6 ? 'chosen' : 'done' })) },
      { name: 'Result', kind: 'recorded', heading: 'The compact version wins', body: 'It was the shortest on a phone among the versions that passed.', better: 'lower', bars: [{ label: 'Baseline overflow', value: 221, shown: '221 px' }, { label: 'Winner overflow', value: 0, shown: '0 px', now: true }] },
      { name: 'Check', kind: 'recorded', outcome: 'pass', heading: 'The winner passes all ten checks', body: 'This covers the fixed checks only. It is not a formal accessibility audit, and people should still judge how it looks.',
        facts: [['Lowest text contrast', '7.456 to 1'], ['Smallest control', '44 pixels'], ['Sideways overflow', '0 pixels']] },
    ],
    sources: [{ path: lab + 'ui-module-tournament/README.md', quotes: ['5/10 all passed', '221 → 0px', 'widths 320/768/1280', '1.756 → 7.456', '35 → 44px'] }, { path: lab + 'ui-module-tournament/readout.json', quotes: ['Accessible compact'] }],
  },
];
