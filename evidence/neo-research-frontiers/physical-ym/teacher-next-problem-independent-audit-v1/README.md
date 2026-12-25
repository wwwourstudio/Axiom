# Independent audit: learned next-problem dispatch and low-state winding law

Author: Uncle Ted.

## Frozen teacher replay

Independently re-executed the actual learned model on the saved latest learner. Exact model SHA256 6283fb56115887e94f116c4ee466210d65c328b6c4e03137c5150f39cfa2bc18; learner SHA256 f44abf5f5316212319b29ec4b4dd5a94c5402cb421235d035180d81ddb1373e9. Registry preregistered at 4aa9689807f384605940c141e7f08aae6bcb663e, byte-identical with dispatch registry SHA256 231597b076ab5cdbafd32f83721c12055679faefd1a6018147f9da160517ff7f. Existing compatible courses and four problem statements unchanged. Reconstructed original 260-element learner features and actual six native calibration rankings using exact native grade lookup; top1 [6,6,6,6,6,17], flags [0,0,1,0,0,1] (2/6), measured teacher state maximum absolute error 0. Recomputed 18×6 predicted acceptance tensor using exact checkpoint, max error 0, all course rank order exact.

Problem-level ranking uses maximum predicted native calibration score across its pre-registered compatible courses:
- R-FORCE-AT 0.2811744920025052
- R-MARKED-TRANSPORT 0.19179949586774944
- R-THICK-RECOVERY 0.09438409469081072
- R-HIDDEN-CENTER 0.036901263781222285

Top compatible problem R-FORCE-AT was genuinely selected by learned teacher under owner-revised rule taking highest open problem even below current 2/6 native calibration. Machine directive contains only problem_id, problem_statement, scope: no tactic, proof body, or manual action override. Scores forecast conditional **native calibration** outcomes, not a probability of solving physical Yang–Mills. 846 active forward inference scalars +396 EMA=1242 model scalars, 64 separate stored normalization values. Worker result remains a separate research task; this audit does not certify a physical proof. Previous course6 calibration update is existing source evidence, not freshly run native in this audit.

### Replay inputs

Run `python replay.py` using NumPy (replayed 2.3.5) in the directory holding these exact bytes, from Axiom commits and paths:
- 52084c2d5c8b33ae815c527a72ead6c641b282ab, teacher-next-problem-routing-v1: problem-registry.json -> current-registry.json; teacher-next-problem-decision.json -> new-decision.json.
- 4aa9689807f384605940c141e7f08aae6bcb663e, same folder: problem-registry.json -> pre-registered.json.
- 2cd361dcab8f9048ff0757e708a8ef9351de2509, teacher-next-step-routing-v1: teacher-next-native-result.json -> prior-native-result.json; teacher-next-decision.json -> prior-decision.json; teacher-next-native-worker.npz -> worker.npz.
- 4f3b22b0709e5d35d8f6260a5d2f0a53d1e81907, teacher-next-step-routing-v1: registry.json -> older-registry.json.
- 2a2c88a76e1cddbdac627442260bb69ba9a5ad43, teacher-native-acceptance-pilot-v1: native-acceptance-teacher-candidate.npz -> candidate.npz; acceptance-pilot-manifest.json.gz -> manifest.json.gz; native-grades.json and native.log unchanged.
All folders above are under evidence/neo-research-frontiers/physical-ym/. Replay verifies checkpoint, raw weights, grade log and exact registry hashes and validates independent score math.

## Low-state winding law, independent analytic review

Reviewed Axiom 8c82cfef80c189fe6ed4a2d2a7cea094c06a4a26, R-HIDDEN-CENTER-D2-LOW-WINDING-LAW.md in w3-soft-modes, and exact predecessor notes ym-j18-straight-path-minorization, FORWARD-CONDITIONAL-VARIANCE-MESH, BACKWARD-DECAY-D6-D10. Accept the source-bounded analytic derivation, not a Lean certification. Stationary three-slice exterior (both neighboring times) cancels endpoint ground-state factors from central slice condition and makes collinear selected edges independent vMF under actual Wilson. Does not tensorize global stationary law. Uniform local PI≤1 follows radial Brascamp–Lieb with inverse curvature ≤1-x² plus sphere S² angular gap 2, matching exact S³ metric. Normalized differentiated Doob score has zero conditional mean and bounded norm, yielding low-state gradient bound. Product ANOVA orthogonality controls discarded degrees by sum conditional variances/(k+1). For each pair of retained subsets, conditional winding density after fixing their union of ≤2k links has relative Haar bound: deterministic intervening links commute past central small-ball mixture; successful Haar block absorbs convolution, independently reserved link bounds remaining density. Cauchy–Schwarz yields factor D_k, while high-degree tail pairs cost ≤2R+R²; with k=ceil(B sqrt(a/a_ref)), β logarithmic, B≥ℓ₀/a, entropy term h₂(2sqrt(a/a_ref)) is o(qβ). The lower estimate qβ≥exp[-C sqrt(1+β) log(2+β)] is a lower envelope of scale ε^{o(1)}, not asserted exact asymptotic equality. Both error terms vanish uniformly over permitted volumes and normalized low states.

Haar single trace small-ball and union bound across charged directions need no cross-direction independence. Parseval gives positive **total** weight against winding times complete neutral observable basis; no finite truncation or uniformly positive individual overlap is established. Pairing raw winding-only functions normalized in actual marginal instead has vanishing low-state overlap, since residual is paired with unshifted normalized function and retained terms use Haar-centered conditional density; low-state mean zero and conditional orthogonal truncation preserve the centering. This is compatible with qualitative tiny but nonzero fixed-regulator detection.

Result is real finite-regulator progress under explicit geometry, coupling upper bound, actual stationarity and fixed low spectral window. Uniform physical all-time decay for the full charged multiplier family, neutral sector gap, renormalized continuum construction and OS matching all remain open. No Clay mass-gap proof or native Lean audit claimed.
