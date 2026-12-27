import C12NeoPreferredTraceNextAccepted
import Mathlib.MeasureTheory.Function.LocallyIntegrable
open Lean Meta Elab Tactic Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
/-- Native specialization of one graph-retained theorem using exact named local binders,
    checked propositional local assumption, or registered typeclass resolution only. -/
partial def specializeRetainedInContext (e : Expr) (ty : Expr) : MetaM Expr := do
  let ty ← whnf ty
  match ty with
  | .forallE name domain body bi =>
    let arg ← do
      if let some decl := (← getLCtx).findFromUserName? name then
        if ← isDefEq decl.type domain then
          pure decl.toExpr
        else throwError "retained instance: named local binder type mismatch"
      else if bi.isInstImplicit then synthInstance domain
      else if ← isProp domain then
        let m ← mkFreshExprMVar domain
        m.mvarId!.assumption
        instantiateMVars m
      else throwError "retained instance: missing exact named binder {name}"
    specializeRetainedInContext (mkApp e arg) (body.instantiate1 arg)
  | _ => pure e
/-- Generic actual prior-class witness, then two exact retained theorem residuals
    under that verified local instance. Kernel result must be closed; rollback otherwise. -/
elab "verified_two_under_class " inst:ident " apply " c:ident " using " a:ident "," b:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      goal.withContext do
        let prior ← mkConstWithFreshMVarLevels inst.getId
        let witness ← specializeRetainedInContext prior (← inferType prior)
        let witness ← instantiateMVars witness
        if witness.hasMVar then throwError "verified class: unresolved witness"
        let cls ← inferType witness
        let target ← goal.getType
        let fn ← withLocalDecl `retainedInstance BinderInfo.instImplicit cls fun localInst => do
          let fresh ← mkFreshExprMVar target
          let remaining ← fresh.mvarId!.applyConst c.getId
          unless remaining.length == 2 do throwError "verified two under class: expected two residuals, got {remaining.length}"
          for (g, n) in remaining.zip [a.getId, b.getId] do
            unless ← g.isAssigned do
              let more ← g.applyConst n
              for m in more do unless ← m.isAssigned do m.assumption
          let solved ← instantiateMVars fresh
          if solved.hasMVar then throwError "verified two under class: unresolved result"
          mkLambdaFVars #[localInst] solved
        let candidate ← instantiateMVars (mkApp fn witness)
        if candidate.hasMVar then throwError "verified two under class: unresolved result metavars"
        unless ← goal.checkedAssign candidate do throwError "verified two under class: native assignment rejected"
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
theorem preferredTraceExp_continuous (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ) : Continuous (fun u : Config k t => Real.exp (h * preferredTrace k t x d e hde u)) := by
  verified_two_premises Continuous.comp' using Real.continuous_exp, AxiomFiniteNeutralSourceTyping.preferredTraceScaled_continuous
#print axioms preferredTraceExp_continuous
#check Continuous.integrable_of_hasCompactSupport
#check HasCompactSupport.of_compactSpace

#practice {
theorem preferredTraceExp_integrable_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Integrable (fun u : Config k t => Real.exp (h * preferredTrace k t x d e hde u)) (mu k t β) := by
  grind [Continuous.integrable_of_hasCompactSupport, preferredTraceExp_continuous, HasCompactSupport.of_compactSpace, finiteMu_probability, su2_compactSpace]
#print axioms preferredTraceExp_integrable_top
}

#practice {
theorem finiteSigmaValid_sourceComplement_top (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d : FiniteDirection) : finiteSigmaValid k t β (rawSigma k t (sourceComplement k t x d)) := by
  grind [finiteSigmaValid_rawSigma, sourceComplement]
#print axioms finiteSigmaValid_sourceComplement_top
}

theorem preferredTraceExp_integrable (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Integrable (fun u : Config k t => Real.exp (h * preferredTrace k t x d e hde u)) (mu k t β) := by
  verified_two_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply Continuous.integrable_of_hasCompactSupport using AxiomFiniteNeutralSourceTyping.preferredTraceExp_continuous, HasCompactSupport.of_compactSpace
#print axioms preferredTraceExp_integrable
set_option pp.beta true in
set_option pp.explicit true in
set_option pp.funBinderTypes false in
#print preferredTraceExp_integrable
end
end AxiomFiniteNeutralSourceTyping
namespace AxiomNativeInstanceTwoFixture
set_option maxHeartbeats 100000 in
theorem positive (p : Prop) (hp : p) : p ∧ True := by
  verified_two_under_class Fact.mk apply And.intro using Fact.out, True.intro
#print axioms positive
set_option maxHeartbeats 100000 in
theorem negative (p q : Prop) (hp : p) : q ∧ True := by
  verified_two_under_class Fact.mk apply And.intro using Fact.out, True.intro
#print axioms negative
end AxiomNativeInstanceTwoFixture
