# Axiom homepage — bounded G2 module tournament

**Author: Uncle Ted.**

This second round extends the exact prior [G1-08 champion](../axiom-website-tournament/champion.html), SHA-256 04ace6642f154f3e7217a1bb55dd41b3ab9d9e8c72e9606a8048043ab9b69b8b, and reuses its frozen browser test definitions. No production deployment, customer data, signups, paid resources, third-party artwork or commercial transactions. The actual original Metal diffusion PNG remains unchanged; it is not re-generated or upscaled. All wording and functionality remain unchanged.

## Actual run

Apple M1 iMac, Chromium 161.0.8219.4. Six meaningful homepage surfaces, ten distinct CSS alternatives each: 60 candidate configurations and 360 candidate homepage browser cases (normal and long fixtures × 320, 768, 1280px widths). The incumbent and the composed challenger each also received all 6 previous whole-site cases × 14 unchanged gates; both 84/84. Seven modular gates per homepage sample, plus module-specific constraints and measurable selection criteria. 55/60 candidates passed their isolated modular gates; five rejected. No external network requests were observed. Before/after screenshots rendered at 1440×900 and 390×844, saved and visually inspected.

| Surface | Winning change | Objective proxy |
|---|---|---|
| Shell | Same dark exterior and inner surface | luminance gap .82835 → 0 |
| Header | responsive single-row brand/navigation where space permits | sum of header heights across frozen cases 456 → 320px |
| Hero | desktop display heading becomes 44px | 24 → 44px; phone card height unchanged |
| Artwork | native 256px display on desktop, unchanged on phone | 200 → 256px rendered square side |
| Provenance | stronger foreground contrast | 9.749 → 15.603 |
| Footer | stronger foreground contrast | 9.749 → 15.603 |

These are deliberately narrow engineering proxies, not a claim of objectively superior art direction. Larger desktop headline/art can increase desktop page height: normal 1280px home height 407.59 → 457.88px. The user values legibility and design hierarchy; the previous worst-mobile route metric remains primary for promotion. The ensemble preserves exact navigation, filtering, evidence disclosure, fictional quote consent/invalidations/reset, visible keyboard focus, semantics, decoded image, and no JS errors. Worst 320px route 982.52 → 978.52px (4px improvement), minimum full-site contrast stays 9.749, action height remains at least 44px, zero horizontal overflow. The 390px normal homepage screenshots show visibly cleaner alignment and dark framing; no claims about conversion or subjective quality. No comprehensive accessibility certification, screen reader, live site, physical device touch or learned JEPA behavior was tested.

The previous champion is untouched. All 60 configurations, measured cases, rejected and nonselected alternatives, plus full regression outcomes are preserved in `readout.json.gz`; decompress `gzip -dc readout.json.gz > readout.json`. Original uncompressed SHA256: a445cc2b5a0600f82f80ef4ddf41c651ee4f91749c6c21240540ad0f192d74da. Readable compact `summary.json` retains module scores and rejections. `champion.html` is the exact independently passing G2 assembled HTML, SHA256 3e6150cc9b8c40ffc1c9b4b941e03244eb8361ef3652c7fbcae4fbca626c651a. Actual PNGs are attached to this directory; all SHA256 values in summary.

## Reproduce / next round

Run `node round2.cjs` from an isolated copied working directory with Node, Playwright and a local Chromium. If the prior source and prior champion sibling directory are not present, set `PRIOR_SOURCE` and `PRIOR_CHAMPION` to their exact local files and `CHROMIUM_PATH` to your local browser. The source verifies both prior SHA256 digests; only inserts a separately scoped CSS string and exports the existing test functions in memory without changing their logic. It verifies that rendering the incumbent yields byte-identical prior HTML. Renders PNGs and readout; writes new champion only when both full suites pass and the previous worst-phone metric strictly improves without lowering minimum contrast or worsening overflow. Source assumes locally installed Playwright; does not fetch dependencies.

Future bounded rounds must use this new exact champion and retain the previous evidence. Re-run fixed tests, preserve all accepted/rejected measurements, and evaluate independent held-out cases for proposed changes. If no meaningful improvement passes, keep incumbent. No autonomous model learning or self-modifying intelligence is demonstrated here; candidates are deterministic scoped CSS sets and tests are automated engineering checks. Keep all work offline until the owner explicitly requests deployment or commerce.
