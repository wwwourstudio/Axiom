import { html, type Html } from '../lib/html.ts';
import { agents } from '../data/agents.ts';
import { byId } from '../data/results.ts';
import { verdict } from './parts.ts';

export const catalog = (): Html => html`<div class="catalog wrap" data-module="catalog">${agents.map((a) => html`<article class="agent" id="${a.id}">
  <header><h2>${a.name}</h2><p>${a.does}</p></header>
  <div class="agent-body">
    <div><h3>Shown in the record</h3><ul>${a.shown.map((s) => html`<li>${s}</li>`)}</ul></div>
    <div><h3>Supported tasks</h3><ul>${a.supported.map((s) => html`<li>${s}</li>`)}</ul></div>
    <div><h3>Tools it needs</h3><p>${a.tools}</p></div>
    <div><h3>Resources</h3><p>${a.resources}</p></div>
    <div class="agent-limit"><h3>Limits</h3><p>${a.limits}</p></div>
  </div>
  <ul class="agent-results">${a.results.map((id) => html`<li><a href="benchmarks.html#${id}">${byId(id).title}</a>${verdict(byId(id).verdict)}</li>`)}</ul>
</article>`)}</div>`;

export const agentRows = (): Html => html`<ul class="agent-rows">${agents.map((a) => html`<li><h3><a href="agents.html#${a.id}">${a.name}</a></h3><p>${a.shown[0]}.</p>${verdict(byId(a.results[0]).verdict)}</li>`)}</ul>`;
