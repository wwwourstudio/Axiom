# Teacher gauge-invariant exterior mean: exact central pins and sparse source defects

Author: Uncle Ted.

**Provenance:** owner-authorized independent problem-only instance from frozen registry 8211f52: "The unresolved low overlap is now solely gauge-invariant exterior mean score against gauge-averaged low functions; no gauge orientation slow modes independently remain. Their covariance is the remaining physical estimate, not a theorem supplied here." No method prescribed. Worker independently uses genuine source stabilizers and conditional orientation locality. Inherits analytically reviewed 6dfd764 (full trimmed gauge-orientation projection) and 9f63f67 (distinct untrimmed color tube conditional means). This is an analytic partial result on the actual model, not a native Lean proof.

**Status:** actual fixed-pin gauge-invariant exterior covariance vanishes identically on center-gauge-equivalent source pins for arbitrary volume. A pointwise bound for sparse departures from such source pins is proved. Actual arbitrary source pins and the color-relative tube denominator remain open. No physical mass-gap or uniform physical-time decay claim.

## 1. True source gauge symmetry at each exterior

Use exactly the full trimmed setup of TEACHER-LOW-EXTERIOR-GAUGE-ORIENTATION-PROJECTION.md (6dfd764): nondegenerate periodic finite SU2 Wilson lattice, regular independent source path mesh, all-path noninteracting selected interiors, exterior ξ, actual endpoint convolution densities q_e(v|ξ) with normalized Haar, q_e≥e^-δ, |q_e−1|≤ε=e^δ−1, |D log q_e|≤G, |D q_e|≤B=e^δ G. These constants are volume independent and ε→0 rapidly under the inherited β=O(log L) assumption.

For every actual ξ, coarse pins V, and independent Haar coarse vertex gauges g, write
  Q(g,ξ,V)=∏_(e:x→y) q_e(g_x^-1 V_e g_y|ξ),
  Z_ξ(V)=∫ Q dg,
  r̄_X(ξ,V)=−D_X log Z_ξ(V).
The true fixed-pin augmented exterior law is ρ̄_V(dξ)=p(V)^-1 Z_ξ(V)ν(dξ) as in 6dfd764, not an arbitrary reference Gibbs law. In addition to exterior gauge invariance established there, Z at each ξ is invariant under arbitrary **source** vertex gauge action h:
  Z_ξ(h⋅V)=Z_ξ(V), (h⋅V)_e=h_x V_e h_y^-1,
by the source variable substitution g'_x=h_x^-1 g_x in the product Haar integral. This is a function identity at fixed exterior, not a claim the actual fixed-V posterior independently rotates its source gauges.

Use tangent convention X_e=(dV_e)V_e^-1∈su2. Under h, X'_e=Ad_(h_x) X_e, an isometry in unit S³ metric. Consequently the source gradient vectors transform equivariantly, and every r̄ is orthogonal to all infinitesimal gauge directions
  X_e=A_x−Ad_(V_e)A_y.
For arbitrary fixed V this gives an exact deterministic kernel of the actual posterior covariance matrix of r̄. At root vertex x0, the stabilizer of V consists of assignments h_x obtained by parallel transport from h_x0 centralizing every based graph holonomy. This follows by h_x V_e=V_e h_y along a spanning tree and the resulting cycle consistency. For every ξ, gradient at edge e belongs to the fixed subspace of Ad of this transported stabilizer.

## 2. Actual central and reducible source pins

Call V center-gauge-equivalent if source gauge transformation makes every V_e belong to {+I,−I}. On a connected graph this is equivalent to every based graph holonomy being central: choose tree gauge to identity on tree edges, then each off-tree edge equals a based fundamental-cycle holonomy up to inversion/conjugation. Nontrivial center-valued winding holonomies are permitted.

At any such center-valued pin V0, simultaneous h_x=h for all vertices leaves V0 fixed. Since Ad SU2 has no nonzero fixed vector, gradient equivariance implies
  D_X log Z_ξ(V0)=0
for every ξ and every collective source direction X. By gauge invariance the same holds at every center-gauge-equivalent pin. In particular
  Var_(ρ̄_V)(r̄_X)=0, Cov_(ρ̄_V)(r̄_X,ψ̄)=0
for every actual gauge-averaged exterior low function ψ̄. This is exact for all β and lattice sizes for which the underlying representation holds, not an asymptotic approximation or an assumed exterior mixing inequality. Use the weak orientation bounds from 6dfd764 at large L to bound the remaining nongauge-averaged score terms. The gauge-invariant covariance gate of that full direct route is closed **on these pins only**, uniformly volume.

If based holonomies lie in a common maximal torus and some holonomy is noncentral, the stabilizer is precisely that torus (transported to vertices). Its adjoint fixed space is its Lie algebra axis. Thus only axial gradient components survive, one dimension per edge, and any X perpendicular to that axis edgewise has identically zero mean score. If two holonomies are noncentral with nonparallel axes, the common centralizer is just ±I; its adjoint fixed space is all su2 and this symmetry does not eliminate any tangent direction. No irreducible pin gap inferred.

## 3. Actual score locality for sparse source defects

Assume the regular coarse graph has maximum degree Δ bounded independently of volume and a fixed girth lower bound g0≥3 (e.g. simple cubic periodic mesh with side lengths ≥4 has g0=4; no self-loops). Work in a source gauge in which V_e is center-valued off a specified edge set D (size d), with arbitrary SU2 values on D. Let V0 equal V off D and replace pins on D by +I, so V0 is center-valued and r̄(ξ,V0)=0. This is a mathematical comparison of orientation measures at the same ξ, not a change of actual posterior to ρ̄_V0 or replacement of any physical pin.

At fixed ξ compare orientation measures π_g^{ξ,V}=Q/Z_ξ(V) and π_g^{ξ,V0}. Only edge factors on D differ. Each actual conditional local score r_e(g,ξ,V) (linear functional on unit edge tangent) has magnitude ≤G, and is identical at V and V0 when e is outside D. In both orientation measures, the same influence upper matrix C_xy=m_xy tanh(δ/2) has row and column sums ≤θ=Δ tanh(δ/2)<1, by the actual conditional log-ratio TV bound in 6dfd764. Let b_x=1 if x lies at an endpoint of D, zero otherwise. For simultaneous random-scan maximal coupling of the two stationary marginal orientation chains, mismatch probabilities satisfy
  p(t+1) ≤ (1−1/N)p(t) + (1/N)(C p(t)+b).
As there, iterate to upper bound limsup p≤Σ_(n≥0) C^n b. For a vertex at graph distance j from the endpoints of D this gives ≤θ^j/(1−θ). For an edge e outside D at line graph distance k≥1 from D, both endpoints have graph distance at least k−1 from D endpoints. Conditional score expectation difference hence bounded by 4G θ^(k−1)/(1−θ), uniformly ξ. At e∈D use the trivial bound G for mean score. In all cases the prior actual gauge cycle estimate at fixed ξ and V also applies:
  ||r̄_e(ξ,V)||≤C_Δ B ε^(g0−1).
This bound follows from cancellation of degree-one gauge polymers and summation of connected edge sets of size at least g0; use fixed girth lower bound rather than actual varying girth. Combining with the source comparison yields
  ||r̄_e||≤C G min(ε^(g0−1), θ^max(k−1,0)/(1−θ)).
For sufficiently small δ, θ≤C_Δ ε and B≤2G, with graph-dependent constants only.

A line graph with bounded degree has at most d A^k edges at distance exactly k from D, with fixed A≥2. Split the sum of squared per-edge estimates at k=g0. The near shells contribute at most C_(Δ,g0) d G² ε^(2g0−2). For k>g0 the remaining geometric sum is bounded by C d G² Σ_(k>g0) A^k θ^(2k−2)≤C_(Δ,g0) d G² ε^(2g0) when Aθ²≤1/2. Thus
  ||r̄(ξ,V)||²_(product tangent)≤C_(Δ,g0) d G² ε^(2g0−2)
pointwise in EVERY ξ; for D empty use §2 exactly. Constants independent total spatial volume, and this inequality survives any source gauge transformation because gradient coordinates transform isometrically.

By Cauchy at each ξ and actual posterior integration,
  Var_(ρ̄_V)(r̄_X) ≤ E_(ρ̄_V)|r̄_X|²
    ≤ C_(Δ,g0) d G² ε^(2g0−2) ||X||².
For any unit gauge-averaged low function (norm contraction from 6dfd764), its covariance with the actual mean score is ≤ C sqrt(d) G ε^(g0−1)||X||. This closes the full direct retained gauge-mean low covariance leaf for families of fixed pins satisfying d G² ε^(2g0−2)→0, including bounded defect count uniformly arbitrary total volume. It gives no uniform bound for arbitrary pins when d grows arbitrarily fast with volume or even an arbitrary number of noncentral source links after gauge choice. No use of source-pin averaging, no exterior law decorrelation, and no posterior density comparison across volumes.

## 4. Exact frontier
The result uses the genuine source gauge action rather than assuming physical exterior gauge-invariant fluctuations absent. Center-equivalent pin set is generically Haar-null, and this sparse-defect class is not established typical for the true raw coarse pin law; earlier thin-path Haar amplification suggests the opposite for large classes of loops. Arbitrary irreducible coarse holonomies are allowed by actual Wilson law. Neither full color-relative tube mean denominator nor the general source-curvature bound follows from special pins, and arbitrary volume can defeat the d factor. The next unresolved estimate remains actual gauge-invariant exterior mean covariance for arbitrary fixed pin geometry, not gauge orientation or central/reducible source symmetry. Physical reconstruction remains separate.
