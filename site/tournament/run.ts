/**
 * Design tournament: ten candidates per module, one assembled challenger, one champion.
 * Coordinated by this script, not by a trained model. It never commits, pushes or deploys.
 *
 *   npm run tournament                      one run
 *   npm run tournament -- --seed 7          repeat a run
 *   npm run tournament -- --every 30        repeat every 30 minutes until stopped
 */
import { mkdtempSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parseArgs } from 'node:util';
import type { Browser, Page } from 'playwright';
import { build } from '../build.ts';
import { serve } from '../server.ts';
import { launch } from './browser.ts';
import { pages } from '../src/pages/index.ts';
import { candidatesFor, moduleNames, pageFor, settingsCss, type Champion, type Settings, type ModuleName } from './candidates.ts';
import { budget, focusShows, inspect, loadFailures, suiteVersion, widths } from './checks.ts';
import { beats, combine, type Score } from './judge.ts';
import { load, promote, saveRun } from './store.ts';

const dir = fileURLToPath(new URL('.', import.meta.url));

async function open(browser: Browser, url: string, width: number, onError = () => {}): Promise<Page> {
  const page = await browser.newPage({ viewport: { width, height: 900 }, reducedMotion: 'reduce' });
  page.on('pageerror', onError);
  await page.goto(url);
  await page.evaluate(() => document.fonts.ready);
  return page;
}

/** Scores every candidate for one module, reusing one loaded page per width. */
async function judgeModule(browser: Browser, url: string, name: ModuleName, options: Settings[]): Promise<Score[]> {
  const byWidth = await Promise.all(widths.map(async (w) => {
    const page = await open(browser, `${url}/${pageFor[name]}`, w);
    const out: Score[] = [];
    for (const o of options) {
      await page.evaluate(([n, css]) => { document.querySelector<HTMLElement>(`[data-module="${n}"]`)!.style.cssText = css; }, [name, settingsCss(o)]);
      out.push(await inspect(page, `[data-module="${name}"]`));
    }
    await page.close();
    return out;
  }));
  return options.map((_, i) => combine(byWidth.map((s) => s[i])));
}

/** Scores a fully built site on every page. */
async function judgeSite(browser: Browser, url: string): Promise<Score> {
  const scores = await Promise.all(widths.map(async (w) => {
    const out: Score[] = [];
    for (const p of pages) {
      const errors: string[] = [];
      const page = await open(browser, `${url}/${p.file}`, w, () => errors.push('script error'));
      const load = await loadFailures(page);
      const s = await inspect(page, 'body');
      if (w === 1280 && !(await focusShows(page))) s.failures.push('focus ring missing');
      s.failures.push(...load, ...errors);
      out.push({ ...s, failures: s.failures.map((f) => `${p.file} at ${w}px: ${f}`) });
      await page.close();
    }
    return combine(out);
  }));
  return combine(scores);
}

export async function tournament(seed: number): Promise<{ promoted: boolean; reason: string; path: string }> {
  const started = new Date();
  const champion = load(dir);
  const out = mkdtempSync(join(tmpdir(), 'axiom-tournament-'));
  const challengerDir = mkdtempSync(join(tmpdir(), 'axiom-challenger-'));
  let browser: Browser | undefined;
  const servers: { close(): void }[] = [];
  try {
    await build(out, champion);
    const served = await serve(out);
    servers.push(served.server);
    browser = await launch();
    const modules: Record<string, unknown> = {};
    const next = structuredClone(champion.modules);
    const lines: string[] = [];
    await Promise.all(moduleNames.map(async (name, m) => {
      const options = candidatesFor(champion.modules[name], seed * 100 + m);
      const [base, ...scores] = await judgeModule(browser!, served.url, name, [champion.modules[name], ...options]);
      const judged = options.map((settings, i) => ({ id: i + 1, settings, ...scores[i], ...beats(scores[i], base) }));
      const best = judged.filter((c) => c.wins).sort((a, b) => a.height / base.height + a.measureError / (base.measureError || 1) - (b.height / base.height + b.measureError / (base.measureError || 1)))[0];
      if (best) next[name] = best.settings;
      modules[name] = { champion: { settings: champion.modules[name], ...base }, candidates: judged, chosen: best?.id ?? null };
      lines[m] = `- **${name}**: ${best ? `candidate ${best.id}. ${best.reason}.` : 'no candidate beat the champion.'} ${judged.filter((c) => c.failures.length).length} of 10 failed checks.`;
    }));
    const challenger: Champion = { version: champion.version + 1, modules: next };
    await build(challengerDir, challenger);
    const assembled = await serve(challengerDir);
    servers.push(assembled.server);
    const [before, after] = await Promise.all([judgeSite(browser, served.url), judgeSite(browser, assembled.url)]);
    const verdict = beats(after, before);
    const id = `${started.toISOString().replace(/[:.]/g, '-')}-seed-${seed}`;
    const kept = verdict.wins ? promote(dir, next) : champion;
    const path = saveRun(dir, id, { seed, suiteVersion, budget, started, seconds: (Date.now() - started.getTime()) / 1000, coordinator: 'script', modules, site: { champion: before, challenger: after, challengerModules: next, ...verdict } },
      `# Tournament run, seed ${seed}\n\nCoordinated by a script. Candidates are small changes to spacing, line length and text size, not designs by a trained model.\n\n**${verdict.wins ? `Promoted as version ${kept.version}` : `Version ${champion.version} stays`}.** ${verdict.reason}.\n\n${lines.join('\n')}\n\nThe checks do not measure how the design looks. A person should review any promotion before it is merged.\n`);
    return { promoted: verdict.wins, reason: verdict.reason, path };
  } finally {
    await browser?.close();
    for (const s of servers) s.close();
    for (const d of [out, challengerDir]) rmSync(d, { recursive: true, force: true });
  }
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const { values } = parseArgs({ options: { seed: { type: 'string' }, every: { type: 'string' } } });
  const every = values.every === undefined ? 0 : Number(values.every);
  let seed = values.seed === undefined ? Math.floor(Date.now() / 1000) % 1_000_000 : Number(values.seed);
  if (!Number.isInteger(seed) || seed < 0) throw new Error('--seed needs a whole number.');
  if (values.every !== undefined && !(every >= 5)) throw new Error('--every needs at least 5 minutes.');
  do {
    const next = Date.now() + every * 60_000;
    const r = await tournament(seed++);
    console.log(`${r.promoted ? 'Promoted' : 'Champion kept'}. ${r.reason}.\nNotes: ${r.path}`);
    if (every) await new Promise((ok) => setTimeout(ok, Math.max(0, next - Date.now())));
  } while (every);
}
