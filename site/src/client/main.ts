import { stage } from './stage.ts';
import { demo } from './demo.ts';
import { lab } from './lab.ts';
import { workspace } from './workspace.ts';

const toggle = document.querySelector<HTMLButtonElement>('.nav-toggle')!;
const nav = document.querySelector<HTMLElement>('#site-nav')!;
document.documentElement.classList.add('js');
toggle.hidden = false;
const open = (on: boolean) => { toggle.setAttribute('aria-expanded', String(on)); nav.classList.toggle('is-open', on); };
toggle.addEventListener('click', () => open(toggle.getAttribute('aria-expanded') !== 'true'));
addEventListener('keydown', (e) => { if (e.key === 'Escape' && nav.classList.contains('is-open')) { open(false); toggle.focus(); } });

const on = (sel: string, fn: (el: HTMLElement) => void) => { const el = document.querySelector<HTMLElement>(sel); if (el) fn(el); };
on('[data-stage]', stage);
on('[data-demo]', demo);
on('[data-lab]', lab);
on('[data-workspace]', workspace);
