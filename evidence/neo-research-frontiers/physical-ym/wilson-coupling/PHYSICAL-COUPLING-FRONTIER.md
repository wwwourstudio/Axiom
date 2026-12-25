# Actual Wilson physical conductance frontier — two-branch audit

Author: Uncle Ted.

## Scope and verified local mathematical result

The actual conditional preprint is Shabir–Gunara–Faizal,
https://arxiv.org/html/2612.30552v1 (J.18, J.33, H.13, H.19, I.26).
The existing Axiom frontier is a statement, not a claimed proof.
Native Lean 4.37.0-rc2 against the loaded archive's actual PlaquetteAction
and UnitaryCharacter compiled eight new linked declarations in
NeoWilsonLocalOscillationCompact.lean. For a compact link group with a
continuous finite-dimensional unitary representation, positive representation
rank, probability Haar reference (indeed arbitrary reference probability),
and nonnegative Wilson coupling, changing one link changes only paths that
contain that link. If D(e) is the set of those plaquettes, the action change
in absolute value is at most 2β|D(e)|. Its normalized one-link Gibbs
conditional density is bounded below by exp(-2β|D(e)|) relative to reference
measure. The proof establishes integrability and positive normalizer by
compactness and continuity, not an assumed gap. This is the bare local
Wilson Gibbs law, not the actual vacuum-weighted physical transfer.

The complete external archive also contains finite Wilson transfer bounds
(TreeRows.lean), local Gibbs/DLR calculations (FreeWilsonDLR.lean),
one-link temporal-score control (OneLinkRow.lean), physical row domination
(RowDomination.lean), localized move energy (OneLinkRows.lean), and
uniform-row criteria (AllVolumeRows.lean). The local result is therefore
new to the Axiom chain, not a claim of priority over the whole literature.

## Branch A: missing weighted conditional influence estimate

Fix exact calibrated matching-scale Wilson family. Work on a finite raw
field product on a finite Euclidean cylinder/torus with finite set of links
or gauge-equivariant blocks. Use the **actual** stationary state and exact
blocked action. The true physical two-time law, including infinite time
limit when required, must be identified with the actual conditional
Y|X = P_b = J1* T^b J1; no auxiliary Gibbs simulation substitutes for it.

For each coordinate i and different-coordinate boundary j, define C_ij
as the supremum of the total-variation distance between the two normalized
conditional laws of site i when only site j in its exterior changes.
Suppose C_ii=0 and the actual family satisfies a strictly uniform weighted
column norm
  q_alpha = sup_j sum_i exp(alpha d_time(i,j)) C_ij < 1
for some alpha>0, with time distance satisfying the triangle inequality.
The same bound must hold on conditional restrictions, including the complete
large-field sector, and across volumes/cutoffs at the matching scale.

An independently testable sufficient condition for C_ij:
if the actual law has a log-interaction sum Phi_A relative to a product
reference, changing j changes the i-conditional log weight by at most
2 sum_{A contains i,j} ||Phi_A||∞. Its normalized likelihood ratio is bounded
below by exp(-4 sum ||Phi_A||∞), yielding
 C_ij <= 1-exp(-4 sum_{A contains i,j} ||Phi_A||∞)
        <= 4 sum_{A contains i,j} ||Phi_A||∞.
Hence a sufficient q_alpha bound is the corresponding weighted rooted
interaction sum <1, including all relevant/marginal, reference and
large-field contributions. A product reference is substantive; for an
exact pushed-forward correlated reference its own conditional influence
must be estimated.

The paper's H.13 explicitly assumes local factorization and bounds relative
to iterated pushed-forward reference measures. It does not establish a
product reference or strict conditional influence. H.19 only asserts
history activity norms <= rho^|A| and D_*² rho exp(alpha)<1, a summability
condition. Even *if* these activities were valid log interactions in the
conditional density (not shown), unweighted rooted bound yields at most
4 rho q/(1-q)^2, q=D_*² rho, via the provided connected set count. q<1
does not force this number <1; metric weights, leading interactions and
boundary effects add cost. I.26 controls a scalar beta function, not
conditional influence. Consequently proving q_alpha<1 at the exact
physical matching scale is open, without suppression of large fields.

## Branch B: direct physical P_b implication of A (conditional proof)

Assume finite-volume Gibbs conditional kernels are well defined for
boundary configurations, and the conditional comparison coupling exists
(for finite-coordinate products of standard Borel spaces with a strict
Dobrushin bound, the usual maximal-coupling iteration gives the comparison).
For two boundary X=time-zero configurations x,x', let delta_j be 1 when
they differ at boundary coordinate j. A coupling of all free coordinates
has mismatch probabilities p_i satisfying
 p <= C_free p + C_free,X delta.
This can be established using coupled single-coordinate updates with
maximal couplings, then taking their stationary limit or limit of
marginal couplings. At a site i, telescoping over all differing exterior
coordinates gives the stated C_ij sum. Iterating the positive matrix
inequality with ||C||_1 <= q_alpha < 1 yields
 p <= sum_{n>=0} C_free^n C_free,X delta.
Every term which connects the starting slice to the target slice
Y=time b has total path time displacement >= b. The triangle inequality
and submultiplicativity of the weighted column norm show
 sum_{i∈Y} p_i <= exp(-alpha b) q_alpha/(1-q_alpha) ||delta||_1.
Thus for b a fixed integer large enough that eta =
exp(-alpha b) q_alpha/(1-q_alpha)<1, the ACTUAL conditional slice transition
couples two starting configurations with expected Hamming distance at
most eta times their Hamming distance. This is uniform in volume/cutoff.
A finite-time torus needs b no longer than the shortest separation and
the limit must preserve it; equivalently prove comparison directly in
the stationary cylinder law. A proof of this precise actual conditional
comparison, not a numerical coupling proxy, is required.

No eigenfunction regularity is assumed. At each fixed spatial volume the
Hamming metric on raw configurations has finite diameter M (the number
of coordinates), so every bounded centered f has finite Hamming Lipschitz
seminorm, even in a continuous link alphabet. On gauge-invariant bounded
f that descends to the quotient, coupling gives
 Lip(P_b f) <= eta Lip(f).
The repeated operator powers P_b^n here are artificial iterates of the
same compressed Markov kernel, NOT claims about physical P_nb. Stationarity
and centering imply
 ||P_b^n f||_2 <= M eta^n Lip(f).
P_b is reversible/selfadjoint and positive as J1* T^b J1 from the actual
positive transfer T. Spectral resolution implies if any bounded f has
positive spectral mass on |lambda| >= r > eta then its L2 norm after n
powers is at least r^n times that mass's norm, contradiction. The fixed
volume-dependent prefactor M is harmless as n tends to infinity.
Bounded centered functions are dense in L2_0, so continuity of spectral
projections excludes that spectrum on the whole centered slice. Therefore
 <f,(I-P_b)f> >= (1-eta) Var(f).
For any union A of positive-mass partition cells with p=mu(A) <=1/2,
 Q(A,A^c) = <1_A,(I-P_b)1_A> >= (1-eta)p(1-p) >= (1-eta)p/2.
Hence exact projected conductance >= (1-eta)/2 and physical compressed
gap >= (1-eta)/tau, tau=b a_matching. If changing b, all comparison time
conventions, local forms, J.18 gluing and J.33 complementary estimates
must be re-established for that same duration.

This proves an analytic sufficient criterion for the physical compressed
cut bound, conditional on a new strong model estimate, not on the
desired cut bound. It has not been formalized in Lean in this checkpoint.
The full physical mass gap additionally needs exact RG trajectory,
matching complement/cross estimates and discarded sectors, physical-time
reconstruction and nontrivial continuum field generation. No inference
of full-space coercivity from the single-slice bound.

## Obstruction to alternative aggregation

The exact archive OneLinkRows inequalities use an extremal physical
center mode F and a weighted translation energy
 V_h = integral min(rho(x),rho(hx)) |F(x)-F(hx)|² dHaar(x),
 q_h=exp(-2c)V_h/4 <= 1-||R||²
when the temporal score cost is uniformly <=c. Strictly positive V_h is
proved at each size, not uniform magnitude. Convex averaging obtains no
better lower bound; summing per-move inequalities incurs the number
of moves. Even on a product of N Rademacher coordinates, variance-one
additive F=N^-1/2 sum x_i has every individual spin-flip energy 4/N.
The parity function has unit variance and sum of sitewise conditional
variances N, so a bounded physical form cannot dominate that sum with
constant independent of N on all modes. The correct full-sweep comparison
would need a saturating aggregate and control of actual ground-law
dependence; it is not supplied by independent-looking spatial blocks.

For another precise obstruction, positive temporal-score slab structure
and volume-independent one-link ratio alone do NOT imply gap. On
{±1}^N, write K(x,y)=q_N(x) exp(J sum x_i y_i) q_N(y) with fixed J>0;
q_N=1 on all+ and all-, and eps_N=exp(-N²)>0 elsewhere. K is positive
symmetric and positive definite (tensor product of positive-definite
binary temporal matrices, congruence by positive diagonal q_N).
Changing one row coordinate has cross-ratio bound exp(-4J) uniformly.
At eps=0, the two nonzero eigenvalues are exp(JN)±exp(-JN). The
perturbation norm is at most 2^N eps_N exp(JN) by dimension times maximal
entry, so Weyl's inequality gives second/first eigenvalue ratio at least
 (1-exp(-2JN)-2^N eps_N)/(1+exp(-2JN)+2^N eps_N) -> 1.
Hence normalized finite transfer gaps vanish. This is a binary artificial
spatial potential, NOT Wilson Yang–Mills and not a counterexample to its
mass gap. It shows why structural positivity and finite score control do
not suffice without the actual matching-scale interaction estimate.

## Atomic unclosed gates

A: exact matching action decomposition; conditional kernel construction;
weighted influence from each interaction; correlated reference; all-scale
large-field tails; stationary finite-to-infinite time limit; quantitative
strict margin q_alpha<1.
B: prove coupled comparison for actual kernel; fix b and retain physical
time calibration; verify compressed slice bound then J.33 complement/cross;
reverse blocking eliminated states H.33 and reconstruction L.37/M.29.
No million independent reasoning agents or solved physical bounds claimed.

