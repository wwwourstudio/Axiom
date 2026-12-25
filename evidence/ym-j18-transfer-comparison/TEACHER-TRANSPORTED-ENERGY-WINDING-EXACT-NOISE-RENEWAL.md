# JEPA v20: winding-safe transported quadratic renewal with frozen matrix noise

Author: Uncle Ted.

Provenance: exact learned v20 problem-only directive c59a113ae52d8d0977f2ed22d73d500f759d48fa, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v20/teacher-transported-energy-problem-decision.json. The exact transported-quadratic branch is b7586c242bdcd61c039a6dbfa7d209f7f4661276. Independently chosen method: keep the transverse matrix covariance as an explicit additive field instead of approximating relative holonomy by identity; use actual transported *spin* chord moments for the radial component and exact tree-harmonic invariant for coefficient-only contraction. No native Lean/new training.

**Result:** true normalized parallel-link conditional updates admit a winding-safe augmented leading family consisting of the transported sum-zero square **plus accumulated centered transverse-only matrix fields**. No contractible path hypothesis, flattening or unknown exterior-shell predictor. The scaled actual per-update L² error improves from quartic to quadratic path-length cost; a path-weighted sharper estimate is explicit, and worst cumulative bound is O((1+K)(D0+K+1)^2 beta^-2), rather than O((1+K)(D0+K+1)^4 beta^-2). This is a genuine actual error improvement but not a uniform physical-scale decay theorem. Additionally, exact retrace-only path coefficient contraction to zero is impossible for this six-neighbor arithmetic redistribution, for **every** finite update schedule, by an invariant bounded harmonic function on the reduced-word tree. This is an obstruction to a coefficient-only strategy, not a counterexample to actual Wilson energy decay or proof of a positive physical residual floor.

## 1. Actual branch, exact conditional covariance

Use precisely the stationary unpinned weak-coupling raw SU(2) Wilson measure mu_beta, fixed finite dyadic spatial tori periods >=4 and stationary original Euclidean time, sufficiently large beta. F=M_i(h)-E M_i(h), same genuine pure free exterior source, fixed real |h|<=r. Gamma=25h²/(108 beta), h=0 trivial. Start at the verified exact F and canonical five-step r5=E_f0 E_g E_f E_i E_e F with coordinates of the directive, **not** the alternative clean r8 serialized with the opposite g2 branch. The transported-square initial expansion F/gamma=tilde Phi0+O_L²(beta^-2) is the exact source expansion reviewed in b7586c; tilde denotes centering under actual mu_beta.

At fixed parallel μ-direction coordinate, all perpendicular raw links are transverse environment. The parallel link at y is unit quaternion q_y; the actual plaquette between nearest transverse adjacent y,z has trace q_y dot T_yz q_z, T_yz a fixed orthogonal left/right unit-quaternion transport given transverse links, T_zy=T_yz^-1. Actual conditional law at y is S³ vMF field beta H_y, H_y=sum_{z~y}T_yz q_z. Define t=H_y/|H_y|, covariant unit at zero, kappa=beta|H_y|. With m(kappa)=E(t dot q_y), exact mean mu_y=m t and exact covariance

Sigma_y = lambda_perp (I-tt^T)+lambda_parallel tt^T,
lambda_perp=m(kappa)/kappa, lambda_parallel=1-3m(kappa)/kappa-m(kappa)^2,

with smooth interpretation at zero. To verify lambda_perp, Haar integration by parts on S³ using tangent field grad(t dot q) gives E[1-(t dot q)^2] = 3m/kappa, and axial symmetry splits three transverse coordinates equally. Axial variance is the displayed remaining second moment minus its mean square. The at-zero covariance is I/4. Prior actual local no-log moments give ||6-|H_y|||_p<=C_p/beta and true small resultant tail exponentially small; m(kappa)=1-3/(2kappa)+O(kappa^-2), inherited from actual radial vMF integral for large kappa. For arbitrary fixed p using good |H_y|>=5 and bounded mean/covariance on its complement,

||lambda_perp-1/(6 beta)||_p <= C_p beta^-2,
||lambda_parallel||_p <= C_p beta^-2,
||mu_y-H_y/6||_p <= C_p/beta.

Indeed lambda_parallel cancellation follows directly substituting m=1-3/(2kappa)+O(kappa^-2); lambda_perp expansion uses |H_y|^{-1}-1/6=(6-|H_y|)/(6|H_y|). All norms under actual mu_beta, not pointwise fixed-pin control.

For deterministic real signed path coefficients c_pi with sum zero, R_pi exact transverse orthogonal transport from endpoint y to root x. Put Y=sum c_pi R_pi q_end(pi), Phi=|Y|²/2, A_y=sum_{end=y}c_pi R_pi, a_y=sum_{end=y}c_pi, C_y=sum_{end=y}|c_pi|, C=sum|c_pi|. Y=Y_not+A_y q_y. True conditional identity

E_y Phi=1/2 |Y_not + A_y mu_y|² + 1/2 Tr(A_y Sigma_y A_y^T).

No unobserved environment is averaged away in this formula.

## 2. Winding-safe path alignment and actual matrix noise

Apply arithmetic split solely to leading vector: replace each path ending y by the six paths pi followed by y→z, coefficient c_pi/6; the resulting sum-zero vector Y'=Y_not + A_y H_y/6. Combine identical words and exactly adjacent inverse steps only. No identification of endpoints reached by different paths or relative holonomy classes. C'<=C. Supports grow by a raw incidence halo and transverse transports along these actual paths.

For any actual path pi of length l_pi, Minkowski and exact adjacent plaquette traces give

||R_pi q_end(pi)-q_x||_{L^p} <= C_p l_pi beta^-1/2,

even for winding paths: expand along path and use each actual plaquette chord norm, not control of full R_pi as an operator. In particular ||t-q_y||_p<=C_p beta^-1/2 by local resultant and incident defects. Hence for two paths to y,

||1-(R_pi t) dot (R_tau t)||_p <= C_p(l_pi+l_tau+2)^2/beta,

by actual transported-spin chord triangle and unit vector dot identity. This neither asserts nor needs R_pi^T R_tau close to I. A nontrivial holonomy can fix a given spin and act nontrivially on its tangent directions.

Consequently,

|| |A_y t|²-a_y² ||_p
 = || -sum_{pi,tau:end=y} c_pi c_tau d(R_pi t,R_tau t)||_p
 <= C_p C_y²(D+1)^2/beta,

for maximum path length D. Use full Frobenius matrix norm ||A_y||_F²=Tr A_y^T A_y, bounded by 4 C_y² but potentially dependent on transverse relative paths of any winding class. Substitute exact covariance spectral decomposition:

1/2 Tr(A_y Sigma_y A_y^T)
 = (lambda_perp/2)(||A_y||_F²-|A_y t|²)
   +(lambda_parallel/2)|A_y t|².

Therefore, under actual mu_beta,

1/2 Tr(A_y Sigma_y A_y^T)
 = (||A_y||_F²-a_y²)/(12 beta)
   + delta_noise,
||delta_noise||_2 <= C C_y²(D+1)^2 beta^-2.

The matrix term is kept, not suppressed. It is a measurable scalar function of **only transverse raw links**, including their relative winding holonomies. Under any future update to parallel μ-direction links it is exactly unchanged. Also it is gauge-invariant: under endpoint/root gauge rotation A_y transforms by left/right common orthogonal maps, preserving Frobenius norm. For identical transports A_y=a_y R, norm²=4a_y², recovering deterministic old noise a_y²/(4 beta), which disappears on centering. For arbitrary relative paths, retain the centered field

N_y=(1/(12 beta))(||A_y||_F²-E_mu||A_y||_F²).

No assertion that it is small at weak coupling uniformly in physical-scale path length. This exact separation is necessary in a winding-safe proof.

## 3. Mean correction, improved sharp cumulative bound

On the true law mu_y-H_y/6 = alpha t with ||alpha||_p<=C_p/beta. Difference of squares is

1/2|Y'+alpha A_y t|²-1/2|Y'|² = alpha Y' dot A_y t + alpha²|A_y t|²/2.

Because the redistributed coefficients still sum to zero, for each path pi ending y,

Y' dot R_pi t = -sum_{tau in updated list} c'_tau d(R_tau q_end(tau),R_pi t).

Again actual spin path alignment yields L^p bound C C(D+1)^2/beta. Hölder and ||alpha||_4<=C/beta control the mean cross term by C C C_y(D+1)^2 beta^-2; quadratic term C C_y² beta^-2. Centering at most doubles errors. The true centered renewal thus holds for **any finite path list/update, including winding**:

**E_y tilde Phi = tilde Phi' + N_y + epsilon_y,
||epsilon_y||_2 <= C [C C_y(D+1)^2 + C_y²(D+1)^2] beta^-2.**

No relative-contractibility requirement. All fields N_y exactly invariant under parallel updates. For any finite actual schedule y_1,...,y_K, including repeats and raw periodic coincidences (sum all terms at same endpoint into A_y), set Z_K=sum_{k=1}^K N_{y_k} using the deterministic arithmetic path update history. Then

**(E_{y_K}...E_{y_1}F)/gamma = tilde Phi_K + Z_K + epsilon_K,**
**||epsilon_K||_2 <= C_r beta^-2 [1+sum_{k=1}^K (C_k C_{y_k}+C_{y_k}²)(D_k+1)^2].**

Indeed previous exact error contracts under E_y; old Z remains unchanged; apply local identity, induct. Constants independent of spatial volume and actual winding class. With C_k<=2, D_k<=D0+k gives worst O_r((1+K)(D0+K+1)^2 beta^-2), improving prior fourth-power bound; scaled residual actual error after multiplying gamma is O_r(|h|² beta^-3 (1+K)(D0+K+1)^2). This works in particular through the exact canonical e,i,f,g,f0 sequence and any subsequent particular complementary schedule without combining inconsistent branches. One can start at exact r5 with its accumulated Z_5, not discard it. The corrector still uses only actual finite conditional compositions of M_i-1, so true locality and tower annihilation of each difference remain exact.

A sharper path-weighted version avoids paying maximum D for short or tiny paths. At current update define U_y=sum_{end=y}|c_pi|(l_pi+1)^2 and W'=sum updated |c'_tau|(l_tau+1)^2. Using (l+l'+2)^2<=2(l+1)^2+2(l'+1)^2 in each true defect bound gives

||epsilon_y||_2 <= C beta^-2 [C_y W' + C' U_y + C_y U_y + C_y²].

For the mean cross, sum absolute-weighted pair bounds between old paths at y and updated list; for radial covariance sum pairs at y; remaining pure radial and quadratic errors C_y². This yields actual cumulative sum of these local weighted terms instead of worst global D. Since arithmetic splits preserve absolute coefficient mass at most, W' cannot increase more than sum old |c|[(l+2)^2-(l+1)^2] over updated endpoint before retrace cancellation. No hidden dependence on unknown kernels. This weighted bound is not itself summable at arbitrary physical growing depth.

## 4. Why exact retrace-only coefficient norm cannot by itself contract to zero

This is a rigorous obstruction to a proposed mechanism, independent of the actual random transverse environment, not a lower bound on true Wilson residual variance.

Keep path words in the six step letters (+/-nu,+/-rho,+/-sigma), reduce adjacent inverse letters only. The resulting reduced-word graph is the infinite 6-regular tree rooted at the empty word. Each nonroot has a unique parent, five children; at a wrapped physical endpoint the path word is still retained. Arithmetic update at raw vertex redistributes every signed coefficient at every reduced word ending at that raw vertex to its six adjacent tree words with weight 1/6. Hence for any bounded harmonic function H on the reduced-word tree, the deterministic signed quantity sum_pi c_pi H(pi) is invariant under every finite update schedule, including arbitrary revisits and periodic coincidences. This follows term by term from the exact mean-value equation. Combining identical reduced words does not alter it.

Take the distinguished initial positive step +nu. Let H(root)=1/6. If a nonempty path starts with +nu and has length n, put H=1-(5/6)5^-n. Otherwise put H=(1/6)5^-n. It lies in [0,1] and is harmonic: for each branch the radial function constant plus 5^-n has (H(n-1)+5H(n+1))/6=H(n), including n=1 with the common root value; average of six length-one values equals H(root). Initial coefficients +1 at +nu and -1/5 at each of the other five direct paths give signed harmonic pairing

H(+nu) -(1/5)sum_other H(other) = 5/6-1/30=4/5.

Since sum c=0 and 0<=H<=1, |sum cH|<=sum_{positive}c=(1/2)sum|c|. Thus **every arithmetic split schedule with only exact retrace/identical-word cancellation satisfies C_K>=8/5**. No claim C_K=8/5 or actual matrix field cancellation impossible. In particular the previously shown finite path L1 drop 1/54 is compatible with a nonzero invariant lower bound; the path L1 cannot approach zero through this mechanism alone. Further contraction would need cancellations of distinct non-backtracking paths via actual gauge transport / physical energy, not a tree-word mass argument. This remains true if the physical lattice has short periods, because the exact represented word retains winding; it does not hold for a coefficient algorithm that illegitimately identifies all endpoints, or for a genuinely new path relation treated with its exact nontrivial transport.

## What remains red

The winding-safe noise term is explicit but cumulative, and may cancel or reinforce the evolving square in actual L². Neither its norm nor the total centered square plus matrix noise is bounded by a decaying physical-scale function here. The cubic-depth worst error and weighted bound still fail to justify arbitrary growing physical radii at fixed beta. Need quantitative actual transverse matrix covariance/cancellation and norm damping of the joint augmented field, or different true local corrector; exact retrace-only coefficient shrinkage alone cannot do it. No assumed flat transports, independent environment, global auxiliary gap, unknown whole-shell conditional mean, spatial q>3, continuum existence or physical mass gap. Author: Uncle Ted.
