# Model-routed R-THICK-RECOVERY: cardinality-free thick-label low-mode recovery

Author: Uncle Ted.

**Provenance:** model-selected directive R-THICK-RECOVERY, action ID 104 (C6 projection overlap), score 8.672081568563447, 119-action saved checkpoint 835165a7, constrained human-frozen action registry. Exact directive trace Axiom commit 30abe2f318a81ff5d610c79ac3de74abaf3125cb, `evidence/neo-wilson-backward-20-million-v1/red_research_directives.json`; independent constrained rank audit f98c37c26a38a11140238e4e9aea0e3ff85dc038. The saved proxy selected this compatible research task; the following mathematics is worker-authored analytic reasoning and not a claim that the model itself automatically discovered or Lean-verified the proof.

**Status:** genuine finite actual Wilson physical low-subspace recovery estimate uniform in number of omitted links and spatial volume, for a specific *extensive* finite-label thick observation class. It eliminates the previous factor sqrt(k)β and permits omitting even every time-zero continuous link by using exterior finite labels. The label information/support remains extensive, potentially global; no uniformly sparse fixed physical-resolution detection, actual all-time decay, continuum construction or mass gap claimed. No native new Lean compilation.

## 1. Actual stationary three-slice law and low-energy variational identity

Use standard finite SU(2) Wilson transfer T_β=S C S with positive ground state Ω, top λ0, normalized physical T=T_β/λ0=e^{-aH}. Stationary slice measure π=Ω² dHaar, observable Doob P(x,dy)=k_β(x,y)Ω(y)dHaar(y)/(λ0 Ω(x)). Ground state normalized L² Haar. Actual stationary Markov path (Y_{-1}, X=Y_0, Y_1) has density
λ0^{-2} Ω(Y_{-1}) k_β(Y_{-1},X)k_β(X,Y_1) Ω(Y_1)
relative to product slice Haar. Derive by multiplying π(Y_{-1}) and two P transitions; both interior Ω factors telescope. If temporal links integrated in physical gauge projection, condition also on those temporal links in actual joint Wilson slab (identity holds after their integration, endpoints Ω fixed). Use true stationary source, not a raw Haar heat bath replacing P. At fixed spatial volume Ω smooth positive, physical gauge-invariant Doob representation as prior coverage notes.

Let f physical gauge-invariant observable in low spectral subspace E≤m, so vector ψ_f=Ω f. Conditional projection onto an exterior σ-field F minimizes ordinary Euclidean stationary path L² error. If F contains Y_1, then f(Y_1)∈L²(F) and
E |f(X)−E[f(X)|F]|² ≤ E |f(X)−f(Y_1)|²
=2 ⟨f,(I−P)f⟩_π ≤2(1−e^{-am})||f||²_π.
For complex f use real part in paired identity; P selfadjoint, spectral bound real. Full low subspace, not just eigenvectors; no gap assumption. Crucial improvement over summing per-link gradients: error uses actual physical time paired energy once, not count of missing coordinates.

## 2. Independent-link deletion with local staple sufficient statistics

Let S subset of time-zero spatial links sharing no plaquette. Condition on full exterior F_S including retained X_{S^c}, neighboring full slices Y±1 and temporal links as needed. Actual conditional law of omitted links is product vMF ν_H=⊗_{e∈S}ν_{H_e}, ν_{H_e}(dz)∝exp(β H_e·z)dHaar(z), H_e=sum local staples (quaternion) determined by exterior, independent of omitted variables. Endpoint vacuum factors fixed. This is exact because no plaquette contains two omitted links.

Reduced observation Z_cont consists only of retained X_{S^c} and each local covariant staple vector H_e. The F_S-conditional law depends only Z_cont, so E[f(X)|F_S]=E[f(X)|Z_cont], by ordinary conditioning tower for integrable f. Thus
**E Var(f(X)|Z_cont) ≤2(1−e^{-am})||f||²_π,**
independent of |S|, β and n. No conditional Poincaré, gradient estimate, overlap assumption or uniform κ needed. For ordinary periodic cubic slice a fixed-distance separated family can have constant fraction of links (packing constant), enough for the invariant finite-bin construction below.

### Invariant quantization and mixture variance comparison

Use finite invariant local frame construction in C8-FINITE-INVARIANT-STAPLE-LABELS.md (95dc4a317cea770265a5703153b09dce33d9a7ee): select retained reference staple A_e and two edge-disjoint retained local based loops, define SO3 imaginary quaternion frame with null degeneracy, quantize scalar and frame components of H_e A_e^{-1}. Retained variables determine frame; labels invariant and local thick support. Separation sufficient for chosen loops. Let k=|S|>0 and bin side ≤Δ/2, Δ=1/(β k), so possible H_e in each bin are within Euclidean distance Δ of its representative H_e^0. Vector norm bounded by local incidence W. Given reduced finite bins Z_disc, posterior H may be correlated across all links, but conditional law of omitted variables is mixture of actual ν_H.

For any H in bin, normalized product density relative to reference ν_{H^0} lies pointwise in [exp(−2βkΔ), exp(2βkΔ)] (unnormalized factors within exp(±β Δ) per link, normalizers same). Conditional mixture ν̄ has same bounds, hence ν̄≤exp(4βkΔ) ν_H for **each** true H in bin. For fixed retained geometry, f is same function of omitted variables. Variance comparison via inf over constants (or complex centers) gives Var_{ν̄} f≤exp(4βkΔ) Var_{ν_H} f for each H. Average over posterior H and over bins:
**E Var(f(X)|Z_disc)≤e^4 · 2(1−e^{-am})||f||²_π.**
Unlike prior deletion estimate with conditional PI, no factor k remains even for k a fixed positive fraction of n. Number of invariant labels per omitted link O((1+W β k)^4), still extensive discrete information.

## 3. Stronger all-links deletion: genuinely finite labels with common exterior frame

It is not necessary for S to be independent if using conditional sufficiency rather than product PI. In particular omit **all** time-zero spatial links. Condition only full time exterior F (Y±1 and actual temporal connectors, all independent of X as conditioned variables). Actual conditional law of X is interacting *spatial* Wilson Gibbs
ν_H(dX) ∝ exp[−β Σ_{spatial p} d(X_p)+β Σ_e H_e·X_e] dHaar(X),
where H_e sum of two temporal staples connecting the endpoints of link e through times −a,+a (orientation chosen so d(U_temporal)=1−a_e·X_e for unit quaternion a_e). H_e bounded norm≤2 for isotropic unit weights. Spatial action is fixed known function of X, not of exterior. Endpoint Ω factors are fixed. Thus H field is sufficient for raw coordinate law, and gauge-invariant f is sufficient under the common frame below.

### Measurable gauge-invariant frame from exterior only

Fix root r and a spanning tree of the adjacent future spatial slice Y_1. For each time-zero vertex x, choose transport R_x from r at time zero via its temporal connector to future root r_1, along chosen Y_1 tree path to x_1, then inverse temporal connector to x at time zero. R_r identity by same connector and inverse. Under full spacetime gauge transformations R_x→g_{r,0} R_x g_{x,0}^{−1}. In temporal gauge connectors are identity, residual simultaneous spatial gauge acts accordingly. Crucially all R_x depend only Y_1 + temporal exterior, **not any omitted X link**.

Set tilde X_e=R_x X_e R_y^{-1} and tilde H_e=R_x H_e R_y^{-1} for e:x→y. Both transform by common conjugation at r, quaternion dot product preserved, Haar product invariant under fixed exterior left/right multiplications, and every spatial plaquette holonomy conjugated at its base via telescoping so d(X_p) unchanged. Gauge-invariant f(X) unchanged by this transformation.

At adjacent future root select two edge-disjoint based loop holonomies with nonparallel nonzero imaginary quaternion parts a.e. (ordinary nondegenerate periodic cubic lattice admits two local loops; Haar product loops independent, actual stationary future density positive so degenerate set null). Transport them back to r at time zero by root temporal link; both transform by root conjugation. Construct canonical orientation F∈SO(3) by Gram–Schmidt of imaginary vectors, cross product (define arbitrary invariant fallback on null degeneracy). Conjugation rotates F and all imaginary vectors equally. Express each tilde quaternion in real scalar and three components in F: equivalent to conjugating by a lift s of F in SU(2) with s sign irrelevant. Define X̂_e=s^{-1}tilde X_e s, Ĥ_e=s^{-1}tilde H_e s. Each coefficient of Ĥ is gauge invariant, measurable from exterior only. X̂ is gauge transformation of X (fixed-per-exterior g'_x=s^{-1}R_x), hence f(X̂)=f(X).

Conditional law of X̂ given F is precisely ν_Ĥ with same fixed spatial action and Haar. Therefore for invariant f, entire conditional distribution of f(X), not just mean, depends on exterior only through Ĥ field. This makes Ĥ sufficient for physical observable variance even though canonical coordinate transformation varies with exterior. All omitted X remain absent from observation.

### All-link finite labels and actual recovery

Continuous Ĥ sufficient implies EVar(f(X)|Ĥ)=EVar(f(X)|F)≤2(1−e^{-am})||f||², as F includes Y_1. Quantize each Ĥ quaternion's four coefficients in bins side≤Δ/2 with Δ=1/(β n); choose fixed representative per bin. Ĥ norm≤2 so labels finite, at most O((1+βn)^4) possibilities per link, total O(n log(1+β n)) bits. Gauge invariant by construction. Conditional law of f(X) given bin vector is mixture of laws of f(X̂) under ν_Ĥ. For two canonical staple fields in same bin, exponent difference from fixed reference ≤βnΔ (spatial action cancels exactly, no product factorization or convexity needed), normalizer ratio comparable. Thus same density/mixture variance argument from §2:
**E Var(f(X)|finite invariant ALL-LINK labels) ≤ e^4·2(1−e^{-am})||f||².**
This omits every time-zero continuous link, retains only finite discrete exterior labels, but #labels extensive in n and common frame tree may have full physical spatial support; not a bounded-local coarse observation. No claim efficient compression, statistical sufficiency of smaller subset, or iterative deletion of exterior slices.

## 4. Actual physical thick-state reconstruction and centering

For either independent-subset local labels (§2) or all-link common-frame labels (§3), let Z be chosen finite-label observation with retained raw links if applicable. g=E[f(X)|Z] gauge invariant since Z sigma field equivariant (all-link labels invariant) and stationary measure gauge invariant. Its temporal support [−a,+a] includes source neighboring temporal paths, not single time-zero observable. Shift by +a so support [0,2a]; actual OS reflection Cauchy gives physical seminorm of positive-time observable ≤ordinary stationary L² norm (reflection-invariant measure), extend by L² density as needed.

Given desired physical ψ in actual low spectral subspace E≤m, choose f corresponding to e^{aH}ψ under stationary ground-state transform (bounded on low sector, norm≤e^{am}||ψ||). Shifted f(Y_a) vector is e^{-aH} e^{aH}ψ=ψ. Shifted thick g therefore approximates ψ with
**dist_H(ψ, actual thick finite-label observable span) ≤ e^{am+2} sqrt[2(1−e^{-am})] ||ψ||.**
This is uniform in n and number of omitted time-zero links for bin sizes specified, tends to zero as a→0 at fixed m, no need β² n a smallness. If ψ⊥Ω, f centered and conditional expectation preserves mean; subtract vacuum if needed, never increases error. Actual matching OS transfer, correct physical a and stationary infinite-time interpretation are assumed as above; not a surrogate Markov chain or proof of continuum physical state convergence.

## 5. Why remaining coverage/decay gates are not solved

- All-link observation is finite discrete and removes all continuous time-zero coordinates; however bits ~n log(βn) and common spanning tree frame global. It can carry nearly full microscopic information and winding sectors. It is not uniformly sparse observation at fixed physical resolution. Independent-subset version local frames but keeps many other continuous links.
- Finite labels on adjacent time slabs are new thick, overlapping, often nonlocal observables. Existing raw disjoint straight-path covariance/locality estimates do not give common all-time physical decay for this enlarged class. Conditional projection overlap alone does not exclude low modes; a genuine physical spectral bound is still needed, not compression powers.
- No claim sequentially omit future/past slices: proof uses a complete neighboring slice as test predictor f(Y_1), and sufficiency of both exterior temporal staples. Iterative deletion may destroy predictor and conditionals. Need independent proof for smaller macro-observation or uniform common-time decay on detecting label classes, including winding/center sectors.
- Correct time-zero mixing discussion: proof uses true conditional on temporal exterior then sufficient labels, not assertion time-zero stationary marginal has independent/free-link PI. The cardinality-free gain is conditional projection optimality with actual temporal low energy, not derivative summation.
- Uniform quantitative overlap occurs for this extensive label class; continuum renormalized local algebra recovery, physical matching complement, reverse/auxiliary defects and vacuum-compatible reconstruction remain separate.

Prior C8 notes: C8-FINITE-INVARIANT-STAPLE-LABELS.md, BACKWARD-COVERAGE-C6-C10.md, FORWARD-LOW-MODE-COVERAGE-TEN-ATOMS.md. Author: Uncle Ted.
