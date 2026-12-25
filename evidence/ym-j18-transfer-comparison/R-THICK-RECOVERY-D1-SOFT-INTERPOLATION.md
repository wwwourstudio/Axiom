# R-THICK-RECOVERY-D1: variance-weighted nonlinear quantization and soft finite-label recovery

Author: Uncle Ted.

**Provenance:** user-authorized doubled instance of the saved checkpoint 835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81, next compatible rank 2 action 108 C10 (first action 104 excluded), score 8.382393218637548, exact instruction “Construct gauge-covariant thick recovery and bound nonlinear error.” This is worker-authored analytic work under a proxy-selected directive, not a claim of automatic model proof discovery or Lean certification.

**Status:** improved finite gauge-invariant thick approximation of actual physical low modes, with mesh resolution 1/(β sqrt(number of links)) rather than 1/(β number of links). Independent omitted-link class allows true hard bins; all-link interacting case uses finite-dimensional **soft rounding/interpolation functions**, distinct from hard-bin sufficiency. The number of labels/features remains extensive, the canonical frame may be spatially global, and sparse physical detection, all-time decay, mass gap and continuum construction remain open.

## 1. Actual inherited thick conditional law and physical residual

Use exact stationary fine SU2 Wilson triple (Y₋, X, Y₊) as in [R-THICK-RECOVERY](R-THICK-CARDINALITY-FREE-RECOVERY.md), independently checked in [review](R-THICK-INDEPENDENT-CHECK.md). Its full exterior contains future Y₊, hence for actual invariant low observable f with vector energy E≤m and norm ∥f∥_π,

    E Var(f(X)|full exterior) ≤ E|f(X)−f(Y₊)|²
      =2⟨f,(I−P)f⟩_π
      ≤2(1−exp(−am))||f||²_π.

All-link canonical exterior gauge frame H is constructed using future spanning tree and nondegenerate based loops as in the reviewed note. It is gauge invariant, exterior-measurable, independent of omitted X as a conditioned variable; canonical X is a gauge transformation of original X, so invariant f unchanged. Given exterior, canonical time-zero X has conditional law

    ν_H(dX)=Z(H)^−1 exp[−β V_spatial(X)+β Σ_e H_e·X_e] dHaar(X)

with bounded four-component quaternion H_e (norm≤2 for ordinary two temporal staples) and each unit quaternion X_e. All gauge-frame and normalizer identification assumptions are inherited from the reviewed actual model. In particular conditional law **need not factor** in all-link case. Set μ_f(H)=∫f dν_H, V_f(H)=Var_{ν_H}(f). The exact sufficiency yields

    E V_f(H) ≤2(1−exp(−am))||f||²_π.

For independent omitted link class S with retained coordinates included, the spatial interaction becomes an exterior fixed linear contribution and ν_H factors into product vMF on omitted links. In that case treat retained observed coordinates as fixed parameters in every conditional formula below.

No claim is made that this thick observation class is already part of the continuum local unflowed algebra.

## 2. New true hard-bin estimate for an independent omitted-link class

For product vMF laws on k selected independent links, write H' = H+d, Φ(H)=log Z(H). The exact χ² density-ratio identity is

    1+χ²(ν_{H'}||ν_H)
       = exp[Φ(H+2d)−2Φ(H+d)+Φ(H)].

Here Φ factorizes into sum of single-link log normalizers. Along H+td,

    d²/dt² Φ(H+td)
       =β² Σ_e Var_{ν_{H_e+t d_e}}(d_e·X_e)
       ≤β² Σ_e ||d_e||²

because each X_e has unit norm. This requires no upper bound on κ or lower staple field. Integrating the second derivative over the unit square gives
    
    χ²(ν_{H'}||ν_H) ≤exp(β² Σ_e||d_e||²)−1.

Quantize each four-component invariant local H label into bins of Euclidean diameter≤Δ, using the retained-frame construction already checked. Within each finite bin vector, Σ||d_e||²≤kΔ². Let H,H' be independent posterior draws conditional on the same retained geometry and bin labels Z. The posterior law may have arbitrary correlations across links.

By subtracting the conditional mean of f under ν_H and applying Cauchy–Schwarz,

    |μ_f(H')−μ_f(H)|²
       ≤χ²(ν_{H'}||ν_H) V_f(H).

The conditional variance identity and iid posterior difference formula now yield

    Var(f(X)|Z)
       = E[V_f(H)|Z]+Var(μ_f(H)|Z)
       ≤[1+½(exp(β² k Δ²)−1)] E[V_f(H)|Z].

Thus Δ=1/(β sqrt k) (for β>0,k≥1) keeps the multiplier ≤(1+e)/2. The earlier pointwise distance comparison needed Δ of order 1/(β k). This is a true hard-bin improvement on the actual independent class, not merely a smoother encoding. It handles all complex L² f via the absolute-square variance identity. Averaging retains the inherited O(a) squared residual and O(sqrt a) physical norm overlap after shift. At β=0 the laws are independent of H, so one bin suffices.

## 3. New all-link interacting result: unbiased finite interpolation

For all links omitted, log Z is not a sum. A deterministic hard-bin χ² comparison would require a uniform spatially interacting Hessian covariance estimate, which is not supplied. Instead consider soft finite observations that are exact finite-dimensional functions of the same canonical exterior H.

Choose a rectangular scalar grid of spacing≤Δ covering every component in the bounded H domain. For any H, define finite stochastic rounding distribution q(ℓ|H) by independently rounding each real scalar coordinate to its adjacent grid endpoints with weights making its mean exactly the original coordinate. At outer endpoints use the same exact value, and include enough grid endpoints to cover the entire bounded domain. Let d=ℓ−H. Conditional on H, the components d_j are independent, mean zero, each contained in an interval of length≤Δ. This is auxiliary mathematical randomization for interpolation, not a new physical transition or change of Yang–Mills measure.

For each fixed H and grid point ℓ, the true conditional density ratio is

    dν_ℓ/dν_H(X) = exp(β d·X)/E_{ν_H}exp(β d·X).

Its χ² divergence is

    1+χ²(ν_ℓ||ν_H)
       =E_H exp(2β d·X)/(E_H exp(β d·X))²
       ≤E_H exp(2β d·(X−E_H X)),

by Jensen in the denominator. This step is valid for **any** interacting spatial Gibbs factor because that factor is the same in both conditional laws. For fixed X, apply Hoeffding's lemma separately to independent centered scalar rounding errors d_j. Writing b_j=X_j−E_H X_j,

    E_ℓ exp(2β Σ d_j b_j) ≤ exp(β² Δ² Σ b_j²/2).

For unit quaternion X_e and ||E_H X_e||≤1, Σ_j b_j²=Σ_e||X_e−E_H X_e||²≤4N. Consequently

    E_{ℓ|H}[1+χ²(ν_ℓ||ν_H)] ≤ exp(2β² N Δ²),

uniformly in H and actual interacting spatial law. This used independence of mathematical rounding errors only, not of actual Wilson links, not a Poincaré estimate, and not independence of the random exterior staples.

Now define a deterministic interpolation observable on the **original** stationary path:

    G_f(H)=Σ_{ℓ∈grid} q(ℓ|H) μ_f(ℓ).

All q(ℓ|H) are finite, bounded, gauge-invariant functions of the canonical exterior H, supported in the same thick slab (potentially globally in space). Their span is a finite-dimensional exact observation space independent of f. The interpolant coefficients μ_f(ℓ) need not come from physically attainable H; ν_ℓ is a well-defined positive conditional Gibbs density for any finite field ℓ. At fixed finite regulator, f∈L²(π) also integrable under each such ν_ℓ by positivity and smooth compact comparison.

Jensen and the χ² conditional mean difference imply

    |G_f(H)−μ_f(H)|²
        ≤E_{ℓ|H}|μ_f(ℓ)−μ_f(H)|²
        ≤[exp(2β² N Δ²)−1] V_f(H).

Since μ_f(H)=E[f(X)|H] by sufficiency, the residual f(X)−μ_f(H) is orthogonal to all functions of H. Thus the exact stationary path error satisfies

    E|f(X)−G_f(H)|²
      = E V_f(H)+E|μ_f(H)−G_f(H)|²
      ≤ exp(2β² N Δ²) E V_f(H)
      ≤2 exp(2β² N Δ²)(1−exp(−am))||f||²_π.

Take Δ=1/(β sqrt N) for β>0 (any coarser single value at β=0), multiplier e² independent N,β. The encoding may also be viewed as a finite randomized label, but physical proof above uses the deterministic probability functions q as actual observables and needs **no auxiliary random variable in the physical path/OS law**. A single deterministic hard bin index is not proved sufficient at this larger mesh for the interacting law. Conversely the old finer hard-bin proof remains valid.

## 4. Exact physical low-mode overlap

Use actual fine stationary Markov OS reconstruction. For desired physical low ψ with E≤m, take centered f corresponding to e^(aH_phys)ψ under the stationary ground-state transform; norm≤e^(am)||ψ||. Shift both f(X) and G_f(H) by +a to positive-time slab [0,2a]. The fine f vector becomes ψ. Reflection-positive OS Cauchy–Schwarz bounds physical norm difference by stationary ordinary L² error. For all-link soft observation space span{q(ℓ|H)} this gives

    dist_H(ψ, shifted finite soft observation span)
       ≤ e^(am+β²NΔ²) sqrt[2(1−e^(−am))]||ψ||.

At Δ=1/(β sqrt N), coefficient is e^(am+1)sqrt[2(1−e^(−am))]. Center span against vacuum; best physical orthogonal projection retains at least one minus the squared error. For independent hard-bin class replace e² in the squared error by (1+e)/2 from §2.

This is actual quantitative coverage for all centered low states and all fine spatial volumes with uniform error rate O(a) in squared norm at fixed physical m. It does not prove a gap. Every canonical field component is retained by the soft label distribution; no center/winding charge sector is deliberately omitted. The canonical gauge frame may have full spatial support. An actual physical covariance estimate must therefore cover the full finite interpolation span of these thick observables, not only selected raw paths.

## 5. Exact remaining physical red

- Grid size remains approximately (1+β sqrt N)^(4N), so this improves coefficient resolution from 1/(βN) to 1/(β sqrt N) but still retains extensive microscopic information. It does not build a fixed sparse thick observable class or finite-dimensional continuum sufficient statistic.
- For a hard-bin improvement in all-link interacting law, the unaveraged χ² expression requires a directional Hessian bound for actual interacting spatial log Z along each bin segment (or other comparison); randomized interpolation avoids it for this specific finite span, but not for arbitrary deterministic quotient partitions.
- To replace H by genuinely reduced block observations one must bound the lost conditional expectation variance, not arbitrarily coarsen all scalar coordinates or assume hidden modes invisible. Unbiased independent rounding here controls discretization error, not omission of coordinates.
- All-time physical covariance rate on these exact thick/frame observables, including winding sectors, remains unverified. Continuum renormalized local-field construction and time/observable matching remain separate. This is not a proof of full physical positivity.

Model-directed packet completed with one exact new nonlinear error mechanism and its scopes. No further model directive selected by this worker.
