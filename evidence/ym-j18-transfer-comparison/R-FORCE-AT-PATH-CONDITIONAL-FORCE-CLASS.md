# JEPA problem-only R-FORCE-AT: actual conditional path force-class AT

Author: Uncle Ted.

**Provenance:** actual learned-teacher problem-only directive R-FORCE-AT in Axiom 52084c2d5c8b33ae815c527a72ead6c641b282ab (teacher checkpoint 6283fb56..., registry frozen before outcome 4aa96898..., after-course native learner f44abf5f..., 2/6). Predicted native acceptance proxy 0.281174492 is not a physical success probability. This worker independently chose and derived the following conditional path force-class proof, not a prescribed technique or model-generated formal proof. No native compilation claimed.

**Status:** proves the exact requested order C=o(L/β²) for the *conditional interior-path fluctuation part* of actual pinned Wilson force, in independent straight-path geometry and amplification regime β=O(log L). It does NOT bound collective conditional exterior mean force, so original full force-class AT remains unresolved. All constants below are finite analytic, uniform in spatial volume for the stated local subgate. No physical mass-gap claim.

## 1. Actual geometry, conditional path chain, and coefficient

Take finite nondegenerate periodic SU(2) Wilson lattice, normalized product Haar, independent straight retained source paths of length L at one spatial time slice (G.7). Trim first/last at least two fine edges (fixed r0 total per path), select contiguous interior of m=L−r0 edges. Geometry: a plaquette meeting selected interior meets **no other retained path edge**. Opposite spatial parallel edge differs by one transverse fine coordinate, not another coarse mesh line; perpendicular edges at strictly interior longitudinal positions are not on other mesh paths; collinear adjacent edges cannot share a plaquette; time-zero spatial path has no other source path at adjacent fine time. Require regular mesh L large and nondegenerate periods; nonstandard overlaps not covered. Consequently selected raw fine links globally do not share a plaquette. Condition all nonselected fine exterior ξ. Each selected link independent actual vMF with density proportional exp(κ_j a_j·U_j), unit center a_j, strength 0≤κ_j≤6β (six incident plaquettes; κ=0 arbitrary center). Retained path endpoint V pins product of selected contiguous segment up to fixed exterior pre/suffix, paths conditionally independent given ξ,V.

Within one selected segment, let P_j prefixes from selected start, P_0=1, P_m fixed by V and exterior. Define center product A_0=1, A_j=A_{j-1}a_j, and P_j=Q_j A_j. Then U_j=P_{j-1}^{-1}P_j. Quaternion scalar trace cyclic gives
a_j·U_j=Re(a_j^{-1}A_{j-1}^{-1}Q_{j-1}^{-1}Q_j A_j)=Re(Q_{j-1}^{-1}Q_j)=Q_{j-1}·Q_j.
Product prefix Haar preserved by right multiplication with fixed exterior A_j. Thus actual pinned path law is inhomogeneous isotropic S³ nearest-neighbor chain with endpoints Q_0=1,Q_m fixed and density ∝exp(Σ κ_j Q_{j-1}·Q_j) product prefix Haar. Unpinned increments W_j=Q_{j-1}^{-1}Q_j independent central vMF p_{κ_j}(W)∝exp(κ_j Re W). Fixed endpoint density q=p_{κ_1}*...*p_{κ_m}, central.

Selected normalized spread source twist Q_j(t)=exp((j/m)t X)Q_j for unit quaternion Lie generator X (original selected segment direction conjugated by fixed initial unselected path transport, preserving unit norm). Action S(t)=Σ κ_j(1−Re(Q_{j-1}^{-1}exp(tX/m)Q_j)). Thus bond-current force
F=S'(0)=−m^{-1} Σ κ_j Re(Q_{j-1}^{-1}X Q_j),
and S''(0)=m^{-2}Σ κ_j Re(W_j), since X²=−1.
For free interior prefix Q_j, F affine =b_j + B_j·Q_j, because left multiplication by X is skew-symmetric R⁴ and isometric:
**B_j=m^{-1} X(κ_j Q_{j-1}−κ_{j+1} Q_{j+1}).**
The true conditional Q_j law given other prefixes is vMF with staple κ_j Q_{j-1}+κ_{j+1}Q_{j+1}, strength ≤2κ_max≤12β. For nonunit source direction all quadratic variances scale by ||X||².

## 2. Explicit vMF affine variance lower bound and mean defect

For unit S³ vMF with strength k≥0 and direction a, radial x=a·q, u=1−x. Haar coordinate density proportional sqrt(u(2−u)); vMF tilt e^{-k u}. For k≥2, intervals I1=[1/(4k),1/(2k)] and I2=[1/k,3/(2k)] lie in u≤3/4. Denominator ∫_0² e^{-ku}sqrt(u(2−u))du≤sqrt2 Γ(3/2) k^{-3/2}. Numerator on I1 ≥ e^{-1/2} (1/(2sqrt k))(1/(4k))= e^{-1/2} k^{-3/2}/8. On I2 ≥e^{-3/2} (1/sqrt k)(1/(2k))=e^{-3/2}k^{-3/2}/2. Thus probabilities p1,p2 fixed positive respectively (ratios of these constants to sqrt2 Γ(3/2)). Pair variance identity Var(u)=1/2 E(u−u')² with independent copies yields Var(u)≥p1p2/(4k²). For unit v⊥a, angular symmetry gives Var(v·q)=E(1−x²)/3≥p1/(12k), since u∈I1 ⇒ u(2−u)≥1/(4k). Radial/tangential covariance cross terms vanish by symmetry; for 0≤k≤2 density relative Haar ≥e^{-4}, covariance ≥e^{-4}/4 I by variational variance. Hence universal c0>0 (minimum of displayed constants suffices) so for any affine coefficient B∈R⁴,
**Var_{vMF(k)}(B·q) ≥ c0 ||B||²/(1+k)^2.**

Let m(k)=E_vMF x. m(k)∈[0,1], derivative m'(k)=Var(x)≤1, m(0)=0 ⇒ m(k)≤min(1,k). Lower defect 1−m(k)=E u≥p1/(4k) when k≥2; when k≤2 by density lower ≥e^{-4} E_Haar u=e^{-4}. Thus universal c1>0,
**1−m(k)^2 ≥1−m(k) ≥ c1/(1+k).**
For k=0 all formulas valid. Related affine reverse PI (not needed for next ratio): radial integration by parts on S³ gives k E(1−x²)=3 E x, hence radial gradient energy ≤3/k for k≥2, tangent gradient≤1; combine above covariance lower bounds by radial/tangent decomposition for E||∇(B·q)||²≤C(1+k)Var(B·q). Known vMF PI≤1 gives opposite direction.

## 3. Uniform actual pin amplitude from unused factors

Inherited straight-path conditional product Haar amplification (e1e463f, CONDITIONAL-ROW-OSCILLATION-FORCE; true local factor minorization and density smoothing) gives the following for selected m=L−r0 chain even after removing any up to 3 increment factors: convolution density relative Haar differs from 1 by at most ε=ε(L,β), uniformly actual exterior strengths/centers, with ε stretched-exponentially small when β=O(log L). For centered pκ factors this follows directly from same class of local densities. Require ε≤1/4 and
**ε ≤ (m−1)/(m² (1+κ_max)).**
These hold in stated asymptotic regime. If amplification not available (short L, other β scaling, nonindependent geometry), this proof does not claim target. Fixed values of removed increments interleaved in product rotate remaining central variables by conjugations, preserving their laws, and multiply final product by fixed group elements; endpoint density bounds therefore still hold.

Thus true conditional marginal of any two fixed increments given endpoint relative to their unpinned product laws lies between (1−ε)/(1+ε) and reciprocal by Bayes (remaining product density numerator, full endpoint q denominator). In particular ≥3/5.

## 4. Actual within-path AT denominator lower bound

Define
s_j=κ_j²/(1+κ_j), W=Σ_j s_j.
Since Q_{j-1}^{-1}Q_{j+1}=W_j W_{j+1}, norm² of coefficient B_j depends only two adjacent increments. Before endpoint pin, independence and central mean m_j=m(κ_j) give
m² E||B_j||²=κ_j²+κ_{j+1}²−2κ_jκ_{j+1}m_j m_{j+1}
=κ_j²(1−m_j²)+κ_{j+1}²(1−m_{j+1}²)+(κ_jm_j−κ_{j+1}m_{j+1})²
≥c1 (s_j+s_{j+1}).
This uses noncommutative independent quaternion products; expectation of each W scalar m_j and rotations cancel norm. Pinning keeps lower ≥(3/5) times by Section 3. True vMF conditional covariance lower Section2 applied to affine coefficient at each interior prefix (strength≤2κ_max) gives
D_path := Σ_{j=1}^{m−1} E_pin Var(F | all other prefixes)
≥ c0/(1+2κ_max)^2 Σ_j E_pin ||B_j||²
≥ **(3 c0 c1 / 5) W / [m² (1+2κ_max)^2]**.
Each bond included at least once (m≥2). If W=0 all κ=0, F=0 and ratio trivial. This lower bound is relative to actual force coefficients and handles κ small/zero, not a uniform denominator assumption.

## 5. Actual numerator upper bound with relative small-strength pin errors

Log endpoint derivative identity along source twist gives
Var_pin F = E_pin S'' + D_X² log q(V') (V' center-adjusted endpoint).
Need relative upper O(W/m²), not generic ε additive (would fail all κ tiny).

### 5a. Relative one-increment pin expectation

For each j choose i(j)≠j of smallest strength among others. p_κ normalization implies ||p_κ−1||_1≤min(2,e^{2κ}−1)≤C_2 min(1,κ), with universal C_2=e² sufficient. Convolution of all factors except j:
q_{-j}−1 = (p_{κ_i}−1)*(q_{-i,-j}−1),
since normalized Haar convolution cancels terms of integral zero. By Section3, sup norm≤C_2 ε min(1,κ_i). Full endpoint q is convolution average of q_{-j}, same bound. Conditional W_j density ratio to p_j = q_{-j}(fixed endpoint argument)/q(full endpoint), q≥1−ε≥1/2. Hence ratio differs from 1 by at most 4 C_2 ε min(1,κ_i), uniformly w_j. Thus
E_pin Re W_j ≤ m(κ_j)+4 C_2 ε min(1,κ_{i(j)}).
Sum κ_j times this. First term ≤Σ κ_j min(1,κ_j)≤2W. For all j except a chosen global minimum, κ_i≤κ_j so κ_j min(1,κ_i)≤2s_j; for the minimal j, second-smallest i gives κ_j min(1,κ_i)≤2s_i. Thus total ≤4W. Consequently
E_pin S'' ≤ (2+16 C_2 ε)W/m².
Works when several κ zero: if product contains uniform p0 then corresponding convolution error exactly zero; any zero term contributes zero. No assumed lower staple magnitude.

### 5b. Relative log endpoint Hessian

Central pκ factors commute in convolution. Let i,j be two smallest strengths (distinct). Arrange q=p_i * q_rest * p_j. On compact group central q, left/right derivative along same generator coincide, so D_X² q = D_left D_right q. Left derivative of convolution acts first factor; right derivative acts last. Hence
D_X² q = (D_left p_i)*q_rest*(D_right p_j).
Each Haar derivative integrates zero; replace q_rest by q_rest−1. L¹ derivative norm ≤κ_i (differentiate exp κ Re W along unit X), analog κ_j. Thus
||D_X² q||∞≤κ_i κ_j ε.
Since q≥1/2, D_X² log q≤2 ε κ_i κ_j (negative square dropped). Two smallest product≤κ_second²≤Σ κ_l²/(m−1)≤(1+κ_max)W/(m−1). With Section3 ε threshold, get
D_X² log q≤2W/m².
For zero κ smallest derivative zero, correct. Combining 5a-b:
**Var_pin F≤(4+16 C_2 ε) W/m².**

## 6. Conditional path force-class AT and genuine original full denominator

Sections4-5 imply
**Var_pin F ≤ C_3 (1+2κ_max)^2 D_path ≤ C_4 (1+β)^2 D_path**
with fixed universal constants. For β=O(log L), C_4(1+β)^2 = o(L/β²). This is actual requested force-class scale on each conditionally independent interior path bridge, not an all-functions AT and no unknown spectral PI of bridge assumed.

Return to actual original spread coarse force F_X^{spread} with prefix weights j/L across all full straight paths and arbitrary collective X. Given pinned V and full exterior ξ (all not selected), original unselected prefix products before selected segment fixed by exterior; those after segment fixed by V and exterior suffix. Plaquettes not touching selected links therefore contribute deterministic conditional force. By Section1 geometry, every plaquette touching selected interior has no other retained path edge; only that selected derivative contributes, and standard spread weights 1/L rather than selected normalization 1/m. Thus
F_X^{spread}|(ξ,V)=constant(ξ,V)+Σ_c (m_c/L) F_{X_c}^{path}.
Path bridge independence gives within-exterior conditional variance sum. Each interior selected prefix variation changes only adjacent selected raw links, so exterior unchanged and measurable w.r.t all other full pinned prefix coordinates; its conditional law is exactly path prefix law. Actual full force's single-fiber-site conditional variance at such prefix is (m_c/L)^2 conditional path force variance, other terms fixed. Therefore for original full AT denominator D_full(F)=Σ_{fiber sites i} E_{μ_V} Var(F|all other fiber coordinates),
**E_{ξ|V} Var(F_X^{spread}|ξ,V) ≤ C_4(1+β)^2 D_full(F_X^{spread}).**
This eliminates within-path fluctuation part in precisely requested AT ratio, uniformly in all retained values/exteriors/volume satisfying geometry. Stronger than prior volume-free direct numerator only.

## 7. Exact remaining open R-FORCE-AT leaf

Law total variance still requires
Var_{μ_V} F_X^{spread}=E Var(F|ξ,V)+Var_{ξ|V}( E[F|ξ,V]).
The second collective exterior-mean variance is not controlled by Sections1–6. Previous exterior score decomposition identifies selected mean r_i=−∂log q_i(V_i|ξ) extremely small coordinatewise, but conditional ξ|V may correlate path means over arbitrarily large spatial volume; original spread mean additionally same as selected mean after fiber IBP (difference mean zero globally; condition on ξ may differ by deterministic terms, so use **actual original mean** in this remainder). Do not infer full ratio from conditional path proof or local vMF inequality. Need independent actual exterior force mean covariance / full denominator comparison (or other full physical retained gap criterion). Tiny fixed-coordinate score and product conditional paths alone permit logical latent-mixture obstruction (not actual Wilson proof or counterexample).

This machine problem-only task has therefore **partially advanced**: actual path-conditional force class order proved, full uniform force-class AT C=o(L/β²) still unresolved. All-time physical decay, hidden center/complement, continuum construction remain separate. No extrapolation of support-limited or strong-coupling results.

Sources: previous R-FORCE-AT-D1-EXTERIOR-SCORE-DECOMPOSITION.md, actual straight-path minorization and e1e463f conditional oscillation note, original learned problem-only trace 52084c2d. Author: Uncle Ted.
