# v78 actual two-link energy-fiber function variance bound with thermal trim

Author: Uncle Ted.

Independent attack on [frozen actual v78 selection](https://github.com/wwwourstudio/Axiom/commit/2c3d45adf61613602b5297529db1545d7d5c230c), canonical v77 ledger c969d0e9. Inherit [actual two-link energy fiber geometry](https://github.com/wwwourstudio/Axiom/commit/f147c003e4782ab7cd39cd8f60278e7ec3fab2ed) (audit e20d12fe), [actual component gradient-span estimate](https://github.com/wwwourstudio/Axiom/commit/0d842b75501fc34208eff15131730d0d8bac2437), actual thermal source moments and genuine DLR. Independent coarea approach corroborated by audio and logical workers; shared mechanism counted once. Audio identified sharper base exponent, reflected below. New result: a quantitative *function-level* conditional variance approximation by actual energy on a genuine two-link component. On a compact regular portion of its true energy fiber, an explicit Haar-coordinate conditional variance estimate is derived, then compared to actual finite-pair Wilson marginal and trimmed by actual source L4/thermal probabilities. No assumed all-fiber PI, no global graph fiber geometry, no source/J or physical attenuation claimed. Constants severe in β.

## 1. True conditional two-link component and good fiber geometry

Original stationary unpinned Wilson SU(2) μ, β≥2, all original time, actual eligible finite old selected union, true connected component exactly two selected old q1,q2 sharing unique retained plaquette, canonical bounded F=F_i disjoint selected stencil, f=P_EF,g=P_BF,J,D. Let X_r=E minus {q1,q2} (retained other selected components included). At fixed X_r, component retained energy up to constant is the genuine polynomial

    S=a·q1+b·q2+q1·O q2,     q1,q2∈S³,

where a,b sum the other four retained oriented unit returns of each link, |a|,|b|≤4, and shared orientation O orthogonal, fixed X_r. This is exactly the v77 two-link model under its actual incidence; not arbitrary independent spins.

Actual Qpair conditional on all other raw links has finite Wilson exponential density involving at most 12 incident plaquettes, hence normalized density wrt product S³ Haar between e^(-Cβ) and e^(Cβ) uniformly pins. Integrating outside E at fixed X_r retains those bounds for true conditional q1,q2 given X_r. No product assumption. Actual canonical f smooth in these q variables by verified finite conditional Bayes and F outside pair; derivative L4 envelope available. Write Y=σ(X_r,S) actual component energy retained field. Let ℐ=E min_c Σ_(i=1,2)|∇_if−c∇_iS|², actual component gradient distance from v77.

Restrict first to strong external pins |a|≥3. Then h(q2)=a+Oq2, H=|h|∈[2,5], n=h/H. Fix level S=s. Let U=span(b,Oᵀa), dim d≤2, x=P_U q2 and write

    H²=|a|²+1+2(Oᵀa)·x,
    D(x)=H²−(s−b·x)².

D is concave quadratic. At a feasible x, q2=x+√(1−|x|²)ω with ω unit sphere in U⊥. q1 lies in latitude τ=(s−b·x)/H, q1=τ n+ρ η, ρ=√(1−τ²), η∈S² unit in n⊥. Fix deterministic 0<δ≤1/2 and take regular compact projected domain

    K_δ={x∈U : |x|²≤1−δ, D(x)≥δ}.

It is convex (intersection of convex ball and concave superlevel), diameter≤2. If empty or lower-dimensional with zero conditional mass simply omit those good-fiber averages. d=0 base singleton interpreted with no x variance. On K_δ both angular radii bounded below: √(1−|x|²)≥√δ, ρ=√D/H≥√δ/5. In particular ∇_1 S≠0 with squared norm D, and the entire fiber regular there.

## 2. Actual conditional Haar energy coordinates and bounded good-region PI

Use *reference* product Haar of two actual q variables merely for comparison. Given q2, S under Haar q1 has density c sqrt(1−τ²)/H=c sqrt(D)/H² on feasible interval, and η Haar uniform on unit sphere in n⊥. Haar q2 projection onto d-dimensional U has density proportional (1−|x|²)^((2−d)/2), ω conditional uniform sphere in U⊥. Since H,D depend only x, disintegrating by energy level gives reference conditional law on K_δ:
- x density proportional

    w(x)=(1−|x|²)^((2−d)/2) sqrt(D(x))/H²,

- conditional ω uniform in U⊥ sphere, conditional η uniform in n(q2)⊥ sphere.

These are exact reference disintegrations; actual Wilson law will be restored below. For d=1 or 2, on K_δ, w between c δ^((3−d)/2) and C, since H bounded and D≤25. Hence normalized x density relative uniform on convex K_δ has bounded oscillation ratio ≤C δ^-1 (rank two improves to δ^-1/2). In d=0 there is no base variance. For uniform on K_δ a direct elementary variance inequality is sufficient: for independent uniform x,y, fundamental theorem along their segment and Cauchy,

    |m(x)−m(y)|²≤diam(K_δ)²∫_0¹ |∇m((1−t)x+ty)|²dt.

For t≤1/2 fix y, change x to z=(1−t)x+ty in subset of K_δ with Jacobian (1−t)^d≥2^-d; for t≥1/2 instead fix x. Integrating divided by uniform volume gives uniform variance≤C average squared gradient (d≤2 and diameter≤2), with no dependence on thin convex shape. For differentiable m on interior extends by usual integration or continuity to boundary; lower-dimensional zero-mass case omitted. Comparing weights yields

    Var_w(m) ≤ C δ^-1 E_w |∇m|².                      (1)

Indeed variance infimum and energy comparison multiply the density extrema ratio, not a claimed unknown fiber PI.

For conditional angular spheres use their usual uniform sphere variance ≤ C mean squared unit-sphere gradient (dimensions at least one; Laplace-Beltrami first eigenvalue d_sphere). The following lift derivatives relate this to true energy-tangent differential:

- At fixed q2, η angular derivative gives pair tangent direction (ρ η′,0) preserving S, norm ≤|η′|.
- At varying q2 along smooth path in K_δ fibers, h′=O q2′, |n′|≤C|q2′|, |H′|≤|q2′|. Since |τ|≤1, |b|≤4,H≥2, derivative of τ satisfies |τ′|≤C|q2′|; |ρ′|≤Cδ^-1/2 |q2′|. Transport unit η⊥n along the path by η′=−n (n′·η), a length/inner-product preserving orthogonal connection between the changing perpendicular spheres. It preserves uniform sphere distribution, |η′|≤|n′|. Thus q1′ from q1=τ n+ρ η has norm≤Cδ^-1/2 |q2′|. The pair lift preserves S exactly and its tangent norm≤Cδ^-1/2 |q2′|. This is a pathwise local transport for differentiating angular means, not a globally fixed frame or holonomy assumption.
- For ω variation at fixed x, |q2′|≤|ω′|. For x variation with ω fixed, q2′=x′−(x·x′)/√(1−|x|²) ω, hence |q2′|≤Cδ^-1/2 |x′|. Consequently full energy-tangent lifts have norm bounded Cδ^-1/2 for unit ω derivatives and Cδ^-1 for unit x derivatives.

On the regular fiber write ∇_fib f for orthogonal projection of pair gradient onto ker dS in product Riemannian sphere tangent space. Its squared norm equals pointwise min_c Σ_i |∇_if−c∇_iS|². Any tangent lift derivative of f bounded by lift norm times |∇_fib f|. Differentiate conditional mean over η along the described transport (uniform measure preserved); Jensen bounds its squared derivative by corresponding mean of squared lift derivatives. Then differentiate over ω with fixed x similarly (no need globally choose η frames). For x-direction derivatives of the double angular mean use the x lift. Smoothness on regular region, bounded derivative lift for fixed δ, and compactness justify these differentiations under finite sphere integrals.

Apply exact variance decomposition in this reference conditional law: first η variance, then ω variance of η mean, then x variance of double angular mean. The sphere inequalities and (1) respectively give bounds C, Cδ^-1, Cδ^-1×δ^-2 times the reference averaged |∇_fib f|². Thus

    **Var_Haar(f|X_r,S,good K_δ)
           ≤ C δ^-3 E_Haar[|∇_fib f|²|X_r,S,good K_δ].** (2)

This derives a good-region actual geometry fiber variance inequality from explicit coordinates, not an all-level or all-field PI. When d=0 discard base gradient term. At endpoint/critical s where good region lacks probability no conditional inequality needed. Energy-level disintegration holds almost everywhere in actual s by density equivalence, not claim a prescribed conditioning singleton with unspecified version.

## 3. Restore true Wilson conditional measures and true source-weighted trim

At each X_r, true conditional q-pair density p wrt product Haar bounded between e^(-Cβ),e^(Cβ) as above. Therefore on each energy level and good subset the normalized true conditional distribution has density proportional p wrt reference conditional law, extrema ratio ≤e^(Cβ), as follows by disintegrating the same density along S. Variance infimum and gradient integral conversion multiply this ratio; (2) becomes

    Var_μ(f|Y,good) ≤ C e^(Cβ) δ^-3
                            E_μ[|∇_fib f|²|Y,good].     (3)

Good event includes |a|≥3 and x∈K_δ. This comparison is severe β but independent of unselected total volume and no conditional independence of original pair marginal asserted.

Its actual complement probability has explicit thermal/small-ball bound. Weak external |a|<3 entails sum of four actual retained defects 4−q1·a>1, giving ≤C e^-cβ under genuine stationary thermal tails. For |a|≥3, conditioning all raw except q2 fixes U; actual one-link q2 vMF peak≤Cβ^1.5 relative Haar (as in v77). Haar strip |P_U q2|²>1−δ has probability≤Cδ for d≤2 from projection density above (d=0 zero). Thus actual probability≤Cβ^1.5δ. Also D=H²−(q1·h)² on actual energy, with H≥2; D<δ means q1 lies near ±n in two Haar caps radius C√δ, Haar mass≤Cδ^1.5. Condition actual q1 on all other raw, n fixed, true peak≤Cβ^1.5 gives actual probability≤Cβ^1.5δ^1.5. Together

    **Pr(good^c) ≤ p_δ=min(1,C[e^-cβ+β^1.5δ]).**          (4)

No need uniform conditional probability given actual energy or independence of these events.

To obtain full true conditional variance, let p(Y)=Pr(good|Y). On p≥1/2 choose actual good conditional mean c(Y)=E[f|Y,good] as constant competitor. Then

    Var(f|Y) ≤ p Var(f|Y,good)+ E[(f−c)^2 1_bad|Y].

Bad term averaged ≤2E[f²1_bad]+2E[c(Y)²(1−p)1_(p≥1/2)]. Actual conditional Jensen bounds c²≤2 E[f²|Y] on those histories; Cauchy gives second ≤C||f||₄² sqrt(Pr(bad)) as 0≤1−p≤1 and E(1−p)=Pr(bad). On p<1/2 use Var(f|Y)≤E[f²|Y]; probability of such histories≤2Pr(bad), again Cauchy. Genuine canonical L4 via projection gives ||f||₄²≤C_r A_h. Integrating (3) weighted p on good histories and using that good tangent gradient norm squared is actual pointwise minimum defining ℐ yields

    **||f−P_Y f||₂² = E Var(f|Y)
        ≤ C e^(Cβ) δ^-3 ℐ
                + C_r A_h sqrt(min(1,C[e^-cβ+β^1.5δ])).**     (5)

All terms actual canonical f and true law. This is a quantitative function-level approximation by actual component energy Y, not merely gradient alignment or exact zero-kernel assertion. One can insert the v77 explicit component gradient-span upper (one shared mechanism, no added independent loss). Choosing δ trades true source trim against true tangent error; no assumed lower on J or A_h/J. The severe e^(Cβ) comparison and δ^-3 amplification remain explicit.

## Remaining red

Only a true two-link component, with other old coordinates retained in X_r and actual thermal/regular region trim; no extension to general graph or all-fiber PI. Need actual canonical component-energy response/attenuation and source mass relative J; (5) does not bound the projected energy-only part or establish admissible cutoff/physical cumulative rate. Actual weak-tail trim may still be too large relative J. No cross-color/current/recent double counting, generic gap/AT, artificial independence, training or Lean. Separate root Dojo Lean work untouched. Physical q>3 matching/cap/hidden/continuum and mass gap remain unresolved. Independent review requested.
