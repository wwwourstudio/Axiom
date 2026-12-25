# Actual SU(2) conditional bridge score and staple alignment

Author: Uncle Ted.

**Status:** direct analytic attack on W2 first physical leaf in true reflected cell channel. Exact finite conditional calculations below under standard finite Wilson transfer hypotheses. No native new Lean theorem and no claim a uniform Wilson W2 or continuum mass gap is proved. Unknown model-specific posterior estimates are marked RED.

## 1. Fisher path estimate removes worst-row boundary oscillation

Let k_b be the positive b-step actual finite Euclidean transfer kernel before quotient into the finite cell projection, Ω>0 ground state, normalized top eigenvalue, and C a fixed measurable true reflected cell. For start target y, the reverse-source restricted row is H_y(dx)=Ω(x)k_b(y,x)1_C(x)dμ_base(x)/Z_C(y), where Z_C(y)>0. For smooth y(t), set S_t(x)=∂_t log k_b(y(t),x). Assuming differentiability under the finite compact integral, ∂ log H=S_t−E_H S_t. Hence Fisher speed I_t=Var_{H_y}S_t.

Under positive finite transfer, k_b is the integral of the product of b one-step kernels (no assertion compressed P²=P_{2b}). Differentiating only the initial boundary gives S_t as conditional bridge expectation of ∂ log k_1(y,z_1), the posterior intermediate configurations given initial y, terminal x. Averaging x with H_y is the actual ground-state Doob bridge conditioned on terminal C: its density is proportional to Ω(x_b) ∏_{j=1}^b k_1(x_{j−1},x_j)1_C(x_b), as intermediate vacuum factors telescope. With gauge projection, differentiate also under positive temporal-link integrals and include posterior variables. Source spatial half-action derivative is constant in x and drops from variance.

By conditional variance/Jensen,
I_t ≤ E_{actual bridge | y,C}[(local first-temporal score derivative)^2].
For SU(N), define d(U)=1−Re tr(U)/N, ∥U−I∥_F²=2N d(U). When moving an initial link by Lie algebra velocity ξ_e, its incident first-temporal plaquette derivative satisfies ∣∂(Re tr U/N)∣≤sqrt(2/N)∥ξ_e∥_F sqrt(d(U)); real trace of anti-Hermitian infinitesimal vanishes. Including incidence multiplicity and couplings as appropriate, for ordinary nearest-time Wilson action
sqrt(I_t) ≤ β sqrt(2/N) Σ_e ∥ξ_e(t)∥_F sqrt(E_{actual bridge | y(t),C} d_e).
This uses Minkowski in L² and does not bound ground-state density pointwise.

Hellinger path: on common base measure, derivative ∂_t sqrt(H density)=(1/2)sqrt(H density)(S_t−E_H S_t), with squared L² norm I_t/4. Triangle integration and norm-one densities give
Aff(H_{y(0)},H_{y(1)}) ≥ max(0,1−(1/8)(∫_0^1 sqrt(I_t) dt)^2).
If all needed conditional temporal defects along path satisfy E d_e≤C_E/β, and ∫ Σ∥ξ_e∥_F≤c/√β, then affinity≥1−C_E c²/(4N), positive for suitable c. This improves worst-case O(β^-1) boundary path length to natural fluctuation O(β^-1/2). Actual posterior local energy bound and meaningful path/fiber diameter are RED. Large macroblock paths may still accumulate large length; single-link control alone does not certify W2.

**Averaged variant.** On each actual fiber with pair reference ν_v⊗ν_v, let normalized pair measure weighted by (f(u)−f(u'))² define ω_f (whenever variance positive). For a measurable path per pair, Cauchy in time gives (∫sqrt I)^2≤∫I. If independently one can bound E_{ω_f}∫I≤B<8 uniformly for **every** f, then Jensen yields weighted affinity² lower bound ≥(1−B/8)^2. Thus W2.4 residual comparison follows by the exact two-sample formula. The needed weighted path energy bound is RED. Ordinary unweighted pair-average Fisher/defect does not rule out a bad pair region supporting all variance of a high-mode f.

## 2. Actual local SU(2) Wilson heat bath inside restricted bridge

Choose b≥2 and a spatial link z on the first *intermediate* slice x_1, not initial y and not terminal x_b. Condition all other spatial and (if retained) temporal gauge link variables. The terminal Ω(x_b) and event x_b∈C are fixed when z changes, hence disappear from this conditional distribution. Interior spatial half-weights from adjacent one-step kernels combine to full Wilson coefficient. Every incident Wilson plaquette score is linear in z as a unit quaternion (including z^{-1} via conjugation/orientation). With positive weights w_j, including anisotropic incidence coefficients if applicable, conditional law is exactly
z∈S³,  ν(dz) ∝ exp[β (Σ_j w_j a_j)·z] dHaar(z),  a_j∈S³.
Here a_0 is the preferred temporal staple pointing back to y; a_0·z=Re tr U_{first-temporal}/2 and target defect d_0=1−a_0·z. All quantities w_j,a_j and relative staple differences below are determined by the conditioned exterior, independent of z.

Set W=Σ_j w_j>0, S=Σ_j w_j a_j, κ=||S||≤W. If κ>0 define a=S/κ and k=βκ. Rotational invariance gives E[z|exterior]=A(k)a, with A(k)=E[a·z], |A|≤1. Let u=1−a·z; its Haar coordinate density on S³ is proportional to sqrt(u(2−u)), 0≤u≤2. Conditional density tilt e^{-k u}. For k≥1,
numerator of E u ≤ sqrt(2)∫_0^∞ u^{3/2}e^{-ku}du =sqrt(2)Γ(5/2) k^{-5/2};
denominator ≥∫_0^{1/k} e^{-1}sqrt(u)du =2/(3e) k^{-3/2}.
Therefore
1−A(k)=E u≤K/k,  K=(3e sqrt(2)/2)Γ(5/2) <8.
It follows exactly
E[d_0|exterior]=1−A(k)a_0·a ≤ (1−a_0·a)+K/(βκ), if k≥1.
No assumption on sign a_0·a is needed for this inequality because 1−A≥0 and a_0·a≤1.

Define relative staple misalignment D=Σ_j w_j (1−a_j·a_0), nonnegative. Note S·a_0=W−D. On D≤W/2, κ≥W−D≥W/2, a_0·a≥(W−D)/W (uses sign nonnegative and κ≤W). Therefore if βW≥2,
E[d_0|exterior]≤D/W+2K/(βW) on good exterior.
On complementary D>W/2, d_0≤2 always even if κ=0. Integrate the **actual conditional exterior law under the restricted Doob bridge**; Markov Pr(D>W/2)≤2 E D/W:
**E[d_0|Y_0=y,Y_b∈C] ≤ 5 E[D|Y_0=y,Y_b∈C]/W + 2K/(βW).**
Weights W fixed per selected link type; if not, use a uniform positive lower bound on W and the corresponding local D. This is a direct actual finite SU(2) Wilson relation, not a synthetic chain or an assumed heat-bath replacement. The first missing physical estimate is now relative staple misalignment E D≤C_D/β under actual posterior and along useful path fibers. If proven, insert E d≤(5C_D+2K)/(β W) into Section 1. This would only establish a local channel control; macroblock extension and actual W1/W3 remain separate.

## 3. Why arbitrary-exterior conditional concentration is false

Exact local SU(2) temporal two-step bridge with no spatial interaction, endpoints I and −I. The intermediate z sees two equally weighted opposite staples; exponent β(a_0+a_1)·z=0, so κ=0 and law Haar for all β. E d_0=1 exactly. Model is a product convolution Wilson temporal factor with positive transfer; this is not a counterexample to connected four-dimensional fixed physical-scale Yang--Mills. It shows that a proof of uniform 1/β local concentration **for every exterior** via Wilson conditional density alone cannot work. The actual posterior must exclude high-misalignment exteriors with quantitative control.

## 4. Gauge-covariant geometric reduction, and why a naive bootstrap fails

Each relative staple product a_j a_0^{-1} is the holonomy around the closed loop formed by two staple paths between the endpoints of z, with z excluded. In an ordinary elementary cubic cell, when the two plaquettes use distinct transverse directions, their outer boundary equals the boundary of the other four faces of the corresponding cube. By lattice plaquette composition (parallel transport/conjugations to a common basepoint), the relative holonomy is a product of four conjugated/oriented face holonomies, not necessarily commuting. Frobenius triangle for unitary product gives d(product of L factors)≤L Σ d(factor). Hence D_j=1−a_j·a_0≤4 Σ_{four other faces} d(face). Opposite collinear staples can compare via a third perpendicular staple, using two cubes, giving a product of eight faces and bound 8 Σ d(face). Requires available regular cubic incidences without degenerate identification or handle separately at boundaries. These alternative faces avoid z. Thus relative misalignment reduces to nearby posterior plaquette defects, but coefficients are ≥4 (and can repeat). A global maximum upper bound on excluded-face expectations cannot close a contraction inequality from these estimates alone. The exact actual posterior coarse/good-region conditional loop concentration is still RED.

## 5. W1 and actual stationary energy average

Let D nonnegative function of full path variables determining local relative staple misalignment. If stay s(y)=P_b(y,C)≥s0 along useful y path (including if path ventures outside C, where W1 alone does not apply), then
E[D|Y_0=y,Y_b∈C]≤E[D|Y_0=y]/s0.
This is a valid weakening: unrestricted actual ground-state conditional local energy or misalignment bound along paths suffices, in conjunction with actual W1. But not uniform from mere transfer positivity.

For stationary starting Y_0∼π and m=π(·|C), integrating at most gives
∫_C m(dy) E[D|y,Y_b∈C] ≤ E_stationary D/[s0 π(C)].
Small cell mass makes this weak. It is also an unweighted average, not enough for arbitrary high-mode f or paths. A more useful result would be actual conditional defect concentration under the specific stationary exterior law, or a path-weighted local bound of Section 1. Both are unresolved.

**Actual finite homogeneous SU(2) stationary averaged estimate (coarse bound).** In ordinary finite temporal-gauge normalized Haar transfer, k_β(U,V)=e^{-β A(U,V)}, A≥0 sum of temporal defects and endpoint spatial halves, bounded local incidence. Transfer top eigenvalue λ_β≤1 (row integral ≤1, Schur/symmetry). For β≥1 restrict all n spatial links to an SU(2) quaternion ball of radius c_0/√β around I. Haar box mass≥(c β^{-3/2})^n for suitable fixed c>0; all plaquette/temporal defects ≤C'/β by unitary triangle bounds and spatial/temporal incidence count O(n). Thus k_β≥exp(−C n) on this box squared. Rayleigh with normalized indicator yields λ_β≥exp(−C n)(c β^{-3/2})^n. In temporal gauge simultaneous gauge transformations commute with kernel; positive unique top eigenfunction invariant, so top λ is physical gauge sector's top where this construction applies.

For β interpolated between β1,β2, Hölder with test f=Ω_{β1}^θΩ_{β2}^{1−θ}>0 yields T_β f≤λ_{β1}^θ λ_{β2}^{1−θ} f. Pair with positive ground state to get log-convex λ_β. Then F(β)=−log λ_β concave, F(0)=0 with normalized Haar trivial constant temporal kernel. Finite smooth positive compact kernel has simple top eigenvalue; differentiation yields F'(β)=E_stationary A by eigenvalue derivative. Concavity gives F'(β)≤F(β)/β. Therefore
E_stationary A≤n [C−log c+(3/2) log β]/β.
Spatial translation and homogeneous coordinate orientation families allow divide by multiplicity O(n) for each family, giving individual stationary plaquette mean O((1+logβ)/β); local relative-staple loops then same crude order via Section 4. This is actual homogeneous finite stationary averaged action concentration, with log loss and under stated source assumptions. It does not provide cell/bridge-specific or per-y bounds. A pressure increment bound F(β)−F(β/2)≤C n would remove log loss (via concavity bound), but is not established here and still not enough for arbitrary conditional fibers.

## 6. Revised exact red leaf

W2.7 local physical estimate can now be targeted at actual posterior relative staple loop defect ED (or weighted path Fisher control) instead of a raw uniform global row oscillation. For SU(2) with b≥2 and true intermediate link, the above conditional integration is exact. Remaining for W2: (i) actual matched finite/coarse gauge/kernel representation and true cell support, (ii) useful path or macroblock mechanism with actual conditional posterior staple alignment, (iii) weighted path or conditional channel contraction uniform at physical scale, (iv) continuous extension and uniform lift. Stay W1 and factorization W3 remain separate. No global M, bare random-link spectral claim, or assumption of Yang--Mills gap has been used.

Related: [Lüscher transfer construction lectures](https://luscher.web.cern.ch/luscher/lectures/LesHouches88.pdf). See REFLECTED-CELL-BLOCK-CHANNEL.md and W2-TEN-ATOM-CURRICULUM.md for exact dependency chain. This is a new direct local analytical derivation, not new native Lean certification.
