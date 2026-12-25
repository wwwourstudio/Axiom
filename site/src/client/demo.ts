import { matchRun } from './match.ts';
export function demo(root: HTMLElement): void {
  const runs = [...root.querySelectorAll<HTMLElement>('[data-run]')];
  const radios = [...root.querySelectorAll<HTMLInputElement>('input[name=run]')];
  const reply = root.querySelector<HTMLElement>('[data-reply]')!;
  root.querySelectorAll<HTMLElement>('[data-ask],[data-picks],[data-rail],[data-next]').forEach((e) => (e.hidden = false));
  root.classList.add('is-live');

  const go = (run: HTMLElement, to: number, focus = false) => {
    const steps = [...run.querySelectorAll<HTMLElement>('.step')];
    const at = Math.max(0, Math.min(steps.length - 1, to));
    run.dataset.at = String(at);
    steps.forEach((s, i) => (s.hidden = i !== at));
    run.querySelectorAll<HTMLButtonElement>('[data-go]').forEach((b, i) => {
      b.toggleAttribute('data-done', i < at);
      if (i === at) b.setAttribute('aria-current', 'step'); else b.removeAttribute('aria-current');
    });
    run.querySelector<HTMLElement>('[data-prev]')!.hidden = at === 0;
    run.querySelector<HTMLElement>('[data-next]')!.textContent = at === steps.length - 1 ? 'Start again' : 'Next step';
    if (focus) steps[at].querySelector<HTMLElement>('h3')!.focus({ preventScroll: true });
  };
  const show = (id: string) => {
    runs.forEach((r) => (r.hidden = r.dataset.run !== id));
    radios.forEach((r) => (r.checked = r.value === id));
    go(runs.find((r) => r.dataset.run === id)!, 0);
  };
  radios.forEach((r) => r.addEventListener('change', () => { reply.textContent = ''; show(r.value); }));
  runs.forEach((run) => run.addEventListener('click', (e) => {
    const b = (e.target as HTMLElement).closest('button');
    if (!b) return;
    const at = Number(run.dataset.at), last = run.querySelectorAll('.step').length - 1;
    if (b.dataset.go) go(run, Number(b.dataset.go), true);
    else if ('prev' in b.dataset) go(run, at - 1, true);
    else if ('next' in b.dataset) go(run, at === last ? 0 : at + 1, true);
  }));
  root.querySelector('form')!.addEventListener('submit', (e) => {
    e.preventDefault();
    const text = root.querySelector<HTMLInputElement>('#problem')!.value.trim();
    if (!text) { reply.textContent = 'Type a few words about the problem first.'; return; }
    const id = matchRun(text, runs.map((r) => ({ id: r.dataset.run!, keywords: r.dataset.keywords!.split(' ') })));
    if (!id) { reply.textContent = 'No recorded run is close to that. Pick one from the list to see how a run works.'; return; }
    show(id);
    reply.textContent = `Closest recorded run: ${runs.find((r) => r.dataset.run === id)!.querySelector('h2')!.textContent}. It is a past run, not an answer to your problem.`;
  });
  const wanted = location.hash.slice(1);
  show(runs.some((r) => r.dataset.run === wanted) ? wanted : runs[0].dataset.run!);
}
