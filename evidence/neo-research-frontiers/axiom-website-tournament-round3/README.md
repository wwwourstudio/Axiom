# Axiom standalone website — G3 bounded offline refinement

Author: Uncle Ted.

Immutable incumbent: [G2](../axiom-website-tournament-round2/champion.html),
SHA-256 3e6150cc9b8c40ffc1c9b4b941e03244eb8361ef3652c7fbcae4fbca626c651a.
G1 frozen test engine SHA-256
f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6.
The G2 HTML was reproduced byte-for-byte by the unchanged G1 renderer
with exact G2 CSS before this round. No copy, original 256px generated
artwork, design claims, price demo semantics, or customer data changed.

## Actual results

Temporary cloud Chromium 158.0.8127.0, independently supplied free local
browser package. Because earlier Mac G2 used Chromium 161.0.8219.4,
compare this candidate only against the new same-engine exact G2 replay,
not the historical 978.52px score.

Six homepage families (frame, header, hero, original artwork, provenance,
footer), ten distinct CSS candidates each, normal/long fixtures at
320/768/1280px, for 60 candidates and 360 modular homepage cases. 54
candidates met their modular constraints. The artwork was at its 256px
native maximum; it was retained, not upscaled. First assembled candidate
reduced the worst 320px route to 919.30px but failed status stability at
both 320px fixtures. It was NOT promoted.

A bounded repair tournament tested nine candidate combinations through the
unchanged 6-case x 14-gate whole-site suite. Eight passed, seven were
eligible for promotion. The 8px shell variant with fixed estimate width
passed but was explicitly diagnostic-only so tighter spacing would not
be promoted; the winner used 12px shell padding with 8px gaps at narrow
widths, slightly more compact navigation and hero, and modest 1.4 line
height for the provenance and footer. Neither 16px body text nor 44px
touch targets was reduced. No price text or consent behavior changed.

| Frozen same-engine comparison | G2 incumbent | G3 repair-01 |
|---|---:|---:|
| Frozen full-site checks | 84/84 | 84/84 |
| Worst 320px route height | 1002.52px | 957.30px |
| Minimum contrast proxy | 9.749 | 9.749 |
| Maximum horizontal overflow | 0px | 0px |
| Minimum action target | 44px | 44px |

The winning measured reduction is 45.22px (4.51%) on the same engine.
It also passed an independent extra 84-gate replay at widths
390, 1024 and 1920px. Total network requests observed: zero. Both
1440x900 and 390x844 before/after screenshot pairs were visually
checked; desktop headline and native artwork remain unchanged.
This is a measured responsive layout optimization, not objective
artistic superiority, model learning, paid compute, real transactions,
comprehensive accessibility certification, or production deployment.

## Reproduce

Run `node round3.cjs` and then `node repair.cjs` in an isolated copied
directory with Node, Playwright and locally installed Chromium.
Set `G1_SOURCE`, `G2_CHAMPION`, and `CHROMIUM_PATH` if the frozen sibling
files aren't at the expected paths. The first script writes the rejected
assembly evidence but does not promote it. The repair script reads
that evidence, performs nine full frozen regressions, excludes the
diagnostic-only candidate, reruns winner against the 84 frozen and 84
extra gates, and writes champion only if the guard passes. Initial
`readout.json.gz` and repair `repair-readout.json.gz` contain all observed
configurations and measurements; decompress to reproduce the exact
readouts. Summary JSON retains compact scores, outcomes and SHA-256 hashes.
The champion SHA-256 is
2871d1300cc1a5b5b80287d864bbeba9ab29a49f25a26f3774e08f1bd3258dbc.
The G2 champion and its evidence are unmodified. No live publishing.

Next: a held-out content/layout benchmark and separate research/quote
interface refinement could add more value than further compaction.
