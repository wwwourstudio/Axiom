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
