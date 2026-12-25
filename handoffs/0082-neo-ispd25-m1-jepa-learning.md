# Session 0082 — M1 routing, JEPA learning and independent instances

Author: Uncle Ted.

Date: 2026-12-24 Central (2026-12-25 UTC). Continuation of [0081](0081-neo-shader-diffusion-chip-routing-m1.md).

## Verified outcomes
- ISPD 2025 visible MemPool Tile (136,120 nets), on the user's Apple M1 iMac (8 CPU cores, 8 GPU cores, 8 GB unified RAM): first complete CPU route 3,094,132.6280 congestion; 100,000 actual candidate evaluations improved to 2,897,577.9294. The subsequent native held-out tournament obtained **2,708,496.8563**; zero open or incomplete nets and independent connectivity checks. Lower is better. This is 10.30% lower than Hippo's published 3,019,425.0695 component, but 9.29% higher than RL-Route's 2,478,317.562. Timing, power and overall contest score were not measured. [Official contest](https://www.ispd.cc/contests/25/index.html); [published visible leaderboard](https://github.com/liangrj2014/ISPD25_contest/blob/main/index.md#leaderboard).
- [Route code, exact checker logs and restoration](../evidence/neo-chip-routing/ispd2025-mempool-tile/), main checkpoint `b58bb93569b213acf6a0a6e8c95cb4daf822cebd`. Winning route SHA256 `a41eb54335d001c034145bab6f12669c78b0ff052e9a6a01118664413bd5824c`. Full files remain local; no raw notes publicly uploaded.
- The independent Metal scoring probe achieved exact CPU/GPU parity across two million synthetic candidate path scores; warm GPU dispatch+wait 2.021 ms versus single-thread CPU 11.251 ms (5.57×). [Source](../evidence/neo-chip-routing/metal-route-score/). Not an end-to-end GPU router.
- [JEPA/Neo runtime package](../evidence/neo-research-frontiers/jepa-neo-package/): two instances used the actual persisted teacher checkpoint, with isolated updates and notes; fork inherited state without changing parent. Independent Lean replay, Rust and vision adapter fixtures checked. The teacher has 262 trained parameters, not a general language model.

## Learning evidence: retain both wins and failures
100,000 exact checked route candidate records were preserved losslessly locally; source and manifest in the routing evidence. Dataset SHA256 `ebc3d70ede389e0928b00664fd9bc22cbe7ba0b708d05e9edd36cd1e2ee2ce14` (uncompressed 15,006,280 bytes). Gzip archive SHA256 `d00dd73756da5b345250cdbc619469e30fe3f65eb67f2eeee4fc2a1473b71b33` (4,608,732 bytes).

Separate [737-parameter chip JEPA-style predictor](../evidence/neo-chip-routing/ispd2025-mempool-tile/jepa/) trained on 50,078 rows, validated on 23,364, and held out 26,558; disjoint nets/tiles. It reduced mean selected regret by 18.4% versus ridge in 64 held-out groups, but ridge had slightly better sign accuracy and MAE. Original math weights unchanged.

Live routing comparison: identical initial checkpoint, frozen order, 256 new nets outside note tiles, same 90,005 geometric candidates and 2,048 exact checks per arm. Native final results:

| Ranking | Congestion | Wall seconds |
|---|---:|---:|
| Random | 2,726,337.4705 | 3.88 |
| Existing heuristic (winner) | 2,708,496.8563 | 3.71 |
| Ridge | 2,721,639.2606 | 5.18 |
| Learned JEPA | 2,721,884.8785 | 5.17 |

All four complete and connected. C++/NumPy predictor parity maximum error 7.55e-15 on 101 examples. **Do not promote the learned ranking head**: it improved on random but not the incumbent; feature extraction and inference cost matter. Preserve incumbent winner and the negative training evidence.

## Next reproducible step
Keep fixed benchmark, checker, holdout and resource budget. Diagnose incumbent-vs-learned ranking errors; train on fresh legal candidate feedback from separate tiles or designs, with exact reranking and no holdout leakage. Recheck independent pin connectivity and compare full timing/power before claiming overall contest performance. Use new complete layouts if evaluating transfer, not count candidate edits as complete chips. Do not convert preliminary results into production defaults or publish private customer notes.

Suggested WorkBenchQ lab integration: reusable prototype teacher/worker/verifier workflow with per-lab isolated learning state and curated permissioned seed evidence. This is a recommendation only; no product rollout authorized in this session.

Earlier clean twelve-goal Lean exam and eight-million-note archive were verified and backed up privately, as detailed in 0081. The physical Yang–Mills mass-gap theorem remains open.
