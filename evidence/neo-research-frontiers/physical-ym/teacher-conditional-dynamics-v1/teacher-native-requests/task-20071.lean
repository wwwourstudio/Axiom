import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
open scoped BigOperators
set_option maxHeartbeats 120000
def Rate {I : Type*} (m f : I → ℝ) (q c : ℝ) : Prop := ∀ i, 0 < m i → m i ≤ q → c*m i ≤ f i
namespace WilsonMillion
variable {I : Type*} (mass flow ref : I → ℝ)
theorem teacher_dispatch_20071 : ∀ (V W Q b d R A E : ℝ), V=W+Q → 0≤Q → 0≤d → d<b → b*V + (3020073 / 30200740000 : ℝ) ≤ R+d*W + (3020073 / 30200740000 : ℝ) → R≤A*E → (b-d)*V≤A*E := by intro V W Q b d R A E hV hQ hd hmargin h1 h2; have hp := mul_nonneg hd hQ; nlinarith
#print axioms teacher_dispatch_20071
end WilsonMillion
