# Model-routed R-HIDDEN-CENTER-D1: exact temporal-twist quotient path and charged spectral detection
Author: Uncle Ted.

Dispatch: user-prioritized doubled instance R-HIDDEN-CENTER-D1; immutable saved checkpoint 835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81, compatible rank2 action ID117 D9 spectral weight detection exclusion, score 7.281761676458937 (prior ID107 excluded). Inherited actual note 66c55e6 R-HIDDEN-CENTER-OVERLAP.md. This is independent analytic solver reasoning in response to the constrained saved-model directive, not a model-generated proof or native Lean audit.

## 1. Exact center quotient Markov process (different from generic retained coarse observations)

At fixed finite periodic SU2 Wilson cutoff use normalized positive physical transfer P_b=exp(−bH) with actual stationary π, gauge-invariant Hilbert, and a spatial center involution C as in inherited note. P_b commutes with C and π is C-invariant. Let W be normalized trace of a simple once-winding loop in the charged direction; W(Cx)=−W(x) and W≠0 π-a.e. Thus the measurable section W>0 chooses one representative x(z) per center orbit a.e. on the gauge quotient. Let ν be quotient marginal, so each orbit sheet S=±1 has probability 1/2 conditional z (by π-invariance). The nontrivial center-fixed orbit strata are π-null here, no artificial deletion of positive mass.

Write p(x,y)=actual P_b row density relative to π; symmetry, reversibility give p(Cx,Cy)=p(x,y)=p(y,x). For section reps x=x(z), y=x(z') define quotient kernels relative to ν:
K_+(z,z')=(p(x,y)+p(x,Cy))/2,
K_−(z,z')=(p(x,y)−p(x,Cy))/2.
They are symmetric; K_+ is genuine Markov, K_− self-adjoint (positive semidefinite as odd-sector restriction of P_b) with possibly signed kernel. K_+ and K_− are unitarily equivalent to restrictions of P_b to even and odd sectors: a function on full state is respectively ĝ(z) or S ĝ(z). This is exact **lumpability by a true symmetry**, not an unsupported Markov approximation to generic coarse observations.

Let r(z,z')=K_−/K_+ wherever K_+>0, zero otherwise. |r|<=1. Conditional on open quotient trajectory z_0,...,z_n under K_+, the relative sheet sign increments B_k=S_{k−1}S_k are independent with
Pr(B_k=±1 | quotient path)=(1±r(z_{k−1},z_k))/2.
Proof: conditional joint sheet weight is uniform initial S0 times ∏(1+r_k S_{k−1}S_k)/2. Transforming signs to initial S0 and increments is a bijection and product normalizes. Therefore the exact physical charged autocorrelation for odd f=S ĝ(z) is
〈f,P_b^n f〉_π
= E_{ν,K+}[conj(ĝ(z_0)) ĝ(z_n) ∏_{k=1}^n r(z_{k−1},z_k)].
No assumption of center-bit independence before conditioning quotient path.

## 2. Closed temporal twist, ratio and actual spectral detection

On finite compact graph the smooth transfer kernel is Hilbert–Schmidt, so n>=2 yields trace-class P_b^n; trace cycle integrals valid by kernel composition and absolute boundedness. Ordinary normalized temporal partition and center-twisted one are
Z_n=Tr(P_b^n)=Tr(K_+^n)+Tr(K_−^n),
Z_n^C=Tr(CP_b^n)=Tr(K_+^n)−Tr(K_−^n).
The latter is actual physical temporal twist boundary kernel trace ∫p_{nb}(x,Cx)dπ(x), nonnegative. Because charged restriction positive operator, Tr(K_−^n)>=0. Thus
D_n=(Z_n−Z_n^C)/(Z_n+Z_n^C)=Tr(K_−^n)/Tr(K_+^n)
= E_{quotient closed n-step loop}[∏ r(z_{k−1},z_k)].
The loop law is normalized product K_+ kernel around closed quotient trajectory, normalization Tr(K_+^n). In sheet-language the periodic/twisted seam weights are proportional respectively to 1+∏r and 1−∏r. This equality is exact, does not claim signed r individually positive.

For a fixed finite cutoff/volume, K_+ spectrum in [0,1] with eigenvalue1, so 1<=Tr(K_+^n)<=Tr(K_+^{n0}) for n>=n0>=2. If there is a nonzero odd spectral weight at eigenvalue λ>=exp(−bm0), then D_n>=λ^n/Tr(K_+^{n0}). Therefore a common all-time temporal-twist bound
Σ_{n>=n0} exp(m_* nb) D_n < ∞
for m_*>m0 excludes that low charged spectrum. Conversely a genuine odd norm bound ||K_−||<=q<1 implies D_n<=q^{n−n0}Tr(K_−^{n0}). Prefactors may depend finite volume for finite-cutoff exclusion, but desired physical exponent uniform across cutoff/volume. At one finite horizon D_n alone is not an eigenvalue upper bound: λ^n<=D_n Tr(K_+^n), and even trace can be very large. This separates exact twist trace detection from an unjustified equipartition argument.

## 3. Multistep center-seam criterion (uniform or low-state weighted)

Let A be the absolute signed kernel A(z,z')=|K_−(z,z')|=K_+|r|, nonnegative symmetric substochastic. Its powers dominate absolute charged kernels: |K_−^n(z,z')|<=A^n(z,z') by triangle inequality, Fubini. Define actual open-quotient path survival
h_n(z)= (A^n 1)(z) = E_z^{K+}[∏_{k=1}^n |r(z_{k−1},z_k)|].
Rows and columns of A^n have same integrals h_n by symmetry. If for block length m, ess sup_z h_m(z)<=1−η, η>0, Schur gives ||K_−^m||<=||A^m||<=1−η, hence for P_b=exp(−bH) charged physical energy threshold
m_C >=−log(1−η)/(mb).
This can hold even if many individual rows have η(x) of inherited note arbitrarily small. A concrete sufficient probabilistic path condition is: from every quotient start, with probability at least p in m steps there is at least one seam k with |r_k|<=1−δ, δ>0. Since other factors <=1, h_m<=1−pδ. No assumed Markov property of arbitrary coarse labels is used: this quotient is exact due center symmetry.

For actual normalized odd low-energy state f (mapped to ĝ, norm1) with spectral support H<=m0, positivity gives exp(−nbm0)<=〈ĝ,K_−^n ĝ〉. On the other hand symmetric A^n and 2|g(z)g(z')|<=|g(z)|²+|g(z')|² give
〈ĝ,K_−^n ĝ〉 <= ∫ |ĝ(z)|² h_n(z) dν(z).
Therefore
∫ |ĝ|² (1−h_n) dν <= 1−exp(−nbm0).
A **strictly larger** actual low-state weighted path-loss lower bound excludes all such charged low spectral states. This avoids demanding uniform good-seam hitting from every start. At n=1 it gives the direct first-power weighted Rayleigh threshold, stronger in form than squared Cauchy control of prior note. No such uniform actual low-state/path estimate is proved here.

## 4. Actual geometric good seam and its limitation

On spatial gauge quotient define
d_{orb,1}(y,Cy)=inf_{g local gauge} Σ_{links e} d_{S³}(y_e,(g·Cy)_e).
For actual gauge-invariant transfer kernel (temporal links integrated / projection onto physical sector), a one-fine-step temporal plaquette factor has log β times normalized real trace, 1-Lipschitz in the target spatial link in unit S³ metric. Spatial half-action factors of y and g·Cy are equal by gauge/center invariance. Hence comparison of integrands for every fixed temporal gauge variable, followed by integration, gives
exp(−β d_orb,1) <= k_a(x,Cy)/k_a(x,y) <= exp(β d_orb,1).
Take infimum over g (compact gauge group, and physical projected kernel separately gauge invariant). For b an integer multiple of a, positive convolution propagates same ratio using final step. Actual Doob ratio agrees with raw ratio because Ω center-invariant. The inequality doesn't apply to an unprojected gauge-fixed kernel unless gauge invariance/quotient justified; here it is the physical kernel.

Thus for destination quotient state z' satisfying
d_orb,1(y,Cy) <= K/β,
one has |r(z,z')|<=tanh(K/2)<1 for **all** source z, since odds ratio within e^{±K}. Define this good destination set G_K in quotient; d_orb,1 well-defined on gauge and center orbits. This is a concrete physical seam that random quotient paths could hit. It is stronger than merely trace-zero of a winding loop.

The set is nonempty: choose flat cut configuration all links identity except those in direction of chosen dual plane crossing, set them to q=iσ_z (unit imaginary quaternion). Plaquettes still identity (two opposing cut factors cancel). Center changes q→−q, global conjugation by iσ_x maps the twisted config gauge-equivalently back. Therefore d_orb,1=0 there. Continuous distance to compact gauge orbit gives a neighborhood inside G_K for any K/β>0, actual finite stationary measure positive on it due full support. At fixed finite volume positive continuous transfer kernel gives positive hitting probability; neither that probability nor this neighborhood's mass is shown uniform. The metric sums over all spatial links, so volume/cutoff scaling is a genuine obstacle, and one-time Haar winding marginal does not imply hitting such center-orbit-near neighborhoods.

The actual unproved physical condition is lower bound (uniform starts or weighted actual low-state mass) on quotient path visits to good seams, or another direct decay estimate for h_m / D_n at fixed physical m b. Bare twist extent yields prior finite positive but collapsing bound e^{-2β cross-section}. The exact quotient factorization and geometry identify a concrete noncircular target, not its solution. Neutral sector and continuum construction remain distinct. No actual uniform all-time charged decay proved.
