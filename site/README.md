# Axiom site

A static site for Axiom: home, demo, agents, packages, benchmarks, training and a workspace preview. Nothing here deploys, takes payment or connects to a live engine.

Needs Node 22.18 or later. The browser tests and the tournament also need Chromium.

```bash
npm ci
npm run dev          # build, then serve on http://127.0.0.1:4173
npm test             # types, build, evidence, browser checks
npx playwright install chromium   # once, if you have no matching Chromium
```

Set `CHROMIUM_PATH` to use a Chromium you already have.

## Where things are

| Path | What it holds |
| --- | --- |
| `src/data` | Every figure and claim, with its source file and an exact quote |
| `src/components` | One function per module |
| `src/styles/tokens.css` | Colors, type and spacing |
| `src/client` | Browser code. Pages can be read without it |
| `tournament` | The design tournament |

## Changing a claim

Edit `src/data` and give the source path and quote. `test/evidence.test.ts` fails if the quote is not in that file. It checks that the source says it, not that the source is right.

## Design tournament

```bash
npm run tournament                  # one run
npm run tournament -- --seed 1      # choose the candidates' seed
npm run tournament -- --every 30    # repeat every 30 minutes until stopped
npm run rollback                    # go back one version
npm run rollback -- 2               # restore a given version
```

Each run tries ten candidates for each of eight modules, joins the winners into one challenger and tests it on every page at 320, 768 and 1280 pixels. The challenger replaces the champion only if it passes every check, is no worse on page length or line length, and is at least 1% better on one.

- A script coordinates the run. JEPA does not.
- Candidates change spacing, line length and text size. They are not new layouts.
- The checks cover overflow, accessibility rules, target size, focus, text size, script errors, download size, page size and layout shift. They do not time page loads or judge how a page looks.
- Repeating is off unless you pass `--every`.
- A run changes files in `tournament/` only. It never commits, pushes or deploys.

Notes, failed candidates and scores are in `tournament/runs`. Earlier champions are in `tournament/versions`.
