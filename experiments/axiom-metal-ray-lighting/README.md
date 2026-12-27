# Axiom Apple M1 ray-lighting qualification

An original, tiny synthetic scene (sphere and infinite plane) computes primary ray intersection, direct point-light illumination with explicit shadow-ray occlusion, and one reflected ray from the sphere. The reflected ray can hit geometry or sky; geometry is direct-lit at the secondary hit. Ambient term is a constant approximation, not measured light or diffuse multi-bounce global illumination. Each GPU result is checked by an independently implemented Double-precision CPU quadratic, visibility/geometry reference and RGB calculation. No photo, customer data, external model, browser, production or native acceleration-structure hardware ray-tracing pipeline.

## Reproduce (Mac + installed Xcode)

```sh
xcrun --sdk macosx swiftc -sdk "$(xcrun --sdk macosx --show-sdk-path)" \
  -target arm64-apple-macosx15.0 -O retake.swift -o retake
./retake
```

The initial.swift run is deliberately **rejected** on a raw shadow mismatch; diagnostic.swift adds logging without shader changes and reproduces the exact same mismatch. Neither is a qualified pass. retake.swift is the tested corrective source. No binaries retained.

## Actual measured result

Initial 4 light positions × 80×80 = 25,600 pixels. All depth/material/reflection/color checks passed but one raw shadow flag was wrong (sphere pixel 48,44 of frame 0). Diagnostic: backface Lambert cosine -0.0626845, GPU visibility=1 versus CPU=0; direct light at that point is already zero, color error 3.54e-8. Preserve the rejected qualification and exact source hashes.

Targeted correction: define back-facing direct visibility as zero before casting shadow rays in both implementations. Test 4 original light positions plus 4 new positions. Actual Apple M1 retake: 51,200 pixels, 28,512 primary hits, 6,715 front-facing shadow occlusions, 4,832 backfaces, 16,965 directly lit points; 3,968 single-bounce reflected geometry and 3,920 reflected sky. Zero material, shadow, reflection, depth, color or nonfinite discrepancies. Max absolute depth error 1.81345e-5 (relative tolerance 0.002); max color absolute error 4.14789e-6 (<0.001). GPU reported cumulative 0.13079 ms, submission/wait 7.26879 ms, CPU readback check 3.73232 ms, measured wall 11.03497 ms, one-time shader setup excluded 178.21407 ms. One tiny scene measurement, not whole city, production FPS, hardware ray-tracing acceleration, or generalized lighting speedup.

Next dependency: separate browser/local WGSL shader qualification, materials and geometry, scene acceleration structures, physically based lighting and independent multi-bounce evidence. Do not extrapolate this direct-light and single-reflection demonstration into general global illumination or imagery generation.
