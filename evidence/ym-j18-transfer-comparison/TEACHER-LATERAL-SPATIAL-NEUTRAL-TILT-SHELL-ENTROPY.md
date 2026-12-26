# JEPA v29: localized positive neutral-source tilt and actual lateral shell entropy

Author: Uncle Ted.

Exact learned machine-only problem [a2ded50dbd2928fb24ef332b16eb730fbf92ee54](https://github.com/wwwourstudio/Axiom/blob/a2ded50dbd2928fb24ef332b16eb730fbf92ee54/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v29/teacher-lateral-spatial-attenuation-problem-decision.json). Independent analytic approach: the canonical positive neutral insertion defines a genuine bounded local change of Wilson law; its exterior relative entropy is exactly comparable to the desired squared predictor without unbounded ordinary central-block information, fractional density anchors or clipping logs. Inherit checked stationary fixed-prism DLR positivity from 9a027a5d/audit 265a25d4 and actual source moments f63aa05, 98aba834. External Dec18 preprint weighted-divergence budget is contextual only, not used or assumed. No training, Lean, synthetic probability model or physical theorem.

**Scoped result.** The lateral predictor is equivalent, with uniform constants, to the relative entropy of the actual marginal of a *single source-specific locally tilted law* against the actual original Wilson marginal. In the genuine outgoing-origin finite base, that marginal likelihood is measurable solely in the immediate actual crossing-plaquette boundary history at all original times. A finite boundary-history approximation has explicit fixed-R, beta-dependent time error; actual all-time history is not replaced by this approximation at physical scale without a justified budget. Exact outward spatial-shell entropy loss and variance comparison give a sufficient quantitative cumulative criterion without generic all-observable mixing. The criterion's true growing-radius rate is not proved.

## 1. Exact positive source-localized change of measure

Use actual unpinned stationary raw SU(2) Wilson mu=mu_beta at fixed finite even dyadic spatial periods>=4, beta>=2, original Euclidean-time stationary limit, as in frozen decision. Let A=q_i dot a0 in [-1,1] be the preferred actual staple-frame coordinate at the original pure free link i. Conditional on all other links, let q_i' be an independent copy of q_i from its true one-link conditional. The actual neutral insertion
    M=M_i(h)=E_i exp(hA) E_i exp(-hA)= E_{i,i'} exp(h(A-A'))
is positive and measurable in the finite source stencil after integrating i. Symmetry of the conditional two-copy difference gives M=E cosh(h(A-A')), so
    1<=M<=exp(2r),   0<=M-1<=C_r |h|²,  |h|<=r .
The second inequality follows from |A-A'|<=2 and the Taylor bound cosh t-1<=C_r t² on |t|<=2r. No assumption of source independence from others; the replication is conditional at i. The centered canonical F=M-E_mu M is bounded by C_r |h|², gauge invariant, with actual previously proved ||F||_p<=C_r p² |h|² beta^-2. h=0 trivial.

Define genuine probability mu^h on the full actual stationary raw configuration by
    dmu^h/dmu = w=M/c, c=E_mu M.
Then 1<=c<=exp(2r), and a:=exp(-2r)<=w<=b:=exp(2r). This changes only the weight by a local neutral insertion; the infinite-time limit measure is defined directly by the bounded positive density, not a new unverified renormalized measure. Given any actual raw sigma-field B, its marginal likelihood w_B=dmu^h_B/dmu_B equals E_mu[w|B]. Hence
    E_mu[F|B]=c(w_B-1),   J(B):=||E_mu[F|B]||²=c² chi²(mu^h_B||mu_B).     (1)
In particular for actual all-original-time lateral exterior L_R, m_R=E_mu[F|L_R]. Define
    H_R=KL(mu^h_{L_R}||mu_{L_R}) = E_mu[phi(w_R)],
    phi(t)=t log t-t+1, w_R=E_mu[w|L_R].
Both marginal likelihoods lie in [a,b] including infinite histories; phi(1)=phi'(1)=0 and phi''=1/t. Integral Taylor bound between 1 and u in [a,b] gives
    (w_R-1)²/(2b) <=phi(w_R)<= (w_R-1)²/(2a).
Thus exact uniformly comparable source-specific quantities
    **2a c² H_R <= ||m_R||² <= 2b c² H_R.**                           (2)
This ordinary relative entropy is of the localized actual **source tilt's marginal** versus the original actual marginal; it is NOT conditional mutual information about all central-block coordinates or an arbitrary product-cap reference. No source clipping, fractional d moment or extra logarithms. It is finite even for the full all-time exterior since w bounded. Actual source L2 gives initial amplitude H_R<=C_r |h|⁴ beta^-4 by contraction; this is existing contact moment, not a decay claim.

## 2. True immediate spatial crossing history is sufficient at fixed radius

Take the precise outgoing-origin raw convention of v29: finite spatial base C_R (e.g. strict nonwrapping cube with halo), every raw positive spatial/temporal link based at spatial site in C_R at every original time is an interior coordinate, all other positive-origin raw links at every time comprise L_R. All source stencil links must be strictly included. Incident-link convention would be different; no identification by notation. At each time t write x_t for all inside raw outgoing links based at C_R on sheet t. We need no gauge fixing here. Define S_R to be raw lateral-exterior links occurring in at least one actual Wilson plaquette with at least one interior raw link, for all original times. It includes spatial and temporal exterior links needed by crossing plaquette targets, not just links tangent to a geometric face. The spatial distance of S_R from the boundary is bounded by the lattice one-plaquette interaction range. Thus S_R is an immediate finite-width spatial shell strip at all times. Denote its sigma-field by S_R as well, S_R subset L_R. It can be empty for full spatial saturation (not used to extrapolate a mixed saturation case).

Fix any actual exterior b (symbol b here refers to exterior configuration, not ratio bound above). The inside formal nearest-time specification at finite time is the actual raw Wilson DLR: plaquettes meeting inside variables depend on b only via S_R, because all other action terms cancel. Every mixed time plaquette spans at most two adjacent origin-time sheets; purely spatial plaquettes lie within one. Assign inside-dependent one-sheet and two-sheet factors to nearest-time kernels W_t^b(x_t,x_(t+1)), each finite product of actual Wilson factors with necessary fixed lateral links. For fixed R, every factor can be normalized to [exp(-2 beta),1], so
    k_R <= W_t^b(x,y) <=1,    k_R=exp(-C beta N_R), N_R<=C' (1+R)^3,
with N_R an upper on affected plaquette count per time edge. Constants independent total exterior periods in this nonwrapping case. This raw-block nearest-layer factorization is exact, including actual outgoing temporal variables; no independence of different x coordinates assumed. The only requirement on exterior values is same relevant shell history for comparisons. No beta-uniform pointwise positivity asserted. Source stencil spans a finite time window with fixed padding w0.

For a finite bridge of time sheets conditioned on both raw caps and fixed b on the necessary window, the normalized forward row has form
    p_x(dy)=W_t^b(x,y) v_t(y) dHaar(y)/Z_t(x),
where v_t is actual future message (right cap fixed) independent of old x, nonnegative with positive integral. Normalize v_t dHaar to probability nu_t. W in [k_R,1] implies p_x>=k_R nu_t. The reverse row has same bound with past message and current W orientation. Thus any two bridges sharing right cap and all necessary b in the finite window, but arbitrary different left caps, can be coupled by common minorization with probability of failure by k eligible steps <=(1-k_R)^k. Once full raw x agrees, sample identical future rows; Markov property gives identical source stencil if coupling succeeds before it. This elementary deterministic fixed-width bound is inherited from the positive-row theory, used here even for hybrid boundary caps not sampled from actual law: the estimate is uniform over caps precisely because we accept its exp(-C beta R³) cost. No appeal to annealed bounds for hybrid marginals.

Vary both caps by first varying left at right fixed, then right at left fixed, with reverse bridge. Let time window cover [-T,T] plus true crossing halo/time padding, T>w0. For centered bounded source F (same definition using global c and fixed h,beta), conditional bridge expectation V_T(b_window,cap_-,cap_+) has oscillation over both caps at most
    omega_(R,T)=4||F||_infty (1-k_R)^((T-w0)_+)
      <= C_r |h|² exp[-k_R (T-w0)_+] .                              (3)
The bridge source uses all raw stencil links, hence equal path in that window gives equal value. At fixed b_window choose a reference V_T^0 with any fixed inside cap boundary values (e.g. identity). This is a finite conditional bridge integral, not the unknown all-time outside predictor. DLR and tower give m_R=E_mu[V_T|L_R]; since V_T differs from V_T^0 by at most omega uniformly, and V_T^0 depends only on necessary actual crossing-plaquette shell history restricted to a finite time window plus halo,
    |m_R-V_T^0|<=omega_(R,T)  mu-a.s.
Let S_(R,T) be this finite-time shell sub-sigma-field. S_(R,T) increases to S_R with T, and omega→0 for fixed R,beta. Therefore m_R has an S_R-measurable version. This proves actual lateral all-time likelihood w_R depends only on true immediate crossing history, not far exterior beyond that strip. No assumption of temporal or spatial independence of boundary coordinates. The argument also checks the uniqueness of its finite-source prediction from this local shell specification at each fixed finite width and beta; no uniform continuum rate.

Since S_(R,T) subset L_R, E_mu[F|S_(R,T)]=E_mu[m_R|S_(R,T)], the orthogonal best L2 approximation to m_R in that sigma-field. Using V_T^0 as competitor gives the genuine **finite-history truncation error**
    ||m_R-E_mu[F|S_(R,T)]||² <= omega_(R,T)²
      <= C_r |h|⁴ exp[-2 exp(-C beta N_R)(T-w0)_+].                  (4)
Equivalently the squared predictor on full lateral equals increasing limit of finite-window shell squared predictors, with gap exactly this difference by nested projection orthogonality. For entropy use section 3 bounds to convert (4) divided by c² into an upper on H_R minus finite-window entropy. This is a quantitative fixed-geometry original-time approximation (no simulation or replacement of actual law); for R~physical/a_lat the cost may be prohibitive and cannot justify taking T comparable R. In particular the prior fixed-R **annealed** cap decay cannot simply replace (3): comparing arbitrarily hybrid pairs may lose their actual one-copy marginals. This distinction is essential.

## 3. Actual spatial-radius shell entropy loss

For nested genuine spatial bases C_R subset C_(R') with the same outgoing-link origin convention, R'>R, actual full all-time lateral sigma-fields decrease L_(R') subset L_R. No use of nested shell-strip sigma-fields (they need not be nested). True tower yields
    w_(R')=E_mu[w_R|L_(R')].
This is also the actual marginal likelihood pushforward from old to new physical exterior under the same global local tilt, not a Markov prior created by a generic transfer. Because w_R/w_(R') are bounded in the same [a,b], conditional Taylor cancellation of phi'(w_(R')) times (w_R-w_(R')) yields
    H_R-H_(R') =
        E_mu[phi(w_R)-phi(w_(R'))-phi'(w_(R'))(w_R-w_(R'))].
Then
    **(1/(2b)) E_mu|w_R-w_(R')|² <= H_R-H_(R')
        <= (1/(2a)) E_mu|w_R-w_(R')|².**                           (5)
Source predictor norm difference exactly c² E_mu|w_R-w_(R')|². This entropy loss is the true conditional KL chain:
    H_R-H_(R') = E_{mu^h_{L_(R')}} KL( mu^h(old exterior | new exterior)
                                                ||mu(old exterior | new exterior) ).
Indeed conditional Radon-Nikodym derivative is w_R/w_(R'), and the expected log ratio under mu^h equals H_R-H_(R'). All histories are standard Borel countable products of compact raw link coordinates, regular conditional disintegrations and signed integration apply; locally positive tilt ensures finite log ratio and no singularity. The loss measures information of the removed shell **conditional on the actual remaining outside history**. It is not an unconditional independent shell approximation. Equation (5) also applies to the conditional expectation down from L_R to S_(R,T), giving entropy truncation error <=omega²/(2a c²).

A sufficient quantitative path is therefore actual growing-radius entropy loss at successive radii R_j,
    H_(R_j)-H_(R_(j+1)) >= eta_j H_(R_j),    0<=eta_j<=1 ,
with compatible amplitude and sum eta_j >=q log((1+R_n/L)/(1+R_anchor/L)), q>3. Iterate, H_(R_n)<=H_(R_anchor) exp(-sum eta_j), then (2) gives required source J_lateral profile with constants independent beta,volume except honest physical matching amplitude. Equivalently establish direct marginal KL H_R<=A_L(1+R/L)^-q/(2b c²). Unlike the previous conditional-information gate, this asks only attenuation of the actual canonical local source perturbation, no all-central-state information or exponent slack from log clipping. This is a precise sufficient target, not a proved loss lower. If using localized relative entropy or weighted-vacuum divergence argument, it must supply this loss or direct bound on the actual Wilson marginal; a generic auxiliary gap or assumed physical vacuum energy does not do so. The source contact amplitude is C_r |h|⁴ beta^-4, but matching/extrapolation compatibility from frozen decision remains separate.

## 4. Remaining physical scope

We obtained exact globally bounded local tilt, equivalent lateral-only KL, actual immediate crossing-history reduction (not independent faces) and true spatial-shell entropy production/finite-time approximation. No quantitative lower on successive shell loss proportional to current entropy or direct spatial power >3; long all-time shell correlations remain. Equation (4) may require extreme T at growing R,beta and does not alter that obstruction. Cap term Q in true finite prism remains a separate red component; even perfect lateral attenuation alone is not complete exterior estimate. No arbitrary pointwise source attenuation, fixed-R extrapolation, asserted uniform weak-coupling mixing, conditional law substitution, generic transfer vacuum gap, higher CT, continuum or Yang–Mills mass gap.
