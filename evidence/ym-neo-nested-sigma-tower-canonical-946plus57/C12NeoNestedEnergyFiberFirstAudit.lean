import C12NeoNestedRawSigmaAccepted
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

/-- Deterministic completion using the actual finite product-equivalence, with
    identity outside the retained coordinates. This is a factorization section
    only, not a random field or conditional-independence assertion. -/
def retainedExtension (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t))
    (w : {l // l ∈ E} → SU2) : Config k t :=
  (Equiv.piEquivPiSubtypeProd (fun l : FiniteRawLink k t => l ∈ E)
    (fun _ : FiniteRawLink k t => SU2)).symm (w, fun _ => 1)
#check retainedExtension
#print axioms retainedExtension

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem retainedPlaquetteTrace_congr (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (u v : Config k t) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (huv : ∀ l ∈ m.E, u l = v l) (hkeep : (∀ l ∈ finitePlaquette k t x d e hde, l.1 ∈ m.E) ∧ (∃ l ∈ finitePlaquette k t x d e hde, l.1 ∈ m.Q)) : preferredTrace k t x d e hde u = preferredTrace k t x d e hde v := by
  grind [preferredTrace, finitePlaquetteDefect_congr_raw]
#print axioms retainedPlaquetteTrace_congr
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print retainedPlaquetteTrace_congr

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem retainedExtension_agrees (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) (u : Config k t) : ∀ l ∈ E, u l = retainedExtension k t E (E.restrict u) l := by
  grind [retainedExtension, Equiv.piEquivPiSubtypeProd_symm_apply, Finset.restrict]
#print axioms retainedExtension_agrees
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print retainedExtension_agrees

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem componentEnergy_congr_retained (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (u v : Config k t) (huv : ∀ l ∈ m.E, u l = v l) : componentEnergy k t m u = componentEnergy k t m v := by
  grind [componentEnergy, Finset.sum_congr, retainedPlaquetteTrace_congr]
#print axioms componentEnergy_congr_retained
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print componentEnergy_congr_retained

#practice {
set_option maxHeartbeats 100000 in
theorem retainedExtension_measurable (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) : Measurable (retainedExtension k t E) := by
  grind [retainedExtension, Measurable.comp, measurable_piEquivPiSubtypeProd_symm, measurable_prodMk_right]
#print axioms retainedExtension_measurable
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.retainedExtension_measurable then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
theorem retainedExtension_measurable (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) : Measurable (retainedExtension k t E) := by
  verified_two_premises Measurable.comp using measurable_piEquivPiSubtypeProd_symm, measurable_prodMk_right
#print axioms retainedExtension_measurable
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print retainedExtension_measurable
end
end AxiomFiniteNeutralSourceTyping
