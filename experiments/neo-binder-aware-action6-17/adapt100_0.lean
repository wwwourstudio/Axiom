import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
open scoped BigOperators
set_option maxHeartbeats 120000
def Rate {I : Type*} (m f : I → ℝ) (q c : ℝ) : Prop := ∀ i, 0 < m i → m i ≤ q → c*m i ≤ f i
namespace WilsonMillion
variable {I : Type*} (mass flow ref : I → ℝ)
theorem adapt100_0_000 : ∀ independent_held100_topLimit independent_held100_baseThreshold : ℝ, independent_held100_baseThreshold ≤ independent_held100_topLimit → Rate mass flow (13160001 / 26320004 : ℝ) independent_held100_topLimit → Rate mass flow (13160001 / 26320004 : ℝ) independent_held100_baseThreshold := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_000
theorem adapt100_0_001 : ∀ withheld_held100_rateMAX withheld_held100_rateMIN : ℝ, withheld_held100_rateMIN ≤ withheld_held100_rateMAX → Rate mass flow (13160054 / 26320110 : ℝ) withheld_held100_rateMAX → Rate mass flow (13160054 / 26320110 : ℝ) withheld_held100_rateMIN := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_001
theorem adapt100_0_002 : ∀ unseen_held100_Higher_Bound unseen_held100_Lower_Bound : ℝ, unseen_held100_Lower_Bound ≤ unseen_held100_Higher_Bound → Rate mass flow (13160107 / 26320216 : ℝ) unseen_held100_Higher_Bound → Rate mass flow (13160107 / 26320216 : ℝ) unseen_held100_Lower_Bound := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_002
theorem adapt100_0_003 : ∀ control_held100_ceilingRate control_held100_floorRate : ℝ, control_held100_floorRate ≤ control_held100_ceilingRate → Rate mass flow (13160160 / 26320322 : ℝ) control_held100_ceilingRate → Rate mass flow (13160160 / 26320322 : ℝ) control_held100_floorRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_003
theorem adapt100_0_004 : ∀ alternative_held100_referenceParameter alternative_held100_smallerParameter : ℝ, alternative_held100_smallerParameter ≤ alternative_held100_referenceParameter → Rate mass flow (13160213 / 26320428 : ℝ) alternative_held100_referenceParameter → Rate mass flow (13160213 / 26320428 : ℝ) alternative_held100_smallerParameter := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_004
theorem adapt100_0_005 : ∀ independent_held100_weightUpper independent_held100_weightLower : ℝ, independent_held100_weightLower ≤ independent_held100_weightUpper → Rate mass flow (13160266 / 26320534 : ℝ) independent_held100_weightUpper → Rate mass flow (13160266 / 26320534 : ℝ) independent_held100_weightLower := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_005
theorem adapt100_0_006 : ∀ withheld_held100_p withheld_held100_q : ℝ, withheld_held100_q ≤ withheld_held100_p → Rate mass flow (13160319 / 26320640 : ℝ) withheld_held100_p → Rate mass flow (13160319 / 26320640 : ℝ) withheld_held100_q := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_006
theorem adapt100_0_007 : ∀ unseen_held100_a_81 unseen_held100_b_02 : ℝ, unseen_held100_b_02 ≤ unseen_held100_a_81 → Rate mass flow (13160372 / 26320746 : ℝ) unseen_held100_a_81 → Rate mass flow (13160372 / 26320746 : ℝ) unseen_held100_b_02 := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_007
theorem adapt100_0_008 : ∀ control_held100_upperThreshold control_held100_lowerThreshold : ℝ, control_held100_lowerThreshold ≤ control_held100_upperThreshold → Rate mass flow (13160425 / 26320852 : ℝ) control_held100_upperThreshold → Rate mass flow (13160425 / 26320852 : ℝ) control_held100_lowerThreshold := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_008
theorem adapt100_0_009 : ∀ alternative_held100_zetaRate alternative_held100_thetaRate : ℝ, alternative_held100_thetaRate ≤ alternative_held100_zetaRate → Rate mass flow (13160478 / 26320958 : ℝ) alternative_held100_zetaRate → Rate mass flow (13160478 / 26320958 : ℝ) alternative_held100_thetaRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_009
theorem adapt100_0_010 : ∀ independent_held100_topLimit independent_held100_baseThreshold : ℝ, independent_held100_baseThreshold ≤ independent_held100_topLimit → Rate mass flow (13160531 / 26321064 : ℝ) independent_held100_topLimit → Rate mass flow (13160531 / 26321064 : ℝ) independent_held100_baseThreshold := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_010
theorem adapt100_0_011 : ∀ withheld_held100_rateMAX withheld_held100_rateMIN : ℝ, withheld_held100_rateMIN ≤ withheld_held100_rateMAX → Rate mass flow (13160584 / 26321170 : ℝ) withheld_held100_rateMAX → Rate mass flow (13160584 / 26321170 : ℝ) withheld_held100_rateMIN := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_011
theorem adapt100_0_012 : ∀ unseen_held100_Higher_Bound unseen_held100_Lower_Bound : ℝ, unseen_held100_Lower_Bound ≤ unseen_held100_Higher_Bound → Rate mass flow (13160637 / 26321276 : ℝ) unseen_held100_Higher_Bound → Rate mass flow (13160637 / 26321276 : ℝ) unseen_held100_Lower_Bound := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_012
theorem adapt100_0_013 : ∀ control_held100_ceilingRate control_held100_floorRate : ℝ, control_held100_floorRate ≤ control_held100_ceilingRate → Rate mass flow (13160690 / 26321382 : ℝ) control_held100_ceilingRate → Rate mass flow (13160690 / 26321382 : ℝ) control_held100_floorRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_013
theorem adapt100_0_014 : ∀ alternative_held100_referenceParameter alternative_held100_smallerParameter : ℝ, alternative_held100_smallerParameter ≤ alternative_held100_referenceParameter → Rate mass flow (13160743 / 26321488 : ℝ) alternative_held100_referenceParameter → Rate mass flow (13160743 / 26321488 : ℝ) alternative_held100_smallerParameter := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_014
theorem adapt100_0_015 : ∀ independent_held100_weightUpper independent_held100_weightLower : ℝ, independent_held100_weightLower ≤ independent_held100_weightUpper → Rate mass flow (13160796 / 26321594 : ℝ) independent_held100_weightUpper → Rate mass flow (13160796 / 26321594 : ℝ) independent_held100_weightLower := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_015
theorem adapt100_0_016 : ∀ withheld_held100_p withheld_held100_q : ℝ, withheld_held100_q ≤ withheld_held100_p → Rate mass flow (13160849 / 26321700 : ℝ) withheld_held100_p → Rate mass flow (13160849 / 26321700 : ℝ) withheld_held100_q := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_016
theorem adapt100_0_017 : ∀ unseen_held100_a_81 unseen_held100_b_02 : ℝ, unseen_held100_b_02 ≤ unseen_held100_a_81 → Rate mass flow (13160902 / 26321806 : ℝ) unseen_held100_a_81 → Rate mass flow (13160902 / 26321806 : ℝ) unseen_held100_b_02 := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_017
theorem adapt100_0_018 : ∀ control_held100_upperThreshold control_held100_lowerThreshold : ℝ, control_held100_lowerThreshold ≤ control_held100_upperThreshold → Rate mass flow (13160955 / 26321912 : ℝ) control_held100_upperThreshold → Rate mass flow (13160955 / 26321912 : ℝ) control_held100_lowerThreshold := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_018
theorem adapt100_0_019 : ∀ alternative_held100_zetaRate alternative_held100_thetaRate : ℝ, alternative_held100_thetaRate ≤ alternative_held100_zetaRate → Rate mass flow (13161008 / 26322018 : ℝ) alternative_held100_zetaRate → Rate mass flow (13161008 / 26322018 : ℝ) alternative_held100_thetaRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_019
theorem adapt100_0_020 : ∀ independent_held100_topLimit independent_held100_baseThreshold : ℝ, independent_held100_baseThreshold ≤ independent_held100_topLimit → Rate mass flow (13161061 / 26322124 : ℝ) independent_held100_topLimit → Rate mass flow (13161061 / 26322124 : ℝ) independent_held100_baseThreshold := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_020
theorem adapt100_0_021 : ∀ withheld_held100_rateMAX withheld_held100_rateMIN : ℝ, withheld_held100_rateMIN ≤ withheld_held100_rateMAX → Rate mass flow (13161114 / 26322230 : ℝ) withheld_held100_rateMAX → Rate mass flow (13161114 / 26322230 : ℝ) withheld_held100_rateMIN := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_021
theorem adapt100_0_022 : ∀ unseen_held100_Higher_Bound unseen_held100_Lower_Bound : ℝ, unseen_held100_Lower_Bound ≤ unseen_held100_Higher_Bound → Rate mass flow (13161167 / 26322336 : ℝ) unseen_held100_Higher_Bound → Rate mass flow (13161167 / 26322336 : ℝ) unseen_held100_Lower_Bound := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_022
theorem adapt100_0_023 : ∀ control_held100_ceilingRate control_held100_floorRate : ℝ, control_held100_floorRate ≤ control_held100_ceilingRate → Rate mass flow (13161220 / 26322442 : ℝ) control_held100_ceilingRate → Rate mass flow (13161220 / 26322442 : ℝ) control_held100_floorRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_023
theorem adapt100_0_024 : ∀ alternative_held100_referenceParameter alternative_held100_smallerParameter : ℝ, alternative_held100_smallerParameter ≤ alternative_held100_referenceParameter → Rate mass flow (13161273 / 26322548 : ℝ) alternative_held100_referenceParameter → Rate mass flow (13161273 / 26322548 : ℝ) alternative_held100_smallerParameter := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_024
theorem adapt100_0_025 : ∀ independent_held100_weightUpper independent_held100_weightLower : ℝ, independent_held100_weightLower ≤ independent_held100_weightUpper → Rate mass flow (13161326 / 26322654 : ℝ) independent_held100_weightUpper → Rate mass flow (13161326 / 26322654 : ℝ) independent_held100_weightLower := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_025
theorem adapt100_0_026 : ∀ withheld_held100_p withheld_held100_q : ℝ, withheld_held100_q ≤ withheld_held100_p → Rate mass flow (13161379 / 26322760 : ℝ) withheld_held100_p → Rate mass flow (13161379 / 26322760 : ℝ) withheld_held100_q := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_026
theorem adapt100_0_027 : ∀ unseen_held100_a_81 unseen_held100_b_02 : ℝ, unseen_held100_b_02 ≤ unseen_held100_a_81 → Rate mass flow (13161432 / 26322866 : ℝ) unseen_held100_a_81 → Rate mass flow (13161432 / 26322866 : ℝ) unseen_held100_b_02 := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_027
theorem adapt100_0_028 : ∀ control_held100_upperThreshold control_held100_lowerThreshold : ℝ, control_held100_lowerThreshold ≤ control_held100_upperThreshold → Rate mass flow (13161485 / 26322972 : ℝ) control_held100_upperThreshold → Rate mass flow (13161485 / 26322972 : ℝ) control_held100_lowerThreshold := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_028
theorem adapt100_0_029 : ∀ alternative_held100_zetaRate alternative_held100_thetaRate : ℝ, alternative_held100_thetaRate ≤ alternative_held100_zetaRate → Rate mass flow (13161538 / 26323078 : ℝ) alternative_held100_zetaRate → Rate mass flow (13161538 / 26323078 : ℝ) alternative_held100_thetaRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_029
theorem adapt100_0_030 : ∀ independent_held100_topLimit independent_held100_baseThreshold : ℝ, independent_held100_baseThreshold ≤ independent_held100_topLimit → Rate mass flow (13161591 / 26323184 : ℝ) independent_held100_topLimit → Rate mass flow (13161591 / 26323184 : ℝ) independent_held100_baseThreshold := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_030
theorem adapt100_0_031 : ∀ withheld_held100_rateMAX withheld_held100_rateMIN : ℝ, withheld_held100_rateMIN ≤ withheld_held100_rateMAX → Rate mass flow (13161644 / 26323290 : ℝ) withheld_held100_rateMAX → Rate mass flow (13161644 / 26323290 : ℝ) withheld_held100_rateMIN := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_031
theorem adapt100_0_032 : ∀ unseen_held100_Higher_Bound unseen_held100_Lower_Bound : ℝ, unseen_held100_Lower_Bound ≤ unseen_held100_Higher_Bound → Rate mass flow (13161697 / 26323396 : ℝ) unseen_held100_Higher_Bound → Rate mass flow (13161697 / 26323396 : ℝ) unseen_held100_Lower_Bound := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_032
theorem adapt100_0_033 : ∀ control_held100_ceilingRate control_held100_floorRate : ℝ, control_held100_floorRate ≤ control_held100_ceilingRate → Rate mass flow (13161750 / 26323502 : ℝ) control_held100_ceilingRate → Rate mass flow (13161750 / 26323502 : ℝ) control_held100_floorRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_033
theorem adapt100_0_034 : ∀ alternative_held100_referenceParameter alternative_held100_smallerParameter : ℝ, alternative_held100_smallerParameter ≤ alternative_held100_referenceParameter → Rate mass flow (13161803 / 26323608 : ℝ) alternative_held100_referenceParameter → Rate mass flow (13161803 / 26323608 : ℝ) alternative_held100_smallerParameter := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_034
theorem adapt100_0_035 : ∀ independent_held100_weightUpper independent_held100_weightLower : ℝ, independent_held100_weightLower ≤ independent_held100_weightUpper → Rate mass flow (13161856 / 26323714 : ℝ) independent_held100_weightUpper → Rate mass flow (13161856 / 26323714 : ℝ) independent_held100_weightLower := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_035
theorem adapt100_0_036 : ∀ withheld_held100_p withheld_held100_q : ℝ, withheld_held100_q ≤ withheld_held100_p → Rate mass flow (13161909 / 26323820 : ℝ) withheld_held100_p → Rate mass flow (13161909 / 26323820 : ℝ) withheld_held100_q := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_036
theorem adapt100_0_037 : ∀ unseen_held100_a_81 unseen_held100_b_02 : ℝ, unseen_held100_b_02 ≤ unseen_held100_a_81 → Rate mass flow (13161962 / 26323926 : ℝ) unseen_held100_a_81 → Rate mass flow (13161962 / 26323926 : ℝ) unseen_held100_b_02 := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_037
theorem adapt100_0_038 : ∀ control_held100_upperThreshold control_held100_lowerThreshold : ℝ, control_held100_lowerThreshold ≤ control_held100_upperThreshold → Rate mass flow (13162015 / 26324032 : ℝ) control_held100_upperThreshold → Rate mass flow (13162015 / 26324032 : ℝ) control_held100_lowerThreshold := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_038
theorem adapt100_0_039 : ∀ alternative_held100_zetaRate alternative_held100_thetaRate : ℝ, alternative_held100_thetaRate ≤ alternative_held100_zetaRate → Rate mass flow (13162068 / 26324138 : ℝ) alternative_held100_zetaRate → Rate mass flow (13162068 / 26324138 : ℝ) alternative_held100_thetaRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_039
theorem adapt100_0_040 : ∀ independent_held100_topLimit independent_held100_baseThreshold : ℝ, independent_held100_baseThreshold ≤ independent_held100_topLimit → Rate mass flow (13162121 / 26324244 : ℝ) independent_held100_topLimit → Rate mass flow (13162121 / 26324244 : ℝ) independent_held100_baseThreshold := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_040
theorem adapt100_0_041 : ∀ withheld_held100_rateMAX withheld_held100_rateMIN : ℝ, withheld_held100_rateMIN ≤ withheld_held100_rateMAX → Rate mass flow (13162174 / 26324350 : ℝ) withheld_held100_rateMAX → Rate mass flow (13162174 / 26324350 : ℝ) withheld_held100_rateMIN := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_041
theorem adapt100_0_042 : ∀ unseen_held100_Higher_Bound unseen_held100_Lower_Bound : ℝ, unseen_held100_Lower_Bound ≤ unseen_held100_Higher_Bound → Rate mass flow (13162227 / 26324456 : ℝ) unseen_held100_Higher_Bound → Rate mass flow (13162227 / 26324456 : ℝ) unseen_held100_Lower_Bound := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_042
theorem adapt100_0_043 : ∀ control_held100_ceilingRate control_held100_floorRate : ℝ, control_held100_floorRate ≤ control_held100_ceilingRate → Rate mass flow (13162280 / 26324562 : ℝ) control_held100_ceilingRate → Rate mass flow (13162280 / 26324562 : ℝ) control_held100_floorRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_043
theorem adapt100_0_044 : ∀ alternative_held100_referenceParameter alternative_held100_smallerParameter : ℝ, alternative_held100_smallerParameter ≤ alternative_held100_referenceParameter → Rate mass flow (13162333 / 26324668 : ℝ) alternative_held100_referenceParameter → Rate mass flow (13162333 / 26324668 : ℝ) alternative_held100_smallerParameter := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_044
theorem adapt100_0_045 : ∀ independent_held100_weightUpper independent_held100_weightLower : ℝ, independent_held100_weightLower ≤ independent_held100_weightUpper → Rate mass flow (13162386 / 26324774 : ℝ) independent_held100_weightUpper → Rate mass flow (13162386 / 26324774 : ℝ) independent_held100_weightLower := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_045
theorem adapt100_0_046 : ∀ withheld_held100_p withheld_held100_q : ℝ, withheld_held100_q ≤ withheld_held100_p → Rate mass flow (13162439 / 26324880 : ℝ) withheld_held100_p → Rate mass flow (13162439 / 26324880 : ℝ) withheld_held100_q := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_046
theorem adapt100_0_047 : ∀ unseen_held100_a_81 unseen_held100_b_02 : ℝ, unseen_held100_b_02 ≤ unseen_held100_a_81 → Rate mass flow (13162492 / 26324986 : ℝ) unseen_held100_a_81 → Rate mass flow (13162492 / 26324986 : ℝ) unseen_held100_b_02 := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_047
theorem adapt100_0_048 : ∀ control_held100_upperThreshold control_held100_lowerThreshold : ℝ, control_held100_lowerThreshold ≤ control_held100_upperThreshold → Rate mass flow (13162545 / 26325092 : ℝ) control_held100_upperThreshold → Rate mass flow (13162545 / 26325092 : ℝ) control_held100_lowerThreshold := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_048
theorem adapt100_0_049 : ∀ alternative_held100_zetaRate alternative_held100_thetaRate : ℝ, alternative_held100_thetaRate ≤ alternative_held100_zetaRate → Rate mass flow (13162598 / 26325198 : ℝ) alternative_held100_zetaRate → Rate mass flow (13162598 / 26325198 : ℝ) alternative_held100_thetaRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms adapt100_0_049
end WilsonMillion
