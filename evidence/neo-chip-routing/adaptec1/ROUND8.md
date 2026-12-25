# Round 8: 32 independent layouts and eight million scored proposals

Author: Uncle Ted.

All 32 complete-layout branches cloned the same unchanged native-verified Adaptec1 incumbent (249,602 total overflow, maximum edge overflow 44, wirelength 7,520,450, zero disconnected nets). The optimizer ran four concurrent C++ threads; these are optimizer branches with distinct deterministic seeds, not 32 operating-system processes or trained agents. Each branch spent 240,000 exact evaluations (7,680,000 together); only 320,000 were reserved for globally scored branch-delta transplant and refinement. The benchmark, pin sets, edge capacities and lexicographic objective stayed fixed. No proprietary chip file or external reference routes were imported.

| Checkpoint | Total overflow | Maximum overflow | Wirelength |
|---|---:|---:|---:|
| Initial frozen single attempt | 4,741,898 | 400 | 6,605,226 |
| 1M: initial targeted overlay | 877,748 | 66 | 7,400,758 |
| 1M: detours from the verified overlay | 618,336 | 54 | 7,377,484 |
| 1M: maze routing | 515,742 | 50 | 7,520,948 |
| 1M: four-layout winner | 498,086 | 44 | 7,529,275 |
| 1M: four-layout cross-overlay and heat repair | 430,100 | 42 | 7,487,562 |
| 2M: eight-layout bracket | 277,444 | 44 | 7,504,429 |
| 4M: 16-layout bracket | 249,602 | 44 | 7,520,450 |
| **8M: 32-layout bracket** | **230,090** | **44** | **7,539,128** |

19,000,000 candidate evaluations in total, across the eight budgeted stages after the frozen first attempt. Evaluation counts include repeated route proposals; they are not counts of unique designs. The 32-branch round's final grade was independently confirmed by the official ISPD Perl evaluator. A separate all-net union-find check found zero disconnected nets in all 32 layouts and the combined candidate. The native evaluator checked the final combined layout, not all 32 branches.

Total overflow fell 7.82% from the round-seven incumbent and 95.15% from the frozen starting point. Maximum overflow stayed at 44 in this bracket. The global routing result still **fails the zero-overflow acceptance criterion**: 50,590 nets touch 45,246 overloaded edges, of which 60 have zero effective capacity. Wirelength is 14.14% above the frozen first attempt. There was no detailed-routing, timing, manufacturing, or signoff check.

Best full branch #1 scored 243,924 / 44 / 7,529,237. Sequentially merging compatible branch deltas accepted 3,353 of 25,691 evaluated transfers, reaching 237,582 before refinement. Refinement scored 294,309 candidates, accepted 2,933, and deterministic tree/leaf cleanup removed another 6,409 redundant unit edges, outside the proposal count. Across the exact 8,000,000 evaluations, 2,134,536 were atomic two-net proposals, with 31,220 accepted. Candidate-generator elapsed time was 351.677 s locally, excluding the checker.

## What to try next

Pair-acceptance rates dropped from 14.40% in the 2M bracket to 3.51% in the 4M bracket and 1.46% in the 8M bracket. The extra search is still helping, but blind doubling yields fewer breakthroughs and does not establish that this heuristic will reach zero. Before another larger bracket, freeze this checkpoint and try coordinated multi-net rip-up in the remaining XY hotspots with an explicit congestion history and alternate routing windows. Allow temporary worsening only inside a candidate branch, and retain a replacement only after independent exact grading. The published historical zero-overflow reference on this benchmark is a feasibility reference, not a part of Neo's input.

## Reproduce

From the scratch directory with the route for round seven, set `src` to the absolute directory containing the checked-in source. The previous round committed the same `neo_doubling_pairs.cpp` used here (SHA-256 `aac685a3bed4c3d1299af8e6a8de6cdc63feb2d3caed4eb1c8a9a39d8872c3fb`).

```bash
echo 'fcb02b65555eb869fbb26e63feab006a9223072d5e52d1e2ba9d61dafbd0a145  doubling16.route' | sha256sum -c
g++ -O3 -std=c++20 -pthread -Wno-return-type "$src/neo_doubling_pairs.cpp" -o neo_doubling_pairs
./neo_doubling_pairs adaptec doubling16.route doubling32.route 32 8 249602 44 7520450
perl eval2008/eval2008.pl adaptec doubling32.route
echo 'f8daa5d03ed9adda844c6f4e534d0199513a4ff2142613b8661c8e54f015cda6  doubling32.route' | sha256sum -c
```
