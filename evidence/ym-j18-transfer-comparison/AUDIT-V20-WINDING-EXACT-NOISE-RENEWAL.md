# Independent v20 audit: winding-safe transverse-only matrix noise and word invariant

Author: Uncle Ted.

**Scoped PASS.** Independently reviewed [c8cd5781cdf6b7dbe513fb0bfdf33498802700ed](https://github.com/wwwourstudio/Axiom/blob/c8cd5781cdf6b7dbe513fb0bfdf33498802700ed/evidence/ym-j18-transfer-comparison/TEACHER-TRANSPORTED-ENERGY-WINDING-EXACT-NOISE-RENEWAL.md), v20 exact machine problem c59a113a and previously audited transported quadratic class b7586c24/c56efe00. Analytic checking, not a native Lean run, new training or Wilson simulation. Accepted winding-safe augmented residual with explicit transverse-only matrix term and improved true local/cumulative errors, plus a precise obstruction to retrace-only coefficient shrinkage. No physical norm floor or spatial rate.

## Actual covariance and genuine transported frame

Use actual stationary weak-coupling raw SU(2) Wilson μ, fixed finite dyadic periods≥4, stationary original Euclidean time, canonical r5 branch. Conditional at parallel y with transverse links fixed is genuine vMF of field βH_y, H_y=sum six transported neighbors, κ=β|H_y|. Unit direction t=Hhat (choose covariant fallback at zero), m=E(t·q). Exact mean m t. For sphere coordinate x=t·q, Δx=−3x, |∇x|²=1−x²; integration by parts under normalized exp(κx) gives κ E(1−x²)=3m. Rotational symmetry therefore gives
λ_perp=m/κ, λ_parallel=1−3m/κ−m²,
Σ=λ_perp(I−ttᵀ)+λ_parallel ttᵀ, smoothly at κ=0 covariance I/4. All true conditional moments, not independent-Haar substitution.

Known true no-log local moments s=6−|H_y|≤Σ six actual plaquette defects, ||s||_p≤C_pβ^-1, fixed small-resultant tail exp-small. On |H_y|≥5 the actual radial expansion m=1−3/(2κ)+Oκ^-2 yields λ_perp=1/(6β)+O_Lp(β^-2) (length deficit/|H|), λ_parallel=O_Lp(β^-2) by cancellation of order κ^-1, and m−|H|/6=O_Lp(β^-1); bounded complement with actual exponential tail absorbs. These are actual averaged bounds, not pointwise arbitrary pinned ones.

Keep deterministic signed path list with Σ c=0, R_π genuine orthogonal maps built from transverse links (left/right unit quaternion transports). Y=Σ c_π R_π q_end, Φ=||Y||²/2, A_y=Σ_{end=y}c_πR_π, a_y scalar sum, C_y sum absolute coefficients at y, C total. True E_y Φ = ||Y_not+A_y m t||²/2+Tr(A_yΣ A_yᵀ)/2. Leading arithmetic Y′ replaces m t by H_y/6 by appending each path ending y in six directions with c/6, leaving actual path words explicit.

## Winding-safe spin alignment and retained matrix term

Actual R_π q_end−q_root is a sum of transported adjacent spin chord differences with each squared chord twice an actual normalized plaquette deficit. Minkowski plus true fixed-order moments give Lp norm≤C_p l_π β^-1/2 for any actual finite path, including winding paths. Likewise t−q_y is O_Lp(β^-1/2) from actual incident plaquettes and good resultant normalization (bad rare absorbed). Therefore d(R_π t,R_τ t) O_Lp((lπ+lτ+2)^2β^-1) for two paths ending y. This controls actions of matrices on actual transported **spin** vectors only; holonomy may rotate tangent vectors even when aligned spin nearly fixed. No operator-near-identity or contractibility needed.

Exact identity |A_y t|²−a_y²=−Σ_{π,τ→y} c_π c_τ d(R_π t,R_τ t), due each vector unit. Thus its Lp bound C C_y²(D+1)^2β^-1 is correct. Use covariance spectral decomposition:
Tr(AΣAᵀ)/2 = (λ_perp/2)(||A||_F²−|At|²)+(λ_parallel/2)|At|².
Since |At|≤C_y, ||A||_F²≤4C_y², above actual expansions give
Tr(AΣAᵀ)/2=(||A||_F²−a_y²)/(12β)+δ_noise,
||δ_noise||₂≤C C_y²(D+1)^2β^-2.
This is an approximation with stated error, not exact equality of true noise to matrix field. The **retained centered term** N_y=(||A_y||_F²−Eμ||A_y||_F²)/(12β) is exactly a function of only transverse raw links (path coefficients deterministic and frames transverse-only), unchanged by every subsequent parallel μ update. Gauge invariance holds because all paths end at same y and transport into common root frame: under gauge transformation A_y has common left/root and right/endpoint orthogonal factors, preserving Frobenius norm. In identical-transport special case ||A||F²=4a_y², recovering constant a_y²/(4β) after subtracting the −a_y² piece; centering kills that constant. For distinct winding paths no such equality assumed.

## Mean correction and cumulative error

Scalar α=m−|H|/6 is O_Lp(β^-1). Difference between actual mean square and arithmetic mean square is α Y′·A_y t+α²|A_y t|²/2. Since Y′ has zero scalar coefficient sum, Y′·Rπ t equals minus weighted relative dot-defects of updated spins and transported t. Same actual winding-safe spin chord reasoning bounds Lp by C C(D+1)^2 β^-1. Hölder yields mean cross L² ≤C C C_y(D+1)^2β^-2 and pure quadratic ≤C C_y²β^-2. Therefore centered update
E_y tilde Φ=tilde Φ′+N_y+ε_y,
||ε_y||₂≤C(CC_y+C_y²)(D+1)^2β^-2.
Centering changes at most constant factors. No skipped covariance or path identification.

Because N_y exactly transverse-only, all future parallel raw updates fix every already introduced N_y, even revisits and periodic coincidences (group every path ending at same actual coordinate before update). In exact F/γ expansion through finite K updates, Z_K=sum N_{y_k} retained, previous errors contract under true E_y. C≤2, D≤D₀+K, summing local estimates gives actual scaled O_r((1+K)(D₀+K+1)^2β^-2) error (cubic for fixed initial length), rather than previous quartic-length/fifth-depth bound. Multiplication γ=25h²/(108β) gives actual error O_r(|h|² β^-3(1+K)(D₀+K+1)^2). h=0 trivial. This induction can start at F through actual e,i,f,g,f₀, retaining Z₅; no combination with alternative clean r₈ or branch mixing. It is not uniform sufficient at growing physical scales.

The weighted refinement with U_y=Σ_{end=y}|c_π|(lπ+1)², W′=Σ_updated |c′τ|(lτ+1)² is also valid: weighted pair defect inequality uses (l+l′+2)²≤2(l+1)²+2(l′+1)². Cross mean yields C_y W′+C′ U_y, radial covariance pairs yield C_y U_y, remaining radial/quadratic C_y², all times Cβ^-2. Arithmetic path extension increases squared-length weight at most old updated absolute coefficient times (l+2)²−(l+1)², cancellations cannot increase. This tracks coefficients without asserting the resulting sum small at large R. Exact conditional correctors remain preceding local composition, with actual incidence/path halo.

## Exact reduced-word harmonic obstruction — coefficient only

Under six letters ±ν,±ρ,±σ, cancel adjacent inverse steps only. The reduced-word graph is six-regular tree: each nonempty word has one predecessor and five outward children. A raw site may have many represented words ending there (including wraps); updating that site sends *each word's* scalar coefficient to its six adjacent reduced words with weight1/6. Define H(root)=1/6; in branch starting +ν at length n≥1, H=1−(5/6)5^-n, other branches H=(1/6)5^-n. Both forms harmonic under parent+five-child average because 5^-n solves recurrence, including n=1 matching root on each branch. At root one H(+ν)=5/6 and five H(other)=1/30 give average (5/6+5/30)/6=1/6. H∈[0,1].

For initial +1 distinguished step and five −1/5 others, signed pairing equals 5/6−(1/5)(5/30)=4/5. Each word redistribution preserves this pairing by harmonicity termwise, regardless finite order, revisits, or multiple words ending same raw periodic site; combining identical reduced words preserves it. Zero coefficient sum preserved too, so |Σ c H|≤sum positive c=||c||₁/2. Consequently ||c_K||₁≥8/5 for all finite retrace-only arithmetic schedules. This is independent of β/environment and entirely a **coefficient-only invariant**. It does not survive arbitrary distinct-word identifications/cancellations; such paths may carry nontrivial transported relations, which cannot be presumed zero or identical. It does not assert actual matrix cancellation impossible, physical norm lower bound, Wilson nondecay, or mass-gap obstruction. The previous actual finite path coefficient drop1/54 is compatible with this floor.

## Relation and remaining gates

Compare independent same v20 checkerboard noise/dissipation work d0621c2: that bounds whole centered covariance noise along block endpoint diffusion and supplies pair-overlap innovation inequality; here explicitly preserves leading transverse-only matrix noise and improves local error from quartic path length to quadratic even winding, with a deterministic word-mass obstruction. These are distinct reductions, not serial finite gains or an aggregate physical norm estimate. Actual accumulated transverse-only fields may correlate with the leading quadratic and mean correction; no actual norm decay of joint augmented field or uniform cutoff-compatible cubic error bound at arbitrary physical scale. Transverse updates would change path matrices and retained N; not covered. No depth-uniform contraction, q>3 spatial profile, higher CT, auxiliary or physical gap, continuum construction.
