# Exact Wilson Hessian, a microscopic good-region obstruction, and the conditional covariance proof DAG

**Author: Uncle Ted.**

This note extends [the cyclic Wilson-loop test](../ym-wilson-loop-cyclic-gap/README.md). Established mathematical calculations below are finite-cutoff identities/inequalities. The conditional estimates for the exact four-dimensional Wilson family and continuum reconstruction are **not** established. This is an alternate proof route to the matching-scale conductance route of the conditional reference, not a substitute for missing physics. It has not yet been formalized in native Lean.

## 1. Exact small-field Wilson Hessian and scale

On a regular four-dimensional lattice (periodic sides at least 3), let

`S(U)=β_W Σ_p (1−(1/2) Re tr U_p)`

with gauge group SU(2), each unoriented link in at most six plaquettes. Use the Frobenius norm on Lie algebra matrices, the operator norm for link/plaquette distances, and left group variations `U_e(t)=exp(t X_e) U_e` where `X_e^*=-X_e, tr X_e=0`. For each plaquette with oriented factors V₁…V₄, if the e-th link is traversed forward its variation has left generator X_e; if traversed backward the identity

`U_e(t)^{-1}=exp(−t Ad_{U_e^{-1}}X_e) U_e^{-1}`

gives left generator −Ad_{U_e^{-1}}X_e. Move the four exponentials to the common basepoint by conjugating each left generator by its preceding product V₁…V_(i−1). Call the transported generators Y_i. Adjoint action preserves the Frobenius norm. Then exactly

`U_p(t)=exp(tY₁)…exp(tY₄)U_p,`
`U_p''(0)=(Z²+C)U_p,`
`Z=Σ_i Y_i,quad C=Σ_{i<j}[Y_i,Y_j].`

The commutator has trace zero. With ε_p=||U_p−I||op, the facts −Re tr Z²=||Z||F² and ||Z²||_1=||Z||F² give

`−Re tr (Z² U_p) ≥ (1−ε_p)||Z||F².`

By the nuclear/Frobenius product inequality,

`|tr(C (U_p−I))|≤2ε_pΣ_{i<j}||Y_i||F||Y_j||F≤3ε_pΣ_i||Y_i||F².`

Consequently

`S_p''(0)≥β_W/2 [(1−ε_p)||Z||F²−3ε_pΣ_{e∈p}||X_e||F²].`

This is an exact second variation of the Wilson plaquette action along the specified group curves, not a truncated Taylor model.

Suppose there is one chart in which α=max_e||U_e−I||op. Inversion preserves this distance. A product of at most four unitary links differs from identity by at most 4α, using telescoping. For a unitary W,

`||Ad_W X−X||F≤2||W−I||op ||X||F.`

Thus for each coefficient `||Y_i−σ_i X_e||F≤8α||X_e||F`, where σ_i is the orientation sign. Cauchy–Schwarz gives

`||Z−dX(p)||F²≤256α²Σ_{e∈p}||X_e||F².`

Summing with incidence six yields loss at most 1536α²||X||². Using `||x+y||²≥(1/2)||x||²−||y||²`, with ε=max_p ε_p≤1, gives the global estimate

`S''(0)≥β_W/2 [(1−ε)||dX||²/2−1536(1−ε)α²||X||²−18ε||X||²].`

Here d is the **flat** lattice coboundary. Under the two additional conditions that flat divergence d*X=0 and the component fields X have zero mean separately on each disjoint cube of L sites per side, the periodic discrete identity

`||dX||²+||d*X||²=Σ_(x,μ,ν)||X_μ(x+ν)−X_μ(x)||F²`

and the Neumann Laplacian on a product cube imply `||dX||²≥4/L²||X||²`. Indeed the first nonconstant Neumann eigenvalue along a path of L sites is 4 sin²(π/(2L))≥4/L², and the lowest nonzero product-cube eigenvalue is the same. Dropping nonnegative inter-block edges proves the global inequality. For L≥2 choose

`α≤1/(80L),quad ε≤1/(72L²).`

Then 1536α²≤1/(4L²), 18ε≤1/(4L²), and 2(1−ε)/L²≥1/L². Hence

`S''(0)≥β_W/(4L²)||X||².`

Let ℓ=La and use X_e=a δA_e. The right side equals β_W/(4ℓ²) times the lattice physical L² norm a⁴ Σ||δA_e||². With canonical variation X_e=ag δA_phys and β_W=4/g², the same expression equals ℓ⁻² times that physical norm. This is a Euclidean **conditional high-mode stiffness scale** set by block size, not a physical transfer energy gap. It is not valid for arbitrary directions or for an unidentified nonlinear fiber. Gauge-fixed flat divergence and zero block means have not been shown to be the tangent constraints of an actual Wilson block map.

In SU(2) ordinary exponential coordinates x∈R³, r=|x|<π, Haar density contributes negative log Jacobian φ(r)=2 log(r/sin r) up to a constant. One checks φ'(r)=2(1/r−cot r)≥0 from sin r−r cos r≥0, and φ''(r)=2(csc²r−1/r²)≥0. The radial Hessian is nonnegative. This helps one coordinate-volume term only. The above Wilson geodesic Hessian does not automatically equal the Euclidean x-coordinate or constrained-fiber Hessian; acceleration, coarea Jacobian, gauge determinant, nonconvex chart domain and strata are still relevant.

## 2. A rigorous obstruction on the actual microscopic law

The curvature window in §1 is sufficient for small-field convexity but **cannot** be the overwhelmingly probable good set of raw Wilson links along logarithmic asymptotic freedom.

Fix a link e in the actual Wilson law, condition on all other links, and identify SU(2) with unit quaternions q∈S³. Each incident plaquette contributes a real linear functional of q. The six staple vectors have length one; the conditioned density is therefore exp(κ q·v)/Z_κ relative to normalized Haar for some unit v and 0≤κ≤6β_W. This remains true when κ=0, with arbitrary v. For a spherical cap at v of angle r=(1+κ)^−1/2≤1, every exponent there is at least κ cos r≥κ−1/2. Haar cap volume is (2/π)∫₀^r sin²θdθ, which is at least 8r³/(3π³) by sin θ≥2θ/π. Thus

`Z_κ≥e^{κ−1/2}(8/(3π³))(1+κ)^(-3/2)`

and the full one-link conditional density is bounded by `(3π³e^{1/2}/8)(1+6β_W)^{3/2}`, independently of the exterior. A specific incident plaquette event ||U_p−I||op≤ε, 0<ε≤2, restricts U_e to a Haar translate (or inverse) of a cap of angle 2 arcsin(ε/2)≤π ε/2. Its Haar mass is bounded above by (2/(3π))(π ε/2)³=π² ε³/12. Integrate the conditional probability over the exterior to obtain the genuine Wilson bound

`Pr(||U_p−I||op≤ε)≤min(1, π⁵ e^{1/2}(1+6β_W)^{3/2} ε³/32).`

For ε≤1/(72L²), L=ℓ/a→∞, β_W=O(log L), the upper bound tends to zero as O((log L)^{3/2} L^−6). This applies already to one selected plaquette. A good region requiring every raw plaquette to satisfy that curvature threshold therefore has vanishing probability. No gauge choice can evade this gauge-invariant probability bound. It disproves that particular microscopic good-set strategy, not Yang–Mills mass generation and not all possible high-mode bounds.

The natural repair is to control **coarse smoothed backgrounds** at each scale with relative estimates and use exact conditional fluctuation integrations. Reflection-positivity chessboard estimates can help suppress rare coarse events once their reflected-tiling partition ratios are proved. They cannot make the above vanishing-probability raw event typical. [Fröhlich–Israel–Lieb–Simon](https://www.math.caltech.edu/SimonPapers/93.pdf), §§2–4, establish the abstract reflection-positivity/chessboard mechanism; its application requires a reflection-compatible actual law and event definitions plus explicit replicated partition estimates. Their RP assumption alone is not a correlation decay theorem, as their discussion of phase transitions itself illustrates. One must not insert an auxiliary suppression weight that changes the actual law.

## 3. Alternate exact conditional covariance route

Let μ_(a,V) be the full stationary fine Wilson law at fixed finite spatial volume and infinite time, and B its exact stopped block variable at calibrated physical length ℓ. Write ν=B_* μ and let expectations/conditional covariances refer to a genuine measurable disintegration of μ over B. For bounded fundamental Wilson loops F=W_γ(0), G=W_γ(t), with |F|,|G|≤2, the law of total covariance gives exactly

`Cov_μ(F,G)= E_ν Cov_μ(F,G|B)+Cov_ν(E[F|B],E[G|B]).`

For arbitrary loop, cutoff and volume, consider three quantitative hypotheses, with rates common across all; the prefactors can vary with the loop/cutoff/volume:

(A) `E_ν |Cov_μ(F,G|B)|≤C_H e^{-m_H t}` with m_H>0.

(B) `F_B=E[F|B]` has a bounded (|F_r|≤2) approximation supported within physical radius r of the original support in the retained block variables, with `||F_B−F_r||_{L¹(ν)}≤C_F e^{-κr}`; likewise G, κ>0 common. One can choose F_r as the conditional expectation of F given the nearby B variables if this estimate is proved. This L¹ version, rather than uniform-in-B localization, explicitly permits integration of rare-field errors.

(C) The **actual** ν has a coarse physical correlation bound `|Cov_ν(f,g)|≤C_0 |S_f||S_g| ||f||∞||g||∞ exp(−μ_C dist(S_f,S_g))`, μ_C>0, on arbitrary finitely supported bounded f,g (or a suitable norm variation with controlled growth).

Then by bilinearity and |Cov(A,H)|≤4||A||₁ for |H|≤2, (B) bounds the difference between the retained covariance and Cov(F_r,G_r) by 4(C_F+C_G)e^{-κr}. The two r-neighborhoods have physical separation at least t−2r−c_γ. Their support size at fixed ℓ is at most a loop-dependent constant times (1+r/ℓ)^4 on a regular stopped hierarchy. Set r=t/4. The polynomial factor grows at most like (1+t)^8 and may be absorbed into exp(μ_C t/4) with a finite prefactor. Thus (A)–(C) imply a common physical rate

`m_* = min(m_H, κ/4, μ_C/4)>0.`

The constants/rates may be weakened to accommodate finitely many short times. This is an exact conditional deduction about the original fine loop covariance if all three hypotheses hold. It covers winding and omitted sectors through the complete Wilson-loop family, not a coarse compression or fictitious iterated kernel. Proof of the three physical hypotheses remains open. It is a viable alternate decomposition because it pinpoints distinct tasks instead of assuming a full fine-space gap. Strong-coupling techniques would need to be applied to ν, including every non-Wilson effective interaction from exact blocking; the bare strong-coupling theorem does not imply (C) along the continuum trajectory.

Small-field Gaussian locality is not itself circular if it uses a derived conditional stiffness from zero coarse averages at scale ℓ and the covariance is restricted to eliminated fluctuations. It becomes circular if the *unconditioned* fine Gaussian or retained residual is declared massive without proof. [Brydges–Guadagni–Mitter](https://arxiv.org/abs/math-ph/0303013) decompose even the massless lattice Gaussian covariance into finite-range positive pieces. Each piece can be local while their sum yields long-range massless correlation. Locally decaying or finite-range fluctuation covariances do not prove the retained law massive. [Dimock, Multiscale block averaging for QED in d=3](https://arxiv.org/abs/1712.10029) gives relevant technical precedent in different dimension/group, not this Wilson SU(2) bound. Likewise Bałaban's small-field cluster expansion and UV stability do not identify (A)–(C).

## 4. Dependency DAG: smallest useful exact gates

Each node is a statement to check on the **same** calibrated Wilson family. “Derived” means elementary mathematics in this note or cited archived theorem, not a native proof or new physical result. “Open” means required model-specific input.

### Finite-cutoff physical correlation and spectrum

- **W00 ExactWilsonLaw** (definition): normalized Haar product Wilson action on finite rectangular four-dimensional lattices, tuned positive β_W(a), physical spacing a and stationary time limit. Depends on nothing except group/graph definitions. The tuning and control are open for the target family (W02).
- **W01 ExactPhysicalTransfer** (archived finite-volume construction): ordinary transfer on invariant Hilbert space, stationary simple normalized vacuum and physical insertion identity `Cov(W_γ(0),W_γ(na)) = ⟨v_γ,T^n v_γ⟩`. Depends W00, reflection positivity, temporal-gauge integral transfer construction; use Lüscher/Osterwalder–Seiler and verify actual representation/boundary identification. No continuum claim.
- **W02 CalibratedExactBlocking** (open): chosen coherent family of exact gauge-covariant block maps B with stopped physical length ℓ uniformly bounded above/below; all marginal/counterterm/large-field interactions retained, physical time not rescaled arbitrarily, appropriate cutoff sequence/asymptotic scaling. Depends W00 plus conditional reference H.13/S2.22–S2.23. No mass assumed.
- **W03 ActualDisintegration** (abstract standard measure result; actual implementation open): exact probability identity μ=∫ μ_B ν(dB), ν=B_*μ, all strata accounted for; no artificial suppression. Depends W00/W02; regular Borel probability spaces give measurable regular conditionals. Smooth fiber charts may only describe regular regions and must be separately tied to this law.
- **W04 FlatBlockPoincare** (derived): product Neumann formula and flat lattice d,d* identity on divergence-free component-zero-mean variations yield ≥4/L² stiffness. Does not identify actual fiber; depends regular lattice and stated linear constraints only.
- **W05 WilsonHessianPerturbation** (derived): exact oriented plaquette variation in §1 gives local lower bound β_W/(4L²) on those directions under two smallness thresholds α,ε. Depends W04, Lie algebra and incidence. Ordinary Haar log Jacobian favorable, not constrained density.
- **W06 MicroscopicCapObstruction** (derived on W00): exact SU2 conditional cap probability in §2. Prohibits designating the W05 raw thresholds as the typical fine good region along β_W=O(log L). Depends W00, quaternion conditional and Haar caps. Does not prohibit relative or coarse-field bounds.
- **W07 ExactFiberGeometry** (open): on appropriate *coarse background* charts, identify all non-gauge, high-mode tangent directions of B and prove an elliptic coercive form with physical scale ℓ⁻² (or a stronger actual usable mixing estimate). Include nonlinear Hessian, chart transitions, second fundamental form, gauge determinant, Haar/coarea terms, boundary conditions, and flat/holonomy degeneracies. Depends W02–W06, but W05 must be adapted rather than applied to all raw links.
- **W08 ConditionalSmallFieldLocality** (open): obtain physical-distance covariance/localization bounds for eliminated fluctuations from W07 using actual conditional inverses/random-walk or finite-range decomposition, nonlinear remainder control and exact insertion dependence. Avoid assuming the retained Gaussian massive. Depends W03/W07, supported by constructive precedents above.
- **W09 IntegratedLargeFieldLocality** (open): account for *all* exceptional configurations/strata and their contribution to the conditional covariance and insertion localization in W08. Can use marked cluster expansions or reflection-compatible chessboard/contour estimates on actual coarse stopping regions; must prove their parameter-uniform decay and ensure no hidden topology sectors dropped. Depends W03/W06/W08. H.19 alone is insufficient, and W06 bars naive microscopic cutoff. Goal is L¹ integrated bounds (A),(B), not worst-case unjustified omission.
- **W10 ExactRetainedMixing** (open): true marginal ν at physical ℓ satisfies (C), e.g. via a verified weighted Kotecký–Preiss or Dobrushin criterion for its complete effective interactions; no substitution of a strong-coupling bare Wilson action. Depends W02/W03, separate dynamical IR estimate, not assumed from asymptotic freedom or Gaussian high-mode locality.
- **W11 ConditionalCovarianceAssembly** (derived): (A)+(B)+(C) imply exact full fine loop covariance exponent m_* uniformly. Depends W09/W10 via §3. Alternative: direct complete source-marked log-cluster bound of prior note §5, bypassing W07–W10 only if separately proved on full law.
- **W12 CompleteLoopCyclicity** (archived + derived): Lévy theorem, SU2 trace reduction, positive vacuum multiplication; all arbitrary paths including winding needed. Center-sheet parity proves contractible-only family geometrically incomplete. Depends W01 and prior cyclic note.
- **W13 UniformFullPhysicalGap** (derived conditional): W01+W11+W12 via spectral projections (reference S2.24/S2.25). Common rate exact in physical time; prefactors per loop/cutoff/volume allowed. Includes full original gauge-invariant vacuum complement. If W11 only controls retained block observables, W13 fails and H.33/J.33 separate complement/cross proof remains necessary.

### Continuum existence and identification (independent of finite spectral reduction)

- **C00 StationarySpatialLimit** (open): at each selected spacing, existence of infinite spatial limit of actual stationary bounded local correlations, appropriate boundary independence; no automatic implication from finite gap alone. Depends W00–W02 plus constructive estimates.
- **C01 PhysicalResolutionTightness** (open): construct a separating regularized gauge-invariant observable family at fixed positive physical resolution with tight laws and uniform moment bounds (reference S11.8/S11.12). Depends C00/W02, required nontrivial normalizations.
- **C02 LocalCountertermConstruction** (open): renormalized unflowed local curvature/fundamental gauge-observable composites and descendants with operator mixing, short-distance normalization, gauge/Slavnov/Ward identities and stress-energy normalization, coherent under cutoff removal (reference S11.43). Depends W02/C00/C01 plus UV estimates; do not infer local composite limits from one bounded regularized measure.
- **C03 SchwingerDistributionConvergence** (open): limit mixed local n-point functions as tempered distributions, control coincident/contact terms with prescribed extension; uniform growth in order for corrected OS assumptions. Depends C02 and genuine correlation/moment control.
- **C04 EuclideanAxioms** (open): exact reflection positivity passed to the same local evaluations (no smearing through reflection plane), full Euclidean covariance/restored rotations, permutation symmetry, appropriate clustering and B.11/S13.6 regularity. Depends C03 and verified all limits. Nondegenerate local observable norms must survive.
- **C05 NontrivialYangMillsIdentification** (open): nonzero local states, interaction evidence and normalized gauge/curvature and stress-energy identities distinguishing pure Yang–Mills, not an arbitrary Gaussian/trivial generalized theory. Depends C02–C04.
- **C06 OSReconstruction** (archived theorem conditional on C04): corrected Osterwalder–Schrader reconstruction produces cyclic physical Hilbert and a nonnegative self-adjoint time generator, vacuum and locality; C05 is needed for the intended theory. Verify the theorem's tensor/general observable and regularity conditions.
- **C07 VacuumCompatibleEnergyPassing** (derived abstractly; exact physical comparison open): every centered ordered local positive-time vector of C06 has a convergent cutoff realization with actual centered norm and physical-time matrix elements against its own translate. If W13 gives `⟨v_a,T_a^{n_a}v_a⟩≤e^{−m_* a n_a}||v_a||²` and a n_a→t, passing both sides gives the same semigroup form inequality on the limit dense core. Density and spectral projections exclude all energies in (0,m_*) and exclude extra zero modes. This is equivalent in purpose to the reference S2.28/Mosco/vacuum/sector recovery; no missing sector may be silently dropped. Depends W13/C03/C04/C06, exact insertion and time-translation identification, and dense cutoff-to-local recovery. If a different bounded-observable Hilbert is used, an onto vacuum-preserving time-intertwining identification is required.
- **C08 FullClayTarget** (open): C05+C06+C07 establish nontrivial 4D theory and physical mass bound for the chosen group, *if* preceding open gates hold; extension to each compact simple group requires group-appropriate density (spin networks instead of SU2 single-trace reduction) and uniform estimates for that group. No artificial Higgs mass or regulator may remain.

### Practical immediate order

W06 rules out concentrating raw microscopic links into W05's absolute tiny-curvature window. Develop W07–W09 around smooth **block backgrounds** with exact conditional high-mode variables and relative forms, not global smallness of every plaquette. W10 independently targets massive behavior of the genuine retained infrared law; it is not a consequence of W04/W05. W11–W13 then give an actual full-space route without using projected cut conductance if their inputs are proved. C00–C07 must be pursued separately even if W13 succeeds.

The relevant primary literature, proof obligations and unresolved boundaries are detailed in the linked cyclic note. No numerical benchmark or formalization count should be presented as closing these open gates.
