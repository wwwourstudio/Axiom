# Independent audit: smooth no-crossing residual and actual shell derivative correction

Author: Uncle Ted.

Immutable source reviewed:
`4c534926e3df528a5d2b15ab28b01d09bccaf1e7`,
`TEACHER-NO-CROSSING-RESIDUAL-SMOOTH-SHELL-DERIVATIVES.md`.
Verdict ACCEPT the exact smooth residual approximation and all fixed
order averaged rare-component derivative estimates. No curvature,
uniform good-sector mixing or physical decay conclusion.

## 1. Actual animals, smooth maximum and gradient

Use the already accepted genuine stationary joint action moment and
connected animal count for the exact v14 crossing halo. Lowering K
to K_0=K-1/(2a) preserves the strict negative exponent
D_0² C_a exp(-aK_0)<exp(-1/2), with K_0>0. The same finite actual
root-to-shell union bound, each crossing size >=cR-C, therefore
gives P_mu(G_R>=K_0)<=C exp(-cR), uniformly in beta and allowed
periods. This is an **unconditional** true stationary tail.
The crossing collection is fixed by geometry, not dependent on link
values. Finite halo has at most C(R+1)^4 distinct plaquettes,
so number of all subsets bounds number of crossing animals and
log |collection|<=C(R+1)^4. Saturated axes introduce no fictitious
extra plaquettes or shell links. Empty collection yields no correction.

For each animal P of n distinct plaquettes, define
G_P=beta sum d_p/n. At one raw shell link z, the incident count
k_z(P)<=6, and sum_z k_z<=4n (ordinary nondegenerate incidence
and each plaquette four links). The radius-one invariant
gradient norm of each incident normalized trace defect is <=1,
including inverse orientation. Thus
 ||grad_b G_P||² <= (beta/n)^2 sum_z k_z²
 <= 24 beta²/n <= C beta²/R
for R beyond fixed source margin. This is a deterministic pointwise
upper bound on the animal gradient, not on any predictor or
field curvature. If the geometry makes some shell links absent,
the inequality only improves.

For fixed delta=1/(4a), choose lambda=max(1,2 log N/delta),
N number of nonempty crossing animals. Log-sum-exp satisfies
max G_P<=tilde G<=max G_P+log N/lambda<=max G_P+delta/2,
and its first gradient is the convex combination of actual G_P
gradients, so the squared norm bound remains. The smooth scalar
cutoff chi_0 is zero for t<=K-delta and one for t>=K.
It equals one on hard A_R; nonzero value or derivative support
requires G_R>=K-3delta/2 > K_0=K-2delta. At equality thresholds
smooth flat ends cause no derivative discontinuity.
Consequently difference from hard indicator is dominated by
1_(G_R>=K_0), and ||grad_b chi_R||²<=C beta²/R times that
indicator. Smooth maximum introduces no independent animal
weights in actual Wilson law; all smooth functions depend on
true raw inside and shell variables. This avoids differentiating
a moving hard indicator without accounting for a boundary term.

## 2. Exact unnormalized residual comparison

For F=M-1 actual pure exterior source, its fourth moment norm
squared is <=C_r |h|⁴ beta^-4 in the actual stationary law.
Smooth good source F(1-chi_R) and crossing source F chi_R
are unnormalized factors of the same law; F is their exact sum.
Projection contraction gives
 ||Pi_R(F1_Ac-F(1-chi_R))||²
 <= E_mu[F² 1_(G_R>=K_0)]
 <= ||F||_4² P(G_R>=K_0)^1/2
 <= C |h|⁴ beta^-4 exp(-cR),
with smaller c absorbing the square root. The same for
crossing source projection and centered norm differences.
Triangle in centered L² gives the advertised square-root
variance inequality and equivalence of decay questions
up to exponentially small error and fixed prefactors.
For small bounded R use actual source amplitude and enlarge
constant, as allowed. No renormalization by probability of
good event; no hidden conditional moment at arbitrary b.

## 3. True derivative at a moving shell link

Psi(b) is the exact normalized finite Gibbs numerator of
F chi_R with action S_R consisting of plaquettes touching
Lambda_R. F depends only on interior raw coordinates, but
chi_R also depends on shell b. Thus differentiating the
finite positive smooth ratio gives
 D_(z,X) Psi=E_b[F D_(z,X) chi_R]
             - beta Cov_b(F chi_R, J_(z,X)),
where J=beta^-1 D S_R and |J|<=6. Both source-weight derivative
and normalization covariance are present; no hard indicator
is differentiated. True stationary DLR ensures integration
over actual shell marginal of E_b quantities reproduces
unconditional mu moments.

Conditional Jensen in the full product shell gradient gives
 E_shell ||E_b[F grad chi_R]||²
 <= E_mu F² ||grad chi_R||²
 <= C beta²/R E_mu[F² 1_rare].
For covariance terms conditional Cauchy gives
 |Cov_b(F chi_R,J)|²<=36 E_b F² chi_R²,
then sum over 3 invariant directions per shell link and
|Gamma_R|<=C(R+1)^3, and multiply by beta² for derivative.
Using the actual rare source second moment from item 2 and
squared triangle yields precisely
 E_shell ||grad Psi||² <=
 C |h|⁴ beta^-2 [(R+1)^3+R^-1] exp(-cR).
This is a genuine averaged shell differential estimate,
not pointwise uniform smallness at fixed boundary or a
functional inequality of the shell marginal. It directly
controls gradient difference of full and smooth-good
predictors, but cannot bound the remaining gradient or
prediction variance independently.

## 4. Higher fixed derivative words

Use a fixed global invariant orthonormal frame for each
shell SU(2) coordinate; derivatives are ordered words
(noncommuting same-link directions permitted). For any
nonempty word, its first derivative of S_R selects at most
six plaquettes meeting that link; successive derivatives
are zero outside those factors or their repeated matrix
products. At fixed word length compact group derivatives
bounded uniformly, so |D^alpha S_R|<=C_k beta; similarly
|D^alpha G_P|<=C_k beta/n<=C_k beta/R. No number-of-shell
factor for a single word.

Differentiating softmax weights yields exact
D w_P=lambda w_P(D G_P-sum_Q w_Q D G_Q). Induction of
finite products and weighted sums bounds fixed k derivatives
with no N factor since weights nonnegative sum to one;
powers of lambda up to fixed k-1 for tilde G derivatives
are harmless as lambda<=C(R+1)^4. Chain rule with fixed
smooth scalar cutoff gives polynomial fixed k bounds in
beta,R; all chi_R derivatives (and value) vanish on
G_R<K_0 by the strict support margin. This excludes any
claim of uniform all-order constants, or sign control of
Hessian.

For N(b)=int F chi_R exp(-S_R), each product-rule term
contains chi_R or derivative supported in rare set, while
derivatives of exp(-S_R) are exp(-S_R) times fixed-order
polynomials in bounded action words. Thus
 |D^alpha N|<=Z(b) P_k(beta,R) E_b[|F| 1_rare],
and similarly |D^alpha Z|<=Z(b) C_k(1+beta)^k without rare
factor. Since Z>0 everywhere, differentiate N=Z Psi and
induct on fixed word length (no assumption of commuting frame
needed for product rule), giving the same rare conditional
first moment polynomial bound for every D^alpha Psi.
Conditional Jensen squares this first moment; average true
shell marginal and use earlier unconditional L⁴ rarity.
There are at most (3|Gamma_R|)^k ordered words, bounded
C_k(R+1)^(3k). Result:
 E_shell sum_|alpha|=k |D^alpha Psi|²
 <= C_k |h|⁴ beta^-4 (1+beta)^(C_k)
          (R+1)^(C_k) exp(-cR).
Exact fixed finite Gibbs ratios under true stationary law
are differentiated; no exchange of conditional expectations
with a growing infinite pin-history limit. Polynomial
prefactors explicit, R can be absorbed into a smaller
exponential rate for fixed k; no arbitrary beta-vs-R
suppression or actual allowed K_L budget claimed.
If beta=O(log L), powers of beta are controlled as noted,
but that extra relation is not itself a good-predictor proof.

## Credit and remaining

Joint rare crossing tail and true source L⁴ amplitude
are inherited accepted v13/v14 material, and true DLR
normalized derivative without moving cutoff is the existing
v10 shell result. Count those once. New smoothing of
actual hard crossing residual, explicit direct-cutoff
gradient term and exponential averaged all-fixed-order
derivative correction are valid. Distinct deterministic
soft/negative-action-Hessian obstructions in 9b6c021c and
f301694 remain compatible and are not addressed by softmax
regularization. Good configurations may still carry
coherent source fluctuations. RED: actual smooth/hard
good predictor decay, genuine associated functional
inequality, volume and cutoff budget. No curvature
lower bound, no full CT, physical-time spectral gap,
continuum construction or Clay proof. No native Lean
compilation claimed in this analytic audit.
