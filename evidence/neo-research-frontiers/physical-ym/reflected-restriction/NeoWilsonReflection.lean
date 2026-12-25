import CoarseProjection
import Mathlib.Probability.Kernel.Composition.IntegralCompProd

/-!
Author: Uncle Ted.
Actual reflected restriction of the original reversible edge law.
Holding exits is diagonal and produces no new within-cell motion.
No physical within-cell Poincare inequality is asserted.
-/
open MeasureTheory ProbabilityTheory Set
open scoped ENNReal ProbabilityTheory
noncomputable section
namespace NeoWilsonReflection

variable {X : Type*} [MeasurableSpace X]
variable (μ : Measure X) [IsProbabilityMeasure μ]
variable (K : Kernel X X) [IsMarkovKernel K]
variable (S : Set X) (hS : MeasurableSet S)

/-- Measurable kernel with actual restricted row plus a hold atom. -/
def reflectedKernel : Kernel X X where
  toFun x := (K x).restrict S + K x Sᶜ • Measure.dirac x
  measurable' := by
    refine Measure.measurable_of_measurable_coe _ fun T hT => ?_
    simp_rw [add_apply, Measure.restrict_apply hT, smul_apply, smul_eq_mul, Measure.dirac_apply' _ hT]
    exact (K.measurable_coe (hT.inter hS)).add ((K.measurable_coe hS.compl).mul
      (measurable_const.indicator hT))

omit [IsMarkovKernel K] in
theorem reflected_apply (x : X) :
    reflectedKernel K S hS x = (K x).restrict S + K x Sᶜ • Measure.dirac x := rfl

instance reflected_markov : IsMarkovKernel (reflectedKernel K S hS) := by
  constructor
  intro x
  constructor
  rw [reflected_apply, add_apply, Measure.restrict_apply_univ, smul_apply]
  simp only [Measure.dirac_apply_of_mem (mem_univ x), smul_eq_mul, mul_one]
  exact (measure_add_measure_compl hS).trans measure_univ

/-- Restricted joint law is original joint law on S×S plus a diagonal hold
    contribution. On rectangles this is exact, including rare cells. -/
theorem reflected_joint_rectangle (A B : Set X)
    (hA : MeasurableSet A) (hB : MeasurableSet B) :
    (μ.restrict S ⊗ₘ reflectedKernel K S hS) (A ×ˢ B) =
      (μ ⊗ₘ K) ((A ∩ S) ×ˢ (B ∩ S)) +
        ∫⁻ x in B ∩ (A ∩ S), K x Sᶜ ∂μ := by
  rw [Measure.compProd_apply_prod hA hB, Measure.restrict_restrict hA]
  simp_rw [reflected_apply, add_apply, Measure.restrict_apply hB, smul_apply, smul_eq_mul]
  rw [lintegral_add_left (K.measurable_coe (hB.inter hS)),
    ← Measure.compProd_apply_prod (hA.inter hS) (hB.inter hS)]
  congr 1
  have he : (fun x => K x Sᶜ * Measure.dirac x B) =
      B.indicator (fun x => K x Sᶜ) := by
    funext x
    by_cases hx : x ∈ B <;> simp [Measure.dirac_apply' _ hB,hx,indicator]
  rw [he, lintegral_indicator hB, Measure.restrict_restrict hB]

/-- Reversibility is inherited by the exact reflected kernel with respect
    to the unnormalized stationary restriction. -/
theorem reflected_joint_symmetric
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K) :
    ((μ.restrict S) ⊗ₘ reflectedKernel K S hS).map Prod.swap =
       (μ.restrict S) ⊗ₘ reflectedKernel K S hS := by
  apply Measure.ext_prod
  intro A B hA hB
  rw [Measure.map_apply measurable_swap (hA.prod hB)]
  have swapAB : Prod.swap ⁻¹' (A ×ˢ B) = B ×ˢ A := by
    ext p
    simp [and_comm]
  rw [swapAB, reflected_joint_rectangle μ K S hS B A hB hA,
    reflected_joint_rectangle μ K S hS A B hA hB]
  have h := congrArg (fun M : Measure (X × X) => M ((A ∩ S) ×ˢ (B ∩ S))) symm
  rw [Measure.map_apply measurable_swap ((hA.inter hS).prod (hB.inter hS))] at h
  have he : Prod.swap ⁻¹' ((A ∩ S) ×ˢ (B ∩ S)) = (B ∩ S) ×ˢ (A ∩ S) := by
    ext p
    simp [and_comm]
  rw [he] at h
  have hs : A ∩ (B ∩ S) = B ∩ (A ∩ S) := by
    ext x
    simp only [mem_inter_iff]
    tauto
  rw [h, hs]

/-- Normalize the source restricted law; reversibility is not lost. -/
theorem reflected_conditional_symmetric
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K) :
    ((ProbabilityTheory.cond μ S) ⊗ₘ reflectedKernel K S hS).map Prod.swap =
      (ProbabilityTheory.cond μ S) ⊗ₘ reflectedKernel K S hS := by
  unfold ProbabilityTheory.cond
  rw [Measure.compProd_smul_left, Measure.map_smul _ measurable_swap.aemeasurable, reflected_joint_symmetric μ K S hS symm]

/-- Expressed on the actual archive conditional cell measure. -/
theorem reflected_actual_cell_symmetric
    {I : Type*} [Fintype I] (C : YM.Variance.Cells μ I) (i : I)
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K) :
    ((C.law i) ⊗ₘ reflectedKernel K (C.cell i) (C.meas i)).map Prod.swap =
      C.law i ⊗ₘ reflectedKernel K (C.cell i) (C.meas i) :=
  reflected_conditional_symmetric μ K (C.cell i) (C.meas i) symm

/-- Actual conditional stationary second marginal. -/
theorem reflected_actual_cell_stationary
    {I : Type*} [Fintype I] (C : YM.Variance.Cells μ I) (i : I)
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K) :
    ((C.law i) ⊗ₘ reflectedKernel K (C.cell i) (C.meas i)).snd = C.law i := by
  have h := congrArg Measure.fst (reflected_actual_cell_symmetric μ K C i symm)
  rw [Measure.fst_map_swap, Measure.fst_compProd] at h
  exact h

#print axioms reflected_apply
#print axioms reflected_joint_rectangle
#print axioms reflected_joint_symmetric
#print axioms reflected_conditional_symmetric
#print axioms reflected_actual_cell_symmetric
#print axioms reflected_actual_cell_stationary
end NeoWilsonReflection

