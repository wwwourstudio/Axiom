import C12NeoMinimalRawSigmaStandaloneBeta
import Mathlib.MeasureTheory.Measure.Trim
namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩

/- The actual finite Wilson measure is a probability when β is nonnegative. -/
set_option maxHeartbeats 100000 in
theorem finiteMu_probability (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) : IsProbabilityMeasure (mu k t β) := by
  grind [finiteWilsonMeasure_probability, mu]
#print axioms finiteMu_probability

/-- Actual finite trim of the selected raw σ field is σ-finite under the proved normalization. -/
theorem rawSigmaTrim_sigmaFinite : ∀ (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (_hβ : 0 ≤ β) (E : Finset (FiniteRawLink k t)), @SigmaFinite (Config k t) (rawSigma k t E) (@Measure.trim (Config k t) (rawSigma k t E) (inferInstance : MeasurableSpace (Config k t)) (mu k t β) (rawSigma_le k t E)) :=
fun k t β hβ E =>
  @MeasureTheory.IsFiniteMeasure.toSigmaFinite (AxiomFiniteNeutralSourceTyping.Config k t)
    (AxiomFiniteNeutralSourceTyping.rawSigma k t E)
    (@MeasureTheory.Measure.trim (AxiomFiniteNeutralSourceTyping.Config k t)
      (AxiomFiniteNeutralSourceTyping.rawSigma k t E)
      (@inferInstance (MeasurableSpace (AxiomFiniteNeutralSourceTyping.Config k t))
        (@MeasurableSpace.pi (MassGapArchive.ConstructedDomain.FiniteRawLink k t)
          (fun _ => AxiomWilsonStationaryCandidate.SU2) fun _ =>
          (borel AxiomWilsonStationaryCandidate.SU2)))
      (AxiomFiniteNeutralSourceTyping.mu k t β) (AxiomFiniteNeutralSourceTyping.rawSigma_le k t E))
    (@MeasureTheory.isFiniteMeasure_trim (AxiomFiniteNeutralSourceTyping.Config k t)
      (AxiomFiniteNeutralSourceTyping.rawSigma k t E)
      (@inferInstance (MeasurableSpace (AxiomFiniteNeutralSourceTyping.Config k t))
        (@MeasurableSpace.pi (MassGapArchive.ConstructedDomain.FiniteRawLink k t)
          (fun _ => AxiomWilsonStationaryCandidate.SU2) fun _ =>
          (borel AxiomWilsonStationaryCandidate.SU2)))
      (AxiomFiniteNeutralSourceTyping.mu k t β) (AxiomFiniteNeutralSourceTyping.rawSigma_le k t E)
      (@MeasureTheory.IsZeroOrProbabilityMeasure.toIsFiniteMeasure (AxiomFiniteNeutralSourceTyping.Config k t)
        (@inferInstance (MeasurableSpace (AxiomFiniteNeutralSourceTyping.Config k t))
          (@MeasurableSpace.pi (MassGapArchive.ConstructedDomain.FiniteRawLink k t)
            (fun _ => AxiomWilsonStationaryCandidate.SU2) fun _ =>
            (borel AxiomWilsonStationaryCandidate.SU2)))
        (AxiomFiniteNeutralSourceTyping.mu k t β)
        (@MeasureTheory.instIsZeroOrProbabilityMeasureOfIsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.Config k t)
          (@inferInstance (MeasurableSpace (AxiomFiniteNeutralSourceTyping.Config k t))
            (@MeasurableSpace.pi (MassGapArchive.ConstructedDomain.FiniteRawLink k t)
              (fun _ => AxiomWilsonStationaryCandidate.SU2) fun _ =>
              (borel AxiomWilsonStationaryCandidate.SU2)))
          (AxiomFiniteNeutralSourceTyping.mu k t β) (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ))))
#print axioms rawSigmaTrim_sigmaFinite

/-- Exact finite non-fallback sigma condition from the prior V4. -/
def finiteSigmaValid (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (s : MeasurableSpace (Config k t)) : Prop :=
  let m0 : MeasurableSpace (Config k t) :=
    @MeasurableSpace.pi (FiniteRawLink k t) (fun _ => SU2) (fun _ => borel SU2)
  ∃ hs : s ≤ m0,
    @SigmaFinite (Config k t) s (@Measure.trim (Config k t) s m0 (mu k t β) hs)

/-- The exact selected raw sigma condition, not source integrability or physical C12. -/
theorem finiteSigmaValid_rawSigma : ∀ (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (_hβ : 0 ≤ β) (E : Finset (FiniteRawLink k t)), finiteSigmaValid k t β (rawSigma k t E) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β : ℝ) (hβ : 0 ≤ β) (E : Finset (FiniteRawLink k t)) =>
  Exists.intro (rawSigma_le k t E) (rawSigmaTrim_sigmaFinite k t β hβ E)
#print axioms finiteSigmaValid_rawSigma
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
/-- Preferred positive plaquette at source link (x,d), transverse direction e.
    This is its actual oriented trace, i.e. quaternion q_i · a_0. -/
def preferredTrace (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : ℝ :=
  1 - finitePlaquetteDefect k t u x d e hde

/-- Complement of the actual source link. -/
def sourceComplement (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t)
    (d : FiniteDirection) : Finset (FiniteRawLink k t) :=
  Finset.univ.erase (x,d)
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

#print axioms preferredTrace
#print axioms sourceComplement
#print axioms componentEnergy
#print axioms energyFiberSigma
end
end AxiomFiniteNeutralSourceTyping
