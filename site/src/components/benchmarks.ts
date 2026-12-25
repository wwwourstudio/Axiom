import { html, type Html } from '../lib/html.ts';
import { results, verdicts, domains, type Result, type Verdict } from '../data/results.ts';
import { bars, verdict } from './parts.ts';

/** Evidence as it stood when these figures were transcribed. */
export const EVIDENCE_COMMIT = '81c7a7f96f8573791bfb306829ec2b9456476911';
const link = (path: string) => `https://github.com/wwwourstudio/Axiom/blob/${EVIDENCE_COMMIT}/${path}`;

export const card = (r: Result, level: 2 | 3 = 2): Html => html`<article class="result" id="${r.id}" data-domain="${r.domain}" data-verdict="${r.verdict}">
  <header>${verdict(r.verdict)}<span class="domain">${domains[r.domain]}</span></header>
  ${level === 2 ? html`<h2>${r.title}</h2>` : html`<h3>${r.title}</h3>`}
  <p>${r.summary}</p>
  ${bars(r.measure, r.bars, r.better, r.max)}
  <dl><dt>Hardware</dt><dd>${r.hardware}</dd><dt>Checked by</dt><dd>${r.check}</dd><dt>Limit</dt><dd>${r.limit}</dd></dl>
  <details><summary>Training notes and sources</summary><ul>${r.notes.map((n) => html`<li>${n}</li>`)}</ul>
    <p>Source files, for people with access to the Axiom repository:</p><ul class="sources">${r.sources.map((s) => html`<li><a href="${link(s.path)}">${s.path.split('/').slice(-2).join('/')}</a></li>`)}</ul></details>
</article>`;

const filter = (name: string, legend: string, options: [string, string][]): Html => html`<fieldset class="picks"><legend>${legend}</legend>
  ${[['all', 'All'], ...options].map(([v, label], i) => html`<label><input type="radio" name="${name}" value="${v}" ${i === 0 ? html`checked` : ''}><span>${label}</span></label>`)}</fieldset>`;

export const benchmarks = (): Html => html`<div class="lab wrap" data-module="benchmarks" data-lab>
  <dl class="verdict-key">${(Object.keys(verdicts) as Verdict[]).map((v) => html`<div><dt>${verdict(v)}</dt><dd>${verdicts[v].meaning}</dd></div>`)}</dl>
  <form class="filters" data-filters hidden>${filter('verdict', 'Outcome', Object.entries(verdicts).map(([k, v]) => [k, v.label]))}${filter('domain', 'Domain', Object.entries(domains))}</form>
  <p class="count" role="status" data-count>${results.length} results</p>
  <p class="empty" data-empty hidden>No result matches both filters. <button class="button" type="button" data-clear>Show all results</button></p>
  <div class="results">${results.map((r) => card(r))}</div>
</div>`;
