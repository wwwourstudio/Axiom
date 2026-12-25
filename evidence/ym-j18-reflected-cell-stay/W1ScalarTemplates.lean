import Mathlib

/-!
Author: Uncle Ted.
W1 scalar representative templates. These are intended conditional proof kernels;
not independently compiled at publication, and not the actual Wilson row proofs.
-/
namespace W1SurvivalCurriculum

theorem w101 (k q s n : ℚ) (hk : k ≤ s*n) (hq : 0 ≤ q) :
    k-q ≤ s*n := by linarith

theorem w102 (row d a p : ℚ) (hp : 0 ≤ p) (ha : a ≤ d)
    (hr : d*p ≤ row) : a*p ≤ row :=
  (mul_le_mul_of_nonneg_right ha hp).trans hr

theorem w103 (row d u p : ℚ) (hp : 0 ≤ p) (hd : d ≤ u)
    (hr : row ≤ d*p) : row ≤ u*p :=
  hr.trans (mul_le_mul_of_nonneg_right hd hp)

theorem w104 (M p v : ℚ) (hp : 0 < p) (hv : 0 < v)
    (h : M*(p*v) ≤ 1) : M ≤ 1/(p*v) := by
  exact (le_div_iff₀ (mul_pos hp hv)).2 h

theorem w105 (a M : ℚ) : (a+(1-a)*M)-1=(1-a)*(M-1) := by ring

theorem w106 (P u q : ℚ) (r : ℕ)
    (h : P ≤ u^r*q^r) : P ≤ (u*q)^r := by
  simpa only [mul_pow] using h

theorem w107 (dC dE cap e : ℚ)
    (h₀ : dC≤dE) (h₁ : dE≤cap) (h₂ : cap≤e) :
    dC≤e := h₀.trans (h₁.trans h₂)

theorem w108 (n l D s : ℚ) (hn : 0<n) (hl : l*n≤D) (hD : D≤s*n) :
    l≤s := le_of_mul_le_mul_right (hl.trans hD) hn

theorem w109 (c p p0 stay : ℚ) (hc : 0≤c) (hp : p0≤p)
    (hs : c*p≤stay) :
    c*p0≤stay := (mul_le_mul_of_nonneg_left hp hc).trans hs

theorem w110 (b M q r stay : ℚ) (hr : 0≤r) (h₁ : b^2≤M*q)
    (h₂ : M*q≤r^2) (hs : stay=1-b) :
    1-r≤stay := by
  by_contra! hn
  have hb : r<b := by linarith
  have hp : 0<b+r := by linarith
  have h := mul_pos (sub_pos.mpr hb) hp
  nlinarith

end W1SurvivalCurriculum
