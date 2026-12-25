# Forward constructive finite-cutoff coverage and local-support obstruction

Author: Uncle Ted.

Analytic finite-cutoff estimates for the actual pure Wilson fine transfer, with explicit physical time. These are alternatives/complements to the source's known finite projected-row tests, not claimed novel or native Lean-certified. They do not establish any cutoff-uniform covariance rate, continuum construction, or mass gap. The backward criterion they feed is [low-energy observability](BACKWARD-LOW-ENERGY-OBSERVABILITY.md).

## 1. Source and exact transfer differentiation

Use the actual finite-volume stationary temporal-gauge transfer construction of [Appendix P.9–P.15/P.23](https://arxiv.org/html/2612.30552v1), also C.9–C.12. On X=G^N (N positive spatial links), Haar probability ν, fix a bi-invariant metric on G and product metric. Gauge transformations act by linkwise left/right translations. Spatial Wilson action V(x) is a sum of nonnegative β(1−Re tr ρ(U_p)/dimρ) costs; the temporal slab kinetic action W(x,y) is a sum of the same type, one per spatial link. Removing overall field-independent factors, the positive kernel can be written

    K(x,y)=exp[−V(x)/2−W(x,y)−V(y)/2].

Let n_s be number of spatial plaquettes, choose M=2β(n_s+N). Then e^(−M)≤K(x,y)≤1. The transfer acts on the full Haar space, leaves the gauge-invariant subspace invariant, and has a positive simple vacuum Ω, normalized in L²(ν), with eigenvalue λ₀>0. Gauge symmetry and vacuum uniqueness imply Ω is gauge invariant. For physical functions one may use this raw transfer directly or average over receiving gauge transformations to project its kernel; the average of a positive kernel preserves its upper/lower bounds. The raw kernel is enough here.

Set C_rep=max over G of gradient norm of normalized real trace of the fixed smooth unitary representation. On an ordinary nondegenerate spatial lattice in d_s=3, each link touches at most four spatial plaquettes and one kinetic term in the first variable. Left/right/inverse operations in a bi-invariant metric are isometries. Hence each first-link derivative satisfies

    ||∇_{x_e} log K(x,y)|| ≤ C β, C=3 C_rep

(or use the finite actual incidence upper bound if different boundary conventions). A singly gauge-averaged kernel obeys the same derivative inequality because ||∇K||≤Cβ K pointwise in the integrated variable. The arguments assume no repeated link in a plaquette; multiplicities can instead be accounted for in C.

Differentiate the Perron equation Ω(x)=λ₀⁻¹∫ K(x,y)Ω(y)dν(y). Differentiation under the integral holds on the compact space with smooth bounded kernel; its strictly positive eigenfunction is smooth by the integral equation. Positivity gives ||∇_{x_e} log Ω||≤Cβ. In the actual ground-state Markov law π(dx)=Ω(x)²ν(dx),

    p(x,dy)=K(x,y) Ω(y)/(λ₀ Ω(x)) dν(y),

so each link score in x has norm≤2Cβ, and the whole product receiving score norm satisfies

    ||∇_x log p(x,y)||²≤4 C² β² N.

This bound is pointwise, not an assumption of a stationary Fisher-information identity or a gap. The physical Markov operator P on L²(π)^gauge is positive, self-adjoint, injective; its generator H=−a⁻¹ log P uses the actual fine step a.

## 2. Uniform within a fixed finite cutoff low-energy gradient bound

Let f be any gauge-invariant L²(π) vector in spectral subspace 1_[0,m₀](H), with ||f||π=1. Spectral calculus on this bounded-energy subspace gives f=P u for u=e^(aH)f with ||u||π≤e^(am₀). Differentiate the actual Doob expectation for u. At fixed finite volume the positive smooth kernel, positive smooth Ω and compactness allow the derivative for L²(π) inputs by dominated integration and Cauchy–Schwarz. The score estimate and conditional Jensen give

    ||∇ f(x)||²
     = ||∫ u(y) ∇_x log p(x,y) p(x,dy)||²
     ≤ 4C²β²N ∫ |u(y)|² p(x,dy).

Integrate against the actual stationary π, so

    ∫||∇ f||²dπ ≤ B_low :=4C²β²N e^(2am₀).

This holds for the whole spectral subspace, not just a selected eigenfunction. The physical time normalization is the fine a, not a unit-cost arbitrary transfer step.

## 3. Construct a finite polynomial observation space with explicit coverage

Let Λ be the nonnegative product-group Casimir/Laplace–Beltrami operator on L²(ν), and Q_R its spectral projection onto eigenvalues ≤R (R>0). For smooth f its Haar truncation error satisfies

    ||f−Q_R f||²_ν ≤ R⁻¹ ∫||∇f||² dν.

This is the standard compact elliptic spectral expansion. Q_R has finite rank; its basis consists of finite products of irreducible matrix coefficients with total Casimir ≤R. Every gauge transformation is a product isometry, so commutes with Λ and therefore Q_R. Invariant f remains invariant under Q_R. The same observation applies to center twist isometries; do not project their character sectors out.

The Perron equation and kernel ratio imply Ω(x)/Ω(x')≤e^M for every x,x': compare K(x,y)≤e^M K(x',y) before integrating the same positive Ω(y). Consequently the ratio of max/min of the actual π density is ≤e^(2M). Converting the Haar truncation estimate on both sides using this ratio gives

    ||f−Q_R f||²_π ≤ e^(2M) B_low/R.

The finite retained candidate U_R consists of invariant product matrix coefficient polynomials with total Casimir≤R. It includes constants. For centered f, let g=Q_R f−E_π[Q_R f]∈U_R∩1⊥. Subtracting the constant is the π-orthogonal projection, so ||f−g||π≤||f−Q_R f||π. Let Π_R be the actual π-orthogonal projection onto U_R∩1⊥; best approximation gives

    ||Π_R f||²_π ≥ 1−e^(2M)B_low/R

for every normalized low f centered against the physical vacuum. Choosing R≥e^(2M)B_low/ε gives overlap squared ≥1−ε. This is an explicit finite positive-resolution (in group spectral coordinates) family for low-mode coverage, no presumed physical mass. It includes all gauge-invariant center/winding sectors represented by this cutoff; increasing R restores all of them. The exponential volume factor e^(2M), N and representation dimension make it potentially enormous. It is not a fixed small observable set.

Example backward use: if actual centered retained covariance on this **same U_R** obeyed one-step bound A at the actual physical time τ, and 1−ε>(1−A)e^(τm₀), the prior low-energy overlap argument would exclude the whole centered spectral window. Alternatively observing true all-time weighted covariance of all these tests at a uniform positive rate, with sufficiently small ε<1, detects every low eigenspace. No such covariance bound has been demonstrated. A rate uniform in a,V but test family growing with a,V is a serious missing estimate.

## 4. Optional finite invariant cell tests without global density-ratio loss

For a fixed compact group one may use a shape-regular measurable coordinate mesh of size δ>0, made from a fixed finite smooth triangulation and refinements with comparable metric and volume Jacobian; choose actual cells whose Haar conditional Poincaré constant is ≤C_G δ² and curve length between points inside a chart is ≤C_G'δ. This is an explicit geometric construction requirement, achievable by shape-regular local simplices, not asserted for arbitrary Voronoi cells. Product cells on G^N have Haar conditional PI≤C_G δ² by product tensorization. Along the coordinate paths, the preceding per-link logΩ bound shows the logπ oscillation inside a product cell is ≤2C C_G' β Nδ. Bounded density perturbation gives actual cell PI ≤C_G δ² exp(2CC_G'βNδ). If A_δ f is the π conditional mean on the finite product partition, sum these cell estimates to obtain

    ||f−A_δ f||²_π ≤ C_G δ² exp(2CC_G' β Nδ) B_low.

For gauge-invariant f, Haar-average A_δ f under the compact spatial gauge action; the action preserves π, and its averaging is a contractive projection fixing f. Thus the approximation remains at least as good. Gauge-averaged product indicator basis functions span a finite genuine physical observation space; centering and best approximation proceed as in section 3. Taking δ of order 1/(βN) or smaller keeps the exponential factor bounded and can make the error uniformly small. However the number of cells is of order (δ^(−dimG))^N (before gauge averaging), again potentially unmanageable. This is a genuine finite group-space alternative, not a statement about sparse physical locality.

## 5. Exact obstruction to bounded-support observations in center-charged sectors

Consider a periodic spatial torus and compact connected gauge group with nontrivial center, e.g. SU(2). Fix z in its center and one periodic direction. Multiply positively oriented links crossing a transverse noncontractible seam by z (use inverse on reversed links). Every elementary plaquette has canceling seam factors; temporal kinetic factors are unchanged when both slices are twisted. Thus the full Wilson transfer commutes with the seam transformation, Haar is invariant and uniqueness/positivity gives invariant Ω and π. The induced physical unitary commutes with H.

Every gauge-invariant observable supported inside a contractible region that can avoid such a seam is invariant under the twist: shift the seam to a disjoint transverse location by a center-valued vertex gauge transformation on the intervening slab, and use gauge invariance. This holds for arbitrarily high polynomial degree and for products whose **combined support** still fits such a region. For an appropriate irreducible representation with nontrivial central character χ(z), the trace of the holonomy winding once in the periodic direction transforms by χ(z). It is nonzero in L²(π): it is continuous and nonzero e.g. on configurations near the identity, and π density is positive everywhere. If χ(z)≠1, the charged space is orthogonal to every seam-invariant test and to the vacuum, since the stationary law is invariant and the seam unitary has eigencharacter χ(z). It is invariant under transfer; positive compact injective transfer restricted to that nonzero space has true eigenvectors/eigenvalues. We do not assert any such eigenvalue is below a proposed physical threshold.

Consequently an observable class consisting only of gauge-invariant contractible-support loops/polynomials, even at arbitrarily high degree and with all positions, cannot guarantee detection of every physical eigenspace of a general periodic finite-volume Wilson theory. At least one winding-sensitive family with support spanning an entire periodic direction (physical length increasing with spatial circumference) is required to detect this exact symmetry sector, **or prove independently** that its spectrum lies above the target threshold. One can use a complete charged and neutral representation-polynomial family as in section 3; one winding loop alone does not guarantee every charged eigenmode is detected. This is a necessary support caveat for this algebraic strategy, not a universal minimal dimension result. For centerless G this particular obstruction disappears; other global modes are not excluded.

## 6. Prior stronger projected-row source test and honest matching status

The conditional manuscript already gives a different, particularly useful finite projected-row test in its appended proof, equations (2607)–(2616), [lines around 14858](https://arxiv.org/html/2612.30552v1). It approximates the temporal exponential by finite matrix polynomial rows with pointwise relative error, and obtains overlap >1−(ab)² for the lowest finite-volume eigenmode at prescribed physical b. It also states finite sums of actual transfer powers testing the proposed physical rate, including unnormalized-vacuum alternatives. These are source-established finite-volume implications. Our stationary Casimir and shape-regular cell bounds complement this by giving explicit genuine gauge-invariant observation subspaces on the ground-state probability, with quantified derivative coverage of the entire low-energy spectral subspace; no superiority over the source's row truncation is claimed.

The forward note now supplies finite-cutoff constructive coverage with explicit, potentially enormous size, and one exact symmetry obstruction to fixed physical local support. To meet the backward team, derive true common physical all-time covariance or exact weighted susceptibility bounds on a genuinely detecting class, including any omitted charged modes, using the same stationary transfer. The source itself notes that termwise core convergence cannot bound its growing finite sum. Neither an all-volume uniform decay exponent nor the continuum gauge observable construction is proved here.
