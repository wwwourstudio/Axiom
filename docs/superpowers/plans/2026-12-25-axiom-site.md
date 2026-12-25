# Axiom website: implementation plan

**Goal:** a static, evidence-backed Axiom site in `site/`, plus a bounded design tournament.
**Architecture:** TypeScript functions return HTML at build time; small client scripts add the shader, demo stepper, filters and workspace interactions.
**Stack:** Node 22.18+ (runs TypeScript directly), esbuild, Playwright, axe-core. No runtime framework.
**Spec:** `docs/superpowers/specs/2026-12-25-axiom-site-design.md`

## Review focus
- A figure on the site no longer matches its source file: the build test fails.
- JavaScript off or WebGL missing: all content is still readable.
- A visitor enters a problem no record covers: the demo says so and offers the recorded list.
- 320px wide screens: no sideways scrolling on any page.
- Reduced motion: no animation, same information.

## Tasks
- [x] 1. Data: `src/data/*.ts`; `test/evidence.test.ts` checks each quoted string against its source.
- [x] 2. Trace geometry: `src/lib/traces.ts`; `test/traces.test.ts` checks count, bounds and no crossings.
- [x] 3. Modules, pages and build: `src/components`, `src/pages`, `build.ts`.
- [x] 4. Client: shader core, demo, benchmark filters, training loop, workspace.
- [x] 5. Browser checks: `test/site.test.ts` runs axe, overflow, keyboard, no-JavaScript and reduced-motion checks on every page.
- [x] 6. Tournament: `tournament/run.ts`, `rollback.ts`, `champion.json`; `test/tournament.test.ts` covers the promotion rule and rollback.
- [x] 7. Documentation: `site/README.md`.
