import { html, type Html } from '../lib/html.ts';
import { mark } from './parts.ts';
import { nav } from './header.ts';
export const footer = (): Html => html`<footer class="site-footer" data-module="footer"><div class="wrap">
  <p class="brand">${mark}<span>Axiom</span></p>
  <p>Axiom is experimental research software. It is not for sale, and none of these results is a promise about how it would perform on your work.</p>
  <nav aria-label="Footer"><ul>${nav.map(([href, label]) => html`<li><a href="${href}">${label}</a></li>`)}</ul></nav>
</div></footer>`;
