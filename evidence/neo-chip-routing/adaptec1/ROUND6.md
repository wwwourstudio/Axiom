# Round 6: doubled eight-branch bracket

Author: Uncle Ted.

All eight independent full-layout optimizer branches started from the exact same native-confirmed round-five route. No external solution or trained checkpoint was imported. Each branch scored 215,000 proposals; the rest of the 2,000,000 total budget was reserved for cross-branch transplant evaluation and refinement from the leading branch. Route deltas were retained in memory relative to the fixed input, but every branch was evaluated on the complete original Adaptec1 grid and independently passed the all-net connectivity check.

- Input (round 5): **430,100 total overflow / 42 peak / 7,487,562 wirelength**.
- Best whole branch (pair-heavy): **324,670 / 44 / 7,470,305**. Best single-net-only policy produced 417,408 TOF.
- Cross-branch overlay accepted 2,249 of 16,804 transplant evaluations, reducing TOF to 317,960 before refinement.
- Final native score: **277,444 / 44 / 7,504,429**. All 219,794 nets remained connected; 63,135 still touch overload. Total overflow fell 35.49% against the round-five incumbent; peak rose from 42 to 44. Official lexicographic ordering prioritizes the total. The result still fails zero-overflow acceptance.
- Actual evaluations: 2,000,000, including 229,978 joint two-net proposals (33,109 accepted). A joint proposal is counted once, not as two complete layouts. Deterministic tree cleanup is separate, not part of candidate counts. The entire generator took 104.130 s locally, excluding the native checker.

Each pair edit targets two nets using the same overflowing edge. Both old routes are removed from occupancy; candidate alternatives can be constructed against the shared residual graph. The final pair is accepted atomically only if both routes remain connected by construction and their jointly scored objective improves. A global independent union-find verifier then checks all pins and edges on each branch and the final combined route. The published Perl verifier checked the final combined route, not every contender.

Reproduce in the populated scratch working directory, with `src` set to this source directory:

```bash
echo '8fcca9379ddbd23d1e746d4a041f2491bfad7934bdd58773d1cc0ec666fdcffa  overlay5.route' | sha256sum -c
g++ -O3 -std=c++20 -pthread -Wno-return-type "$src/neo_doubling.cpp" -o neo_doubling
./neo_doubling adaptec overlay5.route doubling8.route 8 6 430100 42 7487562
perl eval2008/eval2008.pl adaptec doubling8.route
echo 'bf5032a13e4d85e46894363a7111799d17204d00ea4a9940e102b1fa3d415f1a  doubling8.route' | sha256sum -c
```
