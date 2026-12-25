# Canceled 64-branch continuation and exact congestion diagnosis

Author: Uncle Ted.

This run was explicitly stopped to restart from blank occupancy. It is **not** a completed 64-branch, 16M experiment. Thirteen branches logged 3,120,000 exact proposal evaluations in total, including 244,800 multi-net region proposals, of which zero were accepted. Additional work may have been in flight; it was not counted. The best logged complete branch scored a provisional 228,508 total overflow before the planned global merge. No final merged route was generated or natively scored. The unchanged verified incumbent remains 230,090 / 44 / 7,539,128 on the full original Adaptec1 grid, no disconnected nets. Its SHA-256 remains `f8daa5d03ed9adda844c6f4e534d0199513a4ff2142613b8661c8e54f015cda6`.

The new regional candidates simultaneously removed 3–5 routes that shared a collapsed XY bottleneck, proposed replacements, and kept only strict improvements of the exact full-design score. Wide forced substitution did not succeed in this tested sample; it does not rule out all coordinated spatial rerouting methods. The stopped-run source and partial branch log are included so the negative evidence is reproducible and not silently folded into the 19M verified workflow.

## Exact spatial lower bound with fixed planar geometry

An all-edge sum on the independently checked incumbent found that collapsing occupancies and capacities across layers at each same-direction XY edge leaves an overflow floor of **229,444**. This is **99.72%** of measured TOF, so layer reassignment with unchanged planar paths can remove at most **646** overflow. It is not a lower bound after rerouting planar geometry. 24,151 projected XY edges are over capacity; used zero-capacity edges contributed 120 overflow. Rebuilding paths spatially must do the main work.

Most overloaded 32×32 windows under that aggregate measure:

- x64–95, y160–191: 23,166
- x64–95, y96–127: 22,508
- x64–95, y192–223: 19,940
- x96–127, y192–223: 18,022
- x96–127, y128–159: 15,778

Run `g++ -O2 -std=c++20 -pthread -Wno-return-type frontier_heat.cpp -o frontier_heat`, then `./frontier_heat adaptec doubling32.route` with the files pinned above, to reproduce the measured breakdown. This does not run any candidate search.
