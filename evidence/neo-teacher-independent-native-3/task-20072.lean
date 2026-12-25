import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
open scoped BigOperators
set_option maxHeartbeats 120000
def Rate {I : Type*} (m f : I → ℝ) (q c : ℝ) : Prop := ∀ i, 0 < m i → m i ≤ q → c*m i ≤ f i
namespace WilsonMillion
variable {I : Type*} (mass flow ref : I → ℝ)
theorem teacher_dispatch_20072 : ∀ c d : ℝ, d ≤ c → Rate mass flow (3020074 / 6040150 : ℝ) c → Rate mass flow (3020074 / 6040150 : ℝ) d := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms teacher_dispatch_20072
end WilsonMillion
