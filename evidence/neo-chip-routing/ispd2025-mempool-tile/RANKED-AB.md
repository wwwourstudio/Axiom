# Held-out live Neo candidate priority A/B on Apple M1 Mac

Author: Uncle Ted.

No model deployment. Scope: real previously unseen net/tile candidate search from the already natively verified four-branch winner, exact original congestion 2,897,577.9294. Starts from same complete route SHA `95a78f7f6701500c21987545d26fa374603481c9b19be5ebef4bd500523c380a` on every arm. All 15 tiles in the 100k training, validation, and test notes were excluded; the scored 256 nets did not occur in any model-development split. Each arm shared the same net ordering and 90,005 candidate geometry sequence (audit pool hash `3297339317584900655`), with 8 exact new-candidate scores per net, 2,048 per arm, 8,192 across four arms. Prediction does not make commits; accepted changes have passed exact current-state objective scoring and independent connected-edge/via checks.

## Native organizer results

| Arm | Congestion | Replacements | Router wall time |
| --- | ---: | ---: | ---: |
| Seeded random | 2,726,337.4705 | 226 | 3.88 s |
| Existing congestion surrogate | **2,708,496.8563** | **251** | **3.71 s** |
| Trained ridge | 2,721,639.2606 | 233 | 5.18 s |
| Trained 737-parameter JEPA-style head | 2,721,884.8785 | 235 | 5.17 s |

Each full route: 136,120 nets, 0 open/incomplete per native organizer and independent connectivity. Single end-to-end router wall measurements include parse/write, not organizer grading, sequential arms on the same Mac. C++/NumPy model output parity: 101 feature rows, both ridge and head outputs, max absolute error 7.55e-15. The head beat random but lost to both established local alternatives, so it is **not promoted**. Offline held-out ranking regret against ridge did not transfer to the actual limited live routing budget. The next proposal should preserve deterministic routing, add broader spatial feedback context, and repeat fresh held-out testing rather than inflate model claims.

The verified deterministic winner lowered congestion by 6.53% versus tournament incumbent, 10.30% below Hippo public visible MemPool, still 9.29% above RL-Route visible congestion. The standalone weighted wire/via/congestion total for winner was 17,150,524.0123. Contest timing/power/overall rank and detailed DRC remain untested. Existing published contestant routes were not consumed.

## Reproduce

1. Reproduce the [frozen route](README.md), [repair branches](REPAIR.md), and [candidate notes](TRAINING-NOTES.md).
2. Reproduce the model using [the trainer](jepa/), or decode the checked-in checkpoint with `python3 -c 'import base64,pathlib as p; d=p.Path("jepa/real"); d.mkdir(exist_ok=True); (d/"head.npz").write_bytes(base64.b64decode(p.Path("jepa/head.npz.b64").read_bytes())); (d/"summary.json").write_bytes(p.Path("jepa/summary.json").read_bytes())'`.
3. `python3 export_ranked.py` (NumPy), then `python3 make_ranked.py` and `c++ -O3 -std=c++17 neo_ranked_ab.cpp -o neo_ranked_ab`.
4. For each arm 0 through 3: `./neo_ranked_ab official/mempool_tile_wrap.cap official/mempool_tile_wrap.net exact-p0.route ranked-aARM.route 256 ARM ranked-head.txt ranked-excluded-tiles.txt`. Grade each output with unchanged official evaluator. See raw [Mac evidence](ranked-ab-mac.log).

Route SHA-256:
- Random `fb2d394cd55763d68ad19f4da89aeee61c245f3a7c6cdd225533f447ffecd2c0`
- Existing surrogate winner `a41eb54335d001c034145bab6f12669c78b0ff052e9a6a01118664413bd5824c`
- Ridge `992f3b10adea1df0c413cd5d3fe1c88716ca4921ad0723e54451ecc903c21d5a`
- Learned `c1501cbfe7fe9c5aaab7c785e3f50832a45c62dd9b92507a2e726cc665ff7613`

Generated C++ SHA `9550b1238ef7f01e62c13dbc69dd337596c17a8d6d43ab55a13eca111b9b1036`. Portable frozen head text SHA `69b85b827b09ae71d6469d736e18fa573f7ddf862024eee9856bbbeea6fead49`. Big routes stay local on owner's Mac.
