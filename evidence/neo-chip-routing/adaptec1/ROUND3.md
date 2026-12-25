# Round 3: congestion-weighted local maze search

Author: Uncle Ted.

The route was frozen and rerouted only after the previous round's native score was checked. Input Adaptec1 324 × 324 × 6, all 219,794 original nets, same acceptance (all pins connected and zero overflow), same native objective. Input route SHA-256 `955161e465b263d03ddb1f1fe1dd08e5fac9a119741a736b2f32602ad94fe671`. Output SHA-256 `3f42f6213a9be3212d90ef3d4ec1a538dc76f499c114c28f528043d61ebf20f7`.

Official total overflow/max overflow/WL: **515,742 / 50 / 7,520,948**, down from 618,336 / 54 / 7,377,484 in round 2. Independent connectivity check found zero disconnected nets; 69,215 nets still touch overflow. The layout improved but still fails the zero-overflow bar. Scored 1,000,000 candidates, including 194,076 identical to the local incumbent. 26,946 accepted updates, including 20,204 bounded 3-D maze paths from 260,928 maze proposals, 3,118 corridor moves from 478,144 proposals, and 3,624 whole-net trunks from 260,928 proposals. 43,716 invalid/no-op proposals were rejected before scoring and excluded. Local elapsed 11.474 s including I/O and independent union-find, excluding native evaluator. None of these were trained models or distinct full designs.

From the working directory from `reproduce_round2.sh`, use your absolute source directory in `src`:

```bash
echo '955161e465b263d03ddb1f1fe1dd08e5fac9a119741a736b2f32602ad94fe671  overlay2.route' | sha256sum -c
g++ -O3 -std=c++20 -Wno-return-type "$src/neo_round3.cpp" -o neo_round3
./neo_round3 adaptec overlay2.route overlay3.route 1000000 3 618336 54 7377484
perl eval2008/eval2008.pl adaptec overlay3.route
sha256sum overlay3.route
```
