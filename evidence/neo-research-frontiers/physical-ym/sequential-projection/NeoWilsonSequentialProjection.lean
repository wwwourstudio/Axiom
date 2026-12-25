import CoarseProjection
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Author: Uncle Ted.
Sufficient sequential conditional factorization criterion for the original
projected Wilson matrix, with a uniform loss budget. No independence assumed,
no claim the factorization/loss hypothesis holds in physical theory.
-/
open MeasureTheory ProbabilityTheory Finset
open scoped BigOperators ProbabilityTheory
noncomputable section
namespace NeoWilsonSequentialProjection

theorem exp_loss_le_one_sub {z : ℝ} (hz : 0 ≤ z) (hz2 : z ≤ 1/2) :
    Real.exp (-2*z) ≤ 1-z := by
  have hp : 0 ≤ 1-z := by linarith
  have he : 1+2*z ≤ Real.exp (2*z) := by
    linarith [Real.add_one_le_exp (2*z)]
  have hprod := mul_le_mul_of_nonneg_left he hp
  have h1 : 1 ≤ (1-z)*Real.exp (2*z) := by
    nlinarith [mul_nonneg hz (sub_nonneg.mpr hz2)]
  rw [show -2*z = -(2*z) by ring, Real.exp_neg, ← one_div]
  exact (div_le_iff₀ (Real.exp_pos _)).2 h1

theorem product_retention_of_budget {R : Type*} [Fintype R]
    (η : R → ℝ) {L : ℝ} (hη0 : ∀ r, 0 ≤ η r)
    (hη2 : ∀ r, η r ≤ 1/2) (hbudget : ∑ r, η r ≤ L) :
    Real.exp (-2*L) ≤ ∏ r, (1-η r) := by
  calc
    _ ≤ Real.exp (-2 * ∑ r, η r) := Real.exp_le_exp.mpr (by linarith)
    _ = ∏ r, Real.exp (-2*η r) := by rw [← Real.exp_sum, Finset.mul_sum]
    _ ≤ _ := Finset.prod_le_prod₀ (fun r _ => (Real.exp_pos _).le)
      (fun r _ => exp_loss_le_one_sub (hη0 r) (hη2 r))

theorem factorized_minorization {R : Type*} [Fintype R]
    (p q η : R → ℝ) {L : ℝ}
    (_hp : ∀ r, 0 ≤ p r) (hq : ∀ r, 0 ≤ q r)
    (hη0 : ∀ r, 0 ≤ η r) (hη2 : ∀ r, η r ≤ 1/2)
    (hbudget : ∑ r, η r ≤ L)
    (hlocal : ∀ r, (1-η r)*q r ≤ p r) :
    Real.exp (-2*L) * (∏ r, q r) ≤ ∏ r, p r := by
  have hqprod : 0 ≤ ∏ r, q r := Finset.prod_nonneg fun r _ => hq r
  calc
    _ ≤ (∏ r, (1-η r))*(∏ r, q r) :=
      mul_le_mul_of_nonneg_right (product_retention_of_budget η hη0 hη2 hbudget) hqprod
    _ = ∏ r, (1-η r)*q r := (Finset.prod_mul_distrib).symm
    _ ≤ _ := Finset.prod_le_prod₀ (fun r _ => mul_nonneg (by linarith [hη2 r]) (hq r))
      (fun r _ => hlocal r)

variable {X I : Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I]
variable {μ : Measure X} [IsProbabilityMeasure μ]
variable (C : YM.Variance.Cells μ I) (K : Kernel X X) [IsMarkovKernel K]

/-- Exact source all-cut criterion under a joint projected row minorization. -/
theorem projected_conductance_of_minorization {c : ℝ} (hc : 0 ≤ c)
    (hminor : ∀ i j, c*C.mass j ≤ C.projected K i j) :
    C.ProjectedConductance K (c/2) := by
  rw [C.projectedConductance_iff K]
  intro S hs0 hs
  have hsum : (∑ i ∈ S, C.mass i) + (∑ j ∈ Sᶜ, C.mass j) = 1 := by
    rw [Finset.sum_add_sum_compl, C.mass_sum]
  have hcomp : 1/2 ≤ ∑ j ∈ Sᶜ, C.mass j := by linarith
  calc
    _ = (c*(∑ i ∈ S, C.mass i))*(1/2) := by ring
    _ ≤ (c*(∑ i ∈ S, C.mass i))*(∑ j ∈ Sᶜ, C.mass j) :=
      mul_le_mul_of_nonneg_left hcomp (mul_nonneg hc hs0.le)
    _ = (∑ i ∈ S, C.mass i)*(c*(∑ j ∈ Sᶜ, C.mass j)) := by ring
    _ = ∑ i ∈ S, C.mass i*(c*(∑ j ∈ Sᶜ, C.mass j)) := by rw [Finset.sum_mul]
    _ = ∑ i ∈ S, ∑ j ∈ Sᶜ, C.mass i*(c*C.mass j) := by
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum, Finset.mul_sum]
    _ ≤ _ := Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
      mul_le_mul_of_nonneg_left (hminor i j) (C.mass_pos i).le

/-- The p and q factors are conditional probabilities for the same output
    history, supplied by genuine disintegration; exact factorizations
    required. Marginal minorization does not imply this hypothesis. -/
theorem projected_sequential_conductance {R : Type*} [Fintype R]
    (p : I → I → R → ℝ) (q : I → R → ℝ) (η : R → ℝ) {L : ℝ}
    (hp : ∀ i j r, 0 ≤ p i j r) (hq : ∀ j r, 0 ≤ q j r)
    (hη0 : ∀ r, 0 ≤ η r) (hη2 : ∀ r, η r ≤ 1/2)
    (hbudget : ∑ r, η r ≤ L)
    (hP : ∀ i j, C.projected K i j = ∏ r, p i j r)
    (hπ : ∀ j, C.mass j = ∏ r, q j r)
    (hlocal : ∀ i j r, (1-η r)*q j r ≤ p i j r) :
    C.ProjectedConductance K (Real.exp (-2*L)/2) := by
  apply projected_conductance_of_minorization C K (Real.exp_pos _).le
  intro i j
  rw [hP i j, hπ j]
  exact factorized_minorization (p i j) (q j) η (hp i j) (hq j)
    hη0 hη2 hbudget (hlocal i j)

/-- Uniform statement across varying volume/cutoff indices, block counts,
    and finite cells, with one common summable conditional-loss budget. -/
theorem uniform_projected_sequential_conductance
    {A : Type*} {Y Cell Block : A → Type*} [∀ a, MeasurableSpace (Y a)]
    [∀ a, Fintype (Cell a)] [∀ a, DecidableEq (Cell a)] [∀ a, Fintype (Block a)]
    (ν : ∀ a, Measure (Y a)) [∀ a, IsProbabilityMeasure (ν a)]
    (D : ∀ a, YM.Variance.Cells (ν a) (Cell a))
    (T : ∀ a, Kernel (Y a) (Y a)) [∀ a, IsMarkovKernel (T a)]
    (p : ∀ a, Cell a → Cell a → Block a → ℝ)
    (q : ∀ a, Cell a → Block a → ℝ) (η : ∀ a, Block a → ℝ) {L : ℝ}
    (hp : ∀ a i j r, 0 ≤ p a i j r) (hq : ∀ a j r, 0 ≤ q a j r)
    (hη0 : ∀ a r, 0 ≤ η a r) (hη2 : ∀ a r, η a r ≤ 1/2)
    (hbudget : ∀ a, ∑ r, η a r ≤ L)
    (hP : ∀ a i j, (D a).projected (T a) i j = ∏ r, p a i j r)
    (hπ : ∀ a j, (D a).mass j = ∏ r, q a j r)
    (hlocal : ∀ a i j r, (1-η a r)*q a j r ≤ p a i j r) :
    ∃ c : ℝ, 0 < c ∧ ∀ a, (D a).ProjectedConductance (T a) c := by
  refine ⟨Real.exp (-2*L)/2, by positivity, ?_⟩
  intro a
  exact projected_sequential_conductance (D a) (T a) (p a) (q a) (η a)
    (hp a) (hq a) (hη0 a) (hη2 a) (hbudget a) (hP a) (hπ a) (hlocal a)

omit [DecidableEq I] in
/-- Actual stationary cell mass lower bound from a joint-observable
minorization and original reversibility, not from marginal independence. -/
theorem stationary_mass_lower_of_joint_minorization
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K)
    (w : I → ℝ) {a : ℝ}
    (hminor : ∀ i j, a*w j ≤ C.projected K i j) (U : Finset I) :
    a*(∑ j ∈ U,w j) ≤ ∑ j ∈ U,C.mass j := by
  have hp := C.projected_reversible K symm
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun j _ => ?_
  calc
    _ = (∑ i,C.mass i)*(a*w j) := by rw [C.mass_sum,one_mul]
    _ = ∑ i,C.mass i*(a*w j) := by rw [Finset.sum_mul]
    _ ≤ ∑ i,C.mass i*C.projected K i j :=
      Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (hminor i j) (C.mass_pos i).le
    _ = _ := C.invariant hp j

omit [Fintype I] [DecidableEq I] [IsProbabilityMeasure μ] [IsMarkovKernel K] in
/-- Quantitative stay probability in a fixed local-bin cell. -/
theorem projected_stay_lower_of_joint_minorization
    (w : I → ℝ) {a : ℝ}
    (hminor : ∀ i j, a*w j ≤ C.projected K i j) (i : I) (S : Finset I) :
    a*(∑ j ∈ S, w j) ≤ ∑ j ∈ S,C.projected K i j := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun j _ => hminor i j

/-- Stationary marginal upper bound derived via complementary joint minorization. -/
theorem stationary_mass_upper_of_joint_minorization
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K)
    (w : I → ℝ) (hw : ∑ j,w j = 1) {a : ℝ}
    (hminor : ∀ i j, a*w j ≤ C.projected K i j) (U : Finset I) :
    (∑ j ∈ U,C.mass j) ≤ a*(∑ j ∈ U,w j)+(1-a) := by
  have hc := stationary_mass_lower_of_joint_minorization C K symm w hminor Uᶜ
  have hsC : (∑ j ∈ U,C.mass j)+(∑ j ∈ Uᶜ,C.mass j) = 1 := by
    rw [Finset.sum_add_sum_compl,C.mass_sum]
  have hsw : (∑ j ∈ U,w j)+(∑ j ∈ Uᶜ,w j) = 1 := by
    rw [Finset.sum_add_sum_compl,hw]
  have hweighted := congrArg (fun x : ℝ => a*x) hsw
  rw [mul_add,mul_one] at hweighted
  linarith

/-- Actual reflected conditional LOCAL-OBSERVABLE projection: for S a fixed
positive-reference-mass cell on the joint observable labels, all cuts A⊆S
with mass at most half the cell have original inside-S flow at least
(a*referenceMass(S))/4 times their mass. Dividing by mass(S) gives the
same conductance constant for the reflected conditional projection.
Diagonal holds contribute no cut flow. This gives no high-mode full-cell gap. -/
theorem fixed_cell_projected_escape
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K)
    (w : I → ℝ) (hw : ∑ j,w j = 1) {a : ℝ}
    (hminor : ∀ i j, a*w j ≤ C.projected K i j) (S A : Finset I)
    (hA : A ⊆ S)
    (hhalf : (∑ i ∈ A,C.mass i) ≤ (∑ i ∈ S,C.mass i)/2)
    (hloss : 1-a ≤ a*(∑ j ∈ S,w j)/4) :
    a*(∑ j ∈ S,w j)/4 * (∑ i ∈ A,C.mass i) ≤
      ∑ i ∈ A, ∑ j ∈ S \ A,C.mass i*C.projected K i j := by
  have hlower := stationary_mass_lower_of_joint_minorization C K symm w hminor S
  have hupper := stationary_mass_upper_of_joint_minorization C K symm w hw hminor (S \ A)
  have hs : (∑ i ∈ S \ A,C.mass i)+(∑ i ∈ A,C.mass i) = ∑ i ∈ S,C.mass i :=
    Finset.sum_sdiff hA
  have hcut : a*(∑ j ∈ S,w j)/4 ≤ a*(∑ j ∈ S \ A,w j) := by linarith
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [← Finset.mul_sum, mul_comm (a*(∑ j ∈ S,w j)/4)]
  exact mul_le_mul_of_nonneg_left
    (hcut.trans (projected_stay_lower_of_joint_minorization C K w hminor i (S \ A)))
    (C.mass_pos i).le

/-- Normalized conditional cut form for actual original inside-cell flows. -/
theorem fixed_cell_conditional_cut
    (symm : (μ ⊗ₘ K).map Prod.swap = μ ⊗ₘ K)
    (w : I → ℝ) (hw : ∑ j,w j = 1) {a : ℝ}
    (hminor : ∀ i j, a*w j ≤ C.projected K i j) (S A : Finset I)
    (hA : A ⊆ S) (hS : 0 < ∑ i ∈ S,C.mass i)
    (hhalf : (∑ i ∈ A,C.mass i) ≤ (∑ i ∈ S,C.mass i)/2)
    (hloss : 1-a ≤ a*(∑ j ∈ S,w j)/4) :
    (a*(∑ j ∈ S,w j)/4) * ((∑ i ∈ A,C.mass i)/(∑ i ∈ S,C.mass i)) ≤
      (∑ i ∈ A, ∑ j ∈ S \ A,C.mass i*C.projected K i j)/(∑ i ∈ S,C.mass i) := by
  calc
    _ = ((a*(∑ j ∈ S,w j)/4)*(∑ i ∈ A,C.mass i))/(∑ i ∈ S,C.mass i) := by ring
    _ ≤ _ := div_le_div_of_nonneg_right
      (fixed_cell_projected_escape C K symm w hw hminor S A hA hhalf hloss) hS.le

#print axioms exp_loss_le_one_sub
#print axioms product_retention_of_budget
#print axioms factorized_minorization
#print axioms projected_conductance_of_minorization
#print axioms projected_sequential_conductance
#print axioms uniform_projected_sequential_conductance
#print axioms stationary_mass_lower_of_joint_minorization
#print axioms projected_stay_lower_of_joint_minorization
#print axioms stationary_mass_upper_of_joint_minorization
#print axioms fixed_cell_projected_escape
#print axioms fixed_cell_conditional_cut
end NeoWilsonSequentialProjection

