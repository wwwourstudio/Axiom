# Neo routing experiment 002: repair the first overlay

Author: Uncle Ted.

Same ISPD Adaptec1 benchmark, pins, layer capacities, blocked edges, native scorer and acceptance rule as [round 1](./README.md). The second pass starts from the exact emitted round-one route file, verified by SHA-256 (**03beedd7c8a0dca304569e8171eea2fdcbf233c0d517ec4f1f77c988b8769392**) before running. The loader validates each route record, checks the incumbent objective and rechecks every original pin before scoring any new proposal.

| Metric | Round-one overlay | Round-two overlay |
|---|---:|---:|
| Total overflow | 877,748 | 618,336 |
| Maximum overflow | 66 | 54 |
| Wirelength, including via cost | 7,400,758 | 7,377,484 |
| Nets touching overflow | 102,699 | 81,336 |
| Overloaded edges | 125,795 | 95,079 |
| Used zero-capacity edges | 188 | 184 |
| Disconnected nets (all-net union-find) | 0 | 0 |
| Acceptance | Fail | Fail |

Total overflow fell an additional 29.55% (86.96% from the frozen first attempt). Maximum overflow fell 18.18% from round one. Wirelength dropped 23,274 units (0.31%). The final checked state is still over capacity, not a legal final design or an optimum. Round-two local generator elapsed time including input/output was 6.227 s; this excludes the native checker.

This round scored exactly **1,000,000** net-level candidate evaluations on currently overflowing nets: 636,104 path detours using alternate layers or short jogs around each net’s worst edge, and 363,896 alternative trunks. Another 91,693 proposals were rejected before scoring due to no-op layer substitutions, bounds, or added zero-capacity wires and are **not** included in the million. Of scored proposals, 22,652 were identical to that net’s incumbent; other geometry may also repeat. The overlay took 49,812 strict objective improvements: 23,342 detours and 26,470 trunks. It cleared 25,537 nets and newly exposed 4,174 to overflow. No model training, whole-chip redesigns, or modern-node physical signoff were performed.

Reproduce by running the round-one `reproduce.sh`, then `bash reproduce_round2.sh /path/to/scratch` on the same working directory. Seed 20261226. The formal acceptance gap remains congestion, not disconnected pins. Next, use multi-edge rerouting, negotiated edge history and occasional atomic two-net swaps around localized conflicts; avoid simply counting another million weak proposals.
