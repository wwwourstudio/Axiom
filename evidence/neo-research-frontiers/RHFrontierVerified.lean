import Mathlib.NumberTheory.LSeries.Nonvanishing
/-!
Author: Uncle Ted.
Independent research reduction of Mathlib's exact RiemannHypothesis target.
Known library foundations are explicitly reused. The remaining proof obligation is not assumed
globally and no completed RH proof is imported.
-/
set_option linter.all false
def NeoRightHalfStripNonvanishing : Prop :=
  ∀ s : ℂ, 1/2 < s.re → s.re < 1 → riemannZeta s ≠ 0

theorem neo_rh_nontrivial_re_pos (s : ℂ) (hz : riemannZeta s = 0)
    (hnt : ¬ ∃ n : ℕ, s = -2 * (n + 1)) : 0 < s.re := by
  by_contra! h
  exact hnt ((riemannZeta_eq_zero_iff_of_re_nonpos h).mp hz)

theorem neo_rh_zero_re_lt_one (s : ℂ) (hz : riemannZeta s = 0) : s.re < 1 := by
  by_contra! h
  exact (riemannZeta_ne_zero_of_one_le_re h) hz

theorem neo_rh_reflect_re (s : ℂ) : (1-s).re = 1-s.re := by
  simp only [Complex.sub_re, Complex.one_re]

theorem neo_rh_nonnegative_integer_exclusion (s : ℂ) (hp : 0 < s.re) :
    ∀ n : ℕ, s ≠ -(n:ℂ) := by
  intro n h
  have hh := congrArg Complex.re h
  simp at hh
  have hn : 0 ≤ (n:ℝ) := by positivity
  linarith

theorem neo_rh_reflection_zero (s : ℂ) (hp : 0 < s.re) (hlt : s.re < 1)
    (hz : riemannZeta s = 0) : riemannZeta (1-s) = 0 := by
  have hne : s ≠ 1 := by intro h; subst s; norm_num at hlt
  rw [riemannZeta_one_sub (neo_rh_nonnegative_integer_exclusion s hp) hne, hz, mul_zero]

theorem neo_rh_left_half_strip (h : NeoRightHalfStripNonvanishing) (s : ℂ)
    (hp : 0 < s.re) (hlt : s.re < 1/2) : riemannZeta s ≠ 0 := by
  intro hz
  have hreflect := neo_rh_reflection_zero s hp (by linarith) hz
  apply h (1-s) _ _ hreflect
  · rw [neo_rh_reflect_re]; linarith
  · rw [neo_rh_reflect_re]; linarith

theorem neo_rh_from_exact_remaining_obligation (h : NeoRightHalfStripNonvanishing) :
    RiemannHypothesis := by
  intro s hz hnt h1
  have hp := neo_rh_nontrivial_re_pos s hz hnt
  have hb := neo_rh_zero_re_lt_one s hz
  rcases lt_trichotomy s.re (1/2) with hlt | heq | hgt
  · exact False.elim (neo_rh_left_half_strip h s hp hlt hz)
  · exact heq
  · exact False.elim (h s hgt hb hz)

#print axioms neo_rh_from_exact_remaining_obligation
