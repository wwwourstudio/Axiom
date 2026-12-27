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
theorem transferStep_aestronglyMeasurable_try000 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  grind [stepWeight_section_continuous, Integrable.aestronglyMeasurable]
#print axioms transferStep_aestronglyMeasurable_try000
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try000 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try000"

#practice {
theorem transferStep_aestronglyMeasurable_try001 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  grind [stepWeight_section_continuous]
#print axioms transferStep_aestronglyMeasurable_try001
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try001 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try001"

#practice {
theorem transferStep_aestronglyMeasurable_try002 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  grind [Integrable.aestronglyMeasurable]
#print axioms transferStep_aestronglyMeasurable_try002
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try002 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try002"

#practice {
theorem transferStep_aestronglyMeasurable_try003 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  grind
#print axioms transferStep_aestronglyMeasurable_try003
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try003 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try003"

#practice {
theorem transferStep_aestronglyMeasurable_try004 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  simp [stepWeight_integrable, stepWeight_section_continuous, Integrable.aestronglyMeasurable]
#print axioms transferStep_aestronglyMeasurable_try004
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try004 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try004"

#practice {
theorem transferStep_aestronglyMeasurable_try005 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  simp [stepWeight_integrable, stepWeight_section_continuous]
#print axioms transferStep_aestronglyMeasurable_try005
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try005 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try005"

#practice {
theorem transferStep_aestronglyMeasurable_try006 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  simp [stepWeight_integrable, Integrable.aestronglyMeasurable]
#print axioms transferStep_aestronglyMeasurable_try006
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try006 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try006"

#practice {
theorem transferStep_aestronglyMeasurable_try007 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  simp [stepWeight_section_continuous, Integrable.aestronglyMeasurable]
#print axioms transferStep_aestronglyMeasurable_try007
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try007 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try007"

#practice {
theorem transferStep_aestronglyMeasurable_try008 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  simp [stepWeight_integrable]
#print axioms transferStep_aestronglyMeasurable_try008
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try008 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try008"

#practice {
theorem transferStep_aestronglyMeasurable_try009 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  simp [stepWeight_section_continuous]
#print axioms transferStep_aestronglyMeasurable_try009
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try009 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try009"

#practice {
theorem transferStep_aestronglyMeasurable_try010 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  simp [Integrable.aestronglyMeasurable]
#print axioms transferStep_aestronglyMeasurable_try010
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try010 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try010"

#practice {
theorem transferStep_aestronglyMeasurable_try011 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  simp
#print axioms transferStep_aestronglyMeasurable_try011
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try011 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try011"

#practice {
theorem transferStep_aestronglyMeasurable_try012 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  rfl
#print axioms transferStep_aestronglyMeasurable_try012
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try012 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try012"

#practice {
theorem transferStep_aestronglyMeasurable_try013 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  decide
#print axioms transferStep_aestronglyMeasurable_try013
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try013 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try013"

#practice {
theorem transferStep_aestronglyMeasurable_try014 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  simp_all; omega
#print axioms transferStep_aestronglyMeasurable_try014
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try014 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try014"

#practice {
theorem transferStep_aestronglyMeasurable_try015 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  intros; omega
#print axioms transferStep_aestronglyMeasurable_try015
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try015 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try015"

#practice {
theorem transferStep_aestronglyMeasurable_try016 (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  exact?
#print axioms transferStep_aestronglyMeasurable_try016
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable_try016 then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable_try016"

#practice {
theorem transferStep_aeNorm_le_one_try000 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, transferFloor_pos]
#print axioms transferStep_aeNorm_le_one_try000
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try000 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try000"

#practice {
theorem transferStep_aeNorm_le_one_try001 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_try001
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try001 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try001"

#practice {
theorem transferStep_aeNorm_le_one_try002 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_try002
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try002 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try002"

#practice {
theorem transferStep_aeNorm_le_one_try003 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds]
#print axioms transferStep_aeNorm_le_one_try003
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try003 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try003"

#practice {
theorem transferStep_aeNorm_le_one_try004 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [transferFloor_pos]
#print axioms transferStep_aeNorm_le_one_try004
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try004 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try004"

#practice {
theorem transferStep_aeNorm_le_one_try005 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_try005
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try005 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try005"

#practice {
theorem transferStep_aeNorm_le_one_try006 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind
#print axioms transferStep_aeNorm_le_one_try006
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try006 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try006"

#practice {
theorem transferStep_aeNorm_le_one_try007 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, transferFloor_pos, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_try007
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try007 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try007"

#practice {
theorem transferStep_aeNorm_le_one_try008 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, transferFloor_pos]
#print axioms transferStep_aeNorm_le_one_try008
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try008 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try008"

#practice {
theorem transferStep_aeNorm_le_one_try009 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_try009
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try009 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try009"

#practice {
theorem transferStep_aeNorm_le_one_try010 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [transferFloor_pos, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_try010
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try010 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try010"

#practice {
theorem transferStep_aeNorm_le_one_try011 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [stepWeight_bounds]
#print axioms transferStep_aeNorm_le_one_try011
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try011 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try011"

#practice {
theorem transferStep_aeNorm_le_one_try012 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [transferFloor_pos]
#print axioms transferStep_aeNorm_le_one_try012
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try012 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try012"

#practice {
theorem transferStep_aeNorm_le_one_try013 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp [Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one_try013
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try013 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try013"

#practice {
theorem transferStep_aeNorm_le_one_try014 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
#print axioms transferStep_aeNorm_le_one_try014
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try014 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try014"

#practice {
theorem transferStep_aeNorm_le_one_try015 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  exact?
#print axioms transferStep_aeNorm_le_one_try015
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try015 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try015"

#practice {
theorem transferStep_aeNorm_le_one_try016 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  decide
#print axioms transferStep_aeNorm_le_one_try016
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try016 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try016"

#practice {
theorem transferStep_aeNorm_le_one_try017 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  intros; omega
#print axioms transferStep_aeNorm_le_one_try017
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try017 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try017"

#practice {
theorem transferStep_aeNorm_le_one_try018 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp_all; omega
#print axioms transferStep_aeNorm_le_one_try018
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try018 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try018"

#practice {
theorem transferStep_aeNorm_le_one_try019 (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  rfl
#print axioms transferStep_aeNorm_le_one_try019
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one_try019 then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one_try019"

#practice {
theorem transferStep_bound_integrable_try000 (k : Fin 3 → Nat) : Integrable (fun _ : TemporalSlice k => (1 : ℝ)) (temporalHaar k) := by
  grind
#print axioms transferStep_bound_integrable_try000
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_bound_integrable_try000 then throwError "LEAF ISOLATION FAIL transferStep_bound_integrable_try000"

#practice {
theorem transferStep_bound_integrable_try001 (k : Fin 3 → Nat) : Integrable (fun _ : TemporalSlice k => (1 : ℝ)) (temporalHaar k) := by
  exact?
#print axioms transferStep_bound_integrable_try001
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_bound_integrable_try001 then throwError "LEAF ISOLATION FAIL transferStep_bound_integrable_try001"

#practice {
theorem transferStep_bound_integrable_try002 (k : Fin 3 → Nat) : Integrable (fun _ : TemporalSlice k => (1 : ℝ)) (temporalHaar k) := by
  simp [integrable_const]
#print axioms transferStep_bound_integrable_try002
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_bound_integrable_try002 then throwError "LEAF ISOLATION FAIL transferStep_bound_integrable_try002"

#practice {
theorem transferStep_bound_integrable_try003 (k : Fin 3 → Nat) : Integrable (fun _ : TemporalSlice k => (1 : ℝ)) (temporalHaar k) := by
  simp
#print axioms transferStep_bound_integrable_try003
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_bound_integrable_try003 then throwError "LEAF ISOLATION FAIL transferStep_bound_integrable_try003"

#practice {
theorem transferStep_bound_integrable_try004 (k : Fin 3 → Nat) : Integrable (fun _ : TemporalSlice k => (1 : ℝ)) (temporalHaar k) := by
  simp_all; omega
#print axioms transferStep_bound_integrable_try004
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_bound_integrable_try004 then throwError "LEAF ISOLATION FAIL transferStep_bound_integrable_try004"

#practice {
theorem transferStep_bound_integrable_try005 (k : Fin 3 → Nat) : Integrable (fun _ : TemporalSlice k => (1 : ℝ)) (temporalHaar k) := by
  intros; omega
#print axioms transferStep_bound_integrable_try005
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_bound_integrable_try005 then throwError "LEAF ISOLATION FAIL transferStep_bound_integrable_try005"

#practice {
theorem transferStep_bound_integrable_try006 (k : Fin 3 → Nat) : Integrable (fun _ : TemporalSlice k => (1 : ℝ)) (temporalHaar k) := by
  rfl
#print axioms transferStep_bound_integrable_try006
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_bound_integrable_try006 then throwError "LEAF ISOLATION FAIL transferStep_bound_integrable_try006"

#practice {
theorem transferStep_bound_integrable_try007 (k : Fin 3 → Nat) : Integrable (fun _ : TemporalSlice k => (1 : ℝ)) (temporalHaar k) := by
  decide
#print axioms transferStep_bound_integrable_try007
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_bound_integrable_try007 then throwError "LEAF ISOLATION FAIL transferStep_bound_integrable_try007"

#practice {
theorem transferStep_aeContinuous_try000 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Filter.Eventually.of_forall]
#print axioms transferStep_aeContinuous_try000
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try000 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try000"

#practice {
theorem transferStep_aeContinuous_try001 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Continuous.comp]
#print axioms transferStep_aeContinuous_try001
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try001 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try001"

#practice {
theorem transferStep_aeContinuous_try002 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind
#print axioms transferStep_aeContinuous_try002
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try002 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try002"

#practice {
theorem transferStep_aeContinuous_try003 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Filter.Eventually.of_forall, Continuous.comp]
#print axioms transferStep_aeContinuous_try003
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try003 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try003"

#practice {
theorem transferStep_aeContinuous_try004 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Filter.Eventually.of_forall]
#print axioms transferStep_aeContinuous_try004
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try004 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try004"

#practice {
theorem transferStep_aeContinuous_try005 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous, Continuous.comp]
#print axioms transferStep_aeContinuous_try005
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try005 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try005"

#practice {
theorem transferStep_aeContinuous_try006 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Filter.Eventually.of_forall, Continuous.comp]
#print axioms transferStep_aeContinuous_try006
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try006 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try006"

#practice {
theorem transferStep_aeContinuous_try007 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [stepWeight_continuous]
#print axioms transferStep_aeContinuous_try007
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try007 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try007"

#practice {
theorem transferStep_aeContinuous_try008 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Filter.Eventually.of_forall]
#print axioms transferStep_aeContinuous_try008
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try008 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try008"

#practice {
theorem transferStep_aeContinuous_try009 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp [Continuous.comp]
#print axioms transferStep_aeContinuous_try009
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try009 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try009"

#practice {
theorem transferStep_aeContinuous_try010 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp
#print axioms transferStep_aeContinuous_try010
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try010 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try010"

#practice {
theorem transferStep_aeContinuous_try011 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  decide
#print axioms transferStep_aeContinuous_try011
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try011 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try011"

#practice {
theorem transferStep_aeContinuous_try012 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  intros; omega
#print axioms transferStep_aeContinuous_try012
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try012 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try012"

#practice {
theorem transferStep_aeContinuous_try013 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  rfl
#print axioms transferStep_aeContinuous_try013
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try013 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try013"

#practice {
theorem transferStep_aeContinuous_try014 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  simp_all; omega
#print axioms transferStep_aeContinuous_try014
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try014 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try014"

#practice {
theorem transferStep_aeContinuous_try015 (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  exact?
#print axioms transferStep_aeContinuous_try015
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous_try015 then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous_try015"

end
end AxiomWilsonStationaryCandidate
