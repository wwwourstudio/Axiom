# Standalone Axiom G7 interaction grouping and original-art integrity

Author: Uncle Ted.

Owner-authorized 06:40 UTC bounded standalone Axiom website checkpoint, separate from WorkBenchQ and physical research. Exact G6 incumbent 89be13dc123b829ea09b5df77926c289b73b7828, SHA-256 92e177bfd8aabac46426b072e7144f0f6216d3be86a0ebbe8d164f0ee00f18db, and frozen G1 source SHA-256 f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6, asserted exact. Same actual Chromium 158.0.8127.0. All work is bounded human-programmed logical CSS candidate instances, no model invocation/training or autonomous JEPA claim.

## Results and visual review
All six modules reviewed. Four substantive modules (header, hero/art, research filter, quote controls), ten distinct logical candidates each; feedback and footer retain already passing reserve/readability rather than churn. Forty candidates evaluated with six frozen content/width paths each = 240 interactions and 3,360 frozen gate decisions per round. Initial native browser round passed; screenshot review found that removal of image side matte could expose rounded corner crop. Initial runner, summary, readout and visually rejected prior composition are preserved in pre-visual-crop-review (NOT the accepted champion). Added explicit border-radius:0 at desktop artwork and actual no-crop gate; reran entire 40-candidate round (40/40 frozen gate pass; 37 eligible). Six tested compositions eligible; all four winners compatible, final hero-01 corrected. Initial and corrected rounds total 80 actual logical candidate evaluations, not a million agents.

Desktop measured at 1280px (also confirmed at 900, 1024, 1440, 1920):
- Header-05: adjacent nav target gap 6→12 px, gives more focus-outline clearance while preserving actual keyboard order.
- Hero-01: image element width 354.19→256px at unchanged visible 256px artwork height, side matte 98.19→0; after full-art correction no corner clipping, object-fit contain, original natural dimensions/alt and image bytes unchanged.
- Research-01: one filtered evidence card occupied 384.625/992px at right; now 992/992px at left. Unfiltered two-card layout unchanged.
- Quote-07: unit selector adjacent to label, measured gap 393→12px; Prepare/Reset gap 750.89→12px; estimate/consent grouping, DOM sequence, price, explicit local consent and no-charge status preserved.

G6's desktop height gains retained and no new mobile-height compression: worst 320px 766.89, 390px 668.2 unchanged, mobile and 768 interaction measurements unchanged. 390 screenshots for all three route states pixel/byte-identical. Fresh same-engine G6 and G7 each pass 252/252 frozen original+extra-width+reused G5 held-out content gates; minimum contrast proxy 9.749, target44px, no horizontal overflow. Open-state 12/12; geometry audit 56/56; independent keyboard/focus/interaction audit 16/16 across 8 widths before/after, including keyboard Enter for research evidence, checkbox Space, prepare/reset tab order and exact no-charge result; visual no-crop, original natural image dimensions and alt. Explicit filtered/focus screenshots included and desktop final art/quote/research visually reviewed. No network requests. HTML increased only 547 CSS bytes (16,024→16,571); local setContent+image decode descriptive median across 8 viewport measurements 87.65→75.75ms in this one same-engine audit, not a controlled performance claim or user telemetry.

Accepted champion SHA-256 de490a8ef491217a7ce0004123d5d12ef7e3bdb37258bb5ca7d030a923bdf098. All non-CSS bytes match G6 exactly. No changes to copy/features/scripts/assets/pricing/consent, no live deployment, paid calls or new repo. Exact G6 remains preserved for rollback; revert by selecting previous pinned champ, not rolling back unrelated main commits.

## Reproduce
Extract original frozen G1 site-tournament.cjs and exact G6 as g6-pinned-exact.html, use node/playwright-core with same Chromium:
```
export CHROMIUM_PATH=/path/to/chromium
export G1_SOURCE=$PWD/site-tournament.cjs
export G6_CHAMPION=$PWD/g6-pinned-exact.html
node round7.cjs
node heldout.cjs
node open-state.cjs
node layout-audit.cjs
node interaction-audit.cjs
node filtered-screenshots.cjs
```
Full readout.json.gz and separate initial visual-crop review artifacts retained. Future rounds should not redo this before/after without new design objective or genuine improvement. No independent held-out novelty claim: both content holdouts reused and exact prior gate held fixed.
