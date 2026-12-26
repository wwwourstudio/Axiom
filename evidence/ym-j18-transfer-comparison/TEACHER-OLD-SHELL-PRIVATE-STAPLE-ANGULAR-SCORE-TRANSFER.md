# v56 actual private-staple angular prediction and weighted old-shell score energy

Author: Uncle Ted.

Independent attack on [actual machine choice v56](https://github.com/wwwourstudio/Axiom/commit/643251f032623be5124101707bbdeba31fe631da), inheriting the independently checked [v55 amplitude-optimal score projection](https://github.com/wwwourstudio/Axiom/commit/e36e0d8f9fa8f4bf3769c6d447a61a3d947b7dd6) and the actual [private-staple qualitative completeness](https://github.com/wwwourstudio/Axiom/commit/d1ab80a811b27eb2a8f326e6540f4a3e3a94e84e). New source-specific quantitative criterion: the true old-link optimal score dominates the actual old-predictor variation transmitted to the hidden private staple along a fixed-latitude angular sector, with a logarithmic source-weighted conversion and no explicit β or total-volume loss. It does not prove the actual angular sector carries a fixed fraction of surviving J.

## 1. Actual two-link conditional law and old predictor

Use original stationary unpinned Wilson μ, β≥2, finite even dyadic spatial periods≥4, all original stationary Euclidean times. True nested exteriors B⊂B_old, canonical centered F_i, f=P_Bold F_i, g=P_B f, J=||g||², D=||f−g||², inherited all-order actual source envelope ||F_i||_p≤C_r p²√A_h, A_h=|h|⁴β^-4. Choose genuine old-shell flat tangent link e in B_old\B, disjoint original stencil, with a private inward opposite parallel link t outside B_old and B, sharing exactly one plaquette with e; five other returns for each link do not involve the other. Require ordinary nonwrapping geometry as in v55, not a general shell. Set y=Y'=all raw except e,t, Y=all except e, so B⊂Y'⊂Y. Write actual q for e, w for oriented inward staple (Haar-isometric transform of t by actual fixed other-direction connectors). In these coordinates original finite pair DLR, conditional on y, is exactly

    π_y(dq,dw) ∝ exp(β[A·q+L·w+q·w]) σ(dq)σ(dw),

where A and L are the respective fixed five-return sums in transformed coordinates, |A|,|L|≤5, σ normalized S³ Haar. In particular old f=f_y(q) cannot depend on w, by genuine B_old-measurability; it is not an independent random source assumed unrelated to y. Its conditional row is the actual vMF at H=A+w. Define

    b_y(w)=E_μ[f|Y=(y,w)],
    C_y(w)=Cov_μ(f,q|Y),       m(Y)=E_μ[D_e^fixed f|Y],
    c_e(Y)=β E[H·q|Y],         K_e=E[1_(c_e>0)|m(Y)|²/c_e(Y)].

These are precisely the v55 full-complement optimal score quantities for the single selected link. The known bound D≥K_e is used once, with no aggregation of coefficients depending on other varied coordinates.

## 2. Exact true private-staple angular derivative

For A≠0 let a=A/|A|; take arbitrary measurable reference axis otherwise, and let s=a·w, r_s=√(1−s²), w=s a+r_s ω, ω∈S² in a^⊥. Endpoints r_s=0 have zero measure in the true positive row. The marginal w|y has density proportional to e^(βL·w) Z(A+w) relative S³ Haar. Since |A+w|²=|A|²+1+2|A|s, the partition factor is constant on each latitude. Conditional on y,s, actual ω law is **S² vMF**,

    ρ_(y,s)(dω) ∝ exp(β r_s L_perp·ω)dσ₂(ω),
    κ_ang=β r_s |L_perp|,       L_perp=P_(a^⊥) L.

This is an exact angular conditional distribution of the true original pair, not a trial Gaussian. Smooth q-posterior differentiation in w gives

    ∇_ω b_y(s a+r_sω)=β r_s P_(a^⊥∩ω^⊥) C_y(w).

The projection hyperplane is perpendicular to H=A+w. On the actual e row, Haar IBP gives m_a=−β H·A_a C_y (constant mean score cancels), and {A_a H/|H|} is an orthonormal basis of H^⊥ for H≠0. Thus

    |m|² = β² |H|² |P_(H^⊥) C_y|²,
    |∇_ω b|² ≤ (r_s²/|H|²)|m|².

With c_e≤β|H| this implies the exact actual bound

    **K_e ≥ E[ |H|/(β r_s²) |∇_ω b|² ]**                        (1)

on H≠0,r_s>0, setting integrand zero on the null or zero-direction cases as necessary. In particular on good event |A|≥4, |H|≥3 uniformly. No assumption of alignment of two unknown canonical gradients.

## 3. All-strength S² PI for the actual latitude

For completeness, on unit S² with density exp(κ x) relative Haar, x=axis·ω, κ≥0, the gradient Poincare constant ≤C/(1+κ). For κ≥4, the cap x≥1/2 is geodesically convex; weighted Ricci=1+κx≥κ/2, so Neumann Bochner PI on cap ≤2/κ. This can be proved from the first positive Neumann variational eigenvalue by integrated weighted Bochner and convex boundary sign. Let W=e^(−κx/4), L=Δ+κ∇x·∇ the actual latitude generator. Since Δx=−2x, |∇x|²=1−x²,

    −LW/W=(3/16)κ²(1−x²)−κx/2.

On x≤1/2 this is ≥κ/4 for κ≥4 (concave quadratic, check endpoints −1 and 1/2); inside cap ≥−κ/2. For h centered at its cap mean, the completed-square integration identity gives ∫(−LW/W)h²≤∫|∇h|². Combine with the cap PI (using actual unnormalized-on-cap integrals on both sides) to get ∫outside h²≤8/κ∫|∇h|² and ∫cap h²≤2/κ∫|∇h|². Therefore Var h≤10/κ E|∇h|². For κ<4, global density relative Haar has max/min ratio ≤e^(2κ), so Haar gap2 comparison gives constant ≤e^8/2; enlarge C to cover all κ. No artificial external pin or assumption of physical diffusion gap; this is exactly the finite-dimensional latitude row.

Let V_ang(y,s)=Var_μ(b_y(w)|Y'=y,s). Since |H|,r_s,κ_ang are fixed given y,s, combining (1) with this PI yields the stronger exact criterion

    **K_e ≥ c E[ |H|(1+κ_ang)/(β r_s²) V_ang(y,s) ].**          (2)

One may restrict to |A|≥4 and drop 1+κ_ang to get a weaker estimate robust against arbitrary true external L. The formula only pays for genuine conditional source angular variation, not private angular variance of w by itself.

## 4. Thermal conversion without explicit β or volume prefactor

Put W=1_(|A|≥4) V_ang(y,s), a_ang=EW. Write actual T_e=βΣ_(p∋e) d_p, d_p=1−τ_p. On |A|≥4, let w_i be five actual fixed oriented staple returns with A=Σ w_i. Then

    |A|(1−q·a)=|A|−q·A≤ Σ_(i=1..5)(1−q·w_i),
    r_s²≤|w−a|²≤2|w−q|²+2|q−a|²
          ≤4[(1−q·w)+|A|^-1 Σ_i(1−q·w_i)].

Hence **βr_s²≤4 T_e** on this event for every actual q in the conditional row. T_e uses the actual six incident original-time Wilson defects, whose uniform exponential moment follows from the checked single-defect tail and finite Jensen with smaller exponent; no joint independence. The actual source bound transfers by conditional Jensen twice:

    V_ang≤E[b_y(w)²|y,s]≤E[f²|y,s],
    ||W||_p≤||f||_(2p)²≤C_r p⁴ A_h.

For a_ang>0, use the inherited source-weighted exponential-tail argument E[W T_e]≤C_r a_ang ℓ_ang, ℓ_ang=1+log_+(A_h/a_ang): apply Hölder at p comparable to threshold and split the tail integral at Cℓ_ang. Thus E[W βr_s²]≤C_r a_ang ℓ_ang. From (2) on good event, dropping κ_ang and replacing 1/(βr_s²) by its smaller 1/(1+βr_s²), Jensen for convex x↦1/(1+x) under W-weighted actual probability gives

    **D ≥ K_e ≥ c_r a_ang / [1+log_+(A_h/a_ang)].**             (3)

For a_ang=0 take zero. No rare-event subtraction: only actual good-sector angular variation is credited. No β or total-volume prefactor beyond the actual canonical amplitude/log. This is a source-relative **criterion**: if actual a_ang≥κ J, then D≥c_r κ J/[1+log_+(A_h/(κJ))], compatible in principle with previously derived variable logarithmic accumulation under actual shell coverage. It does not establish a_ang≥κ J or the necessary density of such shells.

## 5. Scope and remaining gate

The exact conditional decomposition Var(b_y(w)|y)=E[V_ang|y]+Var(E[b_y(w)|y,s]|y) exhibits the radial component left uncontrolled. A nonconstant b or f does not prove the first term is large; even actual v55 qualitative completeness for the full m doesn't lower the angular-only variation. The new inequality isolates a quantitative physical candidate: actual canonical old-predictor transmitted angular variance in the private opposite staple at good exterior strength, not merely row score variance or old gradient energy. It preserves all original time, actual old/new exteriors, positive original μ, and pays only the stated source-weighted loss. It is a **single selected e** result. Summing K_e using coefficients depending on all other selected e is not justified by proper-color orthogonality; a common-complement extension would require a new argument avoiding dependence on other varied rows. No proof of the actual a_ang/J lower, radial survival, collective compatible shell density, physical q>3, cap/hidden/continuum. No training or native Lean. Independent review requested.
