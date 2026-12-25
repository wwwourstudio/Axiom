# True reflected-cell gap via conditional two-sample blocks

Author: Uncle Ted.

Status: exact analytic route under stated hypotheses, no new Lean compilation in this branch. Actual Wilson uniform inputs remain open. This attacks the full reflected within-cell gap, distinct from merely controlling one low-loop projected cut.

## 1. Use the physical edge measure, not a fictitious local transition

Let (X, μ, P) be the actual reversible normalized physical transfer kernel with stationary μ. Fix true measurable cell C of positive mass; m=μ(·|C). The reflected kernel is K(x, dy)=P(x,dy)1_C(y)+(1-s(x))δ_x(dy), where s(x)=P(x,C). Let sbar=E_m s>0. Introduce probability edge measure
ρ(dx,dy)=m(dx)P(x,dy)1_C(y)/sbar.
It is symmetric by reversibility. Its common marginal is ν(dx)=s(x)m(dx)/sbar; its normalized conditional kernel Q(x,dy)=P(x,dy)1_C(y)/s(x) wherever s>0, reversible for ν. Exact reflected Dirichlet identity:
E_K(f,f)=sbar E_Q(f,f)=sbar/2 E_ρ[(f(X)-f(Y))²].
Since Q is a conditional distribution, D=E_ρ Var(f(Y)|X)=Var_ν(f)-Var_ν(Qf). Always E_Q≥D/2. This construction compares actual same-cell physical edges, not singular heat bath rows to globally smooth physical rows.

## 2. Conditional block residual and full-cell gap

Choose L target-coordinate blocks A_j (overlap allowed) with exteriors V_j=Y_{A_j^c}. Cell support need not be rectangular; each conditional fiber is actual restricted cell support. Require independently derived:
- (W1) s≥s0>0 m-a.e., uniform.
- (W2) conditional maximal correlation ρ(X,Y_{A_j}|V_j=v)≤r<1 for ν-a.e. v, uniformly j. It suffices to prove conditional residual variance ≥(1−r²) Var(f(Y)|V_j=v) for functions of the target fiber; below are independent channel bounds for W2.
- (W3) actual full-cell approximate variance tensorization across the chosen blocks: Var_m f≤C_AT ∑_j E_m Var_m(f|V_j), C_AT≥1 as a conservative normalization. Uniform L bounded independently of lattice/volume and C_AT finite.

By total variance conditioning, D≥E_ρ Var(f(Y)|X,V_j)≥(1−r²) E_ν Var(f(Y)|V_j). Moreover ν≥s0 m/sbar, so
E_ν Var(f|V_j)=inf_{g(V_j)} E_ν (f-g)²≥(s0/sbar) E_m Var(f|V_j).
Average j and apply W3:
D≥(1−r²)s0/(sbar L C_AT) Var_m f.
Thus E_K≥a/2 Var_m f, a=s0(1−r²)/(L C_AT). This is a genuine within-cell comparison but depends on actual W1–W3. A singleton-per-link choice L→∞ does not yield uniform gap by this argument.

### Sharp square-root version

Center f in ν. By Cauchy, with V=Var_ν f>0,
E_Q=V−〈f,Qf〉_ν≥V−sqrt(V(V−D))=D/(1+sqrt(1−D/V)).
Since ν≤m/sbar (s≤1), V≤Var_m f/sbar. Therefore D/V≥a. Multiply by sbar and use the previous lower bound on D:
**E_K(f,f)≥(1−sqrt(1−a)) Var_m f.**
V=0 implies Var_m f=0 under W1, so no division issue. This strengthens a/2 and needs only reversible Q, not positivity of Q. If W3 is instead proved for ν with constant C_ν, the same reasoning gives λ_K≥s0[1−sqrt(1−(1−r²)/(L C_ν))]. If C_ν chosen conservatively ≥1, the square roots are defined. The W3 input is a stationary cell conditional factorization, not the physical gap one seeks; W2 is an actual conditional physical channel estimate, not a global operator gap assumption. Both need independent proofs.

### Necessary stay condition in atomless cells

For m atomless, a uniform reflected gap λ>0 necessitates ess inf_C s≥λ. Indeed any A⊂C of small positive m(A) gives E_K(1_A,1_A)=∫_A m(dx)P(x,C\A)≤∫_A s dm, while Var_m 1_A=m(A)(1−m(A)). If s≤λ−ε on a positive-mass set, take arbitrarily small positive A inside it; contradiction. Thus low-stay true cells cannot have uniform reflected full-cell gap. This is a mathematical obstruction to an arbitrary fine partition, not an argument against the global Yang--Mills gap (global transitions may leave and return to cells). Need choose genuinely robust cells or a different decomposition if W1 is false. For atomic measures the small-set qualification matters.

## 3. Independent local channel condition for W2: paired-source affinity

Fix a block fiber V=v. Write ν_v(du) for conditional law of target coordinates U=Y_A. Let H_u(dx)=Law(X|Y=(u,v)) under ρ, H_v=∫ν_v(du)H_u. Assuming standard Borel dominated conditionals, write h_u=dH_u/dH_v; for finite state this is ordinary conditional probabilities. In actual positive kernel case the densities are explicit and positive on common support.

The conditional law of U given X=x,V=v is h_u(x)ν_v(du). Its integrated conditional variance is exactly
E_{X|v} Var(f(U,v)|X,V=v)
= (1/2) ∫ν_v(du)ν_v(du') (f(u,v)−f(u',v))² ∫h_u h_{u'} dH_v.
Cauchy gives ∫h_u h_{u'} dH_v≥(∫sqrt(h_u h_{u'}) dH_v)².
Consequently a uniform **local paired-source Hellinger affinity**
Aff(H_u,H_{u'})≥η>0 for ν_v⊗ν_v-a.e. pairs in the same actual fiber implies W2's variance residual with 1−r²=η². This is a two-sample path comparison on the fiber, but the common source may traverse the entire cell. No comparison between full-transfer densities and delta-supported single-link heat bath is needed.

For physical normalized ground-state Doob transform P(y,dx)=k_b(y,x)Ω(x)dμ_base(x)/Ω(y), symmetry and reflection give exactly
H_u(dx)=Q(y,dx)= [Ω(x)k_b(y,x)1_C(x)dμ_base(x)]/[∫_C Ω(z)k_b(y,z)dμ_base(z)], y=(u,v).
The global Ω(y) and unknown ratio of source/target vacuum factors cancel. If
osc_{x∈C} log[k_b(y,x)/k_b(y',x)]≤D_A
uniformly for target y,y' in same fiber, then positive likelihood ratio oscillation is ≤D_A, hence by likelihood envelope (InfluenceAtoms.lean scalar and expectation algebra), TV(H_u,H_{u'})≤tanh(D_A/4). So Aff≥overlap≥1−tanh(D_A/4)=2/(1+exp(D_A/2)). This uses only boundary variation of actual transfer, not global row moment, and can yield explicit W2. It is **not** required across every pair of unrelated full cell configurations.

### Bare Wilson boundary estimate and its limitation

For homogeneous positive one-step transfer k_1 and b-step composition k_b, the ratio k_b(y,x)/k_b(y',x) is a weighted average of k_1(y,z)/k_1(y',z), weights proportional to k_1(y',z)k_{b−1}(z,x). Thus the one-step uniform lower/upper ratio, including source-only spatial half-weight, carries through to fixed physical b. Its log oscillation bound also carries through; source-only constant cancels. For Wilson temporal gauge one-step kernel the source variation changes one temporal plaquette per changed spatial link. Normalized plaquette score Re tr(U)/N∈[−1,1], so with m changed links the temporal log ratio is within ±2βm, yielding D_A≤4βm. Gauge projection by positive integration over same intermediate gauges preserves pointwise comparisons when the state representatives and gauge quotient are fixed. Spatial half-action contributes only a y/y' ratio, independent of x. For anisotropic couplings or multiple local incidences, sum the actual affected coefficients instead.

More finely, if d_e=||y_e−y'_e||_F in fixed gauge, score difference ≤d_e/sqrt(N), hence D_A≤(2β/sqrt(N))∑_{e changed}d_e. This yields a fixed coefficient for uniformly bounded total diameter O(β^−1) in the fiber. But such narrow bins may violate W1, and macroblocks containing many links give a useless exp(−O(βm)) affinity from the crude estimate. Fixed physical b does not itself remove that deterioration. Do not infer the uniform W2 from bare Wilson action.

## 4. How bounded macroblocks could avoid extensive overlap

A stronger channel route than pair affinity is conditional variance contraction, not uniform full-row overlap across a macroblock. If given V=v the actual channel joint law factors into independent coordinate pairs (X_l,U_l), and each one-pair centered conditional expectation norm ≤r<1 uniformly, then product conditional expectation on centered L² has norm ≤r, independent of number of pairs (orthogonal tensor decomposition into constant/centered factors; every centered tensor has at least one contractive factor). Independent unrelated source coordinates do not change the norm. Thus W2 can remain uniform even when affinity of two opposite macroblock configurations is exponentially small. This product example is a criterion, not the actual Wilson product claim.

More generally if actual fiber joint law ρ_v dominates a comparison product joint law ρ_v^0 by factor a0>0, and actual target marginal ν_v≤b0ν_v^0, then
inf_g E_{ρ_v}(f(U)-g(X))²≥a0 inf_g E_{ρ_v^0}(...)²≥(a0/b0)(1−r_ref²) Var_{ν_v}f.
Full joint comparison constants may themselves grow extensively, hence require actual bounded conditional interactions or use the independent B-block weighted influence route in BLOCK-CONDITIONAL-ROUTE.md, now applied to true *restricted joint cell fibers*. Ω factors, restriction support and blocked effective interactions all matter; a color class independent under bare Wilson conditionals need not remain independent under these actual ground-state tilted conditional laws.

## 5. Bottom-level real open gates

W0: true cell, exact physical normalized kernel, reversible base law, calibration. W1: actual uniform reflected stay (necessary for full-cell gap on atomless cells). W2a: actual conditional effective action/support of restricted edge law. W2b: uniform local paired-source affinity or independently derived conditional block contraction across a bounded number of macroscopic blocks; crude temporal score bound fails at large β/m. W3a: cell stationary marginal/conditional compatibility, including large-field cells. W3b: uniform approximate variance tensorization from actual spatial interactions or overlap-factorization, not assumption of target physical gap. Then W4: above finite/measure conditional two-sample inequality gives explicit local reflected λ. Integrate it with native A12 decomposition and actual projected cut constants. Complement, calibration, and continuum gates remain separately open.

This path avoids a global Ω moment, global uniform row overlap and an N-normalized random-link update. It does not itself establish the required physical bounds. See BOTTOM-UP-LEDGER.md A2–A6, ROW-TILT-OBSTRUCTION.md, BLOCK-CONDITIONAL-ROUTE.md, and [Lüscher's lattice lecture transfer construction](https://luscher.web.cern.ch/luscher/lectures/LesHouches88.pdf). Conditional-analysis status only.
