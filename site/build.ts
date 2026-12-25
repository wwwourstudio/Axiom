import { mkdirSync, rmSync, writeFileSync, copyFileSync, readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { build as bundle } from 'esbuild';
import { html, raw } from './src/lib/html.ts';
import { pages, type Page } from './src/pages/index.ts';
import { header } from './src/components/header.ts';
import { footer } from './src/components/footer.ts';
import { championCss, type Champion } from './tournament/candidates.ts';

const here = (p: string) => fileURLToPath(new URL(p, import.meta.url));
export const readChampion = (): Champion => JSON.parse(readFileSync(here('tournament/champion.json'), 'utf8'));

export const renderPage = (p: Page, css: string): string => html`<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>${p.title}</title><meta name="description" content="${p.description}"><meta name="theme-color" content="#0f1317">
<link rel="icon" href="icon.svg" type="image/svg+xml"><link rel="preload" href="mona-sans.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="site.css"><style id="champion">${raw(css)}</style><script type="module" src="site.js" blocking="render"></script></head>
<body><a class="skip" href="#main">Skip to content</a>${header(p.file)}<main id="main" tabindex="-1">${p.body()}</main>${footer()}</body></html>`.toString();

export async function build(out = here('dist'), champion = readChampion()): Promise<void> {
  rmSync(out, { recursive: true, force: true });
  mkdirSync(out, { recursive: true });
  const css = championCss(champion);
  for (const p of pages) writeFileSync(`${out}/${p.file}`, renderPage(p, css));
  await bundle({ entryPoints: { site: here('src/client/main.ts') }, outdir: out, bundle: true, minify: true, format: 'esm', target: 'es2022' });
  await bundle({ entryPoints: { site: here('src/styles/site.css') }, outdir: out, bundle: true, minify: true, external: ['*.woff2'] });
  copyFileSync(here('node_modules/@fontsource-variable/mona-sans/files/mona-sans-latin-wdth-normal.woff2'), `${out}/mona-sans.woff2`);
  copyFileSync(here('src/icon.svg'), `${out}/icon.svg`);
}
if (process.argv[1] === fileURLToPath(import.meta.url)) {
  await build();
  console.log(`Built ${pages.length} pages in site/dist`);
}
