import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
open scoped BigOperators
set_option maxHeartbeats 120000
def Rate {I : Type*} (m f : I → ℝ) (q c : ℝ) : Prop := ∀ i, 0 < m i → m i ≤ q → c*m i ≤ f i
namespace WilsonMillion
variable {I : Type*} (mass flow ref : I → ℝ)
theorem retake100_000 : ∀ (trial_totalVariance trial_withinVariance trial_betweenVariance trial_baseRate trial_reducedRate trial_referenceValue trial_energyScale trial_energyBound : ℝ), trial_totalVariance=trial_withinVariance+trial_betweenVariance → 0≤trial_betweenVariance → 0≤trial_reducedRate → trial_reducedRate<trial_baseRate → trial_baseRate*trial_totalVariance + (10900497 / 109004980000 : ℝ) ≤ trial_referenceValue+trial_reducedRate*trial_withinVariance + (10900497 / 109004980000 : ℝ) → trial_referenceValue≤trial_energyScale*trial_energyBound → (trial_baseRate-trial_reducedRate)*trial_totalVariance≤trial_energyScale*trial_energyBound := by intro V W Q b d R A E hV hQ hd hmargin h1 h2; have hp := mul_nonneg hd hQ; nlinarith
#print axioms retake100_000
theorem retake100_001 : ∀ (trial_totalVariance trial_withinVariance trial_betweenVariance trial_baseRate trial_reducedRate trial_referenceValue trial_energyScale trial_energyBound : ℝ), trial_totalVariance=trial_withinVariance+trial_betweenVariance → 0≤trial_betweenVariance → 0≤trial_reducedRate → trial_reducedRate<trial_baseRate → trial_baseRate*trial_totalVariance + (10900652 / 109006530000 : ℝ) ≤ trial_referenceValue+trial_reducedRate*trial_withinVariance + (10900652 / 109006530000 : ℝ) → trial_referenceValue≤trial_energyScale*trial_energyBound → (trial_baseRate-trial_reducedRate)*trial_totalVariance≤trial_energyScale*trial_energyBound := by intro V W Q b d R A E hV hQ hd hmargin h1 h2; have hp := mul_nonneg hd hQ; nlinarith
#print axioms retake100_001
theorem retake100_002 : ∀ (trial_totalVariance trial_withinVariance trial_betweenVariance trial_baseRate trial_reducedRate trial_referenceValue trial_energyScale trial_energyBound : ℝ), trial_totalVariance=trial_withinVariance+trial_betweenVariance → 0≤trial_betweenVariance → 0≤trial_reducedRate → trial_reducedRate<trial_baseRate → trial_baseRate*trial_totalVariance + (10900807 / 109008080000 : ℝ) ≤ trial_referenceValue+trial_reducedRate*trial_withinVariance + (10900807 / 109008080000 : ℝ) → trial_referenceValue≤trial_energyScale*trial_energyBound → (trial_baseRate-trial_reducedRate)*trial_totalVariance≤trial_energyScale*trial_energyBound := by intro V W Q b d R A E hV hQ hd hmargin h1 h2; have hp := mul_nonneg hd hQ; nlinarith
#print axioms retake100_002
end WilsonMillion
