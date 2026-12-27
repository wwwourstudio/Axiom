# Synthetic virtual production crew benchmark

This experiment tests one site Dojo with 1,000 distinct logical Neo task records using one shared tiny predictor. It is not actual video, media, camera, audio, streaming, live controller, 1,000 trained models, real user authentication or autonomous application. Protocol frozen before run in [72d92b6](https://github.com/wwwourstudio/Axiom/commit/72d92b6da7a0752e462e41a7b13e5ac74b024314). The existing actual Matrix registry approves a synthetic Gather owner/site and establishes real parent identities. The separate benchmark uses memory-only per-timeline records; internal notes addressed to Dojo, no direct worker/client communication.

## Actual result

Node v24.24.0, CPU single process. 500 training timelines, 100 calibration timelines, 1,000 frozen normal test timelines, 200 independent heavy-noise timelines. 40 trainable parameters and 120,000 actual SGD updates, one learned predictor. No holdout tuning.

| method | normal 20,000 next events | heavy noise 4,000 | normal false-change rate |
|---|---:|---:|---:|
| learned | 66.20% | 50.275% | 14.897% |
| current observation baseline | 67.385% | 50.05% | 12.786% |
| mean observation baseline | 61.59% | 50.125% | 28.205% |

The learned predictor **loses to the simple current baseline on normal holdout**. Heavy-noise results are effectively near-tied and weak; learned false-change is 36.629% over 1,881 no-change cases. Not safe for autonomous application. The pre-positioned state mechanism is independent of prediction quality. The actual live logical benchmark performed 20,000 note evaluations and abstained on 11,647; false preview 1,369/9,190 true no-change. Only synthetic explicit approval records a local proposal disposition; no control effect. Nine named guard checks passed (including stale context, missing approval, cross-site, arbitrary action and replay).

## Actual CPU latency

1,000 pre-positioned records: setup 1.012106 ms. Median warm batch 1.301409 ms versus cold allocation+inference 2.233184 ms over 25 alternated trials, ~1.72× median ratio. Same exact note digest for every warm/cold pair. Preparation cost excluded from warm dispatch but separately reported; both execute same predictor and produce identical notes. Wide timing variation, including warm slower in a trial; not a claim about actual stream latency, network or GPU acceleration. Resident state overhead not measured. No real production work executed.

Run `node evidence/gather-virtual-crew-offline-v1/benchmark.mjs` against the existing Axiom Matrix hierarchy kit. Full actual results (weights, confusion matrices, timings, checks) in result.json. No deployment or general creative capability promotion.
