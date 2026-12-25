# Round 5: combine winning layouts and search wider corridors

Author: Uncle Ted.

Stopped after the requested bounded final batch. The winning route was pinned to the native-verified hotspot-first layout from round 4 and does not change the original 324 × 324 × 6 Adaptec1 routing problem, its 219,794 nets, or the contest scoring order.

| Checkpoint | Total overflow | Maximum overflow | Wirelength with vias |
|---|---:|---:|---:|
| Frozen first attempt | 4,741,898 | 400 | 6,605,226 |
| First 1M proposal overlay | 877,748 | 66 | 7,400,758 |
| Targeted edge-detour round | 618,336 | 54 | 7,377,484 |
| Multi-edge maze round | 515,742 | 50 | 7,520,948 |
| Tournament winner | 498,086 | 44 | 7,529,275 |
| **Final overlay** | **430,100** | **42** | **7,487,562** |

The final native global-routing score is 90.93% less total overflow than the frozen first attempt and 13.65% less than the tournament winner. Wirelength is 13.36% higher than the frozen first attempt but 0.55% lower than the tournament winner. The all-net connectivity checker found no disconnected nets. **The result does not pass the original capacity criterion:** 68,331 nets still touch 77,770 overloaded edges, of which 169 have zero effective capacity.

## How the independent layouts were overlaid

| Challenger tested on the live global layout | Exact candidates | Accepted transplants | TOF after |
|---|---:|---:|---:|
| Wide corridor | 3,597 | 2,492 | 487,438 |
| Balanced | 3,247 | 1,652 | 482,056 |
| Maze first | 2,471 | 936 | 479,132 |

These 9,315 evaluations and 5,080 wins are included in the 1,000,000 final-round budget. Weighted tree/leaf cleanup then removed exactly 95,620 redundant unit edges, from no disconnected nets to no disconnected nets; it was not counted as candidate scoring. After cleanup: **457,340 / 42 / 7,448,476**. Remaining budget: 707,525 heat-guided corridor candidates and 283,160 heat-guided bounded maze candidates, with 174 and 4,653 accepted, respectively. 254,053 heat proposals identical to the local incumbent count in the exact-scoring budget; other repetitions are possible. 2,261,263 cheap lane prescreens and 376 proposals rejected before scoring do not count. Local elapsed 40.121 s. Across five batches exactly five million net-level proposals were scored; the four independent complete competing layouts were all in round 4.

This route is a reproducible congestion frontier, not a claim of a legal shortest or production-ready route. The strongest next test is a coupled reroute on selected hot conflict components, comparing exact combined score after atomic changes and retaining this incumbent until the native checker passes on an improvement.

Run `bash reproduce_round5.sh /path/to/scratch` after the prior stages. Output route SHA-256 `8fcca9379ddbd23d1e746d4a041f2491bfad7934bdd58773d1cc0ec666fdcffa`. Only code, measurements and hash commitments are checked in, not the benchmark archives or large route data.

## Scope and proof boundary

The checker is the independent official ISPD 2008 global-router evaluator, and a union-find pass separately verifies all original nets, including very high fanout. Wirelength counts tile-level planar units plus unit vias. Capacities may remain oversubscribed; a reproducible hazard map is not a design rule check, timing closure, foundry signoff, or a certified shortest route. Run time excludes the native checker.

The final experiment used the existing route tournament, not simulated agents with language or model checkpoints. A transplant is one challenger route for one net evaluated against the current combined full-layout resources. At most one proposal wins per adopted net and only strict global tuple improvements are kept. The contender patches were not superimposed as unordered geometry. Weighted Kruskal and recursive non-pin leaf trimming only removed edges, with all-net connectivity rechecked. The broader search ranked spatial corridors by capacities collapsed across routing layers and used bounded 3-D Dijkstra paths for congested sections. Its heuristics only propose; the exact global capacity tuple decides. No two-net joint swaps or model training were performed; both are distinct next experiments.
