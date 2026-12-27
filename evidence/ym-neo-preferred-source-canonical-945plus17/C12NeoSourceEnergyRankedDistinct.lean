import C12NeoSourceEnergyPrerequisites
open Lean Elab Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
set_option maxHeartbeats 100000
set_option profiler true
namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
open scoped ENNReal
noncomputable section
open scoped Classical
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
local instance : CompactSpace SU2 := su2_compactSpace
local instance : IsTopologicalGroup SU2 := su2_topological_group
local instance : SecondCountableTopology Mat2 :=
  inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → ℂ))
local instance : SecondCountableTopology SU2 :=
  Topology.IsInducing.subtypeVal.secondCountableTopology

#practice {
theorem preferredTrace_continuous_try000 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [preferredTrace, finitePlaquetteDefect_continuous, Continuous.sub, continuous_const]
#print axioms preferredTrace_continuous_try000
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try000 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try000"

#practice {
theorem preferredTrace_continuous_try001 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [preferredTrace, finitePlaquetteDefect_continuous, Continuous.sub, continuous_const]
#print axioms preferredTrace_continuous_try001
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try001 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try001"

#practice {
theorem preferredTrace_continuous_try002 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  rfl
#print axioms preferredTrace_continuous_try002
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try002 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try002"

#practice {
theorem preferredTrace_continuous_try003 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  intros; omega
#print axioms preferredTrace_continuous_try003
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try003 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try003"

#practice {
theorem preferredTrace_continuous_try004 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp_all; omega
#print axioms preferredTrace_continuous_try004
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try004 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try004"

#practice {
theorem preferredTrace_continuous_try005 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  decide
#print axioms preferredTrace_continuous_try005
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try005 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try005"

#practice {
theorem preferredTrace_continuous_try006 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  exact?
#print axioms preferredTrace_continuous_try006
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try006 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try006"

#practice {
theorem preferredTrace_continuous_try007 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind
#print axioms preferredTrace_continuous_try007
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try007 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try007"

#practice {
theorem preferredTrace_continuous_try008 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp
#print axioms preferredTrace_continuous_try008
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try008 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try008"

#practice {
theorem preferredTrace_continuous_try009 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [preferredTrace]
#print axioms preferredTrace_continuous_try009
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try009 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try009"

#practice {
theorem preferredTrace_continuous_try010 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [preferredTrace]
#print axioms preferredTrace_continuous_try010
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try010 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try010"

#practice {
theorem preferredTrace_continuous_try011 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [finitePlaquetteDefect_continuous]
#print axioms preferredTrace_continuous_try011
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try011 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try011"

#practice {
theorem preferredTrace_continuous_try012 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [finitePlaquetteDefect_continuous]
#print axioms preferredTrace_continuous_try012
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try012 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try012"

#practice {
theorem preferredTrace_continuous_try013 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [Continuous.sub]
#print axioms preferredTrace_continuous_try013
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try013 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try013"

#practice {
theorem preferredTrace_continuous_try014 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [Continuous.sub]
#print axioms preferredTrace_continuous_try014
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try014 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try014"

#practice {
theorem preferredTrace_continuous_try015 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [continuous_const]
#print axioms preferredTrace_continuous_try015
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try015 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try015"

#practice {
theorem preferredTrace_continuous_try016 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [continuous_const]
#print axioms preferredTrace_continuous_try016
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try016 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try016"

#practice {
theorem preferredTrace_continuous_try017 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [preferredTrace, finitePlaquetteDefect_continuous]
#print axioms preferredTrace_continuous_try017
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try017 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try017"

#practice {
theorem preferredTrace_continuous_try018 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [preferredTrace, finitePlaquetteDefect_continuous]
#print axioms preferredTrace_continuous_try018
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try018 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try018"

#practice {
theorem preferredTrace_continuous_try019 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [preferredTrace, Continuous.sub]
#print axioms preferredTrace_continuous_try019
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try019 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try019"

#practice {
theorem preferredTrace_continuous_try020 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [preferredTrace, Continuous.sub]
#print axioms preferredTrace_continuous_try020
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try020 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try020"

#practice {
theorem preferredTrace_continuous_try021 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [preferredTrace, continuous_const]
#print axioms preferredTrace_continuous_try021
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try021 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try021"

#practice {
theorem preferredTrace_continuous_try022 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [preferredTrace, continuous_const]
#print axioms preferredTrace_continuous_try022
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try022 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try022"

#practice {
theorem preferredTrace_continuous_try023 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [finitePlaquetteDefect_continuous, Continuous.sub]
#print axioms preferredTrace_continuous_try023
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try023 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try023"

#practice {
theorem preferredTrace_continuous_try024 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [finitePlaquetteDefect_continuous, Continuous.sub]
#print axioms preferredTrace_continuous_try024
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try024 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try024"

#practice {
theorem preferredTrace_continuous_try025 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [finitePlaquetteDefect_continuous, continuous_const]
#print axioms preferredTrace_continuous_try025
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try025 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try025"

#practice {
theorem preferredTrace_continuous_try026 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [finitePlaquetteDefect_continuous, continuous_const]
#print axioms preferredTrace_continuous_try026
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try026 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try026"

#practice {
theorem preferredTrace_continuous_try027 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [Continuous.sub, continuous_const]
#print axioms preferredTrace_continuous_try027
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try027 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try027"

#practice {
theorem preferredTrace_continuous_try028 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [Continuous.sub, continuous_const]
#print axioms preferredTrace_continuous_try028
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try028 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try028"

#practice {
theorem preferredTrace_continuous_try029 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [preferredTrace, finitePlaquetteDefect_continuous, Continuous.sub]
#print axioms preferredTrace_continuous_try029
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try029 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try029"

#practice {
theorem preferredTrace_continuous_try030 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [preferredTrace, finitePlaquetteDefect_continuous, Continuous.sub]
#print axioms preferredTrace_continuous_try030
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try030 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try030"

#practice {
theorem preferredTrace_continuous_try031 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [preferredTrace, finitePlaquetteDefect_continuous, continuous_const]
#print axioms preferredTrace_continuous_try031
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try031 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try031"

#practice {
theorem preferredTrace_continuous_try032 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [preferredTrace, finitePlaquetteDefect_continuous, continuous_const]
#print axioms preferredTrace_continuous_try032
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try032 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try032"

#practice {
theorem preferredTrace_continuous_try033 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [preferredTrace, Continuous.sub, continuous_const]
#print axioms preferredTrace_continuous_try033
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try033 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try033"

#practice {
theorem preferredTrace_continuous_try034 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [preferredTrace, Continuous.sub, continuous_const]
#print axioms preferredTrace_continuous_try034
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try034 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try034"

#practice {
theorem preferredTrace_continuous_try035 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  grind [finitePlaquetteDefect_continuous, Continuous.sub, continuous_const]
#print axioms preferredTrace_continuous_try035
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try035 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try035"

#practice {
theorem preferredTrace_continuous_try036 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  simp [finitePlaquetteDefect_continuous, Continuous.sub, continuous_const]
#print axioms preferredTrace_continuous_try036
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_continuous_try036 then throwError "LEAF ISOLATION FAIL preferredTrace_continuous_try036"

#practice {
theorem preferredTrace_abs_le_one_try000 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded, abs_le]
#print axioms preferredTrace_abs_le_one_try000
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try000 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try000"

#practice {
theorem preferredTrace_abs_le_one_try001 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded, abs_le]
#print axioms preferredTrace_abs_le_one_try001
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try001 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try001"

#practice {
theorem preferredTrace_abs_le_one_try002 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  exact?
#print axioms preferredTrace_abs_le_one_try002
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try002 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try002"

#practice {
theorem preferredTrace_abs_le_one_try003 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  intros; omega
#print axioms preferredTrace_abs_le_one_try003
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try003 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try003"

#practice {
theorem preferredTrace_abs_le_one_try004 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp_all; omega
#print axioms preferredTrace_abs_le_one_try004
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try004 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try004"

#practice {
theorem preferredTrace_abs_le_one_try005 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  rfl
#print axioms preferredTrace_abs_le_one_try005
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try005 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try005"

#practice {
theorem preferredTrace_abs_le_one_try006 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  decide
#print axioms preferredTrace_abs_le_one_try006
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try006 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try006"

#practice {
theorem preferredTrace_abs_le_one_try007 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind
#print axioms preferredTrace_abs_le_one_try007
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try007 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try007"

#practice {
theorem preferredTrace_abs_le_one_try008 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp
#print axioms preferredTrace_abs_le_one_try008
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try008 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try008"

#practice {
theorem preferredTrace_abs_le_one_try009 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [preferredTrace]
#print axioms preferredTrace_abs_le_one_try009
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try009 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try009"

#practice {
theorem preferredTrace_abs_le_one_try010 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [preferredTrace]
#print axioms preferredTrace_abs_le_one_try010
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try010 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try010"

#practice {
theorem preferredTrace_abs_le_one_try011 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [finitePlaquetteDefect]
#print axioms preferredTrace_abs_le_one_try011
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try011 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try011"

#practice {
theorem preferredTrace_abs_le_one_try012 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [finitePlaquetteDefect]
#print axioms preferredTrace_abs_le_one_try012
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try012 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try012"

#practice {
theorem preferredTrace_abs_le_one_try013 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [su2_trace_defect_bounded]
#print axioms preferredTrace_abs_le_one_try013
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try013 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try013"

#practice {
theorem preferredTrace_abs_le_one_try014 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [su2_trace_defect_bounded]
#print axioms preferredTrace_abs_le_one_try014
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try014 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try014"

#practice {
theorem preferredTrace_abs_le_one_try015 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [abs_le]
#print axioms preferredTrace_abs_le_one_try015
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try015 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try015"

#practice {
theorem preferredTrace_abs_le_one_try016 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [abs_le]
#print axioms preferredTrace_abs_le_one_try016
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try016 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try016"

#practice {
theorem preferredTrace_abs_le_one_try017 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [preferredTrace, finitePlaquetteDefect]
#print axioms preferredTrace_abs_le_one_try017
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try017 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try017"

#practice {
theorem preferredTrace_abs_le_one_try018 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [preferredTrace, finitePlaquetteDefect]
#print axioms preferredTrace_abs_le_one_try018
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try018 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try018"

#practice {
theorem preferredTrace_abs_le_one_try019 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [preferredTrace, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_le_one_try019
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try019 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try019"

#practice {
theorem preferredTrace_abs_le_one_try020 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [preferredTrace, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_le_one_try020
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try020 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try020"

#practice {
theorem preferredTrace_abs_le_one_try021 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [preferredTrace, abs_le]
#print axioms preferredTrace_abs_le_one_try021
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try021 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try021"

#practice {
theorem preferredTrace_abs_le_one_try022 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [preferredTrace, abs_le]
#print axioms preferredTrace_abs_le_one_try022
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try022 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try022"

#practice {
theorem preferredTrace_abs_le_one_try023 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [finitePlaquetteDefect, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_le_one_try023
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try023 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try023"

#practice {
theorem preferredTrace_abs_le_one_try024 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [finitePlaquetteDefect, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_le_one_try024
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try024 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try024"

#practice {
theorem preferredTrace_abs_le_one_try025 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [finitePlaquetteDefect, abs_le]
#print axioms preferredTrace_abs_le_one_try025
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try025 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try025"

#practice {
theorem preferredTrace_abs_le_one_try026 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [finitePlaquetteDefect, abs_le]
#print axioms preferredTrace_abs_le_one_try026
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try026 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try026"

#practice {
theorem preferredTrace_abs_le_one_try027 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [su2_trace_defect_bounded, abs_le]
#print axioms preferredTrace_abs_le_one_try027
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try027 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try027"

#practice {
theorem preferredTrace_abs_le_one_try028 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [su2_trace_defect_bounded, abs_le]
#print axioms preferredTrace_abs_le_one_try028
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try028 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try028"

#practice {
theorem preferredTrace_abs_le_one_try029 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_le_one_try029
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try029 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try029"

#practice {
theorem preferredTrace_abs_le_one_try030 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_le_one_try030
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try030 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try030"

#practice {
theorem preferredTrace_abs_le_one_try031 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [preferredTrace, finitePlaquetteDefect, abs_le]
#print axioms preferredTrace_abs_le_one_try031
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try031 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try031"

#practice {
theorem preferredTrace_abs_le_one_try032 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [preferredTrace, finitePlaquetteDefect, abs_le]
#print axioms preferredTrace_abs_le_one_try032
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try032 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try032"

#practice {
theorem preferredTrace_abs_le_one_try033 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [preferredTrace, su2_trace_defect_bounded, abs_le]
#print axioms preferredTrace_abs_le_one_try033
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try033 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try033"

#practice {
theorem preferredTrace_abs_le_one_try034 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [preferredTrace, su2_trace_defect_bounded, abs_le]
#print axioms preferredTrace_abs_le_one_try034
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try034 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try034"

#practice {
theorem preferredTrace_abs_le_one_try035 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  grind [finitePlaquetteDefect, su2_trace_defect_bounded, abs_le]
#print axioms preferredTrace_abs_le_one_try035
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try035 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try035"

#practice {
theorem preferredTrace_abs_le_one_try036 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  simp [finitePlaquetteDefect, su2_trace_defect_bounded, abs_le]
#print axioms preferredTrace_abs_le_one_try036
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_le_one_try036 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_le_one_try036"

#practice {
theorem componentEnergy_continuous_try000 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, finitePlaquetteDefect_continuous, continuous_finsetSum, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try000
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try000 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try000"

#practice {
theorem componentEnergy_continuous_try001 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  exact?
#print axioms componentEnergy_continuous_try001
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try001 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try001"

#practice {
theorem componentEnergy_continuous_try002 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, finitePlaquetteDefect_continuous, continuous_finsetSum, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try002
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try002 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try002"

#practice {
theorem componentEnergy_continuous_try003 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp_all; omega
#print axioms componentEnergy_continuous_try003
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try003 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try003"

#practice {
theorem componentEnergy_continuous_try004 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  intros; omega
#print axioms componentEnergy_continuous_try004
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try004 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try004"

#practice {
theorem componentEnergy_continuous_try005 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  rfl
#print axioms componentEnergy_continuous_try005
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try005 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try005"

#practice {
theorem componentEnergy_continuous_try006 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  decide
#print axioms componentEnergy_continuous_try006
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try006 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try006"

#practice {
theorem componentEnergy_continuous_try007 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind
#print axioms componentEnergy_continuous_try007
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try007 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try007"

#practice {
theorem componentEnergy_continuous_try008 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp
#print axioms componentEnergy_continuous_try008
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try008 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try008"

#practice {
theorem componentEnergy_continuous_try009 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy]
#print axioms componentEnergy_continuous_try009
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try009 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try009"

#practice {
theorem componentEnergy_continuous_try010 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy]
#print axioms componentEnergy_continuous_try010
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try010 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try010"

#practice {
theorem componentEnergy_continuous_try011 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [finitePlaquetteDefect_continuous]
#print axioms componentEnergy_continuous_try011
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try011 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try011"

#practice {
theorem componentEnergy_continuous_try012 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [finitePlaquetteDefect_continuous]
#print axioms componentEnergy_continuous_try012
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try012 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try012"

#practice {
theorem componentEnergy_continuous_try013 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [continuous_finsetSum]
#print axioms componentEnergy_continuous_try013
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try013 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try013"

#practice {
theorem componentEnergy_continuous_try014 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [continuous_finsetSum]
#print axioms componentEnergy_continuous_try014
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try014 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try014"

#practice {
theorem componentEnergy_continuous_try015 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [Continuous.sub]
#print axioms componentEnergy_continuous_try015
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try015 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try015"

#practice {
theorem componentEnergy_continuous_try016 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [Continuous.sub]
#print axioms componentEnergy_continuous_try016
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try016 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try016"

#practice {
theorem componentEnergy_continuous_try017 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [continuous_const]
#print axioms componentEnergy_continuous_try017
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try017 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try017"

#practice {
theorem componentEnergy_continuous_try018 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [continuous_const]
#print axioms componentEnergy_continuous_try018
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try018 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try018"

#practice {
theorem componentEnergy_continuous_try019 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, finitePlaquetteDefect_continuous]
#print axioms componentEnergy_continuous_try019
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try019 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try019"

#practice {
theorem componentEnergy_continuous_try020 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, finitePlaquetteDefect_continuous]
#print axioms componentEnergy_continuous_try020
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try020 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try020"

#practice {
theorem componentEnergy_continuous_try021 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, continuous_finsetSum]
#print axioms componentEnergy_continuous_try021
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try021 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try021"

#practice {
theorem componentEnergy_continuous_try022 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, continuous_finsetSum]
#print axioms componentEnergy_continuous_try022
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try022 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try022"

#practice {
theorem componentEnergy_continuous_try023 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, Continuous.sub]
#print axioms componentEnergy_continuous_try023
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try023 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try023"

#practice {
theorem componentEnergy_continuous_try024 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, Continuous.sub]
#print axioms componentEnergy_continuous_try024
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try024 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try024"

#practice {
theorem componentEnergy_continuous_try025 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, continuous_const]
#print axioms componentEnergy_continuous_try025
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try025 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try025"

#practice {
theorem componentEnergy_continuous_try026 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, continuous_const]
#print axioms componentEnergy_continuous_try026
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try026 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try026"

#practice {
theorem componentEnergy_continuous_try027 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [finitePlaquetteDefect_continuous, continuous_finsetSum]
#print axioms componentEnergy_continuous_try027
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try027 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try027"

#practice {
theorem componentEnergy_continuous_try028 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [finitePlaquetteDefect_continuous, continuous_finsetSum]
#print axioms componentEnergy_continuous_try028
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try028 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try028"

#practice {
theorem componentEnergy_continuous_try029 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [finitePlaquetteDefect_continuous, Continuous.sub]
#print axioms componentEnergy_continuous_try029
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try029 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try029"

#practice {
theorem componentEnergy_continuous_try030 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [finitePlaquetteDefect_continuous, Continuous.sub]
#print axioms componentEnergy_continuous_try030
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try030 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try030"

#practice {
theorem componentEnergy_continuous_try031 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [finitePlaquetteDefect_continuous, continuous_const]
#print axioms componentEnergy_continuous_try031
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try031 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try031"

#practice {
theorem componentEnergy_continuous_try032 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [finitePlaquetteDefect_continuous, continuous_const]
#print axioms componentEnergy_continuous_try032
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try032 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try032"

#practice {
theorem componentEnergy_continuous_try033 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [continuous_finsetSum, Continuous.sub]
#print axioms componentEnergy_continuous_try033
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try033 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try033"

#practice {
theorem componentEnergy_continuous_try034 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [continuous_finsetSum, Continuous.sub]
#print axioms componentEnergy_continuous_try034
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try034 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try034"

#practice {
theorem componentEnergy_continuous_try035 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [continuous_finsetSum, continuous_const]
#print axioms componentEnergy_continuous_try035
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try035 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try035"

#practice {
theorem componentEnergy_continuous_try036 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [continuous_finsetSum, continuous_const]
#print axioms componentEnergy_continuous_try036
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try036 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try036"

#practice {
theorem componentEnergy_continuous_try037 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try037
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try037 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try037"

#practice {
theorem componentEnergy_continuous_try038 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try038
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try038 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try038"

#practice {
theorem componentEnergy_continuous_try039 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, finitePlaquetteDefect_continuous, continuous_finsetSum]
#print axioms componentEnergy_continuous_try039
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try039 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try039"

#practice {
theorem componentEnergy_continuous_try040 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, finitePlaquetteDefect_continuous, continuous_finsetSum]
#print axioms componentEnergy_continuous_try040
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try040 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try040"

#practice {
theorem componentEnergy_continuous_try041 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, finitePlaquetteDefect_continuous, Continuous.sub]
#print axioms componentEnergy_continuous_try041
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try041 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try041"

#practice {
theorem componentEnergy_continuous_try042 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, finitePlaquetteDefect_continuous, Continuous.sub]
#print axioms componentEnergy_continuous_try042
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try042 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try042"

#practice {
theorem componentEnergy_continuous_try043 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, finitePlaquetteDefect_continuous, continuous_const]
#print axioms componentEnergy_continuous_try043
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try043 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try043"

#practice {
theorem componentEnergy_continuous_try044 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, finitePlaquetteDefect_continuous, continuous_const]
#print axioms componentEnergy_continuous_try044
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try044 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try044"

#practice {
theorem componentEnergy_continuous_try045 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, continuous_finsetSum, Continuous.sub]
#print axioms componentEnergy_continuous_try045
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try045 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try045"

#practice {
theorem componentEnergy_continuous_try046 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, continuous_finsetSum, Continuous.sub]
#print axioms componentEnergy_continuous_try046
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try046 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try046"

#practice {
theorem componentEnergy_continuous_try047 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, continuous_finsetSum, continuous_const]
#print axioms componentEnergy_continuous_try047
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try047 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try047"

#practice {
theorem componentEnergy_continuous_try048 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, continuous_finsetSum, continuous_const]
#print axioms componentEnergy_continuous_try048
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try048 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try048"

#practice {
theorem componentEnergy_continuous_try049 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try049
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try049 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try049"

#practice {
theorem componentEnergy_continuous_try050 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try050
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try050 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try050"

#practice {
theorem componentEnergy_continuous_try051 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [finitePlaquetteDefect_continuous, continuous_finsetSum, Continuous.sub]
#print axioms componentEnergy_continuous_try051
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try051 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try051"

#practice {
theorem componentEnergy_continuous_try052 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [finitePlaquetteDefect_continuous, continuous_finsetSum, Continuous.sub]
#print axioms componentEnergy_continuous_try052
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try052 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try052"

#practice {
theorem componentEnergy_continuous_try053 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [finitePlaquetteDefect_continuous, continuous_finsetSum, continuous_const]
#print axioms componentEnergy_continuous_try053
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try053 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try053"

#practice {
theorem componentEnergy_continuous_try054 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [finitePlaquetteDefect_continuous, continuous_finsetSum, continuous_const]
#print axioms componentEnergy_continuous_try054
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try054 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try054"

#practice {
theorem componentEnergy_continuous_try055 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [finitePlaquetteDefect_continuous, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try055
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try055 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try055"

#practice {
theorem componentEnergy_continuous_try056 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [finitePlaquetteDefect_continuous, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try056
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try056 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try056"

#practice {
theorem componentEnergy_continuous_try057 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [continuous_finsetSum, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try057
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try057 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try057"

#practice {
theorem componentEnergy_continuous_try058 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [continuous_finsetSum, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try058
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try058 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try058"

#practice {
theorem componentEnergy_continuous_try059 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, finitePlaquetteDefect_continuous, continuous_finsetSum, Continuous.sub]
#print axioms componentEnergy_continuous_try059
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try059 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try059"

#practice {
theorem componentEnergy_continuous_try060 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, finitePlaquetteDefect_continuous, continuous_finsetSum, Continuous.sub]
#print axioms componentEnergy_continuous_try060
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try060 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try060"

#practice {
theorem componentEnergy_continuous_try061 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, finitePlaquetteDefect_continuous, continuous_finsetSum, continuous_const]
#print axioms componentEnergy_continuous_try061
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try061 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try061"

#practice {
theorem componentEnergy_continuous_try062 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, finitePlaquetteDefect_continuous, continuous_finsetSum, continuous_const]
#print axioms componentEnergy_continuous_try062
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try062 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try062"

#practice {
theorem componentEnergy_continuous_try063 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, finitePlaquetteDefect_continuous, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try063
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try063 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try063"

#practice {
theorem componentEnergy_continuous_try064 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, finitePlaquetteDefect_continuous, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try064
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try064 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try064"

#practice {
theorem componentEnergy_continuous_try065 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [componentEnergy, continuous_finsetSum, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try065
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try065 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try065"

#practice {
theorem componentEnergy_continuous_try066 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [componentEnergy, continuous_finsetSum, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try066
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try066 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try066"

#practice {
theorem componentEnergy_continuous_try067 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  grind [finitePlaquetteDefect_continuous, continuous_finsetSum, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try067
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try067 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try067"

#practice {
theorem componentEnergy_continuous_try068 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  simp [finitePlaquetteDefect_continuous, continuous_finsetSum, Continuous.sub, continuous_const]
#print axioms componentEnergy_continuous_try068
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_continuous_try068 then throwError "LEAF ISOLATION FAIL componentEnergy_continuous_try068"

#practice {
theorem energyFiberSigma_le_of_measurable_try000 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [energyFiberSigma, rawSigma_le, measurable_iff_comap_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try000
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try000 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try000"

#practice {
theorem energyFiberSigma_le_of_measurable_try001 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  exact?
#print axioms energyFiberSigma_le_of_measurable_try001
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try001 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try001"

#practice {
theorem energyFiberSigma_le_of_measurable_try002 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [energyFiberSigma, rawSigma_le, measurable_iff_comap_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try002
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try002 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try002"

#practice {
theorem energyFiberSigma_le_of_measurable_try003 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp_all; omega
#print axioms energyFiberSigma_le_of_measurable_try003
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try003 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try003"

#practice {
theorem energyFiberSigma_le_of_measurable_try004 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  intros; omega
#print axioms energyFiberSigma_le_of_measurable_try004
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try004 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try004"

#practice {
theorem energyFiberSigma_le_of_measurable_try005 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  rfl
#print axioms energyFiberSigma_le_of_measurable_try005
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try005 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try005"

#practice {
theorem energyFiberSigma_le_of_measurable_try006 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  decide
#print axioms energyFiberSigma_le_of_measurable_try006
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try006 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try006"

#practice {
theorem energyFiberSigma_le_of_measurable_try007 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind
#print axioms energyFiberSigma_le_of_measurable_try007
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try007 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try007"

#practice {
theorem energyFiberSigma_le_of_measurable_try008 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp
#print axioms energyFiberSigma_le_of_measurable_try008
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try008 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try008"

#practice {
theorem energyFiberSigma_le_of_measurable_try009 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [energyFiberSigma]
#print axioms energyFiberSigma_le_of_measurable_try009
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try009 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try009"

#practice {
theorem energyFiberSigma_le_of_measurable_try010 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [energyFiberSigma]
#print axioms energyFiberSigma_le_of_measurable_try010
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try010 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try010"

#practice {
theorem energyFiberSigma_le_of_measurable_try011 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [rawSigma_le]
#print axioms energyFiberSigma_le_of_measurable_try011
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try011 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try011"

#practice {
theorem energyFiberSigma_le_of_measurable_try012 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [rawSigma_le]
#print axioms energyFiberSigma_le_of_measurable_try012
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try012 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try012"

#practice {
theorem energyFiberSigma_le_of_measurable_try013 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [measurable_iff_comap_le]
#print axioms energyFiberSigma_le_of_measurable_try013
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try013 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try013"

#practice {
theorem energyFiberSigma_le_of_measurable_try014 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [measurable_iff_comap_le]
#print axioms energyFiberSigma_le_of_measurable_try014
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try014 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try014"

#practice {
theorem energyFiberSigma_le_of_measurable_try015 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try015
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try015 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try015"

#practice {
theorem energyFiberSigma_le_of_measurable_try016 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try016
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try016 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try016"

#practice {
theorem energyFiberSigma_le_of_measurable_try017 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [energyFiberSigma, rawSigma_le]
#print axioms energyFiberSigma_le_of_measurable_try017
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try017 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try017"

#practice {
theorem energyFiberSigma_le_of_measurable_try018 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [energyFiberSigma, rawSigma_le]
#print axioms energyFiberSigma_le_of_measurable_try018
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try018 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try018"

#practice {
theorem energyFiberSigma_le_of_measurable_try019 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [energyFiberSigma, measurable_iff_comap_le]
#print axioms energyFiberSigma_le_of_measurable_try019
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try019 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try019"

#practice {
theorem energyFiberSigma_le_of_measurable_try020 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [energyFiberSigma, measurable_iff_comap_le]
#print axioms energyFiberSigma_le_of_measurable_try020
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try020 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try020"

#practice {
theorem energyFiberSigma_le_of_measurable_try021 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [energyFiberSigma, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try021
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try021 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try021"

#practice {
theorem energyFiberSigma_le_of_measurable_try022 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [energyFiberSigma, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try022
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try022 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try022"

#practice {
theorem energyFiberSigma_le_of_measurable_try023 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [rawSigma_le, measurable_iff_comap_le]
#print axioms energyFiberSigma_le_of_measurable_try023
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try023 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try023"

#practice {
theorem energyFiberSigma_le_of_measurable_try024 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [rawSigma_le, measurable_iff_comap_le]
#print axioms energyFiberSigma_le_of_measurable_try024
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try024 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try024"

#practice {
theorem energyFiberSigma_le_of_measurable_try025 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [rawSigma_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try025
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try025 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try025"

#practice {
theorem energyFiberSigma_le_of_measurable_try026 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [rawSigma_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try026
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try026 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try026"

#practice {
theorem energyFiberSigma_le_of_measurable_try027 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [measurable_iff_comap_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try027
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try027 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try027"

#practice {
theorem energyFiberSigma_le_of_measurable_try028 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [measurable_iff_comap_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try028
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try028 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try028"

#practice {
theorem energyFiberSigma_le_of_measurable_try029 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [energyFiberSigma, rawSigma_le, measurable_iff_comap_le]
#print axioms energyFiberSigma_le_of_measurable_try029
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try029 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try029"

#practice {
theorem energyFiberSigma_le_of_measurable_try030 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [energyFiberSigma, rawSigma_le, measurable_iff_comap_le]
#print axioms energyFiberSigma_le_of_measurable_try030
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try030 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try030"

#practice {
theorem energyFiberSigma_le_of_measurable_try031 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [energyFiberSigma, rawSigma_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try031
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try031 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try031"

#practice {
theorem energyFiberSigma_le_of_measurable_try032 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [energyFiberSigma, rawSigma_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try032
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try032 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try032"

#practice {
theorem energyFiberSigma_le_of_measurable_try033 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [energyFiberSigma, measurable_iff_comap_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try033
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try033 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try033"

#practice {
theorem energyFiberSigma_le_of_measurable_try034 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [energyFiberSigma, measurable_iff_comap_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try034
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try034 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try034"

#practice {
theorem energyFiberSigma_le_of_measurable_try035 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [rawSigma_le, measurable_iff_comap_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try035
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try035 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try035"

#practice {
theorem energyFiberSigma_le_of_measurable_try036 (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  simp [rawSigma_le, measurable_iff_comap_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable_try036
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable_try036 then throwError "LEAF ISOLATION FAIL energyFiberSigma_le_of_measurable_try036"

end
end AxiomFiniteNeutralSourceTyping
