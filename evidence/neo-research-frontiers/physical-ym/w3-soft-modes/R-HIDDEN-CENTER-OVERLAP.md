# Model-routed R-HIDDEN-CENTER: exact center-sector overlap criterion and its missing physical bound
Author: Uncle Ted.

Dispatch linkage: actual saved 119-action checkpoint 835165a7, queued independent research label R-HIDDEN-CENTER, proxy rank ID107 C9 strict overlap spectral exclusion (score 9.129668391753668); exact trace https://github.com/wwwourstudio/Axiom/blob/30abe2f318a81ff5d610c79ac3de74abaf3125cb/evidence/neo-wilson-backward-20-million-v1/red_research_directives.json. The following mathematical argument was independently derived by the worker in response to that compatibility-constrained dispatch. A proxy model score is not mathematical evidence.

## 1. Actual periodic center symmetry and physical measure

On SU(2) periodic spatial lattice, preserving Wilson plaquette action, a center involution C_j multiplies all spatial links in direction j crossing one fixed periodic dual plane by −1. Contractible plaquettes acquire zero or two flips. The symmetry commutes with vertex gauge transformations and acts on gauge-invariant physical states. On the actual gauge-invariant normalized positive self-adjoint Wilson transfer P_b at matching physical time b (integer fine steps), it commutes with P_b. This follows from simultaneous center twist of both time slices; temporal plaquette product flips cancel, spatial weights invariant. The unique normalized strictly positive finite-volume vacuum is C-invariant by uniqueness/positivity. Hence actual stationary law π=Ω² μ_Haar (with normalization) is C-invariant, and Doob transfer Markov P_b is reversible w.r.t. π and commutes with C on centered L²(π). These are the usual finite-cutoff transfer hypotheses, not continuum existence.

A charged center sector for an involution C is the closed subspace f(Cx)=−f(x). It is automatically centered under π. For multi-direction center characters χ∈{±1}³, any χ≠trivial is odd under at least one C_j; a bound uniform over those C_j excludes all charged sectors. Neutral-sector physical gap is a separate requirement.

## 2. Exact center overlap criterion (pointwise rows)

Assume row densities p_b(x,y) of actual P_b relative to π (finite-cutoff positive transfer gives the usual positive kernel). Reversibility p(x,y)=p(y,x) a.e.; C-invariance and commuting kernel imply p(Cx,Cy)=p(x,y), so p(x,Cy)=p(Cx,y). Define actual row overlap
η(x)=∫ min(p(x,y),p(x,Cy)) dπ(y)∈[0,1].
Since both rows integrate to 1, η=1−TV(P_b(x,·), C_*P_b(x,·)). It is C-even: substitute y→Cy and apply kernel covariance.

For odd f, π-invariant change y→Cy gives exact
P_b f(x)= (1/2)∫ [p(x,y)−p(x,Cy)] f(y) dπ(y).
Define nonnegative kernel T(x,y)=(1/2)|p(x,y)−p(x,Cy)|. By reversibility and C-commutation, p(x,Cy)=p(Cx,y)=p(y,Cx), so T(x,y)=T(y,x). Row integral ∫T(x,y)dπ(y)=1−η(x). Symmetry gives same bounds on column integrals. If η(x)>=η0>0 a.e., then both sums <=1−η0. By Cauchy–Schwarz for each row of T and integration against π,
||T h||₂² <= (1−η0)∫∫ T(x,y)|h(y)|² dπ(y)dπ(x) <= (1−η0)²||h||₂².
Since |P_b f|<=T|f|, exact odd-sector operator norm <=1−η0. For actual nonnegative self-adjoint P_b=exp(−bH), charged spectrum therefore has physical lower energy threshold
m_C >= −b^{-1} log(1−η0)
(with the trivial zero-compression case treated as total exclusion). This is a sufficient actual conditional center-bit mixing criterion. Marginal winding distribution or twist trace identity is not its premise.

## 3. Weaker low-state-weighted criterion (operator need not have uniform row overlap)

Let M=(P_b+P_b C)/2, nonnegative Markov and self-adjoint because P_b,C commute. At x its density is m=(p(x,y)+p(x,Cy))/2. Define r=(p−p_C)/(p+p_C) at nonzero denominator, zero otherwise. Then |r|<=1 and ∫ |r| m dπ=1−η(x). For odd f,
|P_b f(x)|²=|∫r f m dπ|²
 <=(∫r² m dπ)(∫|f|²m dπ)
 <=(1−η(x)) M(|f|²)(x).
Because |f|² is C-even, M(|f|²)=P_b(|f|²). Integrating and using stationarity/reversibility gives
||P_b f||₂² <= ||f||₂² −∫|f|² P_b η dπ.
Equivalently Mη=P_bη because η is C-even; either form same.

Let E_low=1_[0,m0](H) in odd sector; for unit f in its range, ||P_b f||²>=exp(−2bm0) by spectral theorem, no eigenvector assumption. Therefore
∫ |f|² P_b η dπ <= 1−exp(−2bm0).
A genuine lower bound on this actual low-energy weighted moment strictly greater than 1−exp(−2bm0) excludes the low charged spectral space. This is less restrictive than uniform row overlap; it only asks about rows visited by actual low-mode mass.

For example if η>=η0 on G, then weighted moment >=η0(1−∫ |f|² P_b 1_{G^c}dπ). If low normalized states satisfy ||f||∞²<=M0², the latter bad contribution <=M0² π(G^c) by stationarity. Thus η0(1−M0² π(G^c)) is a sufficient lower moment. At fixed finite cutoff positive smoothing gives ||f||∞<=exp(t m0) sup_x ||p_t(x,·)||₂ for low states: write f=P_t h with h=exp(tH)f and ||h||≤exp(t m0). This smoothing constant may grow badly with cutoff/volume; no uniform bound obtained. The weighted criterion identifies a precise lower-energy regularity target, not a proof of it.

## 4. Actual finite-cutoff twist ratio and why it degenerates

For actual Doob kernel with positive vacuum Ω, the density p_t relative π is proportional to raw transfer kernel k_t(x,y)/(Ω(x)Ω(y)) (time eigenvalue normalization independent of x,y). Ω(Cy)=Ω(y) exactly. Therefore p_t(x,Cy)/p_t(x,y)=k_t(x,Cy)/k_t(x,y). A raw one-fine-time-step Wilson transfer kernel represents spatial half-action weights (each separately center invariant) and temporal plaquette Boltzmann factors, possibly integrated over temporal gauge links. Twisting one endpoint slice across the dual plane flips exactly the temporal plaquette signs associated to the M_plane spatial links crossing that plane. Each normalized real trace ranges [-1,1], so the ratio of the integrands is between exp(−2β M_plane) and exp(2β M_plane), for every fixed temporal-link assignment. Integrating preserves these bounds. At b=m a, positive transfer convolution propagates the same ratio bound by applying it to the final step, without weakening it by repeated multiplication. Thus actual finite-cutoff η(x)>=exp(−2β M_plane). A finite sector threshold follows by section 2.

But M_plane is the entire transverse spatial cell count; along fixed physical cross-section with a→0 it grows like a^-2, and β→∞. This lower bound collapses, gives no uniform charged physical gap, and is not improved just by knowing winding marginal tends Haar. The missing red leaf is true matching-time center-bit conditional overlap (uniform or low-state weighted) under actual physical Wilson law, eliminating this extensive bare twist cost through genuine physical analysis.

## 5. Exact charged observable coverage module, and limitation of trace-only tests

For SU(2) finite periodic spatial graph select a simple once-winding path γ_j in each spatial direction, choosing its crossing with plane j exactly once and no crossing of the other chosen center planes. Normalized trace W_j=(1/2)Tr U(γ_j) transforms by sign under C_j. For character χ, W_χ=∏_{j:χ_j=-1} W_j transforms according to χ. These gauge-invariant functions are nonzero π-a.e.: for each simple path, with all other links fixed, one Haar link integrates the product into Haar, and trace-zero has Haar probability zero; π is absolutely continuous w.r.t. product Haar. Finite union remains null.

Multiplication by σ_χ=sign(W_χ) (arbitrary value on null set) is a measurable unitary map between neutral and χ-charged invariant L². Indeed σ_χ²=1 a.e. and transform properties give both directions. Thus every charged f is measurable winding sign times neutral g. Also W_χ times neutral bounded observables is dense in charged L²: on |W_χ|>=ε, take neutral f/W_χ, truncate if needed, approximate in neutral L² by dense gauge-invariant polynomial algebra and project to neutral by finite center averaging; W_χ bounded, multiplication continuous. Let ε→0 and truncation grow, yielding f. For any neutral orthonormal basis e_j, Parseval gives charged test frame
Σ_j |〈f,W_χ e_j〉|²=||W_χ f||²>=δ²(1−∫_{|W_χ|<δ}|f|²dπ)
for unit f. Thus a finite-time overlap certificate with smooth winding multipliers needs quantitative low-state mass away from trace-zero small balls plus truncation approximation, not merely Haar distribution of W_χ under π. Indeed continuous gauge-invariant charged functions vanish at fixed gauge-orbit points of C: in tree gauge choose the affected winding generators represented by purely imaginary quaternion v and others identity, global conjugation by a perpendicular imaginary unit sends v→−v, so the twisted orbit equals original. Such commuting flat torus fixtures exist for one chosen involution. Hence no uniform pointwise nonzero continuous charged frame on the entire gauge quotient based purely on algebra separation; null or rare strata need actual low-state control.

Marginal-Haar obstruction is exact even with positivity: in a toy stationary chain, let hidden unbiased sign S evolve with reversible eigenvalue r→1, and independent magnitude M drawn anew each step with the distribution of |normalized trace of Haar SU2|. Observed W=S M has exactly Haar trace distribution at every time. Center acts by changing S and W sign. Conditional row center overlap is 1−r, tends zero despite perfect marginal distribution. This is not a Wilson model, only proves why marginal Haar winding evidence cannot establish actual center-sector overlap.

## Result and red leaf

The model-issued ID107 task yields exact new sufficient physical center-sector exclusion criteria, including the weaker low-spectral weighted overlap, actual finite-cutoff bare twist bound and exact charged observable module. No uniform actual matching-time overlap, low-state small-ball/smoothing estimate or center threshold proved. Charged sectors, neutral sectors, physical continuum existence remain separate. No further assumption silently substituted for the unknown Wilson mixing.
