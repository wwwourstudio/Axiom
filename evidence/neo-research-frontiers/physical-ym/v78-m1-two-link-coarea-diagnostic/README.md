# Actual local M1 diagnostic: two-link Wilson coarea and clipping (v78)

Author: Uncle Ted.

This is a bounded numerical diagnostic authorized by the owner, not a proof or new model training. It tests the actual finite two-link retained energy formula used in [v78 clipped coarea proof](https://github.com/wwwourstudio/Axiom/commit/198f73e0c4f78bca6a21c94a7878f2d29ebceada), in one genuine full-complement identity-pin configuration. It does not sample the original unpinned stationary distribution, estimate its canonical source F_i or surviving J, prove a mass gap, or verify new Lean. No application/GUI, checkpoint, model weights, local files, root Lean modules or graph changed. Actual code ran in memory in the existing NeoRuntime Python environment after one ordinary native Metal execution approval; sandboxed import beforehand did not have Metal device access. No paid compute.

## Geometry and evaluation

Two eligible retained old links sharing a single retained plaquette; all other actual raw links in their incident plaquettes fixed to identity. The four other retained returns per link are identity, its sixth crossing return identity as well. Orthogonal orientation convention maps the sole shared trace to q1·q2 while preserving scalar identity. Retained energy S = 4(q10+q20)+q1·q2; full actual conditional Wilson action S+q10+q20. Identity pins are deterministic regular conditional inputs, not events of positive point mass. No hidden exterior independence or physical averaging assumed.

Put u=q20, L=sqrt(17+8u), H=L²−(s−4u)², τ=clip((s−4u)/L), ch=(4+u)/L. The product-Haar two-link coarea density, multiplied by the exact full conditional Wilson Boltzmann factor and integrated over q1's remaining angular sphere, has shifted unnormalized weight:

    sqrt(1−u²) sqrt(max(H,0))/L²
    × exp[β(s+u+τ ch−11)]
    × sinh(arg)/arg,
    arg=β sqrt(1−τ²) sqrt(1−ch²).

The omitted common Haar latitude constants and exp(11β) shift cancel in normalization. Integrate midpoint grid u∈[-1,1], s∈[-9,9], 1024×1024 = 1,048,576 cells per β. Matched f32 NumPy CPU vs MLX Metal GPU, explicitly selected gpu device, synchronized mx.eval before timings. Warmed once, 3 repeats/β, median times, no transfer or compile benchmark claim. Also independent float64 direct conditional Haar-latitude quadrature at same grid with weight sqrt(1−u²)sqrt(1−t²)exp[β(5u+sqrt(26+10u)t−11)] and mean S averaging 4u+t(21+9u)/sqrt(26+10u). This is a numerical independent equation check, not interval-certified quadrature.

Exact script used: [two_link_identity_pin_coarea.py](two_link_identity_pin_coarea.py). Reproduce manually on an authorized local Apple Silicon machine with NumPy and MLX installed; run using existing environment's Python, no output files. This script is specifically a GPU workload (will fail if Metal unavailable).

## Actual measured receipt

- Platform reported: macOS-27.0.1-arm64-arm-64bit.
- Hardware reported: Apple M1, 8-core GPU, 8,589,934,592 bytes memory.
- MLX device: Device(gpu, 0), metal_available=true.
- Device info: device_name Apple M1, max_recommended_working_set_size 5726633984, memory_size 8589934592, architecture applegpu_g13g, max_buffer_length 4294967296, resource_limit 499000.
- Actual execution exit code 0; reported command wall-time 0.870344372 s; no persistent write. Device-info method deprecation warning only.

| β | CPU median s | Metal median s | CPU/GPU normalized energy L1 | CPU shifted norm | GPU shifted norm | Direct norm | CPU mean S | GPU mean S | Direct mean S | CPU Var S | GPU Var S | CPU clip mass | GPU clip mass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|2|0.012186542036943138|0.006649750052019954|1.3628103090468358e-7|0.000908582704141736|0.0009085825295187533|0.0009088024347472008|7.778007984161377|7.778008937835693|7.778155461078717|0.4957064688205719|0.4957064688205719|0.8960296511650085|0.8960296511650085|
|4|0.012595125008374453|0.007910165935754776|1.7007789665512973e-7|0.0001161906766355969|0.00011619064753176644|0.00011626690508277213|8.383590698242188|8.383589744567871|8.383783252746804|0.12668518722057343|0.12668517231941223|0.7530341744422913|0.7530341744422913|
|8|0.013139958959072828|0.006640916923061013|3.973048023908632e-7|1.4697764527227264e-5|1.4697755432280246e-5|1.4722557366573316e-5|8.690792083740234|8.690792083740234|8.691016018539381|0.031983181834220886|0.03198317438364029|0.4936392903327942|0.4936393201351166|
|16|0.012574916938319802|0.006624125060625374|1.3556824569604942e-6|1.8556683016868192e-6|1.8556654595158761e-6|1.8619510364936137e-6|8.845605850219727|8.845605850219727|8.84569732608692|0.008062519133090973|0.008062517270445824|0.1861293762922287|0.18612946569919586|

Relative coarea norm errors vs independent direct numerical integral (β 2,4,8,16): 0.0002417803881938907, 0.0006556332356224548, 0.0016840035823084687, 0.00337427498556897. Absolute coarea mean errors: 0.00014747691734040558, 0.0001925545046166377, 0.00022393479914661896, 9.14758671939353e-5. CPU/Metal measured speedup ~1.59–1.98× for these resident matrices (small workload, not general benchmark).

## Useful limited diagnostic

Fixed clipped event δ=.05, u²≤.95 and H≥.05, has actual conditional numerical mass decreasing from ~89.6% at β=2 to ~18.6% at β=16 even on these flat identity pins. This supports examining cutoff-dependent clipping rather than treating a fixed clip as high-mass. It does not bound original stationary source-weighted trim probabilities, establish asymptotic scaling or differentiate a protected physical mode. Quadrature error grows at the largest β, so the apparent trend is numerical, not a certified inequality. GPU is useful for this kind of finite conditional integral and error/cap diagnostic; it does not discharge an exact Lean proof obligation. No proof, training, model change or mass-gap claim.
