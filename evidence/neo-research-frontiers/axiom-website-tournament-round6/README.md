# Standalone Axiom homepage bounded G6 tournament

Author: Uncle Ted.

Owner-authorized 06:10 UTC checkpoint, independently of physical research. Exact G5 champion commit 1d8ddc616facb24191423266181c295e64f9b6e4, HTML SHA-256 213d3fa78e58d56369892ccf8c1f904d05b3437b92ac58fed89ec66021e99d8b. Frozen G1 site-tournament.cjs SHA-256 f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6. Both hashes asserted and original HTML reproduced exactly before any candidates. Same actual native Chromium 158.0.8127.0 as G5. No deployment, paid actions, external copy, model training, network requests or production claim.

## Result
60 distinct CSS candidate files across six modules, 6 content/width interactions each = 360 cases and 5,040 frozen gate decisions. 60/60 passed, 55 remained eligible (no route-height regression, contrast/targets retained, no overflow). Five module winners: hero-05 wider desktop heading column preserving image; research-03 desktop evidence cards beside each other; quote-01 estimate and consent in a single desktop row; feedback-01 adequate reserved desktop status slots; footer-01 narrower desktop shell gaps. Header had no measurable improvement. All seven tested compositions passed eligibility; all-five won aggregate height score 411.06px over six primary content/width checks. This time desktop route height is the optimization objective, not further mobile compression.

Fresh same-browser comparisons (each previous/new candidate 252/252 unchanged gates across original, extra-width and **reused** G5 held-out fixtures). At 1280px normal content, home 449.03→403.98 px (−10.0%), research 546.30→435.34 (−20.3%), quote 454.39→404.39 (−11.0%). Long-content research 546.30→484.30. At 1024px both held-out long fixtures improve by 62px; mobile 320/390 metrics unchanged, including worst 320px 766.89. Minimum target 44px, contrast proxy 9.749, max horizontal overflow zero. These measure desktop layout compaction and not user satisfaction/production performance.

12 opened evidence/quote states (320/390/1440 before/after) pass visibility, no status overflow, proof/charge disclaimers unchanged. Independent geometry audit 56 states (7 widths × 4 states × 2 versions) passed controls/card/text sibling-overlap and actual clipping-ancestor checks. Initial raw scroll-height heuristic flagged visible headline font-glyph overhang in BOTH versions, preserved verbatim as layout-audit-raw-overflow; corrected check distinguishes visible glyphs from CSS clipping using text-range geometry. No raw anomaly hidden. Desktop before/after screenshots visually inspected, including open states; original embedded artwork, every non-CSS byte, content, script, consent, pricing and labels unchanged. All screenshot evidence saved.

Champion SHA-256 92e177bfd8aabac46426b072e7144f0f6216d3be86a0ebbe8d164f0ee00f18db. This scoped folder does not overwrite G5.

## Reproduce
Use node with playwright-core and the same Chromium engine, extract exact previous champion as g5-pinned-exact.html and original frozen G1 site-tournament.cjs. Run from this folder:
```
export CHROMIUM_PATH=/path/to/chromium
export G1_SOURCE=$PWD/site-tournament.cjs
export G5_CHAMPION=$PWD/g5-pinned-exact.html
node round6.cjs
node heldout.cjs
node open-state.cjs
node layout-audit.cjs
```
readout.json.gz preserves full candidate and composition data. The separate raw audit source/output records the first geometry heuristic.
