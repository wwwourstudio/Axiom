# v76 actual explicit canonical radial analytic-continuation modulus (severe finite-regulator constants)

Author: Uncle Ted.

Independent attack on [actual frozen v76 decision](https://github.com/wwwourstudio/Axiom/commit/171541d9da5b64da4bc80b656b3c352280266314), canonical v75 ledger 0e2c8eb4. Inherit [actual analytic radial-source exclusion](https://github.com/wwwourstudio/Axiom/commit/a9837aa8) audit d02f5984 and [true y good-centered source tensor](https://github.com/wwwourstudio/Axiom/commit/537b22f0) audit 1f55cf3d. New explicit conditional quantitative modulus using polynomial extrapolation from the actual good radial box; together with the existing general angular comparison yields a singleton joint-kernel modulus. The constants are very severe in β,N and desired precision; no cutoff-compatible source fraction or physical attenuation claimed.

## 1. Actual density and analytic numerator

Use exactly the actual finite compatible ordinary flat opposite-mate group of v75, N≥1, original μ alltime, X=E minus Q, y full pair complement, η full complement of private W alone (contains X and F), bounded F=F_i with M_F=||F||∞. Restrict to strong X histories all |A_i|≥4 (no asserted frequency), with X-known radial directions a_i and T_i. Actual radial input ζ=(T_iw_i·a_i), v=P_(X,ζ)F. True product W|η vMF fields H_i with norms≤6; actual radial densities equal c_lat sqrt(1−t_i²) d_i(t_i), with

    d_i(z)=exp(β l_i z) Z₂(β k_i sqrt(1−z²))/Z₃(β|H_i|),
    |l_i|, k_i≤6.

Because Z₂ is even entire with coefficients bounded by (2m)!^-1, complex factor Z₂(β k_i sqrt(1−z²)) means the entire series in 1−z². For any radius r≥2, |d_i(z)|≤exp(6β(1+2r)) when |z|≤r, using |sqrt(1−z²)|≤1+r in the even series, denominator≥1. At real t∈[-1,1], each d_i between exp(-12β) and exp(12β) because it is the angular average of the true normalized one-link vMF density relative Haar, action oscillation≤12β. Let

    D(z)=∏_i d_i(z_i), B_X(z)=E[D(z)|X], N_X(z)=E[F D(z)|X].

As proved in v75, true conditional η|X integrating these entire factors gives entire B_X,N_X with compact bounds, and v_X(t)=N_X(t)/B_X(t) is the actual canonical latent function on real open cube. For real t, e^-12βN≤B_X(t)≤e^12βN. All bounds are at fixed β,N, no uniform cutoff claim.

Fix deterministic admissible L≥1, L²≤c0β, and δ=min(1/4,L²/(2β))>0. Box K=[1−2δ,1−δ]^N lies strictly within radial good input region C=all C_i (boundaries irrelevant). Given actual y with this X, true private pair marginal ζ|y product; each radial density relative normalized latitude measure lies between e^-12β and e^12β by mixing genuine one-link w rows with q retained before marginalization. On K, sqrt(1−t_i²)≥√δ, so conditional ζ|y has density relative uniform probability on K at least

    d_box = exp(-12βN)(c δ^(3/2))^N

for a universal c>0 (normalized latitude constant absorbed).

Let c_y=E[v|y,C] (well-defined positive good input probability at every actual such y), and G_y=E[Var(v|y,Bmask)|y], the entire genuine good-centered variance integrated over Bmask. On all-good C, Bmask only sentinels, hence G_y≥∫_C |v−c_y|² dμ(ζ|y). In particular

    ||v_X−c_y||_(L²(unif K)) ≤ d_box^(-1/2) √G_y.

No input factorization given X, no assumed good history mass. Define actual entire numerator H_y(z)=N_X(z)−c_y B_X(z), with |c_y|≤M_F. Then

    ||H_y||_(L²(unif K)) ≤ e^(12βN) d_box^(-1/2) √G_y
                         =: D_* √G_y,
    sup_(|z_i|≤r) |H_y(z)| ≤ M_r:=2 M_F exp(6βN(1+2r)).

These hold uniformly over the actual conditional y; only c_y varies. No artificial pinned distribution.

## 2. Explicit elementary polynomial extrapolation

For any real or complex polynomial P of total degree≤n in N variables let K_n=(n+1)^(N/2)(C_*/δ)^n where C_* is a sufficiently large absolute constant (e.g. 32). Then

    sup_([-1,1]^N) |P| ≤ K_n ||P||_(L²(unif K)).            (1)

Proof: use tensor Legendre orthonormal polynomials on each interval of K, with affine coordinate x=(t−midpoint)/(δ/2). On full [-1,1], |x|≤4/δ. Standard recurrence P_(l+1)=((2l+1)/(l+1))x P_l−l/(l+1)P_(l−1) yields |P_l(x)|≤(2|x|+1)^l by induction; normalized uniform-interval multiplier √(2l+1)≤2^l for l≥1 (degree zero one). Thus each product element of total index length≤n has sup ≤(C_*/δ)^n. At most (n+1)^N indices occur in the total-degree expansion; Cauchy and orthonormality prove (1).

Take total-degree n Taylor polynomial P_{y,n} of entire H_y at zero. Cauchy on complex polydisc radius r>2 bounds absolute coefficient of multiindex j by M_r r^(-|j|). Since number of nonnegative length-N multiindices total degree m is binom(m+N−1,N−1)≤2^(m+N), on real full cube

    ||H_y−P_{y,n}||∞ ≤ ε_n :=
          2^N M_r (2/r)^(n+1)/(1−2/r).

No dependence on particular y in ε_n. Triangle on K and (1) then give

    sup |H_y| ≤ K_n D_* √G_y + (K_n+1) ε_n.

Choose e.g. r=8 C_*/δ; for fixed β,N,δ we have K_n ε_n→0 as n→∞, because exponential (C_*/δ)^n(2/r)^n=4^-n dominates polynomial (n+1)^(N/2). M_r may be enormous. Thus the inequality has an explicit arbitrary-accuracy but expensive continuation modulus, not just qualitative identity theorem.

## 3. Actual conditional source variance and singleton joint kernel

Divide by B_X(t)≥e^-12βN to obtain for each actual y

    sup_(t in open cube) |v_X(t)−c_y|
       ≤ e^(12βN) [K_n D_* √G_y + (K_n+1)ε_n].

For fixed X,y, c_y is a constant with respect to the actual ζ|X law; variance infimum bounds √Var(v|X) by this supremum. The same left side for every y and Minkowski after averaging y|X yield

    **√Var(v|X) ≤ C_n √V_good(X) + E_n,**
    C_n = e^(12βN) K_n D_*,
    E_n = e^(12βN)(K_n+1)ε_n,
    V_good(X)=E G_y|X.                                     (2)

All constants explicit, deterministic given β,N,L,M_F. E_n→0 at fixed regulator but C_n grows drastically. No assumed source norm/J lower, no implicit uniform constant, no arbitrary new source test. For actual radial output f_rad=P_(X,S)v, true contraction gives Var(f_rad|X)≤Var(v|X); this follows from the genuine radial channel.

In singleton N=1 scope also use the independently audited general angular comparison 2bcb8f39/46579c08, on these strong histories:

    A_ang(X)≥c_ang e^-36β E Var(f|X,q·A)|X.

Here q·A and S equivalent given X, so actual conditional variance decomposition A_X=Var(f_rad|X)+E Var(f|X,S)|X yields

    **A_X ≤ [C_n √V_good(X)+E_n]^2
                  + c_ang^-1 e^(36β) A_ang(X).**           (3)

This gives an explicit actual joint angular/radial *upper on old source variance* in terms of the two actual innovation quantities and a controllable absolute remainder, for one selected genuine strong row. For finite group, only radial modulus (2) is claimed; no sum of individual angular comparisons or common source fraction. On weak X nothing asserted. One could integrate (3) over strong histories, paying the same constants and actual absolute error; to turn it into a J-relative lower would require actual A_X/J and n chosen relative actual J, plus cutoff-compatible constants. Neither is established.

## Remaining red

The finite-regulator modulus quantitatively refines v75 qualitative analytic exclusion, but constants have severe β,N,δ and accuracy growth. It does not supply the requested physical cutoff-compatible rate. No actual source-weighted strong-history fraction, A_X/J, collective nonradial remainder or component-energy response proved. No new gap/AT, independent hidden law, source/J floor or numerical evidence. Original alltime and physical q>3 matching/cap/hidden/continuum separately red. No training or Lean. Independent review requested.
