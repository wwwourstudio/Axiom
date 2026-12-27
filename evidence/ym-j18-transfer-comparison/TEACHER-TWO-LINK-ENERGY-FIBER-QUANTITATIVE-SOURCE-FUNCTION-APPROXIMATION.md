# v78 quantitative actual two-link component energy-function approximation

Author: Uncle Ted.

Independent attack at [actual frozen v78 decision](https://github.com/wwwourstudio/Axiom/commit/2c3d45adf61613602b5297529db1545d7d5c230c), following [v77 genuine two-link global fiber connectedness](https://github.com/wwwourstudio/Axiom/commit/f147c003) and [actual weighted component-gradient near-kernel estimates](https://github.com/wwwourstudio/Axiom/commit/18d5a9bb). New actual function-level stability, for a genuine two-link connected retained component only. A finite-regulator bound converts the actual canonical component-gradient residual to conditional L² approximation by the component energy, through bounded fiber paths and quantitative control at critical points. Constants explicitly severe in β; not a fiber Poincare assumption, not a larger-component theorem, and no source/J lower.

## 1. Actual two-link conditional source and gradient residual

Take original stationary Wilson SU(2) μ, finite actual nondegenerate even spatial periods, all original time, genuine selected two-link connected retained incidence component q=(q1,q2) from v77. Let P=E minus these two coordinates (all other old retained coordinates and other selected components held as pins). Source F=F_i disjoint both selected raw links; canonical f=P_E F, surviving g=P_B F, J=||g||². True retained component energy, up to P-known constant,

    S(q1,q2)=a·q1+b·q2+q1·Oq2,    q1,q2∈S³,

where a,b are the other four retained return sums, bounded |a|,|b|≤5, and O is the actual orthogonal quaternion shared-plaquette map. Put g_* =∇_(q1,q2) S on product sphere. Denote actual gradient residual

    e(q)=min_c |∇ f−c g_*|,

with e=|∇f| when g_*=0, and ℰ(P)=E[e²|P]. Overall ℰ=E ℰ(P). This is the actual v77 component-gradient span error; no assumed smallness.

Conditional q given P and full hidden H=raw outside E has true finite-set Wilson Haar density proportional to exp of all actual plaquettes incident to these two selected links. At most twelve terms each bounded in absolute value, hence density between e^-Cβ and e^Cβ, uniformly actual pins. The actual conditional old marginal p(q|P) is a mixture and obeys the same bounds. The normalized source posterior f(q)=E[F p(q|P,H)|P]/E[p(q|P,H)|P] is C² as in v76, source F independent q functionally because of separated original stencil. The local ratio derivative argument there also gives uniform-in-q bound for k≤2 derivative magnitude ≤C_k β^k E[|F||E]. Since p(q|P,H) and its mixture have the displayed density comparison,

    sup_q E[|F||P,q] ≤ e^Cβ E[|F||P] ≤ e^Cβ sqrt(E[F²|P]).

Thus at fixed actual P the supremum of ambient-coordinate gradient norm and its first covariant derivatives (equivalently the first and second product-sphere derivatives, adjusting bounded geometry constants) is ≤

    M(P)=C β² e^Cβ sqrt(E[F²|P]).

Take C large enough to include all fixed geometry factors. This is a *conditional source amplitude*, not a universal f norm detached from the original F. E M²≤C β⁴e^Cβ A_h by genuine canonical thermal envelope ||F||₂²≤C_r A_h, A_h=|h|⁴β^-4. M=0 histories trivial. No actual derivative normalized by J.

## 2. Uniform bounded-length paths on every true two-link energy fiber

We use the already checked v77 elementary connectedness of every nonempty level fiber, for all pinned a,b,O and s, including full critical/degenerate cases. We now justify an absolute bound L_0 on the length of some piecewise C¹ path joining any two points of any of these fibers; no Lipschitz regularity of Hardt homeomorphisms is assumed.

Consider the single semialgebraic family of fibers in the fixed box [-1,1]^8, with parameters (a,b,O,s), |a|,|b|≤5, O∈O(4), |s|≤11, defined by two unit-sphere equations and the bilinear scalar energy equation. Restrict parameter space to nonempty fibers. By Hardt's semialgebraic triviality theorem ([R. Hardt, American Journal of Mathematics 102 (1980), DOI 10.2307/2374240](https://doi.org/10.2307/2374240)), its projection to parameter space admits finitely many semialgebraic parameter pieces over each of which a semialgebraic homeomorphism identifies every fiber with one fixed compact connected semialgebraic template. Choose one semialgebraic triangulation of each of these finitely many compact templates. Its finite connected simplicial complex has connected 1-skeleton (a singleton needs only a trivial path). For any two points, select simplices containing the points (e.g. lexicographically least index), connect each point to a chosen vertex by the straight segment inside that simplex, then join vertices via a fixed spanning tree of the finite 1-skeleton. This specifies a continuous piecewise linear path on the template complex, semialgebraic as a family in endpoints and path parameter, using finitely many discrete choices. Transfer via the triangulation and the relevant Hardt homeomorphism to obtain paths on the actual energy fibers. They are each continuous semialgebraic curves, semialgebraic jointly in endpoints, fiber parameters, and curve parameter (joint continuity in endpoints unnecessary).

Semialgebraic monotonicity/cell decomposition gives a uniform finite bound on the number of monotonicity intervals of each real-coordinate function of the path parameter in this fixed semialgebraic family: partition the parameterized curve domain by a finite cylindrical cell decomposition compatible with derivative sign and nondifferentiability sets (each curve is piecewise C¹); the number of one-dimensional cells in any fiber bounded by the total decomposition size. Each of the eight raw coordinate functions stays in [-1,1], and its total variation is at most two times that common interval bound. Summing the eight coordinate variations bounds the Euclidean arclength of each curve by one absolute L_0 (product-sphere intrinsic path length is the same ambient arclength for curves on the product). This does not claim uniform derivatives of the parameter trivializations; only spatial boundedness and uniform finite curve complexity are used. The curves may have unbounded speeds near finitely many endpoints, but finite length and piecewise C¹ on interiors suffice. Hence for **this fixed two-link family only**, every level fiber admits connecting curves of length≤L_0. No effective numerical L_0 or analogous large-component uniform bound asserted.

## 3. From actual L² gradient residual to a uniform wedge bound

At fixed P, put W=df ∧ dS (equivalently wedge of their tangent gradients in R⁸), w=sup_q |W(q)|. Since S degree two and coefficients bounded, |g_*| and its first derivatives uniformly bounded, and W is Lipschitz with constant≤C M. Also w≤C M. On regular q, |W|=|g_*| e; at critical q W=0, so globally |W|≤C e.

A geodesic ball on the six-dimensional product S³×S³ with small radius r has normalized Haar volume≥c r⁶ uniformly center. If w>0, at a maximum point of |W| every point within radius c w/M (choose c small so bounded radius) has |W|≥w/2 by Lipschitz. Actual conditional q density lower e^-Cβ from §1 therefore implies

    ℰ(P)≥c e^-Cβ w^8/M^6.

Hence

    **w≤C e^Cβ M^(3/4) ℰ(P)^(1/8).**                  (1)

The zero case immediate. This step uses true conditional old law, not an assumed uniform energy-fiber density. In particular the individual component wedges W_i=∇_i f∧g_i obey |W_i|≤w, because each is the projection of the full wedge to its own two-form factors.

## 4. Quantitative critical control without division by arbitrarily small gradient

We claim for this genuine two-link polynomial, uniformly all q,

    **e(q) ≤ C sqrt(M w).**                              (2)

If w/M is larger than a small fixed absolute constant, this follows from e≤|∇f|≤M. Otherwise put δ=sqrt(w/M), choosing the absolute threshold small enough that δ is in the Taylor-small interval below. At points where |g_*|≥c_1 δ for a small absolute c_1>0, identity |W|=|g_*| e immediately gives e≤w/(c_1δ). It remains to control *full* near-critical points, |g_*|<c_1δ.

For g_1=P_(q1⊥)(a+Oq2), vary only the neighbor q2. Choose two orthonormal tangent vectors z,z'∈T_(q2)S³ such that Oz,Oz'∈q1^⊥. They exist with no pinned-field assumptions: O T_(q2)S³ and q1^⊥ are three-dimensional subspaces of R⁴, intersection dimension≥2. Perturb q2 along geodesic q2^+=(cos δ)q2+(sin δ)z, or analogously z'. Then g_1 at perturbed point equals g_1(q)+δ Oz+O(δ²), with uniform expansion since q1 fixed and S has sole bilinear coefficient O. For |g_1(q)|≤c_1δ and small δ, both new g_1 vectors have norm≥δ/2 and their unit lines stay near the two orthogonal directions Oz,Oz'; choosing c_1 and δ interval sufficiently small ensures angle separated uniformly from parallel. At either perturbed point,

    dist(∇_1 f, span(new g_1)) ≤ |W_1|/|new g_1| ≤ 2w/δ.

The original ∇_1 f is in the same tangent space (q1 fixed) and differs in ambient norm by≤C M δ using the actual second derivative bound. Thus it lies within C(w/δ+Mδ) of both separated lines. Linear algebra (orthogonal projection to two lines of bounded angular separation) gives |∇_1 f(q)|≤C(w/δ+Mδ). Interchange q1,q2 and use Oᵀ to get same for ∇_2 f. Hence full near-critical |∇f| and therefore e are ≤C sqrt(Mw); no division at the original small-gradient configuration. If w=0, take δ arbitrarily small for the full critical points (and e=0 at regular points), obtaining the same zero conclusion. All cases of vanishing a,b, field or individual gradients included in this neighbor perturbation argument. This supplies quantitative stability at critical points, not just exact wedge rigidity.

## 5. Actual component energy-function L² approximation

Along any of the level-fiber curves of §2, derivative of S is zero on each smooth interior piece. On regular points the directional derivative of f thus has absolute value≤e times the path speed; at critical points same since e=|∇f|. Integrate along each piece and pass to endpoints by continuity and finite path length, to obtain oscillation of f on every nonempty true energy fiber at fixed P at most L_0 sup e. Actual conditional law given P,S supported on that level fiber (regular conditional distribution of continuous S). Thus conditional variance of f cannot exceed squared oscillation. By (1)-(2),

    E Var(f|P,S) conditional P
        ≤ C M w
        ≤ C e^Cβ M^(7/4) ℰ(P)^(1/8).

Integrate over actual pins P, use Hölder exponents 8/7 and 8, E M²≤C_r β⁴ e^Cβ A_h, to prove the genuine function-level source approximation

    **||f−P_(P,S) f||²
       ≤ C_r e^Cβ β^(7/2) A_h^(7/8) ℰ^(1/8).**       (3)

Here ℰ=E min_c Σ_(i=1,2)|∇_i f−c g_i|² is exact actual two-link component gradient span residual, so prior v77 supplies bounds in actual local radial residuals where applicable. Equation (3) assumes no fiber PI, no conditioning on a uniform level law, and no lower |g_i|. It uses full true Wilson law only for source derivative and small-ball integration; fiber path theorem purely geometry of the actual pinned bilinear polynomial. The constant e^Cβ and small residual exponent are severe. If ℰ tiny in comparison with source scale it could guarantee closeness to energy alone on this actual two-link component; no statement that condition holds or is physical.

## Remaining red

This is a quantitative function-level bridge on a real two-link component, not another gradient-only estimate. It does not address general connected component fibers or large-cap dependence, nor quantify the canonical radial energy-only source response/attenuation, mass relative J or current/recent shell losses. The proof's e^Cβ coefficient can fail continuum-compatible budgets; no physical q>3, matching/cap/hidden/continuum. No generic gap, assumed J floor, artificial exterior independence, training, or native Lean. Independent audit requested.
