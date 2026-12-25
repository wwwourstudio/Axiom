/** Settings a candidate may change. Everything else about a module is fixed. */
export interface Settings { pad: number; gap: number; measure: number; lead: number }
export const moduleNames = ['header', 'hero', 'demo', 'catalog', 'packages', 'benchmarks', 'training', 'footer'] as const;
export type ModuleName = (typeof moduleNames)[number];
export interface Champion { version: number; modules: Record<ModuleName, Settings> }

/** Page used to judge each module. */
export const pageFor: Record<ModuleName, string> = { header: 'index.html', hero: 'index.html', demo: 'demo.html', catalog: 'agents.html', packages: 'packages.html', benchmarks: 'benchmarks.html', training: 'training.html', footer: 'index.html' };

const limits: Record<keyof Settings, [number, number]> = { pad: [0.6, 1.6], gap: [0.7, 1.5], measure: [44, 76], lead: [1, 1.4] };
const clamp = (k: keyof Settings, v: number) => Number(Math.min(limits[k][1], Math.max(limits[k][0], v)).toFixed(3));
export const settingsCss = (s: Settings): string => `--m-pad:${s.pad};--m-gap:${s.gap};--m-measure:${s.measure}ch;--m-lead:${s.lead}rem`;
export const championCss = (c: Champion): string => moduleNames.map((m) => `[data-module=${m}]{${settingsCss(c.modules[m])}}`).join('');

/** Small repeatable random generator, so a run can be replayed from its seed. */
export function random(seed: number): () => number {
  let a = seed >>> 0;
  return () => { a = (a + 0x6d2b79f5) >>> 0; let t = Math.imul(a ^ (a >>> 15), 1 | a); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296; };
}
export function candidatesFor(base: Settings, seed: number, count = 10): Settings[] {
  const r = random(seed), vary = (k: keyof Settings, by: number) => clamp(k, base[k] + (r() * 2 - 1) * by);
  return Array.from({ length: count }, () => ({ pad: vary('pad', 0.35), gap: vary('gap', 0.3), measure: vary('measure', 12), lead: vary('lead', 0.15) }));
}
