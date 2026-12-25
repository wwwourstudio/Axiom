import { readFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import type { Page } from 'playwright';

/** Frozen checks. Changing this file changes the exam, so do that only by hand and never during a run. */
export const suiteVersion = 1;
export const widths = [320, 768, 1280] as const;
const axe = readFileSync(createRequire(import.meta.url).resolve('axe-core/axe.min.js'), 'utf8');

export interface Metrics { failures: string[]; height: number; measureError: number }

/** Judges the element matching `scope` (or the whole page) at the page's current size. */
export async function inspect(page: Page, scope: string): Promise<Metrics> {
  if (!(await page.evaluate(() => 'axe' in window))) await page.evaluate(axe);
  return page.evaluate(async (sel) => {
    const root = document.querySelector<HTMLElement>(sel)!;
    const failures = new Set<string>();
    const seen = (e: Element) => (e as HTMLElement).checkVisibility({ visibilityProperty: true }) && !e.closest('.visually-hidden, .skip');
    if (document.documentElement.scrollWidth > innerWidth) failures.add('page scrolls sideways');
    for (const e of root.querySelectorAll<HTMLElement>('a, button, summary, input')) {
      if (!seen(e)) continue;
      const box = (e.matches('.switch input') ? e.parentElement! : e).getBoundingClientRect();
      if (box.height < (e.matches('a') ? 24 : 44)) failures.add(`small target: ${e.textContent?.trim().slice(0, 40) || e.tagName}`);
      if (box.right > innerWidth + 1 && !e.closest('.scroller, .rail')) failures.add('control off screen');
    }
    // Catches text that a clipping parent would hide from the page width above.
    for (const e of root.querySelectorAll<HTMLElement>('h1, h2, h3, h4, p, li, dd')) {
      if (!seen(e) || e.closest('.scroller, .rail')) continue;
      const range = document.createRange(); range.selectNodeContents(e);
      if ([...range.getClientRects()].some((r) => r.width > 0 && r.right > innerWidth + 1)) failures.add(`text cut off: ${e.textContent?.trim().slice(0, 40)}`);
    }
    let error = 0, weight = 0;
    for (const e of root.querySelectorAll<HTMLElement>('p, li, dd, td, th, caption')) {
      if (!seen(e) || !e.textContent?.trim()) continue;
      const style = getComputedStyle(e);
      if (parseFloat(style.fontSize) < 14) failures.add('text under 14px');
      if (e.tagName === 'P' && e.textContent.length > 90) {
        const range = document.createRange(); range.selectNodeContents(e);
        const lines = new Map<number, number>();
        for (const r of range.getClientRects()) { const k = Math.round(r.bottom / 12); lines.set(k, (lines.get(k) ?? 0) + r.width); }
        if (lines.size < 2) continue;
        const total = [...lines.values()].reduce((a, b) => a + b, 0);
        const perLine = Math.max(...lines.values()) / (total / e.textContent.length);
        if (perLine > 90) failures.add('lines over 90 characters');
        const ideal = innerWidth < 600 ? 40 : 65;
        error += Math.abs(perLine - ideal) * e.textContent.length; weight += e.textContent.length;
      }
    }
    // @ts-expect-error axe is added to the page above
    const report = await window.axe.run(root, { runOnly: ['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa', 'wcag22aa'] });
    for (const v of report.violations) failures.add(`accessibility: ${v.id}`);
    return { failures: [...failures], height: Math.round(root.getBoundingClientRect().height), measureError: weight ? error / weight : 0 };
  }, scope);
}

/** Limits on what one page may download, how large it is and how far it shifts while loading. */
export const budget = { bytes: 220_000, elements: 1500, shift: 0.1 } as const;
export async function loadFailures(page: Page): Promise<string[]> {
  const m = await page.evaluate(async () => {
    const shift = await new Promise<number>((done) => {
      let sum = 0;
      new PerformanceObserver((list) => { for (const e of list.getEntries()) sum += (e as PerformanceEntry & { value: number }).value; }).observe({ type: 'layout-shift', buffered: true });
      setTimeout(() => done(sum), 150);
    });
    const entries = [...performance.getEntriesByType('navigation'), ...performance.getEntriesByType('resource')] as PerformanceResourceTiming[];
    return { bytes: entries.reduce((n, e) => n + e.decodedBodySize, 0), elements: document.querySelectorAll('*').length, shift };
  });
  return (['bytes', 'elements', 'shift'] as const).filter((k) => m[k] > budget[k]).map((k) => `performance: ${k} over ${budget[k]}`);
}

/** Puts keyboard focus on the first controls and confirms that a focus ring is drawn. */
export async function focusShows(page: Page): Promise<boolean> {
  for (let i = 0; i < 6; i++) {
    await page.keyboard.press('Tab');
    const ok = await page.evaluate(() => { const e = document.activeElement!; const s = getComputedStyle(e.matches('.picks input') ? e.nextElementSibling! : e); return e !== document.body && s.outlineStyle !== 'none' && parseFloat(s.outlineWidth) >= 2; });
    if (!ok) return false;
  }
  return true;
}
