# Axiom standalone G5 — frozen-gate offline tournament

Author: Uncle Ted.

**05:40 UTC owner-authorized bounded checkpoint.** Immutable G4 incumbent commit `60a0860c89bef0668907908aa8d37eb9194e7d7f`, SHA-256 `1b124ed2a2797ac4bbfeaf8c353b01ca8df42c86ae84fc8ce88f6b5d61f9133c`. Original frozen G1 test/renderer SHA-256 `f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6`. Both pinned sources checked exactly before execution. G4 reconstructed byte-for-byte using the unchanged G1 renderer and prior CSS; only the renderer extension/export and Playwright Core import are used as before.

Six modules (header, hero, research, quote, feedback, footer), ten distinct CSS variants each. All 60 tested over 2 original content fixtures × 3 widths (320/768/1280): 360 actual browser interaction cases / 5,040 frozen gate decisions. 55/60 passed all checks and eligibility; five module winners retained (no header candidate improved the frozen metric). Seven compositions were evaluated across standard and extra responsive widths; five eligible. The all-five composition won and was replayed freshly. No non-CSS bytes altered, no font size or minimum target reduction, no modified original art, copy, price, data, HTML, consent gates or scripts.

| Same browser metrics | G4 | G5 |
|---|---:|---:|
| Standard frozen gates | 84/84 | 84/84 |
| Extra responsive gates (390/1024/1920) | 84/84 | 84/84 |
| Previously held-out fixed content gates (320/390/1024) | 84/84 | 84/84 |
| Worst 320px route height | 837.70px | 766.89px |
| Worst 390px route height | 739.80px | 668.20px |
| Minimum contrast proxy | 9.749 | 9.749 |
| Minimum tracked action target | 44px | 44px |
| Max horizontal overflow | 0 | 0 |

Final frozen gates: **252/252 per baseline and G5**. Worst 320px reduced by 70.81px (8.45%), 390px by 71.60px (9.68%). Same Chromium 158.0.8127.0 as G4, recovered from the already cached public headless Chromium package in isolated cloud. All browser network requests blocked; zero attempted. G4 remains intact.

Selected CSS improvements: tighter mobile hero and page section gaps; research filter label/input grouped in a two-column row with slightly more compact record spacing; quote units/select and prepare/reset arranged on two rows without reducing control targets; status reserves tuned while preserving open/close stability; modest footer line height. The key warnings, provenance, fictional price/consent labels and local-only confirmation stay fully readable.

Same previously held-out fictional long-content cases replayed without changing their text or tests: worst 320px 911.61→840.80 and 908.75→837.94; all six baseline/candidate rows passed, no new overflow/contrast/target regressions. These are fixed validation fixtures reused across the tournament generations, not newly independent data. They remain fictional.

Additional G5 open-state audit: `open-state.cjs` captured before/after evidence-open and quote-prepared at 320/390/1440; all 12 states had visible factual disclaimer/status text, no status-box clipping or overflow, and zero external requests. Mobile research and confirmed quote plus desktop quote images visually inspected. This is an additional narrow state check, not a comprehensive accessibility audit.

G5 champion SHA-256 `213d3fa78e58d56369892ccf8c1f904d05b3437b92ac58fed89ec66021e99d8b`. `summary.json`, `readout.json.gz` (all candidates), `heldout-content.json`, `open-state.json` and screenshots preserve the results. Reproduce using local Playwright Core and Chromium; from this folder run `node round5.cjs`, `node heldout.cjs`, then for the extra audit copy the previous champion into the isolated working folder as `g4-pinned-exact.html` and run `node open-state.cjs`. Override `G1_SOURCE`, `G4_CHAMPION`, `CHROMIUM_PATH` if needed. No production deployment, paid API, third-party design copying, model retraining, real price/quote or commercial claims were involved.

Next: preserve these gains while improving desktop visual hierarchy and contrast/spacing of opened feedback without weakening the exact gates. Do not optimize compactness at the expense of accessibility or warnings.
