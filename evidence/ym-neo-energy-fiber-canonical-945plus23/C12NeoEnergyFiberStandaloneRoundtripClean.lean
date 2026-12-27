import C12NeoFiniteTrimStandaloneRoundtripClean
import Mathlib.MeasureTheory.Function.LocallyIntegrable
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

/-- Preferred positive plaquette at source link (x,d), transverse direction e.
    This is its actual oriented trace, i.e. quaternion q_i · a_0. -/
def preferredTrace (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : ℝ :=
  1 - finitePlaquetteDefect k t u x d e hde

/-- Complement of the actual source link. -/
def sourceComplement (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t)
    (d : FiniteDirection) : Finset (FiniteRawLink k t) :=
  Finset.univ.erase (x,d)

theorem preferredTrace_continuous : ∀ (k : Fin 3 → ℕ) (t : ℕ) (x : FiniteOrigin k t)
  (d e : FiniteDirection) (hde : d ≠ e), Continuous (preferredTrace k t x d e hde) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) =>
  Continuous.sub continuous_const (finitePlaquetteDefect_continuous k t x d e hde)
#print axioms preferredTrace_continuous

theorem preferredTrace_measurable (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Measurable (preferredTrace k t x d e hde) := by
  grind [Continuous.measurable, preferredTrace_continuous]
#print axioms preferredTrace_measurable

theorem preferredTraceScaled_continuous : ∀ (k : Fin 3 → ℕ) (t : ℕ)
  (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ),
  Continuous fun (u : Config k t) => h * preferredTrace k t x d e hde u :=
fun (k : Fin 3 → ℕ) (t : ℕ) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (_h : ℝ) =>
  Continuous.mul continuous_const (preferredTrace_continuous k t x d e hde)
#print axioms preferredTraceScaled_continuous

theorem preferredTraceExp_continuous : ∀ (k : Fin 3 → ℕ) (t : ℕ) (x : FiniteOrigin k t)
  (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ),
  Continuous fun (u : Config k t) => Real.exp (h * preferredTrace k t x d e hde u) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ) =>
  Continuous.comp' Real.continuous_exp (preferredTraceScaled_continuous k t x d e hde h)
#print axioms preferredTraceExp_continuous

theorem preferredTraceExp_integrable (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Integrable (fun u : Config k t => Real.exp (h * preferredTrace k t x d e hde u)) (mu k t β) :=
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
      MeasureTheory.Integrable
        (fun (u : AxiomFiniteNeutralSourceTyping.Config k t) =>
          Real.exp (h * AxiomFiniteNeutralSourceTyping.preferredTrace k t x d e hde u))
        (AxiomFiniteNeutralSourceTyping.mu k t β) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      Continuous.integrable_of_hasCompactSupport
        (AxiomFiniteNeutralSourceTyping.preferredTraceExp_continuous k t x d e hde h)
        (HasCompactSupport.of_compactSpace fun (u : AxiomFiniteNeutralSourceTyping.Config k t) =>
          Real.exp (h * AxiomFiniteNeutralSourceTyping.preferredTrace k t x d e hde u))
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms preferredTraceExp_integrable

theorem finiteSigmaValid_sourceComplement : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d : FiniteDirection), finiteSigmaValid k t β (rawSigma k t (sourceComplement k t x d)) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d : FiniteDirection) =>
  finiteSigmaValid_rawSigma k t β hβ (sourceComplement k t x d)
#print axioms finiteSigmaValid_sourceComplement

theorem preferredTrace_defect_bounds : ∀ (k : Fin 3 → ℕ) (t : ℕ)
  (x : MassGapArchive.ConstructedDomain.FiniteOrigin k t) (d e : MassGapArchive.ConstructedDomain.FiniteDirection)
  (hde : d ≠ e) (u : AxiomFiniteNeutralSourceTyping.Config k t),
  0 ≤ MassGapArchive.ConstructedDomain.finitePlaquetteDefect k t u x d e hde ∧
    MassGapArchive.ConstructedDomain.finitePlaquetteDefect k t u x d e hde ≤ 2 :=
fun (k : Fin 3 → ℕ) (t : ℕ) (x : MassGapArchive.ConstructedDomain.FiniteOrigin k t)
    (d e : MassGapArchive.ConstructedDomain.FiniteDirection) (hde : d ≠ e)
    (u : AxiomFiniteNeutralSourceTyping.Config k t) =>
  AxiomWilsonStationaryCandidate.su2_trace_defect_bounded
    (MassGapArchive.ConstructedDomain.finitePlaquetteHolonomy k t u x d e hde)
#print axioms preferredTrace_defect_bounds

theorem preferredTrace_abs_bounds_of_defect_bounds (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) (hb : 0 ≤ finitePlaquetteDefect k t u x d e hde ∧ finitePlaquetteDefect k t u x d e hde ≤ 2) : -1 ≤ preferredTrace k t x d e hde u ∧ preferredTrace k t x d e hde u ≤ 1 := by
  grind [preferredTrace]
#print axioms preferredTrace_abs_bounds_of_defect_bounds

theorem preferredTrace_abs_bounds : ∀ (k : Fin 3 → ℕ) (t : ℕ)
  (x : MassGapArchive.ConstructedDomain.FiniteOrigin k t) (d e : MassGapArchive.ConstructedDomain.FiniteDirection)
  (hde : d ≠ e) (u : AxiomFiniteNeutralSourceTyping.Config k t),
  -1 ≤ AxiomFiniteNeutralSourceTyping.preferredTrace k t x d e hde u ∧
    AxiomFiniteNeutralSourceTyping.preferredTrace k t x d e hde u ≤ 1 :=
fun (k : Fin 3 → ℕ) (t : ℕ) (x : MassGapArchive.ConstructedDomain.FiniteOrigin k t)
    (d e : MassGapArchive.ConstructedDomain.FiniteDirection) (hde : d ≠ e)
    (u : AxiomFiniteNeutralSourceTyping.Config k t) =>
  AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds_of_defect_bounds k t x d e hde u
    (AxiomFiniteNeutralSourceTyping.preferredTrace_defect_bounds k t x d e hde u)
#print axioms preferredTrace_abs_bounds

theorem preferredTrace_abs_le_one : ∀ (k : Fin 3 → ℕ) (t : ℕ)
  (x : MassGapArchive.ConstructedDomain.FiniteOrigin k t) (d e : MassGapArchive.ConstructedDomain.FiniteDirection)
  (hde : d ≠ e) (u : AxiomFiniteNeutralSourceTyping.Config k t),
  |AxiomFiniteNeutralSourceTyping.preferredTrace k t x d e hde u| ≤ 1 :=
fun (k : Fin 3 → ℕ) (t : ℕ) (x : MassGapArchive.ConstructedDomain.FiniteOrigin k t)
    (d e : MassGapArchive.ConstructedDomain.FiniteDirection) (hde : d ≠ e)
    (u : AxiomFiniteNeutralSourceTyping.Config k t) =>
  abs_le.mpr (AxiomFiniteNeutralSourceTyping.preferredTrace_abs_bounds k t x d e hde u)
#print axioms preferredTrace_abs_le_one

end
end AxiomFiniteNeutralSourceTyping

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

/-- Literal finite retained-pair hypotheses; no assertion of physical shell geometry. -/
structure Masks (k : Fin 3 → Nat) (t : Nat) where
  E : Finset (FiniteRawLink k t)
  B : Finset (FiniteRawLink k t)
  Q : Finset (FiniteRawLink k t)
  B_sub_E : B ⊆ E
  Q_sub_E : Q ⊆ E
  Q_nonempty : Q.Nonempty

/-- Sum actual retained plaquette traces whose raw support is contained in E and meets Q.
    Each actual canonical increasing-direction plaquette counted once. -/
def componentEnergy (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (u : Config k t) : ℝ :=
  ∑ x : FiniteOrigin k t, ∑ d : FiniteDirection, ∑ e : FiniteDirection,
    if h : finiteDirectionRank d < finiteDirectionRank e then
      let hde : d ≠ e := fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he)
      if (∀ l ∈ finitePlaquette k t x d e hde, l.1 ∈ m.E) ∧
          (∃ l ∈ finitePlaquette k t x d e hde, l.1 ∈ m.Q) then
        1 - finitePlaquetteDefect k t u x d e hde
      else 0
    else 0

/-- Actual fiber information: other old coordinates together with component energy. -/
@[instance_reducible] def energyFiberSigma (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) :
    MeasurableSpace (Config k t) :=
  rawSigma k t (m.E \ m.Q) ⊔ MeasurableSpace.comap (componentEnergy k t m) inferInstance

theorem energyFiberSigma_le_of_measurable (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (hm : Measurable (componentEnergy k t m)) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [energyFiberSigma, rawSigma_le, measurable_iff_comap_le, sup_le_iff]
#print axioms energyFiberSigma_le_of_measurable

theorem componentEnergy_continuous : ∀ (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t),
  Continuous (componentEnergy k t m) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t) =>
  continuous_finsetSum Finset.univ fun (i : FiniteOrigin k t) (_a : i ∈ Finset.univ) =>
    continuous_finsetSum Finset.univ fun (i_1 : FiniteDirection) (_a : i_1 ∈ Finset.univ) =>
      continuous_finsetSum Finset.univ fun (i_2 : FiniteDirection) (_a : i_2 ∈ Finset.univ) =>
        if h : finiteDirectionRank i_1 < finiteDirectionRank i_2 then
          Eq.mpr (id (congrArg Continuous (funext fun (_a : Config k t) => dite_eq_left h)))
            (id
              (if h_1 :
                  (∀ l ∈ finitePlaquette k t i i_1 i_2 ((fun (he : i_1 = i_2) => Nat.ne_of_lt h (congrArg finiteDirectionRank he))), l.1 ∈ m.E) ∧
                    ∃ l ∈ finitePlaquette k t i i_1 i_2 ((fun (he : i_1 = i_2) => Nat.ne_of_lt h (congrArg finiteDirectionRank he))), l.1 ∈ m.Q then
                Eq.mpr (id (congrArg Continuous (funext fun (_a : Config k t) => ite_eq_left h_1)))
                  (preferredTrace_continuous k t i i_1 i_2 ((fun (he : i_1 = i_2) => Nat.ne_of_lt h (congrArg finiteDirectionRank he))))
              else
                Eq.mpr (id (congrArg Continuous (funext fun (_a : Config k t) => ite_eq_right h_1))) continuous_const))
        else Eq.mpr (id (congrArg Continuous (funext fun (_a : Config k t) => dite_eq_right h))) continuous_const
#print axioms componentEnergy_continuous

theorem componentEnergy_measurable : ∀ (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t),
  Measurable (componentEnergy k t m) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t) => Continuous.measurable (componentEnergy_continuous k t m)
#print axioms componentEnergy_measurable

theorem energyFiberSigma_le : ∀ (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t),
  energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t) =>
  energyFiberSigma_le_of_measurable k t m (componentEnergy_measurable k t m)
#print axioms energyFiberSigma_le

theorem energyFiberSigmaTrim_sigmaFinite : ∀ (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (_hβ : 0 ≤ β) (m : Masks k t), @SigmaFinite (Config k t) (energyFiberSigma k t m) (@Measure.trim (Config k t) (energyFiberSigma k t m) (inferInstance : MeasurableSpace (Config k t)) (mu k t β) (energyFiberSigma_le k t m)) :=
fun k t β hβ m =>
  @IsFiniteMeasure.toSigmaFinite (Config k t) (energyFiberSigma k t m)
    (@Measure.trim (Config k t) (energyFiberSigma k t m)
      (@inferInstance (MeasurableSpace (Config k t))
        (@MeasurableSpace.pi (FiniteRawLink k t) (fun _ => SU2) fun _ =>
          (borel SU2)))
      (mu k t β) (energyFiberSigma_le k t m))
    (@isFiniteMeasure_trim (Config k t) (energyFiberSigma k t m)
      (@inferInstance (MeasurableSpace (Config k t))
        (@MeasurableSpace.pi (FiniteRawLink k t) (fun _ => SU2) fun _ =>
          (borel SU2)))
      (mu k t β) (energyFiberSigma_le k t m)
      (@IsZeroOrProbabilityMeasure.toIsFiniteMeasure (Config k t)
        (@inferInstance (MeasurableSpace (Config k t))
          (@MeasurableSpace.pi (FiniteRawLink k t) (fun _ => SU2) fun _ =>
            (borel SU2)))
        (mu k t β)
        (@instIsZeroOrProbabilityMeasureOfIsProbabilityMeasure (Config k t)
          (@inferInstance (MeasurableSpace (Config k t))
            (@MeasurableSpace.pi (FiniteRawLink k t) (fun _ => SU2) fun _ =>
              (borel SU2)))
          (mu k t β) (finiteMu_probability k t β hβ))))
#print axioms energyFiberSigmaTrim_sigmaFinite

theorem finiteSigmaValid_energyFiberSigma : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β : ℝ),
  0 ≤ β → ∀ (m : Masks k t), finiteSigmaValid k t β (energyFiberSigma k t m) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β : ℝ) (hβ : 0 ≤ β) (m : Masks k t) =>
  Exists.intro (energyFiberSigma_le k t m) (energyFiberSigmaTrim_sigmaFinite k t β hβ m)
#print axioms finiteSigmaValid_energyFiberSigma

end
end AxiomFiniteNeutralSourceTyping
