# Independent audit: v10 boundary heat-bath locality

Author: Uncle Ted.

Source checked at immutable commit `f4214dfa2a383e79f564cf731d4696581a084b88`,
`TEACHER-BOUNDARY-PREDICTION-HEATBATH-LOCALITY.md`. Verdict: ACCEPT as
an exact conditional reduction on the genuine Wilson law, not as a proof
of boundary prediction decay or physical mass gap.

1. **Law and update invariance.** At finite original temporal period the
positive Wilson density with product Haar reference defines every
single-link conditional. Conditional expectation E_e is the orthogonal
projection onto all coordinates except e. Replacing e by its exact
conditional sample preserves that same Gibbs law. For a fixed finite
schedule, applying each preserving kernel in sequence preserves it
from the stationary initial draw. The omitted outside-H updates in
the other chain leave invariance unchanged. The schedule is independent
of initial configuration and uniforms. Therefore terminal one-chain
marginals conditioned on the entire schedule are indeed the true law,
even with coupled update uniforms. No assertion of independence between
the two terminal configurations is needed. The opposite-plane geometry
splits plaquette factors across the two halves conditioned on tangential
plane links, so the half conditional-product assertion is valid for a
nondegenerate lattice. For the principal estimate it is enough that
B excludes updated links: pi_B E_e=pi_B by nested conditional
expectations; powers and the bounded semigroup series give
pi_B P_t^H=pi_B.

2. **Clock-only finite propagation.** There are six plaquettes per
link and at most three other links per incident plaquette, so degree
D<=18. A disagreement may first arise outside the frozen half, then
propagate inward only at ordered updates along links sharing a
plaquette. With identical initial states and identical uniforms at
matching updates, identical neighbor values give identical redraws.
A disagreement at S requires a backwards path reaching H^c, with the
first d=dist(S,H^c) interior clock events strictly ordered in time.
Counting walks instead of simple paths costs at most |S|D^d. Repeated
clock sites do not invalidate the ordered event count because Poisson
factorial moment integration uses distinct event times. Integrating
over the time simplex gives t^d/d!. The resulting event is measurable
in clocks alone and contains every possible terminal disagreement on S.
The bound is correctly independent of beta and total number of sites;
no probabilistic contraction of the conditional update kernels is
asserted. Geometric single-step coordinate change is bounded in fine
units, giving d>=r_f-C after the indicated fixed support adjustment.

3. **L2 leakage.** Off this clock event the two centered source outputs
are identical. On it the squared difference is bounded by twice the
sum of squared outputs. Integrating first against the stationary
initial draw/uniforms at fixed clocks gives exactly the advertised
4 Var(M) Pr(C_t); this uses item 1. Conditional Jensen over randomness
given X gives norm-squared leakage. Since pi_B P_t^H F=pi_B F,
triangle and projection contraction give
 ||pi_B F||² <= 2 ||P_t F||² + 8 ||F||² Pr(C_t).
Self-adjointness gives the stated exp(-2t A) matrix element.
At t=d/(e² D), d! >= (d/e)^d yields the correct exp(-d) clock tail.
This is an amplitude-preserving relaxation estimate and materially
different from the v10 reveal-score martingale: it needs a single
unconditioned source spectral measure under a local auxiliary sampler,
not covariance estimates under arbitrary revealed pins.

4. **Auxiliary low-band condition.** A=sum(I-E_e) is bounded,
positive self-adjoint at each finite regulator. If Af=0 then each
(I-E_e)f=0; equivalence of the finite strictly positive Gibbs measure
to product Haar shows f constant (e.g. successive product conditional
projections). The source is centered, so no atom at zero at finite
regulator. This supplies no uniform floor. Given the *unproved*
limsup cumulative profile of (5), integration by parts or
e^(-2t u)=e^(-2t)+int_u^1 2t e^(-2t x) dx for 0<=u<=1
gives the advertised t^-s0 bound plus finite spatial floor and
exponential remainder. At fixed spatial periods and t, uniform
bounded mass makes reverse Fatou valid. Since plane distance is
bounded by half the period, the finite-size floor fits the same
distance power for r_f>=C L. Near field uses the actual variance
estimate. This does not prove the profile, and a valid resulting
A_L must include the variance-amplitude contribution and still
satisfy the teacher's cutoff tolerance. A source-specific profile
is sufficient, not necessary; global auxiliary mixing is not assumed.

5. **Complete-history limit.** For a fixed bounded continuous cylinder
b of true tangential plane raw links, finite periodic expectation
converges to stationary at fixed finite spatial periods (the existing
positive compact transfer limit). F_T centering also converges.
The finite projection norm equals sup_b (2 E[F_T b]-E[b²]); hence each
fixed limiting cylinder expression is bounded by liminf of the finite
full-plane norms. Bounded continuous cylinders are dense in the
stationary plane-history L2 by finite-window martingale convergence
and continuous approximation on compact finite products. Taking
the supremum proves the desired liminf lower-semicontinuity for
prediction variance. This is stronger than merely conditioning
on a fixed-time plane slice. It does not claim uniform convergence
in spatial periods or cutoff.

6. **Corrector alternative.** If e is interior, the tower identity
pi_B(I-E_e)=0 is exact for every square-integrable U_e. Thus a local
approximation F=sum_e(I-E_e)U_e+R satisfies pi_B F=pi_B R and prediction
variance <=||R||². No inverse or global spectral floor is thereby
obtained. Since the actual paired source is a function of the other
links and not the integrated source link itself, E_i F=F,
so the source-link projection alone yields zero, not the desired
corrector. If using gauge-invariant correctors, their gauge invariance
is preserved by the conditional kernels of the gauge-invariant
Wilson law. Existence of a nontrivial controlled correction remains
unproved.

**Remaining gates:** actual source-specific low-frequency mass in the
auxiliary Gibbs heat-bath generator (not physical transfer energy) or
a genuine interior corrector with controlled residual, including
cutoff-dependent budget, remains RED. This audit accepts the exact
conditional chain and constants up to the fixed geometric factors;
no native Lean compilation is claimed. It neither establishes
spatial physical clustering nor all-order CT, a physical spectral
gap, continuum reconstruction, or the Clay solution.
