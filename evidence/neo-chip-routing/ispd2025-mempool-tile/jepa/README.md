# Chip-routing prediction head (research checkpoint)

Author: Uncle Ted.

## Scope
This separate, small JEPA-style predictive head learns a mapping from a proposed routing edit's pre-state/footprint summary to the frozen signed-log embedding of its exact local congestion-score delta. It does not modify the Lean/math teacher, fabricate timing/power estimates, replace the official evaluator, claim general JEPA pretraining, or certify the router. The head is not promoted to production route selection.

Real data: 100,000 connected candidate proposals (25,000 in each of four deterministic observation-only Mac replays), 106 unique net IDs, 15 tiles, 63,254 strictly improving local candidates, 241 final accepted edits. All four replay layouts matched the corresponding existing native-checked outputs byte for byte. Local labels are exact native-formula sparse objective differences; native official full-layout scoring remains required. Source routing checkpoint: `2ff682a53d8901ccb43782288ec008a7c78cc4ac`. CSV SHA-256 `ebc3d70ede389e0928b00664fd9bc22cbe7ba0b708d05e9edd36cd1e2ee2ce14`; raw CSV remains separately preserved, not included in Git. Every candidate is not a full native route check. Data is concentrated in 106 nets and a small number of tiles, not 100,000 independent problem-solving trajectories.

## Frozen held-out experiment
Whole tiles held out (46, 50, 53); separate validation tiles (47, 60, 8). Any net ID crossing the held-out boundaries is excluded from training. Train 50,078; validation 23,364; test 26,558 candidate rows. 21 context features, 32 tanh units, 737 parameters, Adam, best validation epoch 8. Frozen target encoder uses signed log, training-only normalizers. Mean and ridge baselines use identical feature/target transforms and groups. Result:

| Metric, lower is better unless indicated | Mean | Ridge | Learned head |
|---|---:|---:|---:|
| Signed-log MAE | 7.00625 | 4.07105 | 4.10238 |
| Embedding MSE | 1.29253 | .61846 | .63892 |
| Sign accuracy (higher) | 52.64% | 81.43% | 80.38% |
| Mean selected-candidate exact regret, 64 held-out net/snapshot/branch groups | 12305.53 | 1748.00 | 1425.77 |
| Exact best top-1, higher | 0/64 | 0/64 | 2/64 |

The nonlinear head lowered mean selection regret by about 18.4% against ridge, but was slightly worse on regression and sign accuracy. Neither model consistently selects the true optimum. This is mixed, domain-specific evidence. No wall-time saving or full chip-level improvement attributable to this head has been measured.

## Reproduce
Use NumPy (actual run: 2.5.5 on owner M1 Mac CPU), no GPU. Obtain the preserved exact CSV and verify the SHA-256 above before rerunning.
```sh
python -c "import pathlib,base64; pathlib.Path('head.npz').write_bytes(base64.b64decode(pathlib.Path('head.npz.b64').read_text()))"
# Verify head.npz SHA-256 equals 3217ee98c0862630b55a1d6f9931c2cc8090be28bb4400a939f1732ca1643620
OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 python train.py --notes candidates-100k.csv --output replay
# Synthetic fixture: implementation smoke test only, not benchmark evidence
python train.py --fixture --output fixture
```
Training source SHA-256 `2270cfc6eec7d2a2491dfdb3839ebe9d33add8868f854d2203141935d3dafb48`; exact original summary SHA-256 `573348534f683e0bd8c438142361a85bdbd2b48159b37da5a90066ec80da0fb5`. Frozen feature order and actual metrics in summary.json. For inference, normalize/clamp according to xmu/xs in checkpoint; evaluate tanh(X @ W + b) @ O + c; undo target scaling using ys and ymu, then invert signed-log if needed. Ranking by ascending predicted signed-log delta is monotonic. Any candidate shortlist must undergo independent connectivity, exact current occupancy objective regrade and official final evaluation; compare timed A/B against existing route heuristic before promotion.
