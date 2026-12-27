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


#practice {
set_option maxHeartbeats 100000 in
theorem oldSource_project_B_ae_eq_new (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : project k t β m.B (oldSource k t β h x d e hde m) =ᵐ[mu k t β] newSource k t β h x d e hde m := by
  grind [MeasureTheory.condExp_condExp_of_le, rawSigma_mask_B_le, rawSigma_le, rawSigmaTrim_sigmaFinite, finiteMu_probability]
#print axioms oldSource_project_B_ae_eq_new
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.oldSource_project_B_ae_eq_new then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_project_B_ae_eq_new (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : project k t β m.B (oldSource k t β h x d e hde m) =ᵐ[mu k t β] newSource k t β h x d e hde m := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.condExp_condExp_of_le using AxiomFiniteNeutralSourceTyping.rawSigma_mask_B_le, AxiomFiniteNeutralSourceTyping.rawSigma_le
#print axioms oldSource_project_B_ae_eq_new
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_project_B_ae_eq_new

#practice {
set_option maxHeartbeats 100000 in
theorem energyFiberProjection_ae_eq_direct (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : energyFiberProjection k t β h x d e hde m =ᵐ[mu k t β] MeasureTheory.condExp (energyFiberSigma k t m) (mu k t β) (neutralSource k t β h x d e hde) := by
  grind [MeasureTheory.condExp_condExp_of_le, energyFiberSigma_le_rawSigma, rawSigma_le, rawSigmaTrim_sigmaFinite, finiteMu_probability]
#print axioms energyFiberProjection_ae_eq_direct
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberProjection_ae_eq_direct then throwError "LEAF ISOLATION FAIL"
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
