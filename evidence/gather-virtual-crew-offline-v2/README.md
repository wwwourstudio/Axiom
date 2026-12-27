# One history-aware prediction correction (negative result)

Protocol frozen before execution [469d676](https://github.com/wwwourstudio/Axiom/commit/469d6769e80436e09657863daa97927e8a78b385). Exact original generator, 500 training /100 calibration /1,000 normal held-out /200 heavy-noise timelines preserved, all six original scores reproduced. Existing holdouts are reused for comparison, not fresh or independent validation. No training/threshold selection on them. Actual Node v24.24.0 CPU run, separately trained 76-parameter causal predictor, 120,000 SGD updates. Nine extra past/history/competition features, fixed 12 epochs. Threshold selected only on calibration within current-rule false-change ceiling 13.869%; chosen .45 (calibration accuracy 64.2%, false-change 13.636%). No further tuning.

| method | normal accuracy | false-change % (normal) | action coverage (normal) | heavy-noise accuracy | false-change % (heavy) | coverage (heavy) |
|---|---:|---:|---:|---:|---:|---:|
| no change | 45.950% | 0% | 0% | 47.025% | 0% | 0% |
| original learned | 66.200% | 14.897% | 41.765% | 50.275% | 36.629% | 52.275% |
| current observation threshold | 67.385% | 12.786% | 41.600% | 50.050% | 38.543% | 54.475% |
| two-observation mean threshold | 61.590% | 28.205% | 53.480% | 50.125% | 39.553% | 56.550% |
| corrected history model | 65.680% | 12.992% | 38.580% | 49.125% | 38.065% | 51.625% |

Corrected learned loses normal accuracy to prior learned and current threshold. Normal exact-action precision increases to 66.61% from 64.87% original learned and 65.65% current, but recall drops to 47.55% versus 50.13% and 50.53%; this is lower coverage, not general predictive improvement. Heavy-noise accuracy worsens. It fails the preregistered promotion criterion. Retain simple current threshold only as an advisory baseline; stop repeated synthetic optimization. No autonomous control justified. A realistic new independently reviewed event corpus/observable labels and prospective test would be required for further qualification, not more fitting to the same timelines. No actual media, controls, site model change, external calls, costs or deployment.

Run `node evidence/gather-virtual-crew-offline-v2/benchmark.mjs`; result.json includes actual corrected weights, calibration candidate metrics, split hashes and all confusion matrices. No model promotion.
