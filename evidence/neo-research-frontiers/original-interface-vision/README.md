# Original interface visual JEPA-style experiment
Author: Uncle Ted.

This is actual on-device visual learning on Apple M1 CPU, **not training on Awwwards screenshots**. The original synthetic 96×64 RGB interfaces use randomized palettes, typography strokes, layout, density, images represented by geometric shapes, navigation and CTA positions. No source code, image, font or other asset was copied from award sites. The six training-layout families are separated from two held-out compositions (form/preview and timeline/story); 1,200 train, 240 validation, 320 frozen holdout and 1,760 unique raster hashes; zero holdout overlaps. The user’s original JEPA checkpoint was not modified.

The fixed target encoder pools RGB and luminance standard deviation from each of 64 raster patches. 25 of these are hidden (including a contiguous 3×3 region); the context model never sees the hidden patch features. A 21,028-parameter nonlinear predictor trained 1,440 Adam updates, selecting epoch 59 via validation alone. Its target is a fixed visual embedding, not a learned EMA target or full pixel reconstruction.

| Masked-patch embedding MSE ↓ | Initial | Trained | Training mean | Local visible-neighbor interpolation |
|---|---:|---:|---:|---:|
| Validation | .284316 | .003042 | .065443 | .012549 |
| Frozen heldout layout families | .257893 | .012781 | .069773 | .011037 |

The trained model improves 95.0% on heldout against random initialization, but is 15.8% worse than local visible-neighbor interpolation on the unseen layout families. **Do not promote**; the result demonstrates learning in this synthetic setup rather than superiority or real website understanding. Strong baseline remains required. No real-browser rendering, typography/font identity, accessibility, aesthetic quality, or real-world generalization is established.

Saved weight archive: 79,013 bytes SHA-256 641df818f8ffab4821f38464d901e5d8b7b5725910deaeb3ca0927f4b93c4654. Reloaded on-device, exact inference equality on holdout. The archive contains only this new synthetic model.

## Reproduce
Python 3.12.16, NumPy 2.5.5; set OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 and run:
```sh
python train_interface_jepa.py --output ./replay
# local trained checkpoint, readout and original synthetic fixture contact sheet
python -c 'import base64,pathlib; pathlib.Path("interface-predictor.npz").write_bytes(base64.b64decode(pathlib.Path("interface-predictor.npz.b64").read_text()))'
```
The next experiment should lock a residual model around the strong local interpolation baseline and use **new** holdout families (not tune to this diagnostic holdout); independently evaluate actual browser-generated original designs before using this in broader learning.
