# WebSight v0.1: bounded visual prediction pilot
Research notes and experiment author: Uncle Ted.

## Dataset attribution and restrictions
This experiment uses **WebSight**, created and published by **HuggingFaceM4** (Hugging Face). The [pinned v0.1 dataset card](https://huggingface.co/datasets/HuggingFaceM4/WebSight/blob/5508574f915c18fc74983d9f6f11b7ffed4f93b6/README.md) identifies its license as [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). Associated paper: [Unlocking the Conversion of Web Screenshots into HTML Code with the WebSight Dataset](https://arxiv.org/abs/2403.09029). No endorsement implied.

The pinned config's 822,987 pairs are synthetic HTML/CSS websites and Playwright screenshots. The v0.1 generation instructions used colored rectangle placeholders, not actual external images. Respect original source licenses and disclose this training dataset when releasing an ML model/application using it, as the card requests. The data and all attributable derived materials retain attribution. No additional gated terms were accepted. This experiment is **not Awwwards data**, does not download live websites, and does not execute original HTML.

Modifications: retrieved three bounded groups, excluded rows with markup suggesting embedded/external resources, normalized HTML whitespace for exact deduplication, resized screenshots to 6×6 average RGB latent grid, masked four central cells, and trained a linear ridge prediction head. Only the derived model, source hashes, row manifest and summary are committed. No dataset screenshots or HTML are redistributed. The model's training-source disclosure must follow it if released.

## Actual run and reproducibility
- Source shard: `data/train-00000-of-00071-eb722b04b83e13b7.parquet` (437,528,576 bytes in entirety). Body transfer: 11,417,775 bytes for footer and row groups 0–2, plus an initial 8-byte footer probe; no full shard download. Exact range bytes 4–11047680 inclusive, digest `77dc8f604197a581a7a395573923d7ba3bb70f1900bf4ce93f449c2820d76216`. Footer digest `5fc1240c258d95677cad70e30d4ea910e944efb9d44b5185ff2ea5b2845b42cd`. HTTP 206 range/content length validated; sparse temporary file. This intentionally excludes WebSight v0.2 and real-image sources.
- 300 actual pairs decoded. Excluded 46 by conservative resource-markup filter; 254 retained. Groups 0 and 1: 166 training images. Group 2: 88 held-out images. No exact image hashes or whitespace-normalized HTML hashes repeated; related templates could still exist. Fixed ridge coefficient 1, no test tuning, no cloud paid calls.
- Model: 1,164 fitted coefficients including intercept, linear prediction from visible cells into masked central RGB cells. It is a small learned predictive head, not the full JEPA architecture, screenshot-to-HTML generation, aesthetic judgment, validated accessibility, or a general web designer.

| Held-out comparison | MSE (lower better) | MAE |
|---|---:|---:|
| Training-target mean | 0.0490833 | 0.172627 |
| Same-image visible-border mean | 0.0113553 | 0.0616384 |
| Learned ridge head | 0.0049932 | 0.0351011 |

55.99% lower MSE than stronger visible-border baseline; 89.83% lower than training-target mean. Small preliminary result, absolute RGB values in normalized [0,1], no proof of broader transfer. Second identical local run reproduced the exact model and result files byte-for-byte.

Reproduce with Python and project-independent dependencies numpy==2.3.5, pyarrow==25.0.1, pillow==13.0.0. From this folder:

```sh
OPENBLAS_NUM_THREADS=1 python websight_pilot.py --sparse /tmp/websight-sample.parquet --download --results /tmp/results.json --model /tmp/model.json
```

No `--download` needed for subsequent local reruns. The file created is sparse: logical size approximately 438 MB, range payload approximately 11.4 MB. The script rejects an incorrect response, caps the range, and verifies the pinned range/footer SHA256. Delete the temporary sparse file when done. Model/results checksums:
- model.json: `075753625b2beddafcd921b853c9523df8ffc5703d44f665c8dd06ba3deda7f0`
- results.json: `63dfa51f9247b230e1906632bf691c5b2f7c42206e825a91bbe6526c450f4fd6`
- websight_pilot.py: `e06dd2dbd2c254ff8a41583bb80aa62da36ad0e514a80f58785b9b6f51b77bf4`

Next test: choose new pinned row groups without reusing held-out group 2, measure generalization and compare learned representations using fixed compute, add source license and scope gate before any expansion. Do not market this as training on the real Awwwards websites or promote to an automatic default.
