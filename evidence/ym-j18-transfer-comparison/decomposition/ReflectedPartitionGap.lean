import CoarseProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Author: Uncle Ted.
Finite actual-edge decomposition. The local and projected gaps
are hypotheses, not inferred from the Wilson measure. -/
open scoped BigOperators
namespace YMTransfer.Decomposition

theorem triple_square (a b c d : ℝ) :
    (a-d)^2 ≤ 3*((a-b)^2+(b-c)^2+(c-d)^2) := by
  nlinarith [sq_nonneg ((a-b)-(b-c)), sq_nonneg ((a-b)-(c-d)),
    sq_nonneg ((b-c)-(c-d))]

/-- Unnormalized edge-sum form, with reflected exits represented by M. -/
theorem coarse_bridge_from_edges {X : Type*} [Fintype X]
    (M : X → X → ℝ) (μ f m : X → ℝ) (γ : ℝ)
    (hM : ∀ x y, 0 ≤ M x y) (hsym : ∀ x y, M x y = M y x)
    (hrow : ∀ x, (∑ y, M x y) ≤ γ*μ x) :
    (∑ x, ∑ y, M x y*(m x-m y)^2) ≤
      3*(∑ x, ∑ y, M x y*(f x-f y)^2)+
      6*γ*(∑ x, μ x*(f x-m x)^2) := by
  let A := ∑ x, ∑ y, M x y*(f x-m x)^2
  let B := ∑ x, ∑ y, M x y*(f x-f y)^2
  let C := ∑ x, ∑ y, M x y*(f y-m y)^2
  let W := ∑ x, μ x*(f x-m x)^2
  have hpoint : ∀ x y, M x y*(m x-m y)^2 ≤
      3*(M x y*(f x-m x)^2+M x y*(f x-f y)^2+M x y*(f y-m y)^2) := by
    intro x y
    have h : (m x-m y)^2 ≤
        3*((f x-m x)^2+(f x-f y)^2+(f y-m y)^2) := by
      have h₁ := triple_square (m x) (f x) (f y) (m y)
      nlinarith
    calc
      _ ≤ M x y * (3*((f x-m x)^2+(f x-f y)^2+(f y-m y)^2)) :=
        mul_le_mul_of_nonneg_left h (hM x y)
      _ = _ := by ring
  have hsum : (∑ x, ∑ y, M x y*(m x-m y)^2) ≤ 3*(A+B+C) := by
    calc
      _ ≤ ∑ x, ∑ y,
          3*(M x y*(f x-m x)^2+M x y*(f x-f y)^2+M x y*(f y-m y)^2) :=
        Finset.sum_le_sum fun x _ => Finset.sum_le_sum fun y _ => hpoint x y
      _ = _ := by simp only [A,B,C,Finset.mul_sum,Finset.sum_add_distrib,mul_add]
  have hA : A ≤ γ*W := by
    dsimp [A,W]
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro x _
    calc
      _ = (∑ y, M x y)*(f x-m x)^2 := by rw [Finset.sum_mul]
      _ ≤ (γ*μ x)*(f x-m x)^2 := mul_le_mul_of_nonneg_right (hrow x) (sq_nonneg _)
      _ = _ := by ring
  have hCA : C = A := by
    dsimp [C,A]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro x _
    apply Finset.sum_congr rfl
    intro y _
    rw [hsym y x]
  calc
    _ ≤ 3*(A+B+C) := hsum
    _ ≤ 3*B+6*γ*W := by rw [hCA]; linarith
    _ = _ := by unfold B W; ring

def outsideWeight {X I : Type*} [DecidableEq I] (cell : X → I)
    (M : X → X → ℝ) (x y : X) : ℝ :=
  if cell x = cell y then 0 else M x y

/-- Instantiate the bridge with the same partition, not an arbitrary local kernel. -/
theorem partition_coarse_bridge {X I : Type*} [Fintype X] [DecidableEq I]
    (cell : X → I) (M : X → X → ℝ) (μ f : X → ℝ) (m : I → ℝ) (γ : ℝ)
    (hM : ∀ x y, 0 ≤ M x y) (hsym : ∀ x y, M x y = M y x)
    (hrow : ∀ x, (∑ y, outsideWeight cell M x y) ≤ γ * μ x) :
    (∑ x, ∑ y, M x y*(m (cell x)-m (cell y))^2) ≤
      3*(∑ x, ∑ y, outsideWeight cell M x y*(f x-f y)^2)+
      6*γ*(∑ x, μ x*(f x-m (cell x))^2) := by
  have hout : ∀ x y, 0 ≤ outsideWeight cell M x y := by
    intro x y
    by_cases h : cell x = cell y
    · simp [outsideWeight,h]
    · simpa [outsideWeight,h] using hM x y
  have houtsym : ∀ x y, outsideWeight cell M x y = outsideWeight cell M y x := by
    intro x y
    by_cases h : cell x = cell y
    · simp [outsideWeight,h]
    · have hr : ¬cell y = cell x := fun ht => h ht.symm
      simp only [outsideWeight,ite_eq_right h,ite_eq_right hr]
      exact hsym x y
  have heq : (∑ x, ∑ y, M x y*(m (cell x)-m (cell y))^2) =
      ∑ x, ∑ y, outsideWeight cell M x y*(m (cell x)-m (cell y))^2 := by
    apply Finset.sum_congr rfl
    intro x _
    apply Finset.sum_congr rfl
    intro y _
    by_cases h : cell x = cell y
    · simp [outsideWeight,h]
    · simp [outsideWeight,h]
  rw [heq]
  exact coarse_bridge_from_edges (outsideWeight cell M) μ f (fun x => m (cell x))
    γ hout houtsym hrow

/-- Exact scalar gluing with the standard dimensionless Jerrum-Son-type constant. -/
theorem decomposition_gap (lr lc γ W B Ein Eout Ec : ℝ)
    (hr : 0 < lr) (hc : 0 < lc) (hγ : 0 ≤ γ)
    (hW : 0 ≤ W) (hB : 0 ≤ B) (hOut : 0 ≤ Eout)
    (hwithin : lr*W ≤ Ein) (hbetween : lc*B ≤ Ec)
    (hbridge : Ec ≤ 3*Eout+3*γ*W) :
    min (lc/3) (lc*lr/(3*γ+lc))*(W+B) ≤ Ein+Eout := by
  let G := min (lc/3) (lc*lr/(3*γ+lc))
  have hden : 0 < 3*γ+lc := by linarith
  have hG : 0 ≤ G := le_min (by positivity) (by positivity)
  have hGc : 3*G ≤ lc := by
    have h := min_le_left (lc/3) (lc*lr/(3*γ+lc))
    change G ≤ lc/3 at h
    linarith
  have hGr : G*(lc+3*γ) ≤ lr*lc := by
    have h : G ≤ lc*lr/(3*γ+lc) := min_le_right _ _
    calc
      _ = G*(3*γ+lc) := by ring
      _ ≤ (lc*lr/(3*γ+lc))*(3*γ+lc) :=
        mul_le_mul_of_nonneg_right h hden.le
      _ = lr*lc := by field_simp [ne_of_gt hden] <;> ring
  have h1 := mul_le_mul_of_nonneg_left hbridge hG
  have h2 := mul_le_mul_of_nonneg_left hbetween hG
  have h3 := mul_le_mul_of_nonneg_right hGr hW
  have h4 := mul_le_mul_of_nonneg_right hGc hOut
  have h5 := mul_le_mul_of_nonneg_left hwithin hc.le
  have hfinal : lc*(G*(W+B)) ≤ lc*(Ein+Eout) := by
    calc
      _ ≤ G*(lc+3*γ)*W + 3*G*Eout := by nlinarith
      _ ≤ lc*(lr*W+Eout) := by nlinarith
      _ ≤ _ := by nlinarith
  change G*(W+B) ≤ Ein+Eout
  by_contra! hbad
  exact (not_lt_of_ge hfinal) (mul_lt_mul_of_pos_left hbad hc)

end YMTransfer.Decomposition

#print axioms YMTransfer.Decomposition.triple_square
#print axioms YMTransfer.Decomposition.coarse_bridge_from_edges
#print axioms YMTransfer.Decomposition.partition_coarse_bridge
#print axioms YMTransfer.Decomposition.decomposition_gap
