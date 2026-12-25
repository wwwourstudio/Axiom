# Fresh routing tournament: five independent starts and one composite

Author: Uncle Ted.

Benchmark: unchanged official ISPD Adaptec1, 324 × 324 × 6 and 219,794 nets. Each of the five independent contestants started from the original netlist with blank occupancy. No prior route, external reference solution, or trained checkpoint was supplied. They shared the observed lessons that narrow XY corridors, localized pin density, and joint congestion made the old choices fail. Each built a complete layout; counts of net-level proposals or snapshot options below are not counts of full layouts. This is **five** complete independent layouts, not one million or a billion. The subsequent exact combination is a separate **derived** sixth layout, not another from-blank contestant.

| Strategy | Total overflow | Maximum overflow | Wirelength | Disconnected nets |
|---|---:|---:|---:|---:|
| Original untrained one-shot reference | 4,741,898 | 400 | 6,605,226 | 0 |
| Dense/long first | 374,362 | 36 | 6,888,649 | 0 |
| Short first | 346,624 | 52 | 6,612,972 | 0 |
| Spatial round robin | 263,402 | 38 | 7,034,162 | 0 |
| Hotspot-last | 288,894 | 34 | 7,193,189 | 0 |
| Synchronous proposal and reservation | 628,178 | 30 | 6,677,995 | 0 |
| **Derived fresh-route composite** | **242,060** | **36** | **6,745,184** | **0** |
| Prior independently verified incumbent | **230,090** | **44** | 7,539,128 | 0 |

Official ISPD evaluator outputs and full independent pin/route connectivity checks agree on these routes. Primary score is total overflow; maximum overflow and wirelength are only tiebreakers. Thus the composite reduces TOF by **8.10%** versus the best fresh contestant but remains **11,970** units above the previous best, despite lower max overflow and 10.53% lower wirelength. It does not supersede the 230,090 incumbent. **No candidate here passes zero overflow.** The composite still has 57,960 nets touching 49,572 overloaded edges. This is a global-routing benchmark, not manufacturing DRC or signoff.

## Independent fresh policies

- Dense/long first scored 4,594,616 route offers during blank placement, then 500,000 refinement proposals on its own new layout.
- Each alternative ordering also scored 4,594,616 placement offers and 500,000 own-layout refinement proposals. Before the refinement, short-first evaluated 400,000 complete-net reflow offers and the round-robin/hotspot-last policies each evaluated 600,000. Algorithmic headroom varies; the comparison is an observed bracket, not an equal-compute causal test of ordering alone.
- The synchronous policy generated 2,120,592 route offers for nontrivial nets against the same blank snapshot before any reservation. Deduplication kept 1,517,200 per-net geometry options. The closest equivalent to simultaneous walkers is that all these proposals are made against the same empty graph and then become persistent edge reservations. Four later frozen-snapshot epochs scored 640,000 proposals and rechecked 43,506 conflict candidates against changing shared reservations, accepting 17,252. Its initial TOF of 1,051,442 fell to 628,178 (40.25%), but with high residual simultaneous-path conflicts. Not literal simultaneous agents, and edges are not freed based on a walker's time.

## Actual donor overlay

The native-confirmed best fresh layout starts as the composite's incumbent. Each of the four donor paths for each net was considered against shared edge counts. After omitting 392,747 matches to the incumbent and 108,749 duplicate donor geometries at the same net, **377,680 nonidentical options** were scored and **34,001** adopted. The algorithm subtracts just that net's prior route, evaluates every eligible donor for that net, and commits only a strict global tuple improvement. This is not the naïve union of wires across layouts, and does not certify a global optimum.

| Donor policy | Candidates scored | Paths adopted |
|---|---:|---:|
| Hotspot-last | 110,290 | 10,708 |
| Short-first | 116,381 | 13,306 |
| Dense/long-first | 74,576 | 5,299 |
| Synchronous | 76,433 | 4,688 |

The evaluator reads the same ISPD coordinate format, including directly from gzip streams. Files use unchanged (x,y,layer) pins. Output checksums are for the uncompressed route bytes, even when stored compressed locally. Source and native checker transcripts are preserved; benchmark and route archives are not vendored.
