# Independent analytic C03 leaf: actual finite SU(2) site/link time reflection positivity

Project attribution: Uncle Ted. Worker-authored proof (not Dojo-selected), pending independent review/native formalization; no root or canonical graph edit. Base exact C02 commit 09ae829a2b75a572a26f6c91759693be54340786 and inherited finite C01. Reconstruction-first review 2f55334dd937aa497e30154db3d263cb192f2db3 established exact finite K factorization but explicitly did not establish C03 operator positivity. This fills that analytic step with a direct feature expansion and two precise half-cylinder decompositions. It is strictly finite regulator, not physical C04, uniform mass gap, or continuum.

## 1. Actual geometry and reflection maps

Use the actual root finite spatial dyadic torus Λ and time N=2^(t+2)=2m with m≥2. All times mod N. Write x_j∈M=SU(2)^(spatial positively oriented edges), h_j∈R=SU(2)^Λ for positively oriented temporal edges from j to j+1. All Haar factors normalized as C01. Let d(x) be the exact increasing-direction spatial action on one slice, and c(x,y,h) the sum of temporal plaquette defects with holonomy x_e h(head(e)) y_e^-1 h(tail(e))^-1. From the root actual rank/time-successor convention:
 
    L(x,h,y)=exp[-β(d(x)/2+d(y)/2+c(x,y,h))]
    K(x,y)=∫ L(x,h,y)dr(h).
    Z_N=∫∏_{j mod N} L(x_j,h_j,x_{j+1}) ∏ dm(x_j)dr(h_j)>0.

β≥0. For s∈{0,1}, define r_s(j)=s−j mod N, and raw reflection θ_s by

    (θ_s x)_j=x_{r_s(j)},   (θ_s h)_j=(h_{r_s(j+1)})^-1.

Because r_s(j+1)=r_s(j)−1, both reflections are true involutions on all positively oriented links. Reflecting temporal link reverses orientation, spatial link remains positive. The reversed temporal plaquette is inverse of original up to cyclic permutation (explicit inverse/cyclic calculation in reconstruction-first proof §2), hence its real trace and defect agree. Spatial action just reindexes. Product Haar is preserved by coordinate permutation and temporal inversion (compact normalized Haar is inversion invariant). Thus θ_s preserves actual Wilson probability. Define Θ_s F(u)=conj(F(θ_s u)).

**Site reflection:** s=0, fixed spatial slices j=0,m; positive half retains x_0,…,x_m and h_0,…,h_{m−1}. Negative reflected half overlaps on x_0,x_m only; there are no crossing temporal links outside the two halves.  
**Link reflection:** s=1, positive half retains x_1,…,x_m and h_1,…,h_{m−1}. Negative half retains reflected variables x_0,x_{N−1},…,x_{m+1} and reflected interior temporal variables h_{N−1}…h_{m+1}. The only unassigned raw links are the two whole temporal layers h_0,h_m, crossed by the reflection planes at time 1/2 and m+1/2. Each is inverted by θ_1. A link-positive cylinder is independent of these crossing links. This definition is essential, not cosmetic.

For both cases take any bounded complex Borel F on the stated half, in particular any gauge-invariant physical half-cylinder. We establish ∫ Θ_s F·F dμ_N≥0 (the integral is real). If a native interface prefers continuous tests, this is stronger; extension to half-measurable L² follows from bounded approximations, θ-invariance and Cauchy–Schwarz. The gauge action is the root actual g_tail U_link g_head^-1. Restricting this result to gauge-invariant tests is immediate; no global gauge fixing, temporal-gauge selection, or exterior pinning is introduced.

## 2. Site reflection: exact conditional square

Let B_F(u,v) be the integral over the positive half path with x_0=u,x_m=v of F times D_+(x,h)=∏_{j=0}^{m−1}L(x_j,h_j,x_{j+1}), integrating its m−1 interior spatial slices and m temporal layers under product Haar. By reflected inverse temporal plaquettes, the negative-half integral is exactly conj(B_F(u,v)): reverse the negative half to positive order, invert its temporal links, and use Haar invariance. The two copies of D_+ account for the full action: shared endpoint spatial terms receive two halves, all other spatial terms are counted once, all temporal plaquettes once. Fubini applies to bounded F and finite normalized Haar. Therefore

    Z_N ⟨Θ_0 F·F⟩ = ∫_{M²} |B_F(u,v)|² dm(u)dm(v) ≥ 0.

No positivity of K as an operator needed for site reflection. This is a separate exact lowest leaf.

## 3. Link crossings: construct positive separable features, without operator square roots

Write E=# spatial links and W(x)=exp(−βd(x)/2). Define z(x)∈R^(8E) by concatenated real and imaginary parts of unitary 2×2 entries of each link, scaled by 1/√2. The matrix unitary identity implies ||z(x)||²=E and z(x)·z(y)=Σ_e ReTr(x_e y_e^*)/2. Then

    a(x,y)=exp(−βE) exp(β z(x)·z(y))
    K(x,y)= W(x) W(y) ∫_R a(x,g.y) dr(g),

where (g.y)_e=g_tail y_e g_head^-1. This gives exactly the actual temporal plaquette since x_e (g.y)_e^-1=x_e g_head y_e^-1 g_tail^-1. Independently verify simultaneous action a(q.x,q.y)=a(x,y) by cancellation of g_head and trace conjugation; no assumption of independent exterior fields. Crucially, *all crossing temporal links are integrated* under their actual Haar factors. Since F is independent of those layers, product of the two K factors is exact. Fixing them at arbitrary values or assigning them to F would not justify the argument.

For integer n≥0 and word w=(i_1,…,i_n) in {1,…,8E}, define z_w(x)=∏_k z_{i_k}(x), empty product 1. Let c_n=e^(−βE) β^n/n!≥0. The finite truncation
     
    a_L(x,y)=Σ_{0≤n≤L} c_n Σ_{|w|=n} z_w(x) z_w(y)

converges uniformly to a. Indeed Σ_w |z_w(x)z_w(y)|=(Σ_i|z_i(x)z_i(y)|)^n≤E^n by Cauchy-Schwarz. Hence absolute tail bound uniform: e^(−βE) Σ_{n>L}(βE)^n/n!→0. Identical bound applies under all gauge maps because their matrix entries remain unitary with same norm. Haar left invariance, simultaneous gauge invariance and Fubini give
     
    ∫ a(x,g.y)dg = ∫∫ a(q.x,h.y)dq dh.

Reason: apply simultaneous q^-1 to a(q.x,h.y), then h↦q^-1 h preserves Haar. Use double averaging on each polynomial truncation to obtain true separated features
     
    φ_w(x)=W(x) ∫ z_w(q.x)dq,
    K_L(x,y)=Σ_{0≤n≤L} c_n Σ_{|w|=n} φ_w(x)φ_w(y).

Real continuous features; `K_L→K` uniformly by the bound and W≤1. Thus true K is PSD kernel (integrated quadratic form sum of squared complex moments), not merely positive pointwise. Gauge averaging is exact physical projection, not independent stochastic assumption: Haar P averages site gauge transformations, and averaged features are gauge invariant. This explicit expansion is suitable for finite-sum native work without spectral theorem, semigroup or Hilbert-Schmidt square-root prerequisites.

## 4. Link reflection: two crossing layers and double feature factorization

Define B_F(u,v) from positive raw path x_1=u,…,x_m=v, h_1,…,h_{m−1}, integrating all interior coordinates with F times ∏_{j=1}^{m−1} L(x_j,h_j,x_{j+1}). For m=2 there are no interior spatial slices; still one temporal layer. Reflect the negative half into positive order, invert temporal links, and call its endpoints u'=x_0,v'=x_{m+1}; factor is conj(B_F(u',v')). The unassigned temporal crossing h_0 and h_m integrate to K(u',u) and K(v,v') respectively. Every spatial term counted twice in half-weights at its two incident bonds, every temporal plaquette once. Consequently exact Fubini identity:
     
    Z_N ⟨Θ_1 F·F⟩ =
      ∫ conj(B_F(u',v')) K(u',u) K(v,v') B_F(u,v)
           dm(u')dm(v')dm(u)dm(v).

Replace both K by K_L. By finite expansion, reality of the features and Fubini the right side becomes
     
    Σ_(n,w),(p,z) c_n c_p |∫ B_F(u,v) φ_w(u) φ_z(v) dm(u)dm(v)|² ≥0.

All coefficients nonnegative; no complex sign ambiguity. B_F bounded by sup|F|, product measure probability, K_L uniformly converges and is uniformly bounded. Thus the truncated fourfold integrals converge to the exact integral with K, which is real nonnegative. Divide by actual Z_N>0. This proves finite link reflection positivity for the stated raw half algebra, and hence its gauge-invariant subalgebra, at every fixed root finite SU2 regulator and β≥0.

## 5. Genuine failures ruled out / scope

* Pointwise positive symmetric K alone never implies operator PSD (positive-entry symmetric [[1,2],[2,1]] has negative eigenvalue); need actual sign-positive expansion or equivalent argument above.
* Unqualified link-reflection positivity **including the crossing temporal link** is false for raw observables even at β=0. Then actual Wilson law is product Haar. A single temporal link h at time 0 is mapped to h^-1. Set F(h)=Im(h_11), real nonzero L² Haar (continuous and nonzero on an open set of positive Haar). For SU2 unitary inverse, Im((h^-1)_11)=−Im(h_11). Then E[conj(F(θ_1 h))F(h)]=−E[F(h)^2]<0. This is an actual raw-root β=0 counterexample to an overbroad C03 statement, not a counterexample for physical link-positive half algebra or Yang–Mills. Do not silently include crossing h in the positive half. No claim about separately constrained gauge-invariant crossing observables.
* No actual finite-β spatial-uniform spectral estimate here. Link/site C03 finite raw algebra analytic proof awaits exact formal encoding; C04 physical transfer/vacuum identification and continuum all remain separate.

## 6. Native-ready atomization (candidate, no native status changes)

RP01 actual r_s on Fin 2m: involution, r_s(j+1)+1=r_s(j); m≥2.  
RP02 raw θ_s link permutation and inverse; exact holonomy trace reversal via cyclic shift; Haar inversion/permutation and action invariance. (RP01, native C02 root)  
RP03 root reindexing into slice/marked temporal product Haar, exact Wilson density product L. (native C01, RP01; accepted analytical reconstruction)  
RP04 site half edge partition and boundary overlap x_0,x_m, reflected L path identity, B_F square. (RP02,RP03)  
RP05 real/imag matrix-entry dot/tracial identity and norm E, normalized feature coefficients. (native C01 SU2)  
RP06 finite dot-power sum over words; positive square moment identity; uniform exponential tail. (RP05)  
RP07 actual temporal link gauge action identity; simultaneous invariance of a; double Haar averaging and bounded real features. (native C02,RP05,RP06)  
RP08 finite link half geometry, crossing exactly h_0,h_m, test independence, Fubini identity. (RP01,RP02,RP03)  
RP09 finite double feature square identity; pass uniform limit, divide positive partition. (RP07,RP08)  
RP10 declare typed C03 as both finite quadratic form statements on exact supported complex cylinder classes; no bare Prop / trivial witness. (RP04,RP09)  
RP11 optional L² extension via density and reflection isometry, only if root needed. (RP02,RP10)  
RP12 C04 actual physical positive transfer operator, gauge-fixed physical subspace construction by averaging, vacuum and time clock; new pending stage, not C03 implication without checking. (RP10 plus physical construction prerequisites)

The first exact ready analytic leaves RP01/RP05 can run independently; chip native worker retains sole root/C03 edit ownership. This proof does not require earlier source covariance comparisons or physical gap assumptions. No training/GPU/compilation claimed.
