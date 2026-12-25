# Standalone Axiom G10: measured placeholder contrast and keyboard focus clearance

Author: Uncle Ted.

Owner-authorized 08:10 UTC standalone Axiom website bounded checkpoint, separate from WorkBenchQ and physical research. Exact G9 champion at main db6a7391200fd64409e12ff51fe2bcb526ec1308, HTML SHA-256 201f2d58cab14e4c94f27efcfce4a7ceb7fadd61f76f329fc1fca4bdfef26c4a, frozen G1 source SHA-256 f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6, both asserted. Cached G9 Chromium 158.0.8127.0 was available and used unchanged for all tests, with Playwright Core. All six modules reviewed in exact markup plus rendered mobile routes; hero artwork, quote controls, feedback and footer preserved. No unsupported autonomous model inference/training claim.

## Two actual baseline defects and one bounded round
- The empty search placeholder was computed RGB(117,117,117) on RGB(23,36,56), contrast **3.386:1**, at all measured widths. This is below the 4.5:1 normal-text target. Set the placeholder to the site's existing muted palette #bccee7 (opacity 1), contrast **9.749:1**; remains visually distinct from the entered text, no geometry change. Applies across mobile, tablet and desktop because the baseline problem was present across them.
- At 320px, first Home nav keyboard focus ring projected 5px outside the control, while AXIOM brand-to-control clearance was only 3.328px: actual outer ring overlaps the brand's bounding rectangle by 1.672px. At 321px overlap also measured; at 322 and above old fit. At widths ≤322px keep the same 3px orange focus ring and reduce offset from 2px to zero on only Home nav. Minimum clearance **+0.328px**, focus ring contrast against background **5.946:1**; remaining nav focus styling unchanged.

Three deterministic logical CSS-only candidates: placeholder only (16/18 new width cases, two narrow focus failures), focus only (0/18 due old placeholder), combined (18/18 and 7/7 fresh replay). Baseline 0/18 under new gates. Combined winner measured exact same route geometry at every sampled width; no gates lowered. The new tests additionally check genuine keyboard focus, ring thickness/color, filter single/empty/restore states, consent-disabled prepare, no horizontal overflow. These are targeted contrast/clearance checks, not a full WCAG conformance audit.

Accepted champion SHA-256 **d15b9bb4d966a157ec2fb30febd2fdbe36f3822e955e5cd6226c3b1030926dc1**. 17,388→17,501 bytes, +113 CSS bytes only; all non-CSS bytes exactly G9 (original art/alt, text, labels, safety disclaimers, event code). Actual screenshot pairs inspected for 320 focus and empty search. At 320/390/768/1440 every Home, Quote, filtered Research screenshot byte-identical; focus screenshots identical except intended 320 change, empty Research intentionally changed only placeholder color. Tablet/desktop layout unchanged; accessible placeholder brightness intentionally improved there too. The recorded screenshot hashes include all local captures, selected changed comparisons committed here.

## Frozen tests and independent replay
G9/G10 each pass 616/616 frozen gate decisions (168 original+extra-width cases, 84 G5 held-out content, 168 G8 tablet, 196 G9 mobile). Original 320 worst 766.89 and 390 worst 668.20 unchanged. All 40 open states, 112 route geometry states, and 30 keyboard/interaction cases pass with no clipping/overlap, no layout height increase, no horizontal overflow; original tracked min contrast proxy 9.749, min target 44. Additional G10 placeholder/focus metrics are separate (original proxy previously missed placeholder). True consent gate, prepare/reset and no-charge feedback preserved. Zero browser network requests across every run. No real job/quote/purchase, production deployment, external artwork copying, paid resource, or new repository. Prior G9 remains available for rollback without changing unrelated main commits.

## Reproduce
Extract exact round9 champion as g9-pinned-exact.html and exact G1 source as site-tournament.cjs from evidence/neo-research-frontiers/axiom-website-tournament/site-tournament.cjs. Use same Node Playwright Core and Chromium 158.0.8127.0. In isolated folder:
```
export CHROMIUM_PATH=/path/to/cached/chromium
export G1_SOURCE=$PWD/site-tournament.cjs
export G9_CHAMPION=$PWD/g9-pinned-exact.html
node g10-a11y.cjs
node original-frozen.cjs
node heldout.cjs
node tablet-holdout.cjs
node mobile-holdout.cjs
node open-state.cjs
node layout-audit.cjs
node interaction-audit.cjs
node filtered-screenshots.cjs
```
The inherited scripts retain exact cases and test definitions, changing only input file/digest names for G9→G10; original-frozen uses the prior 2 original cases × six widths (320,768,1280,390,1024,1920) and existing G1 check. Synthetic long-content fixtures remain test-only. Next checkpoint should not churn placeholder/focus improvements absent a new concrete measurable issue.
