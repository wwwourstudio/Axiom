import NeoVerified22
import NeoVerified23
import Mathlib.NumberTheory.Primorial
set_option linter.all false
open Nat Finset
open scoped Finset

theorem neo_Q24partition : ∀ n : ℕ, (∏ p ∈ ((Finset.range (2*n/3+1)).filter Nat.Prime), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) = (∏ p ∈ (((Finset.range (2*n/3+1)).filter Nat.Prime).filter (fun p => p ≤ Nat.sqrt (2*n))), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) * (∏ p ∈ (((Finset.range (2*n/3+1)).filter Nat.Prime).filter (fun p => ¬ p ≤ Nat.sqrt (2*n))), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) := by
  intro n; symm; exact Finset.prod_filter_mul_prod_filter_not _ _ _
#print axioms neo_Q24partition

theorem neo_Q24noFactor : ∀ n p : ℕ, ¬ p.Prime → p ^ (n.centralBinom).factorization p = 1 := by
  intro n p hp; rw [Nat.factorization_eq_zero_of_not_prime n.centralBinom hp, Nat.pow_zero]
#print axioms neo_Q24noFactor

theorem neo_Q24smallPoint : ∀ n p : ℕ, 0 < n → p ^ n.centralBinom.factorization p ≤ 2*n := by
  intro n p hn; exact pow_factorization_choose_le (mul_pos two_pos hn)
#print axioms neo_Q24smallPoint

theorem neo_Q24count : ∀ n : ℕ, (((Finset.range (2*n/3+1)).filter Nat.Prime).filter (fun p => p ≤ Nat.sqrt (2*n))).card ≤ Nat.sqrt (2*n) := by
  intro n
  have h : #(Finset.Icc 1 (Nat.sqrt (2*n))) = Nat.sqrt (2*n) := by rw [Nat.card_Icc, Nat.add_sub_cancel]
  refine (Finset.card_le_card fun x hx => ?_).trans h.le
  obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hx
  exact Finset.mem_Icc.mpr ⟨(Finset.mem_filter.1 h1).2.one_lt.le, h2⟩
#print axioms neo_Q24count

theorem neo_Q24filter : ∀ n : ℕ, (∏ p ∈ ((Finset.range (2*n/3+1)).filter Nat.Prime), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) = (∏ p ∈ (Finset.range (2*n/3+1)), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) := by
  intro n
  refine Finset.prod_filter_of_ne fun p _ h => ?_
  contrapose h
  exact neo_Q24noFactor n p h
#print axioms neo_Q24filter

theorem neo_Q24positive : ∀ n : ℕ, 2 < n → 0 < n := by
  intros; omega
#print axioms neo_Q24positive

theorem neo_Q24lower : ∀ n : ℕ, 512 ≤ n → 4^n < n * n.centralBinom := by
  intro n hn; exact Nat.four_pow_lt_mul_centralBinom n (by omega)
#print axioms neo_Q24lower

theorem neo_Q24largePoint : ∀ n p : ℕ, p.Prime → Nat.sqrt (2*n) < p → p ^ n.centralBinom.factorization p ≤ p := by
  intro n p hp hs
  refine (pow_right_mono₀ hp.one_lt.le ?_).trans (pow_one p).le
  exact Nat.factorization_choose_le_one (sqrt_lt'.mp hs)
#print axioms neo_Q24largePoint

theorem neo_Q24range : ∀ n : ℕ, 2 < n → (∀ p : ℕ, p.Prime → n < p → 2*n < p) → n.centralBinom = (∏ p ∈ (Finset.range (2*n/3+1)), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) := by
  intro n n_large no_prime
  refine (Eq.trans ?_ n.prod_pow_factorization_centralBinom).symm
  apply Finset.prod_subset
  · grw [Nat.div_le_self]
  intro x hx h2x
  rw [Finset.mem_range, Nat.lt_succ_iff] at hx h2x
  rw [not_le, div_lt_iff_lt_mul three_pos, mul_comm x] at h2x
  obtain h | h : ¬ x.Prime ∨ x ≤ n := by simpa [imp_iff_not_or, hx.not_gt] using no_prime x
  · exact neo_Q24noFactor n x h
  · rw [factorization_centralBinom_of_two_mul_self_lt_three_mul n_large h h2x, Nat.pow_zero]
#print axioms neo_Q24range

theorem neo_Q24largeProduct : ∀ n : ℕ, (∏ p ∈ (((Finset.range (2*n/3+1)).filter Nat.Prime).filter (fun p => ¬ p ≤ Nat.sqrt (2*n))), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) ≤ 4^(2*n/3) := by
  intro n
  refine le_trans ?_ (primorial_le_four_pow (2*n/3))
  refine (Finset.prod_le_prod fun p hp => (?_ : p ^ n.centralBinom.factorization p ≤ p)).trans ?_
  · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hp
    exact neo_Q24largePoint n p (Finset.mem_filter.1 h1).2 (not_le.1 h2)
  refine Finset.prod_le_prod_of_subset_of_one_le (Finset.filter_subset _ _) ?_
  exact fun p hp _ => (Finset.mem_filter.1 hp).2.one_lt.le
#print axioms neo_Q24largeProduct

theorem neo_Q24smallProduct : ∀ n : ℕ, 2 < n → (∏ p ∈ (((Finset.range (2*n/3+1)).filter Nat.Prime).filter (fun p => p ≤ Nat.sqrt (2*n))), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) ≤ (2*n)^Nat.sqrt (2*n) := by
  intro n hn
  refine (Finset.prod_le_prod fun p _ => neo_Q24smallPoint n p (neo_Q24positive n hn)).trans ?_
  rw [Finset.prod_const]
  exact pow_right_mono₀ (by omega : 1 ≤ 2*n) (neo_Q24count n)
#print axioms neo_Q24smallProduct

theorem neo_Q24upper : ∀ n : ℕ, 2 < n → (∀ p : ℕ, p.Prime → n < p → 2*n < p) → n.centralBinom ≤ (2*n)^Nat.sqrt (2*n) * 4^(2*n/3) := by
  intro n hn hprime
  rw [neo_Q24range n hn hprime, ← neo_Q24filter n, neo_Q24partition n]
  exact Nat.mul_le_mul (neo_Q24smallProduct n hn) (neo_Q24largeProduct n)
#print axioms neo_Q24upper

theorem neo_Q24large : ∀ n : ℕ, 512 ≤ n → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n hn
  have hlow := neo_Q24lower n hn
  by_contra h
  push Not at h
  have hup := neo_Q24upper n (by omega) (fun p hp hnp => h p hp hnp)
  have hmul := Nat.mul_le_mul_left n hup
  rw [← Nat.mul_assoc] at hmul
  exact (not_lt_of_ge (hmul.trans (neo_Q22 n hn))) hlow
#print axioms neo_Q24large

theorem neo_Q24 : ∀ n : ℕ, n ≠ 0 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n hn
  rcases lt_or_ge n 512 with h | h
  · exact neo_Q23 n hn h
  · exact neo_Q24large n h
#print axioms neo_Q24
