# Yang–Mills mass gap — bottom-up research dependency ledger

Author: Uncle Ted.  
Checkpoint: 2026-12-25 UTC. This is a research plan and exact obligation index, not a proof of the Clay problem. A native Lean certificate is a certificate only of its stated hypotheses and conclusion. Analytic derivations, experimental results, and unproved physical estimates have separate statuses.

## Start from the actual target

For each compact simple gauge group, construct a nontrivial four-dimensional continuum quantum Yang–Mills theory satisfying the required axioms and establish a strictly positive finite physical spectral gap above its vacuum. Reference: [Clay Mathematics Institute](https://www.claymath.org/millennium/yang-mills-the-maths-gap/). The Wilson path used below is conditional on an actual tuned sequence and its exact reconstruction; see [conditional archive §§H–M](https://arxiv.org/html/2612.30552v1#A10).

**Two top gates, both OPEN**:
* G — establish a uniform physical gap for the full, actual cutoff Wilson Hilbert space in the relevant volume/cutoff family, including nontrivial excited states and discarded sectors.
* C — construct and identify the actual interacting continuum theory from that family; prove the vacuum, time and spectral comparisons needed to transfer G. Correlation decay of a reduced observable need not be sufficient; confinement, lattice positivity, numerical experiments, finite cutoff compactness and conditional implications are not G or C individually.

## 1. Set up the exact finite-cutoff objects

| ID | Leaf obligation | Status and dependency |
|---|---|---|
| F01 | Construct lattice graph, site/link orientation, plaquette paths including periodic degeneracies, product Haar reference. | Fixed-cutoff definitions; check exact archive model. |
| F02 | Establish compact Lie group measure, representation, bounded trace and Haar invariance. | Standard results; local trace proof native in WC. |
| F03 | Show Wilson action is measurable, bounded at fixed finite lattice, gauge invariant under endpoints; closed holonomy transforms by conjugation. | Native local results in WC/DE; no uniform global oscillation. |
| F04 | Show Boltzmann density integrable and normalizing constant positive; finite-volume Gibbs/conditional measures. | Local compact normalization native WC; full path law source. |
| F05 | Show actual transfer kernel positive/selfadjoint on gauge-invariant Hilbert space by reflection positivity; identify top vacuum and normalized physical time. | Existing fixed-cutoff constructive theory, exact model identification required. |
| F06 | Show physical ground-state transform has stationary law π and reversible row K; derive Q(dx,dy)=π(dx)K(x,dy), Q symmetric. | Source Doob machinery and native row identities DE. |
| F07 | Identify exact coarse embedding J and P_b=J* T^b J, true physical-time τ=b a_cutoff; do not assume P_{b+c}=P_bP_c. | Existing conditional source; cutoff matching and physical clock must be justified. |
| F08 | Select a true measurable finite partition of actual coarse state space with positive masses; decide rare cells, gauge and winding sectors. | Native abstract maps; **open** uniform physical partition with all relevant modes. |

## 2. Physical route G-A: projected transport plus within-cell transport

Notation: for reversible K, E(f)=½∫(f(x)-f(y))²Q(dx,dy). For a cut A, p=π(A), flow Q(A,Aᶜ). Work at a fixed positive physical matching scale (not one unrescaled elementary update). Every quantitative lower constant must be uniform over the allowed small cutoffs and spatial volumes.

| ID | Leaf obligation | Status |
|---|---|---|
| A01 | Bound single-link action oscillation by 2β times affected-plaquette count. | Native WC; volume-independent at fixed β only. |
| A02 | Prove four-corner mixed-link action variation ≤4β·number of shared plaquettes. | Native WC (12 declarations). |
| A03 | Normalize conditional row and compare densities by exp of the mixed oscillation, accounting for common support. | Native WC; bare β→∞ defeats crude global row sum. |
| A04 | Derive actual blocked log-density interactions and correlated reference contribution; control individual conditional influence c_ij. | **Open.** Distinguish bare law from ground-state/renormalized law. |
| A05 | Prove strict uniform weighted influence contraction or an alternate block coupling (actual matrices, not postulated). | **Open.** Conditional analytic reductions WC/TC. |
| A06 | Prove raw conditional bad-region tail at physical resolution and volume/size normalization, not a microscopic exponentially rare good set. | **Open**; finite bare-loop bounds BL are not full-field bounds. |
| A07 | Prove uniform row-relative ground-state tilt second moment M=E_r Ω²/(E_r Ω)² under true row-normalized reference. | **Open.** Native measure Cauchy–Schwarz comparison RM converts tail to escape if M·tail<1. |
| A08 | Establish actual stationary controlled region C with π(B)≤δ<1/2, B=Cᶜ; actual conditional B→C escape ≥ε>0. | **Open.** DE gives exact row disintegration; global all-good region can shrink with volume. |
| A09 | Establish actual controlled-region crossing Q(S,C\S)≥h min(πS,π(C\S)) for all controlled cuts. | **Open.** Weighted block-coupling route is sufficient if A04–A05 verified. |
| A10 | Combine A08/A09 into uniform projected conductance via true edge masses and cap. | Native MC, 20 declarations, million exact scalar checks: α=h(1−2δ), c≥min(ε,αε/(1+ε−α)) when α≤1. Not proof of A08/A09. |
| A11 | Define reflected restriction K_i(x,dy)=1_cell(y)K(x,dy)+exit(x)δ_x(dy); probability, reversible stationary conditional π_i. | Row probability and holding-energy identities native; stationary restriction domain check required. |
| A12 | Establish actual reflected-cell spectral inequality E_i(f)≥λr Var_{π_i}f uniformly for every required cell, including rare cells. | **Open.** Finite native mediator overlap comparison TC yields λr≥α0 r0/4 if actual common row overlap α0 and reference gap r0 hold. Whole-volume Doeblin may fail even on gapped product dynamics. |
| A13 | Establish exact L² conditional means, total variance W+B, off-diagonal form split and correct normalization. | Source variance machinery and native measured rectangle comparison; real closed-form/domain identification must be verified. |
| A14 | Prove E_coarse≤3 E_cross+3γW from actual reversible edge measure, γ≤1 the maximal cell exit. | Native finite and general-measure bridges; no artificial bridge margin needed in this exact restriction setting. |
| A15 | Apply projected Cheeger λc≥c²/2 with correct reversible kernel and normalization; combine E_i + projection via G=min(λc/3, λrλc/(3γ+λc)). | Finite native decomposition; measure-domain extension dependent on A13. **Cannot infer actual λc or λr.** |
| A16 | Transfer projected/coarse result to full physical field: true complement energy, cross bounds, eliminated-sector coercivity and exact J^*T^bJ clock/normalization at all scales. | **Open** J.33/J.35/H.33/H.39; reduced gap is insufficient. |
| A17 | Obtain common positive physical full-field rate m, uniform cutoff and volume; show relevant vacuum subspace and spectrum. | **Open**, follows only after A04–A16 as applicable. |

## 3. Alternate physical route G-B: dense gauge-invariant correlations

| ID | Leaf obligation | Status |
|---|---|---|
| B01 | Establish finite graph gauge-invariant Wilson/spin-network algebra is dense in the correct quotient Hilbert space; include noncontractible and center-charged winding sectors. | Source theorem and analytic SU2 trace-product specialization CL; do not restrict to a finite elementary-loop list. |
| B02 | Establish common physical-time exponential covariance rate on this dense span, with observable-dependent finite prefactors; prove all times sufficiently large, not one-time amplitude. | **Open**; native nonnegative spectral-weight rate lemmas WC. |
| B03 | Construct normalized marked two-source log-cluster expansion of actual full law, with connected histories meeting both insertions, uniform summable coefficients, contact and boundary control. | **Open**; H.19 activity summability alone does not imply mixed-source connected bounds. |
| B04 | Prove actual coarse-law mixing and conditional covariance of eliminated fine modes. | **Open**; exact total covariance identity HC separates these. |
| B05 | Show localized conditional observable approximation with exponential spatial error at fixed physical radius, including large-field integrated control. | **Open**; cannot assume unconditioned massive covariance. |
| B06 | Show exact gauge-fixed high-mode tangent constraint, block zero-mean conditional Gaussian stiffness, nonlinear Hessian/Jacobian corrections, uniform probability and global form/rare-event treatment. | Analytic local HC Hessian and microscopic cap obstruction; exact conditional fiber estimates **open**. |
| B07 | Derive common covariance exponent by combining B03 or B04–B06 with actual retained mixing; preserve winding/coincidence/normalization conditions. | **Open.** |
| B08 | Use nonnegative spectral measures, dense vectors, physical time and common m: if ⟨v,T^{2n}v⟩≤C_v exp(−2ma n) eventually, spectral projections above exp(−ma) annihilate dense vectors; get full gap. | Conditional analytic spectral proof CL and native scalar/finite spectral forms WC. B02/B07 are not yet proved. |

A separate finite product countermodel shows single-link influence or fixed local marginals need not control global parity, and a small all-time covariance amplitude alone permits arbitrarily slow positive modes. These are tests against proposed bridges, not counterexamples to Yang–Mills.

## 4. Continuum construction C, independent of the spectral search

Do not collapse fixed-cutoff compactness into continuum existence. The full **52-gate** acceptance map is CT. Critical joins:
* C01: actual tuned Wilson sequence (coupling/running, units, volume), common physical scale and operator normalization, no arbitrary cutoff path.
* C02: gauge-invariant Euclidean local composite operator renormalization, separate coincident-point contact distributions, consistency with all test-function insertions, regulator removal.
* C03: compactness/tightness of actual positive-resolution fields and uniform moments, then separate convergence and compatible full Schwartz extension for unflowed local Schwinger functions.
* C04: prove continuum Euclidean covariance, symmetry, reflection positivity with correct domain/contact extension, OS growth/regularity, clustering; inherit positivity only through verified convergent tests.
* C05: gauge identities, local observable algebra, renormalized short-distance/asymptotic-free behavior, required stress tensor/OPE and nontrivial interacting local witness, not merely a trivial vacuum.
* C06: reconstruct OS physical Hilbert space, vacuum, nonnegative selfadjoint generator, time translations and cyclic dense local test cores; show full physical-time matrix-element convergence and correct vacuum projections.
* C07: identify actual same cutoff and same continuum test-core limits, positive Gram convergence, common m from G, form recovery/generalized Mosco or true time-semigroup intertwining with onto vacuum-compatible unitary. No arbitrary equal-time embedding or omitted-sector shortcut.
* C08: transfer positive finite physical spectral lower edge above vacuum, prove nonzero excited vector, all required axioms and nontriviality. Every physical and continuum premise must be proved, not axiomatized away.

## 5. Detailed leaf maps and independently saved evidence

- MC [Mixed-cut conductance](../mixed-cuts): 20 native Lean declarations and reproducible 1,000,000 exact arithmetic checks.
- WC [Wilson coupling, local density and spectral templates](../wilson-coupling): 12 native local declarations, six native spectral templates; separate analytic conditional coupling and curriculum.
- DE [Actual Doob escape identities](../doob-escape): 15 native declarations.
- RM [Row-relative moment and lesson map](../row-moment-lessons): three native tilt comparison declarations; exact missing ground-state moment.
- TC [Transfer comparison](../../../ym-j18-transfer-comparison): four native mediator/r=2 comparison declarations plus added finite partition and functional-inequality work.
- BL [Straight thin Wilson path](../../../ym-j18-straight-path-minorization/atomic-lemma-map.md): **27 analytic atomic leaves** and six physical extension gates; cutoff-uniform fixed finite separated bare-loop cut under explicit hypotheses. Not renormalized full field or native certificate.
- CL [Cyclic loop spectral route](../../../ym-wilson-loop-cyclic-gap): common decay/density, mixed-source criterion, winding obstruction.
- HC [Conditional high-mode route](../../../ym-conditional-high-mode-gap): **14 + 9 named gates**, local Hessian and obstruction, no assumed continuum mass.
- CT [Continuum atomic acceptance map](../../../ym-continuum-atomic-map): **52 precise acceptance gates**, dependencies, sources, inherited/conditional/open status.
- [Million variation training](../million-structural-cuts-v1): 1,000,000 distinct indexed records, 18 structural families, 54/54 sampled native proof checks, 977 actual pooled training updates, eight shards. Fresh held-out 36/36 vs 12/36 before; exact source six 0→1→3 passes (not full gap).
- Focused 390-example rewrite/witness pilot latest 4/6 original source questions, 26/26 fresh; remaining two routing errors. Existing first-million checkpoint preserved unmodified. Owner requests two new independent one-million-question forks of that checkpoint, disjoint records, actual concurrent execution, then note pooling and unchanged exams. No result claimed until complete.

## Operating rule for atomic training

Create only exercises with explicit theorem schema or statement, valid witness/inputs and a real checker. Variations must test different proof structures, not only change a number that the model ignores. Freeze exact holdouts, count actual checked schemas, separately count indexed cases and actual training updates, preserve failures and training data provenance. A million notes are not a million unique physical lemmas or independent language models. The full gap is only achieved when every required physical and continuum gate is established for the specified theory. Do not promote any unverified assumption to a theorem.


## 6. Latest bottleneck-loop evidence (05:02 UTC)

The original three physical reflected-cell gates are now mapped to **30 explicit atoms**, ten each; see [W1](../../../ym-j18-reflected-cell-stay/W1-ten-atoms.md), [W2](../../../ym-j18-transfer-comparison/W2-TEN-ATOM-CURRICULUM.md), [W3](../w3-soft-modes). The owner explicitly prioritizes actually attacking the bottleneck rather than lesson-count optimization. Latest research narrows the common red target to **spatially summable conditional covariance/influence of the true blocked Wilson law**, compatible with the same physical cells and hidden-mode complement.

- [Reflected restriction](../reflected-restriction) — six native declarations, actual conditional stationarity/reversibility. [Measured bridge](../measured-bridge) — twelve native declarations, exact actual measure-level cross-energy bridge. [Sequential projection](../sequential-projection) — eleven native declarations, conditional all-prefix minorization/tail-budget argument and fixed local-bin reflected cut bound. None proves the needed physical uniform inputs.
- [Actual survival, rare-cell obstruction and exceptional-region bypass](../../../ym-j18-reflected-cell-stay) — fixed appropriate raw-loop anchor bins have uniform full-cell stay and projected control under stated assumptions. Reflected positive kernel cannot have a uniform gap on shrinking-survival cells; selected raw-defect good/bad split has genuine escape and bypasses rare-cell internal gap. The full good-region conditional variance still needs proof. J.33 actual hidden complement and physical-clock cross defect remain separate.
- [Transfer comparison and conditional channel](../../../ym-j18-transfer-comparison) — exact finite/continuous conditional reductions, row-tilt counterexamples, event-specific averaged CS/KL/affinity, stationary SU(2) one-step unnormalized transfer defect estimate `E A ≤ 26 n/β` under homogeneous finite geometry (analytic proof, no all-row estimate). Conditional Fisher path estimate and exact local staple conditional law reduce uniform local repair to true posterior relative staple alignment. See especially W2-STATIONARY-ACTION-BOUND.md, W2-ACTUAL-STAPLE-FISHER.md, W2-CONDITIONAL-TAIL-AND-PATH.md and REFLECTED-CELL-BLOCK-CHANNEL.md.
- [Exact thin-path local coercivity](../../../ym-thin-path-exact-local-coercivity) — actual raw Wilson coarse-link conditional log oscillation ≤ 3π²β/L, bounded-block reference Haar Poincaré and volume-free averaged transported-score/Fisher form. Exact thin-path tangent has hidden soft modes, so naive flat high-mode stiffness is false. Thick block derivative criterion is a conditional alternative, not a proof for the archive.
- [W3 soft modes](../w3-soft-modes) — ten native conditional declarations; Gaussian checkerboard counterexample and collective spectral augmentation in a quadratic sector, smooth gauge scalar differential vanishes at flat connections, exact joint orbit-valued augmentation in local log charts. Near-Haar mixture counterexample satisfies exterior-conditioned averaged Fisher and local reference Poincaré, but uniform two-macroblock variance factorization fails. Thus the missing spatial conditional covariance norm cannot be replaced by individual near-Haar control.
- [Concurrent million forks](../dual-million-forks-v1) — two separate actual one-million processes followed by pooled training, exact source 5/6. Third branch and three-way pool: 90/92 genuinely fresh parameterized tasks; 5/6 source. [Within-cell 30-atom run](../within-cell-30-atoms-v1) — 30×100,000 = exactly three million new indexed records, three real processes, all 60 representative native proofs, 1,467 pooled updates; new fresh 60/60 but old material 82/92 versus prior 90/92. Preserve both checkpoints. Total seven million major-run indexed records; not seven million individual native proofs.
- Latest bounded router (no retraining): fresh 75/76, novel structure 8/8; original six conditional source questions 6/6 when permitting up to two fixed ranked candidates (first-choice 5/6). Native standard axioms only. This evaluates conditional formal proof selection; does not prove physical Wilson premises.

Next priority: identify a compatible actual good-region/coarse representation in which (i) survival/exceptional return, (ii) the physical conditional endpoint channel, and (iii) spatially uniform variance factorization hold simultaneously; prove spatial mixed-source localization on the true law. Preserve proof dependencies and reject counterexample-invalid routes. Continue bounded independent research passes, not endless repetitions of synthetic drills.


## 7. Teacher-selected problem loop — latest checked checkpoint (06:15 UTC)

The owner directed that JEPA should pick the next **problem**, not prescribe a proof technique; workers independently choose their methods, and Dot narrates/audits only. Do not create a separate GitHub repository or merge one final Lean file until the owner asks at the end.

### Reproducibility and actual machine scope
- [Forward/backward interface and 1,000 native lessons](../forward-backward-interface-v1): ten families, 1,000/1,000 native lessons, fresh 0/30→30/30; original six conditional goals preserved. Conditional source-only score covariance K, Wilson twist Hessian R≤24β/L, unit SU(2) Ricci2 imply spatial PI and raw retained contraction r²≤K/(2−R) if R+K<2. Backward resolvent form Q_obs(g)≤θ||L_Bg||² suffices for r²≤θ/(1+θ). Actual K/form and hidden physical reconstruction remain unproved.
- [Twenty-packet million training and selector trace](../../../neo-wilson-backward-20-million-v1): eight million cumulative indexed records (not eight million independent proofs/agents). Latest extra 20×50,000 with 40/40 native representative checks, 489 updates, new 60/60 parameter holdout, independent 29/40 structural holdout. Earlier exact six, meeting 30 and within-cell 60 preserved. Immutable original teacher had only 262 stored scalars and basic Nat/Int/Bool actions. A separate proof-action selector ranked templates and dispatched 60/60 accepted Lean proofs; physical registry-constrained actions led to independently invented worker arguments, not model-authored proofs.
- [Actual teacher-native acceptance pilot](../teacher-native-acceptance-pilot-v1): experimental 1,242-scalar learned acceptance predictor, 144 native declarations, 160 measured real learner transitions. On held-out episodes from same six calibration structures Brier .05762 vs no-change .125, action mean .06803, ridge .07783. Eight chosen lesson actions improved acceptance six times and unchanged twice. Not production promoted, no unrestricted autonomy. Earlier confidence-only teacher and residual correction lost to ridge; preserved evidence.
- [Teacher next-problem routing v1](../teacher-next-problem-routing-v1), [independent exact audit](../teacher-next-problem-independent-audit-v1), [v2](../teacher-next-problem-routing-v2), [v3](../teacher-next-problem-routing-v3), [v4](../teacher-next-problem-routing-v4), [v5](../teacher-next-problem-routing-v5). After actual teacher-selected curriculum practice, native calibration improved 1/6→2/6; physical selection initially abstained, owner later explicitly chose next PROBLEM instead. Actual fixed 1,242-scalar predictor, measured state and preregistered human-readable compatibility registry rank FORCE .281174492 > MARKED .191799496 > THICK .094384095 > CENTER .036901264. Scores remained exactly unchanged on successive runs because no new measured native learner state exists. Thus repeated problem refinement is driven by independently checked worker results and updated frozen problem statements, not new learning or probability of solving physics. Model chooses among registered problems, not independently creates all problem statements. Independent worker decides proof technique; no hand-picked tactic override.

### Actual worker-derived mathematical progress from model-selected assignments (all scoped)
- [Cardinality-free thick recovery](../../../ym-j18-transfer-comparison/R-THICK-CARDINALITY-FREE-RECOVERY.md), [independent check](../../../ym-j18-transfer-comparison/R-THICK-INDEPENDENT-CHECK.md), [soft interpolation](../../../ym-j18-transfer-comparison/R-THICK-RECOVERY-D1-SOFT-INTERPOLATION.md): uniform low-energy recovery error O(√a) via finite gauge-invariant temporal-staple labels; even all continuous time-zero variables may be replaced, but extensive information and global frame remain; soft resolution improves 1/(βN)→1/(β√N). Not sparse physical observation or decay. Symmetry-fixed sparse labels miss reflection-odd sectors.
- [Actual conditional temporal decay](../w3-soft-modes/R-MARKED-TRANSPORT-D1-TEMPORAL-CHAINS.md): selected independent Wilson link trajectories conditioned on true exterior, conditional one-step TV≤tanhβ; physical rate ≥2e^−2β/a, positive under explicit logarithmic coupling condition. Independently checked including finite periodic seam and boundary treatment. Actual exterior covariance after averaging remains open.
- [Low-state winding law](../w3-soft-modes/R-HIDDEN-CENTER-D2-LOW-WINDING-LAW.md): uniform low-state trace-law TV→Haar for fixed physical winding circumference and explicit logarithmic scaling. Positive complete charged-frame visibility via winding multipliers, raw winding-only projection vanishes; not finite sparse frame or common temporal decay. Independent check [here](../teacher-next-problem-independent-audit-v1).
- [Two-worker FORCE audit](../../../ym-j18-transfer-comparison/TEACHER-FORCE-TWO-WORKER-INDEPENDENT-AUDIT.md): actual conditional interior path force variance satisfies o(L/β²) scaling; gauge-cycle worker identifies exterior covariance and countermodel. Both analytic results checked; no full AT.
- [Exterior successor combined audit](../../../ym-j18-transfer-comparison/AUDIT-TEACHER-EXTERIOR-FORCE-SUCCESSORS.md): actual derivative estimates control high exterior auxiliary diffusion modes; only extremely-low overlap remains.
- [Four low-exterior results audit](../../../ym-j18-transfer-comparison/AUDIT-TEACHER-FOUR-LOW-EXTERIOR-RESULTS.md): pin-averaged fixed-direction control, tube-centered low projection removed, actual gauge-orientation contribution controlled; separate smooth structural latent counterexample rules out deriving global control from local gradients. Generic fixed pins and arbitrary adaptive directions not proved.
- [Cycle-mean four-worker audit](../../../ym-j18-transfer-comparison/AUDIT-TEACHER-FOUR-CYCLE-MEAN-RESULTS.md): exact central-flat vanishing, sparse-defect and product-distance estimates, proof such pin families can be very rare in actual raw coarse law, and orientation-only connected polymer expansion with tube-network conditional variance bound. All independently accepted in exact scopes. Remaining outside-network conditional mean covariance against gauge-averaged low test is red; orientation-only KP is not a proof of physical Wilson exterior clustering. All these are analytic unless linked native audit explicitly says otherwise.

Current **actual machine-selected next physical problem** (v5): “Uniform smallness of this collective conditional mean covariance is not proved: the physical exterior may correlate far disjoint networks.” Fixed arbitrary pins, cutoff/volume, true retained law; prove actual M_X pairing against low gauge-averaged ψ or rigorous obstruction. Four independently executing worker copies, no prescribed methods. Reviews and teacher decision logs must retain exact scope. No automatic production promotion, no paid compute, and the Clay Yang–Mills problem is not proved.
