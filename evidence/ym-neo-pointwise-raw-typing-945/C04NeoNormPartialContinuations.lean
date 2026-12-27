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
theorem transferStep_aeNorm_le_one_partial000 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  grind [stepWeight_bounds, transferFloor_pos]
#print axioms transferStep_aeNorm_le_one_partial000
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial000 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial000"

#practice {
theorem transferStep_aeNorm_le_one_partial001 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  grind [stepWeight_bounds, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_partial001
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial001 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial001"

#practice {
theorem transferStep_aeNorm_le_one_partial002 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  grind [transferFloor_pos, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_partial002
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial002 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial002"

#practice {
theorem transferStep_aeNorm_le_one_partial003 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  grind [stepWeight_bounds]
#print axioms transferStep_aeNorm_le_one_partial003
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial003 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial003"

#practice {
theorem transferStep_aeNorm_le_one_partial004 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  grind [transferFloor_pos]
#print axioms transferStep_aeNorm_le_one_partial004
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial004 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial004"

#practice {
theorem transferStep_aeNorm_le_one_partial005 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  grind [Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_partial005
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial005 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial005"

#practice {
theorem transferStep_aeNorm_le_one_partial006 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  grind
#print axioms transferStep_aeNorm_le_one_partial006
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial006 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial006"

#practice {
theorem transferStep_aeNorm_le_one_partial007 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  simp [stepWeight_bounds, transferFloor_pos, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_partial007
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial007 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial007"

#practice {
theorem transferStep_aeNorm_le_one_partial008 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  simp [stepWeight_bounds, transferFloor_pos]
#print axioms transferStep_aeNorm_le_one_partial008
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial008 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial008"

#practice {
theorem transferStep_aeNorm_le_one_partial009 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  simp [stepWeight_bounds, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_partial009
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial009 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial009"

#practice {
theorem transferStep_aeNorm_le_one_partial010 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  simp [transferFloor_pos, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_partial010
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial010 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial010"

#practice {
theorem transferStep_aeNorm_le_one_partial011 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  simp [stepWeight_bounds]
#print axioms transferStep_aeNorm_le_one_partial011
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial011 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial011"

#practice {
theorem transferStep_aeNorm_le_one_partial012 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  simp [transferFloor_pos]
#print axioms transferStep_aeNorm_le_one_partial012
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial012 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial012"

#practice {
theorem transferStep_aeNorm_le_one_partial013 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  simp [Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_partial013
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial013 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial013"

#practice {
theorem transferStep_aeNorm_le_one_partial014 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  simp
#print axioms transferStep_aeNorm_le_one_partial014
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial014 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial014"

#practice {
theorem transferStep_aeNorm_le_one_partial015 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  decide
#print axioms transferStep_aeNorm_le_one_partial015
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial015 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial015"

#practice {
theorem transferStep_aeNorm_le_one_partial016 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  rfl
#print axioms transferStep_aeNorm_le_one_partial016
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial016 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial016"

#practice {
theorem transferStep_aeNorm_le_one_partial017 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  intros; omega
#print axioms transferStep_aeNorm_le_one_partial017
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial017 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial017"

#practice {
theorem transferStep_aeNorm_le_one_partial018 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  simp_all; omega
#print axioms transferStep_aeNorm_le_one_partial018
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial018 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial018"

#practice {
theorem transferStep_aeNorm_le_one_partial019 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  exact?
#print axioms transferStep_aeNorm_le_one_partial019
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_partial019 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_partial019"

end
end AxiomWilsonStationaryCandidate
