# Round 7: 16 independent branches, four-million budget

Author: Uncle Ted.

Input: exact round-six native-verified route `bf5032a13e4d85e46894363a7111799d17204d00ea4a9940e102b1fa3d415f1a`, score 277,444 total overflow / 44 maximum overflow / 7,504,429 wirelength. The official ISPD task, 219,794 original nets, and zero-overflow acceptance did not change.

The 16 forks each evaluated 240,000 exact proposals, then the 160,000 reserved evaluations went to conflict-aware cross-branch transplants and refinement. Eight forks used joint two-net moves, with the other eight exploring variant single-route policies. The native-verified output was **249,602 / 44 / 7,520,450**: 10.04% lower total overflow compared with the input, equal max overflow, and 0.21% higher wirelength. All nets connected. Still **not a zero-overflow pass**: 57,585 nets touch overflow, 51,684 overloaded edges, 79 with zero effective capacity.

The strongest branch (#11) reached 262,100 / 44 / 7,518,323. The merge accepted 4,252 of 23,531 candidates and reduced TOF to 253,242. Refinement evaluated 136,469 further candidates; connectivity-preserving cleanup pruned 2,066 redundant edges independently. Across the complete 4,000,000 scored budget there were 733,411 joint atomic proposals with 25,710 accepted. Includes repeated proposals and proposals across the independent branch snapshots, not unique physical layouts. Generator wall time 124.269 s excluding official verification.

```bash
echo 'bf5032a13e4d85e46894363a7111799d17204d00ea4a9940e102b1fa3d415f1a  doubling8.route' | sha256sum -c
g++ -O3 -std=c++20 -pthread -Wno-return-type "$src/neo_doubling_pairs.cpp" -o neo_doubling_pairs
./neo_doubling_pairs adaptec doubling8.route doubling16.route 16 7 277444 44 7504429
perl eval2008/eval2008.pl adaptec doubling16.route
echo 'fcb02b65555eb869fbb26e63feab006a9223072d5e52d1e2ba9d61dafbd0a145  doubling16.route' | sha256sum -c
```

Run these commands from the scratch working directory used in the prior rounds, setting `src` to the absolute source directory.
