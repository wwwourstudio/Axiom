import C12NeoSourceEnergyAcceptedPrerequisites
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

theorem preferredTrace_measurable (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Measurable (preferredTrace k t x d e hde) := by
  grind [Continuous.measurable, preferredTrace_continuous]
#print axioms preferredTrace_measurable

theorem preferredTraceScaled_continuous (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ) : Continuous (fun u : Config k t => h * preferredTrace k t x d e hde u) := by
  verified_two_premises Continuous.mul using continuous_const, AxiomFiniteNeutralSourceTyping.preferredTrace_continuous
#print axioms preferredTraceScaled_continuous
set_option pp.beta true in
set_option pp.coercions.types true in
set_option pp.funBinderTypes true in
#print preferredTraceScaled_continuous
end
end AxiomFiniteNeutralSourceTyping
