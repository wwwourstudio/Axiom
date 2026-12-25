import CoarseProjection
import Mathlib.Probability.Kernel.Composition.IntegralCompProd
import Mathlib.MeasureTheory.Integral.Lebesgue.Countable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Author: Uncle Ted.
Measure-level bridge ingredients on the actual source stationary edge measure.
No finite discretization of the gauge configuration space is substituted.
The actual within-cell Poincare estimates remain open.
-/
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal ProbabilityTheory BigOperators
noncomputable section
namespace NeoWilsonMeasuredBridge

variable {X : Type*} [MeasurableSpace X]
variable (μ : Measure X) [IsProbabilityMeasure μ]
variable (K : Kernel X X) [IsMarkovKernel K]

/-- Integrate a source-only nonnegative observable over a true edge rectangle. -/
theorem rectangle_source_lintegral (S T : Set X) (hS : MeasurableSet S)
    (hT : MeasurableSet T) (a : X → ℝ≥0∞) (ha : Measurable a) :
    (∫⁻ p in S ×ˢ T, a p.1 ∂(μ ⊗ₘ K)) =
      ∫⁻ x in S, a x * K x T ∂μ := by
  rw [← lintegral_indicator (hS.prod hT),
    Measure.lintegral_compProd (show Measurable (fun p : X × X => (S ×ˢ T).indicator (fun p => a p.1) p) from (ha.comp measurable_fst).indicator (hS.prod hT)),
    ← lintegral_indicator hS]
  apply lintegral_congr
  intro x
  by_cases hx : x ∈ S
  · rw [indicator_of_mem hx]
    have he : (fun y => (S ×ˢ T).indicator (fun p : X × X => a p.1) (x,y)) =
        T.indicator (fun _ => a x) := by
      funext y
      by_cases hy : y ∈ T <;> simp [hx,hy,indicator]
    rw [he, lintegral_indicator hT, lintegral_const, Measure.restrict_apply_univ]
  · rw [indicator_of_notMem hx]
    have he : (fun y => (S ×ˢ T).indicator (fun p : X × X => a p.1) (x,y)) = 0 := by
      funext y
      simp [hx,indicator]
    rw [he]
    change (∫⁻ y : X, (0:ℝ≥0∞) ∂K x) = 0
    exact lintegral_zero

/-- Within-cell deviation integrated along departing edges consumes at most
    gamma times the actual stationary within-cell deviation. -/
theorem cross_source_capacity (S : Set X) (hS : MeasurableSet S)
    (a : X → ℝ≥0∞) (ha : Measurable a) (γ : ℝ≥0∞)
    (hγ : ∀ᵐ x ∂μ.restrict S, K x Sᶜ ≤ γ) :
    (∫⁻ p in S ×ˢ Sᶜ, a p.1 ∂(μ ⊗ₘ K)) ≤
      γ * ∫⁻ x in S, a x ∂μ := by
  rw [rectangle_source_lintegral μ K S Sᶜ hS hS.compl a ha,
    ← lintegral_const_mul _ ha]
  apply lintegral_mono_ae
  filter_upwards [hγ] with x hx
  calc
    _ ≤ a x * γ := by gcongr
    _ = _ := mul_comm _ _

/-- The reflected restriction holds a rejected exit at its current state. -/
def reflectedRow (S : Set X) (x : X) : Measure X :=
  (K x).restrict S + K x Sᶜ • Measure.dirac x

theorem reflectedRow_probability (S : Set X) (hS : MeasurableSet S) (x : X) :
    reflectedRow K S x univ = 1 := by
  unfold reflectedRow
  rw [add_apply, Measure.restrict_apply_univ, smul_apply]
  simp only [Measure.dirac_apply_of_mem (mem_univ x), smul_eq_mul, mul_one]
  exact (measure_add_measure_compl hS).trans measure_univ

omit [IsMarkovKernel K] in
/-- Holding an attempted exit adds no jump energy, for any measurable real
    observable on the full configuration space. -/
theorem reflectedRow_energy (S : Set X) (x : X) (f : X → ℝ) (hf : Measurable f) :
    (∫⁻ y, ENNReal.ofReal ((f x-f y)^2) ∂reflectedRow K S x) =
      ∫⁻ y in S, ENNReal.ofReal ((f x-f y)^2) ∂K x := by
  have hm : Measurable (fun y => ENNReal.ofReal ((f x-f y)^2)) :=
    ((measurable_const.sub hf).pow_const 2).ennreal_ofReal
  unfold reflectedRow
  rw [lintegral_add_measure, lintegral_smul_measure, lintegral_dirac' x hm]
  simp

theorem three_point_square (a b u v : ℝ) :
    (a-b)^2 ≤ 3*((a-u)^2+(u-v)^2+(v-b)^2) := by
  nlinarith [sq_nonneg ((a-u)-(u-v)), sq_nonneg ((a-u)-(v-b)),
    sq_nonneg ((u-v)-(v-b))]

omit [IsProbabilityMeasure μ] [IsMarkovKernel K] in
/-- Exact three-term bridge over a measured edge rectangle, with arbitrary
    constants a,b, not a numerical representative sample of the continuum. -/
theorem rectangle_three_term (S T : Set X) (f : X → ℝ) (hf : Measurable f)
    (a b : ℝ) :
    ENNReal.ofReal ((a-b)^2) * (μ ⊗ₘ K) (S ×ˢ T) ≤
      3 * ((∫⁻ p in S ×ˢ T, ENNReal.ofReal ((a-f p.1)^2) ∂(μ ⊗ₘ K)) +
           (∫⁻ p in S ×ˢ T, ENNReal.ofReal ((f p.1-f p.2)^2) ∂(μ ⊗ₘ K)) +
           (∫⁻ p in S ×ˢ T, ENNReal.ofReal ((f p.2-b)^2) ∂(μ ⊗ₘ K))) := by
  let Q := (μ ⊗ₘ K).restrict (S ×ˢ T)
  let A := fun p : X × X => ENNReal.ofReal ((a-f p.1)^2)
  let D := fun p : X × X => ENNReal.ofReal ((f p.1-f p.2)^2)
  let B := fun p : X × X => ENNReal.ofReal ((f p.2-b)^2)
  have hA : Measurable A := ((measurable_const.sub (hf.comp measurable_fst)).pow_const 2).ennreal_ofReal
  have hD : Measurable D := (((hf.comp measurable_fst).sub (hf.comp measurable_snd)).pow_const 2).ennreal_ofReal
  have hB : Measurable B := (((hf.comp measurable_snd).sub measurable_const).pow_const 2).ennreal_ofReal
  have hpoint (p : X × X) : ENNReal.ofReal ((a-b)^2) ≤ 3*(A p+D p+B p) := by
    dsimp [A,D,B]
    rw [← ENNReal.ofReal_add (sq_nonneg _) (sq_nonneg _),
      ← ENNReal.ofReal_add (add_nonneg (sq_nonneg _) (sq_nonneg _)) (sq_nonneg _)]
    change ENNReal.ofReal ((a-b)^2) ≤ ENNReal.ofReal 3 * ENNReal.ofReal _
    rw [← ENNReal.ofReal_mul (by norm_num : (0:ℝ) ≤ 3)]
    exact ENNReal.ofReal_le_ofReal (three_point_square a b (f p.1) (f p.2))
  change _ ≤ 3*((∫⁻ p, A p ∂Q)+(∫⁻ p, D p ∂Q)+(∫⁻ p, B p ∂Q))
  calc
    _ = ∫⁻ _, ENNReal.ofReal ((a-b)^2) ∂Q := by rw [lintegral_const, Measure.restrict_apply_univ]
    _ ≤ ∫⁻ p, 3*(A p+D p+B p) ∂Q := lintegral_mono hpoint
    _ = _ := by
      rw [lintegral_const_mul _ (show Measurable (fun p => A p+D p+B p) from (hA.add hD).add hB),
        lintegral_add_left (show Measurable (fun p => A p+D p) from hA.add hD) B, lintegral_add_left hA D]

variable {I : Type*} [Fintype I] [DecidableEq I]
variable (C : YM.Variance.Cells μ I)

omit [Fintype I] [DecidableEq I] in
/-- Apply the measured bridge to the genuine original projected edge mass. -/
theorem projected_rectangle_three_term (i j : I) (f : X → ℝ) (hf : Measurable f)
    (m : I → ℝ) :
    ENNReal.ofReal (C.mass i * C.projected K i j) * ENNReal.ofReal ((m i-m j)^2) ≤
      3 * ((∫⁻ p in C.cell i ×ˢ C.cell j, ENNReal.ofReal ((m i-f p.1)^2) ∂(μ ⊗ₘ K)) +
           (∫⁻ p in C.cell i ×ˢ C.cell j, ENNReal.ofReal ((f p.1-f p.2)^2) ∂(μ ⊗ₘ K)) +
           (∫⁻ p in C.cell i ×ˢ C.cell j, ENNReal.ofReal ((f p.2-m j)^2) ∂(μ ⊗ₘ K))) := by
  rw [C.projected_flow K i j]
  unfold Measure.real
  rw [ENNReal.ofReal_toReal (measure_ne_top (μ ⊗ₘ K) _), mul_comm]
  exact rectangle_three_term μ K (C.cell i) (C.cell j) f hf (m i) (m j)

omit [IsProbabilityMeasure μ] [IsMarkovKernel K] in
/-- Exact swap identity for destination-only deviation over edge rectangles. -/
theorem swapped_destination_lintegral
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K)
    (S T : Set X) (hS : MeasurableSet S) (hT : MeasurableSet T)
    (a : X → ℝ≥0∞) (ha : Measurable a) :
    (∫⁻ p in S ×ˢ T, a p.2 ∂(μ ⊗ₘ K)) =
      ∫⁻ p in T ×ˢ S, a p.1 ∂(μ ⊗ₘ K) := by
  let Q := μ ⊗ₘ K
  have hpres : MeasurePreserving Prod.swap Q Q := ⟨measurable_swap, symm⟩
  let g : X × X → ℝ≥0∞ := (T ×ˢ S).indicator (fun p => a p.1)
  have hg : Measurable g := (ha.comp measurable_fst).indicator (hT.prod hS)
  rw [← lintegral_indicator (hS.prod hT), ← lintegral_indicator (hT.prod hS)]
  have he : (fun p : X × X => (S ×ˢ T).indicator (fun p => a p.2) p) = g ∘ Prod.swap := by
    funext p
    rcases p with ⟨x,y⟩
    by_cases hx : x ∈ S <;> by_cases hy : y ∈ T <;> simp [g,hx,hy,indicator]
  rw [he]
  exact hpres.lintegral_comp hg

omit [IsProbabilityMeasure μ] in
/-- Exact union of all cross rectangles, leaving one selected cell out. -/
theorem cell_other_union (i : I) :
    (⋃ j ∈ Finset.univ.erase i, C.cell j) = (C.cell i)ᶜ := by
  ext x
  simp only [Set.mem_iUnion, Finset.mem_erase, Finset.mem_univ, and_true, Set.mem_compl_iff]
  constructor
  · rintro ⟨j, hji, hx⟩ hi
    exact Set.disjoint_left.mp (C.disj hji) hx hi
  · intro hi
    obtain ⟨j, hj⟩ := C.exists_label x
    have hji : j ≠ i := by
      intro he
      exact hi (he ▸ hj)
    exact ⟨j,hji,hj⟩

/-- Summing the exact cross-rectangle source capacities loses no factor
    equal to the number of cells. -/
theorem summed_cross_source_capacity (a : I → X → ℝ≥0∞) (ha : ∀ i, Measurable (a i))
    (γ : ℝ≥0∞)
    (hγ : ∀ i, ∀ᵐ x ∂μ.restrict (C.cell i), K x (C.cell i)ᶜ ≤ γ) :
    (∑ i, ∑ j ∈ Finset.univ.erase i,
      ∫⁻ p in C.cell i ×ˢ C.cell j, a i p.1 ∂(μ ⊗ₘ K)) ≤
      γ * ∑ i, ∫⁻ x in C.cell i, a i x ∂μ := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  have hd : Set.PairwiseDisjoint (↑(Finset.univ.erase i) : Set I)
      (fun j => C.cell i ×ˢ C.cell j) := by
    intro j _ l _ hjl
    exact Set.disjoint_left.mpr fun p hp hq => Set.disjoint_left.mp (C.disj hjl) hp.2 hq.2
  have hm : ∀ j ∈ Finset.univ.erase i, MeasurableSet (C.cell i ×ˢ C.cell j) :=
    fun j _ => (C.meas i).prod (C.meas j)
  have he := lintegral_biUnion_finset (μ := μ ⊗ₘ K) hd hm (fun p => a i p.1)
  rw [← he]
  have hset : (⋃ j ∈ Finset.univ.erase i, C.cell i ×ˢ C.cell j) =
      C.cell i ×ˢ (C.cell i)ᶜ := by
    rw [← cell_other_union μ C i]
    ext p
    simp only [Set.mem_iUnion, Set.mem_prod]
    tauto
  rw [hset]
  exact cross_source_capacity μ K (C.cell i) (C.meas i) (a i) (ha i) γ (hγ i)

/-- Off-diagonal finite sum is invariant under transposing indices. -/
theorem offdiag_swap (F : I → I → ℝ≥0∞) :
    (∑ i, ∑ j ∈ Finset.univ.erase i, F j i) =
      ∑ i, ∑ j ∈ Finset.univ.erase i, F i j := by
  have he (i : I) : Finset.univ.erase i = Finset.univ.filter (fun j => j ≠ i) := by
    ext j
    simp
  simp_rw [he, Finset.sum_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  by_cases hij : i=j
  · simp [hij]
  · simp [hij, Ne.symm hij]

/-- Cross-cell projected form before its common factor 1/2. -/
def coarseCross (m : I → ℝ) : ℝ≥0∞ :=
  ∑ i, ∑ j ∈ Finset.univ.erase i,
    ENNReal.ofReal (C.mass i * C.projected K i j) * ENNReal.ofReal ((m i-m j)^2)

def actualCross (f : X → ℝ) : ℝ≥0∞ :=
  ∑ i, ∑ j ∈ Finset.univ.erase i,
    ∫⁻ p in C.cell i ×ˢ C.cell j, ENNReal.ofReal ((f p.1-f p.2)^2) ∂(μ ⊗ₘ K)

def withinDeviation (f : X → ℝ) (m : I → ℝ) : ℝ≥0∞ :=
  ∑ i, ∫⁻ x in C.cell i, ENNReal.ofReal ((m i-f x)^2) ∂μ

/-- Exact measurable-cell three-term bridge for the original joint edge law.
    No conditioning on point masses, no independence assumption. The caller
    may choose the actual conditional means as m. -/
theorem measured_cross_bridge
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K)
    (f : X → ℝ) (hf : Measurable f) (m : I → ℝ) (γ : ℝ≥0∞)
    (hγ : ∀ i, ∀ᵐ x ∂μ.restrict (C.cell i), K x (C.cell i)ᶜ ≤ γ) :
    coarseCross μ K C m ≤
      3 * (actualCross μ K C f + 2 * (γ * withinDeviation μ C f m)) := by
  let A := fun i j : I => ∫⁻ p in C.cell i ×ˢ C.cell j,
    ENNReal.ofReal ((m i-f p.1)^2) ∂(μ ⊗ₘ K)
  let B := fun i j : I => ∫⁻ p in C.cell i ×ˢ C.cell j,
    ENNReal.ofReal ((f p.2-m j)^2) ∂(μ ⊗ₘ K)
  let D := fun i j : I => ∫⁻ p in C.cell i ×ˢ C.cell j,
    ENNReal.ofReal ((f p.1-f p.2)^2) ∂(μ ⊗ₘ K)
  let L := ∑ i, ∑ j ∈ Finset.univ.erase i, A i j
  let R := ∑ i, ∑ j ∈ Finset.univ.erase i, B i j
  have hL : L ≤ γ * withinDeviation μ C f m := by
    exact summed_cross_source_capacity μ K C (fun i x => ENNReal.ofReal ((m i-f x)^2))
      (fun i => ((measurable_const.sub hf).pow_const 2).ennreal_ofReal) γ hγ
  have hBA (i j : I) : B i j = A j i := by
    dsimp [B,A]
    rw [swapped_destination_lintegral μ K symm (C.cell i) (C.cell j)
      (C.meas i) (C.meas j) (fun x => ENNReal.ofReal ((f x-m j)^2))
      (((hf.sub measurable_const).pow_const 2).ennreal_ofReal)]
    congr 1
    funext p
    congr 1
    ring
  have hR : R = L := by
    dsimp [R,L]
    simp_rw [hBA]
    exact offdiag_swap A
  have hbridge : coarseCross μ K C m ≤ 3*(L+actualCross μ K C f+R) := by
    unfold coarseCross
    calc
      _ ≤ ∑ i, ∑ j ∈ Finset.univ.erase i, 3*(A i j+D i j+B i j) :=
        Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
          projected_rectangle_three_term μ K C i j f hf m
      _ = _ := by
        simp only [L,R,actualCross,D]
        simp_rw [mul_add, Finset.sum_add_distrib, Finset.mul_sum]
  rw [hR] at hbridge
  calc
    _ ≤ _ := hbridge
    _ ≤ 3*((γ*withinDeviation μ C f m)+actualCross μ K C f+
      (γ*withinDeviation μ C f m)) := by gcongr
    _ = _ := by rw [two_mul]; ac_rfl

#print axioms rectangle_source_lintegral
#print axioms cross_source_capacity
#print axioms reflectedRow_probability
#print axioms reflectedRow_energy
#print axioms three_point_square
#print axioms rectangle_three_term
#print axioms projected_rectangle_three_term
#print axioms swapped_destination_lintegral
#print axioms cell_other_union
#print axioms summed_cross_source_capacity
#print axioms offdiag_swap
#print axioms measured_cross_bridge
end NeoWilsonMeasuredBridge

