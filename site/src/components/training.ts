import { html, type Html } from '../lib/html.ts';
import { loop, curricula, checkpoints } from '../data/training.ts';
import { byId } from '../data/results.ts';
import { bars } from './parts.ts';

export const loopDiagram = (): Html => html`<ol class="loop">${loop.map((s) => html`<li><h3>${s.name}</h3><p>${s.does}</p><p class="loop-example">${s.example}</p></li>`)}</ol>`;
export const training = (): Html => {
  const exams = byId('unseen-math');
  return html`<div class="training wrap" data-module="training">
  <section><h2>The learning loop</h2><p class="lead">Each step is shown with what happened on the third unseen mathematics exam.</p>${loopDiagram()}</section>
  <section class="split"><div><h2>New exams are the real test</h2><p>Retaking a known exam shows memory. A new exam shows whether anything transferred. These are first-try scores on three exams the learner had never seen.</p><p>${exams.limit}</p></div>${bars(exams.measure, exams.bars, 'higher', 24)}</section>
  <section><h2>Curricula by domain</h2><div class="scroller" tabindex="0" role="region" aria-label="Curricula by domain"><table class="plain"><thead><tr><th scope="col">Domain</th><th scope="col">Status</th><th scope="col">So far</th><th scope="col">Next</th></tr></thead><tbody>${curricula.map((c) => html`<tr><th scope="row">${c.domain}</th><td><span class="tag" data-kind="${c.state}">${c.state}</span></td><td>${c.now}</td><td>${c.next}</td></tr>`)}</tbody></table></div></section>
  <section><h2>Checkpoints</h2><p class="lead">Original models are kept so any change can be undone. Experimental ones are saved but not used.</p>
    <div class="checkpoints">${(['Original', 'Trained', 'Experimental'] as const).map((k) => html`<section data-kind="${k}"><h3>${k}</h3><ul>${checkpoints.filter((c) => c.kind === k).map((c) => html`<li><h4>${c.name}</h4><p>${c.standing}. ${c.why}</p><p class="size">${c.size}</p></li>`)}</ul></section>`)}</div></section>
</div>`;
};
