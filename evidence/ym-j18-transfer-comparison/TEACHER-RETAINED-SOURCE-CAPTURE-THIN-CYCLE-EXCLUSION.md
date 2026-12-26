# Teacher v33: actual conditional exclusion of bare long-cycle modes from source capture; single-link obstruction

Author: Uncle Ted.

Exact learned problem [dc4772e7](https://github.com/wwwourstudio/Axiom/blob/dc4772e7e9013e15d58dd0724a14eebcbec71750/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v33/teacher-retained-source-capture-problem-decision.json). Independent method: prove genuine actual *source-conditioned exclusion* of thin long-loop collective observables, even when added to arbitrary all-time exterior history, and show an actual center-even exterior observable defeats a generic single-link capture inference. This is not a counterexample to the canonical Wilson source attenuation; the remaining source may live in other coherent modes. The raw long-path Haarization mechanism is inherited from checked b862ff8 and prior reserve-link winding work; the distinct contribution is the actual source-specific conditional posterior gain and obstruction to generic capture on crossing strip. No training or Lean.

## 1. Exact actual geometry and inherited raw path randomization

Actual unpinned stationary SU(2) Wilson raw μ at finite even dyadic spatial periods≥4 followed by original Euclidean time stationary limit; source original F_i=M_i(h)−E M_i(h), with true contact \(\|F_i\|²\le C_r A_h,\ A_h=h⁴β^{-4}\), h=0 trivial. True outgoing-origin new exterior \(\mathcal L_{R'}\) at all original times outside C_{R'} containing whole source halo. Old strip separation not needed for posterior exclusion itself; retain it if using v30 shell-loss identity. Use actual nonwrapping crossing-strip face on exterior-origin plane, with room for a large rectangular thin **spatial** closed Wilson loop lying entirely on that face at one original time. Its selected side consists of consecutive parallel positive raw links in direction μ along the straight side, with finite buffers before corners; these collinear directed edges cannot share an elementary spacetime plaquette. Opposite parallel edges of a plaquette are transverse neighbors, never consecutive collinear. Require the loop simple and nonwinding here, so no selected link repeated and two tangent spatial directions fit face. More generally several separated loops at actual exterior times with selected edges mutually not sharing any plaquette and each selected link belonging to only its own loop. Entire loop and selected edges outside source. Such geometry available on sufficiently large nonwrapped face with both tangent extents large, not asserted otherwise or for arbitrary saturation. Short/saturated axes only actual set inclusion; no gauge or center symmetry assumptions on artificial boundary conditions.

At actual fixed regulator, use checked raw side minorization [b862ff8](https://github.com/wwwourstudio/Axiom/blob/b862ff863af214a06f47b3df27ccdc1074235048/evidence/ym-j18-straight-path-minorization/README.md). Let A selected actual raw links, C all other raw links (including every interior link, all times). Conditional on C, finite DLR factors into the selected independent one-link vMF densities because no plaquette contains two selected edges. The whole thin path is product of those and fixed unit quaternion factors. Inherited group-central ball convolution gives for B−O(1) selected side links, with one reserved independent link excluded from the randomization, mixture with Haar mass at least
\[
 1-\varepsilon_\beta,\quad
 \varepsilon_\beta=(1-\gamma_\beta)^k,\qquad
 m_\beta=O(\sqrt{1+\beta}),\quad k=\lfloor (B-O(1))/m_\beta\rfloor,\quad
 \gamma_\beta\ge e^{-C\sqrt{1+\beta}\log(2+\beta)} .
\]
This estimate is pointwise over true raw complement values and based on actual finite DLR after the stationary limit at fixed regulator. No conditioning on shared selected paths or already-observed coarse product; choice of reserve still leaves k genuine blocks if B large enough. Fixed intervening factors and inversion preserve central randomization as previously checked. Use actual one-link vMF normalization \(p(q)=e^{\kappa m\cdot q}/Z_3(\kappa)\), \(\kappa\le6\beta\), cap bound \(Z_3(\kappa)\ge c(1+\kappa)^{-3/2}e^\kappa\) from elementary Haar small-cap integration. Thus reserve density ≤C(1+β)^{3/2} relative to normalized Haar independently of true complement and its vMF axis. Its fixed position in ordered product can be at an end of selected side; even if intermediate, conditional mixture expansion in the *other* independent variables gives a Haar product in every branch with a Haar block, and in non-Haar branches convolution on both sides of reserve density cannot increase supremum. Consequently full conditional loop holonomy W, a raw SU(2) group element (or later its conjugacy class), has density \(r_C\) relative to fixed normalized Haar H satisfying
\[
 |r_C(w)-1|\le\delta_{\beta,B}:=C(1+\beta)^{3/2}\exp[-k\gamma_\beta]
 \quad\text{a.e. all true C}.                                         \tag{1}
\]
Indeed remaining branch of mass≤ε has density≤C(1+β)^{3/2}; Haar branch absorbs reserve translations/inversions. We may take δ upper≤1 when useful only in range δ<1; no negative lower claim otherwise. This is same reserve-density mechanism as prior winding work, not a new Haarization theorem.

Under additional explicitly conditional bare-coupling upper \(\beta\le C_0\log(1/a_{\rm lat})\) and side length \(B\ge \ell_0/a_{\rm lat}\), \(\log(k\gamma_\beta)\ge\log(1/a_{\rm lat})-O(\sqrt{\log(1/a_{\rm lat})}\log\log(1/a_{\rm lat}))\). Thus δ goes to zero faster than any algebraic power of a_lat, uniformly in actual compatible spatial volumes. This concerns **bare thin paths**, not flowed or renormalized physical loops; matching trajectory/bare bound not supplied by this note. Original time not rescaled. For r loops satisfying above geometry, joint W_j conditionally independent given C, each density bound (1), yielding \(|r_C(w_{1:r})-1|\le\Delta_r=(1+\max_j\delta_j)^r-1\), using \(1-(1-\delta)^r\le(1+\delta)^r-1\). Reference H^⊗r. This is for the actual approved disjoint selected edges; polynomially many loops in a_lat^-1 allowed in the estimate when geometry exists, since rδ→0. Not all possible loops, and not assuming independent physical boundary histories.

## 2. New source-specific posterior gain with all-time exterior complement

Let \(\mathcal B=\sigma(\text{all genuine new exterior raw links except selected }A)\), so \(\mathcal B\subset C=\sigma(\text{all raw except }A)\). In particular all original time histories retained. F_i is C-measurable because original source stencil inside new base. Write W for one or several full holonomies as above, \(\mathcal O=\mathcal B\vee\sigma(W)\subset\mathcal L_{R'}\). Any coarse conjugacy-class/center-even function of W plus B lies in O; we do not assume O equals entire exterior. Set \(\Delta=\delta\) for one loop, \(\Delta_r\) otherwise, assume Δ<1, reference normalized H or H^⊗r. For actual conditional density \(r_C(w)\) from (1), the conditional marginal \(r_{\mathcal B}(w)=E[r_C(w)|\mathcal B]\) has the same 1±Δ bounds. All standard Borel disintegrations and measurable density versions exist; the finite DLR products/convolutions supply jointly measurable densities a.e.

With \(m_B=E[F_i|\mathcal B]\), Bayes conditional integration gives exact
\[
 E[F_i|\mathcal B,W=w]-m_B
 =\frac{E[(F_i-m_B)(r_C(w)-1)|\mathcal B]}{r_{\mathcal B}(w)} .
\]
Indeed F_i and m_B are C-measurable, the nonperturbed term cancels by conditional centering. No assumed density comparison for arbitrary actual coarse observation: only this proven conditional product density. By conditional Cauchy,
\[
 \int r_{\mathcal B}(w)\left|E[F_i|\mathcal B,W=w]-m_B\right|²dH(w)
 \le\frac{\Delta²}{1-\Delta}\operatorname{Var}(F_i|\mathcal B).
\]
Averaging over actual \(\mathcal B\) yields the new quantitative full-history **source-only** result
\[
 \boxed{\quad
 \|E[F_i|\mathcal O]-E[F_i|\mathcal B]\|₂²
 \le C_r A_h\,\frac{\Delta²}{1-\Delta}.
 \quad}                                                            \tag{2}
\]
This is stronger than individual loop covariance small: it bounds whole nonlinear added-observation subspace, even allowing arbitrary coherent functions of W and every remaining exterior link at every original time. Same bound for any coarser class/center-even observation by nested contraction. Denominator is actual conditional probability density; no external-independent Y or substitute law. With the explicit extra bare-coupling/length assumptions and polynomially many permitted loops, added variance in (2) is superalgebraically small relative to actual contact A_h. A relative exclusion for an actual survivor J' follows only if \(C_r A_h\Delta²/(1-\Delta)\ll J'\); no lower on J' supplied. This cautions against claiming physical capture via these raw thin loops solely.

Orthogonal projections give exact actual decomposition
\[
 J'=\|m_B\|²+\|E[F_i|\mathcal O]-m_B\|²+
          \|m'-E[F_i|\mathcal O]\|²,\qquad m'=E[F_i|\mathcal L_{R'}].
\]
Only the middle term is bounded by (2). The first (remaining exterior) and last (fine selected-edge information not represented by loop products) may carry the survivor; no positive loss fraction extracted from this decomposition. For any G∈L²(O) centered conditionally on B, \(|E F_i G|²≤\|G\|² C_r A_h\Delta²/(1-\Delta)\). This holds even for arbitrary signed/nonlinear G depending on all selected W products together and all B history, not just single moments. It is a source-specific coherent exclusion for a real class, not proof of exterior mode completeness.

## 3. Actual obstruction to a generic one-link capture proof, not source counterexample

On the single genuine nonwrapping rectangular thin exterior face cycle above, let \(G=z_W²-E z_W²\), \(z_W=\frac12\operatorname{Re}\operatorname{tr}W\in[-1,1]\). This is an actual smooth bounded gauge-invariant center-even exterior observable, supported entirely on immediate crossing strip of that planar face (tangential links there touch mixed inward plaquettes in the outgoing-origin convention on the appropriate face). Center flips affect W only by sign if winding; this particular contractible loop invariant anyway. The Haar law on S³ has \(E_H z²=1/4,E_H z⁴=1/8\) by elementary sphere coordinate symmetry (e.g. fourth moment 3/[4·6]); variance of z²=1/16. Actual marginal density lower 1−δ from (1) gives
\[
 \operatorname{Var}_\mu G=\inf_c E_\mu(z_W²-c)²\ge(1-\delta)/16 .
\]
So this actual boundary function has order-one variance under allowed long thin-loop scaling.

For any loop edge s choose a pure exterior anchor plaquette based in the same outside plane (e.g. an orthogonal tangent original-time plaquette), whose other three links are exterior; all chosen loop edges admit such anchor in this geometry. Let \(a_s(b)\) be unit staple target from its other links, \(b=\mathcal B_s=\mathcal L_{R'}\setminus\{s\}\). Define G^(a) by replacing that one link in loop formula by a_s(b), with inverse orientation if needed and same global centering. This is \(\mathcal B_s\)-measurable. Norm of q_s→W is a sphere isometry with other links fixed (or inversion and multiplication), and \(|z_W²-z_{W^{(a)}}²|\le 2|q_s-a_s|\), so actual best conditional L² approximation gives
\[
 E\operatorname{Var}(G|\mathcal B_s)\le E|G-G^{(a)}|²
 \le4E|q_s-a_s|²
 \le C/\beta .
\]
Last uses verified true no-log thermal defect first moment of that actual anchor plaquette; no arbitrary fixed-pin moment. If s is not a loop link, conditional variance exactly zero by measurability. Thus **every** individual exterior-link capture fraction for G bounded by C/[β(1−δ)] even though its variance bounded away from zero. This is a real center-even exterior crossing-strip example under actual Wilson μ, not an engineered law. In particular geometric completeness of crossing strip, actual local tangent frame rank, gauge invariance and true thermal plaquette tails cannot alone establish a cutoff-uniform one-link capture inequality for every admissible exterior predictor. The example does not disprove a genuine collective sum estimate (the loop has many edges), or some rate with β-dependent η and admissible scales.

Crucially G is **not** the canonical m'. Equation (2) with G as W-observable and arbitrary remaining B shows any truly conditional centered W contribution is *source-suppressed*. Unconditionally \(|E F_iG|²≤C_r A_h\Delta²/(1-\Delta)\) also follows by the same Bayes comparison using the trivial B and source measurable in C. A plain centered G need not be conditionally centered on full B; the unconditional statement uses B trivial, not incorrect conditional centering. Thus this is a concrete obstruction to a generic class proof and actual source-only exclusion of this particular hard mode, not physical nondecay, not assertion that the surviving source is G or dominated by long loops. Other slow collective, thick or renormalized loop observables and fine-edge combinations untouched.

## 4. Remaining real capture gate

The teacher v33 sought actual fraction \(V_s(m')/J'\) or controlled genuine collective capture with cumulative log(1+κ). This note excludes a substantial *specific* raw thin-loop-only nonlinear observation sector as source carrier under explicit bare-scaling condition, and proves why one-link generic capture cannot follow merely from local geometry. It does not quantify relative surviving \(V_s\), collective gradient, signed response frame or neutral-label direction, and does not remove all hard modes. Required squared \(J_R≤A_L(1+R/L)^{-q}\), q>3, matched physical lengths a_latR,a_latL, true amplitude/extrapolation \(m_{\rm extrap}>6/(q-3)\), \(C_{m_{\rm extrap}}\beta^{-8/(m_{\rm extrap}+2)}(C A_L)^{m_{\rm extrap}/(m_{\rm extrap}+2)}≤4K_L^4\), \(C_0K_L^\delta≤1/2\), \(K_L²B²\epsilon^{g_0-2}=o(1)\), real trajectory and cap Q all remain red. No finite-history replacement, generic gap, fixed-regulator positivity rerun, physical attenuation, continuum or Yang–Mills mass-gap claim.
