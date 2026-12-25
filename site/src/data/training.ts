export interface LoopStep { name: string; does: string; example: string }
/** The worked example is the third unseen Mathlib exam: handoffs 0063 and 0064. */
export const loop: LoopStep[] = [
  { name: 'Lesson', does: 'Misses from the last exam decide what to practice next.', example: 'Five of the eleven missed problems were chosen.' },
  { name: 'Specialized attempts', does: 'Each skill gets its own set of varied practice problems.', example: 'Each of the five got 100 variants, all checked by Lean.' },
  { name: 'Notes', does: 'Attempts, failures and settings are written down and kept.', example: 'Handoffs 0063 and 0064 record what passed and what did not.' },
  { name: 'Verified retake', does: 'The whole exam is taken again with the learner frozen.', example: 'The score rose from 13 to 18 of 24.' },
  { name: 'Shared update', does: 'An update is adopted only if it beats the current version on fresh tests.', example: 'The JEPA teacher’s update lost to a simple rule, so it was not adopted.' },
];
export interface Curriculum { domain: string; state: 'Active record' | 'Experimental' | 'Planned'; now: string; next: string }
export const curricula: Curriculum[] = [
  { domain: 'Mathematics', state: 'Active record', now: 'Three unseen exams, plus drills on each miss', next: 'A new sealed exam at calculus and matrix level' },
  { domain: 'Software', state: 'Active record', now: '18 Rust task families', next: 'The five families still missed on new wording' },
  { domain: 'Chip routing', state: 'Active record', now: 'Two public benchmarks', next: 'Rerouting several crowded nets together' },
  { domain: 'Visual rendering', state: 'Experimental', now: 'Digit repair and small scene refinement', next: 'Beat the simpler method that has no diffusion step' },
  { domain: 'Interface design', state: 'Experimental', now: 'Module comparison and a screen predictor', next: 'New layouts, with neighbor fill as the bar' },
  { domain: 'Physics', state: 'Experimental', now: 'Simulated motion, cloth and collisions', next: 'Resumes after the mathematics gate' },
  { domain: 'Business, languages and cosmology', state: 'Planned', now: 'No results yet', next: 'Starts after earlier subjects qualify' },
];
export interface Checkpoint { name: string; kind: 'Original' | 'Trained' | 'Experimental'; size: string; standing: string; why: string }
export const checkpoints: Checkpoint[] = [
  { name: 'JEPA curriculum teacher', kind: 'Original', size: '262 parameters', standing: 'Kept as the baseline', why: 'Later candidates are measured against it.' },
  { name: 'Divisibility policy', kind: 'Trained', size: '102 parameters', standing: 'Passed a narrow exam', why: '25 of 25 with no teacher help.' },
  { name: 'Teacher outcome predictor', kind: 'Experimental', size: '150 parameters', standing: 'Not promoted', why: 'A simple drill rule predicted outcomes better.' },
  { name: 'Routing move ranker', kind: 'Experimental', size: '737 parameters', standing: 'Not promoted', why: 'Lost a live run to the fixed rule.' },
  { name: 'Screen predictor', kind: 'Experimental', size: '21,028 parameters', standing: 'Not promoted', why: 'Neighbor fill had a lower error.' },
  { name: 'Image refiner, second version', kind: 'Experimental', size: '448 parameters', standing: 'Not promoted', why: 'A model with no diffusion step was better.' },
];
