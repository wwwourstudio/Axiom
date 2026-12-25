import { html, type Html } from '../lib/html.ts';
import { sample } from '../data/workspace.ts';
import { verdict } from './parts.ts';

export const workspace = (): Html => html`<div class="workspace wrap" data-module="workspace" data-workspace>
  <p class="notice"><strong>Preview with sample data.</strong> There are no accounts yet. Changes stay on this page and reset when you reload.</p>
  <section class="request" data-request aria-labelledby="request-h"><div><h2 id="request-h">Needs your approval</h2><p data-request-text>${sample.request.agent} ${sample.request.ask}. ${sample.request.boundary}</p></div>
    <p class="actions" data-request-actions hidden><button class="button primary" type="button" data-decide="approve">Allow once</button><button class="button" type="button" data-decide="decline">Decline</button></p></section>
  <p class="visually-hidden" role="status" data-live></p>
  <div class="ws-grid">
    <section class="ws-jobs"><h2>Jobs</h2><ul>${sample.jobs.map((j) => html`<li data-job="${j.id}"><div><h3>${j.name}</h3><p>${j.agent}</p></div><p class="state" data-state="${j.state}">${j.state}</p><progress max="${j.total}" value="${j.done}" aria-label="${j.name}">${j.done} of ${j.total}</progress><p class="job-count">${j.done} of ${j.total}</p></li>`)}</ul></section>
    <section class="ws-budget"><h2>Compute budget</h2><p class="figure">${sample.budget.used} <span>of ${sample.budget.limit} hours used</span></p><progress max="${sample.budget.limit}" value="${sample.budget.used}" aria-label="Compute hours used">${sample.budget.used} of ${sample.budget.limit}</progress><ul>${sample.budget.byAgent.map(([n, h]) => html`<li><span>${n}</span><span>${h} hours</span></li>`)}</ul><p>Jobs pause at the limit. Only you can raise it.</p></section>
    <section class="ws-agents"><h2>Private agents</h2><ul>${sample.agents.map((a) => html`<li data-agent="${a.id}"><div><h3>${a.name}</h3><p>${a.role}. ${a.task}.</p></div><p class="state" data-state="${a.state}">${a.state}</p></li>`)}</ul></section>
    <section class="ws-permissions"><h2>Permissions</h2><p>These apply to every agent in this project.</p>${sample.permissions.map((p) => html`<label class="switch"><input type="checkbox" role="switch" name="${p.id}" ${p.on ? html`checked` : ''} disabled><span>${p.label}</span></label>`)}</section>
    <section class="ws-results"><h2>Results</h2><ul>${sample.results.map((r) => html`<li><div><h3>${r.name}</h3><p>${r.note}</p></div>${verdict(r.verdict)}</li>`)}</ul></section>
    <section class="ws-notes"><h2>Project notes</h2><ul>${sample.notes.map((n) => html`<li><h3>${n.title}</h3><p>${n.body}</p></li>`)}</ul></section>
    <section class="ws-export"><h2>Export</h2><p>Download the sample agents, jobs, results, notes and permissions as one file.</p><button class="button" type="button" data-export hidden>Export project</button></section>
  </div>
</div>`;
