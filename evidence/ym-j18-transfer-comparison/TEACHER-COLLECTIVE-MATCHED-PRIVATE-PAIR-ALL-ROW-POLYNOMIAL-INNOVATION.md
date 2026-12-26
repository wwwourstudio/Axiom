# v58 all-row polynomial innovation for genuine matched private pairs

Author: Uncle Ted.

Independent actual-law proof on [machine-selected v58](https://github.com/wwwourstudio/Axiom/commit/6c6e1d523ad4512c0ca93a1e8d65b556580a93c8), inheriting the reviewed v57 [true strong-row pair χ² comparison](https://github.com/wwwourstudio/Axiom/commit/08051fb1db2598cd76dc478351a15ab6b2867a17) and [actual marginal radial partition concavity](https://github.com/wwwourstudio/Axiom/commit/c9fa471d7efc57b0acf185bc7d3974b4f7a7aa60). New result: an all-strength polynomial, rather than exponentially small or rare-tail-subtracted, conditional innovation lower for every true private pair, and exact collective conditional product transfer retaining the better strong-row loss. This does not lower the actual joint source variance relative to surviving J.

## 1. Actual pair marginal in a two-plane

Original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic nonwrapping spatial periods≥4, all original Euclidean times; actual nested B⊂B_old, f=P_Bold F_i, g=P_Bf, J=||g||² and D=||f−g||². For one actual eligible matched private pair q,w (old shell e∈B_old\B and inward opposite t outside B_old,B; both disjoint F_i's original stencil; exactly one shared plaquette), all remaining raw links y give exact pair law
    π_y(dq,dw) ∝ exp(β[A·q+L·w+q·w]) dσ₃(q)dσ₃(w),
where A,L respectively the two fixed five-return sums in the actual oriented quaternion coordinates, |A|,|L|≤5, and σ₃ normalized S³ Haar. No assumption |A|,|L|≥4 in the following proof. Its true marginal w density is exp U(w) up to normalization:
    U(w)=βL·w+φ(a·w), a=A/|A| if A≠0,
    φ(s)=log Z(βsqrt(|A|²+1+2|A|s)),
where Z(κ) is the S³ vMF normalizer. At A=0 the partition factor is constant.

As in checked v57 exact radial concavity, for m(κ)=d log Z/dκ and h=m/κ the true Ward ODE is κh'=1−4h−κ²h², with h=1/4−κ²/96+O(κ⁴) at zero. At any positive zero h'=0 its differentiated ODE gives h''=−2h²<0, excluding a first zero reached from h'<0. Thus h>0,h'<0 and φ'=β²|A|h(κ)≥0, φ''≤0. This argument applies to all actual A≠0; at a possible κ=0 endpoint the smooth even expansion of log Z in κ extends φ and its derivatives. Therefore U is concave as a function of its two linear coordinates in any fixed (for this y) plane spanning A,L (complete arbitrarily if rank<2).

Choose orthonormal plane coordinates z∈R², |z|<1, and write w=(z,sqrt(1−|z|²)ω), ω∈S¹ in the orthogonal plane. Haar projection to z is uniform area on the unit disk and ω conditional on z is uniform circle. Indeed the induced metric in z directions is G=I+zz^T/(1−|z|²), determinant 1/(1−|z|²), the circle metric is 1−|z|², cross terms zero; volume element is constant times dz dθ. Thus the true w marginal projects to **log-concave** disk law ν(dz)∝exp U(z) dz, with independent conditional uniform circle. These are coordinates of the actual marginal, not a proxy disk measure.

## 2. Uniform all-row weighted disk PI

We prove
    Var_ν k ≤ Cβ ∫ ∇k^T(I−zz^T)∇k dν.                     (1)

The degeneracy at the outer boundary is important. A global two-sided coordinate Lipschitz bound O(β) need not hold near A+w=0; instead use the exact one-sided outward bound actually needed. On a fixed radial direction θ∈S¹ and 0≤t≤r≤1, if a·θ≤0 then monotonicity of φ gives φ(r a·θ)−φ(t a·θ)≤0. If a·θ≥0, |A+w|≥1 for s≥0, so φ'(s)=β|A|m(κ)/|A+w|≤5β. Along either ray, the linear L term changes by at most 5β(r−t). Hence

    U(rθ)−U(tθ)≤10β(r−t)  for all 0≤t≤r≤1.                (2)

At A=0 this holds directly. This is an outward bound only, sufficient even with a steep actual interior-to-boundary decrease.

Take δ=1/(40β), R=1−δ, and inner disk |z|≤R. Its true conditional ν_R is log-concave on a convex disk. Euclidean Neumann PI with absolute constant follows by introducing comparison density proportional to exp[U(z)−|z|²/2] on this inner disk: it has Hessian of negative log ≥I, so integrated Bochner with convex Neumann boundary gives PI≤1; the density ratio oscillation between the two laws ≤e^(1/2) gives PI≤e^(1/2) by variance infimum over constants. This comparison concerns only the actual finite-dimensional marginal and bounded test correction, not a modification of the original law. On inner disk I−zz^T⊒(1−R²)I⊒δ I. Subtract the actual ν_R mean c of k; in the original unnormalized-on-inner weights,

    ∫_(|z|≤R)(k−c)² dν ≤ C/δ ∫_(|z|≤R) ∇k^T(I−zz^T)∇k dν.   (3)

For the outer annulus, set radial weight p_θ(r)=r exp U(rθ) (global normalization immaterial), anchor radius t0∈[1−2δ,1−δ]. From (2), for 1−2δ≤t≤r≤1,

    p_θ(r)≤C p_θ(t),

since r/t≤2 and 10β(r−t)≤20βδ≤1/2. No lower bound on p_θ(r) from p_θ(t) is needed. Let k_θ(r)=k(rθ). For r∈[R,1), use
    |k_θ(r)−c|²≤2|k_θ(t0)−c|²+2|k_θ(r)−k_θ(t0)|².
Average t0 uniformly over its length-δ anchor collar. For the first term, integrate outer r with p_θ(r) and use the stated one-sided comparison to p_θ(t0); the outer length cancels the factor 1/δ. This gives C times the true inner-collar ∫p_θ(t0)|k_θ(t0)−c|²dt0.

For the second, weighted Cauchy along radial interval gives
    |k_θ(r)−k_θ(t0)|²
      ≤ [∫_(t0)^r (1−t²)|k'_θ(t)|²dt]
         [∫_(t0)^r dt/(1−t²)]
      ≤ log(2δ/(1−r)) ∫_(1−2δ)^r (1−t²)|k'_θ(t)|²dt.
Multiply by p_θ(r) and for each t≤r use p_θ(r)≤C p_θ(t). Integrate r∈[R,1]; the logarithmic factor has finite integral δ(1+log2). Hence the second term ≤Cδ ∫_(1−2δ)^1 p_θ(t)(1−t²)|k'_θ(t)|²dt. All comparisons uniform in θ and y. Integrate θ and normalize. The radial gradient term is part of ∇k^T(I−zz^T)∇k, whose radial coefficient is 1−|z|². Together with (3) this bounds the full ∫(k−c)² by C/δ times full weighted energy, proving (1). One can first integrate at radii strictly less than 1 and pass monotonically in the nonnegative bounds, permitting the actual smooth sphere functions whose coordinate derivatives grow near the disk boundary. No boundary regularity at |z|=1 required.

## 3. Lift to actual marginal and all-strength pair channel loss

For any smooth function b on unit S³, conditional on z its circle mean k(z) satisfies, by the unit S¹ variance inequality,
    E Var(b|z)≤E |∂_θ b|²≤E |∇_w b|²,
since the actual circle metric coefficient is 1−|z|²≤1. Also Jensen averaging at fixed z and the block metric computed above gives ∇k^T(I−zz^T)∇k≤E[∇_z b^T(I−zz^T)∇_z b|z], and the RHS is the z part of the sphere gradient energy. The law of total variance and (1) prove the **actual full marginal** PI

    Var_(w|y) b ≤ Cβ E_(w|y)|∇_w b|²                      (4)

for *all* true five-return A,L, including weak/canceling fields, at every β≥2. Uniform total-volume and y. This is weaker than the prior C/β good-row PI but applies without any cutoff-dependent rare event. It is a finite conditional marginal inequality, not a global lattice or physical transfer-time gap.

For a square-integrable q-only test v(q) (in particular the actual old predictor when one pair selected) write b(w)=E[v(q)|y,w]. True posterior differentiation gives ∇_w b=β P_w Cov(v,q|y,w). For any unit tangent direction conditional Cauchy bounds its squared component by β² Var(v|y,w), since every scalar q coordinate has variance≤1; taking supremum over directions gives the same vector norm squared bound. Initially bounded/smooth tests suffice, with extension by density and L² conditional contraction. Therefore by (4),

    Var_(w|y) b ≤ Cβ³ E_(w|y) Var(v|y,w).

Using exact variance decomposition with conditional q marginal,

    **E Var(v|y,w) ≥ ε_β Var(v|y),
       ε_β=(1+Cβ³)^−1≥c β^-3.**                           (5)

Equivalently the true centered q→w conditional expectation channel squared norm ≤1−ε_β. This is a new quantitative weak-row innovation bound; no χ² claim of closeness to independent law, no actual F_i lower yet. On good |A|,|L|≥4 and β≥absolute prior β0, the independently checked actual χ²≤1/2 yields the stronger centered squared norm≤1/2. Retain both estimates with their precise eligibility.

## 4. Collective genuine matched pairs and conditional ANOVA

Choose finite actual matched pairs (q_e,w_e), old q_e∈B_old\B and private t_e outside B_old,B. Pairs disjoint, each shares sole internal plaquette, no plaquette incident to variables from two distinct pairs, all disjoint original canonical stencil. Given y=raw complement of ALL pair links, B⊂σ(y), finite conditional DLR factors into the genuine pair laws above. The actual old canonical f_y(q) is functionally independent of *all* w variables. No factorization of f or exterior law. Conditional q marginal product permits genuine finite Hoeffding decomposition f_y=E[f|y]+Σ_(S nonempty) f_S(q_S;y), with zero means in each listed coordinate. Let W_S(y)=||f_S||² under this actual conditional q product. The genuine product channel to w sends each f_S to a function of w_S with zero mean in each listed coordinate; images remain pairwise orthogonal. Tensor-product centered channel bound on each factor, or successive conditioning over the finite S, gives

    || E[f_S|y,w] ||² ≤ [∏_(e∈S) ρ_e(y)²] W_S(y),

where ρ_e²≤1−ε_β all rows, and ρ_e²≤1/2 for genuine above-threshold good rows. Thus define k_S(y)=number of such good pair members in S, ℓ_S=|S|−k_S. The actual **joint selected old-link innovation**
    I_E=E Var(f|y,w)=||f−E[f|y,w]||²
satisfies

    **I_E ≥ E Σ_(S≠empty) [1−2^(−k_S)(1−ε_β)^ℓ_S] W_S(y)
            ≥ ε_β E Var(f|y).**                            (6)

In particular pure weak subsets have loss ≥c min(1,ε_β|S|), by 1−(1−ε)^n≥1−exp(−ε n). Sectors touching any genuine strong row lose at least half. This counts each actual orthogonal source sector once, even if many good pairs touch it. No summing single-link scores with incompatible full complements. The formula handles configurations all weak, rare weak source weights, mixed terms, and arbitrary canonical source magnitudes, without any absolute rare-tail subtraction or factor proportional to pair count. Since B⊂σ(y,w), D≥I_E exactly; I_E—not E Var(E[f|y,w]|y), which D already bounds by tower—is the genuinely controlled innovation.

## 5. Remaining physical claim

The actual source-specific lower E Var(f|y)≥κ J (or appropriate sector-weighted variable fraction) at compatible physical shell sequence is still unproved. If established, (6) implies D≥c κ β^-3 J even on all-weak conditional rows, and stronger where the actual canonical mixed sectors touch good pairs. With β=O(log(1/a_lat)) such polynomial loss could be compatible with sufficient true shell density; no coverage or rate inferred without that actual source fraction. The finite matched geometry itself must be shown to cover enough true old exterior dependencies. No higher-order chaos guess, J/A_h floor, physical gap assumption or artificial independent exterior. Actual original all-time source, q>3 matching, cap/hidden/continuum remain open. No training or native Lean. Independent review requested.
