import CoarseProjection
import DoobKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
Author: Uncle Ted.
A conditional sufficient criterion for the exact projected-conductance predicate
from the Wilson reference archive. The good/bad separation estimates are still
physical obligations; no Yang–Mills gap or continuum construction is claimed.
-/
open MeasureTheory ProbabilityTheory Finset
open scoped BigOperators
noncomputable section
namespace NeoWilsonMixedCuts

variable {X I : Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I]
variable {μ : Measure X} [IsProbabilityMeasure μ]
variable (C : YM.Variance.Cells μ I) (P : I → I → ℝ)

def massSet (S : Finset I) : ℝ := ∑ i ∈ S, C.mass i

def flow (S T : Finset I) : ℝ := ∑ i ∈ S, ∑ j ∈ T, C.mass i * P i j

omit [Fintype I] [DecidableEq I] in
theorem mass_nonnegative (S : Finset I) : 0 ≤ massSet C S :=
  Finset.sum_nonneg fun i _ => (C.mass_pos i).le

omit [Fintype I] [DecidableEq I] in
theorem mass_mono {S T : Finset I} (h : S ⊆ T) : massSet C S ≤ massSet C T := by
  unfold massSet
  exact Finset.sum_le_sum_of_subset_of_nonneg h fun i _ _ => (C.mass_pos i).le

omit [Fintype I] [IsProbabilityMeasure μ] in
theorem mass_split (S G : Finset I) :
    massSet C (S ∩ G) + massSet C (S \ G) = massSet C S := by
  unfold massSet
  have hs : S ∩ G ⊆ S := Finset.inter_subset_left
  have he : S \ (S ∩ G) = S \ G := by
    ext i
    simp only [Finset.mem_sdiff, Finset.mem_inter]
    tauto
  have h := Finset.sum_sdiff (f := C.mass) hs
  rw [he] at h
  linarith

omit [DecidableEq I] in
theorem flow_mono_left (hP : C.Reversible P) {S T U : Finset I} (h : S ⊆ T) :
    flow C P S U ≤ flow C P T U := by
  unfold flow
  exact Finset.sum_le_sum_of_subset_of_nonneg h fun i _ _ =>
    Finset.sum_nonneg fun j _ => mul_nonneg (C.mass_pos i).le (hP.nonneg i j)

omit [DecidableEq I] in
theorem flow_mono_right (hP : C.Reversible P) {S T U : Finset I} (h : T ⊆ U) :
    flow C P S T ≤ flow C P S U := by
  unfold flow
  apply Finset.sum_le_sum
  intro i _
  exact Finset.sum_le_sum_of_subset_of_nonneg h fun j _ _ =>
    mul_nonneg (C.mass_pos i).le (hP.nonneg i j)

omit [Fintype I] [IsProbabilityMeasure μ] in
theorem flow_right_split (S G A : Finset I) :
    flow C P S (G ∩ A) + flow C P S (G \ A) = flow C P S G := by
  unfold flow
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro i _
  have hs : G ∩ A ⊆ G := Finset.inter_subset_left
  have he : G \ (G ∩ A) = G \ A := by
    ext j
    simp only [Finset.mem_sdiff, Finset.mem_inter]
    tauto
  have h := Finset.sum_sdiff (f := fun j => C.mass i * P i j) hs
  rw [he] at h
  linarith

omit [DecidableEq I] in
theorem incoming_le_mass (hP : C.Reversible P) (S T : Finset I) :
    flow C P S T ≤ massSet C T := by
  calc
    _ ≤ flow C P Finset.univ T := flow_mono_left C P hP (Finset.subset_univ S)
    _ = _ := by
      unfold flow massSet
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun j _ => C.invariant hP j

theorem escape_minus_incoming (hP : C.Reversible P) (A G : Finset I) {ε : ℝ}
    (hbad : ∀ i ∈ A \ G, ε ≤ ∑ j ∈ G, P i j) :
    ε * massSet C (A \ G) - massSet C (A ∩ G) ≤ flow C P A Aᶜ := by
  have hb : ε * massSet C (A \ G) ≤ flow C P (A \ G) G := by
    unfold massSet flow
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i hi => ?_
    rw [← Finset.mul_sum, mul_comm ε (C.mass i)]
    exact mul_le_mul_of_nonneg_left (hbad i hi) (C.mass_pos i).le
  have hs := flow_right_split C P (A \ G) G A
  have hi := incoming_le_mass C P hP (A \ G) (G ∩ A)
  rw [Finset.inter_comm G A] at hi hs
  have hsub : G \ A ⊆ Aᶜ := by
    intro j hj
    exact Finset.mem_compl.mpr (Finset.mem_sdiff.mp hj).2
  have hmono := (flow_mono_left C P hP (Finset.sdiff_subset : A \ G ⊆ A)).trans
    (flow_mono_right C P hP (S := A) hsub)
  linarith

theorem controlled_cut_visible (hP : C.Reversible P) (A G : Finset I) :
    flow C P (A ∩ G) (G \ A) ≤ flow C P A Aᶜ := by
  have hsub : G \ A ⊆ Aᶜ := by
    intro j hj
    exact Finset.mem_compl.mpr (Finset.mem_sdiff.mp hj).2
  exact (flow_mono_left C P hP (Finset.inter_subset_left : A ∩ G ⊆ A)).trans
    (flow_mono_right C P hP (S := A) hsub)

/-- Exact scalar case split. β captures the restriction estimate after the
    controlled-region mass correction, independent of regulator. -/
theorem mixed_cut_scalar {g b q ε β : ℝ} (hg : 0 ≤ g) (hb : 0 ≤ b)
    (hε : 0 < ε) (hβ : 0 < β) (h₁ : ε*b-g ≤ q) (h₂ : β*g ≤ q) :
    min 1 β * (ε/(2+ε)) * (g+b) ≤ q := by
  have hden : 0 < 2+ε := by linarith
  have hfrac : 0 ≤ ε/(2+ε) := div_nonneg hε.le hden.le
  have hmin : 0 ≤ min 1 β := le_min (by norm_num) hβ.le
  by_cases hs : g ≤ ε/2*b
  · have hbound : ε/(2+ε)*(g+b) ≤ ε/2*b := by
      rw [div_mul_eq_mul_div₀]
      apply (div_le_iff₀ hden).2
      nlinarith [mul_le_mul_of_nonneg_left hs hε.le]
    have hm : min 1 β * (ε/(2+ε)*(g+b)) ≤ ε/(2+ε)*(g+b) := by
      simpa using mul_le_mul_of_nonneg_right (min_le_left 1 β) (mul_nonneg hfrac (add_nonneg hg hb))
    calc
      _ = min 1 β * (ε/(2+ε)*(g+b)) := by ring
      _ ≤ _ := hm
      _ ≤ _ := hbound
      _ ≤ q := by linarith
  · have hh : ε/(2+ε)*(g+b) ≤ g := by
      rw [div_mul_eq_mul_div₀]
      apply (div_le_iff₀ hden).2
      nlinarith
    calc
      _ = min 1 β * (ε/(2+ε)*(g+b)) := by ring
      _ ≤ min 1 β * g := mul_le_mul_of_nonneg_left hh hmin
      _ ≤ β*g := mul_le_mul_of_nonneg_right (min_le_right 1 β) hg
      _ ≤ q := h₂

/-- Two local physical estimates suffice for the exact source finite projected
    matrix: return out of the bad region, and expansion inside the good region.
    The good region may vary with the regulator. -/
theorem two_region_all_cuts (hP : C.Reversible P) (G : Finset I)
    {δ ε h : ℝ} (hδ₀ : 0 ≤ δ) (hδ : δ < 1/2)
    (hε : 0 < ε) (hh : 0 < h)
    (hmass : 1-δ ≤ massSet C G)
    (hbad : ∀ i ∉ G, ε ≤ ∑ j ∈ G, P i j)
    (hgood : ∀ S : Finset I, S ⊆ G →
      h * min (massSet C S) (massSet C G-massSet C S) ≤ flow C P S (G \ S)) :
    ∀ A : Finset I, 0 < massSet C A → massSet C A ≤ 1/2 →
      (min 1 (h*(1-2*δ)) * (ε/(2+ε))) * massSet C A ≤ flow C P A Aᶜ := by
  intro A _ ha
  let g := massSet C (A ∩ G)
  let b := massSet C (A \ G)
  have hg : 0 ≤ g := mass_nonnegative C _
  have hb : 0 ≤ b := mass_nonnegative C _
  have hsplit : g+b = massSet C A := mass_split C A G
  have hghalf : g ≤ 1/2 := by linarith
  have hfactor : 0 < 1-2*δ := by linarith
  have hmin : (1-2*δ)*g ≤ min g (massSet C G-g) := by
    apply le_min
    · nlinarith [mul_nonneg hδ₀ hg]
    · nlinarith [mul_nonneg hδ₀ (sub_nonneg.mpr hghalf)]
  have hhgood := hgood (A ∩ G) Finset.inter_subset_right
  have he : G \ (A ∩ G) = G \ A := by
    ext j
    simp only [Finset.mem_sdiff, Finset.mem_inter]
    tauto
  rw [he] at hhgood
  have h₂ : (h*(1-2*δ))*g ≤ flow C P A Aᶜ := by
    calc
      _ = h*((1-2*δ)*g) := by ring
      _ ≤ h*min g (massSet C G-g) := mul_le_mul_of_nonneg_left hmin hh.le
      _ ≤ flow C P (A ∩ G) (G \ A) := hhgood
      _ ≤ _ := controlled_cut_visible C P hP A G
  have h₁ : ε*b-g ≤ flow C P A Aᶜ := escape_minus_incoming C P hP A G
    (fun i hi => hbad i (Finset.mem_sdiff.mp hi).2)
  rw [← hsplit]
  exact mixed_cut_scalar hg hb hε (mul_pos hh hfactor) h₁ h₂

/-- Conclusion is the archive's genuine ProjectedConductance, not a replacement
    finite exercise. Still conditional on missing Wilson estimates. -/
theorem exact_projected_conductance (K : Kernel X X) [IsMarkovKernel K]
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K) (G : Finset I)
    {δ ε h : ℝ} (hδ₀ : 0 ≤ δ) (hδ : δ < 1/2)
    (hε : 0 < ε) (hh : 0 < h)
    (hmass : 1-δ ≤ massSet C G)
    (hbad : ∀ i ∉ G, ε ≤ ∑ j ∈ G, C.projected K i j)
    (hgood : ∀ S : Finset I, S ⊆ G →
      h * min (massSet C S) (massSet C G-massSet C S) ≤ flow C (C.projected K) S (G \ S)) :
    C.ProjectedConductance K (min 1 (h*(1-2*δ)) * (ε/(2+ε))) := by
  rw [C.projectedConductance_iff K]
  exact two_region_all_cuts C (C.projected K) (C.projected_reversible K symm)
    G hδ₀ hδ hε hh hmass hbad hgood

/-- Uniform conclusion across the actual regulator-dependent Wilson slice
family once the SAME positive physical estimates have been established. -/
theorem uniform_exact_projected_conductance
    {A : Type*} {Y Cell : A → Type*} [∀ a, MeasurableSpace (Y a)]
    [∀ a, Fintype (Cell a)] [∀ a, DecidableEq (Cell a)]
    (ν : ∀ a, Measure (Y a)) [∀ a, IsProbabilityMeasure (ν a)]
    (D : ∀ a, YM.Variance.Cells (ν a) (Cell a))
    (K : ∀ a, Kernel (Y a) (Y a)) [∀ a, IsMarkovKernel (K a)]
    (symm : ∀ a, (ν a ⊗ₘ K a).map Prod.swap = ν a ⊗ₘ K a)
    (G : ∀ a, Finset (Cell a))
    {δ ε h : ℝ} (hδ₀ : 0 ≤ δ) (hδ : δ < 1/2)
    (hε : 0 < ε) (hh : 0 < h)
    (hmass : ∀ a, 1-δ ≤ massSet (D a) (G a))
    (hbad : ∀ a i, i ∉ G a → ε ≤ ∑ j ∈ G a, (D a).projected (K a) i j)
    (hgood : ∀ a (S : Finset (Cell a)), S ⊆ G a →
      h * min (massSet (D a) S) (massSet (D a) (G a)-massSet (D a) S) ≤
        flow (D a) ((D a).projected (K a)) S (G a \ S)) :
    ∃ c : ℝ, 0 < c ∧ ∀ a, (D a).ProjectedConductance (K a) c := by
  have hfactor : 0 < 1-2*δ := by linarith
  have hden : 0 < 2+ε := by linarith
  refine ⟨min 1 (h*(1-2*δ)) * (ε/(2+ε)),
    mul_pos (lt_min (by norm_num) (mul_pos hh hfactor)) (div_pos hε hden), ?_⟩
  intro a
  exact exact_projected_conductance (D a) (K a) (symm a) (G a)
    hδ₀ hδ hε hh (hmass a) (hbad a) (hgood a)

omit [DecidableEq I] [IsProbabilityMeasure μ] in
/-- Reverse flow equality for the source's actual reversible matrix. -/
theorem flow_symmetric (hP : C.Reversible P) (S T : Finset I) :
    flow C P S T = flow C P T S := by
  unfold flow
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => hP.balance i j

/-- Distinct incoming origin sets consume the same column capacity. -/
theorem incoming_disjoint_capacity (hP : C.Reversible P) (S T U : Finset I)
    (hd : Disjoint S T) :
    flow C P S U + flow C P T U ≤ massSet C U := by
  have hsum : flow C P (S ∪ T) U = flow C P S U + flow C P T U := by
    unfold flow
    exact Finset.sum_union hd
  rw [← hsum]
  exact incoming_le_mass C P hP _ _

/-- The controlled and large-field contributions both escape through the
    same complement; use reversibility to charge the controlled crossing
    to incoming capacity. -/
theorem capacity_cut_bound (hP : C.Reversible P) (A G : Finset I) {ε : ℝ}
    (hbad : ∀ i ∈ A \ G, ε ≤ ∑ j ∈ G, P i j) :
    ε * massSet C (A \ G) - massSet C (A ∩ G) +
      2 * flow C P (A ∩ G) (G \ A) ≤ flow C P A Aᶜ := by
  have hb : ε * massSet C (A \ G) ≤ flow C P (A \ G) G := by
    unfold massSet flow
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i hi => ?_
    rw [← Finset.mul_sum, mul_comm ε (C.mass i)]
    exact mul_le_mul_of_nonneg_left (hbad i hi) (C.mass_pos i).le
  have hsplit := flow_right_split C P (A \ G) G A
  rw [Finset.inter_comm G A] at hsplit
  have hd : Disjoint (A \ G) (G \ A) :=
    Finset.disjoint_left.mpr fun i hi hj => (Finset.mem_sdiff.mp hi).2 (Finset.mem_sdiff.mp hj).1
  have hcap := incoming_disjoint_capacity C P hP (A \ G) (G \ A) (A ∩ G) hd
  rw [flow_symmetric C P hP (G \ A) (A ∩ G)] at hcap
  have hleft : flow C P (A ∩ G) (G \ A) + flow C P (A \ G) (G \ A) =
      flow C P A (G \ A) := by
    unfold flow
    exact Finset.sum_inter_add_sum_sdiff A G _
  have hsub : G \ A ⊆ Aᶜ := by
    intro j hj
    exact Finset.mem_compl.mpr (Finset.mem_sdiff.mp hj).2
  have hmono := flow_mono_right C P hP (S := A) hsub
  linarith

/-- Stronger scalar estimate from both capacity inequalities. -/
theorem sharp_capacity_scalar {g b q ε α : ℝ}
    (hg : 0 ≤ g) (hb : 0 ≤ b) (hε : 0 < ε)
    (hα : 0 < α) (hα1 : α ≤ 1)
    (h₁ : α*g ≤ q) (h₂ : ε*b-g+2*α*g ≤ q) :
    min ε (α*ε/(1+ε-α)) * (g+b) ≤ q := by
  have hden : 0 < 1+ε-α := by linarith
  have hmass : 0 ≤ g+b := add_nonneg hg hb
  by_cases hd : 0 ≤ 1+ε-2*α
  · have hA := mul_le_mul_of_nonneg_left h₁ hd
    have hB := mul_le_mul_of_nonneg_left h₂ hα.le
    have hh : (α*ε/(1+ε-α))*(g+b) ≤ q := by
      rw [div_mul_eq_mul_div₀]
      apply (div_le_iff₀ hden).2
      nlinarith
    exact (mul_le_mul_of_nonneg_right (min_le_right _ _) hmass).trans hh
  · have hh : ε*(g+b) ≤ q := by
      have hlt : 1+ε-2*α < 0 := lt_of_not_ge hd
      have hneg : 0 ≤ -(1+ε-2*α) := by linarith
      nlinarith [mul_nonneg hneg hg]
    exact (mul_le_mul_of_nonneg_right (min_le_left _ _) hmass).trans hh

/-- Sharper projected-conductance criterion using the same missing physical
    estimates, with α≤1 (can always weaken the good constant to ≤1). -/
theorem sharp_exact_projected_conductance (K : Kernel X X) [IsMarkovKernel K]
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K) (G : Finset I)
    {δ ε h : ℝ} (hδ₀ : 0 ≤ δ) (hδ : δ < 1/2)
    (hε : 0 < ε) (hh : 0 < h) (hα1 : h*(1-2*δ) ≤ 1)
    (hmass : 1-δ ≤ massSet C G)
    (hbad : ∀ i ∉ G, ε ≤ ∑ j ∈ G, C.projected K i j)
    (hgood : ∀ S : Finset I, S ⊆ G →
      h * min (massSet C S) (massSet C G-massSet C S) ≤ flow C (C.projected K) S (G \ S)) :
    C.ProjectedConductance K
      (min ε ((h*(1-2*δ))*ε/(1+ε-h*(1-2*δ)))) := by
  rw [C.projectedConductance_iff K]
  intro A _ ha
  let P := C.projected K
  let g := massSet C (A ∩ G)
  let b := massSet C (A \ G)
  let α := h*(1-2*δ)
  have hP : C.Reversible P := C.projected_reversible K symm
  have hg : 0 ≤ g := mass_nonnegative C _
  have hb : 0 ≤ b := mass_nonnegative C _
  have hsplit : g+b = massSet C A := mass_split C A G
  have hamass : massSet C A ≤ 1/2 := ha
  have hghalf : g ≤ 1/2 := by linarith
  have hfactor : 0 < 1-2*δ := by linarith
  have hmin : (1-2*δ)*g ≤ min g (massSet C G-g) := by
    apply le_min
    · nlinarith [mul_nonneg hδ₀ hg]
    · nlinarith [mul_nonneg hδ₀ (sub_nonneg.mpr hghalf)]
  have hhgood := hgood (A ∩ G) Finset.inter_subset_right
  have he : G \ (A ∩ G) = G \ A := by
    ext j
    simp only [Finset.mem_sdiff, Finset.mem_inter]
    tauto
  rw [he] at hhgood
  have hcontrol : α*g ≤ flow C P (A ∩ G) (G \ A) := by
    calc
      _ = h*((1-2*δ)*g) := by dsimp [α]; ring
      _ ≤ h*min g (massSet C G-g) := mul_le_mul_of_nonneg_left hmin hh.le
      _ ≤ _ := hhgood
  have h₁ := hcontrol.trans (controlled_cut_visible C P hP A G)
  have hcap : ε*b-g+2*flow C P (A ∩ G) (G \ A) ≤ flow C P A Aᶜ :=
    capacity_cut_bound C P hP A G (fun i hi => hbad i (Finset.mem_sdiff.mp hi).2)
  have h₂ : ε*b-g+2*α*g ≤ flow C P A Aᶜ := by linarith
  have hs := sharp_capacity_scalar hg hb hε (mul_pos hh hfactor) hα1 h₁ h₂
  rw [hsplit] at hs
  exact hs

/-- Positive sharpened constant, common to every admissible cutoff. -/
theorem sharp_rate_positive {δ ε h : ℝ} (hδ : δ < 1/2) (hε : 0 < ε)
    (hh : 0 < h) (hα1 : h*(1-2*δ) ≤ 1) :
    0 < min ε ((h*(1-2*δ))*ε/(1+ε-h*(1-2*δ))) := by
  have hfactor : 0 < 1-2*δ := by linarith
  have hden : 0 < 1+ε-h*(1-2*δ) := by linarith
  exact lt_min hε (div_pos (mul_pos (mul_pos hh hfactor) hε) hden)

/-- Uniform stronger bound using the exact original projected-conductance
predicate. This conditional theorem still requires actual Wilson data. -/
theorem uniform_sharp_exact_projected_conductance
    {A : Type*} {Y Cell : A → Type*} [∀ a, MeasurableSpace (Y a)]
    [∀ a, Fintype (Cell a)] [∀ a, DecidableEq (Cell a)]
    (ν : ∀ a, Measure (Y a)) [∀ a, IsProbabilityMeasure (ν a)]
    (D : ∀ a, YM.Variance.Cells (ν a) (Cell a))
    (K : ∀ a, Kernel (Y a) (Y a)) [∀ a, IsMarkovKernel (K a)]
    (symm : ∀ a, (ν a ⊗ₘ K a).map Prod.swap = ν a ⊗ₘ K a)
    (G : ∀ a, Finset (Cell a))
    {δ ε h : ℝ} (hδ₀ : 0 ≤ δ) (hδ : δ < 1/2)
    (hε : 0 < ε) (hh : 0 < h) (hα1 : h*(1-2*δ) ≤ 1)
    (hmass : ∀ a, 1-δ ≤ massSet (D a) (G a))
    (hbad : ∀ a i, i ∉ G a → ε ≤ ∑ j ∈ G a, (D a).projected (K a) i j)
    (hgood : ∀ a (S : Finset (Cell a)), S ⊆ G a →
      h * min (massSet (D a) S) (massSet (D a) (G a)-massSet (D a) S) ≤
        flow (D a) ((D a).projected (K a)) S (G a \ S)) :
    ∃ c : ℝ, 0 < c ∧ ∀ a, (D a).ProjectedConductance (K a) c := by
  refine ⟨min ε ((h*(1-2*δ))*ε/(1+ε-h*(1-2*δ))),
    sharp_rate_positive hδ hε hh hα1, ?_⟩
  intro a
  exact sharp_exact_projected_conductance (D a) (K a) (symm a) (G a)
    hδ₀ hδ hε hh hα1 (hmass a) (hbad a) (hgood a)

#print axioms mass_nonnegative
#print axioms mass_mono
#print axioms mass_split
#print axioms flow_mono_left
#print axioms flow_mono_right
#print axioms flow_right_split
#print axioms incoming_le_mass
#print axioms controlled_cut_visible
#print axioms flow_symmetric
#print axioms incoming_disjoint_capacity
#print axioms escape_minus_incoming
#print axioms mixed_cut_scalar
#print axioms two_region_all_cuts
#print axioms exact_projected_conductance
#print axioms uniform_exact_projected_conductance
#print axioms capacity_cut_bound
#print axioms sharp_capacity_scalar
#print axioms sharp_exact_projected_conductance
#print axioms sharp_rate_positive
#print axioms uniform_sharp_exact_projected_conductance
end NeoWilsonMixedCuts

