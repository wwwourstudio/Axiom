# Real routing training data: deterministic replay

Author: Uncle Ted.

This dataset is a derivative of the public ISPD2025 visible MemPool Tile benchmark. It was generated on the owner's M1 Mac by replaying the four 25,000-candidate branches from the exact frozen baseline. Candidate logging and independent union-find checks were added without changing the search. **All four resulting route files matched their previously organizer-graded files byte-for-byte.** These are actual scored route candidates, not generated synthetic targets.

- 100,000 verified-connected candidates, 25,000 per branch.
- 106 distinct nets and 15 distinct tiles; strongly concentrated on hotspot nets.
- 63,254 candidates improve the relevant local incumbent's congestion; 241 final net replacements were chosen across the four independently scored branches.
- Notes retain rejected choices as well as accepted ones. No weighting or sampling is applied.
- No random seed: deterministic branching and stable net traversal. Snapshot index labels one's branch occupancy immediately before routing that net.
- Each target is an exact sparse change in native congestion score relative to the branch's current net route. This does not label WNS, TNS, or power.
- The whole layouts pass the official grader, but each candidate's target is computed with the corresponding exact-evaluator convention, not by independently invoking the full official binary 100,000 times.

### Fields and data separation

Stable branch/net/tile/candidate identifiers; net span and pin count; old and proposed geometry counts including vias; changed footprint half-demand and capacity summaries; axis, track and H/V layer; exact score delta; connectivity validation flag; chosen flag. Only pre-decision features are admissible for a learned router's input. The exact score delta, chosen flag and post-decision metrics are targets or audit fields, never features. Hold out entire tiles and exclude any shared nets across splits. Established score parity and native final whole-layout legality still gate a model's suggestions.

### Recreate

After reproducing `REPAIR.md` and the frozen route:
```sh
python3 make_noted.py
c++ -O3 -std=c++17 neo_exact_repair_noted.cpp -o neo_exact_repair_noted
mkdir -p notes
for p in 0 1 2 3; do
  ./neo_exact_repair_noted official/mempool_tile_wrap.cap official/mempool_tile_wrap.net neo_cpu.route "notes/replay-p$p.route" 25000 "$p" "notes/branch-p$p.csv" || exit 1
  cmp "exact-p$p.route" "notes/replay-p$p.route" || exit 1
done
{ head -1 notes/branch-p0.csv; for p in 0 1 2 3; do tail -n +2 "notes/branch-p$p.csv"; done; } > notes/candidates-100k.csv
shasum -a 256 notes/candidates-100k.csv
```

SHA-256:
- Combined CSV: `ebc3d70ede389e0928b00664fd9bc22cbe7ba0b708d05e9edd36cd1e2ee2ce14`.
- Branch 0: `d55de15a8d0f7ce058e20e4a5bba045cd12457bb1362fe04b8c00341b744f1af`.
- Branch 1: `85aa93c60acdeb5b3f48badbf5d3d90bc92a72de58471479345005a79be63aa4`.
- Branch 2: `ce008a3ad204ba4e84347e5a7218060acd60abd79fb8200bd6cc8b0377481a69`.
- Branch 3: `460ac8709f0c3f09e5de185a709905cb6dab2d4176136348837e92e17df718ca`.
- Generator: `de9f1a3ec1197db992ac3feccd3b3e6a5fb35d68040cc2c0faaf077bf03807a8`.

Large raw files stay local; this is reproducibility evidence, not a pretrained model claim.

Local archive: lossless deterministic gzip (`gzip -n -c`), 4,608,732 bytes, SHA-256 `d00dd73756da5b345250cdbc619469e30fe3f65eb67f2eeee4fc2a1473b71b33`. Decompressed bytes were explicitly compared with the 15,006,280-byte original CSV, which was retained. No raw notes were uploaded.
