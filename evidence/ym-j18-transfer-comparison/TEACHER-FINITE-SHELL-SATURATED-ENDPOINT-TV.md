# Teacher v13: actual saturated finite-shell prediction via endpoint decoupling

Author: Uncle Ted.

Provenance: [actual learned v13 problem-only decision 42cb2314123edbfa848bca8e8e55dd2bcbe04c5c](https://github.com/wwwourstudio/Axiom/blob/42cb2314123edbfa848bca8e8e55dd2bcbe04c5c/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v13/teacher-finite-shell-problem-decision.json). Independent method: exact raw stationary temporal-layer Markov description and endpoint total-variation decoupling, retaining the actual weak-coupling source moments. Actual quantitative bound for the subcase with **all three spatial axes saturated**; explicit spatial-volume degradation. No uniform general-shell spatial estimate or mass gap.

## 1. Genuine source and box

Use actual stationary raw SU2 Wilson μ on fixed finite nondegenerate dyadic spatial periods with V spatial sites, β≥2. This is the original Euclidean-time stationary limit, not a different ensemble. Pure free exterior source M=M_i(h) lifts without change to its raw finite staple function; |h|≤r fixed real. Let F=M−Eμ M. The audited v8 moment bound, from local conditional copies and actual stationary plaquette deficit moments, gives

    ||F||_{p,μ}² ≤ C_{p,r} |h|⁴ β^-4,             (1)

for every fixed even integer p≥4. In detail, M−1=h² G(h), |G|≤C_r Q_i and actual E Q_i^p≤C_p β^-2p in stationary pure-link geometry. Centering costs fixed factor. No no-log assertion for finite original-time tori before the limit.

Consider the v13 outgoing-raw-link box with fine halfwidth R and fixed stencil halo. Assume each of the three spatial factors is saturated (the entire spatial torus), so Λ_R consists of all raw spatial and outgoing temporal links based at times in a consecutive interval growing around the source. The DLR identity of the checked [v10 finite shell](TEACHER-BOUNDARY-PREDICTION-FINITE-SHELL-TAIL-CRITERION.md) gives exactly

    V_R=Var(Eμ[M|outside Λ_R])=Var_μ(Φ_R(b)).

We will bound this projection variance by conditioning on two full spatial slices at times a,b *inside* the time interval, outside the central source time stencil by at least R−C steps. This avoids having to identify every raw boundary temporal transporter with a gauge-fixed shell variable. Fixed C depends only on the source stencil and halo.

## 2. Actual stationary time-slice law, including longitudinal links

At each original Euclidean time t denote by X_t all 3V positively oriented spatial link variables, and G_t all V temporal raw links connecting t to t+1. The true finite periodic raw Wilson density factorizes into products

    ∏_t W(X_t,G_t,X_(t+1)),

relative to product Haar, where W is exp(−β [ all 3V temporal plaquette deficits between the slices + half of every spatial plaquette deficit in each endpoint slice ]). All plaquette deficits are in [0,2]. Thus

    a0=e^(-12βV) ≤ W ≤ 1.

Integrate G_t with normalized Haar to form K(x,y)=∫ W(x,g,y)dg. Same pointwise positive bounds. The Wilson action is invariant under orientation reversal and exchange of adjacent slices with inversion of temporal links; hence K symmetric. K is a continuous strictly positive compact integral kernel on the finite product group. Perron eigenvalue λ>0 is simple with strictly positive continuous eigenfunction Ω, normalized ∫Ω²=1. For example strict positivity and compactness imply the Perron assertion; symmetry and gauge integration agree with the actual Wilson transfer restriction previously checked. This kernel is separately invariant under slice gauge transformations (the temporal-link Haar integral changes variables accordingly), so Ω is gauge invariant. No omission of raw temporal links or independence of adjacent spatial configurations.

The exact stationary slice chain is reversible with

    π(dx)=Ω(x)² dx,
    P(x,dy)=K(x,y) Ω(y)/(λ Ω(x)) dy.

The finite raw periodic slice law is the normalized trace product of K. At fixed finite spatial periods its original-time stationary local limit is this chain by Perron spectral projection of the positive compact kernel (all other eigenvalues smaller in magnitude); this identification is the same actual stationary Wilson measure used in (1). Given the entire slice path, the raw G_t have independent conditional densities W(X_t,g,X_(t+1))/K(X_t,X_(t+1)); this is simply the exact integration of the original temporal variables, not setting G_t to identity. The conditional independence persists for finite local cylinders in the stationary limit. Thus the full raw path is a Markov chain of spatial slice states with edge emissions G_t, allowing the gauge-invariant source to depend on any of its local spatial or temporal links.

Since λΩ(x)=∫K(x,y)Ω(y)dy≤∫Ω, the true kernel admits minorization

    P(x,dy)≥a0 ζ(dy),    ζ(dy)=Ω(y)dy/∫Ω.

This immediately gives total-variation contraction between rows, and, integrating the second initial state against the stationary π,

    ε(n):= E_{x∼π} TV(P^n(x,·),π) ≤ (1−a0)^n.            (2)

This bound requires no ratio to π, no uniform lower bound for Ω across volumes and no gap at physical scale. Here TV means half the L¹ distance between probabilities. The degradation exp(−12βV) is explicit.

## 3. Exact projection comparison for saturated shell

Choose source time stencil inside [u,v], including all spatial slices required by the source and both endpoints of every temporal raw link in it. Choose full slice times a<u≤v<b inside the time interval defining Λ_R with n_-=u−a,n_+=b−v≥R−C (enlarge C by fixed lattice units). Let Z denote the entire central path segment of slice variables and temporal emissions from u through v, enough to determine F. Let Y=(X_a,X_b).

Let O be the sigma-field outside Λ_R. Because the *spatial* torus is entirely saturated, every raw variable in O is at a time beyond these two chosen interior slices. By the exact path/edge-emission factorization, Z and all these external variables are conditionally independent given X_a,X_b. This is the ordinary Markov bridge property; can be read directly from products on disjoint intervals bordered by these slices, integrating any finite cylinder of the rest and then taking the sigma-field limit. The fixed outside temporal transporter at the edge of Λ_R lies on the outside side of at least one chosen interior slice, so no gauge orbit data are thrown away. Therefore

    E[F|O,Y]=E[F|Y],
    V_R=||E[F|O]||²≤||E[F|O,Y]||²=||E[F|Y]||².         (3)

This inequality intentionally uses additional conditioning to avoid claiming that the original raw shell is itself precisely just two slice configurations. It is valid only in the fully spatially saturated geometry. For a box not saturating a spatial axis, the outside includes variables alongside the source's central time window, and (3) with only two time endpoints is not justified.

## 4. Actual endpoint information bound with true small source amplitude

This calculation gives a sharper source-amplitude dependence than using worst-case conditional bridge expectations. By stationarity and reversal of the true chain, conditional on Z the two remote endpoints are independent and have distributions P^{n_-}(X_u,·), P^{n_+}(X_v,·) (same reversed P since reversible). Put Q=law(Z,Y), μ_Z=law(Z), μ_Y=law(Y). Product total variation and marginal contraction give

    TV(Q, μ_Z⊗π⊗π) ≤ ε(n_-)+ε(n_+),
    TV(Q, μ_Z⊗μ_Y) ≤ 2[ε(n_-)+ε(n_+)].                  (4)

These identities just use actual conditional transition rows and their stationary averages, including raw temporal emissions in Z. No independent shell assumption. For each y let δ(y)=TV(law(Z|Y=y),μ_Z). Its mean equals the latter joint TV in (4) by conditional disintegration.

For any two probability measures ρ,σ and real measurable f with finite p-th moments, p>2, use the reference measure ρ+σ and |dρ−dσ|≤dρ+dσ. Hölder yields

    |∫ f(dρ−dσ)|²
       ≤ (∫ |f|^p(dρ+dσ))^(2/p) (2 TV(ρ,σ))^(2−2/p).

Indeed |dρ−dσ|/(dρ+dσ) lies in [0,1], so its L^(p/(p−1)) norm has p/(p−1)-power at most 2TV. Apply this to ρ=law(Z|Y=y), σ=μ_Z and centered F(Z). Integrate and use Hölder with exponents p/2 and p/(p−2). The first factor integrates to (2 E|F|^p)^(2/p); since 0≤δ≤1, the second factor is at most a fixed constant times (Eδ)^(1−2/p). Hence

    ||E[F|Y]||² ≤ C_p ||F||_p²
         [min(1,2(ε(n_-)+ε(n_+)))]^(1−2/p).             (5)

This estimate is robust to rare endpoint configurations with tiny joint density: no inverse bridge denominator and no uniform row convergence is used. A small joint TV controls prediction because the actual centered mark has higher moments. In the present Wilson case (1) and (2) imply, for p≥4 fixed even and R≥C+1,

    V_R ≤ C_{p,r} |h|⁴ β^-4
          exp[−(1−2/p) e^(-12βV) (R−C)].              (6)

Use the true near-field bound C_r |h|⁴ β^-4 for small R. Thus actual **quantitative** saturated-shell prediction decays in raw fine R at each fixed finite spatial geometry, with preserved weak-coupling amplitude, not just qualitative uniqueness of the finite-volume temporal chain. The estimate remains uniform over source type and bounded h. It concerns original Euclidean time in this fully saturated box; it is not the desired full spatial mass gap. Prior fixed-volume temporal truncation of complete *spatial plane histories* is a different conditional problem (and also pays a cross-section cost). Here the actual finite-shell exterior projection itself is bounded by two ordinary stationary path endpoints.

## 5. Spectral row-information variant without a worst-case endpoint ratio

For fixed finite V let p_n(x,y) be P^n density relative to π. The actual continuous positive one-step K and Ω imply p_1 bounded on the compact finite slice space; no bound independent of V asserted. Reversibility gives

    ε(n) ≤ (1/2)[∫|p_n(x,y)−1|² dπ(x)dπ(y)]^(1/2)
         = (1/2)[Tr_(L²π)(P^{2n})−1]^(1/2),  n≥1.

Cauchy is applied to the genuine row averages, and Hilbert-Schmidt norm squared equals the trace of the positive self-adjoint even power. The constant eigenfunction has eigenvalue one. This trace is of the **original time** transfer normalized by its ground-state eigenvalue on finite spatial volume, since the stationary measure is already taken in that direction; it is not the finite spatial thermal energy-difference trace from v9. Null gauge-orientation subspaces contribute nothing for n≥1. Using it inside (5) yields a possibly sharper actual finite-V estimate in terms of true row mixing or positive spectral sum. A uniform bound of this global row information in large spatial volume is not supplied and may be stronger than necessary for local-source prediction. In particular an excitation energy threshold at each fixed V, by itself, does not give a uniform Hilbert-Schmidt state count or this row TV estimate over all volumes.

## 6. Independent overlap accounting

A companion v13 worker independently selected the same fully saturated original-time Markov bridge and finite-cross-section mixing direction. Count the common fully saturated geometry, actual stationary Markov identification and nonuniform finite-volume exponential decay once. The distinct contribution here is the averaged endpoint TV-to-prediction inequality (5) with any fixed higher source moment, retaining the actual weak-coupling amplitude without an inverse endpoint-density denominator; the averaged row trace variant is optional. Neither derivation proves uniform cross-section decay.

## 7. Cutoff/volume limitation and scope of v13

For all three spatial periods bounded with V≤V_* fixed, (6) yields the requested polynomial shape in R/L for any fixed q>3 with

    A_L ≤ C_(q,p,r) β^-4 [1+ exp(12β V_*)/L]^q,

since sup_(R≥0) (1+R/L)^q exp(−c a0 R)≤C_(q,p)(1+1/(a0 L))^q. This is an actual volume-uniform bound within the **bounded cross-section and fully saturated shell subfamily**. It retains the explicit V_* dependence. If β=O(log L) and V_* is fixed, the displayed penalty is polynomial; inherited orientation smallness can dominate it only with the separate assumptions on ε,δ,B,K_L. No such cutoff budget is claimed universally.

For all actual boxes of the model directive, V is unrestricted. Even in the fully saturated regime, V can grow with R (up to order R³; not required to be bounded), and exp(12βV) prevents using this amplitude as a volume-independent A_L. When an axis is not saturated, the exact endpoint comparison does not remove the same-time spatial side shell. Thus the remaining physical gate is actual uniform partial/unsaturated shell prediction or a different local-source mixing estimate independent of cross-section, with the teacher's cutoff tolerance. Neither finite-volume positivity, the explicit Doeblin estimate nor high local source moments supply that gate. No new far spatial decay, higher CT or continuum mass gap.
