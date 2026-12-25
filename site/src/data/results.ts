export type Verdict = 'passed' | 'short' | 'guided' | 'held';
export type Domain = 'math' | 'code' | 'interface' | 'visual' | 'chip';

export const verdicts: Record<Verdict, { label: string; meaning: string }> = {
  passed: { label: 'Passed', meaning: 'Met the check it was held to. The claim is only as wide as that check.' },
  short: { label: 'Fell short', meaning: 'Improved or was measured, but missed the bar it was held to.' },
  guided: { label: 'Teacher-guided', meaning: 'Checked and correct, but a person or a script supplied key steps.' },
  held: { label: 'Not promoted', meaning: 'Learned something, but lost to a simpler method, so it was not adopted.' },
};
export const domains: Record<Domain, string> = {
  math: 'Mathematics', code: 'Software', interface: 'Interface design', visual: 'Visual rendering', chip: 'Chip routing',
};

export interface Bar { label: string; value: number; shown: string; now?: boolean }
export interface Result {
  id: string; title: string; domain: Domain; verdict: Verdict; summary: string;
  measure: string; better: 'lower' | 'higher'; bars: Bar[]; max?: number;
  hardware: string; check: string; notes: string[]; limit: string;
  /** Strings that must appear in the named repository file, checked by test/evidence.test.ts. */
  sources: { path: string; quotes: string[] }[];
}

const NR = 'Not recorded';
const M1 = 'Apple M1 Mac';
const chip = 'evidence/neo-chip-routing/';
const lab = 'evidence/neo-research-frontiers/';

export const results: Result[] = [
  {
    id: 'adaptec1', title: 'Routing a published chip benchmark', domain: 'chip', verdict: 'short',
    summary: 'Nine checkpoints cut overflow by 95%. The layout still needs zero overflow to pass, and it has 230,090.',
    measure: 'Total overflow', better: 'lower',
    bars: [{ label: 'First attempt', value: 4741898, shown: '4,741,898' }, { label: 'After 19 million scored proposals', value: 230090, shown: '230,090', now: true }],
    hardware: NR, check: 'Official ISPD 2008 evaluator, plus a separate check that all 219,794 nets are connected.',
    notes: ['Blind doubling of the search is running out: the share of accepted pair moves fell from 14.40% to 1.46%.', 'Five fresh starts and their combination reached 242,060, which did not beat the incumbent.', 'The next idea is to reroute several congested nets together.'],
    limit: 'Global routing only. No detailed routing, timing or manufacturing check was run.',
    sources: [{ path: chip + 'adaptec1/ROUND8.md', quotes: ['4,741,898', '230,090', '19,000,000 candidate evaluations', '95.15%', '14.40%', '1.46%', 'fails the zero-overflow acceptance criterion'] }, { path: chip + 'adaptec1/FRESH-TOURNAMENT.md', quotes: ['242,060', '219,794 nets'] }],
  },
  {
    id: 'mempool', title: 'Routing a 2025 contest tile', domain: 'chip', verdict: 'short',
    summary: 'Congestion fell 12% with every net connected. It is 9.29% above the lowest published result, and timing and power were never run.',
    measure: 'Official congestion cost', better: 'lower',
    bars: [{ label: 'First full route', value: 3094132.628, shown: '3,094,133' }, { label: 'Best verified route', value: 2708496.8563, shown: '2,708,497', now: true }],
    hardware: M1, check: 'Organizer evaluator: 0 open and 0 incomplete nets out of 136,120.',
    notes: ['Exact scoring of each change lowered congestion before any learned ranking was tried.', 'The winning route used a fixed rule, not the trained model.'],
    limit: 'One visible contest case. It says nothing about overall contest rank.',
    sources: [{ path: chip + 'ispd2025-mempool-tile/README.md', quotes: ['3,094,132.6280', '136,120 nets', 'Apple M1'] }, { path: chip + 'ispd2025-mempool-tile/RANKED-AB.md', quotes: ['2,708,496.8563', '9.29% above RL-Route', 'timing/power/overall rank and detailed DRC remain untested'] }],
  },
  {
    id: 'route-head', title: 'A learned ranker for routing moves', domain: 'chip', verdict: 'held',
    summary: 'A 737-parameter model beat random choice on a live run but lost to the existing fixed rule.',
    measure: 'Official congestion cost after 256 nets', better: 'lower',
    bars: [{ label: 'Random order', value: 2726337.4705, shown: '2,726,337' }, { label: 'Existing fixed rule', value: 2708496.8563, shown: '2,708,497' }, { label: 'Trained model', value: 2721884.8785, shown: '2,721,885', now: true }],
    hardware: M1, check: 'Same starting route, same candidates and same budget for every arm.',
    notes: ['A better offline score did not carry over to the live run.', 'The next version needs wider spatial context and a new held-out test.'],
    limit: 'The scores sit close together, so the bars look nearly equal. Read the numbers.',
    sources: [{ path: chip + 'ispd2025-mempool-tile/RANKED-AB.md', quotes: ['737-parameter', '2,726,337.4705', '2,708,496.8563', '2,721,884.8785', '256 nets', '**not promoted**'] }],
  },
  {
    id: 'divisibility', title: 'Divisibility proofs, chosen by the learner', domain: 'math', verdict: 'passed',
    summary: 'A frozen, learned policy wrote 25 of 25 proofs that Lean accepted, with no teacher help during the exam.',
    measure: 'Problems solved', better: 'higher', max: 25,
    bars: [{ label: 'New divisibility problems and one earlier miss', value: 25, shown: '25 of 25', now: true }],
    hardware: 'CPU, under 0.1 seconds', check: 'Native Lean checked each proof. No weights changed during the test.',
    notes: ['It trained on 100 retired, verified practice proofs.', 'The policy has 102 learned parameters.'],
    limit: 'One narrow family of problems. It is not a general reasoner.',
    sources: [{ path: 'QUALIFICATION_STATUS.md', quotes: ['accepted 25/25', '102 learned parameters', '100 retired, independently verified practice proofs', 'CPU took under 0.1s', 'not a general reasoner'] }],
  },
  {
    id: 'unseen-math', title: 'Three unseen mathematics exams', domain: 'math', verdict: 'short',
    summary: 'First-try scores rose from 6 to 13 of 24 across three new exams. None of them is mastery.',
    measure: 'Problems solved on first sight', better: 'higher', max: 24,
    bars: [{ label: 'First new exam', value: 6, shown: '6 of 24' }, { label: 'Second new exam', value: 10, shown: '10 of 24' }, { label: 'Third new exam', value: 13, shown: '13 of 24', now: true }],
    hardware: NR, check: 'Frozen learner, native Lean, and a verified answer key the learner never saw.',
    notes: ['Practice moved the third exam from 13 to 18 on a retake.', 'Skills passed in isolation did not always transfer to the full exam.'],
    limit: 'The three exams differ in content, so the rise is not a controlled comparison.',
    sources: [{ path: 'handoffs/0058-fresh-mathlib-gate-6-of-24.md', quotes: ['New test 6/24'] }, { path: 'handoffs/0060-new-mathlib-test-10-of-24.md', quotes: ['10/24'] }, { path: 'handoffs/0063-second-exam-mastery-third-unseen-13-of-24.md', quotes: ['13/24', 'not matched causal claim'] }, { path: 'handoffs/0064-third-fresh-set-retake-18-of-24.md', quotes: ['Whole retake 18/24'] }],
  },
  {
    id: 'bertrand', title: "Bertrand's postulate, rebuilt in Lean", domain: 'math', verdict: 'guided',
    summary: 'The full theorem compiles from a standalone file. The route was adapted from the published proof.',
    measure: 'Parts of the final step verified', better: 'higher', max: 14,
    bars: [{ label: 'Final step', value: 14, shown: '14 of 14', now: true }],
    hardware: NR, check: 'Fresh native Lean compile using only the three standard axioms.',
    notes: ['A controller split hard steps into small parts that Lean could check one by one.', 'Earlier source files were lost and had to be rebuilt.'],
    limit: 'A known theorem, not a new result and not evidence of independent reasoning.',
    sources: [{ path: 'handoffs/0069-neo-bertrand-complete.md', quotes: ['Q24 14/14', 'no custom axioms', 'reference-assisted decomposition', 'This is not a novel result'] }],
  },
  {
    id: 'rust-fresh', title: 'Choosing Rust routines for new wording', domain: 'code', verdict: 'short',
    summary: 'After practice, the selector solved 13 of 18 freshly worded tasks, up from 7.',
    measure: 'Task families solved', better: 'higher', max: 18,
    bars: [{ label: 'Before practice', value: 7, shown: '7 of 18' }, { label: 'After practice', value: 13, shown: '13 of 18', now: true }],
    hardware: NR, check: 'The Rust 1.85.1 compiler ran every chosen routine on new inputs.',
    notes: ['Five families were still missed: frequency, even sum, longest substring, two-sum and edit distance.', 'Two of those had been learned earlier, so new wording still trips it.'],
    limit: 'It selects from routines a teacher wrote. It does not write free-form code.',
    sources: [{ path: lab + 'rust-fresh-transfer/README.md', quotes: ['Baseline 7/18, trained 13/18', 'frequency, even sum, longest substring, two-sum, edit distance', 'rustc 1.85.1', 'teacher-authored routine grammar'] }],
  },
  {
    id: 'rust-retake', title: 'Rust exams, retaken after lessons', domain: 'code', verdict: 'guided',
    summary: 'The hard exam started at 4 of 12. After targeted lessons, the combined retake scored 22 of 22.',
    measure: 'Tasks solved, as a share of each exam', better: 'higher', max: 100,
    bars: [{ label: 'Hard exam, first attempt', value: 33.3, shown: '4 of 12' }, { label: 'Combined retake', value: 100, shown: '22 of 22', now: true }],
    hardware: NR, check: 'Native Rust 1.85.1 compile and run.',
    notes: ['Learning eight new skills broke three older ones, which needed 300 contrast examples to repair.'],
    limit: 'A retake of known questions. It shows retention, not new ability.',
    sources: [{ path: lab + 'rust-hard-curriculum-1200/README.md', quotes: ['Hard frozen baseline 4/12', '22/22 across original and hard exam', 'not evidence for unseen algorithms', 'initial replay 19/22'] }],
  },
  {
    id: 'ui-tournament', title: 'Ten designs for one interface module', domain: 'interface', verdict: 'passed',
    summary: 'Five of ten candidates passed every check. The winner removed 221 pixels of sideways overflow.',
    measure: 'Worst sideways overflow, in pixels', better: 'lower',
    bars: [{ label: 'Baseline', value: 221, shown: '221 px' }, { label: 'Winner', value: 0, shown: '0 px', now: true }],
    hardware: 'Apple M1 iMac', check: 'Ten checks at three screen widths, covering contrast, focus, target size and keyboard use.',
    notes: ['The baseline was made poor on purpose, so the gap overstates the gain.', 'Winners were taller than the baseline because readable text needs room.'],
    limit: 'Preset style variations, not designs by a trained model. Not a formal accessibility audit.',
    sources: [{ path: lab + 'ui-module-tournament/README.md', quotes: ['221 → 0px', '5/10 all passed', 'intentionally poor baseline', 'ten gate outcomes each', 'not a trained JEPA instance', 'This is not WCAG certification', 'M1 iMac'] }],
  },
  {
    id: 'ui-predictor', title: 'Predicting hidden parts of a screen', domain: 'interface', verdict: 'held',
    summary: 'Training cut the error by 95%, but filling gaps from neighboring patches was still better.',
    measure: 'Error on unseen layouts', better: 'lower',
    bars: [{ label: 'Before training', value: 0.257893, shown: '0.2579' }, { label: 'Simple neighbor fill', value: 0.011037, shown: '0.0110' }, { label: 'Trained model', value: 0.012781, shown: '0.0128', now: true }],
    hardware: 'Apple M1 CPU', check: '320 held-out screens from two layout types it never trained on.',
    notes: ['The next version should start from the neighbor-fill method and learn only the difference.'],
    limit: 'Small synthetic screens. It does not judge real websites.',
    sources: [{ path: lab + 'original-interface-vision/README.md', quotes: ['.257893', '.012781', '.011037', 'improves 95.0%', '**Do not promote**', '320 frozen holdout'] }],
  },
  {
    id: 'digits', title: 'Restoring masked handwriting', domain: 'visual', verdict: 'passed',
    summary: 'On digits it never trained on, overlap with the true shape was 0.70, against 0.51 for a linear baseline.',
    measure: 'Overlap with the original (1 is perfect)', better: 'higher', max: 1,
    bars: [{ label: 'Linear baseline', value: 0.5113, shown: '0.51' }, { label: 'Trained model', value: 0.6976, shown: '0.70', now: true }],
    hardware: NR, check: 'Fixed split of 1,797 real samples, with 88 images of 8s and 9s never seen in training.',
    notes: ['On clean, unmasked digits the linear baseline did better, so the gain is specific to repair.'],
    limit: 'Tiny 8 by 8 pixel images. Not photographs.',
    sources: [{ path: lab + 'vision-handwriting/README.md', quotes: ['.6976 vs .5113', '1797 samples', '88 digits 8/9', 'Clean intact PCA has higher overlap'] }],
  },
  {
    id: 'pixel-teams', title: 'One small specialist per pixel', domain: 'visual', verdict: 'passed',
    summary: 'With 70% of the image missing, 64 pixel specialists raised overlap from 67.4% to 73.2%.',
    measure: 'Overlap with the original', better: 'higher', max: 100,
    bars: [{ label: 'Shared model alone', value: 67.4, shown: '67.4%' }, { label: 'With pixel specialists', value: 73.2, shown: '73.2%', now: true }],
    hardware: NR, check: 'Compared with the same shared model, with visible pixels preserved in both.',
    notes: ['For one large missing block, specialists working alone did slightly better than the combined version.'],
    limit: 'Synthetic masks on small handwriting. The specialists are prediction heads, not agents.',
    sources: [{ path: lab + 'vision-pixel-teams/README.md', quotes: ['IoU 67.4→73.2%', '64 independent per-pixel', 'not high resolution photographs', 'independent pixel heads 74.3% vs hybrid 73.1'] }],
  },
  {
    id: 'diffusion', title: 'Refining small images on the GPU', domain: 'visual', verdict: 'held',
    summary: 'The second version beat the first by 26%. A model with no diffusion step was better than both.',
    measure: 'Error on 24 new scenes', better: 'lower',
    bars: [{ label: 'First version', value: 0.0274072, shown: '0.0274' }, { label: 'No diffusion', value: 0.0189909, shown: '0.0190' }, { label: 'Second version', value: 0.0203277, shown: '0.0203', now: true }],
    hardware: 'Apple M1 GPU', check: 'Both versions ran on the same new scenes and noise.',
    notes: ['The first version lost to its own rough guide image, which led to the redesign.', 'The simpler model stays as the bar for the next attempt.'],
    limit: '32 by 32 pixel scenes. Not photo-quality generation.',
    sources: [{ path: lab + 'conditional-diffusion-m1-v2/README.md', quotes: ['0.0274072', '0.0203277', '0.0189909', '25.83% better than frozen v1', '32×32'] }],
  },
  {
    id: 'teacher', title: 'Predicting whether a lesson will work', domain: 'math', verdict: 'held',
    summary: 'The JEPA teacher learned to predict outcomes better, but a simple drill rule was still more accurate.',
    measure: 'Prediction error on held-out problems', better: 'lower',
    bars: [{ label: 'Simple drill rule', value: 0.015873, shown: '0.016' }, { label: 'JEPA candidate', value: 0.052002, shown: '0.052', now: true }],
    hardware: NR, check: '63 held-out transitions, split by problem.',
    notes: ['It was adapted from 360 measured attempts.', 'It did beat the rule at predicting the learner’s next state.'],
    limit: 'No evidence yet that the teacher’s choices cause better learning.',
    sources: [{ path: 'handoffs/0063-second-exam-mastery-third-unseen-13-of-24.md', quotes: ['.052002 candidate vs .015873', '360 measured transitions', '63 held-out', '.033238 candidate vs .050391 simple rule', 'not promoted'] }],
  },
];
export const byId = (id: string): Result => {
  const r = results.find((x) => x.id === id);
  if (!r) throw new Error(`Unknown result: ${id}`);
  return r;
};
