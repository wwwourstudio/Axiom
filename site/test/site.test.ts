import test, { before, after } from 'node:test';
import assert from 'node:assert/strict';
import { fileURLToPath } from 'node:url';
import { readFileSync } from 'node:fs';
import type { Browser, Page, BrowserContextOptions } from 'playwright';
import { serve } from '../server.ts';
import { launch } from '../tournament/browser.ts';
import { focusShows, inspect, loadFailures, widths } from '../tournament/checks.ts';
import { pages } from '../src/pages/index.ts';

let browser: Browser, url: string, stop: () => void;
before(async () => {
  const s = await serve(fileURLToPath(new URL('../dist', import.meta.url)));
  url = s.url; stop = () => s.server.close();
  browser = await launch();
});
after(async () => { await browser.close(); stop(); });
const visit = async (file: string, width = 1280, options: BrowserContextOptions = {}): Promise<Page> => {
  const page = await browser.newPage({ viewport: { width, height: 900 }, ...options });
  page.on('pageerror', (e) => assert.fail(e.message));
  await page.goto(`${url}/${file}`);
  return page;
};

test('pages', { concurrency: 4 }, async (t) => {
  await Promise.all(pages.flatMap((p) => widths.map((w) => t.test(`${p.file} at ${w}px passes the frozen checks`, async () => {
    const page = await visit(p.file, w);
    assert.deepEqual(await loadFailures(page), []);
    assert.deepEqual((await inspect(page, 'body')).failures, []);
    if (w === 1280) assert.ok(await focusShows(page), 'focus ring');
    await page.close();
  }))));
  await Promise.all(pages.map((p) => t.test(`${p.file} is readable without JavaScript`, async () => {
    const page = await visit(p.file, 320, { javaScriptEnabled: false });
    assert.ok(await page.locator('h1').isVisible());
    assert.ok(await page.locator('#site-nav').isVisible());
    if (p.file === 'demo.html') assert.equal(await page.locator('.step:visible').count(), 20);
    if (p.file === 'benchmarks.html') assert.equal(await page.locator('.result:visible').count(), 14);
    await page.close();
  })));
});

test('internal links and anchors all resolve', async () => {
  const ids = new Map<string, Set<string>>(), links: string[] = [];
  for (const p of pages) {
    const text = readFileSync(new URL(`../dist/${p.file}`, import.meta.url), 'utf8');
    const found = [...text.matchAll(/\sid="([^"]+)"/g)].map((m) => m[1]);
    assert.equal(new Set(found).size, found.length, `duplicate id in ${p.file}`);
    ids.set(p.file, new Set(found));
    links.push(...[...text.matchAll(/<a [^>]*href="([^"]+)"/g)].map((m) => (m[1].startsWith('#') ? p.file + m[1] : m[1])));
  }
  for (const l of links.filter((x) => !x.startsWith('https:'))) {
    const [file, hash] = l.split('#');
    assert.ok(ids.has(file), l);
    if (hash) assert.ok(ids.get(file)!.has(hash), l);
  }
});

test('demo: match, miss, empty input, stepping and restart', async () => {
  const page = await visit('demo.html');
  const ask = async (text: string) => { await page.fill('#problem', text); await page.keyboard.press('Enter'); return page.locator('[data-reply]').textContent(); };
  assert.match((await ask('Is there a prime proof?'))!, /Prove a theorem.*not an answer/);
  assert.ok(await page.locator('[data-run=proof]').isVisible());
  assert.match((await ask('cook a lasagna'))!, /No recorded run/);
  assert.match((await ask('   '))!, /Type a few words/);
  const next = page.locator('[data-run=proof] [data-next]');
  for (const h of ['One team per part', 'Lean checks every part separately', 'All 14 parts join', 'Lean accepts the whole proof']) { await next.click(); assert.match((await page.locator('.step:visible h3').textContent())!, new RegExp(h)); }
  assert.equal(await next.textContent(), 'Start again');
  await next.click();
  assert.match((await page.locator('.step:visible h3').textContent())!, /Follow the published proof/);
  await page.close();
});

test('benchmarks: filters, empty state and direct links', async () => {
  const page = await visit('benchmarks.html');
  await page.check('input[name=verdict][value=held]');
  assert.equal(await page.locator('.result:visible').count(), 4);
  await page.check('input[name=domain][value=code]');
  assert.ok(await page.locator('[data-empty]').isVisible());
  await page.click('[data-clear]');
  assert.equal(await page.locator('[data-count]').textContent(), '14 results');
  await page.close();
  const direct = await visit('benchmarks.html#teacher');
  assert.ok(await direct.locator('#teacher').isVisible());
  await direct.close();
});

test('packages cannot be bought', async () => {
  const page = await visit('packages.html');
  assert.equal(await page.locator('.plan button:disabled').count(), 3);
  assert.doesNotMatch(await page.locator('main').innerText(), /\$\d/);
  await page.close();
});

test('workspace: approval, permission and export agree', async () => {
  const page = await visit('workspace.html');
  await page.click('[data-decide=decline]');
  assert.equal(await page.locator('[data-job="J-103"] .state').textContent(), 'Stopped');
  await page.check('input[name=network]');
  const [file] = await Promise.all([page.waitForEvent('download'), page.click('[data-export]')]);
  const data = JSON.parse(readFileSync((await file.path())!, 'utf8'));
  assert.equal(data.sampleData, true);
  assert.equal(data.request.decision, 'declined');
  assert.equal(data.permissions.find((p: { id: string }) => p.id === 'network').on, true);
  await page.close();
});

test('hero: shader runs, pauses, respects reduced motion and falls back', async () => {
  const page = await visit('index.html');
  assert.equal(await page.locator('[data-stage].has-shader').count(), 1);
  await page.click('[data-motion]');
  assert.equal(await page.locator('[data-stage]').getAttribute('data-playing'), 'off');
  await page.close();
  const still = await visit('index.html', 1280, { reducedMotion: 'reduce' });
  assert.equal(await still.locator('[data-motion]').textContent(), 'Play motion');
  await still.close();
  const plain = await browser.newPage();
  await plain.addInitScript(() => { HTMLCanvasElement.prototype.getContext = () => null; });
  await plain.goto(`${url}/index.html`);
  assert.ok(await plain.locator('.stage-still').isVisible());
  await plain.close();
});

test('mobile menu opens, and Escape closes it', async () => {
  const page = await visit('index.html', 390);
  assert.equal(await page.locator('#site-nav').isVisible(), false);
  await page.click('.nav-toggle');
  assert.ok(await page.locator('#site-nav').isVisible());
  await page.keyboard.press('Escape');
  assert.equal(await page.locator('#site-nav').isVisible(), false);
  await page.close();
});

test('the frozen checks catch real faults', async () => {
  const page = await visit('index.html', 320);
  await page.addStyleTag({ content: '.lead { color: #222; font-size: 10px; } h1 { width: 500px; white-space: nowrap; } .button { min-height: 0; padding: 0; }' });
  await page.evaluate(() => document.body.append(...Array.from({ length: 1600 }, () => document.createElement('i'))));
  const failures = [...(await inspect(page, 'body')).failures, ...(await loadFailures(page))].join('|');
  await page.addStyleTag({ content: '.site-footer { width: 600px; }' });
  assert.match((await inspect(page, 'body')).failures.join('|'), /sideways/);
  for (const f of [/text cut off/, /under 14px/, /small target/, /color-contrast/, /elements over/]) assert.match(failures, f);
  await page.close();
});
