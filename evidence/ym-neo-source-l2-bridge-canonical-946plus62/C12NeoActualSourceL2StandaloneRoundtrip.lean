import C12NeoNestedSigmaTowerStandaloneRoundtripClean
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

/- Actual finite Wilson L² projection representatives under β ≥ 0. Both
   projectors are identified a.e. with the already-defined canonical sources;
   no relation B ≤ fiber, uniform rate, or physical decrement is asserted. -/

theorem oldSource_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (oldSource k t β h x d e hde m) 2 (mu k t β) :=
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
    MemLp (oldSource k t β h x d e hde m) 2 (mu k t β) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.mono_exponent (AxiomFiniteNeutralSourceTyping.oldSource_memLp_top k t β h hβ x d e hde m) le_top
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms oldSource_memLp_two

theorem energyFiberProjection_memLp_two (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : MemLp (energyFiberProjection k t β h x d e hde m) 2 (mu k t β) :=
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
    MemLp (energyFiberProjection k t β h x d e hde m) 2 (mu k t β) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.mono_exponent
        (AxiomFiniteNeutralSourceTyping.energyFiberProjection_memLp_top k t β h hβ x d e hde m) le_top
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms energyFiberProjection_memLp_two

theorem oldSource_B_condExpL2_ae_eq_project (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] project k t β m.B (oldSource k t β h x d e hde m) :=
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
    ((MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] project k t β m.B (oldSource k t β h x d e hde m) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.condExpL2_ae_eq_condExp (AxiomFiniteNeutralSourceTyping.rawSigma_le k t m.B)
        (AxiomFiniteNeutralSourceTyping.oldSource_memLp_two k t β h hβ x d e hde m)
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms oldSource_B_condExpL2_ae_eq_project

theorem oldSource_fiber_condExpL2_ae_eq_projection (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (energyFiberSigma_le k t m) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] energyFiberProjection k t β h x d e hde m :=
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
    ((MeasureTheory.condExpL2 ℝ ℝ (energyFiberSigma_le k t m) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] energyFiberProjection k t β h x d e hde m :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.condExpL2_ae_eq_condExp (AxiomFiniteNeutralSourceTyping.energyFiberSigma_le k t m)
        (AxiomFiniteNeutralSourceTyping.oldSource_memLp_two k t β h hβ x d e hde m)
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms oldSource_fiber_condExpL2_ae_eq_projection

theorem oldSource_B_condExpL2_ae_eq_new (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] newSource k t β h x d e hde m :=
  Filter.EventuallyEq.trans (oldSource_B_condExpL2_ae_eq_project k t β h hβ x d e hde m)
    (oldSource_project_B_ae_eq_new k t β h hβ x d e hde m)
#print axioms oldSource_B_condExpL2_ae_eq_new

end
end AxiomFiniteNeutralSourceTyping
