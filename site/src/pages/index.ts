import { html, type Html } from '../lib/html.ts';
import { hero } from '../components/hero.ts';
import { demo } from '../components/demo.ts';
import { catalog, agentRows } from '../components/catalog.ts';
import { packages } from '../components/packages.ts';
import { benchmarks, card } from '../components/benchmarks.ts';
import { training, loopDiagram } from '../components/training.ts';
import { workspace } from '../components/workspace.ts';
import { bars, intro } from '../components/parts.ts';
import { rounds } from '../data/rounds.ts';
import { byId } from '../data/results.ts';

export interface Page { file: string; title: string; description: string; body: () => Html }

const home = (): Html => html`${hero()}
<section class="wrap split band"><div><h2>Watch one problem shrink</h2><p>Nine checkpoints on a published chip benchmark. Each one starts from the last verified layout and keeps only changes that improve the official score.</p><p>Overflow is down 95%. The layout still fails, because passing means none at all.</p><p><a class="text-link" href="demo.html">Step through the last round</a></p></div>${bars('Total overflow at each checkpoint', rounds, 'lower')}</section>
<section class="wrap band"><h2>Five specialists, each with a record</h2>${agentRows()}</section>
<section class="wrap band"><div class="band-head"><h2>The misses stay on the page</h2><p>Every result shows how it was checked and whether it held up. These are three of the fourteen.</p></div><div class="results">${['divisibility', 'rust-fresh', 'route-head'].map((id) => card(byId(id), 3))}</div><p><a class="text-link" href="benchmarks.html">See all fourteen results</a></p></section>
<section class="wrap band"><div class="band-head"><h2>How it learns</h2><p>Practice only counts when a frozen learner passes a retake that something else grades.</p></div>${loopDiagram()}<p><a class="text-link" href="training.html">Visit the training center</a></p></section>`;

export const pages: Page[] = [
  { file: 'index.html', title: 'Axiom: one engine, specialized teams on demand', description: 'Axiom splits hard problems across focused workers and has an independent checker grade the result.', body: home },
  { file: 'demo.html', title: 'Demo | Axiom', description: 'Step through recorded Axiom runs, from plan to independent check.', body: () => html`${intro('Watch a run, step by step', 'Pick a problem to see how it was planned, split up, solved and checked. Recorded steps come from real runs. Illustrations show how the pieces fit together.')}${demo()}` },
  { file: 'agents.html', title: 'Agents | Axiom', description: 'Five Axiom specialists, with demonstrated skills, tools and limits.', body: () => html`${intro('Specialists and their limits', 'Each one does a narrow job. Here is what it has shown, what it needs and where it stops.')}${catalog()}` },
  { file: 'packages.html', title: 'Packages | Axiom', description: 'How one Axiom engine could scale from a single worker to a team.', body: () => html`${intro('From one worker to a team', 'Three ways to use the same engine. None is on sale: prices and compute allowances wait until real plans are approved.')}${packages()}` },
  { file: 'benchmarks.html', title: 'Benchmarks | Axiom', description: 'Before and after scores for every published Axiom experiment, including misses.', body: () => html`${intro('Benchmark laboratory', 'Before and after scores from fourteen experiments. A good score here is evidence about one test, not a guarantee for real work.')}${benchmarks()}` },
  { file: 'training.html', title: 'Training center | Axiom', description: 'How Axiom learns from lessons, notes and verified retakes.', body: () => html`${intro('Training center', 'What Axiom is learning, how each lesson is tested and which versions are in use.')}${training()}` },
  { file: 'workspace.html', title: 'Workspace preview | Axiom', description: 'A preview of the private Axiom workspace, using sample data.', body: () => html`${intro('Your workspace', 'One place for your agents, their jobs and what they are allowed to do.')}${workspace()}` },
];
