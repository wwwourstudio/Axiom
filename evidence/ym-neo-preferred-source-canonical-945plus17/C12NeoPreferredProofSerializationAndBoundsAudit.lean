import C12NeoPreferredExpIntegrabilityAccepted
import Lean.Meta.Tactic.LibrarySearch
open Lean Meta Elab Tactic Command
run_cmd do
  let .thmInfo info ← getConstInfo `AxiomFiniteNeutralSourceTyping.preferredTraceExp_integrable | throwError "not theorem"
  liftTermElabM do
    lambdaTelescope info.value fun _ body => do
      let args := body.getAppArgs
      let fn := body.getAppFn
      unless fn.isLambda && args.size == 1 do throwError "native proof AST not single lambda application"
      let opts := (← getOptions).setBool `pp.beta false |>.setBool `pp.funBinderTypes true |>.setBool `pp.coercions.types true |>.setBool `pp.proofs true
      let fnFmt ← withOptions (fun _ => opts) (ppExpr fn)
      let argFmt ← withOptions (fun _ => opts) (ppExpr args[0]!)
      logInfo m!"NATIVE_FN_BEGIN\n{fnFmt}\nNATIVE_FN_END"
      logInfo m!"NATIVE_ARG_BEGIN\n{argFmt}\nNATIVE_ARG_END"
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
/-- Exact retained theorem application; any residual must be an already present local hypothesis. -/
elab "verified_premise_local " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst n.getId
      for g in remaining do unless ← g.isAssigned do g.assumption
      let assigned ← instantiateMVars (mkMVar goal)
      if assigned.hasMVar then throwError "verified_premise_local: unresolved metavars"
      return []
    catch ex =>
      saved.restore
      throw ex
/-- Exact two retained declarations; after native application second proof and local assumptions only. -/
elab "verified_chain_local " n:ident " via " p:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst n.getId
      for g in remaining do
        unless ← g.isAssigned do
          let r ← g.applyConst p.getId
          for m in r do unless ← m.isAssigned do m.assumption
      let assigned ← instantiateMVars (mkMVar goal)
      if assigned.hasMVar then throwError "verified_chain_local: unresolved metavars"
      return []
    catch ex =>
      saved.restore
      throw ex
/-- Generic checked Iff.mpr library retrieval, using only graph-retained names.
    Native library direction elaboration, structural forall intros and second premise
    application. Transaction rolls back if any residual remains. -/
elab "verified_iff_mpr " n:ident " via " p:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let candidate ← Meta.LibrarySearch.mkLibrarySearchLemma n.getId .mpr
      let remaining ← goal.apply candidate
      let mut residual : List MVarId := []
      for g in remaining do
        let (_, nextGoal) ← g.intros
        residual := residual ++ (← nextGoal.applyConst p.getId)
      unless residual.isEmpty do
        let diagnostics ← residual.mapM fun g => do return toString (← Meta.ppGoal g)
        throwError "verified_iff_mpr: {residual.length} residuals: {String.intercalate "\n---\n" diagnostics}"
      return []
    catch ex =>
      saved.restore
      throw ex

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

set_option maxHeartbeats 100000
set_option profiler true
theorem finiteSigmaValid_sourceComplement (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d : FiniteDirection) : finiteSigmaValid k t β (rawSigma k t (sourceComplement k t x d)) := by
  verified_premise_local AxiomFiniteNeutralSourceTyping.finiteSigmaValid_rawSigma
#print axioms finiteSigmaValid_sourceComplement
set_option pp.beta true in
set_option pp.coercions.types true in
set_option pp.funBinderTypes true in
#print finiteSigmaValid_sourceComplement
#practice {
theorem preferredTrace_defect_bounds_top (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : 0 ≤ finitePlaquetteDefect k t u x d e hde ∧ finitePlaquetteDefect k t u x d e hde ≤ 2 := by
  grind [su2_trace_defect_bounded, finitePlaquetteDefect]
#print axioms preferredTrace_defect_bounds_top
}
theorem preferredTrace_defect_bounds (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : 0 ≤ finitePlaquetteDefect k t u x d e hde ∧ finitePlaquetteDefect k t u x d e hde ≤ 2 := by
  verified_premise_local AxiomWilsonStationaryCandidate.su2_trace_defect_bounded
#print axioms preferredTrace_defect_bounds
theorem preferredTrace_abs_bounds_of_defect_bounds (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) (hb : 0 ≤ finitePlaquetteDefect k t u x d e hde ∧ finitePlaquetteDefect k t u x d e hde ≤ 2) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace]
#print axioms preferredTrace_abs_bounds_of_defect_bounds
theorem preferredTrace_abs_bounds (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  verified_chain_local AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_of_defect_bounds via AxiomFiniteNeutralSourceTyping.preferredTrace_defect_bounds
#print axioms preferredTrace_abs_bounds
theorem preferredTrace_abs_le_one (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  verified_iff_mpr abs_le via AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds
#print axioms preferredTrace_abs_le_one
end
end AxiomFiniteNeutralSourceTyping
