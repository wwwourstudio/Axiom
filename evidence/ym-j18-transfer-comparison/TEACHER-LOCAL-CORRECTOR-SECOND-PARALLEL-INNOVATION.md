# Teacher v16: actual second local innovation by a second parallel edge and radial angular-average lower bound

Author: Uncle Ted.

Provenance: [actual saved JEPA v16 problem-only decision 434b010bae08c2060cdacb7ddc7f96ca0ed8f62b](https://github.com/wwwourstudio/Axiom/blob/434b010bae08c2060cdacb7ddc7f96ca0ed8f62b/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v16/teacher-second-innovation-problem-decision.json). Independent method: explicitly expand the **changed** first residual after the genuine opposite-edge refresh, then use another parallel edge and a uniform lower bound on the derivative of a conditional radial angular average. This establishes an actual second fixed-fraction innovation for sufficiently weak coupling, all allowed finite spatial volumes and source orientations. Not an iteration beyond the second step, no spatial residual rate or mass gap.

## 1. Exact second edge and altered residual expansion

Use the actual stationary original Euclidean-time SU2 raw Wilson law μ, finite nondegenerate dyadic spatial periods ≥4, β≥2. Source link i=(x,μ) with preferred side ε e_ν, ν≠μ, ε=±1, actual pure exterior local neutral source M_i(h), fixed real |h|≤r, centered F=M−Eμ M. Orient staples consistently as unit quaternions sharing endpoints with i. Let e=(x+ε e_ν,μ) be the opposite parallel positive raw edge in the preferred plaquette. It occurs in the single preferred staple a_0 (as fixed left/right multiplication of U_e, possibly inversion under orientation convention). Let T denote this orthogonal linear quaternion map, a_0=T(U_e). T is determined by the source-side transverse raw links and independent of U_e. Let other source staples sum H_-=Σ_(j≠0)a_j, b(H_-) the smooth covariant bounded radial normalization from the checked first-refresh note, exact unit direction for |H_-|≥4. Then d_rel=1−a_0·b has the already independently checked true centered L² expansion

    F=(25 h²/(108β))(d_rel−Eμ d_rel)+ε_1,
    ||ε_1||₂≤C_r |h|² β^-3.

The first operation uses the real raw Wilson E_e, giving r_1=E_e F and ||r_1||²≤(1−η_r)Var M for β sufficiently large. This expansion and projection are precisely those proved and audited in v15, not a new application of the first operation to F.

Write H_e=sum of the six raw conditional staple quaternions of e, independent of U_e. The genuine conditional mean of U_e is m(β|H_e|) H_e/|H_e| when |H_e|>0, with value zero at cancellation; m(κ)=E radial x. Orthogonal T takes that vMF direction to the preferred-staple frame. Define a local covariant normalization N(H), exact H/|H| for |H|≥3, smoothly radially cut off and bounded in norm ≤1 elsewhere, and define

    g=1−b(H_-)·T(N(H_e)).

Then g is local, gauge invariant and independent of U_e. We claim the actual L² estimate

    E_e d_rel = g + 1/(4β) + O_{L²(μ)}(β^-2).             (1)

Check on an actual local event where sums of source/e incident plaquette defects are at most a fixed small constant (e.g. 1/2): |H_-|≥4, |H_e|≥5, so both normalizations unit. Let c=b·T(N(H_e)). Exact conditional integration gives E_e d_rel=1−c m(β|H_e|)=g+c[1−m(β|H_e|)]. For the S³ vMF radial mean m(κ)=1−3/(2κ)+O(κ^-2), as follows from the audited integrals of u=1−x with density proportional to e^−κu sqrt(u(2−u)). The actual defect sums bound 0≤6−|H_e|≤Σ_e d_p and

    0≤1−c≤C(Σ_i d_p+Σ_e d_p).

Indeed q_i is close to every source staple by squared chord dist 2d_p, so b close to q_i in squared norm on this event; a_0=T(U_e) also close to q_i. Likewise U_e is close to normalized H_e in squared norm bounded by C Σ_e d_p. Orthogonal T and triangle Cauchy yield the inequality. Thus c[1−m]=1/(4β)+O(β^-2+β^-1 Σ_local d_p). True unpinned stationary defect moments of every fixed order give L² error O(β^-2). Off this event, all conditional quantities bounded and higher moments give probability O(β^-4) or smaller, so the same L² error follows with the smooth cutoffs. No assumption of uniform arbitrary-environment alignment. This proves (1) and hence, by contraction of E_e and preservation of expectation under the actual projection,

    r_1 = (25 h²/(108β))(g−Eμ g)+ε_2,
    ||ε_2||₂≤C_r |h|² β^-3.                            (2)

In particular the leading residual is not the original d_rel; it depends on the actual neighboring staple sum **after** the first integration.

Choose e'=(x+2ε e_ν,μ), another positive parallel raw edge in the same direction shifted one more step along the preferred side. It is distinct from i,e and from the five other source-staple parallel edges (including the negative-side shift), since spatial periods at least four and actual time infinite; even at period four, ±1 and ±2 coordinates differ. In the six staples around e, e' occurs in exactly the one parallel shifted staple using side ε e_ν. All other five and the transverse path coordinates of both corresponding staples are independent of e'. T is also independent of e'. If preferred orientation conventions include inverse raw edges, orthogonal maps include quaternion inversion, which does not affect these facts.

Write

    T(H_e)=B+v,

where B is the sum of the other five unit transformed staples, independent of e', and v=T(a'_e) with a'_e the e-staple containing e'. For fixed other raw links, v is a fixed left/right quaternion map (and possible inversion) of U_e', hence orthogonal Haar-preserving. Under the true raw E_e' conditional, v has vMF law with unit center n and concentration κ'=β|H_e'|≤6β, where n is the transported center. Both B,b(H_-), n, κ' are independent of U_e'. At κ'=0 arbitrary center can be chosen but we will use κ'≥5β on a true high-probability event.

On the event |B|≥4 and |H_-|≥4, |B+v|≥3 for every v, so g as a function of this candidate link is exactly

    g(v)=1−b·(B+v)/|B+v|.                                (3)

No cutoff enters this slice of the conditional integral.

## 2. High-probability genuine conditional parameters, not arbitrary pin bounds

Fix a sufficiently small constant δ>0 to be chosen below. The actual unpinned event that all elementary plaquette defects incident to i,e,e' are ≤ε_0 has probability ≥1−C/(ε_0 β) by the checked stationary no-log first moments and a finite union (at most 18 plaquettes). This event includes actual raw U_e', but implies a parameter-only event measurable with respect to all raw links except e' as follows.

For a raw link q, each unit staple a satisfies |a−q|²=2 d_p. Thus on the actual low-defect event:
- the original five-staple normalization b is unit with |H_-|≥5(1−ε_0)≥4, and b is within C√ε_0 of q_i; the actual a_0=T(U_e) is also within √(2ε_0) of q_i;
- each of the six transformed e staples is within √(2ε_0) of a_0, hence |B−5b|≤C√ε_0 and |B|≥4;
- the actual transformed v is within √(2ε_0) of a_0. The actual U_e' and its conditional normalized staple direction are within C√ε_0 because |H_e'|≥6(1−ε_0)≥5. Orthogonal transports give |n−v|≤C√ε_0, hence |n−b|≤C√ε_0 and κ'≥5β.

Choose ε_0 fixed sufficiently small that C√ε_0≤δ. Therefore the **parameter event**

    G={|H_-|≥4, |B|≥4, |B−5b|≤δ, |n−b|≤δ, 5β≤κ'≤6β}

has μ-probability ≥1−C_δ/β, because the actual low-defect event is a subset. All its conditions concern only fixed other links (including U_e, even though r_1 is independent of U_e); the true conditional center of e' may depend on U_e and that is permitted. Hence for β≥β_0(δ) the parameter event has probability at least 1/2 uniformly volume/source orientation. No uniform good-boundary premise or independence of plaquettes. For finite β below threshold no strict contraction constant is asserted.

## 3. Uniform angular-average slope for the actual second staple function

At fixed good parameters, extend f(v)=1−b·(B+v)/|B+v| to the ambient ball |v|≤2; its derivatives through order three are uniformly bounded since |B|≥4, |b|=1 and |B+v|≥2. Under true vMF with center n write

    v=x n+sqrt(1−x²) ω,    ω uniform S² in n^⊥,
    \bar f(x)=E_ω f(xn+sqrt(1−x²)ω).

For x<1 close to 1, differentiation under finite smooth angular integral gives

    \bar f'(x)= E[∇f(v)·n]
                  − x/sqrt(1−x²) E[∇f(v)·ω].

Expand the latter gradient about xn by Euclidean Taylor. Its constant term integrates to zero against ω; the linear term is sqrt(1−x²) E[ω^T Hess f(xn) ω]=sqrt(1−x²) Tr_(n^⊥) Hess f(xn)/3; fixed uniform third-derivative bound controls the remainder by C(1−x²). The first term tends to ∇f(n)·n with error O(sqrt(1−x²)). Hence the derivative has the continuous limit, uniformly over good compact parameter ranges,

    \bar f'(1)= ∇f(n)·n − (1/3)Tr_(n^⊥) Hess f(n).       (4)

At exactly aligned parameters B=5b, n=b, f(v)=1−(5+b·v)/|5b+v|. Its normal derivative at v=b is zero and tangential Hessian is 1/36 times the identity on b^⊥. Thus (4) is −1/36. Equivalently \bar f(x)=1−(5+x)/sqrt(26+10x) there, with direct derivative −1/36 at x=1. Rotations preserve the derivative value for every unit b. Uniform continuity of the ambient derivatives in (B,b,n), and the uniform O(sqrt(1−x²)) error above, permit choosing a fixed δ>0 small and fixed ρ>0 so that for all good parameters

    \bar f'(x) ≤ −1/72    for 1−ρ≤x<1.                 (5)

This slope concerns the true conditional function of the second candidate, with fixed other links. It does not claim a uniformly convex Wilson action or a global monotonicity of the residual for all radial x.

Let u=1−x. In the true vMF at κ'≥max(4,2/ρ), the two intervals u∈[1/(4κ'),1/(2κ')] and u∈[1/κ',3/(2κ')] each have probability ≥c>0 independent of κ': numerator lower using sqrt(u(2−u))≥sqrt(u), exponent e^−κ'u≥e^−3/2; denominator ≤Cκ'^−3/2. They both lie in the slope interval and are separated by at least 1/(2κ'). Thus the corresponding values of \bar f differ by at least c/κ'. The exact independent two-copy variance identity for this **one conditional radial law** gives Var(\bar f(x))≥c/κ'^2. Law of total variance with the angular coordinate therefore gives

    Var_{e'}(g)≥Var_{radial}(\bar f)≥c β^-2  on G.      (6)

Use κ'≤6β. This is a deterministic conditional lower bound on the actual parameter event, not an arbitrary-boundary variance hypothesis or a claim about conditional amplitudes outside G. Averaging under actual μ and its parameter event probability at least 1/2 yields

    ||(I−E_e') g||²₂ = Eμ Var_{e'}g ≥ c_1 β^-2.        (7)

The proof did not require independent first and second edge fluctuations; indeed g arose by the exact first conditional integration and the second link is now conditioned with its own genuine Wilson staples.

## 4. Genuine second local difference and residual gain

Use the explicit bounded local gauge-invariant function

    U_{e'}= E_e M_i(h)

obtained from the true compact one-link conditional integral, not from a shell projection. It is supported in the original staple stencil plus the fixed dependency halo of the first edge. Applying E_e' adds at most the fixed adjacent plaquette halo of the second edge. For every R containing the full two-update fixed halo (including short periodic saturations), both edges and their correctors lie inside Λ_R. No support cost grows with R. Let

    r_2 = E_e' r_1.

Exactly r_1=(I−E_e')U_{e'}+r_2, because U_{e'}−r_1 is the constant Eμ M. Together with the verified first corrector U_e=M this is a two-term explicit local sum F=(I−E_e)U_e+(I−E_e')U_{e'}+r_2. In particular each term is annihilated by conditioning on outside Λ_R by tower.

Apply the contraction I−E_e' to (2), using (7) and triangle:

    ||(I−E_e')r_1||₂
      ≥ (25 |h|²/(108β)) sqrt(c_1)/β − C_r |h|² β^-3
      ≥ c_2 |h|² β^-2

for β≥β_1(r) fixed, h=0 trivial. Orthogonality of E_e' gives the exact residual norm identity and bound

    ||r_2||² = ||r_1||² − ||(I−E_e')r_1||²
             ≤ ||r_1||² − c_2² h⁴ β^-4
             ≤ (1−η'_r)||r_1||²,

where η'_r∈(0,1) is fixed using the checked actual upper bound ||r_1||²≤Var M≤C_r h⁴β^-4. All constants independent of spatial periods, R beyond fixed halo, cutoff β beyond threshold and h in the stated interval. Thus the altered residual, rather than the original F, loses another strictly positive fraction under a different actual local update. This is a uniform second-step gain, not the idempotent repetition of E_e.

## 5. Scope and overlap

An independent v16 worker is pursuing a different neighboring-edge geometry/compact gradient-Hessian lower-variance approach for the same changed r_1. If accepted, count the substantive second-step fraction once; distinct proof geometry and radial angular-average argument are alternate validation, not sequential third/fourth updates. The r_2 expression is no longer the simple one-integration g of (2); higher residuals can have more complicated signed interactions, and no lower bound for their next innovation follows from (5)–(7). No uniform iteration over growing R or bound A_L(1+R/L)^−q established. No assumed global auxiliary gap, unknown outside-shell prediction, higher CT, physical-time gap or continuum result.
