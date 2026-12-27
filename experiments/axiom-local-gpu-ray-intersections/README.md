# Local GPU ray intersections — isolated Metal qualification

This is a source-only reproducible GPU compute test, not a browser renderer, full city, native hardware acceleration-structure pipeline or real-time rendering benchmark. It invokes an original Metal shader for analytic primary-ray/sphere intersections on an actual local GPU, then independently checks each resulting hit/miss and depth using a double precision CPU quadratic. Eight synthetic frames vary the sphere center; no user/site data, screenshots, network, model or external calls are included.

## Reproduce on a supported Mac with Xcode

```sh
xcrun --sdk macosx swiftc -sdk "$(xcrun --sdk macosx --show-sdk-path)" \
  -target arm64-apple-macosx15.0 -O ray.swift -o ray
./ray
```

Reference run used the installed Xcode MacOSX.sdk and explicit arm64 target 15.0 on macOS 27.0.1; first invocation without SDK/target failed with "unable to load standard library for target arm64-apple-macosx27.0.0". Correcting only the SDK/target allowed actual GPU dispatch. Source SHA-256 is pinned in qualification.json. The program exits nonzero for a CPU/GPU disagreement or depth error exceeding 0.0001.

## Qualification

Actual device: Apple M1, Metal unified memory; Metal API reported supportsRaytracing=true. The sample did not invoke acceleration structures or the hardware ray-tracing API. It used an ordinary Metal compute shader. Eight 96×96 frames produced 73,728 rays (7,248 hits, 66,480 misses), all checked against a CPU quadratic with zero mismatches. Maximum absolute depth difference 1.8446028961616179e-05. Reported GPU interval total 0.047874869778752327 ms; elapsed measured dispatch/readback/CPU check total 3.5119056701660156 ms, excluding setup/compilation. These are one tiny fixture's timings, not a city frame rate or speedup.

Related website renderer work requires separate browser WebGPU/WGSL qualification, resource lifecycle and actual target-device rendering checks. The Rust compiler and wasm32 target were unavailable; no Rust artifact is included. No model result or training is implied. No binary or hardware identifier beyond GPU model name retained.
