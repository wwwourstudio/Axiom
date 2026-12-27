import C04NeoKernelContinuityContext
open Lean Elab Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
set_option maxHeartbeats 100000
set_option profiler true
namespace AxiomWilsonStationaryCandidate
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open scoped ENNReal ComplexConjugate
local instance : CompactSpace SU2 := su2_compactSpace
local instance : IsTopologicalGroup SU2 := su2_topological_group
local instance : SecondCountableTopology Mat2 :=
  inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → ℂ))
local instance : SecondCountableTopology SU2 :=
  Topology.IsInducing.subtypeVal.secondCountableTopology
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
local instance : IsProbabilityMeasure su2NormalizedHaar := ⟨su2NormalizedHaar_univ⟩
local instance : Measure.IsMulLeftInvariant su2NormalizedHaar := by
  unfold su2NormalizedHaar
  infer_instance
local instance : Measure.IsMulRightInvariant su2NormalizedHaar := su2NormalizedHaar_right_invariant

#practice {
theorem transferStep_norm_le_one_try000 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, transferFloor_pos, Real.norm_eq_abs, Real.norm_of_nonneg, abs_of_nonneg, le_trans, le_of_lt]
#print axioms transferStep_norm_le_one_try000
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try000 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try000"

#practice {
theorem transferStep_norm_le_one_try001 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, transferFloor_pos, Real.norm_eq_abs, Real.norm_of_nonneg, abs_of_nonneg, le_trans, le_of_lt]
#print axioms transferStep_norm_le_one_try001
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try001 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try001"

#practice {
theorem transferStep_norm_le_one_try002 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  intros; omega
#print axioms transferStep_norm_le_one_try002
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try002 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try002"

#practice {
theorem transferStep_norm_le_one_try003 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp_all; omega
#print axioms transferStep_norm_le_one_try003
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try003 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try003"

#practice {
theorem transferStep_norm_le_one_try004 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  rfl
#print axioms transferStep_norm_le_one_try004
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try004 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try004"

#practice {
theorem transferStep_norm_le_one_try005 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  exact?
#print axioms transferStep_norm_le_one_try005
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try005 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try005"

#practice {
theorem transferStep_norm_le_one_try006 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  decide
#print axioms transferStep_norm_le_one_try006
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try006 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try006"

#practice {
theorem transferStep_norm_le_one_try007 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind
#print axioms transferStep_norm_le_one_try007
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try007 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try007"

#practice {
theorem transferStep_norm_le_one_try008 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
#print axioms transferStep_norm_le_one_try008
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try008 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try008"

#practice {
theorem transferStep_norm_le_one_try009 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds]
#print axioms transferStep_norm_le_one_try009
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try009 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try009"

#practice {
theorem transferStep_norm_le_one_try010 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds]
#print axioms transferStep_norm_le_one_try010
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try010 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try010"

#practice {
theorem transferStep_norm_le_one_try011 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos]
#print axioms transferStep_norm_le_one_try011
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try011 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try011"

#practice {
theorem transferStep_norm_le_one_try012 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [transferFloor_pos]
#print axioms transferStep_norm_le_one_try012
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try012 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try012"

#practice {
theorem transferStep_norm_le_one_try013 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [Real.norm_eq_abs]
#print axioms transferStep_norm_le_one_try013
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try013 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try013"

#practice {
theorem transferStep_norm_le_one_try014 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [Real.norm_eq_abs]
#print axioms transferStep_norm_le_one_try014
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try014 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try014"

#practice {
theorem transferStep_norm_le_one_try015 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try015
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try015 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try015"

#practice {
theorem transferStep_norm_le_one_try016 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try016
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try016 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try016"

#practice {
theorem transferStep_norm_le_one_try017 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [abs_of_nonneg]
#print axioms transferStep_norm_le_one_try017
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try017 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try017"

#practice {
theorem transferStep_norm_le_one_try018 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [abs_of_nonneg]
#print axioms transferStep_norm_le_one_try018
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try018 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try018"

#practice {
theorem transferStep_norm_le_one_try019 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [le_trans]
#print axioms transferStep_norm_le_one_try019
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try019 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try019"

#practice {
theorem transferStep_norm_le_one_try020 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [le_trans]
#print axioms transferStep_norm_le_one_try020
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try020 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try020"

#practice {
theorem transferStep_norm_le_one_try021 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [le_of_lt]
#print axioms transferStep_norm_le_one_try021
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try021 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try021"

#practice {
theorem transferStep_norm_le_one_try022 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [le_of_lt]
#print axioms transferStep_norm_le_one_try022
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try022 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try022"

#practice {
theorem transferStep_norm_le_one_try023 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, transferFloor_pos]
#print axioms transferStep_norm_le_one_try023
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try023 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try023"

#practice {
theorem transferStep_norm_le_one_try024 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, transferFloor_pos]
#print axioms transferStep_norm_le_one_try024
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try024 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try024"

#practice {
theorem transferStep_norm_le_one_try025 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, Real.norm_eq_abs]
#print axioms transferStep_norm_le_one_try025
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try025 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try025"

#practice {
theorem transferStep_norm_le_one_try026 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, Real.norm_eq_abs]
#print axioms transferStep_norm_le_one_try026
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try026 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try026"

#practice {
theorem transferStep_norm_le_one_try027 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try027
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try027 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try027"

#practice {
theorem transferStep_norm_le_one_try028 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try028
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try028 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try028"

#practice {
theorem transferStep_norm_le_one_try029 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try029
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try029 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try029"

#practice {
theorem transferStep_norm_le_one_try030 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try030
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try030 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try030"

#practice {
theorem transferStep_norm_le_one_try031 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, le_trans]
#print axioms transferStep_norm_le_one_try031
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try031 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try031"

#practice {
theorem transferStep_norm_le_one_try032 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, le_trans]
#print axioms transferStep_norm_le_one_try032
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try032 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try032"

#practice {
theorem transferStep_norm_le_one_try033 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, le_of_lt]
#print axioms transferStep_norm_le_one_try033
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try033 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try033"

#practice {
theorem transferStep_norm_le_one_try034 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, le_of_lt]
#print axioms transferStep_norm_le_one_try034
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try034 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try034"

#practice {
theorem transferStep_norm_le_one_try035 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos, Real.norm_eq_abs]
#print axioms transferStep_norm_le_one_try035
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try035 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try035"

#practice {
theorem transferStep_norm_le_one_try036 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [transferFloor_pos, Real.norm_eq_abs]
#print axioms transferStep_norm_le_one_try036
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try036 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try036"

#practice {
theorem transferStep_norm_le_one_try037 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try037
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try037 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try037"

#practice {
theorem transferStep_norm_le_one_try038 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [transferFloor_pos, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try038
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try038 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try038"

#practice {
theorem transferStep_norm_le_one_try039 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try039
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try039 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try039"

#practice {
theorem transferStep_norm_le_one_try040 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [transferFloor_pos, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try040
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try040 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try040"

#practice {
theorem transferStep_norm_le_one_try041 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos, le_trans]
#print axioms transferStep_norm_le_one_try041
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try041 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try041"

#practice {
theorem transferStep_norm_le_one_try042 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [transferFloor_pos, le_trans]
#print axioms transferStep_norm_le_one_try042
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try042 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try042"

#practice {
theorem transferStep_norm_le_one_try043 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos, le_of_lt]
#print axioms transferStep_norm_le_one_try043
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try043 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try043"

#practice {
theorem transferStep_norm_le_one_try044 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [transferFloor_pos, le_of_lt]
#print axioms transferStep_norm_le_one_try044
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try044 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try044"

#practice {
theorem transferStep_norm_le_one_try045 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [Real.norm_eq_abs, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try045
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try045 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try045"

#practice {
theorem transferStep_norm_le_one_try046 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [Real.norm_eq_abs, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try046
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try046 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try046"

#practice {
theorem transferStep_norm_le_one_try047 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [Real.norm_eq_abs, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try047
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try047 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try047"

#practice {
theorem transferStep_norm_le_one_try048 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [Real.norm_eq_abs, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try048
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try048 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try048"

#practice {
theorem transferStep_norm_le_one_try049 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [Real.norm_eq_abs, le_trans]
#print axioms transferStep_norm_le_one_try049
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try049 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try049"

#practice {
theorem transferStep_norm_le_one_try050 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [Real.norm_eq_abs, le_trans]
#print axioms transferStep_norm_le_one_try050
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try050 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try050"

#practice {
theorem transferStep_norm_le_one_try051 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [Real.norm_eq_abs, le_of_lt]
#print axioms transferStep_norm_le_one_try051
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try051 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try051"

#practice {
theorem transferStep_norm_le_one_try052 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [Real.norm_eq_abs, le_of_lt]
#print axioms transferStep_norm_le_one_try052
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try052 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try052"

#practice {
theorem transferStep_norm_le_one_try053 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [Real.norm_of_nonneg, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try053
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try053 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try053"

#practice {
theorem transferStep_norm_le_one_try054 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [Real.norm_of_nonneg, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try054
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try054 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try054"

#practice {
theorem transferStep_norm_le_one_try055 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [Real.norm_of_nonneg, le_trans]
#print axioms transferStep_norm_le_one_try055
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try055 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try055"

#practice {
theorem transferStep_norm_le_one_try056 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [Real.norm_of_nonneg, le_trans]
#print axioms transferStep_norm_le_one_try056
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try056 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try056"

#practice {
theorem transferStep_norm_le_one_try057 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [Real.norm_of_nonneg, le_of_lt]
#print axioms transferStep_norm_le_one_try057
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try057 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try057"

#practice {
theorem transferStep_norm_le_one_try058 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [Real.norm_of_nonneg, le_of_lt]
#print axioms transferStep_norm_le_one_try058
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try058 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try058"

#practice {
theorem transferStep_norm_le_one_try059 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [abs_of_nonneg, le_trans]
#print axioms transferStep_norm_le_one_try059
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try059 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try059"

#practice {
theorem transferStep_norm_le_one_try060 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [abs_of_nonneg, le_trans]
#print axioms transferStep_norm_le_one_try060
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try060 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try060"

#practice {
theorem transferStep_norm_le_one_try061 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [abs_of_nonneg, le_of_lt]
#print axioms transferStep_norm_le_one_try061
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try061 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try061"

#practice {
theorem transferStep_norm_le_one_try062 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [abs_of_nonneg, le_of_lt]
#print axioms transferStep_norm_le_one_try062
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try062 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try062"

#practice {
theorem transferStep_norm_le_one_try063 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [le_trans, le_of_lt]
#print axioms transferStep_norm_le_one_try063
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try063 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try063"

#practice {
theorem transferStep_norm_le_one_try064 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [le_trans, le_of_lt]
#print axioms transferStep_norm_le_one_try064
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try064 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try064"

#practice {
theorem transferStep_norm_le_one_try065 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, transferFloor_pos, Real.norm_eq_abs]
#print axioms transferStep_norm_le_one_try065
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try065 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try065"

#practice {
theorem transferStep_norm_le_one_try066 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, transferFloor_pos, Real.norm_eq_abs]
#print axioms transferStep_norm_le_one_try066
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try066 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try066"

#practice {
theorem transferStep_norm_le_one_try067 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, transferFloor_pos, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try067
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try067 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try067"

#practice {
theorem transferStep_norm_le_one_try068 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, transferFloor_pos, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try068
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try068 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try068"

#practice {
theorem transferStep_norm_le_one_try069 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, transferFloor_pos, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try069
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try069 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try069"

#practice {
theorem transferStep_norm_le_one_try070 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, transferFloor_pos, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try070
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try070 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try070"

#practice {
theorem transferStep_norm_le_one_try071 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, transferFloor_pos, le_trans]
#print axioms transferStep_norm_le_one_try071
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try071 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try071"

#practice {
theorem transferStep_norm_le_one_try072 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, transferFloor_pos, le_trans]
#print axioms transferStep_norm_le_one_try072
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try072 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try072"

#practice {
theorem transferStep_norm_le_one_try073 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, transferFloor_pos, le_of_lt]
#print axioms transferStep_norm_le_one_try073
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try073 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try073"

#practice {
theorem transferStep_norm_le_one_try074 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, transferFloor_pos, le_of_lt]
#print axioms transferStep_norm_le_one_try074
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try074 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try074"

#practice {
theorem transferStep_norm_le_one_try075 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, Real.norm_eq_abs, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try075
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try075 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try075"

#practice {
theorem transferStep_norm_le_one_try076 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, Real.norm_eq_abs, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try076
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try076 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try076"

#practice {
theorem transferStep_norm_le_one_try077 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, Real.norm_eq_abs, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try077
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try077 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try077"

#practice {
theorem transferStep_norm_le_one_try078 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, Real.norm_eq_abs, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try078
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try078 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try078"

#practice {
theorem transferStep_norm_le_one_try079 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, Real.norm_eq_abs, le_trans]
#print axioms transferStep_norm_le_one_try079
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try079 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try079"

#practice {
theorem transferStep_norm_le_one_try080 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, Real.norm_eq_abs, le_trans]
#print axioms transferStep_norm_le_one_try080
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try080 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try080"

#practice {
theorem transferStep_norm_le_one_try081 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, Real.norm_eq_abs, le_of_lt]
#print axioms transferStep_norm_le_one_try081
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try081 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try081"

#practice {
theorem transferStep_norm_le_one_try082 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, Real.norm_eq_abs, le_of_lt]
#print axioms transferStep_norm_le_one_try082
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try082 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try082"

#practice {
theorem transferStep_norm_le_one_try083 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, Real.norm_of_nonneg, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try083
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try083 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try083"

#practice {
theorem transferStep_norm_le_one_try084 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, Real.norm_of_nonneg, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try084
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try084 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try084"

#practice {
theorem transferStep_norm_le_one_try085 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, Real.norm_of_nonneg, le_trans]
#print axioms transferStep_norm_le_one_try085
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try085 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try085"

#practice {
theorem transferStep_norm_le_one_try086 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, Real.norm_of_nonneg, le_trans]
#print axioms transferStep_norm_le_one_try086
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try086 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try086"

#practice {
theorem transferStep_norm_le_one_try087 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, Real.norm_of_nonneg, le_of_lt]
#print axioms transferStep_norm_le_one_try087
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try087 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try087"

#practice {
theorem transferStep_norm_le_one_try088 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, Real.norm_of_nonneg, le_of_lt]
#print axioms transferStep_norm_le_one_try088
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try088 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try088"

#practice {
theorem transferStep_norm_le_one_try089 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, abs_of_nonneg, le_trans]
#print axioms transferStep_norm_le_one_try089
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try089 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try089"

#practice {
theorem transferStep_norm_le_one_try090 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, abs_of_nonneg, le_trans]
#print axioms transferStep_norm_le_one_try090
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try090 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try090"

#practice {
theorem transferStep_norm_le_one_try091 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, abs_of_nonneg, le_of_lt]
#print axioms transferStep_norm_le_one_try091
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try091 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try091"

#practice {
theorem transferStep_norm_le_one_try092 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, abs_of_nonneg, le_of_lt]
#print axioms transferStep_norm_le_one_try092
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try092 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try092"

#practice {
theorem transferStep_norm_le_one_try093 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, le_trans, le_of_lt]
#print axioms transferStep_norm_le_one_try093
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try093 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try093"

#practice {
theorem transferStep_norm_le_one_try094 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, le_trans, le_of_lt]
#print axioms transferStep_norm_le_one_try094
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try094 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try094"

#practice {
theorem transferStep_norm_le_one_try095 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos, Real.norm_eq_abs, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try095
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try095 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try095"

#practice {
theorem transferStep_norm_le_one_try096 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [transferFloor_pos, Real.norm_eq_abs, Real.norm_of_nonneg]
#print axioms transferStep_norm_le_one_try096
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try096 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try096"

#practice {
theorem transferStep_norm_le_one_try097 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos, Real.norm_eq_abs, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try097
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try097 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try097"

#practice {
theorem transferStep_norm_le_one_try098 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [transferFloor_pos, Real.norm_eq_abs, abs_of_nonneg]
#print axioms transferStep_norm_le_one_try098
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try098 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try098"

#practice {
theorem transferStep_norm_le_one_try099 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos, Real.norm_eq_abs, le_trans]
#print axioms transferStep_norm_le_one_try099
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_norm_le_one_try099 then throwError "LEAF ISOLATION FAIL transferStep_norm_le_one_try099"

#practice {
theorem transferStep_parameter_continuous_try000 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk_left, Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try000
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try000 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try000"

#practice {
theorem transferStep_parameter_continuous_try001 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk_left, Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try001
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try001 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try001"

#practice {
theorem transferStep_parameter_continuous_try002 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  decide
#print axioms transferStep_parameter_continuous_try002
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try002 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try002"

#practice {
theorem transferStep_parameter_continuous_try003 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  intros; omega
#print axioms transferStep_parameter_continuous_try003
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try003 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try003"

#practice {
theorem transferStep_parameter_continuous_try004 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  rfl
#print axioms transferStep_parameter_continuous_try004
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try004 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try004"

#practice {
theorem transferStep_parameter_continuous_try005 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp_all; omega
#print axioms transferStep_parameter_continuous_try005
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try005 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try005"

#practice {
theorem transferStep_parameter_continuous_try006 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  exact?
#print axioms transferStep_parameter_continuous_try006
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try006 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try006"

#practice {
theorem transferStep_parameter_continuous_try007 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind
#print axioms transferStep_parameter_continuous_try007
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try007 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try007"

#practice {
theorem transferStep_parameter_continuous_try008 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp
#print axioms transferStep_parameter_continuous_try008
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try008 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try008"

#practice {
theorem transferStep_parameter_continuous_try009 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp']
#print axioms transferStep_parameter_continuous_try009
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try009 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try009"

#practice {
theorem transferStep_parameter_continuous_try010 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous]
#print axioms transferStep_parameter_continuous_try010
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try010 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try010"

#practice {
theorem transferStep_parameter_continuous_try011 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk_left]
#print axioms transferStep_parameter_continuous_try011
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try011 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try011"

#practice {
theorem transferStep_parameter_continuous_try012 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp']
#print axioms transferStep_parameter_continuous_try012
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try012 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try012"

#practice {
theorem transferStep_parameter_continuous_try013 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try013
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try013 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try013"

#practice {
theorem transferStep_parameter_continuous_try014 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk_left]
#print axioms transferStep_parameter_continuous_try014
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try014 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try014"

#practice {
theorem transferStep_parameter_continuous_try015 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [continuous_id]
#print axioms transferStep_parameter_continuous_try015
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try015 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try015"

#practice {
theorem transferStep_parameter_continuous_try016 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try016
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try016 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try016"

#practice {
theorem transferStep_parameter_continuous_try017 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [continuous_const]
#print axioms transferStep_parameter_continuous_try017
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try017 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try017"

#practice {
theorem transferStep_parameter_continuous_try018 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [continuous_id]
#print axioms transferStep_parameter_continuous_try018
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try018 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try018"

#practice {
theorem transferStep_parameter_continuous_try019 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk_left]
#print axioms transferStep_parameter_continuous_try019
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try019 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try019"

#practice {
theorem transferStep_parameter_continuous_try020 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [continuous_const]
#print axioms transferStep_parameter_continuous_try020
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try020 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try020"

#practice {
theorem transferStep_parameter_continuous_try021 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try021
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try021 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try021"

#practice {
theorem transferStep_parameter_continuous_try022 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp']
#print axioms transferStep_parameter_continuous_try022
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try022 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try022"

#practice {
theorem transferStep_parameter_continuous_try023 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', continuous_id]
#print axioms transferStep_parameter_continuous_try023
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try023 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try023"

#practice {
theorem transferStep_parameter_continuous_try024 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk_left]
#print axioms transferStep_parameter_continuous_try024
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try024 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try024"

#practice {
theorem transferStep_parameter_continuous_try025 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', continuous_const]
#print axioms transferStep_parameter_continuous_try025
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try025 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try025"

#practice {
theorem transferStep_parameter_continuous_try026 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try026
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try026 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try026"

#practice {
theorem transferStep_parameter_continuous_try027 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk_left, Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try027
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try027 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try027"

#practice {
theorem transferStep_parameter_continuous_try028 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, continuous_id]
#print axioms transferStep_parameter_continuous_try028
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try028 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try028"

#practice {
theorem transferStep_parameter_continuous_try029 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk_left, continuous_id]
#print axioms transferStep_parameter_continuous_try029
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try029 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try029"

#practice {
theorem transferStep_parameter_continuous_try030 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, continuous_const]
#print axioms transferStep_parameter_continuous_try030
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try030 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try030"

#practice {
theorem transferStep_parameter_continuous_try031 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk_left, continuous_const]
#print axioms transferStep_parameter_continuous_try031
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try031 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try031"

#practice {
theorem transferStep_parameter_continuous_try032 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk_left]
#print axioms transferStep_parameter_continuous_try032
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try032 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try032"

#practice {
theorem transferStep_parameter_continuous_try033 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try033
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try033 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try033"

#practice {
theorem transferStep_parameter_continuous_try034 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try034
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try034 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try034"

#practice {
theorem transferStep_parameter_continuous_try035 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try035
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try035 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try035"

#practice {
theorem transferStep_parameter_continuous_try036 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', continuous_id]
#print axioms transferStep_parameter_continuous_try036
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try036 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try036"

#practice {
theorem transferStep_parameter_continuous_try037 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try037
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try037 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try037"

#practice {
theorem transferStep_parameter_continuous_try038 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', continuous_const]
#print axioms transferStep_parameter_continuous_try038
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try038 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try038"

#practice {
theorem transferStep_parameter_continuous_try039 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk_left, Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try039
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try039 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try039"

#practice {
theorem transferStep_parameter_continuous_try040 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk_left, Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try040
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try040 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try040"

#practice {
theorem transferStep_parameter_continuous_try041 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk_left, continuous_id]
#print axioms transferStep_parameter_continuous_try041
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try041 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try041"

#practice {
theorem transferStep_parameter_continuous_try042 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk_left, continuous_id]
#print axioms transferStep_parameter_continuous_try042
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try042 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try042"

#practice {
theorem transferStep_parameter_continuous_try043 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk_left, continuous_const]
#print axioms transferStep_parameter_continuous_try043
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try043 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try043"

#practice {
theorem transferStep_parameter_continuous_try044 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk_left, continuous_const]
#print axioms transferStep_parameter_continuous_try044
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try044 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try044"

#practice {
theorem transferStep_parameter_continuous_try045 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try045
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try045 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try045"

#practice {
theorem transferStep_parameter_continuous_try046 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try046
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try046 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try046"

#practice {
theorem transferStep_parameter_continuous_try047 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try047
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try047 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try047"

#practice {
theorem transferStep_parameter_continuous_try048 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try048
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try048 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try048"

#practice {
theorem transferStep_parameter_continuous_try049 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try049
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try049 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try049"

#practice {
theorem transferStep_parameter_continuous_try050 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try050
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try050 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try050"

#practice {
theorem transferStep_parameter_continuous_try051 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk_left, Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try051
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try051 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try051"

#practice {
theorem transferStep_parameter_continuous_try052 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk_left]
#print axioms transferStep_parameter_continuous_try052
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try052 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try052"

#practice {
theorem transferStep_parameter_continuous_try053 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk_left, Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try053
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try053 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try053"

#practice {
theorem transferStep_parameter_continuous_try054 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try054
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try054 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try054"

#practice {
theorem transferStep_parameter_continuous_try055 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk_left, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try055
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try055 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try055"

#practice {
theorem transferStep_parameter_continuous_try056 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', continuous_id]
#print axioms transferStep_parameter_continuous_try056
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try056 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try056"

#practice {
theorem transferStep_parameter_continuous_try057 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try057
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try057 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try057"

#practice {
theorem transferStep_parameter_continuous_try058 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', continuous_const]
#print axioms transferStep_parameter_continuous_try058
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try058 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try058"

#practice {
theorem transferStep_parameter_continuous_try059 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk_left, Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try059
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try059 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try059"

#practice {
theorem transferStep_parameter_continuous_try060 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk_left, Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try060
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try060 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try060"

#practice {
theorem transferStep_parameter_continuous_try061 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk_left, Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try061
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try061 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try061"

#practice {
theorem transferStep_parameter_continuous_try062 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk_left, continuous_id]
#print axioms transferStep_parameter_continuous_try062
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try062 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try062"

#practice {
theorem transferStep_parameter_continuous_try063 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk_left, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try063
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try063 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try063"

#practice {
theorem transferStep_parameter_continuous_try064 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk_left, continuous_const]
#print axioms transferStep_parameter_continuous_try064
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try064 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try064"

#practice {
theorem transferStep_parameter_continuous_try065 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp', Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try065
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try065 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try065"

#practice {
theorem transferStep_parameter_continuous_try066 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try066
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try066 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try066"

#practice {
theorem transferStep_parameter_continuous_try067 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.prodMk_left, Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try067
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try067 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try067"

#practice {
theorem transferStep_parameter_continuous_try068 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try068
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try068 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try068"

#practice {
theorem transferStep_parameter_continuous_try069 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try069
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try069 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try069"

#practice {
theorem transferStep_parameter_continuous_try070 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk_left, Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try070
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try070 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try070"

#practice {
theorem transferStep_parameter_continuous_try071 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk_left, continuous_id]
#print axioms transferStep_parameter_continuous_try071
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try071 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try071"

#practice {
theorem transferStep_parameter_continuous_try072 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk_left, continuous_const]
#print axioms transferStep_parameter_continuous_try072
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try072 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try072"

#practice {
theorem transferStep_parameter_continuous_try073 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try073
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try073 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try073"

#practice {
theorem transferStep_parameter_continuous_try074 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try074
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try074 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try074"

#practice {
theorem transferStep_parameter_continuous_try075 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try075
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try075 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try075"

#practice {
theorem transferStep_parameter_continuous_try076 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk_left, Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try076
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try076 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try076"

#practice {
theorem transferStep_parameter_continuous_try077 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk_left, Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try077
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try077 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try077"

#practice {
theorem transferStep_parameter_continuous_try078 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk_left, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try078
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try078 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try078"

#practice {
theorem transferStep_parameter_continuous_try079 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try079
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try079 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try079"

#practice {
theorem transferStep_parameter_continuous_try080 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk_left, Continuous.prodMk]
#print axioms transferStep_parameter_continuous_try080
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try080 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try080"

#practice {
theorem transferStep_parameter_continuous_try081 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk_left, continuous_id]
#print axioms transferStep_parameter_continuous_try081
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try081 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try081"

#practice {
theorem transferStep_parameter_continuous_try082 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk_left, continuous_const]
#print axioms transferStep_parameter_continuous_try082
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try082 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try082"

#practice {
theorem transferStep_parameter_continuous_try083 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try083
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try083 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try083"

#practice {
theorem transferStep_parameter_continuous_try084 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try084
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try084 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try084"

#practice {
theorem transferStep_parameter_continuous_try085 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try085
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try085 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try085"

#practice {
theorem transferStep_parameter_continuous_try086 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk_left, Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try086
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try086 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try086"

#practice {
theorem transferStep_parameter_continuous_try087 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk_left, Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try087
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try087 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try087"

#practice {
theorem transferStep_parameter_continuous_try088 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk_left, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try088
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try088 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try088"

#practice {
theorem transferStep_parameter_continuous_try089 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try089
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try089 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try089"

#practice {
theorem transferStep_parameter_continuous_try090 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk_left, Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try090
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try090 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try090"

#practice {
theorem transferStep_parameter_continuous_try091 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk_left, Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try091
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try091 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try091"

#practice {
theorem transferStep_parameter_continuous_try092 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk_left, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try092
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try092 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try092"

#practice {
theorem transferStep_parameter_continuous_try093 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp', Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try093
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try093 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try093"

#practice {
theorem transferStep_parameter_continuous_try094 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.prodMk_left, Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try094
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try094 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try094"

#practice {
theorem transferStep_parameter_continuous_try095 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk_left, Continuous.prodMk, continuous_id]
#print axioms transferStep_parameter_continuous_try095
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try095 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try095"

#practice {
theorem transferStep_parameter_continuous_try096 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk_left, Continuous.prodMk, continuous_const]
#print axioms transferStep_parameter_continuous_try096
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try096 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try096"

#practice {
theorem transferStep_parameter_continuous_try097 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk_left, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try097
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try097 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try097"

#practice {
theorem transferStep_parameter_continuous_try098 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp', Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try098
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try098 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try098"

#practice {
theorem transferStep_parameter_continuous_try099 (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.prodMk_left, Continuous.prodMk, continuous_id, continuous_const]
#print axioms transferStep_parameter_continuous_try099
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_parameter_continuous_try099 then throwError "LEAF ISOLATION FAIL transferStep_parameter_continuous_try099"

end
end AxiomWilsonStationaryCandidate
