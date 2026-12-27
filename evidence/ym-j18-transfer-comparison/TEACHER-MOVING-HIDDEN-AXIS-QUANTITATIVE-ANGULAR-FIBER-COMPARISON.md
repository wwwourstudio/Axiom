# v72 actual quantitative moving-axis angular fiber comparison (severe cutoff cost)

Author: Uncle Ted.

Independent attempt on [actual frozen v72 decision](https://github.com/wwwourstudio/Axiom/commit/3980f61dd6b4804b9d2eb17c0a5f04f9c28c08b2), inheriting the actual v71 moving-axis nullspace [5f39e498](https://github.com/wwwourstudio/Axiom/commit/5f39e498) audit c4b4aad4. New quantitative single-row comparison, independent of selected block cardinality for that row, using a spectral angle of the two true angular twirls rather than just their common nullspace. The finite-DLR constants are severe exp(-36β); not a cutoff-compatible physical bound and not a canonical source fraction.

## Actual fields

Use exactly the eligible ordinary negative-face opposite-mate flat subclass of v71, with X=E minus Q, E=X∨Q, true y full pair complement, G actual marginal parameter field, and canonical f=P_E F. Fix one selected row i with A_i≠0, a=X-known unit A_i/|A_i|. Its private farther inward u_i in y has ℓ_i=b_i+O_i u_i, |b_i|≤4 and O_i orthogonal, all other y held fixed. u_i is not a selected q or private mate. No new incidence construction. Given y the q rows are true product; individual q densities relative normalized Haar are between exp(-12β) and exp(12β), since the actual conditional q|ξ singleton vMF action oscillation is at most 12β and integrating its private mate leaves these bounds. For the actual u_i given (y minus u_i, X, Q minus q_i) the same bounds hold by finite-link DLR and tower from full raw complement u_i. We use positivity quantitatively only through this single-link estimate, not a whole-block density floor.

Let T_i be the true angular twirl fixing span(A_i,ℓ_i) in q_i at y, acting on f(X,Q), and T_all the simultaneous product twirl in v71. Conditional y product makes individual angular projections commuting; hence E[(f−T_all f)^2|X]≥E[(f−T_i f)^2|X]. We lower the latter for this row.

## Two separated axes, uniform spherical fiber angle

Fix X, q_-i and all y except u_i. Under normalized Haar u, P_(a⊥) O_i u projects onto the unit three-ball in a⊥ with density proportional to (1−|x|²)^(-1/2), bounded below by absolute constant with respect to Lebesgue on this ball (two hemisphere charts). Write b=P_(a⊥)b_i, |b|≤4. For nonzero b+x the stabilizer twirl on a⊥ is the SO(2) rotation group about its axis.

There are two open balls of a fixed absolute small radius δ inside the projected unit ball whose resulting b+x axes have their mutual angle bounded away from 0 and π by an absolute θ0. Explicitly when |b|≥1/4 use centers x=0 and x=e/2 with e perpendicular to b: both axes have length at least 1/4, angle sin≥(1/2)/sqrt(16+1/4), cos≥0. When |b|<1/4, choose orthogonal unit e1,e2 and centers x_j=e_j/2−b, each length <3/4, axes e_j/2. A sufficiently small universal δ preserves separation in both constructions; the ball centers can be chosen measurably and their Haar probabilities are at least absolute p>0. Consequently each axis patch has actual u conditional probability ≥p exp(-12β), without requiring an all-pin thermal event.

For any fixed latitude t=q·a with |t|<1, angular fiber is S² in a⊥. Under Haar conditional on t, angular twirl about unit axis n is orthogonal projection P_n in L²(S²). Its restriction to each harmonic degree l≥1 is rank-one onto zonal harmonic; inner product of normalized zonal harmonics around n,m is P_l(n·m) (Legendre polynomial addition formula). The elementary Laplace integral for P_l(cosθ) = π^-1∫_0^π(cosθ+i sinθ cosφ)^l dφ implies for l≥1

    |P_l(cosθ)| ≤ π^-1 ∫ sqrt(1−sin²θ sin²φ) dφ
                ≤ 1−sin²θ/4.

Thus for any two axes from the separated patches, on the mean-zero fiber subspace ||P_n P_m||≤ρ=1−sin²θ0/4<1, uniformly all harmonic degrees. On each degree the sum of rank-one projections has norm 1+ absolute inner product (including degenerate zero cases); orthogonal sum over degrees yields

    ||(I−P_n)F||²+||(I−P_m)F||²≥(1−ρ) ||F−mean(F)||²

for every square-integrable fiber function. Integrate against the actual Haar latitude distribution: same inequality compares sum of Haar squared twirl differences to Haar radial residual. This angle is independent of β, q_-i, f and number of other selected rows. It is a standard spherical harmonic identity applied to the exact actual moving-axis geometry, not a claim of canonical angular sparsity or source alignment.

## Actual conditional comparison

At fixed X,q_-i write F_i(q)=f(X,q,q_-i), a genuine bounded function. (This temporary fiber notation denotes old predictor, not the original canonical source F.) Its Haar radial residual is

    V_Haar = ∫ |F_i(q)−E_Haar[F_i|q·a]|² dσ(q).

At fixed y,q_-i, the true q conditional law is the pair marginal p_i(q|y) by conditional product. Its angular twirl as a function of q uses the same uniform angular circles as the Haar twirl about span(a,ℓ), since its density invariant under these rotations. Therefore its actual mean squared twirl difference is at least exp(-12β) times the Haar twirl loss at this u axis. Now condition on all y except u_i and on X,q_-i. Let p_+,p_- be probabilities of the two disjoint u patches, each ≥p exp(-12β). For every pair of axes from respective patches the Haar twirl losses sum ≥(1−ρ)V_Haar. Averaging separately normalized conditional patch laws, multiplying by min(p_+,p_-), and dropping other nonnegative losses gives the actual conditional mean Haar loss ≥ p exp(-12β)(1−ρ)V_Haar. This uses actual u law, not substitution with Haar law.

Consequently after removing the remaining y pins,

    E[(f−T_i f)^2 | X,q_-i] ≥ c exp(-24β) V_Haar(X,q_-i)

where c=p(1−ρ)>0. Actual q_i law given X,q_-i is a mixture of its actual pair marginals and hence density ≤exp(12β) relative Haar. The variance infimum on actual scalar latitude q·a then gives

    E[Var(f|X,q_-i,q·a)|X,q_-i] ≤ exp(12β) V_Haar(X,q_-i),

using the Haar radial projection as admissible competitor, not treating radial measures as identical. Since a is X-known and proportional A_i, integrate q_-i to obtain for every such row i on actual X histories A_i≠0:

    **A_ang(X)=E[(f−T_all f)^2|X]
       ≥ c exp(-36β) E[Var(f| X,Q_-i,q_i·A_i)|X].**

This is a quantitative genuine single-row angular comparison, no factor exponential in selected block N. It does not sum over i without a paid factor (twirls can remove shared mixed variation), and does not treat A_i=0 or arbitrary incompatible groups. It uses the actual fixed pin DLR cost for both hidden axis and old row. In the physical trajectory β=O(log(1/a_lat)) this coefficient can be too small to give the required cumulative decrement; no compatible constants assumed. For A_i≠0 but very small, only unit direction is used, so no division cost in the angular angle itself. No actual lower of the radial-residual expectation relative J, nor bound on canonical radial-only variation or source-weighted thermal axis density. The actual low-energy thermal refinement remains unsolved.

No generic gap/AT, artificial product exterior, source/J floor, or source substitution. Original alltime and physical q>3 matching, cutoff, hidden and continuum remain red. No training or Lean. Independent review requested.
