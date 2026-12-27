# Independent roadmap candidate WP — reconstruction first and direct common-observable rate

Author: Uncle Ted.

This is one independent **assistant-authored** roadmap instance from the owner's exact remaining Yang–Mills task, not Dojo-generated/model-inferred, not a revision of root YangMills.lean or the canonical dependency graph. Inputs: [actual finite SU(2) C01 native acceptance](https://github.com/wwwourstudio/Axiom/commit/3867fc7ecb14c2584561660f9447ab0d56402033), canonical YangMillsDependencies.json blob cb43a642f7fa93dd56b2c0a43d38f59f0dd82c07 and v78 canonical research ledger c969d0e99a6c82f0b1bd344200019da5ccfd2bff. FIN-C02 remains another worker's pending native task; not duplicated. [Typed candidate DAG](graph.json) has 19 nodes, topological order checked, no root mutation. Actual C01 only is inherited native physical model definition, and no continuum mass gap proved.

**Choice:** first identify the exact fixed-spatial regulator stationary law used by the prior analytic estimates, and pursue the continuum reconstruction and common-observable all-time covariance route in parallel. A full uniform finite-cutoff physical gap is one sufficient route; proving common exponential all-time rates on a test algebra dense in the actual continuum cyclic space and passing its pairings is another. This avoids requiring H00 abstract-variable identification or uniform finite-cutoff hidden-mode control as a premise of the *logical continuum endpoint*, but cannot be used to claim that full finite-cutoff gap objective. Every actual continuum/tuning/source rate gate remains open.

## 1. Actual smallest unblocked attempt: exact C01 transfer factorization

At fixed dyadic spatial periods k and β finite nonnegative, let spatial torus Λ_k be the actual C01 spatial product site set and time period N=2^(t+2). Let G=SU(2) with the same normalized Haar as C01. Set M=G^(Λ_k×{1,2,3}), normalized product Haar m, and R=G^Λ_k, normalized product Haar r. Spatial configuration x comprises positively oriented spatial links; h(v) is positively oriented temporal link between successive slices at v.

For actual C01 plaquette convention (spatial rank first, temporal rank last), put

    V(x)=Σ_(v,d<e spatial) [1−ReTr(x_d(v)x_e(v+d)x_d(v+e)^−1 x_e(v)^−1)/2],
    T(x,y,h)=Σ_(v,d spatial) [1−ReTr(x_d(v) h(v+d) y_d(v)^−1 h(v)^−1)/2].

The exact finite C01 action is Σ_(j mod N)[V(x_j)+T(x_j,x_(j+1),h_j)], no missing orientation or coupling factor. This follows by separating the spatial-spatial and spatial-temporal terms in finiteDirectionRank and finitePlaquette, and its raw product Haar factors by time slices into m(dx_j)r(dh_j). Each normalized defect lies [0,2] by C01. Define true transfer components

    L(x,h,y)=exp(−β[V(x)/2+V(y)/2+T(x,y,h)]),
    K(x,y)=∫_R L(x,h,y) r(dh).

Product around periodic cycle gives exactly original C01 density exp(−β full finite action), since each spatial V appears twice with half. Integrate all temporal links to obtain exact finite partition

    Z_N=∫_(M^N) ∏_(j mod N) K(x_j,x_(j+1)) ∏_j m(dx_j).

This is the real C01 normalized probability, not a chosen artificial Markov kernel. All statements analytic from actual constructed definitions, not native Lean independently checked yet.

## 2. True symmetry, compactness and finite-spatial Perron mode

All functions continuous on compact configurations by continuous group multiplication, inversion and normalized trace. Each finite-regulator L strictly positive with finite uniform lower bound at fixed spatial torus and β by finite defect cap; hence K continuous (uniform continuity on compact domain), strictly positive with min K>0, max≤1. Exchange x,y and replace all h(v) by h(v)^−1: the new temporal plaquette trace is the real trace of the inverse of the old plaquette, up to cyclic permutation. Indeed the old product x_d h(v+d) y_d^−1 h(v)^−1 has inverse h(v)y_d h(v+d)^−1 x_d^−1; cyclic shift yields exactly y_d h(v+d)^−1 x_d^−1 h(v). Real trace invariant under inverse for SU2 unitary matrices. Inversion preserves normalized compact Haar, so K(x,y)=K(y,x). No C02 gauge transformation needed for these statements.

Let K also denote the integral operator on real L²(M,m). It is Hilbert-Schmidt bounded kernel, hence compact and self-adjoint. **Positive pointwise kernel is not yet positive semidefinite operator; reflection positivity C03 is separate.** Without PSD one can still identify its simple positive top mode. Nonzero compact selfadjoint operator has an eigenvector f with eigenvalue of modulus ||K||. Because K(x,y)>0,

    |⟨f,Kf⟩| ≤ ⟨|f|,K|f|⟩ ≤ ||K|| ||f||².

Equality holds for this f. By spectral theorem, |f| attains the positive top Rayleigh quotient and is a nonnegative eigenfunction for λ=||K||>0. Normalize Ω=|f|/||f||. The integral eigen-equation yields a continuous version Ω(x)=λ^-1∫ K(x,y)Ω(y)dm(y), strictly positive everywhere because min K>0 and positive L1 norm.

If another real λ-eigenvector is orthogonal to Ω, it changes sign on positive-measure sets. For such vector the first inequality is strict: the positive kernel contributes strictly positive opposing-sign and same-sign product integrals, hence absolute signed integral strictly less than integral of absolute products. Contradiction. Thus λ simple. A −λ-eigenvector also impossible: any nonzero real sign class contributes positive same-sign pairs of positive product measure, so achieving negative equality impossible. Complex eigenfunctions reduce to real and imaginary parts because K real. Compactness implies all other eigenvalues have common absolute upper r_0<λ (zero allowed; nonzero spectrum accumulates only at zero). This is a fixed finite-spatial rate, not volume/cutoff uniform. In particular this does **not** assert positive spectral mass gap of physical theory or that all eigenvalues nonnegative.

## 3. Uniform kernel power limit and exact original-time stationary law

Let Π=|Ω⟩⟨Ω|. Spectral theorem gives ||λ^-n K^n−Π||_{2→2}≤(r_0/λ)^n at fixed finite spatial regulator. For n≥2 use continuous kernel composition

    K^n(x,y)=⟨K(x,·), K^(n−2) K(·,y)⟩.

Since m probability and K continuous bounded, sup_x||K(x,·)||₂ finite. Also ⟨K(x,·),Ω⟩=λ Ω(x). Therefore

    sup_(x,y)|λ^-n K^n(x,y)−Ω(x)Ω(y)|
      ≤ λ^-2 sup_x ||K(x,·)||₂² (r_0/λ)^(n−2) →0.

Finite Z_N equals ∫K^N(x,x)m(dx) by direct cyclic integration (no trace-class assumption necessary), hence λ^-N Z_N→∫Ω²dm=1. Fix a block of m0 successive edges with N>m0, retaining slices x_0,...,x_m0 and temporal links h_0,...,h_(m0−1). Integrate all other variables of exact finite C01 measure: joint block density relative product m and r is

    Z_N^-1 [∏_(j=0..m0−1) L(x_j,h_j,x_(j+1))]
             K^(N−m0)(x_m0,x_0).

The uniform kernel limit and λ^-N Z_N give its actual uniform density limit

    λ^-m0 Ω(x_0)Ω(x_m0) ∏_j L(x_j,h_j,x_(j+1)).

Define normalized real stationary slice transition including temporal link information,

    P(x,dh,dy)= [L(x,h,y) Ω(y)/(λ Ω(x))] r(dh)m(dy),
    π(dx)=Ω(x)^2 m(dx).

Eigen-equation proves normalization for every x; kernel symmetry and eigen-equation prove stationarity of π. Marginal slice transition K(x,y)Ω(y)/(λΩ(x)) has true reversible law π; conditional h given adjacent x,y has density L/K relative Haar. By consistent stationary finite blocks (or Kolmogorov extension, countable Polish product), these are exactly an original-time stationary all-integer-time path law. Any finite raw cylinder lies in such time interval, hence the actual finite C01 periodic measures converge on that cylinder as N=2^(t+2)→∞ to this law, uniquely along the dyadic temporal sequence for each fixed finite spatial torus and β. This is an **analytic construction/identification** of the finite-spatial original-time law underlying the prior canonical source framework, pending independent review and later native formalization, not a source-specific attenuation result.

No assertion physical gauge singlet/vacuum/PSD or physical clock except correct original time indexing. Gauge covariance and positivity of the physical transfer operator require FIN-C02/C03; after those, uniqueness of positive Perron mode can support identifying gauge-invariant vacuum (if gauge action commutes appropriately). The modulus rate r_0/λ is allowed arbitrarily close to one as volume or β changes. C03/C04 remains open.

## 4. Actual fixed-cutoff DLR and spatial subsequential exhaustion

At fixed spatial regulator and β, for a fixed finite raw-link set A in the all-time path law, the genuine Wilson DLR kernel γ_A uses the finite plaquette interactions meeting A, product Haar on A, and all retained raw neighbor variables. It is bounded and continuous as a map on continuous bounded cylinder tests: normalized finite conditional density positive with denominator bounded below at this finite A and β, depends continuously on its finite neighbor support. For any continuous cylinder test f and outside-A cylinder test b, the ordinary finite periodic C01 DLR identity E[b f]=E[b γ_A f] holds once temporal period exceeds the diameter of their finite time supports and the plaquette halo, so no distinct raw time links alias. Outside-A function b has no inside coordinates; f may include fixed external variables. Both sides continuous cylinder tests, hence the established finite-block limit passes this identity. By the monotone class theorem on bounded measurable cylinder generators and then Borel sigma fields, γ_A is the true conditional specification for the stationary law. No alltime conditional factorization except where actual finite proper link geometry permits. Time/spatial torus shifts preserve finite action by reindexing and product Haar, so limit retains these exact translations.

Now choose spatial dyadic k_n→∞ in all three axes at fixed β and lattice spacing a. Each just-constructed fixed-spatial stationary law lifts continuously by periodic spatial extension to the countable compact metrizable product Ω∞=G^(Z^4×{1,2,3,4}). This extension is not product probability; individual local cylinders embed exactly in their tori for sufficiently large periods. Probability measures on compact metrizable Ω∞ are weakly sequentially compact (Prokhorov compactness). Select subsequence converging weakly to μ∞. All integer lattice translations inherited by continuity of shift and invariance of each lifted law. Repeat the finite-support DLR limit argument: for every fixed A,f,b the spatial embedding is injective including actual plaquette halo eventually; kernel γ_A is same genuine infinite-lattice local interaction and continuous cylinder. Therefore μ∞ is an actual stationary translation-invariant fixed-β infinite-volume Wilson DLR subsequential state. No spatial uniqueness/boundary independence, no Euclidean continuous rotation, no preservation of gauge/RP unless respective finite facts independently proved, and no a→0 tightness of renormalized fields implied by raw-link compactness. This analytically supplies existence/local weak subsequential part of continuum gate C05, with actual time-first identification. C07 selection, physical matching and continuum remain open.

## 5. Roadmap choice after this bounded attempt

The first actual non-native attempt completed finite-regulator stationary construction without needing pending C02. It was split into transfer factorization (WP02), Perron power/time limit (WP03) and actual DLR/spatial subsequential compactness (WP04), then ascended. No repeated brute force, training or native C02 competition. Exact accepted C01 remains the only inherited native qualification here. Other open prerequisites:

- FIN-C02 gauge measure invariance and actual C03 reflection positivity on finite link/site time reflections. Pointwise positive K does not imply PSD: need actual character-positive expansion/transfer form and gauge projection, exact vacuum/clock identification.
- Select actual tuned spatial/cutoff family with physical scales and RG control (C07–C11, T01.02). Prove correct renormalized generating fields, tightness, joint moment bounds, full Schwartz contact extensions, Euclidean rotations, locality/Ward/stress, OS growth/positivity, clustering and nontriviality (C14–C37). None supplied by raw-link compactness.
- Reconstruct actual local physical Hilbert and positive H (C38–C40), and exact common observable pairings, centered unit, physical time comparison to cutoff (C41–C43). No discarding charged/winding or hidden continuum sectors without actual dense physical algebra proof.
- Hard physical rate gate: true all-original-time common exponential covariance for every member of a generating positive-time test-word algebra. Current v78 source-specific nonlinear angular/radial/energy-fiber finite bounds are conditional or severe and do not establish this common rate, canonical source/J, or density. Spatial q>3 power profile alone not exponential mass gap (abstract spectral weight can reach arbitrarily low energy while its Laplace transform decays polynomially). Do not replace the actual rate by generic compact fixed-volume transfer gap.

## 6. Exact conditional common-observable spectral bridge (alternative final assembly)

This clarifies a logically sufficient alternative to proving a uniform gap on the *entire* cutoff Hilbert space first. Conditional statement only, no physical rate established.

Suppose independently proved a genuine physical positive contraction T_a at each selected cutoff (normalized unit vacuum), exact physical spacing a, and fixed centered test-word cutoff vector v_a approximating continuum v. For one common m_*>0 independent a, spatial volume and words, suppose the **actual** scalar rate

    0≤⟨v_a,T_a^n v_a⟩≤C_(a,v) exp(−m_* a n),  all integers n≥0,

with finite prefactor allowed depend on cutoff/word. Spectral measure nonnegative on [0,1]. If its weight on (exp(−m_* a),1] positive, some q>exp(−m_* a) has positive weight w on [q,1] (countable nested cover). Then w q^n≤C exp(−m_* a n) for all n, contradiction by n→∞. Thus measure supported in [0,e^-m_*a], and exact improved bound

    ⟨v_a,T_a^n v_a⟩≤||v_a||² exp(−m_* a n)

follows, eliminating even cutoff-divergent prefactors. For fixed physical t choose n_a=⌊t/a⌋, then n_a a→t; actual common core norm and physical-time covariance convergence yields ⟨v,e^-tH v⟩≤||v||²e^-m_*t. If a dense *continuum* centered cyclic algebra of these words has this bound, extend to all Ω⊥ by contractivity and density. Actual H≥0 spectral theorem then rules out weight on any [0,r] with r<m_* (same exponential comparison), so H restricted Ω⊥≥m_*. Positive norm nonvacuum witness and nonzero complementary spectral space give unique vacuum and finite positive bottom of complementary spectrum. This uses continuum density, not density of these words in every cutoff Hilbert space: it may prove Clay continuum gap even if full cutoff global gap was not established. It cannot justify a stronger cutoff all-sector claim. If user insists on full cutoff gap too, prove C13 or full dense-cutoff version C46 separately. Actual rate and continuum OS reconstruction are hard red.

## 7. Comparison and limits

Canonical graph H00/G14/low-spectrum route retains valuable true conditional source reductions; WP uses it only if it establishes actual common physical rate for the selected observable class. Direct spectral bridge is an alternative to assuming abstract H00 variables or source-family coverage completed. No prior v78 measured gradient or finite component function result is overcounted as uniform gap. Other independent graph candidates should be compared on actual first regressions, explicit hypotheses, native-vs-analytic status, shared prerequisites and which physical target the route proves; none is claimed Dojo-selected. For all compact simple G current exact native finite model is only SU(2); extension needs genuine construction and calibrated estimates for each G. Full Clay existence + positive mass gap remain unproved. No paid GPU/training/root edits. Independent audit requested.
