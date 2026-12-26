# True restricted no-crossing law: robust finite-support renewal and its residual obstruction
Author: Uncle Ted.

## Scope

Independent mathematical attempt on frozen v44 teacher problem (955118cb120607df6b0d22ef6ec8b6a8cb46823b). Actual stationary raw SU(2) Wilson law μ, original times, true rooted crossing animal event H_R(K), G=H_R(K)^c, ν=μ(.|G). No generic restricted-color product assumption, no new learner feedback or physical gap claim.

Fix K' < K both in the verified exponential rooted-animal tail regime, with fixed slack Δ=K−K'>0. Write G'=H_R(K')^c, p'=μ(G'^c)≤C exp(−cR), and p=μ(G^c)≤p'. Every qualifying animal contains at least l_R≥c_0R−C_0 distinct plaquettes, away from artificially saturated directions. One raw-link substitution changes its scaled nonnegative Wilson defect sum by at most 12β (six incident plaquettes, each scaled defect in [0,2β]). Hence **for every configuration x∈G' and any substitutions of at most m distinct raw links, every resulting configuration lies in G** whenever 12β m≤Δ l_R. This is simultaneous over all finite supports and values, including original-time coordinates, not a statement only for a prescribed pin. Equality in the slack bound is permitted because the original G' strict inequality holds for each individual finite animal.

## 1. Exact restriction-preserving finite-support dynamics (arbitrarily many revisits)

For finite raw block D, write E_D^μ for genuine heatbath conditional expectation onto the full raw complement of D, and E_D^ν analogously under ν. If the complement fiber has **any** G' representative, and |D|≤m, every substitution in D belongs to G by the simultaneous bound. Thus μ(G|outside D)=1 on this fiber, and the true normalized restricted conditional row equals the original μ row. This is a statement about full complement conditioning; standard finite DLR versions apply, or the identity is used almost everywhere. We do not assert that a finite pin on D makes the whole exterior independent.

Let D_1,...,D_n be any deterministic finite sequence of finite-block updates with union D and |D|≤m, arbitrarily many repetitions n. For x∈G', couple both μ and ν paths using the same genuine conditional randomness at each step. Each visited point differs from x only on the previous union; each next candidate differs only on the total union D. Therefore all candidate points remain in G. Every conditional row encountered is identical in the two dynamics, and the entire paths coincide. In particular, for any common label L,
\[
 (E_{D_1}^{\nu}\cdots E_{D_n}^{\nu} L)(x)
 =
 (E_{D_1}^{\mu}\cdots E_{D_n}^{\mu} L)(x)
 \quad (\nu\text{-a.e. on }G').
\]
The displayed operator ordering is the path's forward transition ordering on functions. The same path equality holds for any common adaptive measurable rule whose total support budget is maintained, but stationarity/norm claims below are only for deterministic schedules. This extends the finite pin slack criterion to **any number of actual local revisits**, without per-update probability loss. Not a coupling of complete B or C (which have infinite supports).

Take common deterministic schedule operators T_ν,T_μ. Each respective measure is invariant under its own heatbath, hence respective L4 contractions. Since dν/dμ=1_G/(1−p),
\[
 \|T_\nu L-T_\mu L\|_{2,\nu}
 \le \nu(G'^c)^{1/4}(\|T_\nu L\|_{4,\nu}+\|T_\mu L\|_{4,\nu})
 \le 2(1-p)^{-1/2} (p')^{1/4}\|L\|_{4,\mu}.
\]
No dependence on n, repeated edges or schedule order. For an actual normalized thermal source F_N or exact neutral F_i with true L4 envelope C_r sqrt(A_h), A_h=h^4 β^-4, this error is C_r sqrt(A_h) exp(−c'R). The estimate is **absolute**; it is not divided by surviving J without a real budget.

## 2. Genuine restricted local renewal, including possible nonproduct fixed subspace

Fix a finite D with |D|≤m. Let V be the outer complement raw field. Define a good-fiber set A of V configurations for which μ(G'|V)>0. By Fubini its complement has μ-probability ≤p'. On A, the simultaneous slack criterion implies entire D-fiber lies in G (a G' representative exists on a positive probability subset). Thus μ(G|V)=1, and the conditional μ and ν laws on D agree as full measures. In particular the genuine Wilson density in D is strictly positive relative to product Haar, with bounded density ratios at fixed β,D, on A. This is not the assertion of product conditional law: interactions within D remain.

Let P_e^ν=E_{\{e\}}^ν, e∈D, and a forward/reverse palindromic sweep S_ν be H*H where H is the product of all P_e^ν in one fixed order. S_ν is positive selfadjoint contraction. Its unit eigenspace is the intersection of the ranges of all P_e^ν: equality of norms along the product forces every individual projection to fix the function, and conversely. Therefore powers converge strongly on L²(ν) to Π_ν, the projection onto that intersection (spectral theorem, no gap premise). On A, the conditional law is exactly the full positive Wilson finite DLR law; the intersection of single-coordinate invariants is exactly functions constant in D, by equivalence to product Haar/Fubini. Consequently Π_ν L=E_D^ν L on A, while on the bad fibers Π_ν can have extra invariants from the restricted support. Both projections commute with multiplication by indicators of outside-D measurable sets; Π_ν is conditional expectation onto the intersection of completed sigma fields (or strong limit of Markov sweeps), hence L4 contractive. Since ν(A^c)≤p'/(1−p),
\[
 \|\Pi_\nu L-E_D^\nu L\|_{2,\nu}
 \le 2\nu(A^c)^{1/4}\|L\|_{4,\nu}
 \le 2(1-p)^{-1/2}(p')^{1/4}\|L\|_{4,\mu}.
\]
For the actual canonical source this is the same C_r sqrt(A_h) exp(−c'R) absolute bound. Thus potential disconnected restricted-color/local-update fixed spaces are confined to actual rare outside fibers at this budget; no assumption of global restricted ergodicity or full conditional product is necessary. A source-specific local corrector can renew indefinitely inside D with this exact atom error, not an error growing with the number of sweeps.

## 3. Precisely what this does not establish

For actual full exterior B and full color complement C, D needed to change the entire crossing strip or physical neighborhood on all original times is **not** bounded by m≤Δ l_R/(12β)=O(R/β) when l_R is chosen as the geometric minimum linear lower bound. A single finite time slice of a three-dimensional expanding cube already has order R³ raw links, and the complete prism uses all original times. No inference from the finite-support renewal to true full B→C→B attenuation is valid. Nor can many disjoint support budgets be concatenated merely because each individually fits m; the proof tracks the union of changed sites from one strict-good configuration. The canonical surviving J may be far smaller than A_h exp(−c'R), so even the atom error is not automatically relative J.

This gives a rigorous actual obstruction to relying solely on robust no-crossing slack plus arbitrarily many local revisits to establish the full physical target: there is a finite support budget, not a bound on aggregate spatial response. It establishes genuine restricted-law local renewal and eliminates per-step accumulation inside that budget, but the collective low-energy no-crossing source-relative spatial attenuation and squared q>3 physical matching are still open. No conditional independence of full ν fibers, source persistence, or mass-gap proof follows.
