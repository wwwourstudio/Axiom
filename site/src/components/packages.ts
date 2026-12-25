import { html, num, type Html } from '../lib/html.ts';
import { plans, sharing } from '../data/packages.ts';
import { bars } from './parts.ts';

const fan = (n: number): Html => html`<div class="fan" aria-hidden="true"><b></b><span>${Array.from({ length: n }, () => html`<i></i>`)}</span></div>`;
export const packages = (): Html => html`<div class="packages wrap" data-module="packages">
  <div class="plans">${plans.map((p, i) => html`<article class="plan">
    ${fan([1, 5, 10][i])}
    <h2>${p.name}</h2><p>${p.line}</p>
    <dl><dt>Size</dt><dd>${p.shape}</dd>
      <dt>Includes</dt><dd><ul>${p.includes.map((x) => html`<li>${x}</li>`)}</ul></dd>
      <dt>Suits</dt><dd>${p.useCase}</dd>
      <dt>Evidence so far</dt><dd>${p.evidence}</dd>
      <dt>Compute allowance</dt><dd>Not set</dd>
      <dt>Price</dt><dd>Not set</dd></dl>
    <button class="button" type="button" disabled>Not for sale yet</button>
  </article>`)}</div>
  <section class="split"><div><h2>Why one engine</h2><p>Ten workers can share one base and keep only a small adapter each. In a recorded test, that took 79% less storage for model weights than ten full copies.</p><p>The saving covers weights only. It says nothing about total memory or speed.</p></div>
  ${bars('Weight storage for ten workers, in bytes', [{ label: 'Ten full copies', value: sharing.separate, shown: num(sharing.separate) }, { label: 'One base, ten adapters', value: sharing.shared, shown: num(sharing.shared), now: true }], 'lower')}</section>
</div>`;
