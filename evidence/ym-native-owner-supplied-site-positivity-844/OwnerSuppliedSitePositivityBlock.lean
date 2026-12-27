/-! FIN-C03 Site-reflection positivity of the actual finite periodic SU(2) Wilson measure.
Finite lattice only: no infinite volume, transfer operator, spectral gap or continuum statement. -/
namespace AxiomWilsonStationaryCandidate
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open scoped ENNReal ComplexConjugate
local instance : CompactSpace SU2 := su2_compactSpace
local instance : IsTopologicalGroup SU2 := su2_topological_group
local instance : SecondCountableTopology Mat2 :=
  inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → ℂ))
local instance : SecondCountableTopology SU2 :=
  Topology.IsInducing.subtypeVal.secondCountableTopology
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
local instance : IsProbabilityMeasure su2NormalizedHaar := ⟨su2NormalizedHaar_univ⟩

/-- Site reflection of the actual finite field. -/
abbrev siteTheta (k : Fin 3 → Nat) (t : Nat) : (FiniteRawLink k t → SU2) → (FiniteRawLink k t → SU2) :=
  finiteReflectConfiguration k t (finiteTimeReflectSite t)

/-- An observable of the closed positive half: it reads only positive-side and fixed-slice links. -/
def SitePositiveObservable (k : Fin 3 → Nat) (t : Nat) (F : (FiniteRawLink k t → SU2) → ℂ) : Prop :=
  ∀ u v : FiniteRawLink k t → SU2,
    (∀ l, finiteSiteLinkSide k t l = .positive ∨ finiteSiteLinkSide k t l = .fixed → u l = v l) →
      F u = F v

theorem siteTheta_fixed (k : Fin 3 → Nat) (t : Nat) (u : FiniteRawLink k t → SU2)
    (l : FiniteRawLink k t) (h : finiteSiteLinkSide k t l = .fixed) : siteTheta k t u l = u l := by
  have hl := finiteSiteRawLink_fixed_of_side k t l h
  obtain ⟨⟨i, hi⟩, -⟩ := (finiteSiteLinkSide_fixed_iff k t l).mp h
  rcases l with ⟨x, d⟩
  dsimp at hi
  subst hi
  change u (finiteReflectRawLink k t (finiteTimeReflectSite t) (x, .inl i)) = _
  rw [hl]

/-- Reflected values depend only on the values at the reflected raw link. -/
theorem siteTheta_congr (k : Fin 3 → Nat) (t : Nat) (u v : FiniteRawLink k t → SU2)
    (l : FiniteRawLink k t)
    (h : u (finiteReflectRawLink k t (finiteTimeReflectSite t) l) =
      v (finiteReflectRawLink k t (finiteTimeReflectSite t) l)) :
    siteTheta k t u l = siteTheta k t v l := by
  rcases l with ⟨x, i | w⟩
  · exact h
  · exact congrArg (fun a : SU2 => a⁻¹) h

/-- The map from negative-half coordinates to positive-half coordinates induced by reflection. -/
def siteFold (k : Fin 3 → Nat) (t : Nat) (n : FiniteSiteNegativeIndex k t → SU2) :
    FiniteSitePositiveIndex k t → SU2 :=
  (finiteSiteCoordinates k t (siteTheta k t ((finiteSiteCoordinates k t).symm (1, (1, n))))).2.1

theorem siteFold_apply (k : Fin 3 → Nat) (t : Nat) (u : FiniteRawLink k t → SU2) :
    siteFold k t (finiteSiteCoordinates k t u).2.2 =
      (finiteSiteCoordinates k t (siteTheta k t u)).2.1 := by
  funext l
  change siteTheta k t _ l.1.1 = siteTheta k t u l.1.1
  apply siteTheta_congr
  have hs := finiteSiteMirrorPositive_side k t l
  let m : FiniteSiteNegativeIndex k t :=
    ⟨⟨finiteReflectRawLink k t (finiteTimeReflectSite t) l.1.1, by rw [hs]; decide⟩,
      by rw [hs]; decide⟩
  have h := congrArg (fun c => c.2.2 m) ((finiteSiteCoordinates k t).apply_symm_apply
    (1, (1, (finiteSiteCoordinates k t u).2.2)))
  exact h

abbrev siteFixedHaar (k : Fin 3 → Nat) (t : Nat) : Measure (FiniteSiteFixedIndex k t → SU2) :=
  Measure.pi (fun _ => su2NormalizedHaar)
abbrev sitePositiveHaar (k : Fin 3 → Nat) (t : Nat) : Measure (FiniteSitePositiveIndex k t → SU2) :=
  Measure.pi (fun _ => su2NormalizedHaar)
abbrev siteNegativeHaar (k : Fin 3 → Nat) (t : Nat) : Measure (FiniteSiteNegativeIndex k t → SU2) :=
  Measure.pi (fun _ => su2NormalizedHaar)

theorem siteFold_measurable (k : Fin 3 → Nat) (t : Nat) : Measurable (siteFold k t) := by
  have h1 : Measurable (fun n : FiniteSiteNegativeIndex k t → SU2 =>
      ((1 : FiniteSiteFixedIndex k t → SU2), ((1 : FiniteSitePositiveIndex k t → SU2), n))) :=
    measurable_const.prodMk (measurable_const.prodMk measurable_id)
  exact (measurable_fst.comp measurable_snd).comp ((finiteSiteCoordinates k t).measurable.comp
    ((finiteSiteReflection_haar_preserving k t).measurable.comp
      ((finiteSiteCoordinates k t).symm.measurable.comp h1)))

/-- The fold carries negative-half Haar measure to positive-half Haar measure. -/
theorem siteFold_haar_preserving (k : Fin 3 → Nat) (t : Nat) :
    MeasurePreserving (siteFold k t) (siteNegativeHaar k t) (sitePositiveHaar k t) := by
  have hc := finiteSiteCoordinates_haar_preserving k t
  have hs : MeasurePreserving (Prod.snd : (FiniteSiteFixedIndex k t → SU2) × _ → _)
      ((siteFixedHaar k t).prod ((sitePositiveHaar k t).prod (siteNegativeHaar k t)))
      ((sitePositiveHaar k t).prod (siteNegativeHaar k t)) := measurePreserving_snd
  have hn : MeasurePreserving (fun u => (finiteSiteCoordinates k t u).2.2)
      (finiteProductHaar k t) (siteNegativeHaar k t) :=
    (measurePreserving_snd (μ := sitePositiveHaar k t) (ν := siteNegativeHaar k t)).comp (hs.comp hc)
  have hp : MeasurePreserving (fun u => (finiteSiteCoordinates k t u).2.1)
      (finiteProductHaar k t) (sitePositiveHaar k t) :=
    (measurePreserving_fst (μ := sitePositiveHaar k t) (ν := siteNegativeHaar k t)).comp (hs.comp hc)
  have h := hp.comp (finiteSiteReflection_haar_preserving k t)
  refine ⟨siteFold_measurable k t, ?_⟩
  rw [← hn.map_eq, Measure.map_map (siteFold_measurable k t) hn.measurable]
  have he : siteFold k t ∘ (fun u => (finiteSiteCoordinates k t u).2.2) =
      (fun u => (finiteSiteCoordinates k t u).2.1) ∘ siteTheta k t :=
    funext (fun u => siteFold_apply k t u)
  rw [he]
  exact h.map_eq

/-- Reflection positivity of the product Haar measure, with the integral as an explicit square. -/
theorem haar_site_reflection_square (k : Fin 3 → Nat) (t : Nat)
    (H : (FiniteRawLink k t → SU2) → ℂ) (hm : Measurable H) (C : ℝ) (hC : ∀ u, ‖H u‖ ≤ C)
    (hH : SitePositiveObservable k t H) :
    ∫ u, conj (H (siteTheta k t u)) * H u ∂finiteProductHaar k t =
      ((∫ a, ‖∫ p, H ((finiteSiteCoordinates k t).symm (a, (p, 1))) ∂sitePositiveHaar k t‖ ^ 2
        ∂siteFixedHaar k t : ℝ) : ℂ) := by
  let h : (FiniteSiteFixedIndex k t → SU2) → (FiniteSitePositiveIndex k t → SU2) → ℂ :=
    fun a p => H ((finiteSiteCoordinates k t).symm (a, (p, 1)))
  have read : ∀ (u : FiniteRawLink k t → SU2) a p,
      (∀ l : FiniteSiteFixedIndex k t, u l.1 = a l) →
      (∀ l : FiniteSitePositiveIndex k t, u l.1.1 = p l) → H u = h a p := by
    intro u a p ha hp
    apply hH
    have hv := (finiteSiteCoordinates k t).apply_symm_apply (a, (p, 1))
    rintro l (hl | hl)
    · let m : FiniteSitePositiveIndex k t := ⟨⟨l, by rw [hl]; decide⟩, hl⟩
      exact (hp m).trans (congrArg (fun c => c.2.1 m) hv).symm
    · let m : FiniteSiteFixedIndex k t := ⟨l, hl⟩
      exact (ha m).trans (congrArg (fun c => c.1 m) hv).symm
  have hhm : Measurable (Function.uncurry h) :=
    hm.comp ((finiteSiteCoordinates k t).symm.measurable.comp
      (measurable_fst.prodMk (measurable_snd.prodMk measurable_const)))
  let Q : ((FiniteSiteFixedIndex k t → SU2) ×
      ((FiniteSitePositiveIndex k t → SU2) × (FiniteSiteNegativeIndex k t → SU2))) → ℂ :=
    fun c => h c.1 c.2.1 * conj (h c.1 (siteFold k t c.2.2))
  have hpt : ∀ u, conj (H (siteTheta k t u)) * H u = Q (finiteSiteCoordinates k t u) := by
    intro u
    have h1 : H u = h (finiteSiteCoordinates k t u).1 (finiteSiteCoordinates k t u).2.1 :=
      read u _ _ (fun _ => rfl) (fun _ => rfl)
    have h2 : H (siteTheta k t u) = h (finiteSiteCoordinates k t u).1
        (siteFold k t (finiteSiteCoordinates k t u).2.2) := by
      apply read
      · exact fun l => siteTheta_fixed k t u l.1 l.2
      · intro l
        rw [siteFold_apply]
        rfl
    change _ = h _ _ * conj (h _ _)
    rw [← h1, ← h2, mul_comm]
  have hQm : Measurable Q :=
    (hhm.comp (measurable_fst.prodMk (measurable_fst.comp measurable_snd))).mul
      (Complex.continuous_conj.measurable.comp (hhm.comp (measurable_fst.prodMk
        ((siteFold_measurable k t).comp (measurable_snd.comp measurable_snd)))))
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC 1)
  have hQi : Integrable Q
      ((siteFixedHaar k t).prod ((sitePositiveHaar k t).prod (siteNegativeHaar k t))) := by
    refine Integrable.of_bound hQm.aestronglyMeasurable (C * C) (Filter.Eventually.of_forall ?_)
    intro c
    change ‖h _ _ * conj (h _ _)‖ ≤ _
    rw [norm_mul, RCLike.norm_conj]
    exact mul_le_mul (hC _) (hC _) (norm_nonneg _) hC0
  simp only [hpt]
  rw [(finiteSiteCoordinates_haar_preserving k t).integral_comp' Q, integral_prod Q hQi]
  rw [← integral_complex_ofReal]
  refine integral_congr_ae (Filter.Eventually.of_forall (fun a => ?_))
  have hma : Measurable (h a) := hhm.comp (measurable_const.prodMk measurable_id)
  have hfold : ∫ n, h a (siteFold k t n) ∂siteNegativeHaar k t =
      ∫ p, h a p ∂sitePositiveHaar k t := by
    rw [← (siteFold_haar_preserving k t).map_eq]
    exact (integral_map (siteFold_measurable k t).aemeasurable hma.aestronglyMeasurable).symm
  change ∫ y : _ × _, h a y.1 * conj (h a (siteFold k t y.2))
      ∂((sitePositiveHaar k t).prod (siteNegativeHaar k t)) = _
  rw [integral_prod_mul (fun p => h a p) (fun n => conj (h a (siteFold k t n))), integral_conj, hfold,
    Complex.mul_conj, Complex.normSq_eq_norm_sq]

theorem finiteSiteActionPart_continuous (k : Fin 3 → Nat) (t : Nat) (s : FiniteSiteLinkSide) :
    Continuous (fun u : FiniteRawLink k t → SU2 => finiteSiteActionPart k t u s) := by
  unfold finiteSiteActionPart
  refine continuous_finsetSum _ (fun x _ =>
    continuous_finsetSum _ (fun d _ => continuous_finsetSum _ (fun e _ => ?_)))
  by_cases h : finiteDirectionRank d < finiteDirectionRank e
  · simp only [dite_eq_left h]
    by_cases hs : finiteSitePlaquetteSide k t x e = s
    · simp only [ite_eq_left hs]
      exact finitePlaquetteDefect_continuous k t x d e _
    · simp only [ite_eq_right hs]
      exact continuous_const
  · simp only [dite_eq_right h]
    exact continuous_const

/-- Half of the Boltzmann weight: the positive part and half of the fixed-slice part. -/
def siteHalfWeight (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (u : FiniteRawLink k t → SU2) : ℝ :=
  Real.exp (-β * (finiteSiteActionPart k t u .fixed / 2 + finiteSiteActionPart k t u .positive))

theorem siteHalfWeight_continuous (k : Fin 3 → Nat) (t : Nat) (β : ℝ) :
    Continuous (siteHalfWeight k t β) :=
  Real.continuous_exp.comp (continuous_const.mul
    (((finiteSiteActionPart_continuous k t .fixed).div_const 2).add
      (finiteSiteActionPart_continuous k t .positive)))

/-- The Wilson weight factors as a half weight times its reflection. -/
theorem siteHalfWeight_factor (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (u : FiniteRawLink k t → SU2) :
    Real.exp (-β * finiteWilsonAction k t u) =
      siteHalfWeight k t β (siteTheta k t u) * siteHalfWeight k t β u := by
  have h0 : finiteSiteActionPart k t (siteTheta k t u) .fixed = finiteSiteActionPart k t u .fixed :=
    finiteSiteActionPart_reflect k t u .fixed
  unfold siteHalfWeight
  rw [← Real.exp_add, finiteWilsonAction_site_split, h0]
  congr 1
  ring

/-- **Site-reflection positivity** of the finite periodic SU(2) Wilson measure, for bounded
measurable observables of the closed positive half and every real coupling. -/
theorem finiteWilsonMeasure_site_reflection_positive (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (F : (FiniteRawLink k t → SU2) → ℂ) (hm : Measurable F) (C : ℝ) (hC : ∀ u, ‖F u‖ ≤ C)
    (hF : SitePositiveObservable k t F) :
    ∃ r : ℝ, 0 ≤ r ∧
      ∫ u, conj (F (siteTheta k t u)) * F u ∂finiteWilsonMeasure k t β = (r : ℂ) := by
  let H : (FiniteRawLink k t → SU2) → ℂ := fun u => F u * (siteHalfWeight k t β u : ℂ)
  obtain ⟨B, hB⟩ := (isCompact_range (siteHalfWeight_continuous k t β)).isBounded.exists_norm_le
  have hB' : ∀ u, ‖siteHalfWeight k t β u‖ ≤ B := fun u => hB _ ⟨u, rfl⟩
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC 1)
  have hHm : Measurable H :=
    hm.mul (Complex.measurable_ofReal.comp (siteHalfWeight_continuous k t β).measurable)
  have hHb : ∀ u, ‖H u‖ ≤ C * B := by
    intro u
    change ‖F u * (siteHalfWeight k t β u : ℂ)‖ ≤ _
    rw [norm_mul, Complex.norm_real]
    exact mul_le_mul (hC u) (hB' u) (norm_nonneg _) hC0
  have hHs : SitePositiveObservable k t H := by
    intro u v huv
    have h1 := finiteSiteActionPart_supported k t u v .positive huv
    have h2 := finiteSiteActionPart_supported k t u v .fixed
      (fun l hl => huv l (Or.inr (hl.elim id id)))
    change F u * (siteHalfWeight k t β u : ℂ) = F v * (siteHalfWeight k t β v : ℂ)
    rw [hF u v huv]
    unfold siteHalfWeight
    rw [h1, h2]
  have hsq := haar_site_reflection_square k t H hHm (C * B) hHb hHs
  have hint : ∫ u, conj (F (siteTheta k t u)) * F u ∂finiteWilsonMeasure k t β =
      ((finiteWilsonZ k t β)⁻¹.toReal : ℂ) *
        ∫ u, conj (H (siteTheta k t u)) * H u ∂finiteProductHaar k t := by
    unfold finiteWilsonMeasure
    rw [integral_smul_measure, integral_withDensity_eq_integral_toReal_smul
      (finiteWilsonWeight_measurable k t β)
      (Filter.Eventually.of_forall (finiteWilsonWeight_lt_top k t β)), Complex.real_smul]
    congr 1
    refine integral_congr_ae (Filter.Eventually.of_forall (fun u => ?_))
    change (finiteWilsonWeight k t β u).toReal • (conj (F (siteTheta k t u)) * F u) =
      conj (F (siteTheta k t u) * (siteHalfWeight k t β (siteTheta k t u) : ℂ)) *
        (F u * (siteHalfWeight k t β u : ℂ))
    unfold finiteWilsonWeight
    rw [ENNReal.toReal_ofReal (Real.exp_pos _).le, siteHalfWeight_factor, Complex.real_smul,
      map_mul, Complex.conj_ofReal, Complex.ofReal_mul]
    ring
  rw [hint, hsq]
  exact ⟨_, mul_nonneg ENNReal.toReal_nonneg (integral_nonneg (fun a => sq_nonneg _)),
    (Complex.ofReal_mul _ _).symm⟩

/-- Actual finite-period SU(2) site-reflection specialization of continuum ledger C03. -/
def finiteSU2C03Site : Prop :=
  ∀ (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (F : (FiniteRawLink k t → SU2) → ℂ), Measurable F →
    (∃ C : ℝ, ∀ u, ‖F u‖ ≤ C) → SitePositiveObservable k t F →
      ∃ r : ℝ, 0 ≤ r ∧
        ∫ u, conj (F (siteTheta k t u)) * F u ∂finiteWilsonMeasure k t β = (r : ℂ)
theorem finiteSU2C03Site_verified : finiteSU2C03Site :=
  fun k t β F hm ⟨C, hC⟩ hF => finiteWilsonMeasure_site_reflection_positive k t β F hm C hC hF
#print axioms siteFold_haar_preserving
#print axioms haar_site_reflection_square
#print axioms siteHalfWeight_factor
#print axioms finiteWilsonMeasure_site_reflection_positive
#print axioms finiteSU2C03Site_verified
end
end AxiomWilsonStationaryCandidate
