import { html, type Html } from '../lib/html.ts';
import { verdicts, type Bar, type Verdict } from '../data/results.ts';

const marks: Record<Verdict, Html> = {
  passed: html`<path d="M3.5 8.5l3 3 6-7"/>`,
  short: html`<path d="M4 4l8 8M12 4l-8 8"/>`,
  guided: html`<circle cx="8" cy="8" r="4.5"/><circle cx="8" cy="8" r="1"/>`,
  held: html`<path d="M3.5 8h9"/>`,
};
export const verdict = (v: Verdict): Html =>
  html`<span class="verdict" data-verdict="${v}"><svg viewBox="0 0 16 16" aria-hidden="true">${marks[v]}</svg>${verdicts[v].label}</span>`;

/** One measure, one row per value. The value is always printed, so nothing depends on hover or color. */
export function bars(caption: string, rows: Bar[], better: 'lower' | 'higher', max = Math.max(...rows.map((r) => r.value))): Html {
  return html`<table class="bars">
    <caption>${caption} <span>${better === 'lower' ? 'Lower is better' : 'Higher is better'}</span></caption>
    <tbody>${rows.map((r) => html`<tr class="${r.now ? 'is-now' : ''}">
      <th scope="row">${r.label}</th>
      <td class="bars-track"><i style="--v:${((r.value / (max || 1)) * 100).toFixed(2)}%"></i></td>
      <td class="bars-value">${r.shown}</td></tr>`)}</tbody>
  </table>`;
}
export const intro = (title: string, lead: string, extra?: Html): Html =>
  html`<div class="intro wrap"><h1>${title}</h1><p class="lead">${lead}</p>${extra}</div>`;
export const mark = html`<svg class="mark" viewBox="0 0 28 28" aria-hidden="true"><rect x="8" y="3" width="12" height="12" rx="2.5"/><path d="M11 15v4l-6 3v3M14 15v10M17 15v4l6 3v3"/></svg>`;
