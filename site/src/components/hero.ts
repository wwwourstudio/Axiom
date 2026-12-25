import { html, num, type Html } from '../lib/html.ts';
import { branches, START_OVERFLOW, MERGED_OVERFLOW } from '../data/branches.ts';
import { layout, traces } from '../lib/traces.ts';

const removed = branches.map((b) => START_OVERFLOW - b.total_overflow);
const W = 1440, H = 820;
const l = layout(W, H);

/** Still drawing, used until the shader starts and whenever it cannot. */
const still = html`<svg class="stage-still" viewBox="0 0 ${W} ${H}" preserveAspectRatio="none" aria-hidden="true">
  ${traces(removed, l).map((t) => html`<polyline points="${t.map((p) => `${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(' ')}"/>`)}
  <rect x="${l.core.x - l.coreSize / 2}" y="${l.core.y - l.coreSize / 2}" width="${l.coreSize}" height="${l.coreSize}" rx="16"/></svg>`;

export const hero = (): Html => html`<section class="hero" data-module="hero">
  <div class="hero-top"><div class="hero-copy">
    <h1>One engine. Specialized teams on demand.</h1>
    <p class="lead">Axiom splits a hard problem across focused workers, merges what they find, and has an independent checker grade the result.</p>
    <p class="actions"><a class="button primary" href="demo.html">Try Axiom</a><a class="button" href="benchmarks.html">See verified benchmarks</a></p>
  </div>
  <div class="stage" data-stage data-values="${removed.join(',')}" role="img" aria-label="Diagram of one core connected to 32 branches. Each bar shows how much overflow that branch removed from a chip layout. The figures are in the table that follows.">
    ${still}<canvas aria-hidden="true"></canvas>
    <div class="ports" aria-hidden="true">${branches.map((b) => html`<i data-branch="Branch ${b.branch + 1} removed ${num(START_OVERFLOW - b.total_overflow)}" style="--v:${(((START_OVERFLOW - b.total_overflow) / Math.max(...removed)) * 100).toFixed(1)}%"></i>`)}</div>
  </div></div>
  <div class="hero-key">
    <p data-readout data-default="Each bar is one of 32 branches from a real chip-routing run. Taller means more overflow removed.">Each bar is one of 32 branches from a real chip-routing run. Taller means more overflow removed.</p>
    <p>Merged, they cut overflow from ${num(START_OVERFLOW)} to <strong>${num(MERGED_OVERFLOW)}</strong>. Passing needs zero, so there is more to do.</p>
    <button class="button quiet" type="button" data-motion hidden>Pause motion</button>
    <details><summary>Show all 32 results</summary><div class="scroller" tabindex="0" role="region" aria-label="All 32 branch results"><table class="plain"><thead><tr><th scope="col">Branch</th><th scope="col">Overflow removed</th><th scope="col">Overflow left</th></tr></thead>
      <tbody>${branches.map((b) => html`<tr><th scope="row">${b.branch + 1}</th><td>${num(START_OVERFLOW - b.total_overflow)}</td><td>${num(b.total_overflow)}</td></tr>`)}</tbody></table></div></details>
  </div>
</section>`;
