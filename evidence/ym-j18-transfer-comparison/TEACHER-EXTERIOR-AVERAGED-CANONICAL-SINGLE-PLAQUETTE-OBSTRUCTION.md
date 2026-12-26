# v41 canonical source: exact single-plaquette representation obstruction on actual Wilson law

Author: Uncle Ted.

Independent research attempt on exact [v41 machine statement](https://github.com/wwwourstudio/Axiom/blob/4f64d556029609d0737c7ab115b25f902d302d8a/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v41/teacher-exterior-averaged-canonical-modal-problem-decision.json). The machine permits a frozen ordinary local plaquette susceptibility route with actual canonical source approximation and a separate remainder. This note proves a quantitative **obstruction to removing that remainder by an exact arbitrary single-copy preferred-plaquette scalar representation** before the frozen redraws. It uses actual finite-stencil raw Wilson conditional support and probability lower, and the exact canonical two-factor source, not a generic angular contrast. It does not bound the projected remainder on the actual full exterior, nor disprove approximate susceptibility or canonical decay. No new model/training or physical gap.

## 1. Actual single-link canonical source and arbitrary scalar ordinary mark

Use exactly the stated unpinned stationary Wilson SU(2) law at finite dyadic spatial periods ≥4 followed by original Euclidean-time stationary limit, β≥2, bounded real |h|≤r. Choose the actual source link i, its preferred unit staple a_0, six unit staples a_s, total H=a_0+Σ_(s=1..5) a_s. Local raw plaquette mark A=q_i·a_0=1−d_(p_i) (normalized real trace). True conditional P_i given all raw except i is the actual vMF row at field β H, normalized Haar on S³. Put κ=β|H| and m=H/|H| when nonzero; fix a_0 temporarily. Denote Haar scalar mgf

    Z(h)=∫ exp(h q·a_0) dHaar(q).

Z is even, independent of direction a_0, positive on real h. Actual normalized tilted conditional moment at given H is

    z_±(κ,m)=∫ exp(±h q·a_0) exp(κ m·q) dHaar(q)/Z(κ).

Then actual original uncentered canonical M_i(h)=z_+ z_− and F_i=M_i−E M_i. No replacement by an unnormalized tilt or independent unconditional q. An arbitrary integrable real single-copy ordinary scalar mark φ(A) (including any deterministic β,h-dependent function of preferred plaquette defect, any finite linear combination of ordinary scalar tilts w_t, or their integrable limits) yields P_i φ(A) via the same genuine conditional row. Centering by any constant is allowed. Here φ is not entitled to depend on the five variable staples; such a choice would be a different multi-variable observable.

## 2. Exact directional invariant prevents a single scalar representation

For fixed κ the uniform directional average over m∈S³ of exp(κ m·q)/Z(κ) is one for every q. Consequently

    ∫_m P_{κ,m} φ(q·a_0) dm = ∫ φ(q·a_0) dq = c_φ,             (1)

independent of κ, for every integrable φ. This is a reference integration identity in local parameters, not saying actual modes are Haar in Wilson law.

The canonical product does not obey (1). Let

    Hbar_h(κ)=∫_m z_+(κ,m) z_−(κ,m) dm.

For small κ, the conditional density is analytic with positive normalizer. At κ=0 both z_±=Z(h), and directional first derivatives are

    ∂κ z_±(0,m)= ±(m·a_0) Z'(h),

by Haar symmetry (other components vanish, mean q under Haar zero). Directional average of z_± is exactly Z(h) for every κ by (1), so averages of their higher κ derivatives vanish. The quadratic product coefficient after averaging is entirely the product of first derivatives:

    **Hbar_h(κ)=Z(h)^2−κ² Z'(h)^2/4 + O_r(h² κ⁴)**              (2)

uniformly |h|≤r and |κ|≤κ_* fixed small. Use ∫(m·a_0)^2=1/4 on unit S³. The odd κ terms vanish by m→−m. To justify the displayed h² factor in fourth-order remainder, Hbar is even smooth in h, and Hbar_0(κ)=1 for all κ. On compact |h|≤r, |κ|≤1 all mixed derivatives through order 2 in h and 4 in κ bounded by direct differentiation under compact Haar integral, denominator Z(κ) bounded below by a positive constant. In particular ∂κ^4 Hbar at h=0 and its first h derivative vanish, so its absolute value ≤C_r h². Taylor with remainder then yields (2). This is an exact local canonical-source expansion at *small conditional field κ*, not weak-coupling expansion at typical |H|≈6 and not a source-amplitude or physical decay estimate.

For real h, |Z'(h)|≥|h|/4: by sign symmetry for h≥0, Z'(h)=E[A sinh(hA)]≥h E A²=h/4; oddness handles h<0. Choose fixed κ_1∈(0,1/2) sufficiently small depending only on r, so from (2)

    Hbar_h(0)−Hbar_h(κ_1)≥c_r h²

for every |h|≤r. Also |∂κ Hbar_h|≤C_r h² on that compact interval by evenness in h and mixed derivative bound. Thus two fixed disjoint positive intervals I_0,I_1⊂(0,1) of nonzero length, one sufficiently close to zero and one close to κ_1, have Hbar_h(κ) values separated by ≥c'_r h² between the intervals, uniformly in h≠0. For instance choose interval widths proportional to the separation constant divided by the derivative bound, with I_0 not containing exactly zero so its radial volume is positive.

By (1), subtracting P_i of ANY single scalar function φ(A) and any constant from M_i cannot make the angular averages on both intervals vanish. For a fixed h≠0 and β≥2 this already obstructs a vanishing **uniform pointwise** approximation on conditional fields |H|≤1, since κ intervals correspond to |H|=κ/β. Need ensure these fields occur in genuine support and derive actual-law quantitative residual; next section.

## 3. Genuine raw five-edge support with a quantitative volume-independent local density lower

Source geometry is the actual raw 4D nondegenerate lattice: six plaquettes containing link i, each with unique opposite parallel raw link, distinct since periods≥4. Choose the five opposite parallel links of the five nonpreferred plaquettes. None is source i; none enters a different one of the six source staples (other edges of each staple perpendicular); preferred a_0 unaffected. Condition on every raw link except those five, including the actual q_i and all other preferred/connector links. With fixed complement, changing each selected opposite link changes exactly its own oriented unit staple by left/right multiplication or inversion, a Haar-preserving bijection. Their joint conditional law is not asserted independent. It is actual finite raw DLR with density proportional to exp(−β Σ_{plaquettes incident to at least one of five} d_p) relative product normalized Haar. At most 30 distinct plaquettes, each defect in [0,2], so nonnegative action sum ≤60. Normalizer ≤1, and the actual conditional density is everywhere ≥exp(−60β) with respect to that Haar reference. This bound passes directly to stationary finite-spatial law by local DLR; no external pin or volume correction. Thus given the fixed complement their actual staple-vector law dominates e^(-60β) times five independent Haar unit vectors **as a reference measure lower bound**, not a replacement of the actual measure.

Uniform Lebesgue density lower for their sum plus fixed a_0: For two independent Haar S³ unit vectors U,V in R⁴, X=U+V is rotation-invariant; let s=|X|∈[0,2]. x=U·V has normalized density proportional sqrt(1−x²), and x=s²/2−1. Therefore radial X density proportional s² sqrt(1−s²/4); dividing by ordinary four-dimensional radial volume 2π² s³ gives Lebesgue density

    p_X(x_vec)=c sqrt(1−|x_vec|²/4)/|x_vec|, 0<|x_vec|<2.

This is positive and bounded below by a numerical constant on 0<|x_vec|≤3/2 (integrable singularity at zero harmless). Write five reference vectors as pair sums X,Y and fifth Z0 separately, independent under the reference product Haar. On the events |Y|≤1/8 and |Z0+a_0|≤1/8, both have fixed positive reference probability independent of a_0. For any |H|≤1, |H−a_0−Y−Z0|≤5/4. Convolution with p_X thus gives H=a_0+X+Y+Z0 reference Lebesgue density ≥c on unit ball (a.e.), uniform fixed a_0. Combining with DLR comparison,

    **Law(H | fixed complement of five links) dominates
          c exp(−60β) 1_(|H|≤1) d^4H.**                     (3)

This proves actual support of all modal directions at |H|≤1, with a genuine cutoff-dependent local mass lower, not assumed typicality. It holds for every fixed complement up to actual conditional version null sets. At κ=0 use Haar row (orientation irrelevant).

## 4. Quantitative actual L² obstruction uniformly over scalar marks

Let φ be any real scalar function with finite Haar L¹ of q·a_0, and c any real constant (including the centering needed for F_i or P_iφ). Any square-integrable actual single-plaquette scalar mark meets this integrability by positive bounded raw one-link DLR at finite β. Under fixed complement in §3, a_0 is fixed and P_iφ(H) is precisely the true conditional single-link function of H, independently of fixed q_i there; M_i(H) is also. For every directional radius κ∈I_0∪I_1, Jensen on the unit sphere m and (1) imply

    ∫_m |M_h(κ,m)−P_{κ,m} φ−c|² dm
        ≥ |Hbar_h(κ)−c_φ−c|².

For any real u, because Hbar_h values on I_0 vs I_1 separated by ≥c'_r h², the integral of |Hbar_h(κ)−u|² with radial weight κ³ dκ over their union is ≥c''_r h⁴. Explicitly if u below midpoint between interval ranges all of higher-range interval at least half gap away, otherwise lower-range interval; both intervals have fixed strictly positive radial weight independent of h,β. Change radial coordinate |H|=κ/β in four dimensions, volume element 2π² β^-4 κ³ dκ dm. I_0∪I_1⊂(0,1) falls in |H|≤1 for all β≥2. Equation (3) now gives, after integrating actual fixed complement,

    **||M_i(h) − P_i φ(A) − c||²_(L²(actual μ))
          ≥ c_r |h|⁴ β^-4 exp(−60β).**                     (4)

In particular the identical lower holds for ||F_i−P_i φ(A)||² after incorporating −E M_i into arbitrary constant, or centered P_iφ with another constant. The infimum over every integrable single preferred-plaquette scalar φ and constants (even β,h-dependent) obeys the same lower. An even more direct uniform pointwise support lower is sup_(|H|≤1) |M_h−P_iφ−c|≥c_r h². The actual L² lower (4) is much smaller at weak coupling, because the conditional fields of small κ used here are exponentially rare. No claim that this is a sharp residual lower on typical good backgrounds. h=0 trivial.

## 5. Meaning for the exact v41 frozen susceptibility and limits

The leading checked approximation in the machine decision F_i=c_h P_i D_0+e_h with c_h=h²/(3β²), ordinary preferred plaquette defect D_0, actual absolute remainder O_r(h²β^-3) is compatible with (4). This note proves it **cannot be converted into an exact pre-redraw representation** merely by choosing a better deterministic univariate function of that same ordinary plaquette, nor by taking arbitrarily many linear combinations/finite differences of scalar preferred-plaquette tilts (they still give a scalar φ with P_i projection and centering). The source-specific lost information is the nonconstant angular-degree-zero part of the actual conditional *product* z_+ z_- as a function of local staple magnitude. A single-copy scalar conditional moment's angular average is independent of that magnitude. Any exact replacement intended at this local level needs genuinely additional local variables, nonlinear products of conditional moments, or actual replica structure; this is a precise structural obstruction, not a repeated normalization/tilt definition.

Crucially P_B, P_C, and actual coherent angular output projections are contractions that can annihilate this residual; (4) does NOT give a lower bound after any of those projections, nor a lower relative to surviving J. It does not rule out that the actual approximate ordinary-plaquette susceptibility plus source-specific localization of the residual supplies the v41 physical estimate. Nor does it rule out an exact representation only after P_B (as opposed to local equality before it). No claim that rare configurations persist in full original-time exterior predictor or matter at physical distance. The exact remaining research task is actual exterior-averaged canonical modal signed overlap or actual ordinary plaque susceptibility with a compatible projected remainder/J budget, potentially using genuinely multi-plaquette/replica structure. No physical q>3 profile, actual uniform gap, cap, hidden or continuum theorem. Independent review requested.
