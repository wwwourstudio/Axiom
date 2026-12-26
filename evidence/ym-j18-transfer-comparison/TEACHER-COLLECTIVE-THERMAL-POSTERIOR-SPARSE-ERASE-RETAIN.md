# v69 actual collective thermal overlap: sparse erasure and sparse retention alternatives

Author: Uncle Ted.

Independent attack on [actual frozen v69 decision](https://github.com/wwwourstudio/Axiom/commit/637d0ea00d7e712aee5796075441c674f7890a8d), [canonical v68 ledger](https://github.com/wwwourstudio/Axiom/commit/6f9c6396). New actual source-variance alternatives using randomly selected active subsets of one true flat compatible proper block: apply the accepted v68 posterior overlap only to the erased or retained coordinates, avoiding an exponential of total block size N when actual canonical source mass meets an explicit sparse condition. The required canonical sparse mass curve at growing physical scales is not proved.

## 1. Actual fields and one source-specific erasure curve

Use original stationary unpinned SU(2) Wilson μ, β≥2, finite even dyadic spatial periods≥4, all original integer Euclidean time. Actual reduced E=B∨S_R, F canonical bounded centered neutral source, f=P_E F, g=P_B F, J=||g||², D=||f−g||². Select one genuine finite proper matched old block Q={q_1,...,q_N} after neutral leaf deletion and hidden mates W. Restrict to eligible old flat links with true X-known oriented exterior anchor staple for each selected q, as accepted in [v68 thermal posterior overlap](https://github.com/wwwourstudio/Axiom/commit/b0fc66d697dc24d53d9b7de92e7e3bf0d20ad70d) audit 119266a. All original-time histories retained, only selected pair set finite. Write X=E minus Q, y full raw complement of Q∪W, ξ full raw complement of Q (includes W), X⊂y⊂ξ. True vMF product of q_i given ξ, no product of old marginal or hidden ξ|X. Define
    
    a=f−P_X f, U=||a||²=E Var(f|X),
    I=E Var(f|ξ)≤T_G=E Var(f|y).

For k=0,...,N let S_k independent uniformly drawn k-element subset of Q, or expectation equivalently deterministic mean over all such subsets, not data-adaptive. Put X_S=X∨q_(Q\S)=E minus S and define **actual erasure curve**

    W_k=E_S E Var(f|X_S)=E_S ||f−P_(X_S)f||².

It is nondecreasing under natural nested random subsets, W_0=0,W_N=U, because of nested conditional projection exact variance. Define retained-prediction energy at size m by

    R_m=E_(|S|=m) ||P_(X∨q_S) f−P_X f||² = U−W_(N−m).       (1)

This uses actual original E/q variables, not product or fictitious independent mediator. No claim concavity, submodularity, lower W_k≥kU/N, or upper/lower on R_m uniform. Canonical dependence may be coherent or highly redundant.

## 2. Sparse erasure: average real posterior comparison with cost k, not N

For each fixed S of k selected old q, let ξ_S=ξ∨q_(Q\S) be their actual full raw complement; X_S⊂ξ_S. True one-link product law still holds given ξ_S (proper selected raw coordinates). X_S retains the genuine fixed exterior anchor staples; original F envelope ||F||_4≤C_r sqrt(A_h), A_h=|h|⁴β^-4. In the exact v68 proof replace X by X_S, ξ by ξ_S and selected N by k. Given X_S, restricted good hidden return event relative anchors, thermal q-pair caps L/√β and posterior good probability≥1/2 yield

    E Var(f|ξ_S) ≥ (1/4)e^(−24 k L²)( E Var(f|X_S)−e_S(L)),

with e_S(L) the original source-weighted bad pair mass. Averaged over independent S, same genuine stationary plaquette thermal union over only k selected row returns and actual conditional q-pair sample gives bad probability≤C k e^(−c L²). Conditional each paired f sample retains its original marginal law; Hölder with original canonical L⁴ envelope therefore gives

    E_S e_S(L) ≤ C_r A_h sqrt(k) exp(−c' L²).

This is v68 single product-row argument credited once, now averaged before choosing L (no division by tiny individual subset variances). Since ξ⊂ξ_S, every E Var(f|ξ_S)≤I. Thus for k≥1 and W_k>0, choosing deterministic

    L²≥C_r[1+log_+(C_r sqrt(k) A_h/(η W_k))], 0<η<1,

gives actual lower

    **T_G≥I≥(1−η) W_k exp(−24 k L²)/4.**                   (2)

No exponent of N in this conditional payoff. If W_k=0 trivial. It applies to genuine finite selected block with alltime complement unchanged. It **does not** assert W_k is a fraction of U or J.

More exactly, under actual ξ-product old-coordinate ANOVA let v_H(ξ) denote conditional squared norm of each nonempty support H⊂Q. Since conditioning ξ_S retains Q\S, its conditional variance counts exactly the terms meeting S. Uniform k-subset intersection probabilities yield

    E_S E Var(f|ξ_S)
       = E_ξ Σ_(H nonempty) [1−binom(N−|H|,k)/binom(N,k)] v_H(ξ).    (3)

Use zero binomial when N−|H|<k. This is exact source-specific collective degree weighting on the *true full-complement conditional product*, not a product decomposition under X. The quantity lies ≤I and ≥(k/N)I for k≥1; the latter direction is not a lower bound on I from W_k without (2). No bound on conditional ANOVA support degrees supplied. Genuine coherent high-order terms retained.

## 3. Sparse retention: a second route via actual projected source and exact Hilbert angle

For a fixed m-subset S let f_S=P_(X∨q_S)f=P_(X∨q_S)F by nesting E, and b_S=f_S−P_X f. This is an actual canonical smaller observable prediction, not a different source. Its conditional q dependence given X is only the selected retained m coordinates. Given the SAME full original ξ, q_S has the marginal of the actual full product row, again product of its m true vMF rows and same anchors X-known. Thus v68 posterior overlap applies directly to f_S with X and ξ (do not condition the omitted q_rest here), using only m selected row densities p_ξ(q_S) and true actual μ(X,ξ,q_S). Conditional expectation contraction gives ||f_S||_4≤||F||_4. Its innovation over X is E Var(f_S|X)=||b_S||², and full complement loss is E Var(f_S|ξ)=||(I−P_ξ)b_S||² since P_X f is ξ-measurable.

For independent uniform m-subset averaging before thermal cutoff selection, the same actual thermal union and L⁴ bound over m selected row coordinates gives

    I_b:= E_S E Var(f_S|ξ)
         ≥ (1/4)e^(−24 m L²) [R_m−C_r A_h sqrt(m)e^(−c'L²)].

If m≥1,R_m>0 choose deterministic L²≥C_r[1+log_+(C_r sqrt(m) A_h/(η R_m))] as before and set τ=(1−η)e^(−24mL²)/4. Hence I_b≥τ R_m. This again has no N exponent, uses true conditional row marginal, and thermal/source-tail cost paid on the actual projected predictor rather than a handpicked test. No claim of unchanged f upon deleting observations.

Work now in Hilbert direct sum over independent S with original L²(μ) each. Denote a the same source innovation on each copy, b=b_S. Then ||a||²=U, ||b||²=R_m and <a,b>=R_m, because b_S=P_(X∨q_S)a is its **actual orthogonal projection**. Let P=P_ξ act copywise, same actual ξ field in every copy. Its orthogonal complement gives ||(I−P)a||²=I and ||(I−P)b||²=I_b. Apply Cauchy to both orthogonal components:

    R_m = <a,b> ≤ sqrt(I I_b) + sqrt((U−I)(R_m−I_b)).

For U,R_m>0 put r=R_m/U, i=I/U, j=I_b/R_m≥τ. Divide by sqrt(U R_m), yielding sqrt(r)≤sqrt(ij)+sqrt((1−i)(1−j)). Write i=sin²α,j=sin²γ with α,γ∈[0,π/2]; right side cos(α−γ). Then α≥γ−arccos√r≥arcsin√τ−arccos√r. If r≤1−τ, the resulting nonnegative lower is zero. Otherwise the lower angle positive; take sine and square:

    **T_G≥I ≥ U ( sqrt(r τ)−sqrt((1−r)(1−τ)) )_+².**        (4)

This is exact projection-angle transport of a sparse retained canonical predictor; no estimate of hidden projection via nested earlier radii or harmonic mean is repeated. Positive payoff requires actual R_m/U>1−τ, equivalently W_(N−m)/U<τ. Small m with almost complete actual source retention can suffice even if small-erasure W_k is weak. Neither retained approximation nor threshold asserted universally; I_b and I need not have same spectrum or be independent. Degenerate U or R_m=0 gives no positive assertion.

## 4. Exact remaining source-specific obstacle

Equations (2) and (4) give two rigorous dimension-sensitive alternatives avoiding whole-block N in the exponential, at actual **sparse erasure** mass W_k or **sparse retention** mass R_m sufficiently high. They pay actual source-tilt logarithmic ratios, not assumed small. If all small erasures carry little W_k and no small retention reaches R_m/U near one, these routes give no useful fraction; monotonicity W_k alone does not supply either physical estimate. Even substantial U itself must still be related to actual surviving J. No all-pin common-cap lower (which can fail in actual coherent backgrounds), no generic gap/tensorization of p_X, no finite-history substitution, no source/J floor, no fabricated independence across hidden states. The source-specific sparse curve at growing physical radius/cutoff and eligible geometry, actual cutoff-compatible cumulative q>3, matching/cap/hidden/continuum and mass gap all remain unresolved. No training or Lean. Independent review requested.
