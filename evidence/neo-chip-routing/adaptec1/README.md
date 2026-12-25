# Neo routing experiment 001: ISPD Adaptec1

Author: Uncle Ted.

This is a real published industrial ASIC **global-routing** benchmark, not a reconstruction of a proprietary leading chip, a modern-node full placement run, detailed routing, or tapeout signoff. The official [ISPD 2008 contest archive](https://www.ispd.cc/contests/08/ispd08rc.html) provides the Adaptec1 input and the independent `eval2008.pl` scorer. A practical modern follow-up is a separately frozen [OpenROAD ASAP7 Ibex configuration](https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts/tree/master/flow/designs/asap7/ibex), not a conclusion from this dataset.

## Exact task, frozen before repair

The input header describes 219,794 nets on a 324 × 324 × 6 grid with per-layer capacities and explicit capacity reductions. Route all original nets on that same grid. Rank by total overflow, maximum overflow, then tile-edge length with unit via cost, as in the official evaluator. Acceptance requires all pins connected **and zero overflow**. The frozen, untrained first routing policy picks one median-row trunk on layer 3 with perpendicular ribs on layer 4 and connects every pin by vias. It makes one proposal per net. It is an initial experiment-specific Neo routing head, not a result from a previously trained Neo checkpoint.

## Observed result

| Whole benchmark | First attempt | Failure-led overlay |
|---|---:|---:|
| Total overflow | 4,741,898 | 877,748 |
| Maximum overflow | 400 | 66 |
| ISPD wirelength including vias | 6,605,226 | 7,400,758 |
| Nets touching overload | 160,867 | 102,699 |
| Disconnected nets (union-find) | 0 | 0 |
| Route generator wall time, including file write | 1.782 s | 6.482 s |
| Acceptance | Fail | Fail |

The overlay was tried **only after** the frozen output had been scored by the official evaluator. It reduced total overflow by 81.49% and maximum overflow by 83.50%, at 12.04% higher wirelength. The objective improved but the final layout still fails the capacity bar. It is not a shortest legal route. The final route retains exactly one route per original net; selecting locally appealing routes without updating common edge occupancy is not legal aggregation.

The million count is **1,000,000 scored net-level route proposals**, not a million independently trained agents or full-chip layouts. The budget includes 69,061 proposals identical to the current incumbent; multiple proposals can also repeat other geometry. There were 134,211 accepted route updates (which can include repeated updates to one net). The search chooses alternate legal-direction layer pairs, transpose states, and trunk offsets on nets touching overloaded edges. It computes projected full-layout overflow against the shared occupancy minus the old route, adopts only strict lexicographic improvements, and restores one route before considering the next net. These are search evaluations, not neural-network training.

## Failure groups and next training notes

- The overlay cleared 58,962 of the first attempt's failing nets, while 794 previously clear nets touched overload at the end. Train/assess on net-edge interactions, not independent per-net length alone.
- 125,795 edges remain overloaded. Of these, 188 have zero effective capacity; remaining overloaded edges have a positive but exhausted capacity. Treat zero-capacity edges as exclusions in a capacity-aware maze-route proposal stage. On the second group, target groups sharing overloaded edges with history pricing and multi-net swaps; a single-net swap can miss joint improvements.
- A future learned proposal policy should log the incumbent and candidate residual-capacity interactions, crossings of zero-capacity edges, changes in total/max overflow and wirelength, and action/accept labels. Rank candidates only; do not let model scores replace the native checker. Use another placement/benchmark as held-out evaluation; no cross-design performance was measured here.

## Reproduce

Run `bash reproduce.sh /path/to/scratch` on a Linux machine with Bash, curl, Perl, unzip, g++ with C++20 support, and at least 500 MB free disk. The script pins input archives by SHA-256, tests the official score script on both supplied fixture answers, builds and runs the first stage, checks it, then runs the overlay and scores the unchanged original. Compiler: Debian g++ 14.2.0. Seed: 20261225. Generator wall times exclude official evaluation and are not contest timings. The native evaluator checks official congestion and route scores; an additional union-find pass verifies every net, including high fanout. Native source archives and generated route files are not committed. Route checksums are in readout.json.
