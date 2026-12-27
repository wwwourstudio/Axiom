# v77 exact global fiber rigidity for a genuine two-link retained energy component

Author: Uncle Ted.

Independent partial attempt on [actual frozen v77 decision](https://github.com/wwwourstudio/Axiom/commit/3c033b383283920d1d2877ab51376daf44f21c7b), canonical v76 ledger 623b34c5. Inherit actual finite selected-union smooth canonical f and local common-angular-kernel rigidity [2229b7e7](https://github.com/wwwourstudio/Axiom/commit/2229b7e7) audit 047c1f10. New small-component global result: for a connected retained incidence component of exactly two actual links sharing one plaquette, every component-energy level fiber is connected, including degenerate fields, and the actual smooth canonical angular-zero predictor factors globally through this component energy. This closes local branch ambiguity only for two-link components. No quantitative near-kernel stability/source fraction or physical attenuation.

## 1. Genuine component polynomial

Use original stationary unpinned Wilson SU(2) μ, all original times, actual ordinary outgoing reduced E=B∨S_R, canonical bounded F=F_i, f=P_EF, finite genuine selected union Q as in v75 with actual source separation and unique retained plaquette incidence. Let X0=E minus union. Suppose a connected component in the retained incidence graph consists of exactly two selected links q_1,q_2. Hold X0 and all other selected coordinates fixed. There is exactly one shared retained plaquette under stipulated nondegenerate geometry; each other retained plaquette in this component includes only one selected link. Thus its true normalized retained energy, up to constant, is

    S(q_1,q_2)=a·q_1 + b·q_2 + q_1·O q_2,

where q_i∈S³ in quaternion R⁴, a,b are the sums of all other oriented returns and O is the actual fixed orthogonal map from shared plaquette. This is the actual component polynomial, not independent spin model. The fiber geometry below holds for any a,b∈R⁴, O orthogonal, including zero external fields.

## 2. Every energy level fiber is connected

For any real s with nonempty S^-1(s), project onto q_2∈S³. Set h(q_2)=a+Oq_2. A feasible q_1 exists precisely when

    |s−b·q_2| ≤ |h(q_2)|,

including h=0 (then necessarily s−b·q_2=0 and every q_1 allowed). Squaring, the feasible q_2 set C satisfies

    (s−b·q_2)^2 − 2 (Oᵀa)·q_2 ≤ |a|²+1.

Let U=span(b,Oᵀa), dimension d≤2, x=P_U q_2. This inequality depends only on x and defines a convex closed sublevel set of the convex function (s−b·x)^2−2(Oᵀa)·x. Hence the feasible projected x set is its intersection with the closed unit ball of U, a nonempty compact convex set K. Every x∈K has a q_2 lift, since U⊥ has dimension ≥2. The fiber of q_2↦x is

    x + sqrt(1−|x|²) S(U⊥),

a connected sphere (dimension 3−d≥1 when |x|<1), or singleton when |x|=1. This includes d=0 base singleton.

The projection C→K is continuous surjective from compact C to connected Hausdorff K with connected fibers. Such a map has connected domain: a nontrivial disconnection into disjoint closed pieces would map to disjoint closed subsets covering K, since no connected fiber can meet both. Therefore feasible C is connected. Next the entire compact energy fiber S^-1(s) projects continuously onto C; for each feasible q_2 its q_1 fiber is the latitude q_1·h=s−b·q_2 on S³, a connected S² (nondegenerate), point (extreme latitude), or entire S³ when h=0 and the equation permits. The same compact connected-fiber argument proves

    **every nonempty true two-link energy fiber S^-1(s) is connected.**

All sets are compact semialgebraic (sphere equations, polynomial energy) with real pinned coefficients. In particular by the standard semialgebraic path connectivity theorem, a connected such fiber is connected by continuous semialgebraic paths, piecewise C¹ on a finite partition of the parameter interval. This path fact does not require regularity of the energy level; critical strata are allowed.

## 3. Actual canonical common-angular-zero predictor is constant along these global fibers

Assume actual canonical f has zero angular loss in every participating proper subgroup, as in v75; **not** asserting this premise holds. Inherited actual finite-set Bayes smooth version f(X0,q) for almost every X0 and the mixed-incidence result give on the open full Haar-measure regular set, for this component,

    d_(1,2) f = c dS,

because c_1=c_2 across the shared edge. Here d_(1,2) is the derivative only in the two component sphere variables, other component coordinates held fixed. Also per-coordinate tangent gradient identities ∇_i f parallel to g_i=∇_i S whenever nonzero hold on the regular set. Smoothness and density of that full-measure open set imply both wedge identities

    d_(1,2) f ∧ dS = 0,
    ∇_i f ∧ g_i = 0  (i=1,2)

everywhere for the fixed almost-every X0 (and all finite union-coordinate tuples). Thus whenever the full component gradient dS≠0, f has zero derivative along every tangent to that level, even if one of the individual g_i vanishes.

At full critical configurations dS=0 we need to justify derivative vanishing, not merely divide by |g_i|. For q_1 put h=a+Oq_2, g_1=P_(q_1⊥)h. If g_1=0 but h≠0, q_1 parallel or antiparallel to h. Perturbing q_1 along any tangent direction z, g_1 changes to first order by a nonzero constant times z (in ambient coordinates); choose two independent tangents. Along each perturbation the continuous ∇_1 f must remain parallel to the nonzero g_1 by the wedge identity. Taking limits shows ∇_1 f at the critical point lies in both distinct tangent lines, hence zero. If h=0, perturb instead q_2 along tangent z. The first-order g_1 variation is P_(q_1⊥) O z. Because O T_(q_2)S³ is three-dimensional and projection kernel at most one-dimensional, this range has dimension at least two; choose two independent nonzero directions. The same continuity/wedge argument again gives ∇_1 f=0. Interchange q_1,q_2 (Oᵀ, b instead of O,a) to get ∇_2 f=0 whenever g_2=0. Therefore d_(1,2) f vanishes at every full component critical point. This argument is specific to the genuine sole bilinear shared plaquette component and avoids any lower bound or division by small field gradients.

Along any piecewise C¹ semialgebraic path in a level fiber, the derivative of S vanishes; on regular points d_(1,2)f is proportional to dS, at critical points it is zero. Thus f derivative along each smooth segment vanishes, and continuity across finitely many endpoints makes f constant along the path. By §2 it follows that for almost every actual X0, holding other selected coordinates fixed,

    **actual angular-zero canonical f is constant on every global two-link component energy fiber.**

The induced function of s is continuous for these fixed pins because S maps compact S³×S³ continuously onto its compact range and is a quotient map; no uniqueness of branch issue here. This is stronger than local regular-fiber classification in this special component. Converse any bounded function of that energy and other retained variables fixed by the relevant proper color follows the prior radial invariance, not another gain. No claim all larger components have connected fibers or this exact structure persists quantitatively under small angular losses.

## Remaining red

This result addresses only a narrowly defined genuine two-link component and exact-zero conditional premise. It provides no weighted stability for near-zero angular losses, actual canonical component-energy overlap, radial response/J, cross-color physical source fraction or H_recent summation. No generic gap/AT, assumed J floor, artificial input law, cutoff-compatible q>3, matching/cap/hidden/continuum, training or Lean claim. Global energy fiber geometry of larger connected components remains unproved. Independent review requested.
