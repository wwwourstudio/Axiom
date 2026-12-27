import C12NeoActualSourceTowerAcceptedAST
open Lean Meta Elab Command Tactic
/-- Specialize only syntactic declaration binders; do not unfold the terminal proposition. -/
partial def specializeRetainedStrict (e : Expr) (ty : Expr) : MetaM Expr := do
  match ty.consumeMData with
  | .forallE name domain body bi =>
    let arg ← do
      if let some decl := (← getLCtx).findFromUserName? name then
        if ← isDefEq decl.type domain then pure decl.toExpr
        else throwError "retained strict: local binder type mismatch"
      else if bi.isInstImplicit then synthInstance domain
      else if ← isProp domain then
        let m ← mkFreshExprMVar domain
        m.mvarId!.assumption
        instantiateMVars m
      else throwError "retained strict: missing exact named binder {name}"
    specializeRetainedStrict (mkApp e arg) (body.instantiate1 arg)
  | _ => pure e
/-- Generic native composition of two exact retained terms specialized by
    their syntactic local declaration binders. No repeated theorem search,
    no custom proof term beyond native checked application. -/
elab "verified_compose_retained " c:ident " using " a:ident "," b:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      goal.withContext do
        let ca ← mkConstWithFreshMVarLevels a.getId
        let pa ← specializeRetainedStrict ca (← inferType ca)
        let cb ← mkConstWithFreshMVarLevels b.getId
        let pb ← specializeRetainedStrict cb (← inferType cb)
        let candidate ← mkAppM c.getId #[pa,pb]
        unless ← isDefEq (← inferType candidate) (← goal.getType) do
          throwError "native composition result mismatch"
        let result ← instantiateMVars candidate
        if result.hasMVar then throwError "native composition unresolved metavariables"
        unless ← goal.checkedAssign result do throwError "native composition assignment rejected"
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


set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (oldSource k t β h x d e hde m) 2 (mu k t β) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.mono_exponent using AxiomFiniteNeutralSourceTyping.oldSource_memLp_top, le_top
#print axioms oldSource_memLp_two
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_memLp_two

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem energyFiberProjection_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (energyFiberProjection k t β h x d e hde m) 2 (mu k t β) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.mono_exponent using AxiomFiniteNeutralSourceTyping.energyFiberProjection_memLp_top, le_top
#print axioms energyFiberProjection_memLp_two
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print energyFiberProjection_memLp_two

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_B_condExpL2_ae_eq_project (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] project k t β m.B (oldSource k t β h x d e hde m) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.condExpL2_ae_eq_condExp using AxiomFiniteNeutralSourceTyping.rawSigma_le, AxiomFiniteNeutralSourceTyping.oldSource_memLp_two
#print axioms oldSource_B_condExpL2_ae_eq_project
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_B_condExpL2_ae_eq_project

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_fiber_condExpL2_ae_eq_projection (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (energyFiberSigma_le k t m) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] energyFiberProjection k t β h x d e hde m := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.condExpL2_ae_eq_condExp using AxiomFiniteNeutralSourceTyping.energyFiberSigma_le, AxiomFiniteNeutralSourceTyping.oldSource_memLp_two
#print axioms oldSource_fiber_condExpL2_ae_eq_projection
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_fiber_condExpL2_ae_eq_projection

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_B_condExpL2_ae_eq_new (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] newSource k t β h x d e hde m := by
  verified_compose_retained Filter.EventuallyEq.trans using AxiomFiniteNeutralSourceTyping.oldSource_B_condExpL2_ae_eq_project, AxiomFiniteNeutralSourceTyping.oldSource_project_B_ae_eq_new
#print axioms oldSource_B_condExpL2_ae_eq_new
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_B_condExpL2_ae_eq_new
end
end AxiomFiniteNeutralSourceTyping

run_cmd do
  for name in [`AxiomFiniteNeutralSourceTyping.oldSource_memLp_two, `AxiomFiniteNeutralSourceTyping.energyFiberProjection_memLp_two, `AxiomFiniteNeutralSourceTyping.oldSource_B_condExpL2_ae_eq_project, `AxiomFiniteNeutralSourceTyping.oldSource_fiber_condExpL2_ae_eq_projection] do
    let .thmInfo info ← getConstInfo name | throwError "not theorem"
    liftTermElabM do
      lambdaTelescope info.value fun vars body => do
        let args := body.getAppArgs
        let fn := body.getAppFn
        unless fn.isLambda && args.size == 1 do throwError "native proof AST not single lambda application"
        let target ← inferType (mkAppN (mkConst name) vars)
        let cls ← inferType args[0]!
        let foldedType ← withLocalDecl `retainedInstance BinderInfo.instImplicit cls fun inst => do
          mkForallFVars #[inst] target
        unless ← isDefEq foldedType (← inferType fn) do throwError "class lambda type not definitionally equal to declared target"
        let opts := (← getOptions).setBool `pp.beta false |>.setBool `pp.funBinderTypes true |>.setBool `pp.coercions.types true |>.setBool `pp.proofs true
        let tyFmt ← withOptions (fun _ => opts) (ppExpr foldedType)
        let fnFmt ← withOptions (fun _ => opts) (ppExpr fn)
        let argFmt ← withOptions (fun _ => opts) (ppExpr args[0]!)
        logInfo m!"NATIVE_AST {name}\nNATIVE_FOLD_DEF_EQ PASS\nNATIVE_TYPE_BEGIN\n{tyFmt}\nNATIVE_TYPE_END\nNATIVE_FN_BEGIN\n{fnFmt}\nNATIVE_FN_END\nNATIVE_ARG_BEGIN\n{argFmt}\nNATIVE_ARG_END"
