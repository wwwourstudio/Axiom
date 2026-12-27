import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring.Basic

/-! Candidate test of Diamond, arXiv:2603.29157v3, Q3.1.
This is only a nontrivial Jacobian-class certificate, not equation (4). -/
namespace AxiomHodge.Diamond

open MvPolynomial
abbrev Ex := Fin 6 →₀ ℕ
abbrev P := MvPolynomial (Fin 6) ℚ

noncomputable def e (a b c d f g : ℕ) : Ex :=
  Finsupp.equivFunOnFinite.symm ![a,b,c,d,f,g]

@[simp] theorem e_apply (a b c d f g : ℕ) (i : Fin 6) :
    e a b c d f g i = ![a,b,c,d,f,g] i := by rfl

@[simp] theorem single0 (n : ℕ) : Finsupp.single (0 : Fin 6) n = e n 0 0 0 0 0 := by
  ext i; fin_cases i <;> simp
@[simp] theorem single1 (n : ℕ) : Finsupp.single (1 : Fin 6) n = e 0 n 0 0 0 0 := by
  ext i; fin_cases i <;> simp
@[simp] theorem single2 (n : ℕ) : Finsupp.single (2 : Fin 6) n = e 0 0 n 0 0 0 := by
  ext i; fin_cases i <;> simp
@[simp] theorem single3 (n : ℕ) : Finsupp.single (3 : Fin 6) n = e 0 0 0 n 0 0 := by
  ext i; fin_cases i <;> simp
@[simp] theorem single4 (n : ℕ) : Finsupp.single (4 : Fin 6) n = e 0 0 0 0 n 0 := by
  ext i; fin_cases i <;> simp
@[simp] theorem single5 (n : ℕ) : Finsupp.single (5 : Fin 6) n = e 0 0 0 0 0 n := by
  ext i; fin_cases i <;> simp

theorem e_sub (a b c d f g a' b' c' d' f' g' : ℕ) :
    e a b c d f g - e a' b' c' d' f' g' =
    e (a-a') (b-b') (c-c') (d-d') (f-f') (g-g') := by
  ext i; fin_cases i <;> simp [Finsupp.tsub_apply]

theorem e_le (a b c d f g a' b' c' d' f' g' : ℕ) :
    e a b c d f g ≤ e a' b' c' d' f' g' ↔
    a ≤ a' ∧ b ≤ b' ∧ c ≤ c' ∧ d ≤ d' ∧ f ≤ f' ∧ g ≤ g' := by
  change (∀ i : Fin 6, e a b c d f g i ≤ e a' b' c' d' f' g' i) ↔ _
  constructor
  · intro h
    exact ⟨by simpa using h 0, by simpa using h 1, by simpa using h 2,
      by simpa using h 3, by simpa using h 4, by simpa using h 5⟩
  · rintro ⟨ha,hb,hc,hd,hf,hg⟩ i
    fin_cases i
    · simpa using ha
    · simpa using hb
    · simpa using hc
    · simpa using hd
    · simpa using hf
    · simpa using hg

theorem e_eq (a b c d f g a' b' c' d' f' g' : ℕ) :
    e a b c d f g = e a' b' c' d' f' g' ↔
    a = a' ∧ b = b' ∧ c = c' ∧ d = d' ∧ f = f' ∧ g = g' := by
  constructor
  · intro h
    exact ⟨by simpa using congrArg (fun m : Ex => m 0) h,
      by simpa using congrArg (fun m : Ex => m 1) h,
      by simpa using congrArg (fun m : Ex => m 2) h,
      by simpa using congrArg (fun m : Ex => m 3) h,
      by simpa using congrArg (fun m : Ex => m 4) h,
      by simpa using congrArg (fun m : Ex => m 5) h⟩
  · rintro ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩
    rfl

noncomputable def F : P :=
  monomial (e 6 0 0 0 0 0) 1 + monomial (e 0 6 0 0 0 0) 1 +
  monomial (e 0 0 6 0 0 0) 1 + monomial (e 3 3 0 0 0 0) 1 +
  monomial (e 0 0 0 6 0 0) 1 + monomial (e 0 0 0 0 6 0) 1 +
  monomial (e 0 0 0 0 0 6) 1 + monomial (e 0 0 0 3 3 0) 1

noncomputable def A : P :=
  monomial (e 3 3 0 4 2 0) 1 - monomial (e 4 2 0 3 3 0) 1

noncomputable def ell : P →ₗ[ℚ] ℚ :=
    (4 : ℚ) • lcoeff ℚ (e 3 3 0 4 2 0)
  - (2 : ℚ) • lcoeff ℚ (e 3 3 0 1 5 0)
  - (2 : ℚ) • lcoeff ℚ (e 6 0 0 4 2 0)
  + lcoeff ℚ (e 6 0 0 1 5 0)
  - (2 : ℚ) • lcoeff ℚ (e 0 6 0 4 2 0)
  + lcoeff ℚ (e 0 6 0 1 5 0)

theorem ell_A : ell A = 4 := by
  norm_num [ell, A, MvPolynomial.coeff_sub, coeff_monomial, e_eq]

theorem ell_kill (i : Fin 6) (p : P) : ell (p * pderiv i F) = 0 := by
  fin_cases i <;>
    norm_num [ell, F, map_add, pderiv_monomial, mul_add, coeff_mul_monomial',
      e_sub, e_le] <;> ring

theorem A_not_mem_jacobian : A ∉ Ideal.span (Set.range fun i : Fin 6 => pderiv i F) := by
  intro h
  obtain ⟨c, hc⟩ := Ideal.mem_span_range_iff_exists_fun.mp h
  have ha := congrArg ell hc
  rw [map_sum, ell_A] at ha
  simp [ell_kill] at ha

#print axioms ell_A
#print axioms ell_kill
#print axioms A_not_mem_jacobian

end AxiomHodge.Diamond
