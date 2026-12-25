# Round 4: four-way routing tournament

Author: Uncle Ted.

All branches were independently initialized from the same exact previously verified round-3 layout (SHA-256 `3f42f6213a9be3212d90ef3d4ec1a538dc76f499c114c28f528043d61ebf20f7`). The physical input, objective weighting, and zero-overflow acceptance threshold stayed fixed. Each separate full-layout branch scaled its own proposal families (coordinates, layers, maze and trunk moves), with its own deterministic seed and 250,000 exact projected-layout candidate evaluations. No branch modified another branch. The total was one million actual scored proposals across four whole layouts, not one million distinct layouts or autonomous agents. The complete finalist ranking and route checksums are in `tournament4.json`.

| Policy | Total overflow | Max overflow | Wirelength incl. vias | Disconnected |
|---|---:|---:|---:|---:|
| Common round-3 input | 515,742 | 50 | 7,520,948 | 0 |
| Balanced | 502,492 | 50 | 7,536,132 | 0 |
| Maze first | 505,634 | 50 | 7,534,931 | 0 |
| Wide corridor | 498,836 | 48 | 7,544,408 | 0 |
| **Hotspot first** | **498,086** | **44** | **7,529,275** | **0** |

We recomputed the global objective and ran independent all-net union-find on each result. The official ISPD Perl evaluator confirmed both finalists exactly (hotspot first, wide corridor). The other two scores use the model’s full global-graph scorer, not the Perl checker. All four still fail the zero-overflow condition. The winner reduces total overflow by 3.42% and max overflow by 12% versus the common input, but nets touching overflow increased (69,215 to 70,547); this is reduced severity, not universally better routes.

Reproduce from the scratch directory used in the previous round, with `src` set to the absolute path of this source folder:

```bash
echo '3f42f6213a9be3212d90ef3d4ec1a538dc76f499c114c28f528043d61ebf20f7  overlay3.route' | sha256sum -c
g++ -O3 -std=c++20 -Wno-return-type "$src/neo_tournament.cpp" -o neo_tournament
for b in 0 1 2 3; do
  ./neo_tournament adaptec overlay3.route "fork4-${b}.route" 250000 4 515742 50 7520948 "$b" "$((20261300+b))"
done
for b in 3 2; do perl eval2008/eval2008.pl adaptec "fork4-${b}.route"; done
sha256sum fork4-*.route
```
