import { html, type Html } from '../lib/html.ts';
import { runs, type Stage } from '../data/runs.ts';
import { bars } from './parts.ts';

const stage = (s: Stage, i: number, run: string): Html => html`<section class="step" data-step="${i}" id="${run}-${i}" aria-labelledby="${run}-${i}-h">
  <p class="step-meta"><span>${s.name}</span><span class="tag" data-kind="${s.kind}">${s.kind === 'recorded' ? 'Recorded' : 'Illustration'}</span></p>
  <h3 id="${run}-${i}-h" tabindex="-1">${s.heading}</h3>
  <p>${s.body}</p>
  ${s.facts && html`<dl class="facts">${s.facts.map(([k, v]) => html`<div><dt>${k}</dt><dd>${v}</dd></div>`)}</dl>`}
  ${s.name === 'Roles' && html`<div class="fanout" aria-hidden="true"><b></b>${Array.from({ length: 8 }, () => html`<i></i>`)}</div>`}
  ${s.units && html`<ul class="units" data-count="${s.units.length}">${s.units.map((u) => html`<li data-state="${u.state}"><b>${u.label}</b><span>${u.detail}</span></li>`)}</ul>`}
  ${s.bars && bars(s.heading, s.bars, s.better ?? 'lower', s.bars.length === 1 ? s.bars[0].value : run === 'code' ? 18 : undefined)}
  ${s.outcome && html`<p class="outcome" data-outcome="${s.outcome}">${s.outcome === 'pass' ? 'The check passed' : 'The check did not pass'}</p>`}
</section>`;

export const demo = (): Html => html`<section class="demo wrap" data-module="demo" data-demo>
  <form class="ask" data-ask hidden>
    <label for="problem">Describe a problem</label>
    <div class="ask-row"><input id="problem" name="problem" type="text" maxlength="300" autocomplete="off" placeholder="Prove a fact about prime numbers"><button class="button primary" type="submit">Find a recorded run</button></div>
    <p class="hint">No live engine is connected to this page. We match your words to the closest recorded run. Nothing you type leaves your browser.</p>
    <p class="reply" role="status" data-reply></p>
  </form>
  <fieldset class="picks" data-picks hidden><legend>Or pick a recorded run</legend>${runs.map((r, i) => html`<label><input type="radio" name="run" value="${r.id}" ${i === 0 ? html`checked` : ''}><span>${r.title}</span></label>`)}</fieldset>
  ${runs.map((r) => html`<article class="run" data-run="${r.id}" data-keywords="${r.keywords.join(' ')}">
    <header><h2>${r.title}</h2><p>${r.problem}</p></header>
    <ol class="rail" data-rail hidden>${r.stages.map((s, i) => html`<li><button type="button" data-go="${i}">${s.name}</button></li>`)}</ol>
    <div class="steps">${r.stages.map((s, i) => stage(s, i, r.id))}</div>
    <p class="run-nav"><button class="button" type="button" data-prev hidden>Back</button><button class="button primary" type="button" data-next hidden>Next step</button><a class="text-link" href="benchmarks.html#${r.resultId}">Open the full result</a></p>
  </article>`)}
</section>`;
