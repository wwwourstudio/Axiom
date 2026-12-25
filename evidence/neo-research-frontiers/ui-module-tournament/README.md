# Bounded original UI module tournament

**Author: Uncle Ted.**

One reproducible offline UI engineering experiment on two entirely original, fictional components. No customer data, third-party UI source, model-training claims, production integration, deployment, automatic schedule, job submission or paid actions. Each candidate is a deterministic configuration with independent document state, not a trained JEPA instance or independent AI agent. Candidate weights/parameters are ordinary CSS choices. The design search is bounded to one set of ten per module and a frozen test suite; no autonomous self-modification.

## Run

Requires Node.js, Playwright and a locally installed compatible Chromium (e.g. `npm install --save-dev playwright` and `npx playwright install chromium` in an isolated test directory). Run `node tournament.cjs` optionally with `CHROMIUM_PATH` set to a local executable. The test writes `readout.json` and one winner HTML per promoted module in the current directory. Winner HTML is standalone and runs locally, no external URLs. On the user's M1 iMac, Chromium reported 161.0.8219.4; all external browser requests were intercepted and blocked, with zero attempted network requests.

## Frozen suite

Two modules (evidence disclosure and fictional local shot quote), ten distinct candidates each plus intentionally poor baseline, normal and adversarial long content fixtures and viewport widths 320/768/1280: 132 rendered cases, ten gate outcomes each (1,320). Distinct candidate config IDs and all rejected test records preserved in readout. Each case starts with a fresh about:blank global document. Gates: computed document/component overflow and text element scroll width; computed solid text color contrast against actual backgrounds >=4.5; min action element dimension >=44px (label-sized checkbox region, not glyph); >=16px main reading type; visible focus outline >=2px; basic structural semantics and labels; keyboard tab traversal and activation; functional output; unchanged component height within 1px for status change; zero JS errors. Native-select value is exercised through Playwright selectOption (not OS popup keyboard handling); checkbox, tab order and activation exercised with keyboard. Contrast test doesn't measure disabled-state composite opacity, focus ring contrast, or pixel-level gradients. This is not WCAG certification or comprehensive screen reader, touch-device, layout-shift, latency, subjective aesthetic or real hardware validation.

All candidates preserve identical fixture logic and text. Quote prices are fake; estimate updates on select, explicit consent is required; changing units invalidates consent and reset clears state; preview sends nothing. Evidence shows and hides fictional details, no actual proof. The selector demands every gate across all six cases before ranking by minimum worst-case mobile component height, tie by ID. If no qualifying candidate, no promotion; if baseline passes, a candidate must also strictly reduce worst-case mobile height.

## Observed

| Module | Baseline failure classes | Candidate gates | Winner | Worst-case overflow, baseline → winner | Min measured contrast | Min action dimension |
|---|---:|---|---|---|---|---|
| Evidence | 6 | 5/10 all passed | 07 | 221 → 0px | 1.756 → 7.456 | 35 → 44px |
| Quote | 6 | 5/10 all passed | 07 | 152 → 0px | 1.756 → 7.456 | 30 → 44px |

Both winners are taller than the broken baseline (435.63px vs 223.38px evidence; 497.91px vs 367.69px quote) because they reflow long text, use readable type and reserve status space. The compact tested winners are shortest among fully passing alternatives, not an assertion of design superiority. Each module's five deliberately noncompliant variants rejected respectively for contrast, undersized action, missing focus, unstable status, and rigid width. Four other valid variants remain alternatives, not promoted.

Harness bring-up: initial reused-document run threw duplicate lexical declarations and promoted nothing; corrected to fresh document per test. Next attempt using End/ArrowDown for native-select behavior on macOS headless did not change selection; quote was not promoted. Corrected functional fixture driver to use explicit native selectOption and kept keyboard check for separate traversal/activation. Both invalid harness JSON files were preserved on the local experiment computer, are excluded from final measured totals, and are not claimed as valid results.

## Next bounded handoff

For a future experiment use independent held-out fixtures and screen reader/manual touch review, test focus contrast and dynamic layout beyond height. Human approval should decide visual preference. This prototype permits only local evidence/fixture output; it does not change product code or any model checkpoint.
