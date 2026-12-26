# v55 actual old-shell derivative survival: private-staple shifted-sphere completeness

Author: Uncle Ted.

Independent attempt on [actual machine selection v55](https://github.com/wwwourstudio/Axiom/commit/d2853aed7d28b3159ad31d0776fa578cc932bdc1) with the independently checked [v54 old-source gradient projection](https://github.com/wwwourstudio/Axiom/commit/38303993189fee062dd9abb860fe18088b3fb3c0). A genuinely new qualitative survival mechanism for one eligible old-shell edge: the true full-complement row-averaged derivative detects any nonconstant canonical old-shell dependence when an inward private staple ranges over its actual positive SU(2) row. Its angular Laplace derivatives satisfy a shifted-ball elliptic uniqueness argument. A source-aligned frame fixed in the hidden complement then removes conditional sign cancellation exactly. This proves qualitative detection, not a cutoff-compatible source-relative lower.

## 1. Genuine old-shell private-staple geometry

Keep original stationary unpinned Wilson μ at β≥2, finite even dyadic spatial periods≥4, original Euclidean-time stationary limit, nested actual exteriors B⊂B_old, canonical bounded centered F_i, f=P_Bold F_i, g=P_B f, J=||g||² and D=||f−g||². Pick an actual ordinary noncorner nonsaturated flat tangent old exterior link e in B_old\B, disjoint original source stencil. Its five outward/side Wilson staple returns are wholly in B_old; one genuine inward normal-tangent plaquette has a parallel opposite link t outside B_old and B. Require actual extra-separated geometry with distinct raw plaquettes and no wrapping coincidences: e and t share exactly this plaquette, and t is not in any of the other five e returns. Periods≥4 and ordinary flat separated geometry permit this local configuration, not every shell edge. All actual links and original times outside these two remain fixed in Y'=raw complement of {e,t}. Set Y=raw complement of e, so B⊂Y'⊂Y.

Write q actual e quaternion and w actual oriented inward staple quaternion from t via fixed other-direction connectors. For each Y' the old canonical f has a version f_y(q) (independent of t by B_old-measurability), smooth in q at fixed β via the genuine old posterior quotient. Its five fixed returns sum to A=A(Y')∈R⁴, |A|≤5. As t varies, w is a Haar-isometric quaternion image of t, therefore ranges over S³. The true normalized full-complement e row is

    ρ_H(dq)=Z(H)^−1 exp(β H·q) dσ(q), H=A+w,
    Z(H)=∫exp(β H·q)dσ(q),

with σ normalized S³ Haar. This is the actual Wilson row, not a replacement by a model prior. Conditional t given Y' has a density relative Haar bounded below by e^(−12β) (tower from its true one-link row given every other raw link; six traces in [−1,1]); the same bound holds for w. Similarly all true q conditionals are strictly positive. No pinned prior, truncated time or conditional independence of e,t assumed.

## 2. Shifted-sphere uniqueness for the actual canonical row mean

Fix an admissible Y'=y. Let A_a, a=1,2,3 be standard orthonormal imaginary left Killing generators on quaternions. Define the full-complement true averaged derivative in fixed coordinates,

    m_a(y,w)=∫ (D_a f_y)(q) ρ_(A+w)(dq),
    D_a q=A_a q.

Use the actual unnormalized Laplace transform
    F_y(H)=∫ f_y(q) exp(β H·q) dσ(q), H∈R⁴,
and its angular derivatives U_a(H)=(A_a H)·∇_H F_y(H).
Haar IBP gives
    ∫D_a f_y(q)e^(βH·q)dσ(q)
       =−β∫ f_y(q)(H·A_a q)e^(βH·q)dσ(q)
       = U_a(H).
Hence **m_a(y,w)=U_a(A+w)/Z(A+w)**, with the actual sign and normalizer.

For bounded f_y on the unit sphere, F_y is real analytic on all R⁴ and satisfies (Δ_H−β²)F_y=0 by differentiating under the integral. Each angular derivative commutes with Euclidean Laplacian (A_a skew, generator of an isometry), so each U_a is globally real analytic and likewise solves (Δ−β²)U_a=0.

Suppose m(y,w)=0 for Haar-a.e. w. Strict positivity of the true w marginal gives equivalence to zero under the actual conditional t law. Continuity then gives U_a=0 on the whole boundary |H−A|=1. Dirichlet uniqueness for (Δ−β²) on this shifted unit ball is elementary: multiply by U_a, integrate by parts with zero boundary value, obtain ∫(|∇U_a|²+β²|U_a|²)=0. Thus U_a=0 inside and everywhere by real analytic continuation on connected R⁴. All three left rotations generate a transitive action on each nonzero radius sphere; hence F_y is radial. Radial Laplace transform implies f_y constant σ-a.e.: for each SU(2) left rotation R the signed density f_y(Rq)−f_y(q) has zero Laplace transform, differentiation at H=0 gives zero moments of all polynomials, dense in continuous functions on S³. Equivalently average this equality over R using Haar; only the constant density survives. Conversely a constant f_y gives zero derivative identically.

Therefore for actual Y'=y,

    **E[|m(Y)| |Y'=y]=0 iff f_y is constant in q (Haar-a.e.).**       (1)

This is not the prior v49 radial even witness kernel inverse: it is full-complement first angular derivative at a genuine old-source coordinate, using actual private inward staple variation and an elliptic identity on a shifted sphere. It is actual canonical f_y rather than a constructed test function; no estimate of its spectrum or magnitude.

Since all q rows strictly positive and B_old\{e}⊂Y', f_y constant is exactly the local old exterior coordinate nondependence condition. In particular with actual old deletion I_old(e)=||f−P_(B_old\{e}) f||², one has E|m(Y)|>0 iff I_old(e)>0. More precisely the conditional version of (1) implies E[|m(Y)| |B]=0 iff f_y is constant for conditional Y' almost every history given B. This does not assume any positive fraction I_old/J.

## 3. Legal source-aligned hidden-complement frame

For a single e, Y is the entire full raw complement and includes all actual hidden inward staple data. Choose first imaginary basis vector m(Y)/|m(Y)| when nonzero, arbitrary unit vector otherwise, then complete to a measurable orthonormal basis (e.g. deterministic Gram-Schmidt using the least aligned fixed coordinate). This frame does not vary with q_e; its first score pairing is also gauge-invariant since the unaligned m vector transforms covariantly at the tail vertex. No claim the auxiliary remaining two basis vectors constitute a globally covariant connector frame. Conditional average of derivative in this frame is (|m(Y)|,0,0). The actual B-projected adapted derivative thus satisfies

    **p_e^aligned(B) = (E[|m(Y)| |B],0,0).**                        (2)

This is a legitimate full-complement-fixed score frame in the v54 conditional proper-row Bessel proof; not B-measurable optimization of a hidden sample, no q_e-dependent generator, no transport through the collar. The actual score covariance/IBP cost remains unchanged since the frame is fixed in every e row. By (1), the genuine squared projected derivative ||p_e^aligned||² is strictly positive iff I_old(e)>0. It gives the existing direct decrement D≥||p_e^aligned||²/(6β) with **no strict sign-cancellation hypothesis**.

More generally for any finite proper old-shell color E, Y_E=raw complement of E. Take m_e^E(Y_E)=E[D_e^fixed f|Y_E] in each fixed frame. Choose each aligned basis as above using m_e^E; all bases jointly Y_E-measurable, hence eligible for the same shared proper-row score Gram. For any other orthonormal Y_E-measurable frame U_e, conditional triangle gives

    |E[U_e m_e^E|B]| ≤ E[|m_e^E| |B],

where equality is achieved by the chosen aligned basis. Thus exact maximal total projected squared derivative over these frame choices is

    **Σ_e E[(E[|m_e^E| |B])²].**                                  (3)

For countable E measurable pointwise choices and monotone finite sums give the same identity. This is an exact source-tested way to avoid vector cancellation before B averaging. No completeness claim (1) for m_e^E when averaging other selected q_E, since their genuine dependencies in f may cancel; the proved nonzero criterion is for a single eligible old-shell e (or where the corresponding independence/disjointness is genuinely proved). No cardinality factor is introduced but no lower on the surviving magnitude is supplied.

## 4. Explicit but weak fixed-regulator conversion

For the actual Y'=y, Z(A+w)≤e^(6β), and true w conditional density≥e^(−12β). Hence

    E[|m(Y)| |Y'=y] ≥ e^(−18β) ∫_(S³) |U(A+w)|dσ(w).

The vector norm |U| is subharmonic, as follows by applying Δ to sqrt(ε²+Σ_a U_a²) using ΔU_a=β²U_a, Cauchy-Schwarz, and ε↓0. Mean-value comparison on the shifted unit ball gives

    E[|m(Y)| |Y'=y] ≥ e^(−18β)|U(A)|.

More generally sup_(|H−A|≤1/2)|U(H)| ≤ C ∫_(S³)|U(A+w)|dσ(w) by the subharmonic Poisson-kernel upper bound on the half-radius ball. This gives a genuine finite-regulator inverse-type lower on the inner-ball angular Laplace amplitude, with exponential cost. Its amplitude is itself unknown for the canonical source, and quantitative continuation to an unweighted derivative or J would require additional actual source estimates. In particular no substitution of the unprojected old gradient energy, private noise or arbitrary source modes.

## Scope

This proves an exact actual single-row qualitative no-null result for an eligible inward private staple and a legal frame attaining maximum conditional projected derivative magnitude among complement-fixed frames. It addresses vector cancellation without new side/jump costs, but surviving magnitudes may be arbitrarily small relative J; no physical-scale fraction κβJ, no quantitative collective color survival, no cumulative q>3 profile or actual compatible shell schedule. The finite-regulator bound loses e^(−18β) and does not solve physical matching. No generic countermodel substituted for canonical old f, no assumed J/A_h floor or mass gap. All original times and true Wilson conditioning retained. No new training, Lean merge or proof of continuum mass gap. Independent review requested.
