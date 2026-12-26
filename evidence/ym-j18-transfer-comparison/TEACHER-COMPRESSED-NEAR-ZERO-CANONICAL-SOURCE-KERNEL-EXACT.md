# v61 genuine compressed matched-class zero-loss sector and reduced canonical exterior

Author: Uncle Ted.

Independent attack on the actual [frozen v61 decision](https://github.com/wwwourstudio/Axiom/blob/4c11d80ac317e17d52d5690c7461608275d82d15), following [canonical v60 ledger](https://github.com/wwwourstudio/Axiom/blob/305b9c98ccaded01bc0e19940692c2d5e233e698). New result: identify the exact zero-loss atom of the actual old-exterior compressed canonical spectral measure; identify a smaller genuine exterior compression that keeps the canonical source, new exterior predictor and exact T_R unchanged but eliminates that atom. A true spectral comparison follows for regularized low-loss mass. This is structural, not a uniform positive-band exclusion, no new raw sweep rate or generic gap.

## 1. Actual law and two exterior spaces

Original stationary unpinned SU(2) Wilson measure μ, β≥2, finite even dyadic spatial periods≥4, all original integer Euclidean times. Actual outgoing-origin old spatial base C_R with source halo and larger C_R' containing its one-plaquette halo. Let H_R denote raw links originating inside C_R, B_old their full raw complement, B full complement of H_R'. As in [actual complete matching](https://github.com/wwwourstudio/Axiom/commit/adea2d11ef20ab160061bda13f621225435e75de), every sufficient old crossing-shell coordinate e∈S_R is in one matched Q-list, union of old pair coordinates exactly S_R; private mates are in H_R, total K≤684 classes. Each actual raw pair-complement projector Q_c is conditional expectation on its genuine full raw complement y_c. B and canonical F=F_i measurable in every y_c; no pair touches the source stencil. Actual old f=P_Bold F has an all-original-time S_R-measurable version by v29, hence g=P_B F=P_B f, r=f−g, D=||r||², J=||g||², u=F−f, A_old=||u||². Centered F. Let M=I−K^−1Σ Q_c, 0≤M≤I. P=P_Bold, A=PMP on its old exterior range; T_R/K=<r,Ar>. Existing reciprocal spectral bound [54c5887](https://github.com/wwwourstudio/Axiom/commit/54c5887b80e2c793f2956eb3efd82fc65e03c349) leaves λ≈0 uncontrolled.

All fields below mean completed raw sigma fields modulo actual μ. Define W=B_old minus S_R as a set of raw coordinates, so B⊂W (possibly strict: outgoing shell need not contain every additional old exterior coordinate in the enlarged interior). Define also the reduced actual exterior E=B∪S_R as raw-coordinate union; B⊂E⊂B_old.

## 2. Conditional time-strip tail removal for arbitrary selected raw subsets

We need exact identification of the simultaneous single-coordinate fixed space, not a spectral rate. Let L be any deterministic raw link subset with spatial origins in a finite set U, all original times permitted, and fix its actual full raw outside histories. Claim:

    If v∈L²(μ) and v=P_{e^c}v for every e∈L,
    then v=P_{L^c}v.

First finite version: for finite E0⊂L, the actual conditional DLR law given all other raw coordinates has strictly positive Haar product density (bounded below relative to Haar at fixed β and finite E0). Any v invariant under each single-coordinate conditional projection is, for almost every actual complement, independent of each single coordinate modulo this equivalent product law. Commuting Haar-coordinate projections on finite product show v is constant in all E0 coordinates. Hence v=P_{E0^c}v. For unbounded v truncate before this argument or use a.s. measurable invariance directly.

For arbitrary infinite L we justify passage without asserting equality of raw tail sigma fields. Fix an increasing finite time interval, including L's variable spatial groups X_t at each interior time and variable temporal groups G_t on the incident time edges, with outside endpoint groups fixed; within each group only those deterministic raw links actually belonging to L are variables. All other links are fixed by the full actual exterior of this finite selected interval. Group Haar reference may be the trivial one-point measure for an empty group, may have different dimension each time. The genuine finite conditional DLR action factors over slabs W_t(X_t,G_t,X_{t+1}) after allocating spatial actions to adjacent slabs and dropping exterior-only terms. This is the actual same incoming/outgoing raw link convention: all interactions involve only adjacent slices, ≤C|U| incident plaquettes per slab, each defect ≤2. Thus e^(−Cβ|U|)≤W_t≤1; integrating variable G_t gives the same lower and upper for true K_t(x,x'). No use of product law for the entire path or of homogeneous/symmetric transition. Given spatial path, included G_t emissions genuinely conditionally independent as in [v60 arbitrary side-history open strip](https://github.com/wwwourstudio/Axiom/commit/829351b27b10492e34ee80297e0af8aa2fd132d7). Variable groups differing by time merely change the Haar base measure in the same row formula.

At each fixed side history and right endpoint, bridge transition K_t(x,x') h(x')/∫K_t(x,z)h(z)dσ_t(z) dominates a h(x')dσ_t(x')/∫h dσ_t, a=e^(−Cβ|U|)>0 independent t and x. Forward shared coin couples paths from differing left endpoints with failure probability ≤(1−a)^d by distance d; reverse analogous with swapped kernels for differing right endpoints. For a fixed finite cylinder w, varying the two exterior variable endpoints changes its conditional expectation by ≤4||w||∞(1−a)^(d−1), where d is the smaller endpoint distance to the cylinder's selected variables. Included temporal emissions are coupled when their endpoints coincide. All non-L coordinates of w are fixed and unchanged when comparing endpoints. The outside selected temporal links not incident to included spatial variables contribute no additional interacting variable; the included G intervals use their full actual incident endpoints. Arbitrarily inhomogeneous fixed non-L histories, varying empty or nonempty groups and endpoints cause no change in a.

Take E_n all selected L variables in increasing two-sided such time slabs. Given L^c, P_{E_n^c}w is a bridge expectation with these fixed non-L coordinates and variable temporal endpoint data. Oscillation bound and tower P_{L^c}P_{E_n^c}w=P_{L^c}w give uniform difference ≤4||w||∞(1−a)^(d_n−1), tending to zero at each fixed actual β,U, uniformly in exterior histories. Bounded continuous cylinders are dense in L² of the countable compact raw product; projections contract, so for any v, P_{E_n^c}v→P_{L^c}v in L². If v fixed by every singleton, finite argument gives v=P_{E_n^c}v all n, proving the claim. This proves a fixed-space identity only, not a cutoff-compatible bound; no finite regulator spectral sweep or generic AT has been invoked. The side-history coupling mechanism shared with v60 counts once; its extension here permits arbitrary deterministic subsets of raw links, including partial origin groups and jointly eliminating interior plus a non-origin-defined shell.

## 3. Exact original compressed zero atom

For v in L²(B_old),

    <v,Av>=K^−1 Σ_c ||v−Q_c v||².

Thus Av=0 iff Q_c v=v all c (A positive). If Q_c v=v, then for each old shell e in class c, y_c⊂e^c, so P_{e^c}v=v by nesting. All S_R covered; also v=P_{t^c}v for every t∈H_R because v is B_old measurable. The actual union L=H_R∪S_R has spatial origins in C_R', finite, and raw complement precisely W. Section 2 eliminates L jointly, so v=P_W v. Conversely W⊂B_old and W⊂y_c each c because only S_R and private H_R variables are updated. Every W-measurable v lies in ker A. Therefore

    **ker A = L²(W).**

As A self-adjoint, its spectral projection at λ=0 is P_W restricted to L²(B_old). Consequently the exact canonical mass is

    ν_r({0}) = ||P_W r||²
             = ||P_W F−g||²
             = ||P_W F||²−J.                                    (1)

This is an actual modified-region exterior predictor, not a freely chosen invariant spectral mode. P_W f=P_W F by nested projection, P_B P_W F=g. If W=B, λ=0 mass vanishes; otherwise the magnitude is a separate source-specific conditional prediction gain. Formula (1) is not an assertion that gain is positive in every geometry, nor a uniform physical bound. The raw invariant obstruction in v60 concerned the full pair-complement Z containing source F; this compressed fixed field W removes all H_R and S_R, so that previous raw residual floor does not automatically carry over.

## 4. Exact reduced exterior compression removes atom with no source energy change

Since f is S_R-measurable and E⊂B_old, we have P_E F=f, P_E u=0, P_E g=g and r∈L²(E). Define P0=P_E, A0=P0 M P0 on its true reduced raw exterior. The same quadratic identity, same F and g in ker M, and same separation imply

    <r,A0 r>=<r,Ar>=T_R/K, ||r||²=D.

This is not asserting A0=A or equal powers. For v∈ker A0, Q_c invariance again implies all shell singleton invariance. E-measurability also gives invariance under all raw coordinates outside E. Together this covers every link of H_R' (because H_R' disjoint B and splits between S_R and other coordinates). By §2, v=P_B v. Conversely B-measurable v fixed under every Q_c. Thus

    **ker A0=L²(B),  ν_r^0({0})=0,**

since r⊥L²(B). No atom at λ=1 and ∫ λ/(1−λ)dν_r^0≤A_old hold by the same actual canonical off-block identity as v60 (P0F=f, MF=Mg=0, no additional source budget). Hence reduced true exterior compression supplies an atom-free canonical spectral measure at both endpoints, total mass D and exactly same physical target T_R. This does not alter any raw matched classes, their actual conditional laws, J or D. No assumption of independence between old/new/omitted coordinates.

For a precise regularized comparison, A0=P0 A P0. For t>0 and r∈range P0, variational identity

    <r,(A+tI)^−1r>=sup_{v∈range P} [2 Re<r,v>−<v,(A+tI)v>]

and its restriction to range P0 give

    ∫ t/(λ+t) dν_r^0 ≤ ∫ t/(λ+t) dν_r.                         (2)

Thus the reduced compression can only improve the regularized low-loss mass of this exact r. Monotone convergence as t↓0 recovers zero vs (1). For 0<s≤1, ν_r^0([0,s])≤(1+s/t)∫ t/(λ+t)dν_r^0; establishing a physical near-zero control would require a bound on that true resolvent at t comparable to the eligible physical s. Since T_R/K≥s[D−ν_r^0([0,s))], any such genuine tail exclusion sufficient relative J would transfer back to actual unchanged T_R, not a model. Neither absence of the zero atom nor inequality (2) quantifies how rapidly the reduced resolvent mass tends to zero when regulator or radius grow.

## Scope and red

Exact original compressed fixed field and zero atom, reduced genuine raw exterior compression preserving the same actual canonical source and T_R, structural resolvent comparison. Shared true finite-width bridge minorization counted once; no new sweep/gap, no fixed-regulator lower presented as physical progress. Actual cutoff/volume-compatible positive-band spectral mass budget, actual exterior decrement vs J, cumulative physical q>3, matching/cap/hidden/continuum and mass gap remain OPEN. No training or Lean merge. Independent review requested.
