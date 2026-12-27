import C12NeoNeutralSourceStandaloneRoundtrip
import Mathlib.MeasureTheory.Function.L2Space
open Lean Meta Elab Tactic Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
/-- Native exact retained constructor/lemma application to a goal with two proof
    residuals, then exact retained premises in order. Only existing local assumptions
    may close any further residual, and the whole transaction must close. -/
elab "verified_two_premises " c:ident " using " a:ident "," b:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst c.getId
      unless remaining.length == 2 do throwError "verified_two_premises: expected two native residuals, got {remaining.length}"
      for (g, n) in remaining.zip [a.getId, b.getId] do
        unless ← g.isAssigned do
          let more ← g.applyConst n
          for m in more do
            unless ← m.isAssigned do m.assumption
      let assigned ← instantiateMVars (mkMVar goal)
      if assigned.hasMVar then throwError "verified_two_premises: unresolved metavariables"
      return []
    catch ex =>
      saved.restore
      throw ex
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
/-- Generic native deferred-instance retrieval. Only exact retained theorem names
    and existing locals may close proof goals. Deferred classes are synthesized
    from native instance resolution after existing proof premises fix parameters.
    All transactions require assignment of every original residual and no mvars. -/
def closeRetainedDelayed (goal : MVarId) (rule : Name) (names : List Name) : MetaM Unit := do
  let residuals ← goal.applyConst rule {allowSynthFailures := true}
  for _ in [:residuals.length + 1] do
    let mut progress := false
    for g in residuals do
      unless ← g.isAssigned do
        let before ← Meta.saveState
        let mut ok := false
        try
          g.assumption
          ok := true
        catch _ => before.restore
        if !ok then
          for n in names do
            if !ok then
              let prior ← Meta.saveState
              try
                let rs ← g.applyConst n
                for r in rs do unless ← r.isAssigned do r.assumption
                let result ← instantiateMVars (mkMVar g)
                if result.hasMVar then throwError "retained premise left metavariables"
                ok := true
              catch _ => prior.restore
        if !ok then
          let prior ← Meta.saveState
          try
            let instanceProof ← g.withContext do synthInstance (← g.getType)
            unless ← g.checkedAssign instanceProof do throwError "native class assignment rejected"
            ok := true
          catch _ => prior.restore
        if ok then progress := true
    if !progress then break
  let unresolved ← residuals.filterM fun g => return !(← g.isAssigned)
  unless unresolved.isEmpty do
    let diagnostics ← unresolved.mapM fun g => do return toString (← Meta.ppGoal g)
    throwError "retained saturation left {unresolved.length} native residuals:\n{String.intercalate "\n---\n" diagnostics}"
  let assigned ← instantiateMVars (mkMVar goal)
  if assigned.hasMVar then throwError "retained saturation unresolved root metavariables"
/-- Native exact retained rules, transactional. -/
elab "verified_saturate " c:ident " using " a:ident "," b:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      closeRetainedDelayed goal c.getId [a.getId,b.getId]
      return []
    catch ex =>
      saved.restore
      throw ex
/-- Actual checked previously proved class witness, native deferred instance
    resolution and exact retained proof rules, transactional. -/
elab "verified_saturate_under_class " inst:ident " apply " c:ident " using " a:ident "," b:ident : tactic =>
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
          closeRetainedDelayed fresh.mvarId! c.getId [a.getId,b.getId]
          let solved ← instantiateMVars fresh
          if solved.hasMVar then throwError "verified saturation under class: unresolved result"
          mkLambdaFVars #[localInst] solved
        let candidate ← instantiateMVars (mkApp fn witness)
        if candidate.hasMVar then throwError "verified saturation under class: unresolved result metavars"
        unless ← goal.checkedAssign candidate do throwError "verified saturation under class: native assignment rejected"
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

def oldSource (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Config k t → ℝ :=
  project k t β m.E (neutralSource k t β h x d e hde)

def newSource (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Config k t → ℝ :=
  project k t β m.B (neutralSource k t β h x d e hde)

def survivingJ (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ℝ :=
  ∫ u, (newSource k t β h x d e hde m u)^2 ∂mu k t β

def shellDifference (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ℝ :=
  ∫ u, (oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u)^2 ∂mu k t β

def energyFiberProjection (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Config k t → ℝ :=
  MeasureTheory.condExp (energyFiberSigma k t m) (mu k t β) (oldSource k t β h x d e hde m)

def energyFiberResidual (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ℝ :=
  ∫ u, (oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u)^2 ∂mu k t β

/-- Unproved finite-regulator relative residual target, not a physical uniform theorem. -/
def finiteRelativeFiberTarget (k : Fin 3 → Nat) (t : Nat) (β h η : ℝ)
    (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Prop :=
  energyFiberResidual k t β h x d e hde m ≤ η * survivingJ k t β h x d e hde m


#practice {
set_option maxHeartbeats 100000 in
theorem oldSource_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (oldSource k t β h x d e hde m) ∞ (mu k t β) := by
  grind [MemLp.condExp, le_top, neutralSource_memLp_top]
#print axioms oldSource_memLp_top
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.oldSource_memLp_top then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (oldSource k t β h x d e hde m) ∞ (mu k t β) := by
  verified_two_premises MeasureTheory.MemLp.condExp using le_top, AxiomFiniteNeutralSourceTyping.neutralSource_memLp_top
#print axioms oldSource_memLp_top
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_memLp_top

#practice {
set_option maxHeartbeats 100000 in
theorem newSource_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (newSource k t β h x d e hde m) ∞ (mu k t β) := by
  grind [MemLp.condExp, le_top, neutralSource_memLp_top]
#print axioms newSource_memLp_top
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.newSource_memLp_top then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem newSource_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (newSource k t β h x d e hde m) ∞ (mu k t β) := by
  verified_two_premises MeasureTheory.MemLp.condExp using le_top, AxiomFiniteNeutralSourceTyping.neutralSource_memLp_top
#print axioms newSource_memLp_top
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print newSource_memLp_top

#practice {
set_option maxHeartbeats 100000 in
theorem energyFiberProjection_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (energyFiberProjection k t β h x d e hde m) ∞ (mu k t β) := by
  grind [MemLp.condExp, le_top, oldSource_memLp_top]
#print axioms energyFiberProjection_memLp_top
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberProjection_memLp_top then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem energyFiberProjection_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (energyFiberProjection k t β h x d e hde m) ∞ (mu k t β) := by
  verified_two_premises MeasureTheory.MemLp.condExp using le_top, AxiomFiniteNeutralSourceTyping.oldSource_memLp_top
#print axioms energyFiberProjection_memLp_top
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print energyFiberProjection_memLp_top

#practice {
set_option maxHeartbeats 100000 in
theorem oldSource_integrable (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Integrable (oldSource k t β h x d e hde m) (mu k t β) := by
  grind [MemLp.integrable, le_top, oldSource_memLp_top, finiteMu_probability]
#print axioms oldSource_integrable
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.oldSource_integrable then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_integrable (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Integrable (oldSource k t β h x d e hde m) (mu k t β) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.integrable using le_top, AxiomFiniteNeutralSourceTyping.oldSource_memLp_top
#print axioms oldSource_integrable
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_integrable

#practice {
set_option maxHeartbeats 100000 in
theorem newSource_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (newSource k t β h x d e hde m) 2 (mu k t β) := by
  grind [MemLp.mono_exponent, newSource_memLp_top, le_top, finiteMu_probability]
#print axioms newSource_memLp_two
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.newSource_memLp_two then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem newSource_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (newSource k t β h x d e hde m) 2 (mu k t β) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.mono_exponent using AxiomFiniteNeutralSourceTyping.newSource_memLp_top, le_top
#print axioms newSource_memLp_two
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print newSource_memLp_two

#practice {
set_option maxHeartbeats 100000 in
theorem newSource_squared_integrable (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Integrable (fun u : Config k t => (newSource k t β h x d e hde m u)^2) (mu k t β) := by
  grind [MemLp.integrable_sq, newSource_memLp_two]
#print axioms newSource_squared_integrable
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.newSource_squared_integrable then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem newSource_squared_integrable (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Integrable (fun u : Config k t => (newSource k t β h x d e hde m u)^2) (mu k t β) := by
  verified_chain_local MeasureTheory.MemLp.integrable_sq via AxiomFiniteNeutralSourceTyping.newSource_memLp_two
#print axioms newSource_squared_integrable
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print newSource_squared_integrable

#practice {
set_option maxHeartbeats 100000 in
theorem energyFiberDiff_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (fun u : Config k t => oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u) ∞ (mu k t β) := by
  grind [MemLp.sub, oldSource_memLp_top, energyFiberProjection_memLp_top]
#print axioms energyFiberDiff_memLp_top
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberDiff_memLp_top then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem energyFiberDiff_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (fun u : Config k t => oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u) ∞ (mu k t β) := by
  verified_two_premises MeasureTheory.MemLp.sub using AxiomFiniteNeutralSourceTyping.oldSource_memLp_top, AxiomFiniteNeutralSourceTyping.energyFiberProjection_memLp_top
#print axioms energyFiberDiff_memLp_top
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print energyFiberDiff_memLp_top

#practice {
set_option maxHeartbeats 100000 in
theorem energyFiberDiff_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (fun u : Config k t => oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u) 2 (mu k t β) := by
  grind [MemLp.mono_exponent, energyFiberDiff_memLp_top, le_top, finiteMu_probability]
#print axioms energyFiberDiff_memLp_two
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberDiff_memLp_two then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem energyFiberDiff_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (fun u : Config k t => oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u) 2 (mu k t β) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.mono_exponent using AxiomFiniteNeutralSourceTyping.energyFiberDiff_memLp_top, le_top
#print axioms energyFiberDiff_memLp_two
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print energyFiberDiff_memLp_two

#practice {
set_option maxHeartbeats 100000 in
theorem energyFiberDiff_squared_integrable (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Integrable (fun u : Config k t => (oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u)^2) (mu k t β) := by
  grind [MemLp.integrable_sq, energyFiberDiff_memLp_two]
#print axioms energyFiberDiff_squared_integrable
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberDiff_squared_integrable then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem energyFiberDiff_squared_integrable (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Integrable (fun u : Config k t => (oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u)^2) (mu k t β) := by
  verified_chain_local MeasureTheory.MemLp.integrable_sq via AxiomFiniteNeutralSourceTyping.energyFiberDiff_memLp_two
#print axioms energyFiberDiff_squared_integrable
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print energyFiberDiff_squared_integrable

#practice {
set_option maxHeartbeats 100000 in
theorem shellDiff_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (fun u : Config k t => oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u) ∞ (mu k t β) := by
  grind [MemLp.sub, oldSource_memLp_top, newSource_memLp_top]
#print axioms shellDiff_memLp_top
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.shellDiff_memLp_top then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem shellDiff_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (fun u : Config k t => oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u) ∞ (mu k t β) := by
  verified_two_premises MeasureTheory.MemLp.sub using AxiomFiniteNeutralSourceTyping.oldSource_memLp_top, AxiomFiniteNeutralSourceTyping.newSource_memLp_top
#print axioms shellDiff_memLp_top
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print shellDiff_memLp_top

#practice {
set_option maxHeartbeats 100000 in
theorem shellDiff_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (fun u : Config k t => oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u) 2 (mu k t β) := by
  grind [MemLp.mono_exponent, shellDiff_memLp_top, le_top, finiteMu_probability]
#print axioms shellDiff_memLp_two
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.shellDiff_memLp_two then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem shellDiff_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (fun u : Config k t => oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u) 2 (mu k t β) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.mono_exponent using AxiomFiniteNeutralSourceTyping.shellDiff_memLp_top, le_top
#print axioms shellDiff_memLp_two
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print shellDiff_memLp_two

#practice {
set_option maxHeartbeats 100000 in
theorem shellDiff_squared_integrable (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Integrable (fun u : Config k t => (oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u)^2) (mu k t β) := by
  grind [MemLp.integrable_sq, shellDiff_memLp_two]
#print axioms shellDiff_squared_integrable
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.shellDiff_squared_integrable then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem shellDiff_squared_integrable (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Integrable (fun u : Config k t => (oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u)^2) (mu k t β) := by
  verified_chain_local MeasureTheory.MemLp.integrable_sq via AxiomFiniteNeutralSourceTyping.shellDiff_memLp_two
#print axioms shellDiff_squared_integrable
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print shellDiff_squared_integrable

end
end AxiomFiniteNeutralSourceTyping
