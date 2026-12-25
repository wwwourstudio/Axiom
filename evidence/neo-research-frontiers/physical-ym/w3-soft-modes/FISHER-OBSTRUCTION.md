# W3: averaged Fisher plus near-Haar conditional control does not suffice
Author: Uncle Ted.

## Exact hypothesis being tested

The actual straight-path coarse Wilson marginal derivative work derives, for product constant left-invariant directions X on selected disjoint coarse links, a bound of the form E Var(DS|V)+E(D log Z)^2 <= C β/L ||X||². A stronger weighted form E[g² Var(DS|V)] <= C β/L ||X||² E[g²]+E[(Dg)^2] follows by integration by parts. The bound remains uniform when the exterior coarse variables are fixed. Actual local one-link conditional log density oscillation is O(β/L), and fixed-size blocks have comparable Haar densities. Here we test whether just these forms of information imply variance factorization (W3) uniformly. They do not. The following exact countermodel is NOT a Wilson field or a counterexample to the mass gap.

## Smooth compact-group countermodel

Let G be a nontrivial compact connected semisimple group with normalized Haar h and bi-invariant Riemannian metric. Choose a nonconstant real smooth class function φ, center and scale it so ∫φ dh=0, ||φ||∞<=1 and σ²=∫φ² dh>0. Write 0<ε<=1/2. For a hidden sign S=±1 with equal probabilities, conditional on S take N independent G variables with density 1+Sεφ relative to h. The exact joint coarse density is

q_N(x)= 1/2 p_+(x)+1/2 p_-(x),
p_s(x)= ∏_{i=1}^N(1+sεφ(x_i)).

All densities are smooth, strictly positive, normalized, and invariant under independent coordinate conjugations. Fix arbitrary exterior E and its values x_E. The conditional density on B=Eᶜ is exactly

q_B(x_B | x_E)= ∑_{s=±1} w_s(x_E) ∏_{i∈B}(1+sεφ(x_i)),
w_s(x_E)= ∏_{i∈E}(1+sεφ(x_i)) /
          [ ∏_{i∈E}(1+εφ(x_i)) + ∏_{i∈E}(1−εφ(x_i)) ].

The denominator is strictly positive; weights sum to one and are constant under derivatives on B. Therefore for any size M=|B|,
(1−ε)^M <= q_B <= (1+ε)^M.
For fixed M this gives genuine local Haar Poincare / AT comparison: the reference product Haar Poincare constant C_G is independent of M by product tensorization; comparison of variance infima and gradient integrals yields C_P(q_B) <= ((1+ε)/(1−ε))^M C_G, uniformly in all exterior values and N. The analogous product block residual comparison also holds. No bounded total-volume density assumption is made.

## Actual shape of Fisher and weighted inequalities reproduced

Take D=∑_{i∈B} D_{X_i}, a constant product left-invariant vector field, ||X||²=∑_i||X_i||². Compactness and smoothness give K_1,K_2 finite with |D_{X_i}φ|<=K_1||X_i|| and |D_{X_i}²φ|<=K_2||X_i||². Along any such D,

D² log p_s = ∑_i [sε D_{X_i}²φ/(1+sεφ)
                  − ε²(D_{X_i}φ)²/(1+sεφ)²]
            >= −(2K_2+2K_1²) ε ||X||².

Write c=2K_2+2K_1², F=log q_B, L_s=log p_s for the B variables, and posterior weights t_s=w_s p_s/q_B. Exact differentiation gives

D F= E_t[D L_s],
D² F= E_t[D² L_s]+Var_t(D L_s).

This is precisely a mixture score identity with nonnegative latent variance. Thus V=Var_t(DL_s) <= D²F+cε||X||². Integrals below are with respect to q_B h^B. Haar integration by parts for the divergence-free constant left-invariant field shows

E[D²F] = −E[(DF)²],
E[V]+ E[(DF)²] <= cε||X||².

For any real smooth g,

E[g² D²F] = −2 E[g(Dg)(DF)] − E[g²(DF)²]
           = E[(Dg)²] − E[(Dg+g DF)²]
           <= E[(Dg)²].

Consequently

E[g² V] <= cε||X||² E[g²]+E[(Dg)²].

The same formulas and constants hold for every fixed exterior because w_s is constant along D and depends only on exterior values. This directly reproduces the form of the actual averaged score/Fisher and weighted estimates, with cε in place of Cβ/L. Even a pointwise lower log-Hessian bound D²F>=−cε||X||² holds. It supplies no uniform **upper** log-Hessian bound, because the posterior score variance can align many coordinate directions.

## Global failure with single-site or a bounded number of macroblocks

For f=∑_i φ(x_i), one-site marginal is exactly Haar. Conditional on S, each coordinate mean is S εσ². Therefore Ef=0,

Var(f)= N σ²+N(N−1) ε² σ^4.

For single-site exteriors, Var(f|x_{-i})=Var(φ(x_i)|x_{-i})<=||φ||∞²<=1. Thus sum of the N residuals <=N, and any single-site AT constant >=σ²+(N−1)ε²σ^4.

More importantly, even **two** bounded-count collective macroblocks fail. Take N even, split into B, E with m=k=N/2. Given S and x_E, f_B=∑_{i∈B} φ(x_i) has mean mSεσ² and variance <=m. Total variance conditioned on exterior x_E gives

E Var(f|x_E) <= m + m² ε²σ^4 E Var(S|x_E).

Estimate S by sign(∑_{i∈E} φ(x_i)); choose either sign for ties. Conditional on S its sum has mean kSεσ² and variance <=k. Chebyshev gives classification error <=1/(k ε²σ^4) (an upper bound valid even when >1). Conditional expectation minimizes mean squared error, hence
E Var(S|x_E) <= E[(S−sign(sum_E φ))²] <= 4/(k ε²σ^4).
Therefore E Var(f|x_E) <= m+4m²/k=5m. Swapping blocks gives the other bound 5k. Their sum is <=5N, so the required two-block AT constant obeys

C_AT >= [σ²+(N−1)ε²σ^4]/5.

This rules out a uniform two-block bound from the stated derivative/near-Haar hypotheses. Even letting ε=ε(a)→0 as β(a)/L does not help if volume N(a) is unrestricted and Nε²→∞. The same test also obstructs a global gradient-energy Poincare inequality inferred only from these hypotheses: ∫||∇f||² dν=N∫||∇φ||² dh by exact Haar one-site marginals, while Var(f) has the additional quadratic term in N.

## Physical consequence and exact next input

The countermodel shares a hidden global sign; it is deliberately not a local Wilson action. It demonstrates why positivity/near-Haar individual conditionals, fixed-size product comparisons, and constant-direction exterior-fixed averaged Fisher + weighted estimates cannot prove global W3 even for a bounded two-color macroblock count. A genuine use of Wilson locality must suppress this type of collective latent dependence.

For exact coarse Wilson log partition F(V)=log Z(V) and local disjoint path derivatives D_i,D_j (i≠j), differentiation gives the mixed score derivative

D_i D_j F = −E[D_i D_j S|V]+Cov(D_i S,D_j S|V).

For path supports with no common plaquette the direct mixed action derivative vanishes, leaving conditional score covariance. A sufficient new red leaf is a uniform summable spatial norm on these **conditional** mixed-source terms, e.g. for all physically admissible exterior values and cutoff/volume, sup_i Σ_{j≠i} e^{η d_b(i,j)} sup_{V,X_i,X_j unit} |Cov(D_iS,D_jS|V)| <= κ with κ small relative to the actual reference conditional spectral scale, plus same recovery for stationary time-slice marginals and controlled large fields. For mixed supports with common plaquettes, include direct action mixed derivative. Such a bound is not furnished by the integrated constant-direction Fisher estimate, which loses locality. It could be attacked with a genuine uniform marked-cluster expansion for the exact blocked conditional law; archived ClusterNextMixed/ClusterNextSource are strong-coupling source-series tools with small-activity inputs, not automatically applicable along asymptotically free bare β(a)→∞. The physical blocked reference/source localization is a separate open requirement. No global W3 or physical mass gap is asserted.
