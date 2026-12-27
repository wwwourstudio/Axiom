import C12NeoNeutralSourceStandaloneRoundtrip
import Mathlib.MeasureTheory.Function.L2Space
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

def oldSource (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Config k t → ℝ :=
  project k t β m.E (neutralSource k t β h x d e hde)

def newSource (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Config k t → ℝ :=
  project k t β m.B (neutralSource k t β h x d e hde)

def survivingJ (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ℝ :=
  ∫ u, (newSource k t β h x d e hde m u)^2 ∂mu k t β

def shellDifference (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ℝ :=
  ∫ u, (oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u)^2 ∂mu k t β

def energyFiberProjection (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Config k t → ℝ :=
  MeasureTheory.condExp (energyFiberSigma k t m) (mu k t β) (oldSource k t β h x d e hde m)

def energyFiberResidual (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ℝ :=
  ∫ u, (oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u)^2 ∂mu k t β

/-- Unproved finite-regulator relative residual target, not a physical uniform theorem. -/
def finiteRelativeFiberTarget (k : Fin 3 → Nat) (t : Nat) (β h η : ℝ)
    (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Prop :=
  energyFiberResidual k t β h x d e hde m ≤ η * survivingJ k t β h x d e hde m

/-- Actual retained-link adjacency, through a canonical plaquette entirely retained in E. -/
def retainedAdjacent (k : Fin 3 → Nat) (t : Nat) (m : Masks k t)
    (a b : FiniteRawLink k t) : Prop :=
  a ≠ b ∧ a ∈ m.E ∧ b ∈ m.E ∧
    ∃ (y : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e),
      finiteDirectionRank d < finiteDirectionRank e ∧
      (∀ l ∈ finitePlaquette k t y d e hde, l.1 ∈ m.E) ∧
      (∃ s, (a,s) ∈ finitePlaquette k t y d e hde) ∧
      (∃ s, (b,s) ∈ finitePlaquette k t y d e hde)

/-- Concrete finite geometry obligations: free source, entire incident plaquette stencil
    disjoint selected component, and induced selected-component connectedness.
    This is not the all-original-time v78 matched shell geometry. -/
def finiteComponentGeometry (k : Fin 3 → Nat) (t : Nat)
    (x : FiniteOrigin k t) (d : FiniteDirection) (m : Masks k t) : Prop :=
  (x,d) ∉ m.E ∧
  (∀ (y : FiniteOrigin k t) (a b : FiniteDirection) (hab : a ≠ b),
    finiteDirectionRank a < finiteDirectionRank b →
    (∃ s, ((x,d),s) ∈ finitePlaquette k t y a b hab) →
    ∀ l ∈ finitePlaquette k t y a b hab, l.1 ∉ m.Q) ∧
  (∀ a ∈ m.Q, ∀ b ∈ m.Q,
    Relation.ReflTransGen (fun a b => a ∈ m.Q ∧ b ∈ m.Q ∧ retainedAdjacent k t m a b) a b)

/-- Explicit validation gates; none is introduced as an assumption or claimed proved here. -/
def finiteSourceValidity (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Prop :=
  0 ≤ β ∧ IsProbabilityMeasure (mu k t β) ∧
  finiteComponentGeometry k t x d m ∧
  finiteSigmaValid k t β (rawSigma k t (sourceComplement k t x d)) ∧
  finiteSigmaValid k t β (rawSigma k t m.E) ∧
  finiteSigmaValid k t β (rawSigma k t m.B) ∧
  finiteSigmaValid k t β (energyFiberSigma k t m) ∧
  Measurable (preferredTrace k t x d e hde) ∧
  Measurable (componentEnergy k t m) ∧
  rawSigma k t (sourceComplement k t x d) ≤ (inferInstance : MeasurableSpace (Config k t)) ∧
  rawSigma k t m.E ≤ (inferInstance : MeasurableSpace (Config k t)) ∧
  rawSigma k t m.B ≤ (inferInstance : MeasurableSpace (Config k t)) ∧
  energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) ∧
  Integrable (fun u => Real.exp (h * preferredTrace k t x d e hde u)) (mu k t β) ∧
  Integrable (fun u => Real.exp (-h * preferredTrace k t x d e hde u)) (mu k t β) ∧
  Integrable (neutralMark k t β h x d e hde) (mu k t β) ∧
  Integrable (neutralSource k t β h x d e hde) (mu k t β) ∧
  Integrable (oldSource k t β h x d e hde m) (mu k t β) ∧
  Integrable (fun u => (newSource k t β h x d e hde m u)^2) (mu k t β) ∧
  Integrable (fun u => (oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u)^2) (mu k t β)

/- All predictor/moment statements below have explicit β ≥ 0 and use the
   already verified finite raw/fiber sigma validity and genuine source
   integrability. The actual squared integrands are finite, so the definitions
   are not interpreted through an integrability fallback. The final validation
   theorem assumes the exact finiteComponentGeometry explicitly; it does not
   prove existence of such a mask, the original-time physical geometry,
   finiteRelativeFiberTarget, a cutoff-uniform estimate, or the continuum gap. -/

theorem oldSource_memLp_top : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      MemLp (oldSource k t β h x d e hde m) ∞ (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e)
    (_m : Masks k t) =>
  MemLp.condExp le_top (neutralSource_memLp_top k t β h hβ x d e hde)
#print axioms oldSource_memLp_top

theorem newSource_memLp_top : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      MemLp (newSource k t β h x d e hde m) ∞ (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e)
    (_m : Masks k t) =>
  MemLp.condExp le_top (neutralSource_memLp_top k t β h hβ x d e hde)
#print axioms newSource_memLp_top

theorem energyFiberProjection_memLp_top : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      MemLp (energyFiberProjection k t β h x d e hde m) ∞ (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e)
    (m : Masks k t) =>
  MemLp.condExp le_top (oldSource_memLp_top k t β h hβ x d e hde m)
#print axioms energyFiberProjection_memLp_top

theorem oldSource_integrable : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      Integrable (oldSource k t β h x d e hde m) (mu k t β) :=
fun k t β h hβ x d e hde m =>
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
      MeasureTheory.Integrable (AxiomFiniteNeutralSourceTyping.oldSource k t β h x d e hde m)
        (AxiomFiniteNeutralSourceTyping.mu k t β) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.integrable le_top (AxiomFiniteNeutralSourceTyping.oldSource_memLp_top k t β h hβ x d e hde m)
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms oldSource_integrable

theorem newSource_memLp_two : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      MemLp (newSource k t β h x d e hde m) 2 (mu k t β) :=
fun k t β h hβ x d e hde m =>
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
      MeasureTheory.MemLp (AxiomFiniteNeutralSourceTyping.newSource k t β h x d e hde m) 2
        (AxiomFiniteNeutralSourceTyping.mu k t β) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.mono_exponent (AxiomFiniteNeutralSourceTyping.newSource_memLp_top k t β h hβ x d e hde m) le_top
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms newSource_memLp_two

theorem newSource_squared_integrable : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      Integrable (fun (u : Config k t) => newSource k t β h x d e hde m u ^ 2) (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e)
    (m : Masks k t) =>
  MemLp.integrable_sq (newSource_memLp_two k t β h hβ x d e hde m)
#print axioms newSource_squared_integrable

theorem energyFiberDiff_memLp_top : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      MemLp (fun (u : Config k t) => oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u) ∞
        (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e)
    (m : Masks k t) =>
  MemLp.sub (oldSource_memLp_top k t β h hβ x d e hde m) (energyFiberProjection_memLp_top k t β h hβ x d e hde m)
#print axioms energyFiberDiff_memLp_top

theorem energyFiberDiff_memLp_two : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      MemLp (fun (u : Config k t) => oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u) 2
        (mu k t β) :=
fun k t β h hβ x d e hde m =>
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
      MeasureTheory.MemLp
        (fun (u : AxiomFiniteNeutralSourceTyping.Config k t) =>
          AxiomFiniteNeutralSourceTyping.oldSource k t β h x d e hde m u -
            AxiomFiniteNeutralSourceTyping.energyFiberProjection k t β h x d e hde m u)
        2 (AxiomFiniteNeutralSourceTyping.mu k t β) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.mono_exponent (AxiomFiniteNeutralSourceTyping.energyFiberDiff_memLp_top k t β h hβ x d e hde m)
        le_top
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms energyFiberDiff_memLp_two

theorem energyFiberDiff_squared_integrable : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      Integrable
        (fun (u : Config k t) => (oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u) ^ 2)
        (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e)
    (m : Masks k t) =>
  MemLp.integrable_sq (energyFiberDiff_memLp_two k t β h hβ x d e hde m)
#print axioms energyFiberDiff_squared_integrable

theorem shellDiff_memLp_top : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      MemLp (fun (u : Config k t) => oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u) ∞ (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e)
    (m : Masks k t) =>
  MemLp.sub (oldSource_memLp_top k t β h hβ x d e hde m) (newSource_memLp_top k t β h hβ x d e hde m)
#print axioms shellDiff_memLp_top

theorem shellDiff_memLp_two : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      MemLp (fun (u : Config k t) => oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u) 2 (mu k t β) :=
fun k t β h hβ x d e hde m =>
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
      MeasureTheory.MemLp
        (fun (u : AxiomFiniteNeutralSourceTyping.Config k t) =>
          AxiomFiniteNeutralSourceTyping.oldSource k t β h x d e hde m u -
            AxiomFiniteNeutralSourceTyping.newSource k t β h x d e hde m u)
        2 (AxiomFiniteNeutralSourceTyping.mu k t β) :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.MemLp.mono_exponent (AxiomFiniteNeutralSourceTyping.shellDiff_memLp_top k t β h hβ x d e hde m) le_top
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms shellDiff_memLp_two

theorem shellDiff_squared_integrable : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      Integrable (fun (u : Config k t) => (oldSource k t β h x d e hde m u - newSource k t β h x d e hde m u) ^ 2)
        (mu k t β) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e)
    (m : Masks k t) =>
  MemLp.integrable_sq (shellDiff_memLp_two k t β h hβ x d e hde m)
#print axioms shellDiff_squared_integrable

theorem finiteSourceValidity_of_geometry : ∀ (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ),
  0 ≤ β →
    ∀ (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t),
      finiteComponentGeometry k t x d m → finiteSourceValidity k t β h x d e hde m :=
fun (k : Fin 3 → ℕ) (t : ℕ) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e)
    (m : Masks k t) (hgeom : finiteComponentGeometry k t x d m) =>
  ⟨hβ,
    ⟨finiteMu_probability k t β hβ,
      ⟨hgeom,
        ⟨finiteSigmaValid_sourceComplement k t β hβ x d,
          ⟨finiteSigmaValid_rawSigma k t β hβ m.E,
            ⟨finiteSigmaValid_rawSigma k t β hβ m.B,
              ⟨finiteSigmaValid_energyFiberSigma k t β hβ m,
                ⟨preferredTrace_measurable k t x d e hde,
                  ⟨componentEnergy_measurable k t m,
                    ⟨rawSigma_le k t (sourceComplement k t x d),
                      ⟨rawSigma_le k t m.E,
                        ⟨rawSigma_le k t m.B,
                          ⟨energyFiberSigma_le k t m,
                            ⟨preferredTraceExp_integrable k t β h hβ x d e hde,
                              ⟨preferredTraceExp_integrable k t β (-h) hβ x d e hde,
                                ⟨neutralMark_integrable k t β h hβ x d e hde,
                                  ⟨neutralSource_integrable k t β h hβ x d e hde,
                                    ⟨oldSource_integrable k t β h hβ x d e hde m,
                                      ⟨newSource_squared_integrable k t β h hβ x d e hde m,
                                        energyFiberDiff_squared_integrable k t β h hβ x d e hde m⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩
#print axioms finiteSourceValidity_of_geometry

end
end AxiomFiniteNeutralSourceTyping
