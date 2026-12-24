import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.NormNum.Prime
set_option linter.all false
set_option maxHeartbeats 500000

theorem neo_Q23_0prime : Nat.Prime 2 := by
  norm_num
#print axioms neo_Q23_0prime

theorem neo_Q23_0less : ∀ n : ℕ, 1 ≤ n → n ≤ 1 → n < 2 := by
  intros; exact?
#print axioms neo_Q23_0less

theorem neo_Q23_1prime : Nat.Prime 3 := by
  decide
#print axioms neo_Q23_1prime

theorem neo_Q23_0twice : ∀ n : ℕ, 1 ≤ n → n ≤ 1 → 2 ≤ 2*n := by
  intros; exact?
#print axioms neo_Q23_0twice

theorem neo_Q23_1less : ∀ n : ℕ, 2 ≤ n → n ≤ 2 → n < 3 := by
  intros; omega
#print axioms neo_Q23_1less

theorem neo_Q23_0 : ∀ n : ℕ, 1 ≤ n → n ≤ 1 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨2, neo_Q23_0prime, neo_Q23_0less n ha hb, neo_Q23_0twice n ha hb⟩
#print axioms neo_Q23_0

theorem neo_Q23_1twice : ∀ n : ℕ, 2 ≤ n → n ≤ 2 → 3 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_1twice

theorem neo_Q23_2prime : Nat.Prime 5 := by
  norm_num
#print axioms neo_Q23_2prime

theorem neo_Q23_2less : ∀ n : ℕ, 3 ≤ n → n ≤ 4 → n < 5 := by
  intros; exact?
#print axioms neo_Q23_2less

theorem neo_Q23_2twice : ∀ n : ℕ, 3 ≤ n → n ≤ 4 → 5 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_2twice

theorem neo_Q23_3prime : Nat.Prime 7 := by
  norm_num
#print axioms neo_Q23_3prime

theorem neo_Q23_3less : ∀ n : ℕ, 5 ≤ n → n ≤ 6 → n < 7 := by
  intros; omega
#print axioms neo_Q23_3less

theorem neo_Q23_4prime : Nat.Prime 13 := by
  decide
#print axioms neo_Q23_4prime

theorem neo_Q23_3twice : ∀ n : ℕ, 5 ≤ n → n ≤ 6 → 7 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_3twice

theorem neo_Q23_4twice : ∀ n : ℕ, 7 ≤ n → n ≤ 12 → 13 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_4twice

theorem neo_Q23_4less : ∀ n : ℕ, 7 ≤ n → n ≤ 12 → n < 13 := by
  intros; omega
#print axioms neo_Q23_4less

theorem neo_Q23_5less : ∀ n : ℕ, 13 ≤ n → n ≤ 22 → n < 23 := by
  intros; omega
#print axioms neo_Q23_5less

theorem neo_Q23_5prime : Nat.Prime 23 := by
  norm_num
#print axioms neo_Q23_5prime

theorem neo_Q23_5twice : ∀ n : ℕ, 13 ≤ n → n ≤ 22 → 23 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_5twice

theorem neo_Q23_6prime : Nat.Prime 43 := by
  decide
#print axioms neo_Q23_6prime

theorem neo_Q23_6twice : ∀ n : ℕ, 23 ≤ n → n ≤ 42 → 43 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_6twice

theorem neo_Q23_6less : ∀ n : ℕ, 23 ≤ n → n ≤ 42 → n < 43 := by
  intros; exact?
#print axioms neo_Q23_6less

theorem neo_Q23_7less : ∀ n : ℕ, 43 ≤ n → n ≤ 82 → n < 83 := by
  intros; omega
#print axioms neo_Q23_7less

theorem neo_Q23_7prime : Nat.Prime 83 := by
  decide
#print axioms neo_Q23_7prime

theorem neo_Q23_7twice : ∀ n : ℕ, 43 ≤ n → n ≤ 82 → 83 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_7twice

theorem neo_Q23_8prime : Nat.Prime 163 := by
  norm_num
#print axioms neo_Q23_8prime

theorem neo_Q23_8twice : ∀ n : ℕ, 83 ≤ n → n ≤ 162 → 163 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_8twice

theorem neo_Q23_8less : ∀ n : ℕ, 83 ≤ n → n ≤ 162 → n < 163 := by
  intros; omega
#print axioms neo_Q23_8less

theorem neo_Q23_9less : ∀ n : ℕ, 163 ≤ n → n ≤ 316 → n < 317 := by
  intros; exact?
#print axioms neo_Q23_9less

theorem neo_Q23_9prime : Nat.Prime 317 := by
  norm_num
#print axioms neo_Q23_9prime

theorem neo_Q23_9twice : ∀ n : ℕ, 163 ≤ n → n ≤ 316 → 317 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_9twice

theorem neo_Q23_10prime : Nat.Prime 631 := by
  norm_num
#print axioms neo_Q23_10prime

theorem neo_Q23_10twice : ∀ n : ℕ, 317 ≤ n → n ≤ 511 → 631 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_10twice

theorem neo_Q23_10less : ∀ n : ℕ, 317 ≤ n → n ≤ 511 → n < 631 := by
  intros; omega
#print axioms neo_Q23_10less

theorem neo_Q23_1 : ∀ n : ℕ, 2 ≤ n → n ≤ 2 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨3, neo_Q23_1prime, neo_Q23_1less n ha hb, neo_Q23_1twice n ha hb⟩
#print axioms neo_Q23_1

theorem neo_Q23_2 : ∀ n : ℕ, 3 ≤ n → n ≤ 4 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨5, neo_Q23_2prime, neo_Q23_2less n ha hb, neo_Q23_2twice n ha hb⟩
#print axioms neo_Q23_2

theorem neo_Q23_4 : ∀ n : ℕ, 7 ≤ n → n ≤ 12 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨13, neo_Q23_4prime, neo_Q23_4less n ha hb, neo_Q23_4twice n ha hb⟩
#print axioms neo_Q23_4

theorem neo_Q23_3 : ∀ n : ℕ, 5 ≤ n → n ≤ 6 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨7, neo_Q23_3prime, neo_Q23_3less n ha hb, neo_Q23_3twice n ha hb⟩
#print axioms neo_Q23_3

theorem neo_Q23_5 : ∀ n : ℕ, 13 ≤ n → n ≤ 22 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨23, neo_Q23_5prime, neo_Q23_5less n ha hb, neo_Q23_5twice n ha hb⟩
#print axioms neo_Q23_5

theorem neo_Q23_6 : ∀ n : ℕ, 23 ≤ n → n ≤ 42 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨43, neo_Q23_6prime, neo_Q23_6less n ha hb, neo_Q23_6twice n ha hb⟩
#print axioms neo_Q23_6

theorem neo_Q23_7 : ∀ n : ℕ, 43 ≤ n → n ≤ 82 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨83, neo_Q23_7prime, neo_Q23_7less n ha hb, neo_Q23_7twice n ha hb⟩
#print axioms neo_Q23_7

theorem neo_Q23_8 : ∀ n : ℕ, 83 ≤ n → n ≤ 162 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨163, neo_Q23_8prime, neo_Q23_8less n ha hb, neo_Q23_8twice n ha hb⟩
#print axioms neo_Q23_8

theorem neo_Q23_10 : ∀ n : ℕ, 317 ≤ n → n ≤ 511 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨631, neo_Q23_10prime, neo_Q23_10less n ha hb, neo_Q23_10twice n ha hb⟩
#print axioms neo_Q23_10

theorem neo_Q23_9 : ∀ n : ℕ, 163 ≤ n → n ≤ 316 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨317, neo_Q23_9prime, neo_Q23_9less n ha hb, neo_Q23_9twice n ha hb⟩
#print axioms neo_Q23_9

theorem neo_Q23 : ∀ n : ℕ, n ≠ 0 → n < 512 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n hn hlt
  by_cases h0 : n ≤ 1
  · exact neo_Q23_0 n (by omega) h0
  ·
    by_cases h1 : n ≤ 2
    · exact neo_Q23_1 n (by omega) h1
    ·
      by_cases h2 : n ≤ 4
      · exact neo_Q23_2 n (by omega) h2
      ·
        by_cases h3 : n ≤ 6
        · exact neo_Q23_3 n (by omega) h3
        ·
          by_cases h4 : n ≤ 12
          · exact neo_Q23_4 n (by omega) h4
          ·
            by_cases h5 : n ≤ 22
            · exact neo_Q23_5 n (by omega) h5
            ·
              by_cases h6 : n ≤ 42
              · exact neo_Q23_6 n (by omega) h6
              ·
                by_cases h7 : n ≤ 82
                · exact neo_Q23_7 n (by omega) h7
                ·
                  by_cases h8 : n ≤ 162
                  · exact neo_Q23_8 n (by omega) h8
                  ·
                    by_cases h9 : n ≤ 316
                    · exact neo_Q23_9 n (by omega) h9
                    ·
                      exact neo_Q23_10 n (by omega) (by omega)
#print axioms neo_Q23
