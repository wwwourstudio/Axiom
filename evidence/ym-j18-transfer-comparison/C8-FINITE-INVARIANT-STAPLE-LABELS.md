# C8 finite invariant staple labels: genuine reduced continuous observation

Author: Uncle Ted.

**Status:** constructive refinement of BACKWARD-COVERAGE-C6-C10.md C8. Uses actual finite SU(2) Wilson stationary thick three-slice law and low-mode regularity. Quantitative sublinear deletion of microscopic continuous links with finite local staple labels, not full sparse physical coarse recovery or mass gap. No new native compile.

## 1. Geometry and gauge-invariant finite labels

Select k time-zero spatial links S separated by a fixed lattice distance (e.g. choose separated starts and fixed orientation on nondegenerate periodic cubic lattice of sufficient side length). Packing yields O(n) available, and choose k as desired below. Separation must ensure no shared plaquette and for each omitted link e:x→y a retained three-link reference path A_e:x→y around incident spatial plaquette; also two edge-disjoint retained based plaquette loops at x, in perpendicular transverse plane/opposite quadrants, not using omitted links. Standard sufficiently large periodic cubic lattice permits deterministic local choices (on small/degenerate graphs treat separately). All these reference objects depend only retained time-zero links.

Actual conditional staple sum H_e=Σ_j w_j a_j is quaternion vector, each a_j covariant as omitted link; H_e→g_x H_e g_y^{-1}. It is computed from local remaining three-slice path variables, independent of omitted links. Norm ≤W where W bounded incidence total weight. Set Q_e=H_e A_e^{-1}, transforms by conjugation g_x Q_e g_x^{-1}. The two retained based loop holonomies also conjugate at x. Their imaginary quaternion vectors are nonzero and nonparallel almost surely: under reference product Haar, edge-disjoint loop holonomies independent Haar; actual finite stationary marginal has positive density, so zero sets remain null. With complex gauge projection use the actual positive raw stationary marginal representation. Construct orthonormal imaginary frame by Gram–Schmidt from first two loop imaginary vectors and oriented cross product. Under conjugation frame rotates by SO(3), and real part plus three imaginary components of Q_e in frame are gauge invariant. Exceptional degeneracy null; define invariant fallback label. This avoids non-equivariant arbitrary gauge selection.

Partition each of four real components into finite bins of side ≤Δ/2, where Δ=(β k)^{-1} for β>0, k≥1. Since norm Q_e≤W, there are O((1+W β k)^4) labels per omitted link. Given remaining time-zero link values and bin, frame and A_e known, possible H_e lie in Euclidean diameter ≤Δ. Choose fixed center representative H_e^0 per retained frame/bin (need not itself be attainable staple; arbitrary vMF vector allowed). Observe retained time-zero raw link configuration and these **finite gauge-invariant local staple labels** only; not full real H_e nor all spacetime exterior. Observation σ-field stable under gauge transformations. Continuous microscopic link coordinates removed by k, replaced by finite local thick-window labels.

## 2. True conditional kernel mixture and uniform Poincaré

Actual ground-state stationary three-slice path law density proportional to Ω(Y_{-1}) k(Y_{-1},Y_0) k(Y_0,Y_1) Ω(Y_1), with actual temporal-link integration if gauge projection retained. Conditional on all exterior of S, both endpoint Ω factors fixed; Wilson action separates in omitted z_e because no shared plaquette. Thus conditional product law ν_H=⊗_{e∈S} ν_{H_e}, ν_H(dz_e)∝exp(β H_e·z_e)dHaar. This remains true conditioned only on retained time-zero geometry plus exact staple vector H by tower (sufficient statistics). Each vMF has intrinsic unit S³ PI≤1 by audio exact radial Brascamp–Lieb and angular S² bound (BACKWARD-DECAY-D6-D10.md): density for x along staple direction exp(κx)√(1−x²), convex potential V''=(1+x²)/(1−x²)^2, inverse ≤1−x², angular uniform S² gap2. Product PI≤1, even arbitrary κ≥0.

Now condition only on observed finite labels Z. Posterior over actual H induces arbitrary mixture of these product vMF distributions. For each allowed H_e, unnormalized factors at any unit quaternion z differ from reference H_e^0 by multiplicative [e^{-βΔ},e^{βΔ}], normalizers by same range. Hence normalized density ratios in [e^{-2βΔ},e^{2βΔ}] per omitted link; product ratio in [e^{-2βkΔ},e^{2βkΔ}] relative to fixed product ν_{H^0}. Integrating arbitrary posterior H given Z preserves pointwise bounds. Therefore actual conditional mixture has PI constant ≤e^{4βkΔ} times reference product PI ≤e^{4βkΔ}≤e^4. Proof: conditional variance as inf over constants, use upper density bound to compare to reference variance, then reference PI, then reciprocal lower bound to compare gradient energy. No mixture independence assumed. Choosing bin diameter 1/(β k) prevents product comparison deteriorating with k. With coarser Δ=1/β would incur exp(O(k)), not justified dimension-free.

Thus for any f of time-zero fine variables,
E Var(f(Y_0)|Z) ≤ e^4 Σ_{e∈S} E||∇_e f||².
For actual physical low observable f (energy ≤m), source score derivative gives per-link ∥∇_e f∥²≤β²(e^{2am}−1)||f||² (as prior coverage note). Hence
**E Var(f(Y_0)|Z) ≤ e^4 k β²(e^{2am}−1)||f||².**

## 3. Actual positive-time physical reconstruction

Observation Z uses retained time-zero variables and finite labels computed from local adjacent temporal staples, support [−a,+a]. Conditional expectation g=E[f(Y_0)|Z] gauge invariant since σ-field stable and stationary measure invariant. It lies in Euclidean L², approximate by bounded observable functions as needed; OS reflection Cauchy bounds reconstructed seminorm by Euclidean L² for positive-time support.

For desired normalized low physical state ψ, take f corresponding to e^{aH}ψ under actual stationary vacuum transform, still in low energy subspace, norm≤e^{am}||ψ||. Shift g and f by +a, giving [0,2a] support; shifted f corresponds to ψ by actual transfer. Thus physical norm error
**dist_H(ψ, shifted thick finite-label observations) ≤ e^{am+2} β sqrt(k(e^{2am}−1)) ||ψ||.**
Centering removes vacuum without increasing error on ψ⊥Ω. If aβ²→0 at fixed m, choose k→∞ with k a β²→0 to get low-mode near-full recovery after eliminating k continuous links. If m=0 and unique vacuum, trivial centered subspace; no gap inferred. This is legitimate reduced continuous observation, but retains n−k fine continuous links and O(k log(βk)) bits, plus local time-thick geometry. At fixed physical volume n∼a^-3, k≪1/(aβ²) ≪n, so microscopic continuous deletion fraction tends zero. Does not show volume/cutoff-uniform sparse coarse recovery or efficient all-time decay on this observation class.

## 4. Exact still-open predecessor

Need a stronger collective angular gradient or block conditional variance bound for actual low spectral modes to eliminate a nonvanishing fraction (or enough for fixed physical resolution), or a qualitatively detecting sparse renormalized thick class with actual common all-time physical decay. Current single-link gradient sum scales k a β² and cannot support k∼n; finite bins do not change that. Observation includes adjacent time staples, so no conclusion that time-zero-only conditional marginal has uniform PI. Contractible local sectors still require winding coverage/flux coercivity where relevant. OS compatibility and correct actual Wilson kernel assumed as above, continuum recovery distinct.

References: FORWARD-LOW-MODE-COVERAGE-TEN-ATOMS.md (9c052423), BACKWARD-COVERAGE-C6-C10.md (8982155), audio BACKWARD-DECAY-D6-D10.md. Author: Uncle Ted.
