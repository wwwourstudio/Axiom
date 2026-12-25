import type { Domain } from './results.ts';
export interface Agent {
  id: string; name: string; domain: Domain; does: string; shown: string[]; supported: string[];
  tools: string; resources: string; limits: string; results: string[];
}
export const agents: Agent[] = [
  {
    id: 'math', name: 'Mathematical verification', domain: 'math',
    does: 'Chooses proof steps and submits them to Lean, which accepts or rejects each one.',
    shown: ['Solved 25 of 25 divisibility problems with no teacher help', 'Reached 13 of 24 on its best unseen mixed exam'],
    supported: ['Divisibility statements in Lean', 'Short proofs that fit its fixed set of steps'],
    tools: 'Lean 4.37.0-rc2 with Mathlib', resources: 'Runs on a CPU. A Lean check can need more than 1 GB of memory.',
    limits: 'Struggles when familiar rules must be combined in a new way. No general theorem proving.', results: ['divisibility', 'unseen-math', 'bertrand', 'teacher'],
  },
  {
    id: 'code', name: 'Software engineering', domain: 'code',
    does: 'Reads a task and picks the Rust routine that solves it. The compiler then runs it.',
    shown: ['Solved 13 of 18 freshly worded task families', 'Kept 22 of 22 tasks after a full course of lessons'],
    supported: ['Matching a described task to one of 18 known routines'],
    tools: 'Rust 1.85.1 compiler', resources: 'Not recorded.',
    limits: 'Every routine was written by a teacher. It cannot write or edit code of its own.', results: ['rust-fresh', 'rust-retake'],
  },
  {
    id: 'interface', name: 'Interface design', domain: 'interface',
    does: 'Compares versions of a page module against fixed layout and accessibility checks.',
    shown: ['Found a version of a test module that passed all ten checks at every size'],
    supported: ['Choosing among preset style variations of one module'],
    tools: 'Playwright with Chromium', resources: 'Ran on an Apple M1 iMac.',
    limits: 'The comparison is scripted. The trained screen predictor lost to a simpler method and is not in use.', results: ['ui-tournament', 'ui-predictor'],
  },
  {
    id: 'visual', name: 'Visual rendering', domain: 'visual',
    does: 'Restores missing parts of small images and refines rough ones.',
    shown: ['Repaired masked digits it had never trained on', 'Gained 5.8 points by adding one specialist per pixel'],
    supported: ['8 by 8 pixel handwriting repair', '32 by 32 pixel scene refinement, as an experiment'],
    tools: 'NumPy for repair, Apple Metal for refinement', resources: 'The refinement experiment used an Apple M1 GPU.',
    limits: 'Very small images only. No photographs and no general image generation.', results: ['digits', 'pixel-teams', 'diffusion'],
  },
  {
    id: 'chip', name: 'Chip routing', domain: 'chip',
    does: 'Connects every net on a chip grid, then reroutes the crowded areas.',
    shown: ['Cut overflow by 95% on a published benchmark', 'Connected all 136,120 nets of a 2025 contest tile'],
    supported: ['Global routing for two public benchmarks'],
    tools: 'C++ search code and the official contest evaluators', resources: 'The 2025 tile routed in 7.46 seconds on an Apple M1.',
    limits: 'No layout has passed the zero-overflow test. No timing, power or manufacturing checks.', results: ['adaptec1', 'mempool', 'route-head'],
  },
];
