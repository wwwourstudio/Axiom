# v70 actual private-mate diagonal latent split

Author: Uncle Ted.

Distinct refinement of the shared v70 reciprocal latent estimate, using actual [matched pair parameter compression](https://github.com/wwwourstudio/Axiom/commit/c3a3afc), [v69 collective thermal covariance](https://github.com/wwwourstudio/Axiom/commit/094613a6b419e28a76cb5881158bde7c88f26435) and [v58 true all-row pair innovation](https://github.com/wwwourstudio/Axiom/commit/516c27ce). The shared reciprocal estimate is credited once; the following is a separate structural exact identity for actual local hidden parameter modes.

Use precisely the finite proper matched Q and W geometry, X⊂G⊂y⊂ξ, E=X∨Q, true anchored normalized vector Z=B_X^-1/2Y from v69 with block covariance B_X=E Cov(Y|ξ)|X, so E Cov(Z|ξ)|X=I. Here ξ=y∨W and G is actual pair marginal coefficient field. Write

    H_i=E[Z_i|ξ], H=column H_i,
    h_i=E[Z_i|y]=E[Z_i|G].

All coordinates depend on X only through thermal normalization and centering, and X⊂y. The pair law given y is product across actual disjoint pairs. In particular H_i is a function of y and its *own* w_i alone, not other private variables, because conditional q law given y,W is product of true pair posteriors. Under y the W_i marginals are genuinely product. Thus conditional covariance of H given y is exactly block diagonal. Let L_ξ=Cov(H|X), L_G=Cov(h|X), and

    Δ_i=E[Cov(H_i|y)|X] ≥0.

Then exact conditional total covariance proves

    **L_ξ = L_G + diag_i Δ_i.**                          (1)

All cross-row off-diagonal hidden covariance blocks of the q-only complement are **exactly** those already present in the compressed genuine two-vector-per-pair local field G; private mate fluctuations add only a positive diagonal-block covariance. No exterior independence assumed or inferred. This assertion is in B_X-whitened coordinates, where B_X is block diagonal; it is not an off-diagonal assertion after arbitrary full C whitening.

## Quantitative genuine diagonal correction

For each row and any deterministic direction v at fixed y, inherited actual all-row pair law gives

    Var(E[vᵀ Z_i|y,w_i]|y) ≤ ((1−ε_β)/ε_β) E[Var(vᵀ Z_i|y,w_i)|y],

where ε_β=(1+Cβ³)^−1 is the actual v58 single-pair innovation constant. The earlier stronger eligible |A|,|L|≥4 and β≥β0 row has ε=1/2, so this factor is 1 there. Both apply to our fixed y-dependent linear thermal test because X and hence Z-normalization are fixed in y. Interpreting the scalar directional inequality as matrix order, with T_i(y)=E[Cov(Z_i|ξ)|y], gives

    Cov(H_i|y) ≤ c_i(y) T_i(y),

c_i=1 on inherited strong rows, otherwise ≤Cβ³. Averaging given X and using E[T_i|X]=I_4 gives

    0≤Δ_i≤Cβ³ I_4,
    Δ_i ≤ I_4+Cβ³ E[1_weak T_i(y)|X].                    (2)

The latter is a bound by an actual weighted weak-row covariance, not unweighted weak-row count. The strong threshold depends on y, and no assumption all rows simultaneously strong under X is made. If all rows are strong almost surely conditional on a specific X history, then each Δ_i≤I_4 there; this is only conditional. Since the inherited εβ and normalization are shared with the older pair theorem, no additional serial source dissipation is claimed from (2).

Consequently

    L_G ≤ L_ξ ≤ L_G + Cβ³ I

with true norm constants independent of N. Ordered eigenvalues obey λ_j(L_G)≤λ_j(L_ξ)≤λ_j(L_G)+Cβ³ by the variational min-max principle. No individual projector or eigenvector comparison, no claim the threshold shift is small at weak coupling. In particular large off-diagonal coherent hidden response cannot be eliminated merely by exposing/removing the private mate variable; its covariance is already present in the actual compressed G parameters. Under the additional actual weighted weak-row correction bound (2), a sharper shift would follow, but that correction/source alignment is not measured here.

For true canonical v=P_G F, m=Cov(v,Z|X)=Cov(v,h|X)=Cov(v,H|X), and m has no component covariance with H−h (conditional G⊂y). Thus the new diagonal block correction Δ contributes no direct signed covariance with the actual effective source; it affects the numerical eigenmode split and can dilute the inverse metric. This is why estimating genuine G covariance can be more relevant than all-hidden covariance, without treating private mate exposure as another independent source gain. The shared reciprocal budget mᵀL_G†m≤A+H_eff applies as already recorded, no new inverse theorem credited here.

Actual canonical low-mode overlap, G coherent off-diagonal spectral/source control, source-weighted weak row correction, favorable history mass, U/J and true physical radius/time rates remain red. No training, Lean, generic gap or physical mass-gap claim. Independent audit requested.