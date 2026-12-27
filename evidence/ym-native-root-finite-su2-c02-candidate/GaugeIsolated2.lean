import Mathlib.Analysis.Complex.Norm
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Basic.ENNReal.Real
import Mathlib.Basic.ENNReal.Inv
import Mathlib.Topology.Instances.ENNReal.Lemmas
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.Topology.Instances.Matrix
import Mathlib.Analysis.CStarAlgebra.Matrix
import Mathlib.Algebra.QuaternionBasis
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Lean.Util.CollectAxioms
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Probability.Kernel.Composition.IntegralCompProd
import Mathlib.MeasureTheory.Integral.Lebesgue.Countable
import Mathlib.Tactic.NormNum
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Function.LpSeminorm.Indicator
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Basic.Real.Basic
import Mathlib.MeasureTheory.Measure.Real
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Algebra.Order.Field.Basic

open scoped BigOperators
namespace MassGapArchive.ConstructedDomain
def period (k : Fin 3 → Nat) (i : Fin 3) : Nat := 2 ^ (k i + 2)
theorem period_ge_four (k : Fin 3 → Nat) (i : Fin 3) : 4 ≤ period k i :=
  Nat.pow_le_pow_right (by decide : 2 > 0) (Nat.le_add_left 2 (k i))
theorem period_even (k : Fin 3 → Nat) (i : Fin 3) : ∃ m : Nat, period k i = 2 * m :=
  ⟨2 ^ (k i + 1), (Nat.pow_succ 2 (k i + 1)).trans (Nat.mul_comm _ _)⟩
abbrev SpatialSite (k : Fin 3 → Nat) := (i : Fin 3) → Fin (period k i)
abbrev Origin (k : Fin 3 → Nat) := Int × SpatialSite k
inductive Direction where
  | spatial (i : Fin 3)
  | temporal
  deriving DecidableEq
abbrev RawLink (k : Fin 3 → Nat) := Origin k × Direction
def spatialNext (k : Fin 3 → Nat) (x : SpatialSite k) (i : Fin 3) : SpatialSite k :=
  fun j => if j = i then
    ⟨(x j).val.succ % period k j, Nat.mod_lt _ (Nat.lt_of_lt_of_le (by decide : 0 < 4) (period_ge_four k j))⟩
  else x j
def next (k : Fin 3 → Nat) (x : Origin k) : Direction → Origin k
  | .spatial i => (x.1, spatialNext k x.2 i)
  | .temporal => (x.1 + 1, x.2)
def plaquette (k : Fin 3 → Nat) (x : Origin k) (d e : Direction) (_ : d ≠ e) : List (RawLink k × Bool) :=
  [((x, d), true), ((next k x d, e), true),
   ((next k x e, d), false), ((x, e), false)]
theorem next_temporal_time (k : Fin 3 → Nat) (x : Origin k) :
    (next k x .temporal).1 = x.1 + 1 := rfl
theorem next_spatial_time (k : Fin 3 → Nat) (x : Origin k) (i : Fin 3) :
    (next k x (.spatial i)).1 = x.1 := rfl
#check RawLink
#check plaquette
#print axioms period_ge_four
#print axioms period_even
#print axioms next_temporal_time
#print axioms next_spatial_time
end MassGapArchive.ConstructedDomain

/-!
Constructed signed-cycle extension: independent native-verified source from
AxiomConstructedSignedCycle archive (SHA-256
99a611e0af806914029c997c418d5832a9a6fd425819a72992ec6f7a6d20be02).
The closure lemmas establish endpoint commutation and signed-edge chain closure
on the constructed domain only. They do not establish uniqueness of actual
physical plaquettes or identification with the stationary Wilson law.
-/
namespace MassGapArchive.ConstructedDomain
theorem spatialNext_other (k : Fin 3 → Nat) (x : SpatialSite k) (i j : Fin 3) (h : j ≠ i) :
    spatialNext k x i j = x j := by simp [spatialNext, h]
theorem spatialNext_at_value (k : Fin 3 → Nat) (x : SpatialSite k) (i : Fin 3) :
    (spatialNext k x i i).val = (x i).val.succ % period k i := by simp [spatialNext]
theorem spatialNext_commute (k : Fin 3 → Nat) (x : SpatialSite k) (i j : Fin 3) (h : i ≠ j) :
    spatialNext k (spatialNext k x i) j = spatialNext k (spatialNext k x j) i := by
  funext q
  by_cases hqi : q = i
  · subst q
    simp [spatialNext, h]
  · by_cases hqj : q = j
    · subst q
      simp [spatialNext, hqi]
    · simp [spatialNext, hqi, hqj]
theorem next_mixed_commute (k : Fin 3 → Nat) (x : Origin k) (i : Fin 3) :
    next k (next k x (.spatial i)) .temporal = next k (next k x .temporal) (.spatial i) := rfl
theorem next_distinct_commute (k : Fin 3 → Nat) (x : Origin k) (d e : Direction) (h : d ≠ e) :
    next k (next k x d) e = next k (next k x e) d := by
  cases d with
  | spatial i =>
    cases e with
    | spatial j =>
      have hij : i ≠ j := fun he => h (congrArg Direction.spatial he)
      simp only [next, spatialNext_commute k x.2 i j hij]
    | temporal => exact next_mixed_commute k x i
  | temporal =>
    cases e with
    | spatial j => exact (next_mixed_commute k x j).symm
    | temporal => exact False.elim (h rfl)
abbrev SignedEdge (k : Fin 3 → Nat) := RawLink k × Bool
def signedSource (k : Fin 3 → Nat) (l : SignedEdge k) : Origin k :=
  if l.2 then l.1.1 else next k l.1.1 l.1.2
def signedTarget (k : Fin 3 → Nat) (l : SignedEdge k) : Origin k :=
  if l.2 then next k l.1.1 l.1.2 else l.1.1
def edgeChain (k : Fin 3 → Nat) (a b : Origin k) : List (SignedEdge k) → Prop
  | [] => a = b
  | e :: es => a = signedSource k e ∧ edgeChain k (signedTarget k e) b es
theorem plaquette_closed (k : Fin 3 → Nat) (x : Origin k) (d e : Direction) (h : d ≠ e) :
    edgeChain k x x (plaquette k x d e h) := by
  simp [plaquette, edgeChain, signedSource, signedTarget, next_distinct_commute k x d e h]
#print axioms spatialNext_other
#print axioms spatialNext_at_value
#print axioms spatialNext_commute
#print axioms next_mixed_commute
#print axioms next_distinct_commute
#print axioms plaquette_closed
end MassGapArchive.ConstructedDomain


/-! Verified bounded SU(2) group topology prerequisites. No physical Wilson measure or mass gap is concluded. -/
namespace AxiomWilsonStationaryCandidate
abbrev Mat2 := Matrix (Fin 2) (Fin 2) ℂ
theorem det_one_preimage_closed :
    IsClosed ((Matrix.det : Mat2 → ℂ) ⁻¹' ({1} : Set ℂ)) :=
  (isClosed_singleton : IsClosed ({1} : Set ℂ)).preimage
    (continuous_id.matrix_det : Continuous (Matrix.det : Mat2 → ℂ))
theorem det_mker_eq_preimage :
    (MonoidHom.mker (Matrix.detMonoidHom : Mat2 →* ℂ) : Set Mat2) =
      (Matrix.det : Mat2 → ℂ) ⁻¹' ({1} : Set ℂ) :=
  MonoidHom.coe_mker (Matrix.detMonoidHom : Mat2 →* ℂ)
/-! Source reuse: specialized exact isClosed_unitary proof from
Mathlib.Topology.Algebra.Star.Unitary, pinned Mathlib
0c200c9b54fe785fbaeea52be8f47c60245788bc, source SHA256
2d45b67a293bea08f62423d9f5726fde2f18f3cbad6f95cb57adffb5f0e8c750.
Copyright (c) 2025 Jireh Loreaux; Apache-2.0, authors Jireh Loreaux,
Bhavik Mehta. The ordinary source was compiled in isolation; this
specialization avoids requiring its missing local compiled artifact.
-/
private theorem su2_ambient_unitary_closed : IsClosed (unitary Mat2 : Set Mat2) := by
  let f (u : Mat2) : Mat2 × Mat2 := (star u * u, u * star u)
  have hf : f ⁻¹' {(1, 1)} = unitary Mat2 := by ext u; simp [f, Unitary.mem_iff]
  rw [← hf]
  exact isClosed_singleton.preimage (by fun_prop)

theorem su2_set_closed : IsClosed (Matrix.specialUnitaryGroup (Fin 2) ℂ : Set Mat2) :=
  su2_ambient_unitary_closed.inter (Eq.mpr (congrArg IsClosed det_mker_eq_preimage) det_one_preimage_closed)
abbrev SU2 := ↥(Matrix.specialUnitaryGroup (Fin 2) ℂ)
theorem su2_entry_norm_le_one (U : SU2) (i j : Fin 2) :
    ‖(U : Matrix (Fin 2) (Fin 2) ℂ) i j‖ ≤ 1 :=
  entry_norm_bound_of_unitary (Matrix.specialUnitaryGroup_le_unitaryGroup U.property) i j
theorem su2_unit_box_compact : IsCompact ((Metric.closedBall (0 : ℂ) 1).matrix : Set Mat2) :=
  (isCompact_closedBall (0 : ℂ) 1).matrix
theorem su2_subset_unit_box :
    (Matrix.specialUnitaryGroup (Fin 2) ℂ : Set Mat2) ⊆
      ((Metric.closedBall (0 : ℂ) 1).matrix : Set Mat2) :=
  fun A hA => Set.mem_matrix.mpr (fun i j =>
    mem_closedBall_zero_iff.mpr (su2_entry_norm_le_one ⟨A, hA⟩ i j))
#print axioms su2_subset_unit_box
theorem su2_set_compact : IsCompact (Matrix.specialUnitaryGroup (Fin 2) ℂ : Set Mat2) :=
  su2_unit_box_compact.of_isClosed_subset su2_set_closed su2_subset_unit_box
#print axioms su2_set_compact
theorem su2_compactSpace : CompactSpace SU2 :=
  isCompact_iff_compactSpace.mp su2_set_compact
local instance : CompactSpace SU2 := su2_compactSpace

theorem su2_continuous_star : Continuous (star : SU2 → SU2) :=
  continuous_induced_rng.mpr continuous_subtypeVal.star
theorem su2_continuous_inv : Continuous (fun x : SU2 => x⁻¹) :=
  su2_continuous_star
local instance : ContinuousInv SU2 := ⟨su2_continuous_inv⟩
local instance : IsTopologicalGroup SU2 where
theorem su2_topological_group : IsTopologicalGroup SU2 := inferInstance

abbrev SpatialLink (k : Fin 3 → Nat) :=
  MassGapArchive.ConstructedDomain.SpatialSite k × Fin 3
abbrev Omega (k : Fin 3 → Nat) := SpatialLink k → SU2

#print axioms det_one_preimage_closed
#print axioms det_mker_eq_preimage
#print axioms su2_ambient_unitary_closed
#print axioms su2_set_closed
#print axioms su2_entry_norm_le_one
#print axioms su2_unit_box_compact
#print axioms su2_subset_unit_box
#print axioms su2_set_compact
#print axioms su2_compactSpace
#print axioms su2_continuous_star
#print axioms su2_continuous_inv
#print axioms su2_topological_group
#print axioms Omega
end AxiomWilsonStationaryCandidate

/-! Finite periodic Wilson probability model on constructed finite-time domain.
Separate from original alltime stationary Wilson law, gauge/reflection positivity, physical gap and continuum identification.
Exact standalone native certificate Lean 4.37.0-rc2, source SHA256 26632996d31d4ebe67773bf161b97737c94d093eb39f11a86ff60d056c156a81.
-/ 
namespace AxiomWilsonStationaryCandidate
theorem su2_trace_defect_bounded (U : SU2) :
    0 ≤ 1 - (Matrix.trace (U : Matrix (Fin 2) (Fin 2) ℂ)).re / 2 ∧
      1 - (Matrix.trace (U : Matrix (Fin 2) (Fin 2) ℂ)).re / 2 ≤ 2 := by
  have h0 := (Complex.abs_re_le_norm ((U : Matrix (Fin 2) (Fin 2) ℂ) 0 0)).trans
    (su2_entry_norm_le_one U 0 0)
  have h1 := (Complex.abs_re_le_norm ((U : Matrix (Fin 2) (Fin 2) ℂ) 1 1)).trans
    (su2_entry_norm_le_one U 1 1)
  grind [Matrix.trace_fin_two, Complex.add_re, abs_le]
#print axioms su2_trace_defect_bounded
end AxiomWilsonStationaryCandidate

namespace MassGapArchive.ConstructedDomain
def finiteTimePeriod (t : Nat) : Nat := 2 ^ (t + 2)
abbrev FiniteTime (t : Nat) := Fin (finiteTimePeriod t)
abbrev FiniteOrigin (k : Fin 3 → Nat) (t : Nat) := FiniteTime t × SpatialSite k
abbrev FiniteDirection := Sum (Fin 3) Unit
def finiteDirectionToRaw : FiniteDirection → Direction
  | .inl i => .spatial i
  | .inr _ => .temporal
abbrev FiniteRawLink (k : Fin 3 → Nat) (t : Nat) := FiniteOrigin k t × FiniteDirection

def finiteTimeNext (t : Nat) (x : FiniteTime t) : FiniteTime t :=
  ⟨x.val.succ % finiteTimePeriod t,
    Nat.mod_lt _ (Nat.lt_of_lt_of_le (by decide : 0 < 4) (period_ge_four (fun _ => t) 0))⟩
def finiteNext (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) : FiniteDirection → FiniteOrigin k t
  | .inl i => (x.1, spatialNext k x.2 i)
  | .inr _ => (finiteTimeNext t x.1, x.2)
def finitePlaquette (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (_ : d ≠ e) : List (FiniteRawLink k t × Bool) :=
  [((x, d), true), ((finiteNext k t x d, e), true),
   ((finiteNext k t x e, d), false), ((x, e), false)]
abbrev FiniteGaugeGroup := ↥(Matrix.specialUnitaryGroup (Fin 2) ℂ)
def finitePlaquetteHolonomy (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (h : d ≠ e) : FiniteGaugeGroup :=
  (finitePlaquette k t x d e h).foldl
    (fun a edge => a * (if edge.2 then u edge.1 else (u edge.1)⁻¹)) 1
-- v13 exact normalized SU2 plaquette defect, trace divided by rank 2.
def finiteDirectionRank : FiniteDirection → Nat
  | .inl i => i.val
  | .inr _ => 3
noncomputable def finitePlaquetteDefect (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (h : d ≠ e) : ℝ :=
  1 - (Matrix.trace (finitePlaquetteHolonomy k t u x d e h :
    Matrix (Fin 2) (Fin 2) ℂ)).re / 2
-- Sum each positive anchor and increasing direction pair once; coupling beta is separate.
noncomputable def finiteWilsonAction (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) : ℝ :=
  ∑ x : FiniteOrigin k t, ∑ d : FiniteDirection, ∑ e : FiniteDirection,
    if h : finiteDirectionRank d < finiteDirectionRank e then
      finitePlaquetteDefect k t u x d e
        (fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he))
    else 0
local instance : ContinuousInv FiniteGaugeGroup :=
  ⟨continuous_induced_rng.mpr continuous_subtypeVal.star⟩
local instance : IsTopologicalGroup FiniteGaugeGroup where
theorem finitePlaquetteHolonomy_continuous (k : Fin 3 → Nat) (t : Nat)
    (x : FiniteOrigin k t) (d e : FiniteDirection) (h : d ≠ e) :
    Continuous (fun u : FiniteRawLink k t → FiniteGaugeGroup =>
      finitePlaquetteHolonomy k t u x d e h) :=
  ((((continuous_const : Continuous (fun _ : FiniteRawLink k t → FiniteGaugeGroup =>
       (1 : FiniteGaugeGroup))).mul
       (continuous_apply (x, d))).mul
       (continuous_apply (finiteNext k t x d, e))).mul
       (continuous_apply (finiteNext k t x e, d)).inv).mul
       (continuous_apply (x, e)).inv
theorem finitePlaquetteDefect_continuous (k : Fin 3 → Nat) (t : Nat)
    (x : FiniteOrigin k t) (d e : FiniteDirection) (h : d ≠ e) :
    Continuous (fun u : FiniteRawLink k t → FiniteGaugeGroup =>
      finitePlaquetteDefect k t u x d e h) :=
  continuous_const.sub ((Complex.continuous_re.comp
    (finitePlaquetteHolonomy_continuous k t x d e h).subtypeVal.matrix_trace).div_const 2)
theorem finiteWilsonAction_continuous (k : Fin 3 → Nat) (t : Nat) :
    Continuous (finiteWilsonAction k t) := by
  unfold finiteWilsonAction
  refine continuous_finsetSum _ (fun x _ =>
    continuous_finsetSum _ (fun d _ => continuous_finsetSum _ (fun e _ => ?_)))
  by_cases h : finiteDirectionRank d < finiteDirectionRank e
  · simpa only [dite_eq_left h] using
      finitePlaquetteDefect_continuous k t x d e
        (fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he))
  · simpa only [dite_eq_right h] using
      (continuous_const : Continuous (fun _ : FiniteRawLink k t → FiniteGaugeGroup => (0 : ℝ)))
open scoped ENNReal
open MeasureTheory TopologicalSpace
local instance : SecondCountableTopology (Matrix (Fin 2) (Fin 2) ℂ) :=
  inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → ℂ))
local instance : SecondCountableTopology FiniteGaugeGroup :=
  Topology.IsInducing.subtypeVal.secondCountableTopology
noncomputable section
local instance : MeasurableSpace FiniteGaugeGroup := borel FiniteGaugeGroup
local instance : BorelSpace FiniteGaugeGroup := ⟨rfl⟩
noncomputable def finiteWilsonWeight (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (u : FiniteRawLink k t → FiniteGaugeGroup) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (-β * finiteWilsonAction k t u))
theorem finiteWilsonWeight_continuous (k : Fin 3 → Nat) (t : Nat) (β : ℝ) :
    Continuous (finiteWilsonWeight k t β) :=
  ENNReal.continuous_ofReal.comp
    (Real.continuous_exp.comp (continuous_const.mul (finiteWilsonAction_continuous k t)))
theorem finiteWilsonWeight_measurable (k : Fin 3 → Nat) (t : Nat) (β : ℝ) :
    Measurable (finiteWilsonWeight k t β) :=
  (finiteWilsonWeight_continuous k t β).measurable
theorem finiteWilsonWeight_pos (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (u : FiniteRawLink k t → FiniteGaugeGroup) :
    0 < finiteWilsonWeight k t β u :=
  ENNReal.ofReal_pos.mpr (Real.exp_pos _)
theorem finiteWilsonWeight_lt_top (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (u : FiniteRawLink k t → FiniteGaugeGroup) :
    finiteWilsonWeight k t β u < ⊤ :=
  ENNReal.ofReal_lt_top
theorem finitePlaquetteDefect_nonneg (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (h : d ≠ e) :
    0 ≤ finitePlaquetteDefect k t u x d e h :=
  (AxiomWilsonStationaryCandidate.su2_trace_defect_bounded
    (finitePlaquetteHolonomy k t u x d e h)).1
theorem finiteWilsonAction_nonneg (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) : 0 ≤ finiteWilsonAction k t u := by
  unfold finiteWilsonAction
  refine Finset.sum_nonneg (fun x _ =>
    Finset.sum_nonneg (fun d _ => Finset.sum_nonneg (fun e _ => ?_)))
  by_cases h : finiteDirectionRank d < finiteDirectionRank e
  · simpa only [dite_eq_left h] using
      finitePlaquetteDefect_nonneg k t u x d e
        (fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he))
  · simp only [dite_eq_right h, le_refl]
theorem finiteWilsonWeight_le_one (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (hβ : 0 ≤ β) (u : FiniteRawLink k t → FiniteGaugeGroup) :
    finiteWilsonWeight k t β u ≤ 1 :=
  ENNReal.ofReal_le_one.mpr (Real.exp_le_one_iff.mpr
    (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hβ) (finiteWilsonAction_nonneg k t u)))
#print axioms finiteTimePeriod
#print axioms FiniteRawLink
#print axioms finiteDirectionToRaw
#print axioms finiteTimeNext
#print axioms finiteNext
#print axioms finitePlaquette
#print axioms finitePlaquetteHolonomy
#print axioms finiteDirectionRank
#print axioms finitePlaquetteDefect
#print axioms finiteWilsonAction
#print axioms finitePlaquetteHolonomy_continuous
#print axioms finitePlaquetteDefect_continuous
#print axioms finiteWilsonAction_continuous
#print axioms finiteWilsonWeight
#print axioms finiteWilsonWeight_continuous
#print axioms finiteWilsonWeight_measurable
#print axioms finiteWilsonWeight_pos
#print axioms finiteWilsonWeight_lt_top
#print axioms finitePlaquetteDefect_nonneg
#print axioms finiteWilsonAction_nonneg
#print axioms finiteWilsonWeight_le_one
end
end MassGapArchive.ConstructedDomain

namespace AxiomWilsonStationaryCandidate
open MeasureTheory TopologicalSpace
open scoped ENNReal
local instance : CompactSpace SU2 := su2_compactSpace
local instance : IsTopologicalGroup SU2 := su2_topological_group
local instance : SecondCountableTopology Mat2 :=
  inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → ℂ))
local instance : SecondCountableTopology SU2 :=
  Topology.IsInducing.subtypeVal.secondCountableTopology
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
noncomputable def su2NormalizedHaar : Measure SU2 :=
  Measure.haarMeasure (⊤ : PositiveCompacts SU2)
theorem su2NormalizedHaar_univ : su2NormalizedHaar Set.univ = 1 :=
  Measure.haarMeasure_self
local instance : IsProbabilityMeasure su2NormalizedHaar := ⟨su2NormalizedHaar_univ⟩
noncomputable def finiteProductHaar (k : Fin 3 → Nat) (t : Nat) :
    Measure (MassGapArchive.ConstructedDomain.FiniteRawLink k t → SU2) :=
  Measure.pi (fun _ : MassGapArchive.ConstructedDomain.FiniteRawLink k t => su2NormalizedHaar)
theorem finiteProductHaar_univ (k : Fin 3 → Nat) (t : Nat) :
    finiteProductHaar k t Set.univ = 1 :=
  show (Measure.pi (fun _ : MassGapArchive.ConstructedDomain.FiniteRawLink k t => su2NormalizedHaar)) Set.univ = 1 from measure_univ
local instance (k : Fin 3 → Nat) (t : Nat) : IsProbabilityMeasure (finiteProductHaar k t) :=
  ⟨finiteProductHaar_univ k t⟩

open MassGapArchive.ConstructedDomain
noncomputable def finiteWilsonZ (k : Fin 3 → Nat) (t : Nat) (β : ℝ) : ℝ≥0∞ :=
  ∫⁻ u, finiteWilsonWeight k t β u ∂finiteProductHaar k t
theorem finiteWilsonZ_pos (k : Fin 3 → Nat) (t : Nat) (β : ℝ) :
    0 < finiteWilsonZ k t β := by
  unfold finiteWilsonZ
  apply (lintegral_pos_iff_support (finiteWilsonWeight_measurable k t β)).mpr
  rw [show Function.support (finiteWilsonWeight k t β) = Set.univ from
      Set.eq_univ_of_forall (fun u => ne_of_gt (finiteWilsonWeight_pos k t β u))]
  rw [finiteProductHaar_univ]
  exact zero_lt_one
#print axioms su2NormalizedHaar
#print axioms su2NormalizedHaar_univ
#print axioms finiteProductHaar
#print axioms finiteProductHaar_univ
#print axioms finiteWilsonZ
#print axioms finiteWilsonZ_pos
theorem finiteWilsonZ_le_one (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) :
    finiteWilsonZ k t β ≤ 1 := by
  calc
    finiteWilsonZ k t β ≤ ∫⁻ _, (1 : ℝ≥0∞) ∂finiteProductHaar k t :=
      lintegral_mono (finiteWilsonWeight_le_one k t β hβ)
    _ = 1 := by simp [lintegral_const]
#print axioms finiteWilsonZ_le_one
theorem finiteWilsonZ_lt_top (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) :
    finiteWilsonZ k t β < ⊤ :=
  lt_of_le_of_lt (finiteWilsonZ_le_one k t β hβ) ENNReal.one_lt_top
#print axioms finiteWilsonZ_lt_top
noncomputable def finiteWilsonMeasure (k : Fin 3 → Nat) (t : Nat) (β : ℝ) :
    Measure (FiniteRawLink k t → SU2) :=
  (finiteWilsonZ k t β)⁻¹ • (finiteProductHaar k t).withDensity (finiteWilsonWeight k t β)
theorem finiteWilsonMeasure_univ (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) :
    finiteWilsonMeasure k t β Set.univ = 1 := by
  rw [finiteWilsonMeasure, smul_apply, withDensity_apply _ MeasurableSet.univ,
    Measure.restrict_univ]
  change (finiteWilsonZ k t β)⁻¹ * finiteWilsonZ k t β = 1
  exact ENNReal.inv_mul_cancel (ne_of_gt (finiteWilsonZ_pos k t β))
    (ne_of_lt (finiteWilsonZ_lt_top k t β hβ))
#print axioms finiteWilsonMeasure
#print axioms finiteWilsonMeasure_univ
theorem finiteWilsonMeasure_probability (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) :
    IsProbabilityMeasure (finiteWilsonMeasure k t β) :=
  ⟨finiteWilsonMeasure_univ k t β hβ⟩
#print axioms finiteWilsonMeasure_probability
/-! Finite-regulator comparison only. This is not stationary-law
construction or a volume-uniform physical estimate. -/
theorem finiteWilsonAction_le_two_sum (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → SU2) :
    finiteWilsonAction k t u ≤ ∑ _x : FiniteOrigin k t, ∑ _d : FiniteDirection,
      ∑ _e : FiniteDirection, (2 : ℝ) := by
  unfold finiteWilsonAction
  refine Finset.sum_le_sum (fun x _ => Finset.sum_le_sum (fun d _ =>
    Finset.sum_le_sum (fun e _ => ?_)))
  by_cases h : finiteDirectionRank d < finiteDirectionRank e
  · simpa only [dite_eq_left h, finitePlaquetteDefect] using
      (su2_trace_defect_bounded (finitePlaquetteHolonomy k t u x d e
        (fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he)))).2
  · simp only [dite_eq_right h]
    norm_num
noncomputable def finiteWilsonActionCap (k : Fin 3 → Nat) (t : Nat) : ℝ :=
  ∑ _x : FiniteOrigin k t, ∑ _d : FiniteDirection, ∑ _e : FiniteDirection, (2 : ℝ)
noncomputable def finiteWilsonWeightFloor (k : Fin 3 → Nat) (t : Nat) (β : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (-β * finiteWilsonActionCap k t))
theorem finiteWilsonWeightFloor_pos (k : Fin 3 → Nat) (t : Nat) (β : ℝ) :
    0 < finiteWilsonWeightFloor k t β := ENNReal.ofReal_pos.mpr (Real.exp_pos _)
theorem finiteWilsonWeight_ge_floor (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (hβ : 0 ≤ β) (u : FiniteRawLink k t → SU2) :
    finiteWilsonWeightFloor k t β ≤ finiteWilsonWeight k t β u := by
  apply ENNReal.ofReal_le_ofReal
  apply Real.exp_le_exp.mpr
  apply mul_le_mul_of_nonpos_left _ (neg_nonpos.mpr hβ)
  exact finiteWilsonAction_le_two_sum k t u
theorem finiteWilsonZ_ge_floor (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) :
    finiteWilsonWeightFloor k t β ≤ finiteWilsonZ k t β := by
  calc
    finiteWilsonWeightFloor k t β =
      ∫⁻ _, finiteWilsonWeightFloor k t β ∂finiteProductHaar k t := by simp [lintegral_const]
    _ ≤ finiteWilsonZ k t β := lintegral_mono (finiteWilsonWeight_ge_floor k t β hβ)
theorem finiteWilsonMeasure_lower (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (hβ : 0 ≤ β) (s : Set (FiniteRawLink k t → SU2)) (hs : MeasurableSet s) :
    finiteWilsonWeightFloor k t β * finiteProductHaar k t s ≤ finiteWilsonMeasure k t β s := by
  rw [finiteWilsonMeasure, smul_apply, withDensity_apply _ hs]
  have hZ : 1 ≤ (finiteWilsonZ k t β)⁻¹ := by
    simpa using (ENNReal.inv_le_inv.mpr (finiteWilsonZ_le_one k t β hβ))
  calc
    finiteWilsonWeightFloor k t β * finiteProductHaar k t s =
      ∫⁻ _, finiteWilsonWeightFloor k t β ∂(finiteProductHaar k t).restrict s := by
        rw [lintegral_const, Measure.restrict_apply MeasurableSet.univ, Set.univ_inter]
    _ ≤ ∫⁻ u, finiteWilsonWeight k t β u ∂(finiteProductHaar k t).restrict s :=
      lintegral_mono (finiteWilsonWeight_ge_floor k t β hβ)
    _ ≤ (finiteWilsonZ k t β)⁻¹ *
      ∫⁻ u, finiteWilsonWeight k t β u ∂(finiteProductHaar k t).restrict s := by
        simpa only [one_mul] using mul_le_mul_of_nonneg_right hZ
          (show 0 ≤ (∫⁻ u, finiteWilsonWeight k t β u ∂(finiteProductHaar k t).restrict s) from zero_le)
theorem finiteWilsonMeasure_upper (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (hβ : 0 ≤ β) (s : Set (FiniteRawLink k t → SU2)) (hs : MeasurableSet s) :
    finiteWilsonMeasure k t β s ≤
      (finiteWilsonZ k t β)⁻¹ * finiteProductHaar k t s := by
  rw [finiteWilsonMeasure, smul_apply, withDensity_apply _ hs]
  apply mul_le_mul_of_nonneg_left _ (zero_le)
  calc
    (∫⁻ u, finiteWilsonWeight k t β u ∂(finiteProductHaar k t).restrict s) ≤
      ∫⁻ _, (1 : ℝ≥0∞) ∂(finiteProductHaar k t).restrict s :=
        lintegral_mono (finiteWilsonWeight_le_one k t β hβ)
    _ = finiteProductHaar k t s := by
      rw [lintegral_const, Measure.restrict_apply MeasurableSet.univ, Set.univ_inter, one_mul]
#print axioms finiteWilsonAction_le_two_sum
#print axioms finiteWilsonWeightFloor_pos
#print axioms finiteWilsonWeight_ge_floor
#print axioms finiteWilsonZ_ge_floor
#print axioms finiteWilsonMeasure_lower
#print axioms finiteWilsonMeasure_upper

/-- Actual finite-period SU(2) specialization of continuum ledger C01,
not an arbitrary proposition supplied by a caller. -/
def finiteSU2C01 : Prop :=
  ∀ (k : Fin 3 → Nat) (t : Nat) (β : ℝ), 0 ≤ β →
    0 < finiteWilsonZ k t β ∧ finiteWilsonZ k t β < ⊤ ∧
      IsProbabilityMeasure (finiteWilsonMeasure k t β)
theorem finiteSU2C01_verified : finiteSU2C01 := by
  intro k t β hβ
  exact ⟨finiteWilsonZ_pos k t β, finiteWilsonZ_lt_top k t β hβ,
    finiteWilsonMeasure_probability k t β hβ⟩
#print axioms finiteSU2C01_verified
/-- Gauge transformation of the exact finite periodic raw configuration. -/
def finiteGaugeTransform (k : Fin 3 → Nat) (t : Nat)
    (G : FiniteOrigin k t → SU2) (u : FiniteRawLink k t → SU2) :
    FiniteRawLink k t → SU2 :=
  fun e => G e.1 * u e * (G (finiteNext k t e.1 e.2))⁻¹
theorem finiteNext_distinct_commute (k : Fin 3 → Nat) (t : Nat)
    (x : FiniteOrigin k t) (d e : FiniteDirection) (h : d ≠ e) :
    finiteNext k t (finiteNext k t x d) e = finiteNext k t (finiteNext k t x e) d := by
  cases d with
  | inl i =>
    cases e with
    | inl j =>
      have hij : i ≠ j := fun he => h (congrArg (Sum.inl : Fin 3 → FiniteDirection) he)
      simp only [finiteNext, spatialNext_commute k x.2 i j hij]
    | inr _ => rfl
  | inr z =>
    cases e with
    | inl _ => rfl
    | inr z' => exact False.elim (h (congrArg (Sum.inr : Unit → FiniteDirection) (Subsingleton.elim z z')))
theorem finitePlaquetteHolonomy_gauge (k : Fin 3 → Nat) (t : Nat)
    (G : FiniteOrigin k t → SU2) (u : FiniteRawLink k t → SU2)
    (x : FiniteOrigin k t) (d e : FiniteDirection) (h : d ≠ e) :
    finitePlaquetteHolonomy k t (finiteGaugeTransform k t G u) x d e h =
      G x * finitePlaquetteHolonomy k t u x d e h * (G x)⁻¹ := by
  simp [finitePlaquetteHolonomy, finitePlaquette, finiteGaugeTransform,
    finiteNext_distinct_commute k t x d e h, mul_assoc, mul_inv_rev]
theorem finitePlaquetteDefect_gauge (k : Fin 3 → Nat) (t : Nat)
    (G : FiniteOrigin k t → SU2) (u : FiniteRawLink k t → SU2)
    (x : FiniteOrigin k t) (d e : FiniteDirection) (h : d ≠ e) :
    finitePlaquetteDefect k t (finiteGaugeTransform k t G u) x d e h =
      finitePlaquetteDefect k t u x d e h := by
  unfold finitePlaquetteDefect
  rw [finitePlaquetteHolonomy_gauge]
  let H := finitePlaquetteHolonomy k t u x d e h
  have htrace : Matrix.trace ((G x * H * (G x)⁻¹ : SU2) : Mat2) =
      Matrix.trace (H : Mat2) := by
    calc
      Matrix.trace ((G x * H * (G x)⁻¹ : SU2) : Mat2) =
        Matrix.trace (((G x)⁻¹ * (G x * H) : SU2) : Mat2) := Matrix.trace_mul_comm _ _
      _ = Matrix.trace (H : Mat2) := by rw [inv_mul_cancel_left]
  rw [htrace]
theorem finiteWilsonAction_gauge (k : Fin 3 → Nat) (t : Nat)
    (G : FiniteOrigin k t → SU2) (u : FiniteRawLink k t → SU2) :
    finiteWilsonAction k t (finiteGaugeTransform k t G u) = finiteWilsonAction k t u := by
  unfold finiteWilsonAction
  refine Finset.sum_congr rfl (fun x _ => Finset.sum_congr rfl (fun d _ =>
    Finset.sum_congr rfl (fun e _ => ?_)))
  by_cases h : finiteDirectionRank d < finiteDirectionRank e
  · simp only [dite_eq_left h, finitePlaquetteDefect_gauge]
  · simp only [dite_eq_right h]
theorem finiteWilsonWeight_gauge (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (G : FiniteOrigin k t → SU2) (u : FiniteRawLink k t → SU2) :
    finiteWilsonWeight k t β (finiteGaugeTransform k t G u) = finiteWilsonWeight k t β u := by
  unfold finiteWilsonWeight
  rw [finiteWilsonAction_gauge]
#print axioms finiteNext_distinct_commute
#print axioms finitePlaquetteHolonomy_gauge
#print axioms finitePlaquetteDefect_gauge
#print axioms finiteWilsonAction_gauge
#print axioms finiteWilsonWeight_gauge

local instance : Measure.IsMulLeftInvariant su2NormalizedHaar := by
  unfold su2NormalizedHaar
  infer_instance
theorem su2NormalizedHaar_right_map_univ (g : SU2) :
    (Measure.map (fun u : SU2 => u * g) su2NormalizedHaar) Set.univ = 1 := by
  rw [Measure.map_apply (measurable_mul_const g) MeasurableSet.univ]
  simp
theorem su2NormalizedHaar_right_invariant : Measure.IsMulRightInvariant su2NormalizedHaar := by
  constructor
  intro g
  let ν := Measure.map (fun u : SU2 => u * g) su2NormalizedHaar
  have hν : ν Set.univ = 1 := su2NormalizedHaar_right_map_univ g
  let _ : IsProbabilityMeasure ν := ⟨hν⟩
  let _ : Measure.IsMulLeftInvariant ν := by
    change Measure.IsMulLeftInvariant (Measure.map (fun u : SU2 => u * g) su2NormalizedHaar)
    infer_instance
  exact ((Measure.haarMeasure_eq_iff (⊤ : PositiveCompacts SU2) ν).2
    (by change ν Set.univ = 1; exact hν)).symm
local instance : Measure.IsMulRightInvariant su2NormalizedHaar := su2NormalizedHaar_right_invariant
local instance (k : Fin 3 → Nat) (t : Nat) : Measure.IsMulLeftInvariant (finiteProductHaar k t) := by
  unfold finiteProductHaar
  infer_instance
local instance (k : Fin 3 → Nat) (t : Nat) : Measure.IsMulRightInvariant (finiteProductHaar k t) := by
  unfold finiteProductHaar
  infer_instance
theorem finiteProductHaar_gauge_preserving (k : Fin 3 → Nat) (t : Nat)
    (G : FiniteOrigin k t → SU2) :
    MeasurePreserving (finiteGaugeTransform k t G) (finiteProductHaar k t) (finiteProductHaar k t) := by
  let L : FiniteRawLink k t → SU2 := fun e => G e.1
  let R : FiniteRawLink k t → SU2 := fun e => (G (finiteNext k t e.1 e.2))⁻¹
  exact (measurePreserving_mul_right (finiteProductHaar k t) R).comp
    (measurePreserving_mul_left (finiteProductHaar k t) L)
theorem finiteWilsonMeasure_gauge_preserving (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (G : FiniteOrigin k t → SU2) :
    MeasurePreserving (finiteGaugeTransform k t G) (finiteWilsonMeasure k t β) (finiteWilsonMeasure k t β) := by
  have hp := finiteProductHaar_gauge_preserving k t G
  refine ⟨hp.measurable, ?_⟩
  ext s hs
  rw [Measure.map_apply hp.measurable hs]
  simp only [finiteWilsonMeasure, smul_apply, withDensity_apply _ (hp.measurable hs),
    withDensity_apply _ hs]
  congr 1
  simpa only [finiteWilsonWeight_gauge] using
    hp.setLIntegral_comp_preimage hs (finiteWilsonWeight_measurable k t β)
/-- Actual finite-period SU(2) specialization of continuum ledger C02. -/
def finiteSU2C02 : Prop :=
  ∀ (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (G : FiniteOrigin k t → SU2),
    MeasurePreserving (finiteGaugeTransform k t G)
      (finiteWilsonMeasure k t β) (finiteWilsonMeasure k t β)
theorem finiteSU2C02_verified : finiteSU2C02 := finiteWilsonMeasure_gauge_preserving
#print axioms su2NormalizedHaar_right_invariant
#print axioms finiteProductHaar_gauge_preserving
#print axioms finiteWilsonMeasure_gauge_preserving
#print axioms finiteSU2C02_verified
end
end AxiomWilsonStationaryCandidate

