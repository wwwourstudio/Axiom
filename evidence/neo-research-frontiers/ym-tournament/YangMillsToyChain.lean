import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Author: Uncle Ted.
Uniform finite-cutoff quadratic-form lower bound on the codimension-one
subspace of a real tridiagonal toy Hamiltonian with x(0)=0.
This is not the four-dimensional Yang–Mills lattice or continuum construction.
-/
noncomputable section
namespace YangMillsToyChain
def weight (n : ℕ) : ℝ := if n ≤ 2 then 1/5 else 1
def normSq (x : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n+1 => normSq x n + x (n+1)^2
def energy (x : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n+1 => energy x n + ((n:ℝ)+1)*((n:ℝ)+3)*x (n+1)^2 - 2*x n*x (n+1)

theorem weight_nonneg (n : ℕ) : 0 ≤ weight n := by
  unfold weight
  split <;> norm_num

theorem edge_bound (n : ℕ) (x y : ℝ) :
    2*x*y ≤ weight n*x^2 + (1/weight n)*y^2 := by
  by_cases h : n ≤ 2
  · simp only [weight, ite_eq_left h]
    norm_num
    nlinarith [sq_nonneg (x-5*y)]
  · simp only [weight, ite_eq_right h]
    norm_num
    nlinarith [sq_nonneg (x-y)]

theorem row_bound (n : ℕ) (hn : 1 ≤ n) :
    (14/5:ℝ) + weight (n+1) + 1/weight n ≤ ((n:ℝ)+1)*((n:ℝ)+3) := by
  by_cases h1 : n = 1
  · subst n
    norm_num [weight]
  by_cases h2 : n = 2
  · subst n
    norm_num [weight]
  have h3 : 3 ≤ n := by omega
  have h4 : ¬ n ≤ 2 := by omega
  have h5 : ¬ n+1 ≤ 2 := by omega
  simp only [weight, ite_eq_right h4, ite_eq_right h5]
  have hr : (3:ℝ) ≤ n := by exact_mod_cast h3
  nlinarith [mul_nonneg (sub_nonneg.mpr hr) (show 0 ≤ (n:ℝ)+7 by linarith)]

theorem chain_with_credit (x : ℕ → ℝ) (hx : x 0 = 0) (n : ℕ) :
    (14/5:ℝ)*normSq x n + weight n*x n^2 ≤ energy x n := by
  induction n with
  | zero => simp [normSq, energy, hx]
  | succ n ih =>
    by_cases h0 : n = 0
    · subst n
      norm_num [normSq, energy, weight, hx]
      nlinarith
    have hn : 1 ≤ n := by omega
    have he := edge_bound n (x n) (x (n+1))
    have hrow := mul_le_mul_of_nonneg_right (row_bound n hn) (sq_nonneg (x (n+1)))
    simp only [normSq, energy]
    linarith only [ih, he, hrow]

theorem uniform_cutoff_form (x : ℕ → ℝ) (hx : x 0 = 0) (n : ℕ) :
    (14/5:ℝ)*normSq x n ≤ energy x n := by
  have h := chain_with_credit x hx n
  have hc := mul_nonneg (weight_nonneg n) (sq_nonneg (x n))
  linarith

#print axioms weight_nonneg
#print axioms edge_bound
#print axioms row_bound
#print axioms chain_with_credit
#print axioms uniform_cutoff_form
end YangMillsToyChain
