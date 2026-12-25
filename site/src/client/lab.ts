export function lab(root: HTMLElement): void {
  const form = root.querySelector<HTMLFormElement>('[data-filters]')!;
  const cards = [...root.querySelectorAll<HTMLElement>('.result')];
  const count = root.querySelector<HTMLElement>('[data-count]')!;
  const empty = root.querySelector<HTMLElement>('[data-empty]')!;
  form.hidden = false;
  const apply = () => {
    const d = new FormData(form);
    const ok = (k: string, v?: string) => d.get(k) === 'all' || d.get(k) === v;
    cards.forEach((c) => (c.hidden = !(ok('verdict', c.dataset.verdict) && ok('domain', c.dataset.domain))));
    const n = cards.filter((c) => !c.hidden).length;
    count.textContent = n === 1 ? '1 result' : `${n} results`;
    empty.hidden = n > 0;
  };
  form.addEventListener('change', apply);
  root.querySelector('[data-clear]')!.addEventListener('click', () => { form.reset(); apply(); form.querySelector('input')!.focus(); });
  const jump = () => {
    const card = cards.find((c) => c.id === location.hash.slice(1));
    if (!card) return;
    if (card.hidden) { form.reset(); apply(); }
    card.scrollIntoView();
  };
  addEventListener('hashchange', jump);
  apply(); // Browsers can restore earlier radio choices on reload.
  jump();
}
