import { html, type Html } from '../lib/html.ts';
import { mark } from './parts.ts';
export const nav = [
  ['demo.html', 'Demo'], ['agents.html', 'Agents'], ['packages.html', 'Packages'],
  ['benchmarks.html', 'Benchmarks'], ['training.html', 'Training'], ['workspace.html', 'Workspace'],
] as const;
export const header = (current: string): Html => html`<header class="site-header" data-module="header">
  <a class="brand" href="index.html" ${current === 'index.html' ? html`aria-current="page"` : ''}>${mark}<span>Axiom</span></a>
  <button class="nav-toggle" type="button" aria-expanded="false" aria-controls="site-nav" hidden>Menu</button>
  <nav id="site-nav" aria-label="Main"><ul>${nav.map(([href, label]) => html`<li><a href="${href}" ${href === current ? html`aria-current="page"` : ''}>${label}</a></li>`)}</ul></nav>
</header>`;
