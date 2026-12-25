# Actual endpoint local return via one-step extension; bounded-axis fiber assembly

Author: Uncle Ted.

**Status:** exact conditional analytic reductions for W2 actual exceptional-row return and bounded-coordinate fiber channel. New physical repairable-exterior probabilities, true coordinate support and stationary density bounds remain RED; not a uniform Yang--Mills mass gap. No new Lean compilation.

## 1. Why extend the physical path one step

Let actual normalized physical Doob chain P_1 from positive Wilson transfer groundstate Ω at fixed finite lattice. True reflected cell C and selected target set G⊂C. For x∈C,
K_C(x,G)=P_b(x,G)+[1−P_b(x,C)]1_G(x).
For x∈B=C\G the second term vanishes. If s(x)=P_b(x,C)>0, then K_C(x,G)=s(x)Pr(Y_b∈G|Y_0=x,Y_b∈C).

Under one-step further extension, sample actual P_1 path through Y_{b+1}; integrating last coordinate recovers the same Y_b law by row normalization. Path density, conditional on Y_0=x,Y_b∈C, is proportional to
Ω(Y_{b+1}) [∏_{l=1}^{b+1} k_1(Y_{l-1},Y_l)] 1_C(Y_b)
with constant independent of interior variables. Thus Y_b is now an actual intermediate Wilson slice. For b≥1, select one spatial link z at time b; condition all other variables (including Y_{b+1}, and retained time links if using gauge projection). Terminal Ω is independent of z. The event C restricts z to its **true fiber** C_v, where v is conditioned exterior. Conditional SU(2) law is exactly ν_v(dz) ∝ exp(β κ a·z)1_{C_v}(z)dHaar(z), with S=Σ w_j a_j, W=Σw_j, κ=||S||≤W and a=S/κ when κ>0. This is actual endpoint conditional distribution in physical transition, not an invented endpoint raw-to-Doob tilt.

## 2. Uniform local good repair probability under an explicit exterior event

Let preferred spatial staple a0 (independent of z) determine one actual spatial plaquette defect d(z,a0)=1−a0·z. For β≥1 define local good event d(z,a0)≤2(1+D0)/β. Suppose for conditioned exterior v:
1. κ≥κ0>0;
2. 1−a·a0≤D0/β;
3. true C_v contains Haar cap {z:1−a·z≤1/β} (a.e.; sufficient subset with fixed fraction also works).
Then the cap lies in C_v∩G_local by quaternion triangle:
d(z,a0)=||z−a0||²/2≤||z−a||²+||a−a0||²≤2(1+D0)/β.
If there are several preferred staples involving z, the same assertion holds for all when each alignment bound holds with D0.

For cap coordinate u=1−a·z, normalized Haar density (2/π)sqrt(u(2−u)). Cancel exponential exp(βκ) and density constant in ratio. On cap u≤1/β, e^{-βκu}≥e^{-W}, sqrt(2−u)≥1. Thus good-cap integral ≥ (2/3)e^{-W}β^{-3/2}. Full row denominator (upper bound on truncated C_v denominator) ≤sqrt2 Γ(3/2)(βκ)^{-3/2}≤sqrt2 Γ(3/2)(βκ0)^{-3/2}. Therefore
**ν_v(G_local) ≥ c_ex = 2 e^{-W} κ0^{3/2}/(3 sqrt2 Γ(3/2)) >0.**
The bound depends on incidence weights and κ0, not β or total volume. If C_v contains only a fraction ζ>0 of the cap Haar volume, multiply c_ex by ζ (same uniform lower integrand). The full cap denominator bound is independent of Ω.

Now explicit open physical event: under actual extended Doob bridge starting at any x in B, conditioned on Y_b∈C, let good-exterior repairability (1–3 and all other required G geometry already satisfied) have probability ≥η>0 uniformly. With W1 actual stay≥s0, integrating over posterior exteriors gives
**K_C(x,G)≥s0 η c_ex**.
This gives the exact escape ε used in within-cell high-mode gluing (W2-CONDITIONAL-TAIL-AND-PATH.md B). If G global requires many defects, either all unchanged constraints hold on good-exterior event, or independently prove a bounded number of sequential local repair probabilities and final G membership with correct subsequent physical transfer time. Do not multiply local probabilities across N constraints blindly. The result is an independent geometric route toward actual escape, not assuming spectral gap.

RED: posterior probability η for every bad starting row in true anchor cell, actual cap inclusion or volume fraction in fibers, actual center alignment and curvature. Bare Wilson arbitrary exterior cannot guarantee η: opposite staples can cancel and anchor constraints can exclude the repair ball. Stationary average O(1/β) can show repairability for many ordinary exteriors if cap support independently verified, but may not control posterior exteriors of rare bad rows. This is precisely why average alone did not close the physical leaf.

## 3. Axis-by-axis bounded-dimensional target fiber (not N-site summation)

The one-dimensional weighted Fisher proof in W2-CONDITIONAL-TAIL-AND-PATH.md C assumes actual interval fiber density and per-fiber average; higher-dimensional direct interpolation leads nonintegrable t^{-d/2}. A valid bounded-axis replacement is conditional residual assembly, not pretending random full-coordinate paths have bounded congestion.

Fix actual W2 macroblock exterior v and suppose target fiber U=(U_1,...,U_d) with **d uniformly bounded**, true rectangular chart I_1×...×I_d, and ν_v density relative to independent product probability λ=⊗ uniform(I_k) satisfying 0<a≤dν_v/dλ≤b<∞. Then product Efron--Stein (variance tensorization) and variational conditional variance give
Var_{ν_v} f ≤ b Var_λ f ≤ b Σ_k E_λ Var_λ(f|U_{-k}) ≤ (b/a) Σ_k E_{ν_v} Var_{ν_v}(f|U_{-k}).
This is an actual conditional factorization if density comparison is verified.

For each k condition additionally on target U_{-k}=w. Suppose the one-dimensional fiber has actual interval support, uniform density comparison, side length c/√β and conditional bridge defect average bound as in C, yielding W2 residual coefficient η_axis²>0 for every f, uniform v,w,k. Then by conditioning monotonicity,
D_v=E Var(f(U)|X,V=v) ≥ E Var(f(U)|X,V=v,U_{-k}) ≥ η_axis² E_{ν_v} Var(f|U_{-k}).
Average k, combine tensorization:
**D_v ≥ [a η_axis²/(b d)] Var_{ν_v} f.**
Thus conditional max correlation r²≤1−a η_axis²/(b d) uniformly on bounded-dimensional chart, circumventing the higher-dimensional interpolation singularity. The resulting W2 coefficient depends on d bounded, not N sites. Conditioning U_{-k} uses actual reverse-source law H_u, same kernel and actual fiber; changing conditioning must not silently replace target law.

Nonrectangular cell supports may invalidate product comparison. One-dimensional actual conditional support/density and defect averages still need proof, as does robust choice of a bounded number of macroblocks. If this is repeated over O(N) independent singleton links, the global L factor in reflected gap criterion may kill uniformity; use independently derived macroblock channel coherence or a bounded-scale overlapping decomposition rather than counting each link as a macroblock. No claim of general gauge-quotient coordinate product or full W2 is made.

Source: W2-STATIONARY-ACTION-BOUND.md, W2-ACTUAL-STAPLE-FISHER.md, W2-CONDITIONAL-TAIL-AND-PATH.md. Author attribution: Uncle Ted.
