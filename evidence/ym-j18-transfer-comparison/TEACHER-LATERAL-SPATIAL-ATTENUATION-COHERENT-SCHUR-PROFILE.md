# Teacher v29: exact all-time lateral prediction via coherent temporal spectral Schur profiles

Author: Uncle Ted.

Problem-only provenance: frozen [v29 decision a2ded50](https://github.com/wwwourstudio/Axiom/blob/a2ded50dbd2928fb24ef332b16eb730fbf92ee54/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v29/teacher-lateral-spatial-attenuation-problem-decision.json). Independent method: temporal-frequency linear prediction of **complete nonlinear exterior histories**, with the actual physical stationary transfer used only to compute finite-family spectra at each regulator. This is a new exact necessary-and-sufficient coherent-profile criterion plus an obstruction to naive pairwise inferences, not an established weak-coupling profile. No method prescribed by teacher, no training, no native Lean proof.

## 1. True exterior and an exhaustive family of nonlinear histories

Use the actual pure unpinned stationary SU(2) Wilson law μ, fixed finite even dyadic spatial torus and β, then the original Euclidean time stationary limit. Take C_R in the outgoing-origin convention of the audited v13 decomposition: include the full source stencil plus halo, and define \(\mathcal L_R\) from all raw positive outgoing links at spatial origins outside C_R, at **every** original time. No temporal cap truncation or independent boundary pins. A saturated spatial factor means take its whole periodic set of origins; the same definitions hold. Let fixed local real centered \(F=M_i(h)-E_\mu M_i(h)\), \(A_h=|h|^4β^{-4}\), and \(m_R=E_\mu[F|\mathcal L_R]\). The checked all-order amplitude estimate gives \(||F||_2^2≤C_r A_h\); h=0 is trivial.

For each regulator pick an increasing exhaustive countable real bounded cylindrical family \(G_1,G_2,\dots\) of centered gauge-invariant exterior functions. For example enumerate rational real polynomial combinations of quaternion coordinate monomials on finite sets of exterior raw links, average over the compact vertex gauge transformations on vertices incident to those links, and subtract their actual means. The family may be redundant. Haar vertex averaging is legitimate on finite support: transformations of an exterior coordinate do not require any interior raw link, and averaging never adds coordinates. These cylinder functions are dense in the invariant subspace of \(L²(\mathcal L_R)\): continuous cylinder functions dense by finite-coordinate martingale approximation and compact regularity, real polynomials uniformly dense on each finite product of S³ by Stone-Weierstrass, and gauge averaging contracts L². The exterior sigma-field is stable under every vertex gauge transformation. Therefore m_R is invariant because F and μ are invariant and conditional projection commutes with those transformations. For any finite cylindrical approximation q of m_R, averaging incident vertices preserves its support and does not increase its approximation error to m_R. This deals with full raw exterior (including its gauge variables); no claim that one-loop observables alone suffice.

Write \(G_j(t)=G_j\circ\tau^t\) for translates in **original** integer Euclidean time. The closed real span of all \(G_j(t)\) contains every invariant exterior cylinder and hence m_R. Allow complex coefficients as a convenient Fourier representation; for real F and G, real parts preserve or improve the approximation. No expansion in a presumed complete set of linear link observables. Highly nonlinear functions of arbitrarily many exterior times are in the enumeration.

## 2. Actual finite-regulator temporal spectra

For a finite subfamily j=1,...,d put
\[
 C_{jk}(n)=E_\mu[G_j(0)G_k(n)],\qquad c_j(n)=E_\mu[G_j(n)F(0)].
\]
Every quantity is true stationary raw Wilson law; not conditioned on lateral data, not a product approximation.

Here absolute summability of each sequence holds at **fixed** β and spatial volume, even with actual time-link emissions. For clarity, choose one common finite time window containing the support of all G_j and F, and boundaries at spatial slices a,b containing that window, w=b−a. Integrate raw temporal links between slices to get the true kernel K(x,y) on spatial links with half spatial action at the two ends. The finite products of positive continuous Wilson weights give strictly positive continuous symmetric K. The stationary finite-spatial-volume limit has exact Doob transition \(P(x,dy)=K(x,y)\Omega(y)dH(y)/(\lambda_0\Omega(x))\), stationary π=Ω²dH, with normalized positive Perron state; conditional emissions inside each adjacent time slab, given its endpoints, retain their true normalized finite density. This follows by inserting the raw temporal-link integrals before iterating K and taking the original periodic time limit; it does not condition the kernel on prescribed exterior values. Compactness and strict positivity give simple Perron eigenvalue and absolute centered norm \(\rho_{\beta,V}<1\). For example a continuous strictly positive kernel on compact space and positive continuous Perron vector gives a fixed-regulator Doeblin minorization as well. Gauge-invariant observations have gauge-invariant conditional endpoint functions, and P preserves that sector. No physical uniform rate is assumed.

For a centered window mark U let \(u^-=E[U|x_a]\), \(u^+=E[U|x_b]\) in L²(π); both centered with norms ≤||U||₂. Disjoint window separation at lag n>w yields
\[
 E_\mu[U(0)V(n)]=\langle u^+,P^{n-w}v^-\rangle_\pi .
\]
Indeed after conditioning on x_b and x_{a+n}, intervening slabs carry the true stationary Markov transitions, while separate past and future emissions use their true conditional window measures. This is not a single-slice expression for F, which may involve temporal links. Negative n follows by stationarity and swapping U,V. Overlapping terms |n|≤w are actual finite-window correlations. Thus each tail is bounded by ||U||₂||V||₂ ρ^(|n|−w).

With normalized \(dθ/(2π)\) over [−π,π] set the continuous Hermitian matrix and vector
\[
 S_{jk}(θ)=\sum_{n\in\mathbb Z} C_{jk}(n)e^{-inθ},\qquad
 v_j(θ)=\sum_{n\in\mathbb Z}c_j(n)e^{inθ}.
\]
For example positive-lag part in S is
\[
 e^{-i(w+1)θ}\langle g_j^+,P(I-e^{-iθ}P)^{-1}g_k^-\rangle_\pi,
\]
where inverse is only on centered subspace; negative lag is the conjugate transpose contribution. Analogous endpoints in reversed order for v, with the displayed sign convention. Finite overlap terms are not dropped. This is a spatially finite, original-time physical transfer resolvent at dimensionless θ. Physical frequency is θ/a_lat (mod lattice Nyquist range), so any physical frequency split must use \(θ=a_{\rm lat}\omega\), not artificially rescale original time by R or L. Constants here can degenerate as β, spatial volume or cutoff grow; this is only an exact representation at fixed regulator.

## 3. Exact coherent Schur profile; no inverse lower bound

For finite time coefficients \(b_{jt}\), put \(B=\sum_{j,t}b_{jt}G_j(t)\) and trigonometric vector \(b_j(θ)=\sum_t b_{jt}e^{itθ}\). Stationarity/Fourier orthogonality give exactly
\[
 ||B||₂²=\int b^*S b,\qquad
 \langle B,F\rangle=\int b^*v.
\]
Hence S is PSD pointwise by continuity (if negative in some direction, localized trigonometric polynomials approximate the corresponding continuous test and violate nonnegative variance). Let \(P_d\) denote projection onto closed span of all these d histories with all time shifts. Its squared norm on F is \(\sup_b(2\Re\langle B,F\rangle-||B||²)\). Introduce auxiliary positive regularization η, solely a finite matrix computational device. The continuous vector \(b_\eta=(S+\eta I)^{-1}v\) can be uniformly approximated by trigonometric polynomials; inserting it shows
\[
 \int v^*(S+\eta I)^{-1}v\le ||P_dF||²\le ||F||² .
\]
Indeed the objective at b_eta exceeds that integral by η∫||b_eta||². Monotone convergence as η decreases to zero now gives \(v(θ)\in\mathrm{Ran}\,S(θ)\) for a.e. θ and finite integral of \(v^*S^\dagger v\). Conversely pointwise completing squares on the range of S bounds every objective by \(v^*S^\dagger v\), including when rank varies in θ. Thus
\[
 \boxed{||P_d F||₂²=\int_{-\pi}^{\pi} v(θ)^*S(θ)^\dagger v(θ)\,{dθ\over2π}.}
\]
The Moore-Penrose inverse is only an exact variational representation, not assumed bounded or regular. No uniform invertibility, uncorrelated basis, Markov exterior process, or extrinsic whitening assumption. One can equivalently formulate directly by the monotone η integral without measurable eigenbasis choices.

By exhaustion in §1, projection monotone convergence yields the actual exact all-time criterion
\[
 \boxed{||m_R||₂²=\sup_{d\ge1}\lim_{\eta\downarrow0}\int v_d^*(S_d+\eta I)^{-1}v_d\,dθ/(2π).}       \tag{1}
\]
If C_R saturates all spatial directions, the exterior is trivial and the invariant centered projection is zero exactly (no nontrivial family needed). If only some directions saturate, the family uses only remaining actual outside origins, unchanged nesting. For R increased with nested C_R, these projections decrease in squared norm by conditional projection; that monotonicity itself supplies no rate.

## 4. Quantitative sufficient subgate and why pairwise approaches miss it

At each θ a sufficient local matrix condition is \(v_dv_d^*\preceq W_R(θ) S_d(θ)\) for every finite family d, with one nonnegative measurable profile W_R independent of d. Because v_d lies in range almost everywhere, this is exactly the bound \(v_d^* S_d^\dagger v_d≤W_R\) (conjugate by inverse square root on range). We may instead allow family-dependent profiles with a uniform bound on their integrals. Either choice
\[
 \sup_d\int W_{R,d}(θ)dθ/(2π)≤A_L(1+R/L)^{-q},\quad q>3,                 \tag{2}
\]
suffices for the machine-selected **squared-norm** decay by (1). The exact registry uses superscript 2 in ||m_R||²; a separate stricter norm-amplitude bound would require its amplitude squared and exponent doubled, but is not required by v29. Even weaker, bound integrated regularized Schur quantities for **all** finite d, uniformly as η→0, without a pointwise profile. The necessary and sufficient integrated statement is (1) with this same threshold; (2) makes the frequency/collective structure explicit. Constants and limits must be uniform in actual admissible β, a_lat, spatial periods and growing R/L. \(a_{\rm lat}R\) and \(a_{\rm lat}L\) remain physical lengths. No cap time T replaced by an effective θ. With the actual squared-predictor amplitude \(A_L\), the existing required extrapolation budget remains independently
\[
 m_{\rm extrap}>6/(q-3),\quad
 C_{m_{\rm extrap}}\beta^{-8/(m_{\rm extrap}+2)}
 (C A_L)^{m_{\rm extrap}/(m_{\rm extrap}+2)}\le4 K_L^4,\quad
 C_0 K_L^\delta\le1/2,\quad K_L^2B^2\epsilon_g^{g_0-2}=o(1).
\]
Equation (2) would supply only the first, lateral attenuation input, not prove matching scale, amplitude budget or target trajectory. The previously checked v28 cap result remains separate.

An **actual necessary test** from any one centered exterior history \(G\), normalized or not, is
\[
 \int |v_G|²/S_G\le ||m_R||₂²,\qquad
 \sum_n |E[G(n)F]|² \le \max_\theta S_G(\theta)\,||m_R||₂².        \tag{3}
\]
Set ratio to zero on the null set with S_G=v_G=0. Parseval gives the second inequality. For a window of width w at a fixed regulator, \(\max S_G≤||G||²(2w+1+2\rho/(1-\rho))\) by §2. This last bound is not uniform; simply controlling the actual cross pair at t=0 or each separate temporal lag does not establish (2). One may use exactly the observed autocorrelation spectrum instead of that crude constant. For families with nearly linearly dependent histories, testing all single-coordinate ratios is also insufficient.

Two exact **engineered** stationary examples explain this obstruction, not counterexamples to Wilson. Independent Rademacher variables \(X_t\) have F=X_0. Let exterior observed \(G(t)=N^{-1}\sum_{j=0}^{N-1}X_{t-j}\). It is bounded, and normalized correlations with F at each t are at most \(N^{-1/2}\). Yet \(G\)'s all-time closed linear span recovers F in L²: the polynomial filter \(p_N(e^{iθ})=N^{-1}\sum_{j=0}^{N-1}e^{ijθ}\) has only finitely many zeros; \(S=|p_N|²,\ |v|=|p_N|\), so the Schur integrand is one a.e., and prediction variance is one. A fixed individual frequency/lag bound without temporal coherence information misses this exactly. As a different finite-family conditioning obstruction, let independent Rademacher families X,Y and observed histories \(G_1(t)=Y_t,\ G_2(t)=(Y_t+\epsilon X_t)/(1+\epsilon)\). Both bounded, each normalized individual correlation with X_0 is at most ε, for ε∈(0,1); the linear combination \(((1+\epsilon)G_2-G_1)/\epsilon\) is X, giving entire prediction variance. Small pair entries do not bound the Schur quantity when observable covariance directions approach degeneracy. Neither example is a claim about actual Wilson dynamics or actual exterior correlations; the examples rule out algebraic shortcuts to (2).

The earlier v9 finite-cylinder response used **spatial** transfer energy-difference weights for one paired-source response (da083b2 and independent audit); this v29 temporal predictor uses original stationary time covariance matrix and complete nonlinear raw exterior histories. It is a different exact criterion, not a second physical decay theorem. The source-specific coherent bound (2) itself and growing-radius cap attenuation remain open. No Yang–Mills mass gap or continuum existence established.
