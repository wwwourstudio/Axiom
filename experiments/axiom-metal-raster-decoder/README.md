# Fixed raster decoder on a real Apple M1 GPU

Isolated hardware feasibility test for Axiom's original synthetic action-conditioned frame experiment. The upstream frame study learns a narrow latent transition, then decodes a supplied 8×8 map and marker coordinates using a fixed 32×32 RGB raster. This package reproduces **the fixed decoder only** on Metal compute; it does not run a model, learn images, generate arbitrary scenery, verify browser WebGPU or qualify a full city or photoreal imagery.

The reference source functions are extracted from exact upstream `frame-study.mjs` SHA-256 `fa7d62f1b77b78d6c5e4d0802f33f22a9e74afb80b25c60d893fc10a20264960`, with the unrelated teacher assertion omitted. `reference.mjs` generates 24 new worlds (seeds 21001–21024), completely disjoint from training/development and both earlier frame-test cohorts. It stores expected RGB SHA-256s and verifies the entire supplied fixtures.json. CPU palette and pixel checks separately validate every actual GPU-produced pixel.

## Reproduce

```sh
node reference.mjs
xcrun --sdk macosx swiftc -sdk "$(xcrun --sdk macosx --show-sdk-path)" \
 -target arm64-apple-macosx15.0 -O decoder.swift -o decoder
./decoder
```

Actual M1 test: 24/24 byte-exact RGB frame hashes, 24,576 pixels (73,728 RGB bytes) with zero independent CPU check mismatches. GPU-reported total 0.12154 ms; command submission/wait total 6.37233 ms; copied packed RGB into host bytes 0.04351 ms; CPU SHA-256 and independent pixel reference 2.59018 ms; total observed elapsed 9.094 ms across all 24 tiny frames excluding one-time setup and shader compilation (404.509 ms); worst verified frame 3.465 ms. Timings are one observed fixture test, not extrapolated to larger frames or claimed scene FPS. No private inputs, model calls, or external services. See qualification.json for exact values.

Next dependency: separately qualify a browser WGSL decoder on actual local hardware and integrate the responsible model's accepted latent output with the renderer. Larger, varied learned representations and visual decoding need independent evidence; faster fixed rasterization is not generative intelligence.
