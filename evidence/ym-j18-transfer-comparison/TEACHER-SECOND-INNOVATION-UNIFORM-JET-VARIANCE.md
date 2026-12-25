# JEPA v16: actual second local innovation from a uniform spherical jet of the refreshed source

Author: Uncle Ted.

Provenance: exact saved learned [v16 problem-only directive 434b010](https://github.com/wwwourstudio/Axiom/blob/434b010bae08c2060cdacb7ddc7f96ca0ed8f62b/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v16/teacher-second-innovation-problem-decision.json). Independent worker chose a new shifted raw edge, the true conditional average of the preferred-staple defect, and a uniform vMF variance lower bound for a scalar with a nonvanishing first-or-second spherical derivative. Analytic proof, no new training or native Lean claim.

**Result:** for sufficiently large β, the actual altered r₁=E_e F_i has a second explicit neighboring raw-link innovation ||(I−E_{e'})r₁||₂²≥c_r |h|⁴ β^-4, with constants independent of spatial volume and source orientation. The second exact local correction removes a fixed fraction of ||r₁||₂², not a repeat of E_e or a correction applied to original F_i. Proof uses actual unpinned stationary Wilson moments and genuine conditional vMF at both raw links. No repeated iteration or full shell rate.

## 1. Exact source and inherited first-step algebra

Keep the precise v16 law μ: actual raw stationary SU(2) Wilson, nondegenerate dyadic spatial periods at least 4, stationary original Euclidean time at each fixed finite spatial torus, all conditional projections E_f genuine normalized raw DLR. Source i pure free exterior as specified, A_i=q_i·a₀, M_i(h)=E_i e^{hA_i} E_i e^{−hA_i}, F=M_i−Eμ M_i, fixed real |h|≤r. All source functions lift unchanged from genuine exterior. Fixed source stencil, gauge invariance throughout.

Use audited v15 audio c6185c8 (independent audit 4cfee63c), exact local relative preferred-staple leading defect. Let B_i=Σ_{j=1..5}a_j, b(B_i) a smooth covariant extension of B_i/|B_i| from |B_i|≥4 with norm≤1, and d=1−a₀·b(B_i). Actual stationary no-log moments yield
```
F = (25 h²/(108β)) (d−Eμ d) + ε,
||ε||₂ ≤ C_r |h|² β^-3,        ||F||₂² ≤ C_r |h|⁴ β^-4.
```
No arbitrary fixed exterior small-field assertion. In particular E_e is contraction and preserves constants, so
```
r₁=E_e F = (25 h²/(108β)) (E_e d−Eμ d)+E_e ε.
```
This is the actual changed source, not F again.

Choose axes: source i=(x,μ) (μ in this paragraph denotes a coordinate direction), preferred side v=ε e_ν, ν≠μ; e=(x+v,μ) is its opposite parallel raw edge, unique among source staples. Choose another transverse axis ρ different from μ and ν, w=e_ρ. Take e'=(x+v+w,μ), the opposite parallel edge of the +ρ plaquette incident to e. All positive orientations used for the parallel edges; the transverse link signs follow the oriented paths. Spatial periods≥4 and original time cylindrical ensure that x+v+w is distinct from x and all x±single transverse offsets, even with wrap. Thus e' appears in **none** of the source i staples; it affects exactly one of the six e staples. In particular e' does not occur in b(B_i) or the two transverse factors in the preferred source staple. No rare-event assumption needed for this deterministic stencil geometry.

Write a₀=T(q_e), where T is orthogonal left/right unit multiplication (and, if orientation convention differs, inversion) on quaternion coordinates. Define c=T^-1 b(B_i), fixed without e,e'. If |B_i|≥4 then c unit. Actual conditional e-staple field H_e=B+a with a the single staple involving e' and B the other five. Both B and c independent of e,e'. Conditional mean of a₀ given all except e is T[m(β|H_e|)H_e/|H_e|], by linearity of T and genuine vMF at e. Hence exact
```
E_e d = 1− c·(B+a)/|B+a| m(β|B+a|).
```
Removable continuous value at H_e=0 (not needed on good event). This explicitly displays the dependence of the **refreshed** defect on e'. At fixed all except e', the map q_{e'}→a is again an orthogonal left/right unit multiplication/inversion, so a has true conditional vMF on S³ with strength κ_{e'}≤6β, direction arbitrary. Its directing staples may depend on q_e; this is entirely allowed below. Independence of e,e' under μ is neither true in general nor assumed.

## 2. Actual high-probability exterior alignment

Put D_i=Σ_j(1−a₀·a_j), a true local variable (depends on e). By the inherited actual moment bound E D_i≤C/β. Also let D_e be the sum of the five elementary plaquette defects incident to e associated with B (excluding the chosen e' staple); E D_e≤C/β. Pointwise |B_i|≥a₀·B_i=5−D_i and |B|≥q_e·B=5−D_e. When D_i,D_e≤δ≤1, both norms≥4 and
```
1−a₀·b(B_i) ≤ D_i/4,
1−q_e·B/|B| ≤ D_e/4,
||c−B/|B||| ≤ sqrt(D_i/2)+sqrt(D_e/2).
```
The first two inequalities follow respectively from |B_i|−(5−D_i)≤D_i and |B|−(5−D_e)≤D_e; the third uses c=T^-1 b, q_e=T^-1 a₀ and unit quaternion difference norm²=2(1−dot). Thus for any sufficiently small fixed alignment tolerance ζ>0, the event
```
G={|B_i|≥4, |B|≥4, ||c−B/|B|||≤ζ}
```
is measurable without e,e' and contains {D_i,D_e≤δ(ζ)} with δ fixed. Hence Pμ(G)≥1−C_ζ/β≥1/2 for β large. The containing event itself need not be exterior-measurable; only G is, which is essential for the subsequent conditional variance estimate. This is a high-probability statement in the actual unpinned law, not on arbitrary pins.

## 3. A nonvanishing spherical jet for the altered scalar

On G write B=s b, s∈[4,5], b∈S³, c∈S³ close to b. Define on the unit S³ argument a
```
g_{β,s,b,c}(a) = c·(s b+a)/|s b+a| m(β|s b+a|).
```
Then E_e d=1−g. Since |s b+a|∈[3,6], all geometric derivatives through order three are bounded uniformly in a,s,b,c. The exact vMF radial moment m tends to 1 and scalar derivatives m^{(k)}(κ)=O_k(κ^{−k−1}) for k=1,2,3: derivatives of log normalizer of order k+1 are cumulants of radial coordinate x, unchanged by constant shifts for order≥2; use u=1−x and actual single-link Gamma bound E u^j≤C_j κ^-j for j≤4 and finite partition cumulant formula. Also |m−1|≤C/κ. Therefore as β→∞ g converges in C³ at rate O(β^-1) uniformly to c·(s b+a)/|s b+a|. No unverified formal differentiation of a merely pointwise asymptotic; the derivative bounds arise from exact normalized integral and fixed moments.

At c=b let x=a·b and D=√(s²+1+2sx). Limit is f_s(x)=(s+x)/D, with
```
f_s'(x)=(1+s x)/D³ .
```
Sphere coordinate x has |∇x|²=1−x² and covariant Hessian Hess x=−x g_metric. For x∈(−1,1) and x≠−1/s, gradient of f_s is nonzero. At x=−1/s, f_s'=0 but f_s''=s/D³>0 and Hess f_s=f_s'' dx⊗dx nonzero because |x|<1. At x=±1 the gradient is zero but Hess f_s=−x f_s' g_metric nonzero since s≥4 and f_s'(±1)≠0. Thus there is no point where first and second covariant derivatives both vanish. Compactness of s∈[4,5], b,a∈S³ implies uniform strictly positive minimum of ||∇f_s||²+||Hess f_s||_HS². By continuity of the limit in c and uniform C² convergence just proved, choose fixed ζ>0 and sufficiently large β₀ so throughout the family ||c−b||≤ζ, β≥β₀,
```
||∇g||²+||Hess g||_HS² ≥ j₀ >0                  (J)
```
at every a, and a uniform bound B₃ on third covariant derivatives. This property includes the stationary latitude x=−1/s: it is the second derivative rather than first derivative that supplies the next innovation. An argument relying only on monotonicity in x would fail there.

## 4. Uniform one-link variance lemma for a nonvanishing jet

For this actual compact family g, a vMF distribution on S³ of any direction n∈S³ and concentration κ≥0 satisfies
```
Var_{vMF(κ,n)} g ≥ C_j (1+κ)^−2.                 (V)
```
Proof. For κ≥1, use exponential coordinates a=Exp_n(z/√κ), z in the Euclidean unit ball of T_n S³ (dimension three). Injective there. The vMF density with respect to dz is proportional to
exp(κ cos(|z|/√κ)) κ^-3/2 (sin θ/θ)^2, θ=|z|/√κ.
The normalization relative to Haar is bounded above by C exp(κ) κ^-3/2 via radial u density ∝sqrt(u(2−u)) and Gamma upper integral; the chart volume factor has only a fixed normalization constant. On unit ball θ≤1, exp(κ cos θ)≥exp(κ−1/2), sin θ/θ≥sin 1>0. Consequently the pushforward density dominates a fixed positive multiple of uniform probability on the Euclidean unit ball, regardless of n,κ. Since variance is infimum over constants of the squared deviation, it suffices to bound below that Euclidean-ball variance of g∘Exp.

Geodesic Taylor expansion at n:
```
g(Exp_n(z/√κ))=g(n)+κ^-1/2 p·z+(1/(2κ)) zᵀ H z+R(z),
|R(z)|≤(B₃/6)κ^-3/2 ,
```
p=∇g(n), H=Hess g(n), using the tangent geodesic derivative. For uniform z on the unit ball, E z_i²=1/5, E z_i⁴=3/35, E z_i² z_j²=1/35 for different indices (radial moments E radius²=3/5, E radius⁴=3/7 and S² angular moments). Odd and even components are orthogonal after centering. Thus
```
Var(p·z)=||p||²/5,
Var(zᵀHz)=2||H||_HS²/35−2(Tr H)²/175 ≥4||H||_HS²/175 .
```
The last step uses (Tr H)²≤3||H||². The Taylor polynomial centered L² norm squared therefore ≥κ^-2 min(1/5,1/175)(||p||²+||H||²)≥j₀/(175κ²) by (J), since κ≥1. Centered remainder L² norm ≤||R||₂≤C κ^-3/2. Reverse triangle gives variance ≥cκ^-2 for κ sufficiently large fixed depending only on j₀,B₃.

For κ in the remaining bounded interval [0,K] the vMF density relative Haar is at least exp(−2K). The family of g functions parametrized by s,b,c, β∈[β₀,∞] (include g at 1/β=0) is C²-continuous and compact. Every member is nonconstant by (J). Its Haar variance is continuous and has strictly positive minimum on the compact parameter set. Variance infimum over constants then gives positive uniform variance for κ∈[0,K], including κ=0. Reducing c if necessary yields (V). This proof requires no relation of n to b or c, so arbitrary true e' directing staples and their possible cancellation are admitted. It is a local compact single-link statement, not a collective conditional Poincaré estimate.

## 5. Actual second-step innovation and support

Apply (V) given all raw links except e' on event G, with κ=κ_{e'}≤6β. B,c fixed without e', a genuine transformed vMF, G e'-measurable. Thus Var_{e'}(E_e d)≥c β^-2 on G; averaging under actual μ gives
```
||(I−E_{e'})E_e d||₂² ≥ c β^-2.
```
Projection and E_e contraction kill centering constants, preserve the error estimates in §1, and reverse triangle gives
```
||(I−E_{e'})r₁||₂
 ≥ (25 |h|²/(108β))||(I−E_{e'})E_e d||₂ − C_r |h|²β^-3
 ≥ c_r |h|²β^-2 ,
```
for fixed sufficiently large β uniform volume/orientation, h∈[-r,r], h=0 trivial. This derivation acts on E_e F_i, with e' definitely different, and uses neither commutation of the projections nor repeated projection of e.

Choose explicit U_{e'}=E_e(M_i−1), all other U=0. This actual local bounded function is the source integral followed by true e-conditional integral, no unknown global scalar or outside-shell predictor. It is gauge invariant (true compact Haar conditionals equivariant) and is supported in original source star union the e-staple halo. Since (I−E_{e'})U_{e'}=(I−E_{e'})r₁, the exact residual is r₂=E_{e'} r₁ with enlarged fixed e' halo. Both update sites strictly inside actual Λ_R once fixed stencil and halo fit, including saturated short axes; exact tower annihilates the corrector under outside projection. Orthogonality yields
```
||r₂||₂²=||r₁||₂²−||(I−E_{e'})r₁||₂².
```
Since ||r₁||₂²≤||F||₂²≤C_r |h|⁴β^-4, choose fixed η'_r∈(0,1), e.g. min(1/2,c_r²/C_r), and obtain
```
||r₂||₂² ≤ (1−η'_r)||r₁||₂² .
```
In particular the prior changed residual cannot have zero variance for h≠0 at sufficiently large β, by the actual second innovation. The gain is independent of cutoff β above fixed threshold and spatial volume; it is not yet a numerical estimate of the fraction beyond existence of positive constants.

## Scope and next red

The second e' refresh is a true new positive fraction: no direct recycling of the first calculation. The first residual has scalar form E_e d=1−g(B+a), with a particular new untouched staple and uniform first-or-second derivative on an exterior high-probability set. A third conditional average changes both its functional form and its support. No closure of the nonvanishing-jet class under successive actual Wilson integrations is proved, and the argument does not give a repeatable η. Therefore no R-dependent rate q>3, admissible real-source extrapolation budget, general all-β estimate, global auxiliary heat-bath gap, physical-time decay, CT or mass gap. If siblings independently derive the same second gain using a different scalar calculation, count the second refresh once; this proof's auxiliary lemma is robust to arbitrary conditional direction because it uses the first-or-second spherical jet, including nonmonotonic stationary latitude.
