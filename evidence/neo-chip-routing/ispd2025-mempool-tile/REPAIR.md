# Exact-congestion Mac repair: four-way tournament

Author: Uncle Ted.

Start: frozen Mac route SHA-256 `563135b80d2a763fc46e7cfe81c8abca51e9e5882ecdf44315466e2b199761a8`, 136,120 nets and official congestion 3,094,132.6280. Four independent layouts started from that same incumbent. Same unchanged organizer evaluator checked all four. This is not four independent blank designs; each is an exact-score repair branch.

| Branch | Policy ranking | Distinct proposals within nets | Net visits | Accepted whole-net replacements | Official congestion |
| --- | ---: | ---: | ---: | ---: | ---: |
| 0 | Marginal removal benefit | 25,000 | 70 | 69 | **2,897,577.9294** |
| 1 | Benefit normalized by route size | 25,000 | 72 | 71 | 2,919,945.1206 |
| 2 | Benefit weighted by span, wider lanes | 25,000 | 55 | 53 | 2,951,445.2285 |
| 3 | Benefit weighted by tile, wider layer pairs | 25,000 | 49 | 48 | 2,948,244.2749 |

Every output had **0 open, 0 incomplete** in the organizer grader and no independent connectedness or pin coverage errors. Counts are distinct within an individual net and branch, not a claim of no repeated geometries across independent branches.

Winner improves 6.35% from frozen baseline and is **4.04% lower congestion** than published Hippo visible MemPool component (3,019,425.0695). It remains 16.92% higher than published RL-Route visible congestion (2,478,317.562). Wirelength cost increased 58,302.6549 and via cost increased 27,680.0000 from baseline. Standalone aggregate decreased 110,572.0437. No full contest score, timing, power, speed ranking, or detailed DRC claim.

Physical footprints: canonical unit-layer edges, each wire increments demand two half-units, a stacked via not touching the net's wire on its lower endpoint adds a half-unit to each adjacent preferred planar edge (or two at boundary). Zero-capacity and positive-capacity evaluator terms remain separate. Branches accept a strictly better full sparse delta at the current occupancy, never a stale estimate. Independently computed initial overflow agrees with organizer to under 0.0001 before rounding (floating summation order).

Reproduce after [frozen baseline](README.md), using the same official bytes and original `neo_cpu.route`:
```sh
c++ -O3 -std=c++17 neo_exact_repair.cpp -o neo_exact_repair
for p in 0 1 2 3; do
  ./neo_exact_repair official/mempool_tile_wrap.cap official/mempool_tile_wrap.net neo_cpu.route "exact-p$p.route" 25000 "$p"
  rc=0; ./official/evaluator official/mempool_tile_wrap.cap official/mempool_tile_wrap.net "exact-p$p.route" > "exact-p$p-grade.log" || rc=$?
  test "$rc" = 1 || exit 1
  grep -Fx 'Number of open nets : 0' "exact-p$p-grade.log" || exit 1
  grep -Fx 'Number of incompleted nets : 0' "exact-p$p-grade.log" || exit 1
done
shasum -a 256 exact-p*.route
```

Route SHA-256:

- B0 `95a78f7f6701500c21987545d26fa374603481c9b19be5ebef4bd500523c380a`
- B1 `6200864681edc1402f8f25a3ccd79cc8bd7dc151dc4243d918e68318294d0ee3`
- B2 `1652b6bab8cf18ea2428ef95da39e6727917800ec25b475f60aa4ed39da8cfee`
- B3 `f1d196ff8a0514a2be731e00cf6570923df96ba3711fba2ac76c250bdaada601`

Source SHA-256 `4fbacb3f53138980a3c5fc58b1549cf2299e1e88ca40d4ae1ad96c776896a68e`. Large output stays on the owner's Mac. See [organizer visible comparison table](https://github.com/liangrj2014/ISPD25_contest/blob/main/index.md#leaderboard).
