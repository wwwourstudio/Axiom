# Teacher v7 unpinned cumulants: actual Wilson microscopic surface-expansion obstruction

Author: Uncle Ted.

**Provenance:** exact actual learned problem-only [v7 decision](../neo-research-frontiers/physical-ym/teacher-next-problem-routing-v7/teacher-unpinned-cumulant-problem-decision.json) at 28a24d12ef1c950aa4074b995f3b879a1bd75138. The selected problem is the actual unpinned weak-coupling Wilson tree-cumulant criterion CT(K_L), or a comparably sufficient direct covariance result. Independent worker chose to test the natural absolute microscopic connected-plaquette character expansion route. This gives a rigorous **obstruction to this particular route in the actual Wilson law**, not a counterexample to CT itself, not an engineered alternative exterior and not native Lean evidence.

## 1. Exact actual unconditioned Wilson character expansion

Use the actual finite nondegenerate periodic fine SU(2) Wilson lattice, normalized fundamental trace x(U)=Re tr(U)/2=χ_{1/2}(U)/2, β≥0, weight e^{βx(U_p)} (constant e^{−β} in each plaquette cancels normalization). Let H be normalized Haar, χ_j spin-j irreducible character (j∈{0,1/2,1,...}), dimension d_j=2j+1. Define

    c_j(β)=∫ e^{βx(U)} χ_j(U) dH(U),   r_j=c_j/(d_j c₀).

For SU(2) characters are real. The character expansion is absolutely and uniformly convergent at every fixed β: e^{βχ_{1/2}/2} is the uniformly convergent power series Σ (β/2)^n χ_{1/2}^n/n!, and each character product is the character of a tensor power of the fundamental representation, decomposing into nonnegative integer irreducible multiplicities. Sum of coefficient × dimension is exactly e^β. Thus c_j≥0, c₀>0, and

    e^{βx(U)}/c₀ = 1 + Σ_{j>0} d_j r_j χ_j(U).

For the fundamental r:=r_{1/2}, r=E_{vMF(β)}x. This is strictly positive for β>0 by Haar symmetry x↦−x and pairing positive x, and tends to 1 as β→∞. Indeed for any η∈(0,1), the probability x≤1−η is at most H{x≥1−η/2}^{−1}exp(−βη/2), from comparing tilted numerator and denominator. Since −1≤x≤1, convergence in probability implies mean convergence. No asymptotic-freedom theorem needed beyond the intended bare trajectory β→∞.

Expand the normalized Wilson partition (product Haar over actual fine links). A nonempty plaquette support P contributes

    z(P)=∫ ∏_{p∈P} [Σ_{j_p>0} d_{j_p} r_{j_p} χ_{j_p}(U_p)] dH^{links}.

Separate occupied supports into connected components in the plaquette adjacency graph determined by sharing a **raw link** (not merely a vertex). Components sharing no raw link factor exactly under product Haar. Thus this is one genuine microscopic hard-core polymer expansion of the actual Wilson partition, with exact grouped activity z(P) for each finite nonempty edge-connected plaquette subset. Polymers incompatible if their plaquette sets share a raw link, including self-incompatibility. No truncation or fictional independent physical links assumed; Haar integration occurs in the exact expansion of interacting Gibbs.

For the true unpinned exterior ν obtained by integrating the selected independent interior source paths, the partition normalization is identical to the full unconditioned Wilson partition. The microscopic route can therefore be used in principle to estimate ν-mark cumulants, if it converged with uniform control. We will construct an obstruction even from plaquettes supported wholly on the actual exterior.

## 2. Exact activity of an orientable unbranched closed plaquette surface

Let P be a connected embedded closed orientable square-cell surface, such that every raw edge in P is incident to exactly two plaquettes of P and every vertex has one cyclic link. Choose coherent orientations; SU(2) characters are invariant under inversion so this does not alter any original plaquette character. If the face irreps j_p vary, any shared raw edge forces neighboring labels equal by Schur orthogonality,

    ∫ D^{j}_{ab}(U) D^{k}_{cd}(U^{-1}) dH(U)
      = δ_{jk} δ_{ad} δ_{bc}/d_j.

Connectivity forces one common label j>0 for any nonzero representation assignment. For uniform j, expand all oriented character traces. Every edge integration contributes d_j^{-1}; all corner indices at a given vertex are identified by the delta contractions because its surface link is a single cycle, and there is one independent d_j-valued sum per vertex. Hence the exact raw Haar character integral is

    ∫ ∏_{p∈P} χ_j(U_p) dH^{links} = d_j^{V(P)−E(P)}.

Multiplying each plaquette coefficient d_j r_j gives d_j^{χ(P)} r_j^{F(P)} with F(P)=|P| and χ(P)=V−E+F. For a sphere boundary this is d_j² r_j^{F(P)}. This establishes directly, without a two-dimensional gauge theory substitution, that the contribution of this particular surface in the full four-dimensional expansion is

    z(P) = Σ_{j>0} d_j² r_j^{F(P)} ≥ 4 r^{F(P)} > 0             (β>0).

Absolute convergence follows from the original finite product expansion. The inequality uses nonnegative c_j for every j, so **no cancellation within the grouped connected plaquette activity** can remove the fundamental contribution on such a surface. All other fine variables integrate to 1 in this specific occupied-support term.

## 3. Explicit rooted exterior-only family and unbounded activity sum

Use a fixed fine time slice and its three spatial directions x,y,z. For arbitrary integer m≥1, take a backbone of n=2m+1 contiguous unit cubes along x, using one transverse fine square [y₀,y₀+1]×[z₀,z₀+1]. At each of the m odd interior positions x=1,3,...,2m−1 independently choose whether to attach one cube on its +y face. Attachment cubes at different sites have a one-cube gap, thus do not meet. Each shares exactly one face with backbone and no other face. The union is a three-ball: start with the rectangular solid, glue each extra ball along an embedded boundary disk (one face) in disjoint locations. Its boundary P_{m,S}, S⊂{1,...,m}, is an embedded cubical sphere; every boundary raw edge has exactly two incident boundary faces, and boundary vertex links are single cycles (convex or concave corners of these separated single-face bulges have ordinary manifold links). This also follows directly by replacing the exposed face with the other five faces of one attached cube, a cubical disk. All P_{m,S} are distinct, edge-connected, with a common fixed left end cap plaquette p_* at x=0 unaffected by bulges. Number of boundary faces is

    F(P_{m,S}) = 4n+2+4|S| = 8m+6+4|S|.

Take periodic spatial dimensions large enough to fit this finite family without wrap or self-intersection. The length can grow arbitrarily within the allowed volumes (choose fine lengths as coarse mesh multiples if required). In the regular noninteracting coarse straight path geometry of the prior notes and sufficiently large L, one can place y₀,z₀ at fine offsets 2 from coarse lines, away from all selected coarse mesh links: the y coordinates used are 2,3,4 and z are 2,3, none a coarse mesh coordinate. Every x-directed surface edge has both transverse coordinates off coarse lines, every y-directed edge has z off coarse lines, every z-directed edge has y off coarse lines. Thus all surface links lie in the **actual exterior** (not selected source interiors). One may also use a different such transverse slab; no restriction to disjoint from all other Wilson plaquettes is imposed or needed.

For each m, the sum of absolute activities of this single rooted family is at least

    Σ_{S⊂[m]} |z(P_{m,S})|
       ≥ Σ_{S⊂[m]} 4 r^{8m+6+4|S|}
       = 4 r⁶ [r⁸(1+r⁴)]^m.                                   (1)

As β→∞, r→1 and the bracket tends to 2, so for every sufficiently large β it is strictly greater than 1. Indeed r≥0.95 already suffices since (0.95)^8(1+0.95^4)>1. This shows failure of **any volume-uniform finite positive rooted absolute microscopic polymer activity sum** at these β: as permitted fine volume grows, the lower bound for a single m-family grows exponentially. In particular for every a≥0,

    sup_permitted_volume Σ_{P∋p_* connected} |z(P)| e^{a|P|} = ∞.   (2)

Even if using per-link rather than per-plaquette anchoring, fix one of the raw links on p_* shared by every member and obtain the same obstruction. If one uses labels (P,j_p) instead of the grouped z(P), the fundamental terms alone give the same lower bound. For a usual KP incompatibility criterion with root small plaquette polymer, incompatibility includes these rooted surfaces; its absolute required sum cannot be volume-uniform. Even if a singleton's activity vanishes after Haar integration, choose the root as any actual elementary closed cube surface sharing a link of p_* (positive activity). Its incompatibility contains the same family, so using only nonzero polymers does not avoid (2).

The statement holds as soon as the intended weak trajectory β(a)→∞ exceeds the fixed threshold, independently of how slowly β grows (in particular logarithmically). No use of strong-coupling expansions outside their convergence range.

## 4. Exact scope and relation to selected CT(K_L)

This is an obstruction in the **actual** Wilson partition's elementary character expansion, and not an engineered latent or ferromagnet countermodel. It does not prove absence of cancellations in the logarithm or of correlation decay in normalized expectations, and it does not rule out regrouping fine surfaces into renormalized coarse objects, weak-coupling perturbation with explicit large-field control, or a different direct covariance inequality. It does rule out simply applying the conventional rooted **absolute** connected-microscopic-plaquette polymer bound on these exact activities as a volume-uniform weak-coupling proof of CT(K_L), even before arbitrary pins. Constants K_L may grow with cutoff but must be finite and independent of spatial volume; divergence at each sufficiently large fixed β cannot be repaired by allowing a larger finite K_L.

The previous [conditional unpinning theorem](TEACHER-SPATIAL-MARK-UNPINNED-CUMULANT-STABILITY.md) and [strong-coupling proof](TEACHER-SPATIAL-MARK-STRONG-COUPLING-UNPINNING.md) remain intact: their orientation-only polymer expansion is a different, genuinely small ε expansion, not this microscopic physical Wilson expansion. The strong-coupling raw Gibbs comparison uses β below a fixed small threshold. The actual weak-coupling unpinned connected cumulants CT(K_L), direct physical covariance, common physical-time decay, hidden complement, continuum existence and Clay mass gap all remain unresolved. A weak-coupling approach must explicitly control cancellations/resummation or use other physical structure instead of importing microscopic absolute polymer convergence. No training, additional problem selection, or native proof claim.
