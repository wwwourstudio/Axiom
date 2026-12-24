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


/-!
Author: Uncle Ted.
Atomic two-eigenvector variational comparison used in the finite-chain
model. Spectral expansion and lowest-eigenvalue variational inputs are
explicit, standard linear algebra obligations; no mass-gap assumption.
-/
namespace YangMillsToySpectralBridge

theorem cancel_coordinate (u v : ℝ) : v*u+(-u)*v=0 := by ring

theorem coefficient_nonzero (u v : ℝ) (hu : u ≠ 0) :
    0 < v^2+(-u)^2 := by
  have hp : 0 < u^2 := sq_pos_of_ne_zero hu
  nlinarith [sq_nonneg v]

theorem weighted_upper (a b l0 l1 : ℝ) (h : l0 ≤ l1) :
    l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  have hm := mul_le_mul_of_nonneg_right h (sq_nonneg a)
  nlinarith

theorem lower_second_eigenvalue (u v l0 l1 c : ℝ)
    (hord : l0 ≤ l1)
    (hform : ∀ a b : ℝ, a*u+b*v=0 →
      c*(a^2+b^2) ≤ l0*a^2+l1*b^2) :
    c ≤ l1 := by
  by_cases hu : u=0
  · have h := hform 1 0 (by simp [hu])
    norm_num at h
    exact h.trans hord
  · have h := hform v (-u) (cancel_coordinate u v)
    have hupper := weighted_upper v (-u) l0 l1 hord
    exact le_of_mul_le_mul_right (h.trans hupper) (coefficient_nonzero u v hu)

theorem bound_ground_from_trial (l0 : ℝ)
    (htrial : l0*(1+(151/500:ℝ)^2) ≤
      3*(151/500:ℝ)^2-2*(151/500:ℝ)) :
    l0 ≤ -(82597/272801:ℝ) := by
  apply le_of_mul_le_mul_right _ (show 0 < 1+(151/500:ℝ)^2 by norm_num)
  norm_num at htrial ⊢
  linarith

theorem conditional_finite_gap (u v l0 l1 : ℝ)
    (hord : l0 ≤ l1)
    (hform : ∀ a b : ℝ, a*u+b*v=0 →
      (14/5:ℝ)*(a^2+b^2) ≤ l0*a^2+l1*b^2)
    (htrial : l0*(1+(151/500:ℝ)^2) ≤
      3*(151/500:ℝ)^2-2*(151/500:ℝ)) :
    (4232199/1364005:ℝ) ≤ l1-l0 := by
  have h1 := lower_second_eigenvalue u v l0 l1 (14/5) hord hform
  have h0 := bound_ground_from_trial l0 htrial
  linarith

#print axioms cancel_coordinate
#print axioms coefficient_nonzero
#print axioms weighted_upper
#print axioms lower_second_eigenvalue
#print axioms bound_ground_from_trial
#print axioms conditional_finite_gap
end YangMillsToySpectralBridge

namespace YangMillsToyComplete
open YangMillsToyChain YangMillsToySpectralBridge

def fullNorm (x : ℕ → ℝ) (n : ℕ) : ℝ := x 0^2 + normSq x n
def combination (u v : ℕ → ℝ) (a b : ℝ) (k : ℕ) : ℝ :=
  a*u k+b*v k
def trial (k : ℕ) : ℝ := if k=0 then 1 else if k=1 then 151/500 else 0

theorem trial_zero : trial 0 = 1 := by norm_num [trial]
theorem trial_one : trial 1 = 151/500 := by norm_num [trial]
theorem trial_tail (n : ℕ) (hn : 2 ≤ n) : trial n = 0 := by
  have h0 : n ≠ 0 := by omega
  have h1 : n ≠ 1 := by omega
  simp [trial, h0, h1]

theorem trial_norm (n : ℕ) (hn : 1 ≤ n) :
    normSq trial n = (151/500:ℝ)^2 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n=0
    · subst n; simp [normSq, trial_one]
    · have hp : 1 ≤ n := by omega
      have ht : trial (n+1)=0 := trial_tail (n+1) (by omega)
      simp [normSq, ih hp, ht]

theorem trial_energy (n : ℕ) (hn : 1 ≤ n) :
    energy trial n = 3*(151/500:ℝ)^2-2*(151/500:ℝ) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n=0
    · subst n; norm_num [energy, trial_zero, trial_one]
    · have hp : 1 ≤ n := by omega
      have ht : trial (n+1)=0 := trial_tail (n+1) (by omega)
      simp [energy, ih hp, ht]

-- Orthogonal eigenvectors provide the two expansion identities and the
-- ground eigenvalue provides the variational inequality. They do not
-- assume a positive gap. A concrete Hamiltonian eigenbasis remains to
-- be identified with these finite-sequence forms.
theorem finite_chain_gap_from_spectral_data
    (n : ℕ) (hn : 1 ≤ n) (u v : ℕ → ℝ) (l0 l1 : ℝ)
    (hord : l0 ≤ l1)
    (hNorm : ∀ a b, fullNorm (combination u v a b) n = a^2+b^2)
    (hEnergy : ∀ a b, energy (combination u v a b) n = l0*a^2+l1*b^2)
    (hGround : ∀ x, l0*fullNorm x n ≤ energy x n) :
    (4232199/1364005:ℝ) ≤ l1-l0 := by
  apply conditional_finite_gap (u 0) (v 0) l0 l1 hord
  · intro a b hz
    have hx : combination u v a b 0 = 0 := hz
    have h := uniform_cutoff_form (combination u v a b) hx n
    have hN := hNorm a b
    simp only [fullNorm, hx, zero_pow (by decide : (2:ℕ) ≠ 0), zero_add] at hN
    rw [← hN, ← hEnergy a b]
    exact h
  · have h := hGround trial
    rw [fullNorm, trial_zero, trial_norm n hn, trial_energy n hn] at h
    norm_num at h ⊢
    exact h

#print axioms trial_zero
#print axioms trial_one
#print axioms trial_tail
#print axioms trial_norm
#print axioms trial_energy
#print axioms finite_chain_gap_from_spectral_data
end YangMillsToyComplete
