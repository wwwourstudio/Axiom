# JEPA v53 — normalized transverse space-time taper on the actual signed current collar

Author: Uncle Ted.

Exact [machine-selected v53 2c3c6e6a](https://github.com/wwwourstudio/Axiom/commit/2c3c6e6aae0bf0cb764cfec3b68c9fe6afa6a337). All independent workers converged on the same genuine skew mismatch × actual varied-face chord mechanism (e.g. [c92217a1](https://github.com/wwwourstudio/Axiom/commit/c92217a1989ec79961cb8d62f98c49155d91e787), [5a7f3b2f](https://github.com/wwwourstudio/Axiom/commit/5a7f3b2fdf5ccbb2b079a23968f64421a7d03fdf), [9292a362](https://github.com/wwwourstudio/Axiom/commit/9292a3629973191533c07a9c53810dee82ab07a0)); count it once. Distinct refinement here is an exact **normalized product taper covering both spatial transverse and original-time side faces** of a genuine finite collar patch, with no factor from transverse spatial width in the curvature error and explicit weight-difference/time-width tradeoff. No assumed coherent lower or physical rate.

## 1. Actual extra-separated geometry and frames

Use original stationary unpinned Wilson SU(2) μ, β≥2, actual even dyadic finite spatial periods≥4, original Euclidean-time limit. As earlier actual centered canonical F_i, nested separated exteriors B⊂B_old, f=P_Bold F_i, g=P_B f, J=||g||², D=E V with V=Var(f|B). Genuine nonsaturating flat outgoing-origin face normal direction 1, parallel tangent link direction 2, away from corners. Use a rectangular finite patch of parallel links e_(l,z,τ), l=0,...,m+1 normal inward, z=0,...,w−1 along spatial tangent 3, τ=0,...,s−1 along consecutive original Euclidean times (some actual starting time). w,s≥3, m≥1. Every layer-0 link is immediate exterior in B; the selected hidden varied links are layers 1,...,m. Terminal e_(m+1,z,τ) exists in genuine interior. Require actual nonwrapping spatial geometry and extra separation so old f support is disjoint **every** varied link and every layer-0 e (time index does not shrink old-shell support, because separation is spatial at all original times). No claim arbitrary larger patch has this. Normal, transverse3 and time4 connector links are not varied direction-2 links. Layer-0 connectors are exterior B. Time patch is just a finite deterministic test of original-time currents; B, f, g and source covariances still retain **all original times**, no temporal cap or history truncation.

For neighbors v,w of parallel direction-2 links, write actual normalized plaquette trace as τ_p=q_v·O_vw q_w, O_vw=L_u R_(v_connector^-1) with actual oriented start/end connector products (choose consistent positive orientations of parallel links). Left imaginary generator L_A transports by O_vw^-1 L_A O_vw=L_(u^-1 A u). Right factor commutes. Fix three orthonormal unit imaginary generators at layer0,z0,τ0. At layer 0 connect to (z,τ) by moving first along spatial z at time τ=0, then along actual time direction to τ. Then transport down the normal column to layer l. These actual left skew matrices A_(l,z,τ,a) are fixed when **any** varied parallel raw link changes (only other-direction connectors), and three A_a q form orthonormal tangent bases. Outer frames are B-measurable. They are not a globally covariantly constant frame; the choice makes normal transport exact and allows quantitative mismatch on the other two directions.

Let D_(v,a) q_v=A_(v,a)q_v. True B-conditional vector current j_(v,p)(B)=E[(f−g) D_(v,·)τ_p|B], components in the common transported generator labels. At every varied hidden link f,g fixed in its full conditional complement, so true DLR Haar/Killing IBP gives Σ_(p∋v) j_(v,p)=0. This is earlier audited [v52 exact collar identity](https://github.com/wwwourstudio/Axiom/commit/5540bf962091bbf5b25257fe7cabb2520fcce941), shared. At exterior layer0 link actual gradient vector G_(z,τ)=∇_(e0)g dotted with the three actual transported tangents, equals β j_(e0,p1) because all five exterior face score terms cancel in the posterior. For normal shared faces paired generators match pointwise and cancel as in v52.

## 2. Shared approximate cancellation, now both transverse directions

For interior shared side face between adjacent hidden parallel links v,w, define coupled raw three-vector δ_(v,w)=D_v τ_p+D_w τ_p. Its a component equals q_v·M_a O_vw q_w, M_a=O_vw A_(w,a)O_vw^-1−A_(v,a); M_a skew. Hence q_v·M_a q_v=0 and

    |δ_(v,w)| ≤ C max_a||M_a||_op √d_p,

where d_p=1−q_v·O_vw q_w is the actual shared varied plaquette defect. This second thermal chord is essential, the same mechanism independently found by siblings, once only.

The true source-end connector transport mismatch compares the two root-to-site paths, with the extra shared connector inserted. Start-end connector left transport products give same conjugation if their source-end path holonomy closes to identity. More generally for actual unit loop U, ||U X U^-1−X||≤2||U−1|| for unit imaginary X. A width-one connector rectangle decomposes exactly into a word product of its elementary plaquettes conjugated by actual connecting paths; ||U−1||≤Σ √(2 d_h) by quaternion product isometry and triangle. Any repeated faces counted with their actual multiplicity, no independent loop approximation.

For a time neighbor (l,z,τ)→(l,z,τ+1), outer paths agree up to final time connector, and the comparison loop is one normal–time rectangle of depth l. For a spatial z neighbor (l,z,τ)→(l,z+1,τ), first move the shared spatial connector back to the exterior via its width-one normal–spatial rectangle depth l; the remaining discrepancy between z-first/time-second exterior paths is one width-one spatial–time rectangle of height τ. Equivalently replace paths across these elementary faces in sequence; sizes l and τ suffice. All connector faces use directions 1,3,4, not a varied tangent-2 link. No wrapping in the actual selected geometry, and positive orientation allows left/right factors; source-end loop comparison works independently of any target-end path curvature. Define n=l for time neighbor, n=l+τ for spatial z neighbor. With h_j the actual connector plaquettes of that comparison,

    **|δ_(v,w)| ≤ C √d_p Σ_(j=1..n) √d_(h_j).**            (1)

This is the genuine holonomy mismatch product bound, not a common-axis assumption; v52 noncommuting pointwise matching obstruction remains valid. For n=0 the relevant pair matches exactly.

Let T_p=β d_p and \bar T_h=n^-1Σ_jβd_(h_j) for n≥1. Then δ²≤C n² β^-2 T_p \bar T_h. In actual μ stationary individual defect exponential moments, Jensen over true finite connector faces gives uniform exponential moment of \bar T_h even if faces repeat, and Hölder with smaller a for T_p+\bar T_h. No conditional pinned bound. Actual source envelope ||V||_p≤C_r p⁴ A_h, A_h=h⁴β^-4, D=EV gives E[V(T_p+\bar T_h)^2]≤C_r D ℓ² with ℓ=1+log_+(A_h/D), by reviewed source-weighted tail proof (h=0 or D=0 trivial). Thus conditional CS retaining the actual f−g residual gives

    **|| √β E[(f−g)δ_(v,w)|B] ||₂
         ≤ C_r n / √β √D ℓ.**                            (2)

For a single unpaired genuine face, orthonormal tangent torque squared ≤2d_p similarly gives

    **||√β j_(v,p)||₂ ≤ C_r √(Dℓ).**                      (3)

These are true curvature product costs and ordinary difference costs, not a claimed lower or cancellation of expectation yet.

## 3. Exact normalized weighted conservation

Choose deterministic nonnegative transverse tapers a_z,b_τ with Σ_z a_z=Σ_τ b_τ=1, endpoints a_0=a_(w−1)=b_0=b_(s−1)=0. Define c_(z,τ)=a_z b_τ, constant down each hidden normal column, and actual coherent boundary vector \mathcal G=Σ_(z,τ)c_(z,τ) G_(z,τ). This is **not** the sum of individual gradient squares; coherence in a B-measurable common generator frame is unproved and can cancel. Define \mathcal N_m=Σ_(z,τ)c_(z,τ) j_(e_(m,z,τ), p_(m+1,z,τ)) actual terminal inward normal source current before multiplying β.

Multiply each actual hidden-link conservation by its constant c, sum over finite varied patch. Internal normal faces cancel exactly, same column weight. At outer layer shared derivative equals minus the exterior gradient/β by transported skew. Inner terminal normal faces remain \mathcal N_m. All unpaired spatial/time side boundary facets have zero coefficient because endpoints of **both** tapers vanish (they are included in the sum with that coefficient, not dropped by a time approximation). An interior spatial z face oriented v=(l,z,τ), w=(l,z+1,τ) contributes exactly

    c_v j_(v,p)+c_w j_(w,p)
       = (c_v−c_w) j_(v,p) + c_w E[(f−g)δ_(v,w)|B],

and the identical algebra with time neighbors. Thus define \mathcal R_diff as sum of actual (c_v−c_w) j_v over all interior transverse faces, \mathcal R_curv as sum of actual c_w E[(f−g)δ|B]; exact signed identity

    **\mathcal G/√β
       = √β \mathcal N_m + √β \mathcal R_diff + √β \mathcal R_curv.**   (4)

No termwise sign assumption; actual signed vectors coherent in generator labels. Deterministic weights preserve hidden integration by parts; B-measurable randomly optimized weights would need additional cost control and are not asserted here.

Write TV(a)=Σ_(z=0..w−2)|a_(z+1)−a_z|, likewise TV(b). By product normalization, in each hidden layer absolute coefficient differences sum exactly TV(a) for z faces and TV(b) for time faces. From (3),

    **||√β \mathcal R_diff||₂
       ≤ C_r m [TV(a)+TV(b)] √(Dℓ).**                      (5)

For spatial z faces in layer l, Σ_(z,τ) a_(z+1)b_τ (l+τ)≤l+\bar τ_b with \bar τ_b=Στ b_τ. For time faces Σ_(z,τ) a_z b_(τ+1) l≤l. By (2), triangle over true coefficients gives

    **||√β \mathcal R_curv||₂
       ≤ C_r [m(m+1)+m \bar τ_b]/√β · √D ℓ.**             (6)

The normalized weight sum removes dependence on w from this curvature error; it does not bound |\mathcal G| relative any individual gradient. It matters that the root-to-outer path goes z-first then time; reversing that order produces the analogous spatial-width cost instead. Choose according to actual available patch. Unlike fixing only one original time, (4) genuinely handles both remaining temporal side faces with finite taper, not Markov truncation.

For interior-flat tapers a_z=1/(w−2) for 1≤z≤w−2, endpoints zero, and similarly b, TV(a)=2/(w−2), TV(b)=2/(s−2), \bar τ_b≤s−1. Combining,

    ||\mathcal G/√β−√β \mathcal N_m||₂
       ≤ C_r m [1/(w−2)+1/(s−2)]√(Dℓ)
         + C_r [m(m+1)+m(s−1)]/√β · √D ℓ.               (7)

The time taper tradeoff in normalized gradient units is of order m√(Dℓ) [1/s+s√ℓ/√β]. At ℓ≪β an allowed s around (β/ℓ)^(1/4) balances these two pieces (integer ≥3; this is just minimizing the displayed bound), while the normal-depth mismatch remains order m²/√β√Dℓ. No assertion physical m or actual ℓ permit a small error, nor that increasing w does not shrink the coherent averaged signal. This is a conditional, explicit finite actual space-time test, not an alltime mean-field or generic geometric small-angle assumption.

## 4. Source-relative scope

If an independently demonstrated actual coherent boundary lower ||\mathcal G/√β||₂≥c√J and the RHS of (7) is ≤c√J/2, then the true weighted terminal signed normal current satisfies ||√β\mathcal N_m||₂≥c√J/2. Conversely an actual terminal lower with paid residual gives a coherent boundary lower, but converting to enough particular link gradients or aggregate raw I/J requires actual selection/coverage; normalized taper can hide a localized signal. (4)-(7) do not establish either source lower. In physical scaling m may be much larger than the useful perturbative collar, and the actual source-weighted log can grow arbitrarily if D/A_h is tiny. No presumed J floor. The mechanism and one-strip curvature bounds shared with siblings count once; only the normalized all-side taper tradeoff extends them. No serial contraction, repeated scalar recurrence, cap/entropy countermodel, Haar inverse, restricted-law claim or physical q>3/cap/continuum result. No native training/full Lean merge. Independent review requested.
