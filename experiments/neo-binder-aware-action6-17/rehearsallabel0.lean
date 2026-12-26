import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
open scoped BigOperators
set_option maxHeartbeats 120000
def Rate {I : Type*} (m f : I → ℝ) (q c : ℝ) : Prop := ∀ i, 0 < m i → m i ≤ q → c*m i ≤ f i
namespace WilsonMillion
variable {I : Type*} (mass flow ref : I → ℝ)
theorem rehearsallabel0_000 : ∀ practice_referenceRate practice_reducedRate : ℝ, practice_reducedRate ≤ practice_referenceRate → Rate mass flow (9460001 / 18920004 : ℝ) practice_referenceRate → Rate mass flow (9460001 / 18920004 : ℝ) practice_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_000
theorem rehearsallabel0_001 : ∀ lesson_referenceRate lesson_reducedRate : ℝ, lesson_reducedRate ≤ lesson_referenceRate → Rate mass flow (9460030 / 18920062 : ℝ) lesson_referenceRate → Rate mass flow (9460030 / 18920062 : ℝ) lesson_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_001
theorem rehearsallabel0_002 : ∀ check_referenceRate check_reducedRate : ℝ, check_reducedRate ≤ check_referenceRate → Rate mass flow (9460059 / 18920120 : ℝ) check_referenceRate → Rate mass flow (9460059 / 18920120 : ℝ) check_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_002
theorem rehearsallabel0_003 : ∀ retention_referenceRate retention_reducedRate : ℝ, retention_reducedRate ≤ retention_referenceRate → Rate mass flow (9460088 / 18920178 : ℝ) retention_referenceRate → Rate mass flow (9460088 / 18920178 : ℝ) retention_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_003
theorem rehearsallabel0_004 : ∀ candidate_referenceRate candidate_reducedRate : ℝ, candidate_reducedRate ≤ candidate_referenceRate → Rate mass flow (9460117 / 18920236 : ℝ) candidate_referenceRate → Rate mass flow (9460117 / 18920236 : ℝ) candidate_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_004
theorem rehearsallabel0_005 : ∀ practice_referenceRate practice_reducedRate : ℝ, practice_reducedRate ≤ practice_referenceRate → Rate mass flow (9460146 / 18920294 : ℝ) practice_referenceRate → Rate mass flow (9460146 / 18920294 : ℝ) practice_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_005
theorem rehearsallabel0_006 : ∀ lesson_referenceRate lesson_reducedRate : ℝ, lesson_reducedRate ≤ lesson_referenceRate → Rate mass flow (9460175 / 18920352 : ℝ) lesson_referenceRate → Rate mass flow (9460175 / 18920352 : ℝ) lesson_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_006
theorem rehearsallabel0_007 : ∀ check_referenceRate check_reducedRate : ℝ, check_reducedRate ≤ check_referenceRate → Rate mass flow (9460204 / 18920410 : ℝ) check_referenceRate → Rate mass flow (9460204 / 18920410 : ℝ) check_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_007
theorem rehearsallabel0_008 : ∀ retention_referenceRate retention_reducedRate : ℝ, retention_reducedRate ≤ retention_referenceRate → Rate mass flow (9460233 / 18920468 : ℝ) retention_referenceRate → Rate mass flow (9460233 / 18920468 : ℝ) retention_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_008
theorem rehearsallabel0_009 : ∀ candidate_referenceRate candidate_reducedRate : ℝ, candidate_reducedRate ≤ candidate_referenceRate → Rate mass flow (9460262 / 18920526 : ℝ) candidate_referenceRate → Rate mass flow (9460262 / 18920526 : ℝ) candidate_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_009
theorem rehearsallabel0_010 : ∀ practice_referenceRate practice_reducedRate : ℝ, practice_reducedRate ≤ practice_referenceRate → Rate mass flow (9460291 / 18920584 : ℝ) practice_referenceRate → Rate mass flow (9460291 / 18920584 : ℝ) practice_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_010
theorem rehearsallabel0_011 : ∀ lesson_referenceRate lesson_reducedRate : ℝ, lesson_reducedRate ≤ lesson_referenceRate → Rate mass flow (9460320 / 18920642 : ℝ) lesson_referenceRate → Rate mass flow (9460320 / 18920642 : ℝ) lesson_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_011
theorem rehearsallabel0_012 : ∀ check_referenceRate check_reducedRate : ℝ, check_reducedRate ≤ check_referenceRate → Rate mass flow (9460349 / 18920700 : ℝ) check_referenceRate → Rate mass flow (9460349 / 18920700 : ℝ) check_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_012
theorem rehearsallabel0_013 : ∀ retention_referenceRate retention_reducedRate : ℝ, retention_reducedRate ≤ retention_referenceRate → Rate mass flow (9460378 / 18920758 : ℝ) retention_referenceRate → Rate mass flow (9460378 / 18920758 : ℝ) retention_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_013
theorem rehearsallabel0_014 : ∀ candidate_referenceRate candidate_reducedRate : ℝ, candidate_reducedRate ≤ candidate_referenceRate → Rate mass flow (9460407 / 18920816 : ℝ) candidate_referenceRate → Rate mass flow (9460407 / 18920816 : ℝ) candidate_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_014
theorem rehearsallabel0_015 : ∀ practice_referenceRate practice_reducedRate : ℝ, practice_reducedRate ≤ practice_referenceRate → Rate mass flow (9460436 / 18920874 : ℝ) practice_referenceRate → Rate mass flow (9460436 / 18920874 : ℝ) practice_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_015
theorem rehearsallabel0_016 : ∀ lesson_referenceRate lesson_reducedRate : ℝ, lesson_reducedRate ≤ lesson_referenceRate → Rate mass flow (9460465 / 18920932 : ℝ) lesson_referenceRate → Rate mass flow (9460465 / 18920932 : ℝ) lesson_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_016
theorem rehearsallabel0_017 : ∀ check_referenceRate check_reducedRate : ℝ, check_reducedRate ≤ check_referenceRate → Rate mass flow (9460494 / 18920990 : ℝ) check_referenceRate → Rate mass flow (9460494 / 18920990 : ℝ) check_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_017
theorem rehearsallabel0_018 : ∀ retention_referenceRate retention_reducedRate : ℝ, retention_reducedRate ≤ retention_referenceRate → Rate mass flow (9460523 / 18921048 : ℝ) retention_referenceRate → Rate mass flow (9460523 / 18921048 : ℝ) retention_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_018
theorem rehearsallabel0_019 : ∀ candidate_referenceRate candidate_reducedRate : ℝ, candidate_reducedRate ≤ candidate_referenceRate → Rate mass flow (9460552 / 18921106 : ℝ) candidate_referenceRate → Rate mass flow (9460552 / 18921106 : ℝ) candidate_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_019
theorem rehearsallabel0_020 : ∀ practice_referenceRate practice_reducedRate : ℝ, practice_reducedRate ≤ practice_referenceRate → Rate mass flow (9460581 / 18921164 : ℝ) practice_referenceRate → Rate mass flow (9460581 / 18921164 : ℝ) practice_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_020
theorem rehearsallabel0_021 : ∀ lesson_referenceRate lesson_reducedRate : ℝ, lesson_reducedRate ≤ lesson_referenceRate → Rate mass flow (9460610 / 18921222 : ℝ) lesson_referenceRate → Rate mass flow (9460610 / 18921222 : ℝ) lesson_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_021
theorem rehearsallabel0_022 : ∀ check_referenceRate check_reducedRate : ℝ, check_reducedRate ≤ check_referenceRate → Rate mass flow (9460639 / 18921280 : ℝ) check_referenceRate → Rate mass flow (9460639 / 18921280 : ℝ) check_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_022
theorem rehearsallabel0_023 : ∀ retention_referenceRate retention_reducedRate : ℝ, retention_reducedRate ≤ retention_referenceRate → Rate mass flow (9460668 / 18921338 : ℝ) retention_referenceRate → Rate mass flow (9460668 / 18921338 : ℝ) retention_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_023
theorem rehearsallabel0_024 : ∀ candidate_referenceRate candidate_reducedRate : ℝ, candidate_reducedRate ≤ candidate_referenceRate → Rate mass flow (9460697 / 18921396 : ℝ) candidate_referenceRate → Rate mass flow (9460697 / 18921396 : ℝ) candidate_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_024
theorem rehearsallabel0_025 : ∀ practice_referenceRate practice_reducedRate : ℝ, practice_reducedRate ≤ practice_referenceRate → Rate mass flow (9460726 / 18921454 : ℝ) practice_referenceRate → Rate mass flow (9460726 / 18921454 : ℝ) practice_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_025
theorem rehearsallabel0_026 : ∀ lesson_referenceRate lesson_reducedRate : ℝ, lesson_reducedRate ≤ lesson_referenceRate → Rate mass flow (9460755 / 18921512 : ℝ) lesson_referenceRate → Rate mass flow (9460755 / 18921512 : ℝ) lesson_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_026
theorem rehearsallabel0_027 : ∀ check_referenceRate check_reducedRate : ℝ, check_reducedRate ≤ check_referenceRate → Rate mass flow (9460784 / 18921570 : ℝ) check_referenceRate → Rate mass flow (9460784 / 18921570 : ℝ) check_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_027
theorem rehearsallabel0_028 : ∀ retention_referenceRate retention_reducedRate : ℝ, retention_reducedRate ≤ retention_referenceRate → Rate mass flow (9460813 / 18921628 : ℝ) retention_referenceRate → Rate mass flow (9460813 / 18921628 : ℝ) retention_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_028
theorem rehearsallabel0_029 : ∀ candidate_referenceRate candidate_reducedRate : ℝ, candidate_reducedRate ≤ candidate_referenceRate → Rate mass flow (9460842 / 18921686 : ℝ) candidate_referenceRate → Rate mass flow (9460842 / 18921686 : ℝ) candidate_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_029
theorem rehearsallabel0_030 : ∀ practice_referenceRate practice_reducedRate : ℝ, practice_reducedRate ≤ practice_referenceRate → Rate mass flow (9460871 / 18921744 : ℝ) practice_referenceRate → Rate mass flow (9460871 / 18921744 : ℝ) practice_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_030
theorem rehearsallabel0_031 : ∀ lesson_referenceRate lesson_reducedRate : ℝ, lesson_reducedRate ≤ lesson_referenceRate → Rate mass flow (9460900 / 18921802 : ℝ) lesson_referenceRate → Rate mass flow (9460900 / 18921802 : ℝ) lesson_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_031
theorem rehearsallabel0_032 : ∀ check_referenceRate check_reducedRate : ℝ, check_reducedRate ≤ check_referenceRate → Rate mass flow (9460929 / 18921860 : ℝ) check_referenceRate → Rate mass flow (9460929 / 18921860 : ℝ) check_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_032
theorem rehearsallabel0_033 : ∀ retention_referenceRate retention_reducedRate : ℝ, retention_reducedRate ≤ retention_referenceRate → Rate mass flow (9460958 / 18921918 : ℝ) retention_referenceRate → Rate mass flow (9460958 / 18921918 : ℝ) retention_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_033
theorem rehearsallabel0_034 : ∀ candidate_referenceRate candidate_reducedRate : ℝ, candidate_reducedRate ≤ candidate_referenceRate → Rate mass flow (9460987 / 18921976 : ℝ) candidate_referenceRate → Rate mass flow (9460987 / 18921976 : ℝ) candidate_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_034
theorem rehearsallabel0_035 : ∀ practice_referenceRate practice_reducedRate : ℝ, practice_reducedRate ≤ practice_referenceRate → Rate mass flow (9461016 / 18922034 : ℝ) practice_referenceRate → Rate mass flow (9461016 / 18922034 : ℝ) practice_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_035
theorem rehearsallabel0_036 : ∀ lesson_referenceRate lesson_reducedRate : ℝ, lesson_reducedRate ≤ lesson_referenceRate → Rate mass flow (9461045 / 18922092 : ℝ) lesson_referenceRate → Rate mass flow (9461045 / 18922092 : ℝ) lesson_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_036
theorem rehearsallabel0_037 : ∀ check_referenceRate check_reducedRate : ℝ, check_reducedRate ≤ check_referenceRate → Rate mass flow (9461074 / 18922150 : ℝ) check_referenceRate → Rate mass flow (9461074 / 18922150 : ℝ) check_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_037
theorem rehearsallabel0_038 : ∀ retention_referenceRate retention_reducedRate : ℝ, retention_reducedRate ≤ retention_referenceRate → Rate mass flow (9461103 / 18922208 : ℝ) retention_referenceRate → Rate mass flow (9461103 / 18922208 : ℝ) retention_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_038
theorem rehearsallabel0_039 : ∀ candidate_referenceRate candidate_reducedRate : ℝ, candidate_reducedRate ≤ candidate_referenceRate → Rate mass flow (9461132 / 18922266 : ℝ) candidate_referenceRate → Rate mass flow (9461132 / 18922266 : ℝ) candidate_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_039
theorem rehearsallabel0_040 : ∀ practice_referenceRate practice_reducedRate : ℝ, practice_reducedRate ≤ practice_referenceRate → Rate mass flow (9461161 / 18922324 : ℝ) practice_referenceRate → Rate mass flow (9461161 / 18922324 : ℝ) practice_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_040
theorem rehearsallabel0_041 : ∀ lesson_referenceRate lesson_reducedRate : ℝ, lesson_reducedRate ≤ lesson_referenceRate → Rate mass flow (9461190 / 18922382 : ℝ) lesson_referenceRate → Rate mass flow (9461190 / 18922382 : ℝ) lesson_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_041
theorem rehearsallabel0_042 : ∀ check_referenceRate check_reducedRate : ℝ, check_reducedRate ≤ check_referenceRate → Rate mass flow (9461219 / 18922440 : ℝ) check_referenceRate → Rate mass flow (9461219 / 18922440 : ℝ) check_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_042
theorem rehearsallabel0_043 : ∀ retention_referenceRate retention_reducedRate : ℝ, retention_reducedRate ≤ retention_referenceRate → Rate mass flow (9461248 / 18922498 : ℝ) retention_referenceRate → Rate mass flow (9461248 / 18922498 : ℝ) retention_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_043
theorem rehearsallabel0_044 : ∀ candidate_referenceRate candidate_reducedRate : ℝ, candidate_reducedRate ≤ candidate_referenceRate → Rate mass flow (9461277 / 18922556 : ℝ) candidate_referenceRate → Rate mass flow (9461277 / 18922556 : ℝ) candidate_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_044
theorem rehearsallabel0_045 : ∀ practice_referenceRate practice_reducedRate : ℝ, practice_reducedRate ≤ practice_referenceRate → Rate mass flow (9461306 / 18922614 : ℝ) practice_referenceRate → Rate mass flow (9461306 / 18922614 : ℝ) practice_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_045
theorem rehearsallabel0_046 : ∀ lesson_referenceRate lesson_reducedRate : ℝ, lesson_reducedRate ≤ lesson_referenceRate → Rate mass flow (9461335 / 18922672 : ℝ) lesson_referenceRate → Rate mass flow (9461335 / 18922672 : ℝ) lesson_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_046
theorem rehearsallabel0_047 : ∀ check_referenceRate check_reducedRate : ℝ, check_reducedRate ≤ check_referenceRate → Rate mass flow (9461364 / 18922730 : ℝ) check_referenceRate → Rate mass flow (9461364 / 18922730 : ℝ) check_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_047
theorem rehearsallabel0_048 : ∀ retention_referenceRate retention_reducedRate : ℝ, retention_reducedRate ≤ retention_referenceRate → Rate mass flow (9461393 / 18922788 : ℝ) retention_referenceRate → Rate mass flow (9461393 / 18922788 : ℝ) retention_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_048
theorem rehearsallabel0_049 : ∀ candidate_referenceRate candidate_reducedRate : ℝ, candidate_reducedRate ≤ candidate_referenceRate → Rate mass flow (9461422 / 18922846 : ℝ) candidate_referenceRate → Rate mass flow (9461422 / 18922846 : ℝ) candidate_reducedRate := by intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)
#print axioms rehearsallabel0_049
end WilsonMillion
