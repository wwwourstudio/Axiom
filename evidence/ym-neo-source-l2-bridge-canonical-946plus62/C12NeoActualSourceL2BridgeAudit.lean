import C12NeoActualSourceTowerAcceptedAST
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
theorem oldSource_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (oldSource k t β h x d e hde m) 2 (mu k t β) := by
  grind [MemLp.mono_exponent, oldSource_memLp_top, le_top, finiteMu_probability]
#print axioms oldSource_memLp_two
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.oldSource_memLp_two then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (oldSource k t β h x d e hde m) 2 (mu k t β) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.mono_exponent using AxiomFiniteNeutralSourceTyping.oldSource_memLp_top, le_top
#print axioms oldSource_memLp_two
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_memLp_two

#practice {
set_option maxHeartbeats 100000 in
theorem energyFiberProjection_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (energyFiberProjection k t β h x d e hde m) 2 (mu k t β) := by
  grind [MemLp.mono_exponent, energyFiberProjection_memLp_top, le_top, finiteMu_probability]
#print axioms energyFiberProjection_memLp_two
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberProjection_memLp_two then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem energyFiberProjection_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (energyFiberProjection k t β h x d e hde m) 2 (mu k t β) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.mono_exponent using AxiomFiniteNeutralSourceTyping.energyFiberProjection_memLp_top, le_top
#print axioms energyFiberProjection_memLp_two
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print energyFiberProjection_memLp_two

#practice {
set_option maxHeartbeats 100000 in
theorem oldSource_B_condExpL2_ae_eq_project (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] project k t β m.B (oldSource k t β h x d e hde m) := by
  grind [MemLp.condExpL2_ae_eq_condExp, oldSource_memLp_two, rawSigma_le, finiteMu_probability]
#print axioms oldSource_B_condExpL2_ae_eq_project
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.oldSource_B_condExpL2_ae_eq_project then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_B_condExpL2_ae_eq_project (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] project k t β m.B (oldSource k t β h x d e hde m) := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.condExpL2_ae_eq_condExp using AxiomFiniteNeutralSourceTyping.rawSigma_le, AxiomFiniteNeutralSourceTyping.oldSource_memLp_two
#print axioms oldSource_B_condExpL2_ae_eq_project
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_B_condExpL2_ae_eq_project

#practice {
set_option maxHeartbeats 100000 in
theorem oldSource_fiber_condExpL2_ae_eq_projection (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (energyFiberSigma_le k t m) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] energyFiberProjection k t β h x d e hde m := by
  grind [MemLp.condExpL2_ae_eq_condExp, oldSource_memLp_two, energyFiberSigma_le, finiteMu_probability]
#print axioms oldSource_fiber_condExpL2_ae_eq_projection
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.oldSource_fiber_condExpL2_ae_eq_projection then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_fiber_condExpL2_ae_eq_projection (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (energyFiberSigma_le k t m) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] energyFiberProjection k t β h x d e hde m := by
  verified_saturate_under_class AxiomFiniteNeutralSourceTyping.finiteMu_probability apply MeasureTheory.MemLp.condExpL2_ae_eq_condExp using AxiomFiniteNeutralSourceTyping.energyFiberSigma_le, AxiomFiniteNeutralSourceTyping.oldSource_memLp_two
#print axioms oldSource_fiber_condExpL2_ae_eq_projection
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_fiber_condExpL2_ae_eq_projection

#practice {
set_option maxHeartbeats 100000 in
theorem oldSource_B_condExpL2_ae_eq_new (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] newSource k t β h x d e hde m := by
  grind [Filter.EventuallyEq.trans, oldSource_B_condExpL2_ae_eq_project, oldSource_project_B_ae_eq_new]
#print axioms oldSource_B_condExpL2_ae_eq_new
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.oldSource_B_condExpL2_ae_eq_new then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem oldSource_B_condExpL2_ae_eq_new (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] newSource k t β h x d e hde m := by
  verified_saturate Filter.EventuallyEq.trans using AxiomFiniteNeutralSourceTyping.oldSource_B_condExpL2_ae_eq_project, AxiomFiniteNeutralSourceTyping.oldSource_project_B_ae_eq_new
#print axioms oldSource_B_condExpL2_ae_eq_new
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print oldSource_B_condExpL2_ae_eq_new
end
end AxiomFiniteNeutralSourceTyping
