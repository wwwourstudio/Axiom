import C12NeoNestedEnergyFiberFinalAccepted
open Lean Meta Elab Command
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
theorem oldSource_project_B_ae_eq_new (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : project k t β m.B (oldSource k t β h x d e hde m) =ᵐ[mu k t β] newSource k t β h x d e hde m := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.condExp_condExp_of_le using AxiomFiniteNeutralSourceTyping.rawSigma_mask_B_le, AxiomFiniteNeutralSourceTyping.rawSigma_le
#print axioms oldSource_project_B_ae_eq_new
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_project_B_ae_eq_new

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem energyFiberProjection_ae_eq_direct (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : energyFiberProjection k t β h x d e hde m =ᵐ[mu k t β] MeasureTheory.condExp (energyFiberSigma k t m) (mu k t β) (neutralSource k t β h x d e hde) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.condExp_condExp_of_le using AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_rawSigma, AxiomFiniteNeutralSourceTyping.rawSigma_le
#print axioms energyFiberProjection_ae_eq_direct
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print energyFiberProjection_ae_eq_direct
end
end AxiomFiniteNeutralSourceTyping

run_cmd do
  for name in [`AxiomFiniteNeutralSourceTyping.oldSource_project_B_ae_eq_new, `AxiomFiniteNeutralSourceTyping.energyFiberProjection_ae_eq_direct] do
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
