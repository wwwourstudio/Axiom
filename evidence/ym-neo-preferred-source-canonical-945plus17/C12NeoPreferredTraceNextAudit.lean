import C12NeoSourceEnergyAcceptedPrerequisites
open Lean Meta Elab Tactic Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
/-- One retained theorem application, then second retained theorem on sole actual proof residual. -/
elab "verified_one_premise " c:ident " via " p:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst c.getId
      unless remaining.length == 1 do throwError "verified_one_premise: expected one residual"
      for g in remaining do
        let more ← g.applyConst p.getId
        for m in more do unless ← m.isAssigned do m.assumption
      let assigned ← instantiateMVars (mkMVar goal)
      if assigned.hasMVar then throwError "verified_one_premise: unresolved metavariables"
      return []
    catch ex =>
      saved.restore
      throw ex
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
theorem preferredTrace_measurable_top (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Measurable (preferredTrace k t x d e hde) := by
  grind [Continuous.measurable, preferredTrace_continuous]
#print axioms preferredTrace_measurable_top
}

#practice {
theorem preferredTraceScaled_continuous_top (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ) : Continuous (fun u : Config k t => h * preferredTrace k t x d e hde u) := by
  grind [Continuous.mul, continuous_const, preferredTrace_continuous]
#print axioms preferredTraceScaled_continuous_top
}

theorem preferredTrace_measurable (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Measurable (preferredTrace k t x d e hde) := by
  verified_one_premise Continuous.measurable via AxiomFiniteNeutralSourceTyping.preferredTrace_continuous
#print axioms preferredTrace_measurable

theorem preferredTraceScaled_continuous (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ) : Continuous (fun u : Config k t => h * preferredTrace k t x d e hde u) := by
  verified_two_premises Continuous.mul using continuous_const, AxiomFiniteNeutralSourceTyping.preferredTrace_continuous
#print axioms preferredTraceScaled_continuous

#practice {
theorem preferredTraceScaled_continuous_reversed (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ) : Continuous (fun u : Config k t => h * preferredTrace k t x d e hde u) := by
  verified_two_premises Continuous.mul using AxiomFiniteNeutralSourceTyping.preferredTrace_continuous, continuous_const
#print axioms preferredTraceScaled_continuous_reversed
}

#practice {
theorem preferredTrace_abs_bounds_try000 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded, And.intro, And.left, And.right]
#print axioms preferredTrace_abs_bounds_try000
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try000 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try000"

#practice {
theorem preferredTrace_abs_bounds_try001 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded, And.intro, And.left, And.right]
#print axioms preferredTrace_abs_bounds_try001
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try001 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try001"

#practice {
theorem preferredTrace_abs_bounds_try002 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  exact?
#print axioms preferredTrace_abs_bounds_try002
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try002 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try002"

#practice {
theorem preferredTrace_abs_bounds_try003 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  intros; omega
#print axioms preferredTrace_abs_bounds_try003
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try003 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try003"

#practice {
theorem preferredTrace_abs_bounds_try004 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp_all; omega
#print axioms preferredTrace_abs_bounds_try004
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try004 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try004"

#practice {
theorem preferredTrace_abs_bounds_try005 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  rfl
#print axioms preferredTrace_abs_bounds_try005
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try005 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try005"

#practice {
theorem preferredTrace_abs_bounds_try006 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  decide
#print axioms preferredTrace_abs_bounds_try006
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try006 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try006"

#practice {
theorem preferredTrace_abs_bounds_try007 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind
#print axioms preferredTrace_abs_bounds_try007
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try007 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try007"

#practice {
theorem preferredTrace_abs_bounds_try008 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp
#print axioms preferredTrace_abs_bounds_try008
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try008 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try008"

#practice {
theorem preferredTrace_abs_bounds_try009 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace]
#print axioms preferredTrace_abs_bounds_try009
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try009 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try009"

#practice {
theorem preferredTrace_abs_bounds_try010 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace]
#print axioms preferredTrace_abs_bounds_try010
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try010 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try010"

#practice {
theorem preferredTrace_abs_bounds_try011 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect]
#print axioms preferredTrace_abs_bounds_try011
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try011 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try011"

#practice {
theorem preferredTrace_abs_bounds_try012 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect]
#print axioms preferredTrace_abs_bounds_try012
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try012 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try012"

#practice {
theorem preferredTrace_abs_bounds_try013 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [su2_trace_defect_bounded]
#print axioms preferredTrace_abs_bounds_try013
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try013 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try013"

#practice {
theorem preferredTrace_abs_bounds_try014 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [su2_trace_defect_bounded]
#print axioms preferredTrace_abs_bounds_try014
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try014 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try014"

#practice {
theorem preferredTrace_abs_bounds_try015 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [And.intro]
#print axioms preferredTrace_abs_bounds_try015
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try015 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try015"

#practice {
theorem preferredTrace_abs_bounds_try016 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [And.intro]
#print axioms preferredTrace_abs_bounds_try016
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try016 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try016"

#practice {
theorem preferredTrace_abs_bounds_try017 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [And.left]
#print axioms preferredTrace_abs_bounds_try017
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try017 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try017"

#practice {
theorem preferredTrace_abs_bounds_try018 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [And.left]
#print axioms preferredTrace_abs_bounds_try018
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try018 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try018"

#practice {
theorem preferredTrace_abs_bounds_try019 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [And.right]
#print axioms preferredTrace_abs_bounds_try019
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try019 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try019"

#practice {
theorem preferredTrace_abs_bounds_try020 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [And.right]
#print axioms preferredTrace_abs_bounds_try020
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try020 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try020"

#practice {
theorem preferredTrace_abs_bounds_try021 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect]
#print axioms preferredTrace_abs_bounds_try021
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try021 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try021"

#practice {
theorem preferredTrace_abs_bounds_try022 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, finitePlaquetteDefect]
#print axioms preferredTrace_abs_bounds_try022
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try022 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try022"

#practice {
theorem preferredTrace_abs_bounds_try023 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_bounds_try023
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try023 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try023"

#practice {
theorem preferredTrace_abs_bounds_try024 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_bounds_try024
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try024 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try024"

#practice {
theorem preferredTrace_abs_bounds_try025 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, And.intro]
#print axioms preferredTrace_abs_bounds_try025
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try025 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try025"

#practice {
theorem preferredTrace_abs_bounds_try026 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, And.intro]
#print axioms preferredTrace_abs_bounds_try026
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try026 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try026"

#practice {
theorem preferredTrace_abs_bounds_try027 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, And.left]
#print axioms preferredTrace_abs_bounds_try027
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try027 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try027"

#practice {
theorem preferredTrace_abs_bounds_try028 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, And.left]
#print axioms preferredTrace_abs_bounds_try028
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try028 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try028"

#practice {
theorem preferredTrace_abs_bounds_try029 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, And.right]
#print axioms preferredTrace_abs_bounds_try029
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try029 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try029"

#practice {
theorem preferredTrace_abs_bounds_try030 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, And.right]
#print axioms preferredTrace_abs_bounds_try030
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try030 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try030"

#practice {
theorem preferredTrace_abs_bounds_try031 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_bounds_try031
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try031 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try031"

#practice {
theorem preferredTrace_abs_bounds_try032 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_bounds_try032
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try032 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try032"

#practice {
theorem preferredTrace_abs_bounds_try033 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect, And.intro]
#print axioms preferredTrace_abs_bounds_try033
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try033 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try033"

#practice {
theorem preferredTrace_abs_bounds_try034 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect, And.intro]
#print axioms preferredTrace_abs_bounds_try034
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try034 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try034"

#practice {
theorem preferredTrace_abs_bounds_try035 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect, And.left]
#print axioms preferredTrace_abs_bounds_try035
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try035 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try035"

#practice {
theorem preferredTrace_abs_bounds_try036 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect, And.left]
#print axioms preferredTrace_abs_bounds_try036
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try036 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try036"

#practice {
theorem preferredTrace_abs_bounds_try037 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect, And.right]
#print axioms preferredTrace_abs_bounds_try037
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try037 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try037"

#practice {
theorem preferredTrace_abs_bounds_try038 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect, And.right]
#print axioms preferredTrace_abs_bounds_try038
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try038 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try038"

#practice {
theorem preferredTrace_abs_bounds_try039 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [su2_trace_defect_bounded, And.intro]
#print axioms preferredTrace_abs_bounds_try039
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try039 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try039"

#practice {
theorem preferredTrace_abs_bounds_try040 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [su2_trace_defect_bounded, And.intro]
#print axioms preferredTrace_abs_bounds_try040
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try040 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try040"

#practice {
theorem preferredTrace_abs_bounds_try041 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [su2_trace_defect_bounded, And.left]
#print axioms preferredTrace_abs_bounds_try041
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try041 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try041"

#practice {
theorem preferredTrace_abs_bounds_try042 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [su2_trace_defect_bounded, And.left]
#print axioms preferredTrace_abs_bounds_try042
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try042 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try042"

#practice {
theorem preferredTrace_abs_bounds_try043 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [su2_trace_defect_bounded, And.right]
#print axioms preferredTrace_abs_bounds_try043
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try043 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try043"

#practice {
theorem preferredTrace_abs_bounds_try044 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [su2_trace_defect_bounded, And.right]
#print axioms preferredTrace_abs_bounds_try044
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try044 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try044"

#practice {
theorem preferredTrace_abs_bounds_try045 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [And.intro, And.left]
#print axioms preferredTrace_abs_bounds_try045
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try045 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try045"

#practice {
theorem preferredTrace_abs_bounds_try046 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [And.intro, And.left]
#print axioms preferredTrace_abs_bounds_try046
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try046 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try046"

#practice {
theorem preferredTrace_abs_bounds_try047 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [And.intro, And.right]
#print axioms preferredTrace_abs_bounds_try047
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try047 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try047"

#practice {
theorem preferredTrace_abs_bounds_try048 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [And.intro, And.right]
#print axioms preferredTrace_abs_bounds_try048
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try048 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try048"

#practice {
theorem preferredTrace_abs_bounds_try049 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [And.left, And.right]
#print axioms preferredTrace_abs_bounds_try049
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try049 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try049"

#practice {
theorem preferredTrace_abs_bounds_try050 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [And.left, And.right]
#print axioms preferredTrace_abs_bounds_try050
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try050 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try050"

#practice {
theorem preferredTrace_abs_bounds_try051 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_bounds_try051
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try051 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try051"

#practice {
theorem preferredTrace_abs_bounds_try052 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded]
#print axioms preferredTrace_abs_bounds_try052
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try052 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try052"

#practice {
theorem preferredTrace_abs_bounds_try053 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect, And.intro]
#print axioms preferredTrace_abs_bounds_try053
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try053 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try053"

#practice {
theorem preferredTrace_abs_bounds_try054 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, finitePlaquetteDefect, And.intro]
#print axioms preferredTrace_abs_bounds_try054
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try054 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try054"

#practice {
theorem preferredTrace_abs_bounds_try055 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect, And.left]
#print axioms preferredTrace_abs_bounds_try055
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try055 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try055"

#practice {
theorem preferredTrace_abs_bounds_try056 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, finitePlaquetteDefect, And.left]
#print axioms preferredTrace_abs_bounds_try056
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try056 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try056"

#practice {
theorem preferredTrace_abs_bounds_try057 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect, And.right]
#print axioms preferredTrace_abs_bounds_try057
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try057 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try057"

#practice {
theorem preferredTrace_abs_bounds_try058 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, finitePlaquetteDefect, And.right]
#print axioms preferredTrace_abs_bounds_try058
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try058 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try058"

#practice {
theorem preferredTrace_abs_bounds_try059 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, su2_trace_defect_bounded, And.intro]
#print axioms preferredTrace_abs_bounds_try059
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try059 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try059"

#practice {
theorem preferredTrace_abs_bounds_try060 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, su2_trace_defect_bounded, And.intro]
#print axioms preferredTrace_abs_bounds_try060
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try060 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try060"

#practice {
theorem preferredTrace_abs_bounds_try061 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, su2_trace_defect_bounded, And.left]
#print axioms preferredTrace_abs_bounds_try061
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try061 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try061"

#practice {
theorem preferredTrace_abs_bounds_try062 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, su2_trace_defect_bounded, And.left]
#print axioms preferredTrace_abs_bounds_try062
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try062 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try062"

#practice {
theorem preferredTrace_abs_bounds_try063 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, su2_trace_defect_bounded, And.right]
#print axioms preferredTrace_abs_bounds_try063
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try063 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try063"

#practice {
theorem preferredTrace_abs_bounds_try064 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, su2_trace_defect_bounded, And.right]
#print axioms preferredTrace_abs_bounds_try064
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try064 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try064"

#practice {
theorem preferredTrace_abs_bounds_try065 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, And.intro, And.left]
#print axioms preferredTrace_abs_bounds_try065
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try065 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try065"

#practice {
theorem preferredTrace_abs_bounds_try066 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, And.intro, And.left]
#print axioms preferredTrace_abs_bounds_try066
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try066 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try066"

#practice {
theorem preferredTrace_abs_bounds_try067 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, And.intro, And.right]
#print axioms preferredTrace_abs_bounds_try067
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try067 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try067"

#practice {
theorem preferredTrace_abs_bounds_try068 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, And.intro, And.right]
#print axioms preferredTrace_abs_bounds_try068
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try068 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try068"

#practice {
theorem preferredTrace_abs_bounds_try069 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, And.left, And.right]
#print axioms preferredTrace_abs_bounds_try069
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try069 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try069"

#practice {
theorem preferredTrace_abs_bounds_try070 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, And.left, And.right]
#print axioms preferredTrace_abs_bounds_try070
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try070 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try070"

#practice {
theorem preferredTrace_abs_bounds_try071 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect, su2_trace_defect_bounded, And.intro]
#print axioms preferredTrace_abs_bounds_try071
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try071 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try071"

#practice {
theorem preferredTrace_abs_bounds_try072 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect, su2_trace_defect_bounded, And.intro]
#print axioms preferredTrace_abs_bounds_try072
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try072 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try072"

#practice {
theorem preferredTrace_abs_bounds_try073 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect, su2_trace_defect_bounded, And.left]
#print axioms preferredTrace_abs_bounds_try073
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try073 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try073"

#practice {
theorem preferredTrace_abs_bounds_try074 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect, su2_trace_defect_bounded, And.left]
#print axioms preferredTrace_abs_bounds_try074
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try074 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try074"

#practice {
theorem preferredTrace_abs_bounds_try075 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect, su2_trace_defect_bounded, And.right]
#print axioms preferredTrace_abs_bounds_try075
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try075 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try075"

#practice {
theorem preferredTrace_abs_bounds_try076 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect, su2_trace_defect_bounded, And.right]
#print axioms preferredTrace_abs_bounds_try076
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try076 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try076"

#practice {
theorem preferredTrace_abs_bounds_try077 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect, And.intro, And.left]
#print axioms preferredTrace_abs_bounds_try077
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try077 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try077"

#practice {
theorem preferredTrace_abs_bounds_try078 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect, And.intro, And.left]
#print axioms preferredTrace_abs_bounds_try078
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try078 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try078"

#practice {
theorem preferredTrace_abs_bounds_try079 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect, And.intro, And.right]
#print axioms preferredTrace_abs_bounds_try079
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try079 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try079"

#practice {
theorem preferredTrace_abs_bounds_try080 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect, And.intro, And.right]
#print axioms preferredTrace_abs_bounds_try080
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try080 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try080"

#practice {
theorem preferredTrace_abs_bounds_try081 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [finitePlaquetteDefect, And.left, And.right]
#print axioms preferredTrace_abs_bounds_try081
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try081 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try081"

#practice {
theorem preferredTrace_abs_bounds_try082 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [finitePlaquetteDefect, And.left, And.right]
#print axioms preferredTrace_abs_bounds_try082
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try082 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try082"

#practice {
theorem preferredTrace_abs_bounds_try083 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [su2_trace_defect_bounded, And.intro, And.left]
#print axioms preferredTrace_abs_bounds_try083
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try083 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try083"

#practice {
theorem preferredTrace_abs_bounds_try084 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [su2_trace_defect_bounded, And.intro, And.left]
#print axioms preferredTrace_abs_bounds_try084
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try084 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try084"

#practice {
theorem preferredTrace_abs_bounds_try085 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [su2_trace_defect_bounded, And.intro, And.right]
#print axioms preferredTrace_abs_bounds_try085
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try085 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try085"

#practice {
theorem preferredTrace_abs_bounds_try086 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [su2_trace_defect_bounded, And.intro, And.right]
#print axioms preferredTrace_abs_bounds_try086
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try086 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try086"

#practice {
theorem preferredTrace_abs_bounds_try087 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [su2_trace_defect_bounded, And.left, And.right]
#print axioms preferredTrace_abs_bounds_try087
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try087 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try087"

#practice {
theorem preferredTrace_abs_bounds_try088 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [su2_trace_defect_bounded, And.left, And.right]
#print axioms preferredTrace_abs_bounds_try088
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try088 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try088"

#practice {
theorem preferredTrace_abs_bounds_try089 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [And.intro, And.left, And.right]
#print axioms preferredTrace_abs_bounds_try089
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try089 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try089"

#practice {
theorem preferredTrace_abs_bounds_try090 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [And.intro, And.left, And.right]
#print axioms preferredTrace_abs_bounds_try090
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try090 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try090"

#practice {
theorem preferredTrace_abs_bounds_try091 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded, And.intro]
#print axioms preferredTrace_abs_bounds_try091
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try091 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try091"

#practice {
theorem preferredTrace_abs_bounds_try092 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded, And.intro]
#print axioms preferredTrace_abs_bounds_try092
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try092 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try092"

#practice {
theorem preferredTrace_abs_bounds_try093 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded, And.left]
#print axioms preferredTrace_abs_bounds_try093
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try093 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try093"

#practice {
theorem preferredTrace_abs_bounds_try094 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded, And.left]
#print axioms preferredTrace_abs_bounds_try094
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try094 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try094"

#practice {
theorem preferredTrace_abs_bounds_try095 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded, And.right]
#print axioms preferredTrace_abs_bounds_try095
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try095 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try095"

#practice {
theorem preferredTrace_abs_bounds_try096 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, finitePlaquetteDefect, su2_trace_defect_bounded, And.right]
#print axioms preferredTrace_abs_bounds_try096
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try096 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try096"

#practice {
theorem preferredTrace_abs_bounds_try097 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect, And.intro, And.left]
#print axioms preferredTrace_abs_bounds_try097
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try097 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try097"

#practice {
theorem preferredTrace_abs_bounds_try098 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  simp [preferredTrace, finitePlaquetteDefect, And.intro, And.left]
#print axioms preferredTrace_abs_bounds_try098
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try098 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try098"

#practice {
theorem preferredTrace_abs_bounds_try099 (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace, finitePlaquetteDefect, And.intro, And.right]
#print axioms preferredTrace_abs_bounds_try099
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_try099 then throwError "LEAF ISOLATION FAIL preferredTrace_abs_bounds_try099"

end
end AxiomFiniteNeutralSourceTyping
