import { sample } from '../data/workspace.ts';
export function workspace(root: HTMLElement): void {
  const live = root.querySelector<HTMLElement>('[data-live]')!;
  const switches = [...root.querySelectorAll<HTMLInputElement>('.switch input')];
  const actions = root.querySelector<HTMLElement>('[data-request-actions]')!;
  const state = { decision: 'waiting' };
  actions.hidden = false;
  const setState = (sel: string, text: string) => { const e = root.querySelector<HTMLElement>(`${sel} .state`)!; e.textContent = text; e.dataset.state = text; };
  actions.addEventListener('click', (e) => {
    const choice = (e.target as HTMLElement).closest<HTMLElement>('[data-decide]')?.dataset.decide;
    if (!choice) return;
    const yes = choice === 'approve';
    state.decision = yes ? 'allowed once' : 'declined';
    const h = root.querySelector<HTMLElement>('#request-h')!;
    h.textContent = yes ? 'Allowed once' : 'Declined';
    root.querySelector('[data-request-text]')!.textContent = yes ? 'Rust helper can read those 4 files for this job. It will ask again next time.' : 'Rust helper did not get access. Its job is stopped.';
    root.querySelector<HTMLElement>('[data-request]')!.dataset.request = state.decision;
    actions.hidden = true;
    setState('[data-job="J-103"]', yes ? 'Running' : 'Stopped');
    setState('[data-agent="code"]', yes ? 'Running' : 'Idle');
    h.tabIndex = -1; h.focus();
  });
  switches.forEach((s) => { s.disabled = false; s.addEventListener('change', () => { live.textContent = `${s.parentElement!.textContent!.trim()}: ${s.checked ? 'allowed' : 'not allowed'}`; }); });
  const exporter = root.querySelector<HTMLButtonElement>('[data-export]')!;
  exporter.hidden = false;
  exporter.addEventListener('click', () => {
    const data = { sampleData: true, ...sample, request: { ...sample.request, decision: state.decision }, permissions: switches.map((s) => ({ id: s.name, on: s.checked })) };
    const url = URL.createObjectURL(new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' }));
    const a = Object.assign(document.createElement('a'), { href: url, download: 'axiom-sample-project.json' });
    a.click();
    setTimeout(() => URL.revokeObjectURL(url), 1000);
    live.textContent = 'Project exported';
  });
}
