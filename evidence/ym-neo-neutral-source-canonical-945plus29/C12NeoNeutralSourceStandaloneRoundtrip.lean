import C12NeoEnergyFiberStandaloneRoundtripClean
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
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

/-- Raw finite coordinate conditional expectation, no independence assumption. -/
def project (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (E : Finset (FiniteRawLink k t)) (F : Config k t → ℝ) : Config k t → ℝ :=
  MeasureTheory.condExp (rawSigma k t E) (mu k t β) F

/-- Genuine finite-regulator neutral mark E_i exp(h A) E_i exp(-h A). -/
def neutralMark (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : ℝ :=
  project k t β (sourceComplement k t x d) (fun v => Real.exp (h * preferredTrace k t x d e hde v)) u *
  project k t β (sourceComplement k t x d) (fun v => Real.exp (-h * preferredTrace k t x d e hde v)) u

def neutralSource (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : ℝ :=
  neutralMark k t β h x d e hde u -
    ∫ v, neutralMark k t β h x d e hde v ∂mu k t β

/- The first three L-infinity statements remain valid as Mathlib properties even
   if condExp falls back to zero. The actual finite non-fallback interpretation
   is only for β ≥ 0, with the separately proved finiteSigmaValid_sourceComplement
   (inclusion and sigma-finite trim) and preferredTraceExp_integrable for both ±h.
   The last three use the actual proved finite Wilson probability witness.
   No source independence, physical-scale or continuum estimate is asserted. -/

theorem preferredTraceExp_memLp_top : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ)
  (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e),
  MemLp (fun (u : Config k t) => Real.exp (h * preferredTrace k t x d e hde u)) ∞ (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) =>
  Continuous.memLp_top_of_hasCompactSupport (preferredTraceExp_continuous k t x d e hde h)
    (HasCompactSupport.of_compactSpace fun (u : Config k t) => Real.exp (h * preferredTrace k t x d e hde u)) (mu k t β)
#print axioms preferredTraceExp_memLp_top

theorem sourceExpProjection_memLp_top : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ)
  (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e),
  MemLp (project k t β (sourceComplement k t x d) fun (u : Config k t) => Real.exp (h * preferredTrace k t x d e hde u))
    ∞ (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) =>
  MemLp.condExp le_top (preferredTraceExp_memLp_top k t β h x d e hde)
#print axioms sourceExpProjection_memLp_top

theorem neutralMark_memLp_top : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ)
  (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e), MemLp (neutralMark k t β h x d e hde) ∞ (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) =>
  MemLp.mul (sourceExpProjection_memLp_top k t β h x d e hde) (sourceExpProjection_memLp_top k t β (-h) x d e hde)
#print axioms neutralMark_memLp_top

theorem neutralMark_integrable : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e),
      Integrable (neutralMark k t β h x d e hde) (mu k t β) :=
fun k t β h hβ x d e hde =>
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
      MeasureTheory.Integrable (AxiomFiniteNeutralSourceTyping.neutralMark k t β h x d e hde)
        (AxiomFiniteNeutralSourceTyping.mu k t β) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.integrable le_top (AxiomFiniteNeutralSourceTyping.neutralMark_memLp_top k t β h x d e hde)
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms neutralMark_integrable

theorem neutralSource_memLp_top : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e),
      MemLp (neutralSource k t β h x d e hde) ∞ (mu k t β) :=
fun k t β h hβ x d e hde =>
  let f : ∀
      [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
      MeasureTheory.MemLp (AxiomFiniteNeutralSourceTyping.neutralSource k t β h x d e hde) ⊤
        (AxiomFiniteNeutralSourceTyping.mu k t
          β) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.sub (AxiomFiniteNeutralSourceTyping.neutralMark_memLp_top k t β h x d e hde)
        (MeasureTheory.memLp_const (∫ (v : AxiomFiniteNeutralSourceTyping.Config k t),
      AxiomFiniteNeutralSourceTyping.neutralMark k t β h x d e hde
        v ∂AxiomFiniteNeutralSourceTyping.mu k t β))
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms neutralSource_memLp_top

theorem neutralSource_integrable : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e),
      Integrable (neutralSource k t β h x d e hde) (mu k t β) :=
fun k t β h hβ x d e hde =>
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
      MeasureTheory.Integrable (AxiomFiniteNeutralSourceTyping.neutralSource k t β h x d e hde)
        (AxiomFiniteNeutralSourceTyping.mu k t β) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.integrable le_top (AxiomFiniteNeutralSourceTyping.neutralSource_memLp_top k t β h hβ x d e hde)
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms neutralSource_integrable

end
end AxiomFiniteNeutralSourceTyping
