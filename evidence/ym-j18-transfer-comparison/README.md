# Finite mediator comparison for Wilson transfer compression (J.18)

**Author: Uncle Ted.**

Status: independent finite algebra lemma, not a proof of the Wilson-specific uniform comparison or the Yang–Mills mass gap. Reference: Shabir, Gunara, Faizal, [Spectral Convergence and Continuum Gap Persistence in Yang-Mills Theory](https://arxiv.org/html/2612.30552v1#A10), especially J.18 (1255), (1256), (1260). The published framework is conditional.

## 1. Exact cell restriction of the physical edge law

Let (X) be a finite probability space with strictly positive (μ_x), and let (K=P_b=J_1^*T_k^bJ_1) be a reversible Markov contraction on the slice, when this representation is available. Write (τ=ba_k>0). Its symmetric edge law is (M_{xy}=μ_x K_{xy}). For real or complex scalar (f), let

```text
E_K(f) = (1/2) sum_{x,y} μ_x K_xy |f_x-f_y|²
       = <f,(I-K)f>_μ.
```

For any finite partition into cells (X_i) of mass (p_i>0), set (μ_i(x)=μ_x/p_i) on (X_i). Define a **reflected physical kernel**

```text
K_i(x,y) = K(x,y) for y in X_i, y != x,
K_i(x,x) = K(x,x) + sum_{y outside X_i} K(x,y).
```

This kernel is stochastic and reversible for the true full conditional law (μ_i), not just a coordinate law with exterior frozen. For every (f),

```text
sum_i p_i E_{K_i}(f|X_i) / τ
  = (1/(2τ)) sum_i sum_{x,y in X_i} M_xy |f_x-f_y|²
  <= E_K(f)/τ.
```

No comparison to a reference gradient or heat-bath form has been asserted. This identity removes the intra-cell comparison cost if these are the chosen cell forms. Coarse conductance, coarse-to-physical gluing, uniform cell coercivity and the complement/cross-sector estimates remain separate.

## 2. Exact finite two-hop comparison (singular reference allowed)

Fix one cell, abbreviate its actual law to (μ), its reflected physical kernel to (K), and let (R) be a reference Markov kernel **stationary for this same full-cell law**. Reversibility of (R) suffices but is not necessary in the edge proof below. Let (q_{xy}=μ_xR_{xy}), a coupling with both marginals (μ).

Hypothesize a uniform common-mediator mass (α>0):

```text
s_xy = sum_z min(K_xz, K_yz) >= α
for every (x,y) with q_xy > 0.
```

If (q_{xy}=0), set (γ_{xyz}=0). Otherwise define

```text
γ_xyz = q_xy min(K_xz,K_yz)/s_xy.
```

This is a finite nonnegative path measure with first/last joint marginal (q). Its two edge marginals satisfy, exactly,

```text
sum_y γ_xyz <= (K_xz/α) sum_y q_xy = μ_x K_xz/α,
sum_x γ_xyz <= (K_yz/α) sum_x q_xy = μ_y K_yz/α.
```

The second equality uses stationarity of (R). Both may be applied even when reference transitions are singular relative to the physical edge law in a continuous-variable version. There is no assumption (M ≽ q).

By the elementary inequality (|f_x-f_y|^2le 2|f_x-f_z|^2+2|f_z-f_y|^2),

```text
E_R(f)
 = (1/2) sum_xyz γ_xyz |f_x-f_y|²
 <= sum_xyz γ_xyz (|f_x-f_z|² + |f_z-f_y|²)
 <= (2/α) sum_xz μ_x K_xz |f_x-f_z|²
 = (4/α) E_K(f).
```

Thus **E_K ≥ (α/4) E_R**. If (E_Rge ℓ_R Var_μ), then (E_K/τ ge (αℓ_R/(4τ)) Var_μ). This is the dimensionless bounded-form comparison required by J.18, with (η=α/4). The analogy with the actual blocked Wilson kernel requires actual measured/proven row overlap, not merely reference Poincaré.

### Uniform condition for continuous kernels

For rows with densities (p_x,p_y) against a common dominating measure, their common submeasure has density (min(p_x,p_y)). If the two full probability densities have reciprocal ratio bounded by (e^L) a.e., then (min(p_x,p_y)ge (p_x+p_y)/(1+e^L)), so the overlap is at least (2/(1+e^L)). If using only their regular parts restricted to a cell, require each restricted row mass at least (s_*>0); the same algebra gives (αge 2s_*/(1+e^L)). Extra reflection atoms are unnecessary. General measure-theoretic extension requires measurable choices of common submeasure and justified integrals; the proof above is exact for finite sums.

This avoids direct domination of a single-link heat bath by a smooth physical kernel, an invalid requirement because their joint edge laws can have different support.

## 3. Sharp r=2 sufficient local minorization

An alternative sufficient condition is ((K^2)_{xy}ge αμ_y) for all (x,y). Here (K) is self-adjoint and stochastic for (μ). The variance identity gives

```text
E_{K²}(f) >= (α/2) sum_xy μ_x μ_y |f_x-f_y|² = α Var_μ(f).
E_{K²}(f) = ||f||² - ||Kf||²
          = 2 E_K(f) - ||f-Kf||² <= 2 E_K(f).
```

Therefore (E_K(f)ge (α/2) Var_μ(f)). The direct two-hop path inequality alone gives α/4, while the self-adjoint algebra improves the constant to α/2. Crucially this power is the power of the **reflected local kernel**, not a claim (P_{2b}=P_b^2) for the blocked compression family.

## 4. Sweep normalization and aggregate path congestion

If there are (N) single-link reference updates, a normalized random-link kernel often has gap of order (1/N), so a fixed local comparison does not yield a volume-independent gap. Suppose instead (R_ℓ) are stationary single-link kernels, (w_ℓge0) are sweep/generator weights, and each admits a two-hop path measure (γ^ℓ) with endpoint marginal (μ R_ℓ), as in section 2. Define the aggregate oriented edge loading

```text
A_xz = sum_l w_l (sum_y γ^l_xyz + sum_y γ^l_yxz).
```

The same path estimate proves

```text
if A_xz <= C μ_x K_xz on all physical edges, then
sum_l w_l E_{R_l} <= 2 C E_K.
```

For an unnormalized sweep sum this requires (C) independent of the number of links; separately bounding each summand only gives (C=O(N)). Alternatively choose a stationary reference sweep/semigroup directly and prove a uniform overlap on its entire joint edge law. A fixed frozen exterior does not control the variance of its conditional expectation. Thus neither a local update gap nor positivity alone solves the physical-scale comparison.

## 5. Unblocked one-step Wilson estimate: what it can and cannot give

This is a derivation in the standard finite raw Wilson setting, **not an already certified estimate on the matching-scale blocked archive**.

Assume a fixed finite periodic spatial cubic lattice of side (Nge2), temporal gauge on a time-open cylinder with stationary vacuum selected by the infinite temporal boundary limit at this fixed cutoff, compact group (G) with faithful finite-dimensional unitary representation ρ, product Haar measure on positively oriented spatial links. Use the usual symmetric split raw one-time-step transfer kernel

```text
W(x,z) = exp[-S_sp(x)/2 - S_temporal(x,z) - S_sp(z)/2],
S_p = β(1-Re χ_ρ(U_p)/d_ρ).
```

Every plaquette term lies in [0,2β]. If x,y differ on only one positively oriented spatial link (all other spatial links fixed), at most four spatial plaquette occurrences are affected by that link, plus one temporal plaquette in the step. Consequently

```text
|log W(x,z)-log W(y,z)| <= (1/2)*4*(2β) + 2β = 6β
```

uniformly in z under this raw split. A residual gauge average that preserves these pointwise inequalities also preserves their ratio bound when integrated. To pass to a stationary Markov law assume the finite-volume strictly positive vacuum eigenfunction Ω satisfies

```text
r Ω(x)= ∫ W(x,z) Ω(z) ν(dz),  r>0.
```

Then integration gives reciprocal Ω(x)/Ω(y) bounds (e^{6β}). The Doob kernel row (K(x,dz)=W(x,z)Ω(z)ν(dz)/(rΩ(x))) therefore has two-sided ratio bound (e^{12β}). The common overlap estimate (2/(1+e^{12β})) is a **lower bound that degenerates** as β grows on the fine-cutoff ultraviolet trajectory; it does not prove the actual overlap degenerates or the gap vanishes. Restricting to reflected cells additionally needs a uniform stay bound.

The same raw row ratio persists under actual iterated Markov kernels by integrating the later kernel. This is not permission to identify powers of a compression with the compressed powers of a transfer operator. Genuine matching-scale blocked Wilson interactions, exact cell boundaries/large-field measures, and the fixed physical-time sweep comparison need separate verified uniform estimates. In particular the bound on the fine raw step is insufficient in physical units or with increasing volume.

## 6. Explicit counterexample to the missing automatic implication

On two states with uniform stationary μ, take (R=Π), full refresh, and (K_ε=(1-ε)I+εΠ) for (0<ε<1). (K_ε) is strictly positive entrywise, positive definite, reversible and stationary. For (f=(1,-1)),

```text
Var(f)=1, E_R(f)=1, E_{K_ε}(f)=ε.
min-row-overlap = ε.
K_ε^r centered gap = 1-(1-ε)^r <= r ε.
```

For any fixed r or physical duration τ, no uniform positive comparison constant follows from identical law, reference gap, positivity, injectivity and reversibility. This is an abstract counterexample to an automatic inference, not a counterexample to Wilson Yang–Mills.

## Exact target still open

For the **actual** physical compression of the same blocked, tuned Wilson family, prove full-cell uniform overlap for a uniformly gapped reference at matching physical time, or a uniform aggregate path congestion inequality for a sweep-normalized local reference, including all positive-mass large-field cells and exterior histories. Combine with a genuine coarse/bridge margin and independent complementary-sector and continuum estimates. The finite comparison lemma is rigorously proved above; obtaining those physical inputs remains the substantive mathematical work.
