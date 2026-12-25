import PlaquetteAction
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Author: Uncle Ted.
Local Wilson action oscillation at a given lattice. Not a continuum gap.
The set D of affected plaquettes must be proved bounded for the actual lattice
update; the exact effective matching-scale action may contain additional terms. -/
open Module YM.Blocking YM.Wilson
open scoped BigOperators
namespace NeoWilsonLocalOscillation
noncomputable section
variable {G V X E I : Type*} [Group G] [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] [Fintype I]
    (π : G →* (V ≃ₗᵢ[ℂ] V)) (s t : E → X)
    (base : I → X) (loops : ∀ i : I, Path (bothDirections s t) (base i) (base i))

omit [Fintype I] in
theorem plaquette_unit_bound (U : E → G) (i : I) (rev : Bool)
    (hV : 0 < finrank ℂ V) :
    |(finrank ℂ V : ℝ)⁻¹ * YM.Wilson.plaquetteTrace π s t base loops U i rev| ≤ 1 := by
  have hp : (0 : ℝ) < finrank ℂ V := by exact_mod_cast hV
  rw [YM.Wilson.plaquette_trace_eq, abs_mul, abs_of_nonneg (inv_nonneg.mpr hp.le)]
  calc
    _ ≤ (finrank ℂ V : ℝ)⁻¹ * (finrank ℂ V : ℝ) :=
      mul_le_mul_of_nonneg_left (YM.Wilson.character_real_bound π _) (inv_nonneg.mpr hp.le)
    _ = 1 := inv_mul_cancel₀ hp.ne'

theorem local_action_difference
    (β : ℝ) (hβ : 0 ≤ β) (hV : 0 < finrank ℂ V)
    (a : I → Bool) (U W : E → G) (D : Finset I)
    (outside : ∀ i, i ∉ D →
      YM.Wilson.plaquetteTrace π s t base loops U i (a i) =
      YM.Wilson.plaquetteTrace π s t base loops W i (a i)) :
    |YM.Wilson.plaquetteAction π s t base loops β a U -
      YM.Wilson.plaquetteAction π s t base loops β a W| ≤ 2 * β * D.card := by
  classical
  let f : I → ℝ := fun i =>
    (1 - (finrank ℂ V : ℝ)⁻¹ * YM.Wilson.plaquetteTrace π s t base loops U i (a i)) -
    (1 - (finrank ℂ V : ℝ)⁻¹ * YM.Wilson.plaquetteTrace π s t base loops W i (a i))
  have hs : (∑ i : I, f i) = ∑ i ∈ D, f i := by
    symm
    apply Finset.sum_subset (Finset.subset_univ D)
    intro i _ hi
    simp [f, outside i hi]
  have hb (i : I) : |f i| ≤ 2 := by
    have h1 := abs_le.mp (plaquette_unit_bound π s t base loops U i (a i) hV)
    have h2 := abs_le.mp (plaquette_unit_bound π s t base loops W i (a i) hV)
    apply abs_le.mpr
    dsimp [f]
    constructor <;> linarith
  unfold YM.Wilson.plaquetteAction
  rw [← mul_sub, ← Finset.sum_sub_distrib]
  change |β * ∑ i : I, f i| ≤ _
  rw [hs, abs_mul, abs_of_nonneg hβ]
  calc
    _ ≤ β * ∑ i ∈ D, |f i| := mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) hβ
    _ ≤ β * ∑ _i ∈ D, (2 : ℝ) := mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => hb i) hβ
    _ = 2 * β * D.card := by simp; ring

theorem local_boltzmann_comparison
    (β : ℝ) (hβ : 0 ≤ β) (hV : 0 < finrank ℂ V)
    (a : I → Bool) (U W : E → G) (D : Finset I)
    (outside : ∀ i, i ∉ D →
      YM.Wilson.plaquetteTrace π s t base loops U i (a i) =
      YM.Wilson.plaquetteTrace π s t base loops W i (a i)) :
    Real.exp (-(2 * β * D.card)) * Real.exp (-YM.Wilson.plaquetteAction π s t base loops β a W)
      ≤ Real.exp (-YM.Wilson.plaquetteAction π s t base loops β a U) := by
  have h := (abs_le.mp (local_action_difference π s t base loops β hβ hV a U W D outside)).2
  rw [← Real.exp_add]
  apply Real.exp_le_exp.mpr
  linarith


/-- Actual holonomy agrees on an unchanged closed link path. -/
theorem holonomy_agree (U W : E → G) (l : List (E × Bool))
    (h : ∀ e ∈ l, U e.1 = W e.1) :
    holonomy (linkConfiguration s t U).val l =
      holonomy (linkConfiguration s t W).val l := by
  induction l with
  | nil => rfl
  | cons e l ih =>
    rw [holonomy_cons, holonomy_cons, ih (fun j hj => h j (List.mem_cons_of_mem _ hj))]
    have he := h e (by simp)
    congr 1
    change (if e.2 then (U e.1)⁻¹ else U e.1) = (if e.2 then (W e.1)⁻¹ else W e.1)
    rw [he]

/-- A one-link change only affects loops actually containing that link.
The theorem does not assume trace equality. -/
theorem one_link_action_difference [DecidableEq E]
    (β : ℝ) (hβ : 0 ≤ β) (hV : 0 < finrank ℂ V)
    (a : I → Bool) (U W : E → G) (e : E)
    (h : ∀ j, j ≠ e → U j = W j) :
    |plaquetteAction π s t base loops β a U -
      plaquetteAction π s t base loops β a W| ≤
      2 * β * (Finset.univ.filter (fun i => e ∈ (loops i).edges.map Prod.fst)).card := by
  classical
  apply local_action_difference π s t base loops β hβ hV a U W
  intro i hi
  have hnot : e ∉ (loops i).edges.map Prod.fst := by simpa using hi
  rw [plaquette_trace_eq, plaquette_trace_eq]
  rw [holonomy_agree s t U W (loops i).edges]
  intro j hj
  apply h j.1
  intro he
  apply hnot
  exact List.mem_map.mpr ⟨j, hj, he⟩

open MeasureTheory in
/-- If every pair of weights in a conditional cell has the local ratio
bound, normalization against a probability reference gives an actual
density floor. Integrability is an explicit analytic requirement. -/
theorem normalize_weight_floor {Y : Type*} [MeasurableSpace Y] (μ : MeasureTheory.Measure Y)
    [MeasureTheory.IsProbabilityMeasure μ]
    (w : Y → ℝ) (c : ℝ)
    (hw : MeasureTheory.Integrable w μ)
    (hZ : 0 < ∫ y, w y ∂μ)
    (hpair : ∀ x y, c * w y ≤ w x) (x : Y) :
    c ≤ w x / (∫ y, w y ∂μ) := by
  apply (le_div_iff₀ hZ).mpr
  have hi : (∫ y, c * w y ∂μ) ≤ ∫ _y, w x ∂μ :=
    integral_mono (hw.const_mul c) (integrable_const _) (hpair x)
  simpa [integral_const_mul] using hi


open MeasureTheory in
/-- The normalized Wilson conditional density of one updated link has a
local uniform Haar floor on compact normalized Haar if its weight is
integrable and the normalizer positive.  This is the Gibbs conditional,
not the physical vacuum-weighted time-slice transfer. -/
theorem one_link_conditional_density_floor [DecidableEq E] [MeasurableSpace G]
    (μ : MeasureTheory.Measure G) [MeasureTheory.IsProbabilityMeasure μ]
    (β : ℝ) (hβ : 0 ≤ β) (hV : 0 < finrank ℂ V)
    (a : I → Bool) (U : E → G) (e : E)
    (hw : MeasureTheory.Integrable (fun g =>
      Real.exp (-plaquetteAction π s t base loops β a (Function.update U e g))) μ)
    (hZ : 0 < ∫ g, Real.exp (-plaquetteAction π s t base loops β a (Function.update U e g)) ∂μ)
    (x : G) :
    Real.exp (-(2 * β * (Finset.univ.filter (fun i => e ∈ (loops i).edges.map Prod.fst)).card))
      ≤ Real.exp (-plaquetteAction π s t base loops β a (Function.update U e x)) /
      (∫ g, Real.exp (-plaquetteAction π s t base loops β a (Function.update U e g)) ∂μ) := by
  apply normalize_weight_floor μ _ _ hw hZ
  intro g h
  have hsame : ∀ j, j ≠ e → (Function.update U e g) j = (Function.update U e h) j := by
    intro j hj
    simp [Function.update_of_ne hj]
  have hosc := (abs_le.mp (one_link_action_difference π s t base loops β hβ hV a
    (Function.update U e g) (Function.update U e h) e hsame)).2
  rw [← Real.exp_add]
  apply Real.exp_le_exp.mpr
  linarith


open MeasureTheory in
/-- On compact link group, continuity supplies both analytic prerequisites
of the one-link conditional density floor. No coercivity axiom is added. -/
theorem compact_one_link_conditional_density_floor [DecidableEq E]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [MeasurableSpace G] [BorelSpace G]
    (μ : MeasureTheory.Measure G) [MeasureTheory.IsProbabilityMeasure μ]
    (hπ : ∀ x : V, Continuous (fun g => π g x))
    (β : ℝ) (hβ : 0 ≤ β) (hV : 0 < finrank ℂ V)
    (a : I → Bool) (U : E → G) (e : E) (x : G) :
    Real.exp (-(2 * β * (Finset.univ.filter (fun i => e ∈ (loops i).edges.map Prod.fst)).card))
      ≤ Real.exp (-plaquetteAction π s t base loops β a (Function.update U e x)) /
      (∫ g, Real.exp (-plaquetteAction π s t base loops β a (Function.update U e g)) ∂μ) := by
  have hu : Continuous (fun g : G => Function.update U e g) := continuous_const.update e continuous_id
  have hS := (action_continuous π s t base loops β hπ a).comp hu
  have hw : Continuous (fun g : G =>
      Real.exp (-plaquetteAction π s t base loops β a (Function.update U e g))) := hS.neg.rexp
  have hi := hw.integrable_of_hasCompactSupport (μ := μ) (HasCompactSupport.of_compactSpace _)
  exact one_link_conditional_density_floor π s t base loops μ β hβ hV a U e hi (integral_exp_pos hi) x


/- Agreement on the positively oriented edges of a plaquette preserves its
actual normalized Wilson trace, including reverse orientation. -/
omit [Fintype I] in
theorem trace_agree_on_path (U W : E → G) (k : I) (a : Bool)
    (h : ∀ q ∈ (loops k).edges, U q.1 = W q.1) :
    plaquetteTrace π s t base loops U k a = plaquetteTrace π s t base loops W k a := by
  rw [plaquette_trace_eq, plaquette_trace_eq, holonomy_agree s t U W _ h]

/-- Four-corner mixed Wilson action oscillation: only plaquettes touching
both edited links contribute. This is the actual nearest interaction term
needed to bound changes to a one-link conditional Gibbs law. -/
theorem mixed_link_action_difference [DecidableEq E]
    (β : ℝ) (hβ : 0 ≤ β) (hV : 0 < finrank ℂ V)
    (a : I → Bool) (U : E → G) (i j : E) (g g' h h' : G) :
    let S : G → G → ℝ := fun u v =>
      plaquetteAction π s t base loops β a (Function.update (Function.update U i u) j v)
    |(S g h - S g h') - (S g' h - S g' h')| ≤
      4 * β * (Finset.univ.filter (fun k =>
        i ∈ (loops k).edges.map Prod.fst ∧ j ∈ (loops k).edges.map Prod.fst)).card := by
  classical
  intro S
  let D : Finset I := Finset.univ.filter (fun k =>
    i ∈ (loops k).edges.map Prod.fst ∧ j ∈ (loops k).edges.map Prod.fst)
  let U' : G → G → E → G := fun u v => Function.update (Function.update U i u) j v
  let p : G → G → I → ℝ := fun u v k =>
    1 - (finrank ℂ V : ℝ)⁻¹ * plaquetteTrace π s t base loops (U' u v) k (a k)
  let f : I → ℝ := fun k => (p g h k - p g h' k) - (p g' h k - p g' h' k)
  have sameI (k : I) (hi : i ∉ (loops k).edges.map Prod.fst) (u u' v : G) :
      p u v k = p u' v k := by
    have eq := trace_agree_on_path π s t base loops (U' u v) (U' u' v) k (a k) (by
      intro q hq
      have hqi : q.1 ≠ i := by
        intro he
        exact hi (List.mem_map.mpr ⟨q,hq,he⟩)
      by_cases hqj : q.1 = j
      · simp [U', hqj]
      · simp [U', Function.update_of_ne hqj, Function.update_of_ne hqi])
    simp only [p, eq]
  have sameJ (k : I) (hj : j ∉ (loops k).edges.map Prod.fst) (u v v' : G) :
      p u v k = p u v' k := by
    have eq := trace_agree_on_path π s t base loops (U' u v) (U' u v') k (a k) (by
      intro q hq
      have hqj : q.1 ≠ j := by
        intro he
        exact hj (List.mem_map.mpr ⟨q,hq,he⟩)
      simp [U', Function.update_of_ne hqj])
    simp only [p, eq]
  have hs : (∑ k : I, f k) = ∑ k ∈ D, f k := by
    symm
    apply Finset.sum_subset (Finset.subset_univ D)
    intro k _ hk
    by_cases hi : i ∈ (loops k).edges.map Prod.fst
    · have hj : j ∉ (loops k).edges.map Prod.fst := by
        intro hyes
        exact hk (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi, hyes⟩)
      simp [f, sameJ k hj g h h', sameJ k hj g' h h']
    · simp [f, sameI k hi g g' h, sameI k hi g g' h']
  have pb (u v : G) (k : I) : 0 ≤ p u v k ∧ p u v k ≤ 2 := by
    have hh := abs_le.mp (plaquette_unit_bound π s t base loops (U' u v) k (a k) hV)
    dsimp [p]
    constructor <;> linarith
  have fb (k : I) : |f k| ≤ 4 := by
    obtain ⟨a₀,a₁⟩ := pb g h k
    obtain ⟨b₀,b₁⟩ := pb g h' k
    obtain ⟨c₀,c₁⟩ := pb g' h k
    obtain ⟨d₀,d₁⟩ := pb g' h' k
    apply abs_le.mpr
    dsimp [f]
    constructor <;> linarith
  change |(β * ∑ k, p g h k - β * ∑ k, p g h' k) -
    (β * ∑ k, p g' h k - β * ∑ k, p g' h' k)| ≤ 4 * β * D.card
  rw [← mul_sub, ← mul_sub, ← mul_sub, ← Finset.sum_sub_distrib,
    ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
  change |β * ∑ k : I, f k| ≤ _
  rw [hs, abs_mul, abs_of_nonneg hβ]
  calc
    _ ≤ β * ∑ k ∈ D, |f k| := mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) hβ
    _ ≤ β * ∑ _k ∈ D, (4 : ℝ) := mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun k _ => fb k) hβ
    _ = 4 * β * D.card := by simp; ring

open MeasureTheory in
/-- Integrating a joint pointwise cross-ratio inequality normalizes both
conditional weights against the same reference probability. -/
theorem normalized_cross_floor {Y : Type*} [MeasurableSpace Y] (μ : MeasureTheory.Measure Y)
    [MeasureTheory.IsProbabilityMeasure μ] (w v : Y → ℝ) (c : ℝ)
    (hw : Integrable w μ) (hv : Integrable v μ)
    (hW : 0 < ∫ y, w y ∂μ) (hV : 0 < ∫ y, v y ∂μ)
    (cross : ∀ x y, c * w x * v y ≤ v x * w y) (x : Y) :
    c * (w x / (∫ y, w y ∂μ)) ≤ v x / (∫ y, v y ∂μ) := by
  have hi := integral_mono (hv.const_mul (c * w x)) (hw.const_mul (v x)) (cross x)
  rw [integral_const_mul, integral_const_mul] at hi
  rw [← mul_div_assoc]
  exact (div_le_div_iff₀ hW hV).mpr hi

open MeasureTheory in
/-- Actual nearest-interaction conditional density comparison: changing an
exterior link j only changes the normalized Gibbs row on link i through
the set of plaquette paths containing both links. This proof integrates
the cross ratio instead of paying the entire cell action oscillation. -/
theorem wilson_neighbor_conditional_comparison [DecidableEq E]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [MeasurableSpace G] [BorelSpace G]
    (μ : MeasureTheory.Measure G) [MeasureTheory.IsProbabilityMeasure μ]
    (hπ : ∀ x : V, Continuous (fun g => π g x))
    (β : ℝ) (hβ : 0 ≤ β) (hV : 0 < finrank ℂ V)
    (a : I → Bool) (U : E → G) (i j : E) (h h' x : G) :
    let W : G → G → ℝ := fun g v =>
      Real.exp (-plaquetteAction π s t base loops β a (Function.update (Function.update U i g) j v))
    let c := Real.exp (-(4 * β * (Finset.univ.filter (fun k =>
      i ∈ (loops k).edges.map Prod.fst ∧ j ∈ (loops k).edges.map Prod.fst)).card))
    c * (W x h / (∫ g, W g h ∂μ)) ≤ W x h' / (∫ g, W g h' ∂μ) := by
  intro W c
  have wc (v : G) : Continuous (fun g => W g v) := by
    have hu : Continuous (fun g : G => Function.update U i g) :=
      continuous_const.update i continuous_id
    have huv : Continuous (fun g : G => Function.update (Function.update U i g) j v) :=
      hu.update j continuous_const
    exact ((action_continuous π s t base loops β hπ a).comp huv).neg.rexp
  have wi (v : G) : Integrable (fun g => W g v) μ :=
    (wc v).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have wp (v : G) : 0 < ∫ g, W g v ∂μ := integral_exp_pos (wi v)
  apply normalized_cross_floor μ _ _ c (wi h) (wi h') (wp h) (wp h')
  intro g g'
  dsimp [W,c]
  rw [← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
  apply Real.exp_le_exp.mpr
  have he := (abs_le.mp (mixed_link_action_difference π s t base loops β hβ hV a U i j g g' h h')).1
  linarith
#print axioms normalized_cross_floor
#print axioms wilson_neighbor_conditional_comparison

#print axioms trace_agree_on_path
#print axioms mixed_link_action_difference

#print axioms compact_one_link_conditional_density_floor
#print axioms one_link_conditional_density_floor
#print axioms plaquette_unit_bound
#print axioms holonomy_agree
#print axioms one_link_action_difference
#print axioms normalize_weight_floor
#print axioms local_action_difference
#print axioms local_boltzmann_comparison
end
end NeoWilsonLocalOscillation

