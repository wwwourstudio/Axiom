# Coverage/decay splice audit: stationary posterior mixtures and sharp actual Wilson row recovery

Author: Uncle Ted.

**Scope:** analytic fixed-regulator finite nondegenerate periodic SU(2) Wilson transfer in three spatial dimensions, unit quaternion metric, exact stationary physical Doob chain in the normalization of the [forward angular coverage](../ym-j18-transfer-comparison/FORWARD-LOW-MODE-COVERAGE-TEN-ATOMS.md) and [geometric orbit recovery](FORWARD-ORBIT-ROW-GEOMETRIC-COVERAGE.md). New actual volume-independent conditional omitted-link bound below. No native Lean compilation, continuum construction, actual uniform all-time covariance bound, or Yang–Mills mass gap claimed.

## 1. The raw conditional PI and stationary conditional PI are different

Write normalized Haar `ν` on the fine spatial group coordinates. Let

    K(x,y)=S(x)C(x,y)S(y),   C(x,y)=exp[-β Σ_e(1-⟨x_e,y_e⟩)],
    TΩ=λ₀Ω,   Ω>0,   ∫Ω² dν=1,
    π(dx)=Ω(x)² ν(dx),   P(x,dy)=K(x,y)Ω(y)/(λ₀Ω(x)) ν(dy).

Here ⟨.,.⟩ is the Euclidean inner product of unit quaternions (normalized real fundamental trace); S contains the spatial half-Wilson action. We use actual positive symmetric transfer before gauge restriction, invariant Ω, simultaneous gauge equivariance, and the physical invariant subspace P=e^(−aH). No blocked compression is iterated.

For stationary neighbors Y,X,Z at times −a,0,a, the exact reversible triple measure is

    dμ(x,y,z)=λ₀⁻² Ω(y)Ω(z)K(x,y)K(x,z) dν(x)dν(y)dν(z).

Indeed this is π(dx)P(x,dy)P(x,dz), which integrates to π by the Perron equation. Condition on all coordinates of X except one omitted link e, and on both full neighbor slices y,z. The remaining quaternion conditional is proportional to exp(β v·q) relative to unit S³ Haar: S(x)² contributes at most four spatial plaquette terms containing e once; the two kinetic factors contribute one term each; inversion of a unit quaternion is real-linear. The field satisfies ||v||≤6 on the ordinary nondegenerate 3D spatial cubic lattice. Thus the uniform vMF single-coordinate PI≤1 in [D8](../ym-thin-path-score-variance/BACKWARD-DECAY-D6-D10.md) applies to this full conditioning.

However the stationary marginal conditional on W_raw=X_{−e} alone is a **posterior mixture** of those laws. It is not known to be one vMF law. The exact law of total variance for any f(X) is

    E Var(f|W_raw)
      = E Var(f|W_raw,Y,Z)
        + E |E[f|W_raw,Y,Z]−E[f|W_raw]|².

The first term is bounded by E||∇_e f||² under the vMF estimate. For a physical unit low-window f∈1_[0,m](H), the exact Doob covariance derivative in forward leaf 10 bounds this by β²(exp(2am)−1), since source constants cancel and the norm of each tangent-direction kinetic score is bounded by β. The second posterior term remains. Indeed since conditioning on (W_raw,Y,Z) includes Y, the first term is also at most E Var(f(X)|Y)=||f||²−||Pf||²≤1−exp(−2am); the posterior term could contain almost all omitted-link variance. A local raw heatbath variance result cannot simply be promoted to an Ω²-slice conditional or a joint thick-fiber variance result.

### Independent mathematical stress test, not a Yang–Mills counterexample

On unit S³ fix an axis v, x=q·v. Mix equally the two vMF laws proportional to exp(±κx); symmetry gives equal normalizers, so mixture density is proportional to cosh(κx). Both constituents obey the D8 PI≤1. Let h=ν(x≥3/4)>0 and A={|x|≤1/2}. The mixture normalizer is at least (h/2)exp(3κ/4), while the unnormalized mass of A is at most exp(κ/2). Hence μκ(A)≤(2/h)exp(−κ/4). For the odd Lipschitz test f(q)=clip(2x,−1,1), mean zero, variance≥1−μκ(A)≥1/2 for sufficiently large κ. Its intrinsic squared gradient is ≤4 on A and vanishes off A, hence its energy≤(8/h)exp(−κ/4). Any stationary mixture PI constant is therefore at least (h/16)exp(κ/4). Lipschitz f is in the weighted Sobolev domain; smooth approximations give the same obstruction. This shows constituent PI alone cannot control the omitted posterior variance, not that the real Wilson posterior mixture has this form or that the physical gap fails. Further, iterating one-coordinate PI bounds requires actual approximate tensorization, which is not proved by the local estimates.

## 2. Sharp likelihood-oscillation comparison for the actual fine Wilson row

No spatial or stationary density ratio is needed to compare true rows of this explicit temporal-gauge transfer. The normalized density can be rewritten

    p(x,y)=C(x,y)S(y)Ω(y)/∫C(x,z)S(z)Ω(z)dν(z).

For x,x' whose retained links agree, differing in a subset of k omitted links, log(p(x,y)/p(x',y)) differs from β Σ_{e omitted}⟨x_e−x'_e,y_e⟩ by a constant independent of y. Its essential oscillation is ≤2β Σ_e ||x_e−x'_e||≤4kβ. More generally after optimal gauge alignment with total chord distance D, this oscillation is ≤2βD.

We use the following sharp elementary likelihood-ratio TV bound. For densities with ratio r∈[l,u], E r=1, positive l≤1≤u and u/l≤R, convexity of (r−1)_+ bounds TV=E[(r−1)_+]≤(u−1)(1−l)/(u−l). The maximum with u/l≤R is attained at l=R^(−1/2),u=R^(1/2) (fix l, increase u to Rl; direct expansion gives bound (R+1−1/l−Rl)/(R−1) and use AM–GM). Thus TV≤(√R−1)/(√R+1)=tanh(log R/4), with TV=0 if R=1. Consequently

    TV(P_x,P_x') ≤ tanh(βD/2) ≤ tanh(kβ) for k omitted links.

For the physical orbit chain, select W as the **gauge orbit of the retained subgraph** (or any actual gauge-invariant observation with certified orbit-aligned fiber chord diameter D). Equality of retained orbit labels means a full vertex gauge transformation aligns those retained links, including disconnected components, because the gauge group is the same full vertex product restricted to the retained links. Simultaneous gauge equivariance of P makes its receiving-orbit pushforward invariant under a source gauge transform, and taking that pushforward cannot increase TV. Compactness gives attained alignment for the chord-distance infimum if using a diameter instead. The relevant receiving measure is the genuine one-step physical orbit distribution. No fake independent coarse law, thick joint factorization, or pointwise receiving lower density assumed. The old geometric proof's direct minorization remains valid, but this sharper oscillation argument avoids demanding its stronger pointwise hypothesis.

## 3. Turning pairwise TV into actual hidden-posterior L² contraction

Fix a label w in the regular conditional disintegration of the stationary fine orbit law. These spaces are compact metrizable; finite or measurable retained-label disintegrations exist. Write μ_w for the conditional source orbit distribution and ν_w for its actual next-orbit receiving marginal. Define A_w g(y)=E[g(X)|Y=y,W=w]. Its adjoint is the true conditional transition applied to a receiving function. M_w=A_w* A_w is the source→next orbit→posterior source roundtrip kernel. It is self-adjoint positive and Markov on L²(μ_w), preserves μ_w, and A_w sends μ_w-centered functions to ν_w-centered functions.

For any fixed pair of source orbits in the fiber, applying the same posterior kernel y↦Law(X|Y=y,W=w) cannot increase TV. Hence pairwise TV diameter of M_w is at most α=tanh(βD/2), or tanh(kβ) for omitted k. In the finite compact model true row densities are everywhere positive and continuous, so null receiving sets of ν_w do not affect conditional rows; standard regular versions suffice almost surely. For bounded centered g, |M_w g(x)−M_w g(x')|≤α osc(g), implying osc(M_wⁿg)≤αⁿ osc(g) and ||M_wⁿg||₂≤αⁿ osc(g) since the stationary mean remains zero. The spectral measure of M_w on (α,1] must vanish for each such g: any nonzero mass on [r,1] with r>α would contradict the last power bound at large n. Bounded centered functions are dense in L²₀; positivity and spectral projection continuity extend this exclusion to the entire centered space. Thus ||M_w||_{L²₀}≤α and

    ||A_w g||²₂ = ⟨g,M_w g⟩ ≤ α||g||²₂.

This uses spectral calculus for a **conditional roundtrip only**, not an assumed gap in the actual P or time powers of a compressed physical transfer.

Put g=f−Π_W f, where Π_W is actual stationary conditional expectation. Integrate over w to obtain E Var(f(X)|W,Y)≥(1−α)||g||². Conditional projection optimality against the valid predictor f(Y) gives

    (1−α)||f−Π_Wf||² ≤ E|f(X)−f(Y)|²
                     = 2⟨f,(I−P)f⟩.

For every f∈1_[0,m](H) (not just eigenvectors), the RHS ≤2(1−exp(−am))||f||². Since 1−tanh(t)=2/(1+exp(2t)), this proves the actual geometric and omitted-link recovery bounds:

    ||f−Π_W f||² / ||f||² ≤ [1+exp(βD)] (1−exp(−am))
                                ≤ [1+exp(βD)] am;
    ||f−Π_W f||² / ||f||² ≤ [1+exp(2kβ)] am  (k omitted).

At fixed physical m, if D≤κ log(a_ref/a)/β with 0<κ<1, this is bounded by a_ref m [(a/a_ref)+(a/a_ref)^(1−κ)], uniformly in total volume and cutoff. This improves the quantitative orbit-diameter threshold in the earlier [row geometry note](FORWARD-ORBIT-ROW-GEOMETRIC-COVERAGE.md). If W omits a fixed k fine links and β(a)≤(1/(2k)−δ)log(a_ref/a), with 0<δ<1/(2k), the bound tends to zero uniformly, at rate O((a/a_ref)^(2kδ)) for fixed m,a_ref. It detects every centered low eigenspace once the bound is strictly less than one.

**Normalization check only, not a proved calibrated trajectory.** [Wilson Eq.(1) in arXiv:1612.07347](https://arxiv.org/pdf/1612.07347) uses β_W=4/g₀² with precisely the normalized trace defect used here. The bare lattice one-loop coefficient in [arXiv:hep-lat/9801007, Eqs.(4),(5),(7)](https://arxiv.org/pdf/hep-lat/9801007) for pure SU(2) is b₀=11/(24π²). If a true tuned trajectory actually has the standard one-loop leading scaling g₀⁻²=2b₀ log(a_ref/a)+o(log(1/a)), then β_W/log(a_ref/a)→8b₀=11/(3π²)≈0.3715<0.5, so the k=1 case qualifies asymptotically. This perturbative calibration relation is conditional here, not an independent constructive continuum result. The k=2 simple uniform bound does not qualify at that coefficient. No extrapolated removal of all links: nested conditional projections can destroy the original low-window hypothesis, and an extensive sum of local deletion errors needs a new estimate.

## 4. Exact meeting with backward decay and remaining gates

Let W be the genuinely retained graph orbit observation above. Under a strict error bound below one, every normalized centered low vector has nonzero overlap with some bounded centered W-measurable function; the invariant polynomial algebra in the retained graph variables is dense in L² of its compact quotient pushforward because Haar coefficient polynomials separate before gauge averaging and averaging is contractive in the invariant measure. No uniform prefactor is needed for detecting an eigenspace at fixed finite regulator.

If the backward team proves an all-time common positive physical exponent m_decay>m for a dense centered algebra of these **actual retained variables**, with true autocovariances ⟨h,Pⁿh⟩ at t=na or exact physical matching time, then positivity gives ⟨h,Pⁿh⟩≥exp(−nam)|⟨h,f⟩|² and contradicts faster decay for any detected low vector. This gives the exact D6–D9 splice. No decay hypothesis is established by this coverage result. The large growing retained graph is not a small-support thick observable class; periodic center-sensitive sectors remain necessary. The independently pinned straight-path vMF estimate concerns a different joint conditioning, and individually controlled thin/overlapping chart observables do not prove joint product decay or a small aligned orbit diameter for a reduced thick map. The physical-time tied common rate on this exact algebra, included winding sectors or separate charged-sector exclusion, and rigorous continuum OS construction remain red. This is more specific coverage, not a physical lower bound.

### Transfer lesson shapes

1. Exact three-slice Perron law; no conflation of raw and stationary conditionals.
2. Variance decomposition with unproved posterior variance; two-well vMF counterexample.
3. Normalized positive likelihood oscillation→sharp TV, constant-in-y cancellation.
4. Actual gauge quotient row/posterior Markov composition; oscillation powers→positive L² spectral radius by bounded dense class.
5. Exact low physical energy→retained-label overlap with claimed constants; keep common all-time covariance as independent red premise.

Related notes: [coverage leaves](COVERAGE-TEN-DEPENDENCY-LEAVES.md), [decay atoms](../neo-research-frontiers/physical-ym/w3-soft-modes/DECAY-TEN-ATOMS.md), [D6–D10](../ym-thin-path-score-variance/BACKWARD-DECAY-D6-D10.md).
