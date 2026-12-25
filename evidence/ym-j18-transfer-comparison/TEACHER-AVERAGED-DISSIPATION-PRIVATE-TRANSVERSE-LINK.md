# JEPA v21: actual transverse innovation and explicit Wilson-loop content of frozen matrix noise

Author: Uncle Ted.

Provenance: exact saved learned [v21 problem-only directive 434084f](https://github.com/wwwourstudio/Axiom/blob/434084fabfc5c90103d48816f8f01036b4a851cc/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v21/teacher-averaged-dissipation-problem-decision.json). Independent worker chose a genuine transverse raw-link update at a private occurrence of one transported path, and explicit Wilson-loop representation of the transverse-only matrix covariance field. Analytic proof, no native Lean or training.

**Result (scoped actual averaged dissipation):** start exact canonical r₅ from v21, no alternate sixth or clean r₈ serialization. Make one exact parallel update at the entangled +ρ source neighbor (no strict loss asserted for that update), retaining its winding-safe centered matrix noise. Then an explicit private transverse raw link exhibits true full-residual innovation norm ≥c_r |h|² β^-2 uniformly volume at sufficiently large β. Its path matrix changes with the updated transverse coordinate and is handled exactly as an orthogonal quaternion variable, while retained noise is independently checked to ignore that particular coordinate. Separately the generated matrix noise is exactly a centered product of two transverse elementary plaquette traces and admits true conditional variance lower bound on another transverse link. General private-occurrence criterion is averaged under actual Wilson law with explicit coefficient/path cost, not a pointwise scalar-mass bound. No depth-uniform renewal or physical decay.

## 1. Exact canonical branch and retained matrix noise

Use actual unpinned stationary SU(2) Wilson raw μ_β, fixed finite even dyadic spatial periods≥4 then original Euclidean-time stationary limit, real |h|≤r bounded, sufficiently large β. Genuine pure free source F=M_i−EμM_i, γ=25h²/(108β) (h=0 trivial without division). Exact r₅=E_f0 E_g E_f E_i E_e F where i=x, e=x+ν, f=x+ν+ρ, g=x+ν+ρ+σ, f0=x−ν (all parallel direction μ, other three transverse signed unit steps distinct axes). Actual normalized raw projections E_l. Work on transported leading branch (v19 b7586c24/audit c56efe00; v20 c8cd5781/audit d890a650), no combination with separate v19 alternate sixth or clean r₈.

Parallel-layer bond transport T_yz is orthogonal unit-quaternion left/right map through the two transverse connectors of the shared μ-transverse plaquette; actual trace q_y·T_yz q_z and T_zy=T_yz^-1. For word π starting at source x, R_π product of such transports, no replacing different words by the same endpoint transport. Set Y=Σ c_π R_π q_end, Σ c=0, Φ=||Y||²/2. In v20 winding-safe expansion, every parallel update leading arithmetic split adds deterministic centered transverse-only term
```
N_y=(||A_y||_F²−Eμ||A_y||_F²)/(12β),
A_y=Σ_(end=y)c_πR_π,
```
and true centered L² error O([CC_y+C_y²](D+1)^2 β^-2) with absolute coefficient masses C,C_y and maximal path length D. This follows from exact mean/covariance and transported actual spin chord alignment even winding. No operator relative flatness. N_y unchanged by parallel updates only; we explicitly handle the transverse update below. Initial scaled F expansion and fixed finite steps give O_r(β^-2) true scaled error. Keep path coefficients deterministic, only erase exact adjacent inverse steps, combine literally identical reduced paths.

## 2. Exact local word accounting through r5 and a next parallel update

Use six signed letters ±ν,±ρ,±σ. Initial path +ν coefficient +1 and other five direct paths −1/5. Canonical e update redistributes to six, reverse to root +1/6; i update then sends +1/36 direct to each source neighbor, leaving direct +1/36 at e and −31/180 at each other. f receives +1/6 from path νρ and redistributes; one backtrack adds +1/36 to e (now +1/18). g receives +1/36 along νρσ, redistributes, with +1/216 on each outgoing reduced extension except backtrack to νρ. In particular path
```
π_* = ν ρ σ σ,  c_*=1/216,
```
is present at r₅. f0=x−ν receives only direct −31/180, redistributes; reverse sends −31/1080 root identity. At each of the five updated sites just one reduced word was incoming, so ||A_y||_F²=4 a_y² deterministic and centered N_y=0; r₅/γ=centered Φ₅+O_L²(β^-2), also checked prior relative-fill geometry. No ignored transverse noise from these five steps.

Now choose y=x+ρ, the entangled source-side parallel link outside the previous clean block, and actual r^+=E_y r₅. We do not assert a strict norm drop for this parallel update. At this site precisely the direct path ρ with coefficient a=−31/180 and detour νρ(−ν) with coefficient d=+1/36 arrive from earlier f redistribution. No additional winding path reaches y during these fixed steps: coordinate offsets are at most two and nondegenerate periods≥4; νρσσ endpoint differs from +ρ by ν+2σ (not zero). Direct ρ/νρ−ν are same lifted endpoint and form elementary square relative word. Apply winding-safe actual identity to this one genuine update:
```
r^+/γ = centered Φ_+ + N_y + ε_+,
||ε_+||₂≤C_r β^-2.
```
Here Φ_+ arithmetic-updated sum-zero square and N_y the genuine explicitly retained leading transverse covariance field (not entire exact covariance; remainder included in ε_+). Path π_* unchanged coefficient c_*. To verify finite geometry independently we give the reduced path lists after each redistribution:
- e=ν has incoming ν; i has incoming empty word; f=νρ incoming νρ; g=νρσ incoming νρσ; f0=−ν incoming −ν.
- y=ρ incoming ρ and νρ(−ν).
Each outgoing path is corresponding incoming word plus one of six letters, exact adjacent inverses erased. This description fully determines path list, including offshoots and untouched initial paths. It shows no outgoing path from y can contain a step on the σ-edge from νρσ to νρ2σ: direct path ρ length one reaches only ρ before its appended step; detour νρ(−ν) traverses ν, then ρ, then −ν, and reaches only ρ before its appended step. Prior g's other outgoing paths and all other earlier paths never use that last edge except π_*. Even at period four, where +2σ=-2σ as an endpoint, the bond from coordinate +σ to +2σ is not the bond 0→−σ or 0→+σ, and the other transverse νρ coordinates also restrict the edge. Other outgoing path steps in this list have at most one σ displacement away from zero unless the distinguished extension itself is taken. Thus the last transverse bond of π_* is a private occurrence in the explicit retained list under all allowed periods.

## 3. Exact content of the retained matrix noise, including arbitrary winding words

For paths π,τ ending same parallel coordinate y, relative R_πᵀR_τ is left/right quaternion multiplication by actual two closed relative transverse words on the μ endpoint sheets (root and endpoint gauge rotations cancel). For unit quaternions U,V and map L(U)R(V), real 4×4 trace is
```
Tr(L(U)R(V))=4 Re(U) Re(V).
```
By bilinearity check quaternion basis: scalar-scalar yields trace4, scalar-imaginary skew terms trace0, imaginary-imaginary terms trace0 (equal-axis has two signs each; different axes off diagonal). Inversions/orientation choices of relative products do not affect their real traces. This holds for closed words of any winding class; no claim products near identity.
Let τ_{π,τ}^± denote normalized real holonomy traces on the two transverse μ endpoint sheets. Then exact Frobenius expansion
```
||A_y||_F²=Σ_{π,τ→y} c_πc_τ Tr(R_πᵀR_τ)
          =4Σ c_πc_τ τ_{π,τ}^+ τ_{π,τ}^- ,
N_y=(1/(3β))Σ c_πc_τ centered(τ_{π,τ}^+ τ_{π,τ}^-).
```
Diagonal terms constants. This rewrites the transverse-only frozen matrix field as a signed sum of products of actual transverse Wilson loop traces, not a scalar coefficient proxy. A genuine transverse update can change it.

For the actual y=ρ update above, relative direct versus detour is one elementary νρ square on each μ-end sheet. Thus
```
N_y=(2 a d/(3β)) centered(P_+ P_-)
```
with P_± actual normalized real plaquette traces of those two transverse squares. Coefficient nonzero, and both traces smooth bounded and independent of parallel links. Fix a transverse edge ℓ_square appearing once in one square and not the other (different μ-coordinate sheet, no collapse because periods≥4 or unbounded). Its raw conditional field genuine vMF strength≤6β, and varying ℓ_square transforms that plaquette trace into a unit scalar projection by fixed unit quaternion multiplications/inversion. The other plaquette trace P_- is exterior-measurable. By actual no-log moments E(1−P_-)≤C/β, exterior event |P_-|≥1/2 has probability≥1−C/β. The previously checked all-direction raw vMF variance lower c/(1+κ)^2 gives
```
||(I−E_ℓ_square)N_y||₂² ≥ c_(a,d) β^-4 .
```
Also ||N_y||₂²≤C_(a,d) β^-4: |P_+P_-−1|≤|P_+−1|+|P_-−1| since |P_+|≤1, actual L² defects Oβ^-1, coefficient Oβ^-1, center. Thus a genuine local transverse operation removes fixed fraction of **this noise term itself**. This is not yet total-residual loss: ℓ_square changes Φ_+ and may correlate/cancel with noise. No such inference made. It nevertheless demonstrates why frozen-noise invariance under parallel refresh cannot be extended to transverse updates. For general distinct relative paths, the trace-product expression gives exact dependence; may have repeated edge occurrences, noncontractible loops, or multiple terms, and no uniform noise variance lower from this one-square proof.

## 4. Private transverse occurrence: true full-residual averaged innovation

Select ℓ_* the transverse +σ raw link on one μ-end sheet associated to the final bond of π_* (between transverse sites νρσ and νρ2σ relative x). The two μ endpoint sheets are distinct in raw geometry. As checked in §2 this link occurs **once in only π_*** among all retained Φ_+ path words. It is on neither square transverse loop of N_y, which uses only νρ coordinates. All other path maps and end spins ignore ℓ_*; end spins parallel direction μ are distinct from transverse ℓ_* by orientation. This is exact geometry, not approximation by flat transports.

With all other raw links fixed, varying q_ℓ on S³ changes R_{π_*}q_end by a real orthogonal linear map T_ℓ q_ℓ: a single occurrence of q_ℓ or q_ℓ^-1 in unit left/right multiplications, followed by other fixed transports and fixed unit endpoint quaternion. Write
```
Y_+=Y_not+c_* T_ℓ q_ℓ,  ||T_ℓ q_ℓ||=1,
Φ_+= (||Y_not||²+c_*²)/2 + c_* Y_not·T_ℓ q_ℓ .
```
Thus exact conditional dependence of transported quadratic on the newly updated **transverse raw coordinate** is affine in that quaternion. No treating R as exterior when it actually varies. N_y fixed under this particular ℓ_* by plane/edge geometry, so same conditional variance for Φ_++N_y. True raw ℓ_* law is vMF with strength≤6β (its actual staples can involve parallel spins, frozen in this conditional); orthogonal transport preserves its eigenvalue lower bound. For every exterior configuration,
```
Var_ℓ(Φ_++N_y)≥c β^-2 c_*² ||Y_not||².
```
This includes zero Y_not trivially, arbitrary directional alignment and canceled conditional field. Crucially obtain an **averaged** lower bound on ||Y_not|| without a false pointwise scalar mass argument. The actual sum-zero path list gives
```
||Y_+||_{L²(μ)} ≤ C (D+1) β^-1/2
```
using actual adjacent plaquette chord along each retained finite path and sum-zero cancellation against q_root (valid even winding). C≤2, D≤4 here. Since c_*Tq_ℓ has exact norm |c_*| constant, reverse triangle in actual L² yields
```
||Y_not||₂≥ |c_*|−C (D+1)β^-1/2 ≥ |c_*|/2
```
for fixed sufficiently large β. Importantly Y_not uses no candidate ℓ_*, so the conditional variance lower averages its true exterior norm. Hence
```
||(I−E_ℓ*)centered(Φ_++N_y)||₂²
 ≥ c β^-2 c_*⁴/4 .
```
Apply actual projection to r^+/γ leading and subtract ε_+ (true O_r β^-2 contraction):
```
||(I−E_ℓ*)r^+||₂ ≥ |γ|[c_1 |c_*|² β^-1−C_r β^-2]
                  ≥ c_r |h|² β^-2
```
uniform volume and allowed source orientation beyond fixed β threshold, h=0 trivial. Since ||r^+||²≤Var M≤C_r |h|⁴β^-4, true r^{++}=E_ℓ* r^+ removes a fixed fraction of its actual norm. Also ||r^+||²≤||r₅||² by prior parallel projection, so this two-site controlled block from exact r₅ has at least that single actual fixed fraction. We do not assert strict gain on the intervening parallel y or on ℓ_square for the full residual. Both exact correctors are prior bounded local gauge-invariant conditional compositions of M_i−1, all true compact integrals. Ordinary support one incidence halo per update inside Λ_R including full fixed path stencils; tower exterior kills differences. Transverse matrices and retained noise handled explicitly for this actual ℓ_* rather than presumed frozen.

## 5. Reusable private occurrence criterion and quantitative limitation

For any finite transported sum-zero list with actual relative path alignment as previously established, suppose a transverse link appears once in precisely one retained path with coefficient c≠0, other paths independent of that raw variable, and all retained noise fields ignore it (or their variance/interaction separately controlled). Then identical decomposition Y=Y_not+cT q_ℓ with fixed orthogonal T gives actual conditional innovation lower
```
||(I−E_ℓ)centered(Φ+N)||₂
 ≥ c₀ β^-1 |c| max(0, |c|−C_p C(D+1)β^-1/2).
```
This uses true actual averaged L² chord, not a pointwise scalar mass floor. If a true residual has scaled error E, subtract E from RHS and multiply γ for actual innovation, orthogonality then determines actual loss. All dependence conditions must be checked at the current state. The criterion needs nonnegligible private coefficient versus path length/β and existing error; after branching, private weights can shrink geometrically, paths may share new links, noise can depend on selected ℓ, and a transverse refresh changes matrices of affected paths. The above exact affine update handles its changed matrix in one private occurrence, not a proof of closed transported quadratic class under arbitrary subsequent transverse integrations. In particular n_y term may require loop products; multiple appearances of same variable require higher moments and new cross terms. No depth-uniform summed loss, no corrected accumulated mean/covariance stability at expanding physical scale, no positive lower bound on total physical residual after arbitrary branches.

This provides an actual first transverse contribution to averaged energy removal on v21 exact branch, and a genuine transverse conditional observable spelling out the previously frozen matrix noise. It does not prove a q>3 spatial/local corrector family, cutoff budget, global auxiliary gap, all-order CT, physical-time gap, continuum existence or Yang–Mills mass gap. If other v21 work proves a transverse gain with alternative edge/schedule, count equivalent milestone once rather than serializing without proof.
