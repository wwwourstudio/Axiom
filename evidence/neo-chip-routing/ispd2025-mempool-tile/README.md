# Neo: ISPD 2025 visible MemPool Tile, frozen transfer baseline

Author: Uncle Ted.

Ran on the owner's **Apple M1 arm64 Mac** from blank routing occupancy. Official visible case `mempool_tile_wrap`: 136,120 nets, 428 × 428 GCells, 10 layers. This is an actual full global-route output, not detailed routing, DRC, tapeout, or a GPU workload. No competitor route input, paid service, training, or post-grade repair was used before this run.

## Native results

| Measurement | Result |
| --- | ---: |
| Official open nets | 0 |
| Official incomplete nets | 0 |
| Independent union-find pin coverage/connectedness failures | 0 |
| Official congestion cost | 3,094,132.6280 |
| Wirelength cost | 10,576,134.7568 |
| Via cost | 3,685,436.0000 |
| Standalone aggregate cost | 17,355,703.3848 |
| Unit planar edges / adjacent vias | 1,913,776 / 921,359 |
| Router wall time including parse & write (one Mac run) | 7.46 s |
| Maximum resident set size | 89,866,240 bytes |

The public visible-table Hippo (overall first-place team) congestion is 3,019,425.0695; Neo is 74,707.5585 worse, or 2.47% higher. RL-Route (overall second) has the lowest visible MemPool congestion among the published top three at 2,478,317.562; Neo is 24.85% higher. It's MyRoute (overall third) published 3,469,019.268. The contest also grades timing (WNS, TNS), power and runtime-adjusted composite on blind cases, so this standalone grade cannot establish overall rank or superiority. Mac timing is not a comparative leaderboard runtime. Forked OpenROAD PPA was not run. The official evaluator intentionally returns 1 after reading/grading; check its textual evidence, not a generic shell zero-success assumption.

## Policy and handoff

One complete frozen policy: exact access-point lists, 100 tile buckets visited round-robin by decreasing net span within tile, min-cost preferred-direction trunk candidates with diverse XY offsets and multiple metal pairs, immediate route occupancy reservation, and independent unit-edge connectivity check. M1 is via-only. Every emitted wire/via uses the actual 4,200-unit GCell center and vias are split into adjacent layers. This baseline used one CPU thread. A prior synthetic Metal candidate-cost test is separate and not attributed to this full-route runtime.

The current policy uses a congestion pressure surrogate only; it does not optimize the native cost's exponential stacked-via footprint or pin slack. Next atomization: extract exact per-net wire/via footprint deltas with source-route hash; add conflict-aware transactions with deterministic regrade; overlay only a better native-verified layout and eventually check the same forked OpenROAD timing/power flow. Lower congestion still does not mean routing is DRC-complete.

## Reproduce

Run from an isolated empty work directory containing the two source files:
```sh
python3 fetch_official.py
c++ -std=c++17 -O3 neo_cpu.cpp -o neo_cpu
c++ -std=c++17 -O3 official/evaluator.cpp -o official/evaluator
./neo_cpu official/mempool_tile_wrap.cap official/mempool_tile_wrap.net neo_cpu.route > route_cpu.log 2>&1
rc=0; ./official/evaluator official/mempool_tile_wrap.cap official/mempool_tile_wrap.net neo_cpu.route > grade_cpu.log 2>&1 || rc=$?
test "$rc" = 1
grep -Fx 'Number of open nets : 0' grade_cpu.log
grep -Fx 'Number of incompleted nets : 0' grade_cpu.log
shasum -a 256 neo_cpu.route
```

Selective fetch takes about 12.8 MB over HTTP Range, validates member CRC and size, and does not fetch any entrant routes. Reserve a few hundred MB of local disk (the route alone is 134,606,757 bytes). The router emits every net block and an independent pin-coverage and connected-net test before serialization.

| Artifact | SHA-256 |
| --- | --- |
| `mempool_tile_wrap.cap` | `6d7c0ccbd8c0b7b94a6d87d7027ff87b05a9c027e9e854d80de5dfeb46f88e48` |
| `mempool_tile_wrap.net` | `0e6b9ce60ae88b46f0473645b1c33fa0e96f2617374218dac979c9eb954f75be` |
| Organizer `evaluator.cpp` (unmodified) | `ab9deb261479808c1894f77bc7f57457d437bbc2984a647991a6c4e4defa7b49` |
| Frozen `neo_cpu.cpp` | `0c15d74dd3066eb967cbff294f9ef7f5404ffe0e35c068f2d3d7a7aa41f31a41` |
| Mac `neo_cpu.route` | `563135b80d2a763fc46e7cfe81c8abca51e9e5882ecdf44315466e2b199761a8` |

Sources: [organizer contest page and archive](https://www.ispd.cc/contests/25/index.html), [contest rules and visible results](https://github.com/liangrj2014/ISPD25_contest/blob/main/index.md), [official archive](https://www.ispd.cc/contests/25/ISPD2025_benchmarks.zip). 
