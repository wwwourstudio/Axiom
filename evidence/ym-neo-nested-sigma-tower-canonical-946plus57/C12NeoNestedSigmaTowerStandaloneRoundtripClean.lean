import C12NeoSourcePredictorValidityStandaloneRoundtripClean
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

/- Actual nested finite-coordinate sigma fields; both B and the energy fiber
   are sub-sigma fields of E. No B ⊆ E \ Q or B ≤ energyFiberSigma premise
   is supplied by Masks, hence no such relation is asserted. The deterministic
   identity completion is only an exact measurable factorization section.
   Both tower identities are almost everywhere for the actual finite Wilson μ,
   β ≥ 0; separately proved sigma inclusion/trim and source integrability
   justify the non-fallback interpretation. No independence or physical estimate. -/

theorem rawRestrict_factorization (k : Fin 3 → Nat) (t : Nat) (E F : Finset (FiniteRawLink k t)) (hFE : F ⊆ E) : (F.restrict (π := fun _ : FiniteRawLink k t => SU2)) = (Finset.restrict₂ (π := fun _ : FiniteRawLink k t => SU2) hFE) ∘ E.restrict := by
  grind [Finset.restrict₂_comp_restrict]
#print axioms rawRestrict_factorization

theorem rawSigma_mono : ∀ (k : Fin 3 → ℕ) (t : ℕ) (E F : Finset (FiniteRawLink k t)),
  F ⊆ E → rawSigma k t F ≤ rawSigma k t E :=
fun (k : Fin 3 → ℕ) (t : ℕ) (E F : Finset (FiniteRawLink k t)) (hFE : F ⊆ E) =>
  MeasurableSpace.comap_le_comap_of_eq_comp (Finset.restrict₂ (π := fun _ : FiniteRawLink k t => SU2) hFE) (Finset.measurable_restrict₂ (X := fun _ : FiniteRawLink k t => SU2) hFE)
    (rawRestrict_factorization k t E F hFE)
#print axioms rawSigma_mono

theorem rawSigma_mask_B_le (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : rawSigma k t m.B ≤ rawSigma k t m.E := by
  grind [rawSigma_mono, Masks.B_sub_E]
#print axioms rawSigma_mask_B_le

theorem rawSigma_mask_erased_le (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : rawSigma k t (m.E \ m.Q) ≤ rawSigma k t m.E := by
  grind [rawSigma_mono, Finset.sdiff_subset]
#print axioms rawSigma_mask_erased_le

/-- Deterministic completion using the actual finite product-equivalence, with
    identity outside the retained coordinates. This is a factorization section
    only, not a random field or conditional-independence assertion. -/
def retainedExtension (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t))
    (w : {l // l ∈ E} → SU2) : Config k t :=
  (Equiv.piEquivPiSubtypeProd (fun l : FiniteRawLink k t => l ∈ E)
    (fun _ : FiniteRawLink k t => SU2)).symm (w, fun _ => 1)

theorem retainedPlaquetteTrace_congr (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (u v : Config k t) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (huv : ∀ l ∈ m.E, u l = v l) (hkeep : (∀ l ∈ finitePlaquette k t x d e hde, l.1 ∈ m.E) ∧ (∃ l ∈ finitePlaquette k t x d e hde, l.1 ∈ m.Q)) : preferredTrace k t x d e hde u = preferredTrace k t x d e hde v := by
  grind [preferredTrace, finitePlaquetteDefect_congr_raw]
#print axioms retainedPlaquetteTrace_congr

theorem retainedExtension_agrees_coordinate (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) (u : Config k t) (l : FiniteRawLink k t) (hl : l ∈ E) : u l = retainedExtension k t E (E.restrict u) l := by
  simp [retainedExtension, Equiv.piEquivPiSubtypeProd_symm_apply, Finset.restrict, hl]
#print axioms retainedExtension_agrees_coordinate

theorem retainedExtension_agrees : ∀ (k : Fin 3 → ℕ) (t : ℕ)
  (E : Finset (FiniteRawLink k t)) (u : Config k t), ∀ l ∈ E, u l = retainedExtension k t E (E.restrict u) l :=
fun (k : Fin 3 → ℕ) (t : ℕ) (E : Finset (FiniteRawLink k t)) (u : Config k t) (l : FiniteRawLink k t) (a : l ∈ E) =>
  retainedExtension_agrees_coordinate k t E u l a
#print axioms retainedExtension_agrees

theorem retainedExtension_measurable : ∀ (k : Fin 3 → ℕ) (t : ℕ)
  (E : Finset (FiniteRawLink k t)), Measurable (retainedExtension k t E) :=
fun (k : Fin 3 → ℕ) (t : ℕ) (E : Finset (FiniteRawLink k t)) =>
  Measurable.comp (measurable_piEquivPiSubtypeProd_symm (fun (_i : FiniteRawLink k t) => SU2) (Membership.mem E))
    measurable_prodMk_right
#print axioms retainedExtension_measurable

theorem componentEnergy_congr_retained : ∀ (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t)
  (u v : Config k t), (∀ l ∈ m.E, u l = v l) → componentEnergy k t m u = componentEnergy k t m v :=
fun (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t) (u v : Config k t) (huv : ∀ l ∈ m.E, u l = v l) =>
  id
    (Finset.sum_congr (Eq.refl Finset.univ) fun (x : FiniteOrigin k t) (_a : x ∈ Finset.univ) =>
      Finset.sum_congr (Eq.refl Finset.univ) fun (x_1 : FiniteDirection) (_a : x_1 ∈ Finset.univ) =>
        Finset.sum_congr (Eq.refl Finset.univ) fun (x_2 : FiniteDirection) (_a : x_2 ∈ Finset.univ) =>
          if h : finiteDirectionRank x_1 < finiteDirectionRank x_2 then
            Eq.mpr (id (congr (congrArg Eq (dite_eq_left h)) (dite_eq_left h)))
              (id
                (if h_1 :
                    (∀ l ∈ finitePlaquette k t x x_1 x_2 ((fun (he : x_1 = x_2) => Nat.ne_of_lt h (congrArg finiteDirectionRank he))), l.1 ∈ m.E) ∧
                      ∃ l ∈ finitePlaquette k t x x_1 x_2 ((fun (he : x_1 = x_2) => Nat.ne_of_lt h (congrArg finiteDirectionRank he))), l.1 ∈ m.Q then
                  Eq.mpr (id (congr (congrArg Eq (ite_eq_left h_1)) (ite_eq_left h_1)))
                    (retainedPlaquetteTrace_congr k t m u v x x_1 x_2 ((fun (he : x_1 = x_2) => Nat.ne_of_lt h (congrArg finiteDirectionRank he))) huv h_1)
                else Eq.mpr (id (congr (congrArg Eq (ite_eq_right h_1)) (ite_eq_right h_1))) (Eq.refl 0)))
          else Eq.mpr (id (congr (congrArg Eq (dite_eq_right h)) (dite_eq_right h))) (Eq.refl 0))
#print axioms componentEnergy_congr_retained

theorem componentEnergy_factorization : ∀ (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t),
  componentEnergy k t m = (componentEnergy k t m ∘ retainedExtension k t m.E) ∘ m.E.restrict :=
fun (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t) =>
  funext fun (x : Config k t) =>
    componentEnergy_congr_retained k t m x (retainedExtension k t m.E (m.E.restrict x))
      (retainedExtension_agrees k t m.E x)
#print axioms componentEnergy_factorization

theorem restrictedComponentEnergy_measurable (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Measurable (componentEnergy k t m ∘ retainedExtension k t m.E) := by
  grind [Measurable.comp, componentEnergy_measurable, retainedExtension_measurable]
#print axioms restrictedComponentEnergy_measurable

theorem componentEnergy_comap_le_rawSigma : ∀ (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t),
  MeasurableSpace.comap (componentEnergy k t m) (inferInstance : MeasurableSpace ℝ) ≤ rawSigma k t m.E :=
fun (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t) =>
  MeasurableSpace.comap_le_comap_of_eq_comp (componentEnergy k t m ∘ retainedExtension k t m.E)
    (restrictedComponentEnergy_measurable k t m) (componentEnergy_factorization k t m)
#print axioms componentEnergy_comap_le_rawSigma

theorem energyFiberSigma_le_rawSigma : ∀ (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t),
  energyFiberSigma k t m ≤ rawSigma k t m.E :=
fun (k : Fin 3 → ℕ) (t : ℕ) (m : Masks k t) =>
  sup_le (rawSigma_mask_erased_le k t m) (componentEnergy_comap_le_rawSigma k t m)
#print axioms energyFiberSigma_le_rawSigma

theorem oldSource_project_B_ae_eq_new (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : project k t β m.B (oldSource k t β h x d e hde m) =ᵐ[mu k t β] newSource k t β h x d e hde m :=
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
      AxiomFiniteNeutralSourceTyping.project k t β m.B
          (AxiomFiniteNeutralSourceTyping.oldSource k t β h x d e hde m) =ᵐ[AxiomFiniteNeutralSourceTyping.mu k t β]
        AxiomFiniteNeutralSourceTyping.newSource k t β h x d e hde m :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.condExp_condExp_of_le (AxiomFiniteNeutralSourceTyping.rawSigma_mask_B_le k t m)
        (AxiomFiniteNeutralSourceTyping.rawSigma_le k t m.E)
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms oldSource_project_B_ae_eq_new

theorem energyFiberProjection_ae_eq_direct (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : energyFiberProjection k t β h x d e hde m =ᵐ[mu k t β] MeasureTheory.condExp (energyFiberSigma k t m) (mu k t β) (neutralSource k t β h x d e hde) :=
  let f : ∀ [_retainedInstance : MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)],
      AxiomFiniteNeutralSourceTyping.energyFiberProjection k t β h x d e hde m =ᵐ[AxiomFiniteNeutralSourceTyping.mu k t β]
        (AxiomFiniteNeutralSourceTyping.mu k t β)[AxiomFiniteNeutralSourceTyping.neutralSource k t β h x d e hde |
          AxiomFiniteNeutralSourceTyping.energyFiberSigma k t m] :=
    fun [MeasureTheory.IsProbabilityMeasure (AxiomFiniteNeutralSourceTyping.mu k t β)] =>
      MeasureTheory.condExp_condExp_of_le (AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_rawSigma k t m)
        (AxiomFiniteNeutralSourceTyping.rawSigma_le k t m.E)
  @f (AxiomFiniteNeutralSourceTyping.finiteMu_probability k t β hβ)
#print axioms energyFiberProjection_ae_eq_direct

end
end AxiomFiniteNeutralSourceTyping
