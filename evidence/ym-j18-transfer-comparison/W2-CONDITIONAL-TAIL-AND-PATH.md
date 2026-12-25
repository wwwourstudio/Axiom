# Conditional stationary tail, exceptional-row return, and 1D averaged Fisher paths

Author: Uncle Ted.

Status: exact conditional analytic reductions. Actual physical input estimates not established by the finite stationary bound alone. No native compile or simulations in this branch.

## A. Anchor bins and conditional tail

Assume the actual true cell C has stationary mass π(C)≥p0>0 and stay s(y)=P_b(y,C)≥s0>0 m-a.e., m=π|C normalized. For a nonnegative relative staple defect D of a local path, W2-STATIONARY-ACTION-BOUND.md and finite surface relations give E_stationary D≤K/β at homogeneous SU(2) finite lattice, fixed local incidence. Therefore
∫_C E[D|Y_0=y,Y_b∈C] dm(y) ≤ K/(β p0 s0).
For δ∈(0,1), exceptional set B={y: E[D|y,C]> K/(β p0 s0 δ)} satisfies m(B)≤δ. For several local defects, use union tail or an explicitly normalized local weighted sum; number of constraints must not grow without tracking constants. This proves most-row conditional concentration in *mass-floor* cells, not all-row concentration nor along interpolating paths. Small cells may lack p0. The conditional expectation version need only be defined a.e. for this argument.

## B. Exact high-mode exception gluing

Partition within C into G=C\B and B defined by whatever actual path-good condition is required (stationary row defect tail can inform it). Let m(G)>0, K_C true reflected Markov kernel, reversible m. Independently suppose:
- true one-step reflected return K_C(x,G)≥ε>0 for every m-a.e. x∈B;
- true reflected restriction to G has gap g>0 for m(·|G), not just a projected loop-cut estimate.

For f∈L²(m), let m_G be mean on G and V_G=∫_G(f−m_G)^2dm. Write E_cross=∫_B m(dx) K_C(x,dy)1_G(y)(f(x)−f(y))² (this equals both cross directions with the 1/2 Dirichlet convention, by symmetry) and E_G=1/2∫_{G×G} same energy. Then V_G≤E_G/g. For t>0, multiply (f(x)−m_G)^2≤(1+t)(f(x)−f(y))²+(1+1/t)(f(y)−m_G)^2 by B→G edge measure and use return + reversibility; K_C(y,B)≤1:
ε ∫_B (f−m_G)^2 dm ≤(1+t)E_cross+(1+1/t)V_G.
Since variance is minimized by global mean,
Var_m f≤V_G+∫_B(f−m_G)^2 dm≤(1+t)E_cross/ε+[1+(1+1/t)/ε]E_G/g.
Hence **λ_C≥min(ε/(1+t),g/[1+(1+1/t)/ε])**, e.g. t=1 yields min(ε/2,g ε/(ε+2)). No internal B gap needed; bad variance dealt with by actual return. This complements ordinary decomposition requiring every cell's full gap. It does not infer ε or g from tail mass.

Counterexample to using stationary tail plus stay alone: two-state reversible chain π(B)=δ∈(0,1/2), K(B,G)=h, K(G,B)=h δ/(1−δ), h arbitrarily small positive. Whole-cell stay=1 and both states communicate; normalized centered gap=h/(1−δ)→0 at fixed δ. Good restriction is trivial, but exceptional-row escape vanishes. No high-mode bound follows from small stationary bad mass and stay alone.

## C. One-dimensional averaged Fisher path avoids pointwise defect (conditional route)

The full W2 residual requires a variance-weighted pair estimate, not ordinary pair-average affinity. Consider one actual target-coordinate fiber parameterized by interval I of length ℓ≤c/√β (arc-length along selected one-dimensional link direction), with conditional target law ν_v having density w relative Lebesgue and 0<m0/ℓ≤w≤M/ℓ throughout I. Suppose conditional bridge temporal defect function D(z)≥0 on I with **fiber average** ∫ D(z)dν_v(z)≤K/β. These assumptions are actual physical fiber prerequisites; global or full-cell average is not this fiber average. The same derivation works with a fixed finite weighted sum of local affected defects and corresponding constants.

For endpoints u,u'∈I, choose straight parameter path z_t=(1−t)u+t u', velocity≤ℓ. From W2-ACTUAL-STAPLE-FISHER.md, √I_Fisher(t)≤β sqrt(2/N)ℓ sqrt(D(z_t)) for one Lie algebra direction with arc-length normalization. Fix u and draw independent u' from ν_v. For 0<t≤1, z_t law density ≤M/(tℓ) on its image; hence density relative to ν_v ≤M/(m0 t). Therefore E_{u'} D(z_t)≤KM/(β m0 t). Minkowski in L²(u') yields
(E_{u'} J(u,u'))^{1/2} ≤ ∫_0^1 (E_{u'} I_Fisher(t))^{1/2}dt
≤ ℓ sqrt(2β K M/(N m0))∫_0^1 t^{-1/2}dt
=2ℓ sqrt(2β K M/(N m0)),
where J=(∫ sqrt I_Fisher dt)^2. Thus uniform in start point
sup_u E_{u'} J≤8 βℓ² KM/(N m0)≤8 c² KM/(N m0)=J_max.
This only requires a fiber average bound and regular fiber density, not all-point D. The path integral J is symmetric under reversal because Fisher speed includes absolute velocity.

For f on fiber with variance V>0, define normalized pair probability ω_f(du,du')=(f(u)−f(u'))² ν_v(du)ν_v(du')/(2V). Since (f(u)−f(u'))²≤2[(f(u)−ν_v f)²+(f(u')−ν_v f)²], symmetry of J gives E_{ω_f}J≤2J_max. Hellinger path bound Aff≥max(0,1−J/8) and Jensen then yield
E_{ω_f}Aff²≥[max(0,1−J_max/4)]² ≥[max(0,1−2 c² K M/(N m0))]².
Insert in W2.4 exact conditional pair variance expression: for c small enough (or proved constants small), positive residual coefficient holds for **every f** in this one fiber, including high-frequency f. No pointwise full-row likelihood control. No global Ω moment.

Limitations: actual fiber support may not be an interval; density comparability and conditional average defect are still RED. A d-dimensional interpolation bound would have t^{-d/2} inside integral (diverges for d≥2), so this proof does not directly handle macroblock dimensions. Several single-coordinate estimates still need independently justified bounded-block tensorization or different form comparison; using L=N in the prior W2 full-cell criterion loses uniformity. Actual ground-state term and restrictions may obstruct coordinate product law. A rare bad exterior-fiber return argument as in B can bypass some exceptional variability only after verifying its physical escape. None of these conditional reductions establishes full W2, full cell gap or continuum mass gap.

Source notes: W2-ACTUAL-STAPLE-FISHER.md, W2-STATIONARY-ACTION-BOUND.md, REFLECTED-CELL-BLOCK-CHANNEL.md.
