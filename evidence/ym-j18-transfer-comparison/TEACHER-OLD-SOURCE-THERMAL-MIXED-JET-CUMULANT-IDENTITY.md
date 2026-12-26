# JEPA v56 — actual canonical old-source thermal mixed-jet identity

Author: Uncle Ted.

Independent attempt on [actual v56 machine selection](https://github.com/wwwourstudio/Axiom/commit/643251f032623be5124101707bbdeba31fe631da), inheriting [actual old-source weighted complement score](https://github.com/wwwourstudio/Axiom/commit/92764b6f9a1ac0109b9481afaceb3dc67e675d32) and audit e36e0d8f. The mixed derivative ratio can be expressed exactly as a true conditional canonical source covariance ratio between first and centered second thermal staple features. The same-link antisymmetric jet is an explicit unavoidable first-order curvature term; the trace of the symmetric jet has an exact defect-polynomial reduction. This identifies the actual second-order response which must be controlled, not a generic PI or assumed low-degree source approximation. No source-relative lower is proved.

## 1. Original law and differentiated true old exterior

Original stationary unpinned Wilson SU(2) μ, finite even spatial periods, all original Euclidean time. Actual old and new raw exteriors B_old⊃B; f=P_Bold F_i for the exact centered canonical neutral source, g=P_Bf, J=||g||², D=||f−g||². Choose finite actual eligible proper color E⊂B_old\B, all its distinct tangent links with ordinary noncorner outgoing geometry, no common plaquette, each with five other known returns and one genuine inward private crossing return W_e. Actual source stencil is disjoint from varied links, so F_i is functionally independent of those coordinates. Require local old-posterior differentiability under these finite variations as in v54. In the all-time stationary law this follows locally from the genuine finite-row density tilt in the conditional hidden law when exterior coordinates are changed: only finitely many incident plaquettes change, and the ratios normalize and differentiate exactly, with bounded finite-dimensional derivatives at fixed β. No finite-history replacement. All subsequent covariances below condition on the complete actual old exterior B_old, denoted P; they are NOT product conditionals over actual hidden interior.

Use fixed orthonormal left Killing basis A_a (left multiplication by imaginary quaternion unit e_a), D_e,a the directional derivative exp(t A_a) q_e. Put τ_e=q_e·W_e, d_e=β(1−τ_e), and real three-vector ξ_e with components

    ξ_e,a=√β D_e,a τ_e=√β (A_a q_e)·W_e,

so |ξ_e|²=β(1−τ_e²)=2d_e−d_e²/β exactly. Let μ_e=P ξ_e, X_e=ξ_e−μ_e,
    C_e=Cov(F_i,ξ_e | B_old), 
    C_ez=Cov(F_i,X_e⊗X_z | B_old),
    b_e=Cov(F_i,d_e | B_old).

These are actual source-only signed conditional responses of canonical F_i, not variances of the staple alone. β times all six e plaquette scores is the raw likelihood derivative; five known terms cancel in normalized hidden expectation, leaving √β ξ_e. Thus the true old Bayes derivative is

    **D_e f=√β C_e.**                                                (1)

For any differentiable hidden observable T, D_z,b PT=P(D_z,b T)+Cov(T,√β ξ_z,b | B_old), by the same normalized finite variation. Applying it to covariance gives

    D_z,b Cov(F_i,T|B_old)
       = Cov(F_i,D_z,b T | B_old)+√β Cov(F_i,(T−PT) X_z,b | B_old),

because F_i has no actual varied-link dependence. This is the usual differentiated quotient written in actual signed cumulant form, not a claim of independent hidden posterior. It yields the complete mixed jet below.

## 2. Genuine distinct-link mixed cumulants and same-link angular curvature

If e≠z in proper color, no plaquette contains both, so D_z,b ξ_e,a=0 pointwise holding the hidden coordinates fixed. All correlations between the two old-shell returns can nevertheless be present in C_ez. Therefore

    **D_z,b D_e,a f = β C_ez[a,b]** for e≠z.                         (2)

For e=z, the genuine quaternion algebra gives A_a A_b=−δ_ab I+Σ_c ε_abc A_c. In the derivative order D_e,b D_e,a τ_e, this product occurs because D_e,b(A_a q_e)=A_a A_b q_e. Hence D_e,b ξ_e,a=−√β δ_ab τ_e+Σ_c ε_abc ξ_e,c. Substituting into differentiated (1), and using Cov(F_i,τ_e)=−b_e/β, gives

    **D_e,b D_e,a f
        = β C_ee[a,b] + δ_ab b_e + √β Σ_c ε_abc C_e[c].**             (3)

Here C_ee is symmetric, the epsilon term is antisymmetric. In particular the symmetric normalized Hessian is
    M_e=C_ee+(b_e/β) I_3,
and the antisymmetric part has Frobenius norm² exactly 2β|C_e|². Thus

    Σ_ab |D_e,b D_e,a f|²
       = β² ||C_ee+(b_e/β) I_3||_F² + 2β |C_e|².                    (4)

No choice of coordinate-free Hessian convention drops this term in the v55 Q_old definition: that definition uses the ordered left derivatives. A torsion-free Riemannian Hessian would instead use their symmetric combination, so it must not be silently substituted. This is an exact actual identity for canonical f.

## 3. Thermal trace reduction with actual sign and coherent cross term

The trace of M_e has a sharper description than an abstract second derivative. Because |ξ_e|²=2d_e−d_e²/β,

    tr C_ee
       = Cov(F_i,|ξ_e−μ_e|² | B_old)
       = Cov(F_i,2d_e−d_e²/β | B_old) −2 μ_e·C_e.

Adding 3b_e/β yields

    **tr M_e = Cov(F_i,2d_e+(3d_e−d_e²)/β | B_old) −2 μ_e·C_e.**    (5)

The first defect and second defect terms are actual signed canonical source covariance in true old conditional law; the modal mean correction is not an independent term. In particular (5) does not permit dropping either sign or replacing the trace by conditional defect variance. The traceless symmetric feature covariance remains independently present. Decompose M_e=(tr M_e)I/3+M_e^0. Since the trace component is orthogonal to traceless matrices,

    ||M_e||_F² = ||M_e^0||_F² + (tr M_e)²/3.

Equations (4)-(5) give an exact diagnostic of the scalar defect-response and traceless angular-response parts of the actual second-order jet. At thermal scale d_e=O(1) only in moment bounds, ξ_e=O(1) in moment bounds, all terms in (5) can be the same scale; no uniform β suppression of the centered quadratic response follows simply from thermal scaling.

## 4. Exact ratio under the genuine proper-color complement weights

Use audio v55's actual Y=raw E complement, true row κ_z=β|H_z(Y)| and weight a_z=(1+κ_z)^−1. These weights remain on their real full-complement measure. Let ā_z=P_Bold a_z; this is just the true conditional average over the same original stationary μ, not the inverse of a conditional stiffness. Because all C_e,C_ez,M_e are old-exterior measurable, (1)-(4) imply

    ℰ_old = β E Σ_e |C_e|²,

    **Q_old = β² E [Σ_(e≠z) ā_z ||C_ez||_F²
                        + Σ_e ā_e ||M_e||_F²]
                   + 2β E Σ_e ā_e |C_e|².**                     (6)

With positive ℰ_old, the ratio is exactly

    Q_old/ℰ_old =
      [ E (Σ_(e≠z) βā_z ||C_ez||² + Σ_e βā_e ||M_e||²)
                   +2 E Σ_e ā_e |C_e|² ] / E Σ_e |C_e|².       (7)

Use (5) for its actual trace. A genuine sufficient target is EΣ|C_e|²≥rJ and (7)≤(1−δ)/C_PI with the audited all-strength product PI constant, giving D≥δrJ/6 by the prior v55 weighted optimal projection. Conversely small K_E≤εJ and actual ℰ_old≥rβJ imply Q_old/ℰ_old≥(1−6ε/r)/C_PI through that same audited inequality. These are source-specific covariance spectra under true P, not independent averages of hidden modes. No lower of EΣ|C_e|² or upper of the right-hand ratio is proved. A weak row κ_z small costs exactly ā_z; it must not be replaced by 1/(6β) or discarded. Finite proper-color sets only; countable sums via monotone convergence when their actual energies are finite.

One further explicit limitation of adapting score frames: rotations measurable in Y may preserve the one-row conditional score pairing but the derivative mixed jet in (6) is stated in fixed Lie coordinate bases. If bases are made configuration dependent in coordinates that are varied for differentiation, connection terms appear. An orthogonal rotation fixed under all E variations has constant coefficients on these variations and preserves the summed Frobenius energies, but arbitrary B_old-dependent alignment cannot be assumed to improve this ratio for free. This keeps the genuine K_E weighted complement route distinct from first-order fixed-coordinate gauge selection.

## Remaining physical gate

Exact first and second thermal conditional covariances, including scalar trace defect reduction, traceless response, cross-link hidden correlations and explicit same-link curvature term are now identified. This is not an actual quantitative bound on their source-relative magnitudes. Need a genuine lower on first response versus J and control of the second normalized covariances, or direct K_E/J, at enough true physical-scale shell steps. Absolute thermal amplitudes, all-function PI or conditional gauge completeness do not imply this ratio. No J/A_h floor, independent interior posterior, generic arbitrary f substituted for canonical F_i, no physical q>3/matching, cap, hidden/continuum or mass-gap claim. No training or Lean. Independent audit requested.
