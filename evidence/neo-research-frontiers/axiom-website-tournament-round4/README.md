# Axiom standalone G4 — frozen-gate offline tournament

Author: Uncle Ted.

Immutable G3 incumbent SHA-256 `2871d1300cc1a5b5b80287d864bbeba9ab29a49f25a26f3774e08f1bd3258dbc` at commit `abd47f87017c1d3a6581173844c16f0d6460a73e`. Original G1 test/renderer SHA-256 `f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6`. G3 reproduced byte-for-byte prior to measuring; only the renderer's CSS extension and exports, plus the Playwright core library import, are used. The original 14 gates are unchanged.

Six modules, ten distinct CSS variants each: header, hero, research, quote, response/status reserve, footer. All 60 (360 actual full interaction cases, 5,040 individual gate decisions) tested at 320/768/1280 for two existing content fixtures. 58/60 passed all frozen gates; 56/60 also met stricter no-regression constraints (contrast, target, overflow and per-route height). Six module winners assembled and tested across eight composition candidates; six met promotion criteria including independent responsive extra widths. All six combined was best. Fresh independent checks:

| Metric | G3 | G4 |
|---|---:|---:|
| Fixed gates | 84/84 | 84/84 |
| Extra responsive gates (390/1024/1920) | 84/84 | 84/84 |
| Worst 320px route height | 957.30px | 837.70px |
| Worst 390px route height | 833.39px | 739.80px |
| Minimum contrast proxy | 9.749 | 9.749 |
| Minimum action target | 44px | 44px |
| Max horizontal overflow | 0 | 0 |

Same chromium engine 158.0.8127.0. Worst 320px route reduced by 119.60px (12.49%). The major change is reserved feedback space reduced from 144px to 72px (still passes the existing open/close stability gate), with tighter header spacing and research/quote gaps, minor body/footer line-height refinements. No font size or target-size reduction, no altered original art, copy, HTML, JS, data, prices or consent controls. All bytes outside the CSS style block match G3. Network requests zero. Before/after mobile and desktop screenshots for all three screens are recorded, representative pairs visually checked.

Independent content transfer: two newly authored fictional long content cases, including an unbroken identifier, tested by unchanged frozen checker at 320/390/1024. Both G3 and G4 passed 84/84; G4 reduced the corresponding worst 320px heights from 1031.20 to 911.61 and 1028.34 to 908.75. No zero-width or min target regressions; zero external requests. See `heldout-content.json`; these are controlled fictional fixtures, not genuine research. No model training, real quote or execution, production deployment, commercial conversion or comprehensive accessibility claims are made.

Reproduce by installing local Playwright Core and Chromium, run `node round4.cjs` then `node heldout.cjs` in isolated directory. Override `G1_SOURCE`, `G3_CHAMPION`, `CHROMIUM_PATH` as needed. `summary.json` gives decisions and screenshot hashes; `readout.json.gz` contains all candidate and composition checks. G4 champion SHA-256 `1b124ed2a2797ac4bbfeaf8c353b01ca8df42c86ae84fc8ce88f6b5d61f9133c`. G3 remains untouched.

Next: improve hierarchy on actual opened evidence/confirmation states and measure additional user flows; do not optimize empty space by reducing minimum target, hiding warnings or inventing capacity.
