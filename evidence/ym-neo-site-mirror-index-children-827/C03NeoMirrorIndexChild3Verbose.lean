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
/-! Canonical verified finite SU(2) continuum prefix. These fields are
the actual fixed finite statements, not caller-chosen propositions.
C03–C52 are intentionally unbound here: they remain mathematical
obligations and do not become accepted by a legacy ledger witness. -/
structure FiniteSU2VerifiedContinuumPrefix : Prop where
  c01 : finiteSU2C01
  c02 : finiteSU2C02

theorem finiteSU2VerifiedContinuumPrefix_verified :
    FiniteSU2VerifiedContinuumPrefix :=
  ⟨finiteSU2C01_verified, finiteSU2C02_verified⟩

/-- Metadata only: all later continuum interface IDs are unbound. -/
def finiteSU2CanonicalUnboundIDs : List Nat :=
  (List.range 50).map (fun i => i + 3)

#print axioms finiteSU2VerifiedContinuumPrefix_verified
end
end AxiomWilsonStationaryCandidate

/-! FIN-C03.RP02d.1 exact normalized compact SU(2) Haar inversion.
This uses two-sided Haar uniqueness, not commutativity. -/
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
local instance : IsProbabilityMeasure su2NormalizedHaar := ⟨su2NormalizedHaar_univ⟩
local instance : Measure.IsMulRightInvariant su2NormalizedHaar := su2NormalizedHaar_right_invariant
theorem su2NormalizedHaar_inv_univ :
    su2NormalizedHaar.inv Set.univ = 1 := by
  rw [Measure.inv_def, Measure.map_apply measurable_inv MeasurableSet.univ]
  simpa only [Set.preimage_univ] using su2NormalizedHaar_univ
theorem su2NormalizedHaar_inv_invariant : Measure.IsInvInvariant su2NormalizedHaar := by
  constructor
  let ν : Measure SU2 := su2NormalizedHaar.inv
  have hν : ν Set.univ = 1 := su2NormalizedHaar_inv_univ
  let _ : IsProbabilityMeasure ν := ⟨hν⟩
  let _ : Measure.IsMulLeftInvariant ν := by
    change Measure.IsMulLeftInvariant su2NormalizedHaar.inv
    infer_instance
  exact ((Measure.haarMeasure_eq_iff (⊤ : PositiveCompacts SU2) ν).2
    (by change ν Set.univ = 1; exact hν)).symm
theorem su2NormalizedHaar_inv_preserving :
    MeasurePreserving (fun u : SU2 => u⁻¹) su2NormalizedHaar su2NormalizedHaar := by
  let _ : Measure.IsInvInvariant su2NormalizedHaar := su2NormalizedHaar_inv_invariant
  exact Measure.measurePreserving_inv su2NormalizedHaar
#print axioms su2NormalizedHaar_inv_univ
#print axioms su2NormalizedHaar_inv_invariant
#print axioms su2NormalizedHaar_inv_preserving
end
end AxiomWilsonStationaryCandidate


/-! FIN-C03.RP01 Native finite temporal reflection geometry only.
This proves no measure invariance, half-support factorization or reflection positivity. -/
namespace MassGapArchive.ConstructedDomain
/-- Exact site-plane reflection j ↦ -j (mod the actual even temporal period). -/
def finiteTimeReflectSite (t : Nat) (x : FiniteTime t) : FiniteTime t :=
  ⟨if x.val = 0 then 0 else finiteTimePeriod t - x.val, by
    have hx := x.isLt
    by_cases h : x.val = 0
    · simp [h]; omega
    · simp [h]; omega⟩
theorem finiteTimeReflectSite_involutive (t : Nat) :
    Function.Involutive (finiteTimeReflectSite t) := by
  intro x
  apply Fin.ext
  have hx := x.isLt
  by_cases h : x.val = 0
  · simp [finiteTimeReflectSite, h]
  · have hp : 0 < finiteTimePeriod t - x.val := by omega
    simp [finiteTimeReflectSite, h, Nat.ne_of_gt hp]
    omega
/-- Actual finite step coordinate formula, separating its wrapping case. -/
theorem finiteTimeNext_val_cases (t : Nat) (x : FiniteTime t) :
    (finiteTimeNext t x).val =
      if x.val + 1 = finiteTimePeriod t then 0 else x.val + 1 := by
  change (x.val + 1) % finiteTimePeriod t = _
  have hx := x.isLt
  by_cases h : x.val + 1 = finiteTimePeriod t
  · simp [h]
  · have ht : x.val + 1 < finiteTimePeriod t := by omega
    simp [h, Nat.mod_eq_of_lt ht]
theorem finiteTimeReflectSite_val (t : Nat) (x : FiniteTime t) :
    (finiteTimeReflectSite t x).val =
      if x.val = 0 then 0 else finiteTimePeriod t - x.val := rfl
/-- Positive time step becomes a negative time step under actual site reflection. -/
theorem finiteTimeReflectSite_reverse_next (t : Nat) (x : FiniteTime t) :
    finiteTimeNext t (finiteTimeReflectSite t (finiteTimeNext t x)) =
      finiteTimeReflectSite t x := by
  apply Fin.ext
  have hx := x.isLt
  have hN := period_ge_four (fun _ => t) 0
  change 4 ≤ finiteTimePeriod t at hN
  simp only [finiteTimeNext_val_cases, finiteTimeReflectSite_val]
  split_ifs <;> first | contradiction | omega
/-- The adjacent link-plane reflection j ↦ 1−j modulo the same temporal period. -/
def finiteTimeReflectLink (t : Nat) (x : FiniteTime t) : FiniteTime t :=
  finiteTimeNext t (finiteTimeReflectSite t x)
theorem finiteTimeReflectLink_involutive (t : Nat) :
    Function.Involutive (finiteTimeReflectLink t) := by
  intro x
  exact (finiteTimeReflectSite_reverse_next t (finiteTimeReflectSite t x)).trans
    (finiteTimeReflectSite_involutive t x)
theorem finiteTimeReflectLink_reverse_next (t : Nat) (x : FiniteTime t) :
    finiteTimeNext t (finiteTimeReflectLink t (finiteTimeNext t x)) =
      finiteTimeReflectLink t x := by
  exact congrArg (finiteTimeNext t) (finiteTimeReflectSite_reverse_next t x)
#print axioms finiteTimeReflectLink_involutive
#print axioms finiteTimeReflectLink_reverse_next
#print axioms finiteTimeNext_val_cases
#print axioms finiteTimeReflectSite_val
#print axioms finiteTimeReflectSite_involutive
#print axioms finiteTimeReflectSite_reverse_next
end MassGapArchive.ConstructedDomain


/-! FIN-C03.RP02a Native raw oriented-link geometry only. No plaquette/action or measure reflection, and no positivity conclusion. -/
namespace MassGapArchive.ConstructedDomain
/-- Reflect time, preserving the spatial coordinate of a finite vertex. -/
def finiteReflectOrigin (k : Fin 3 → Nat) (t : Nat) (r : FiniteTime t → FiniteTime t)
    (x : FiniteOrigin k t) : FiniteOrigin k t := (r x.1, x.2)
/-- Raw positively oriented representative after reflection. A temporal edge
    has its reflected base at the original reflected endpoint, not its start. -/
def finiteReflectRawLink (k : Fin 3 → Nat) (t : Nat) (r : FiniteTime t → FiniteTime t)
    (l : FiniteRawLink k t) : FiniteRawLink k t :=
  match l.2 with
  | .inl i => (finiteReflectOrigin k t r l.1, .inl i)
  | .inr v => (finiteReflectOrigin k t r (finiteNext k t l.1 (.inr v)), .inr v)
theorem finiteReflectRawLink_involutive (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (hr : Function.Involutive r)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x) :
    Function.Involutive (finiteReflectRawLink k t r) := by
  intro l
  rcases l with ⟨⟨j, x⟩, d⟩
  cases d with
  | inl i => simp [finiteReflectRawLink, finiteReflectOrigin, hr j]
  | inr v => simp [finiteReflectRawLink, finiteReflectOrigin, finiteNext, hrev j, hr j]
abbrev FiniteSignedLink (k : Fin 3 → Nat) (t : Nat) := FiniteRawLink k t × Bool
def finiteSignedSource (k : Fin 3 → Nat) (t : Nat) (l : FiniteSignedLink k t) : FiniteOrigin k t :=
  if l.2 then l.1.1 else finiteNext k t l.1.1 l.1.2
def finiteSignedTarget (k : Fin 3 → Nat) (t : Nat) (l : FiniteSignedLink k t) : FiniteOrigin k t :=
  if l.2 then finiteNext k t l.1.1 l.1.2 else l.1.1
/-- Spatial orientation preserved, temporal orientation reversed. -/
def finiteReflectSignedLink (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (l : FiniteSignedLink k t) : FiniteSignedLink k t :=
  (finiteReflectRawLink k t r l.1, match l.1.2 with
    | .inl _ => l.2
    | .inr _ => !l.2)
theorem finiteReflectSignedLink_source (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x)
    (l : FiniteSignedLink k t) :
    finiteSignedSource k t (finiteReflectSignedLink k t r l) =
      finiteReflectOrigin k t r (finiteSignedSource k t l) := by
  rcases l with ⟨⟨⟨j, x⟩, d⟩, b⟩
  cases d <;> cases b <;>
    simp [finiteSignedSource, finiteReflectSignedLink, finiteReflectRawLink, finiteReflectOrigin, finiteNext, hrev]
theorem finiteReflectSignedLink_target (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x)
    (l : FiniteSignedLink k t) :
    finiteSignedTarget k t (finiteReflectSignedLink k t r l) =
      finiteReflectOrigin k t r (finiteSignedTarget k t l) := by
  rcases l with ⟨⟨⟨j, x⟩, d⟩, b⟩
  cases d <;> cases b <;>
    simp [finiteSignedTarget, finiteReflectSignedLink, finiteReflectRawLink, finiteReflectOrigin, finiteNext, hrev]
theorem finiteSiteRawReflection_involutive (k : Fin 3 → Nat) (t : Nat) :
    Function.Involutive (finiteReflectRawLink k t (finiteTimeReflectSite t)) :=
  finiteReflectRawLink_involutive k t _ (finiteTimeReflectSite_involutive t)
    (finiteTimeReflectSite_reverse_next t)
theorem finiteLinkRawReflection_involutive (k : Fin 3 → Nat) (t : Nat) :
    Function.Involutive (finiteReflectRawLink k t (finiteTimeReflectLink t)) :=
  finiteReflectRawLink_involutive k t _ (finiteTimeReflectLink_involutive t)
    (finiteTimeReflectLink_reverse_next t)
#print axioms finiteReflectRawLink_involutive
#print axioms finiteReflectSignedLink_source
#print axioms finiteReflectSignedLink_target
#print axioms finiteSiteRawReflection_involutive
#print axioms finiteLinkRawReflection_involutive
end MassGapArchive.ConstructedDomain


/-! FIN-C03.RP02b actual gauge-valued reflection and ordered signed path identity.
No reanchored plaquette trace, action/measure invariance or reflection positivity is asserted. -/
namespace MassGapArchive.ConstructedDomain
/-- Actual finite SU(2) link configuration reflection. Spatial representatives
    retain orientation, temporal representatives are inverted. -/
def finiteReflectConfiguration (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (u : FiniteRawLink k t → FiniteGaugeGroup) :
    FiniteRawLink k t → FiniteGaugeGroup :=
  fun l => match l.2 with
    | .inl _ => u (finiteReflectRawLink k t r l)
    | .inr _ => (u (finiteReflectRawLink k t r l))⁻¹
theorem finiteReflectConfiguration_involutive (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (hr : Function.Involutive r)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x) :
    Function.Involutive (finiteReflectConfiguration k t r) := by
  intro u
  funext l
  rcases l with ⟨⟨j, x⟩, d⟩
  cases d with
  | inl i => simp [finiteReflectConfiguration, finiteReflectRawLink, finiteReflectOrigin, hr j]
  | inr v => simp [finiteReflectConfiguration, finiteReflectRawLink, finiteReflectOrigin, finiteNext, hrev j, hr j]
/-- Signed evaluation uses the identical value/inverse convention of the root finite plaquette. -/
def finiteSignedValue (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) (l : FiniteSignedLink k t) : FiniteGaugeGroup :=
  if l.2 then u l.1 else (u l.1)⁻¹
theorem finiteReflectConfiguration_signedValue (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (u : FiniteRawLink k t → FiniteGaugeGroup)
    (l : FiniteSignedLink k t) :
    finiteSignedValue k t (finiteReflectConfiguration k t r u) l =
      finiteSignedValue k t u (finiteReflectSignedLink k t r l) := by
  rcases l with ⟨⟨⟨j,x⟩,d⟩,b⟩
  cases d <;> cases b <;>
    simp [finiteSignedValue, finiteReflectConfiguration, finiteReflectSignedLink]
/-- Ordered path holonomy, with group multiplication in the actual orientation order. -/
def finitePathHolonomy (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup)
    (path : List (FiniteSignedLink k t)) : FiniteGaugeGroup :=
  path.foldl (fun a l => a * finiteSignedValue k t u l) 1
theorem finitePathHolonomy_reflect (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (u : FiniteRawLink k t → FiniteGaugeGroup)
    (path : List (FiniteSignedLink k t)) :
    finitePathHolonomy k t (finiteReflectConfiguration k t r u) path =
      finitePathHolonomy k t u (path.map (finiteReflectSignedLink k t r)) := by
  simp only [finitePathHolonomy, List.foldl_map, finiteReflectConfiguration_signedValue]
theorem finitePlaquetteHolonomy_reflect_path (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (u : FiniteRawLink k t → FiniteGaugeGroup)
    (x : FiniteOrigin k t) (d e : FiniteDirection) (h : d ≠ e) :
    finitePlaquetteHolonomy k t (finiteReflectConfiguration k t r u) x d e h =
      finitePathHolonomy k t u ((finitePlaquette k t x d e h).map (finiteReflectSignedLink k t r)) :=
  finitePathHolonomy_reflect k t r u (finitePlaquette k t x d e h)
theorem finiteSiteConfigurationReflection_involutive (k : Fin 3 → Nat) (t : Nat) :
    Function.Involutive (finiteReflectConfiguration k t (finiteTimeReflectSite t)) :=
  finiteReflectConfiguration_involutive k t _ (finiteTimeReflectSite_involutive t)
    (finiteTimeReflectSite_reverse_next t)
theorem finiteLinkConfigurationReflection_involutive (k : Fin 3 → Nat) (t : Nat) :
    Function.Involutive (finiteReflectConfiguration k t (finiteTimeReflectLink t)) :=
  finiteReflectConfiguration_involutive k t _ (finiteTimeReflectLink_involutive t)
    (finiteTimeReflectLink_reverse_next t)
#print axioms finiteReflectConfiguration_involutive
#print axioms finiteReflectConfiguration_signedValue
#print axioms finitePathHolonomy_reflect
#print axioms finitePlaquetteHolonomy_reflect_path
#print axioms finiteSiteConfigurationReflection_involutive
#print axioms finiteLinkConfigurationReflection_involutive
end MassGapArchive.ConstructedDomain



/-! FIN-C03.RP02c.1: exact reflected holonomy reanchoring for the
canonical spatial-spatial and spatial-temporal plaquette orientations.
No trace/action invariance, half-support factorization or positivity yet. -/
namespace MassGapArchive.ConstructedDomain
theorem finitePlaquetteHolonomy_reflect_spatial (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (u : FiniteRawLink k t → FiniteGaugeGroup)
    (x : FiniteOrigin k t) (i j : Fin 3)
    (h : (Sum.inl i : FiniteDirection) ≠ Sum.inl j) :
    finitePlaquetteHolonomy k t (finiteReflectConfiguration k t r u) x (.inl i) (.inl j) h =
      finitePlaquetteHolonomy k t u (finiteReflectOrigin k t r x) (.inl i) (.inl j) h := by
  rcases x with ⟨time, space⟩
  rfl

/-- Mixed plaquettes are reanchored at the reflected original temporal endpoint.
Their ordered loop after reflection is the conjugate of the inverse canonical loop. -/
theorem finitePlaquetteHolonomy_reflect_mixed (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x)
    (u : FiniteRawLink k t → FiniteGaugeGroup)
    (x : FiniteOrigin k t) (i : Fin 3) (v : Unit)
    (h : (Sum.inl i : FiniteDirection) ≠ Sum.inr v) :
    let y := finiteReflectOrigin k t r (finiteNext k t x (.inr v))
    let D := u (y, .inr v)
    finitePlaquetteHolonomy k t (finiteReflectConfiguration k t r u) x (.inl i) (.inr v) h =
      D⁻¹ * (finitePlaquetteHolonomy k t u y (.inl i) (.inr v) h)⁻¹ * D := by
  rcases x with ⟨time, space⟩
  simp [finitePlaquetteHolonomy, finitePlaquette, finiteReflectConfiguration,
    finiteReflectRawLink, finiteReflectOrigin, finiteNext, hrev, mul_inv_rev, mul_assoc]
#print axioms finitePlaquetteHolonomy_reflect_spatial
#print axioms finitePlaquetteHolonomy_reflect_mixed
end MassGapArchive.ConstructedDomain

/-! FIN-C03.RP02c.2: normalized real trace/defect invariance under
the verified reanchoring, plus actual finite anchor involutions. -/
namespace MassGapArchive.ConstructedDomain
theorem finiteSU2_trace_re_inv (H : FiniteGaugeGroup) :
    (Matrix.trace ((H⁻¹ : FiniteGaugeGroup) : Matrix (Fin 2) (Fin 2) ℂ)).re =
      (Matrix.trace (H : Matrix (Fin 2) (Fin 2) ℂ)).re := by
  change (Matrix.trace (Matrix.conjTranspose (H : Matrix (Fin 2) (Fin 2) ℂ))).re = _
  rw [Matrix.trace_conjTranspose]
  rfl

theorem finiteSU2_trace_conj (G H : FiniteGaugeGroup) :
    Matrix.trace ((G * H * G⁻¹ : FiniteGaugeGroup) : Matrix (Fin 2) (Fin 2) ℂ) =
      Matrix.trace (H : Matrix (Fin 2) (Fin 2) ℂ) := by
  calc
    Matrix.trace ((G * H * G⁻¹ : FiniteGaugeGroup) : Matrix (Fin 2) (Fin 2) ℂ) =
        Matrix.trace ((G⁻¹ * (G * H) : FiniteGaugeGroup) : Matrix (Fin 2) (Fin 2) ℂ) :=
      Matrix.trace_mul_comm _ _
    _ = Matrix.trace (H : Matrix (Fin 2) (Fin 2) ℂ) := by rw [inv_mul_cancel_left]
theorem finiteReflectOrigin_involutive (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (hr : Function.Involutive r) :
    Function.Involutive (finiteReflectOrigin k t r) := by
  intro x
  rcases x with ⟨j,z⟩
  simp [finiteReflectOrigin, hr j]
theorem finiteReflectMixedAnchor_involutive (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (hr : Function.Involutive r)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x) (v : Unit) :
    Function.Involutive (fun x : FiniteOrigin k t =>
      finiteReflectOrigin k t r (finiteNext k t x (.inr v))) := by
  intro x
  rcases x with ⟨j,z⟩
  simp [finiteReflectOrigin, finiteNext, hrev j, hr j]

theorem finitePlaquetteDefect_reflect_mixed (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x)
    (u : FiniteRawLink k t → FiniteGaugeGroup)
    (x : FiniteOrigin k t) (i : Fin 3) (v : Unit)
    (h : (Sum.inl i : FiniteDirection) ≠ Sum.inr v) :
    finitePlaquetteDefect k t (finiteReflectConfiguration k t r u) x (.inl i) (.inr v) h =
      finitePlaquetteDefect k t u (finiteReflectOrigin k t r (finiteNext k t x (.inr v))) (.inl i) (.inr v) h := by
  unfold finitePlaquetteDefect
  rw [finitePlaquetteHolonomy_reflect_mixed k t r hrev]
  let D := u (finiteReflectOrigin k t r (finiteNext k t x (.inr v)), .inr v)
  let H := finitePlaquetteHolonomy k t u (finiteReflectOrigin k t r (finiteNext k t x (.inr v))) (.inl i) (.inr v) h
  have hc := finiteSU2_trace_conj D⁻¹ H⁻¹
  rw [inv_inv] at hc
  change 1 - (Matrix.trace ((D⁻¹ * H⁻¹ * D : FiniteGaugeGroup) : Matrix (Fin 2) (Fin 2) ℂ)).re / 2 = 1 - (Matrix.trace (H : Matrix (Fin 2) (Fin 2) ℂ)).re / 2
  rw [hc, finiteSU2_trace_re_inv]
#print axioms finiteSU2_trace_re_inv
#print axioms finiteSU2_trace_conj
#print axioms finiteReflectOrigin_involutive
#print axioms finiteReflectMixedAnchor_involutive
#print axioms finitePlaquetteDefect_reflect_mixed
end MassGapArchive.ConstructedDomain

/-! FIN-C03.RP02c.3 exact sum over reflected anchors in the actual action. -/
namespace MassGapArchive.ConstructedDomain
theorem finitePlaquetteDefect_reflect_spatial (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (u : FiniteRawLink k t → FiniteGaugeGroup)
    (x : FiniteOrigin k t) (i j : Fin 3)
    (h : (Sum.inl i : FiniteDirection) ≠ Sum.inl j) :
    finitePlaquetteDefect k t (finiteReflectConfiguration k t r u) x (.inl i) (.inl j) h =
      finitePlaquetteDefect k t u (finiteReflectOrigin k t r x) (.inl i) (.inl j) h := by
  unfold finitePlaquetteDefect
  rw [finitePlaquetteHolonomy_reflect_spatial]
theorem finitePlaquetteDefect_reflect_pair_sum (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (hr : Function.Involutive r)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x)
    (u : FiniteRawLink k t → FiniteGaugeGroup)
    (d e : FiniteDirection) (h : finiteDirectionRank d < finiteDirectionRank e) :
    (∑ x : FiniteOrigin k t, finitePlaquetteDefect k t (finiteReflectConfiguration k t r u) x d e
      (fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he))) =
    ∑ x : FiniteOrigin k t, finitePlaquetteDefect k t u x d e
      (fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he)) := by
  cases d with
  | inl i =>
    cases e with
    | inl j =>
      apply Fintype.sum_bijective _ (finiteReflectOrigin_involutive k t r hr).bijective
      intro x
      exact finitePlaquetteDefect_reflect_spatial k t r u x i j _
    | inr v =>
      apply Fintype.sum_bijective _ (finiteReflectMixedAnchor_involutive k t r hr hrev v).bijective
      intro x
      exact finitePlaquetteDefect_reflect_mixed k t r hrev u x i v _
  | inr v =>
    cases e with
    | inl j =>
      have hj := j.isLt
      simp only [finiteDirectionRank] at h
      omega
    | inr w =>
      simp only [finiteDirectionRank] at h
      omega
theorem finiteWilsonAction_reflect (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (hr : Function.Involutive r)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x)
    (u : FiniteRawLink k t → FiniteGaugeGroup) :
    finiteWilsonAction k t (finiteReflectConfiguration k t r u) =
      finiteWilsonAction k t u := by
  unfold finiteWilsonAction
  rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
  symm
  rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
  symm
  apply Finset.sum_congr rfl
  intro d _
  rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
  symm
  rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
  symm
  apply Finset.sum_congr rfl
  intro e _
  by_cases h : finiteDirectionRank d < finiteDirectionRank e
  · simp only [dite_eq_left h]
    exact finitePlaquetteDefect_reflect_pair_sum k t r hr hrev u d e h
  · simp only [dite_eq_right h]
theorem finiteSiteWilsonAction_reflect (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) :
    finiteWilsonAction k t (finiteReflectConfiguration k t (finiteTimeReflectSite t) u) =
      finiteWilsonAction k t u :=
  finiteWilsonAction_reflect k t _ (finiteTimeReflectSite_involutive t)
    (finiteTimeReflectSite_reverse_next t) u
#print axioms finitePlaquetteDefect_reflect_spatial
#print axioms finitePlaquetteDefect_reflect_pair_sum
#print axioms finiteWilsonAction_reflect
#print axioms finiteSiteWilsonAction_reflect
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain
theorem finiteWilsonWeight_reflect (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (r : FiniteTime t → FiniteTime t) (hr : Function.Involutive r)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x)
    (u : FiniteRawLink k t → FiniteGaugeGroup) :
    finiteWilsonWeight k t β (finiteReflectConfiguration k t r u) = finiteWilsonWeight k t β u := by
  unfold finiteWilsonWeight
  rw [finiteWilsonAction_reflect k t r hr hrev]
theorem finiteSiteWilsonWeight_reflect (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (u : FiniteRawLink k t → FiniteGaugeGroup) :
    finiteWilsonWeight k t β (finiteReflectConfiguration k t (finiteTimeReflectSite t) u) =
      finiteWilsonWeight k t β u :=
  finiteWilsonWeight_reflect k t β _ (finiteTimeReflectSite_involutive t)
    (finiteTimeReflectSite_reverse_next t) u
#print axioms finiteWilsonWeight_reflect
#print axioms finiteSiteWilsonWeight_reflect
end MassGapArchive.ConstructedDomain



/-! FIN-C03.RP03.site.links. Actual finite site-plane fixed/positive/negative
raw-link classification; temporal links are assigned by starting slice. -/
namespace MassGapArchive.ConstructedDomain
def finiteSiteHalfPeriod (t : Nat) : Nat := 2 ^ (t + 1)
theorem finiteTimePeriod_eq_two_half (t : Nat) :
    finiteTimePeriod t = 2 * finiteSiteHalfPeriod t := by
  unfold finiteTimePeriod finiteSiteHalfPeriod
  rw [Nat.pow_succ]
  exact Nat.mul_comm _ _
theorem finiteSiteHalfPeriod_pos (t : Nat) : 0 < finiteSiteHalfPeriod t := by
  exact Nat.pow_pos (by decide)
inductive FiniteSiteLinkSide where
  | fixed | positive | negative
  deriving DecidableEq
def FiniteSiteLinkSide.mirror : FiniteSiteLinkSide → FiniteSiteLinkSide
  | .fixed => .fixed
  | .positive => .negative
  | .negative => .positive
def finiteSiteLinkSide (k : Fin 3 → Nat) (t : Nat) (l : FiniteRawLink k t) :
    FiniteSiteLinkSide :=
  let j := l.1.1.val
  let m := finiteSiteHalfPeriod t
  match l.2 with
  | .inl _ => if j = 0 ∨ j = m then .fixed else if j < m then .positive else .negative
  | .inr _ => if j < m then .positive else .negative

/-- The fixed spatial slices are exactly the zero and midpoint time slices. -/
theorem finiteSiteLinkSide_fixed_iff (k : Fin 3 → Nat) (t : Nat) (l : FiniteRawLink k t) :
    finiteSiteLinkSide k t l = .fixed ↔
      (∃ i : Fin 3, l.2 = .inl i) ∧
      (l.1.1.val = 0 ∨ l.1.1.val = finiteSiteHalfPeriod t) := by
  rcases l with ⟨⟨time, space⟩, d⟩
  cases d with
  | inl i =>
      simp only [finiteSiteLinkSide, Sum.inl.injEq]
      split_ifs <;> simp_all
  | inr v =>
      simp only [finiteSiteLinkSide, Sum.inr_ne_inl, exists_false, false_and]
      split_ifs <;> simp
/-- Site reflection fixes each fixed raw edge and exchanges interior halves. -/
theorem finiteSiteLinkSide_reflect (k : Fin 3 → Nat) (t : Nat) (l : FiniteRawLink k t) :
    finiteSiteLinkSide k t (finiteReflectRawLink k t (finiteTimeReflectSite t) l) =
      (finiteSiteLinkSide k t l).mirror := by
  rcases l with ⟨⟨time, space⟩, d⟩
  have htime := time.isLt
  have hm := finiteSiteHalfPeriod_pos t
  have hN := finiteTimePeriod_eq_two_half t
  cases d with
  | inl i =>
      simp only [finiteSiteLinkSide, finiteReflectRawLink, finiteReflectOrigin,
        finiteTimeReflectSite_val]
      split_ifs <;> first | rfl | omega
  | inr v =>
      simp only [finiteSiteLinkSide, finiteReflectRawLink, finiteReflectOrigin,
        finiteNext, finiteTimeReflectSite_val, finiteTimeNext_val_cases]
      split_ifs <;> first | rfl | contradiction | omega
#print axioms finiteTimePeriod_eq_two_half
#print axioms finiteSiteHalfPeriod_pos
#print axioms finiteSiteLinkSide_fixed_iff
#print axioms finiteSiteLinkSide_reflect
end MassGapArchive.ConstructedDomain

/-! Site half plaquette geometry: canonical mixed plaquettes touch only
the half containing their temporal edges and optionally fixed endpoints. -/
namespace MassGapArchive.ConstructedDomain
def finiteSitePlaquetteSide (k : Fin 3 → Nat) (t : Nat)
    (x : FiniteOrigin k t) (e : FiniteDirection) : FiniteSiteLinkSide :=
  finiteSiteLinkSide k t (x,e)
def finiteSitePlaquetteAnchor (k : Fin 3 → Nat) (t : Nat)
    (x : FiniteOrigin k t) (e : FiniteDirection) : FiniteOrigin k t :=
  (finiteReflectRawLink k t (finiteTimeReflectSite t) (x,e)).1
theorem finiteSitePlaquetteAnchor_reflectSide (k : Fin 3 → Nat) (t : Nat)
    (x : FiniteOrigin k t) (e : FiniteDirection) :
    finiteSitePlaquetteSide k t (finiteSitePlaquetteAnchor k t x e) e =
      (finiteSitePlaquetteSide k t x e).mirror := by
  have hs := finiteSiteLinkSide_reflect k t (x,e)
  cases e <;> exact hs

theorem finiteTimeNext_site_pos_upper (t : Nat) (j : FiniteTime t)
    (h : j.val < finiteSiteHalfPeriod t) :
    (finiteTimeNext t j).val ≤ finiteSiteHalfPeriod t := by
  have hm := finiteSiteHalfPeriod_pos t
  have hN := finiteTimePeriod_eq_two_half t
  rw [finiteTimeNext_val_cases]
  split_ifs <;> omega
theorem finiteTimeNext_site_neg_endpoint (t : Nat) (j : FiniteTime t)
    (h : finiteSiteHalfPeriod t ≤ j.val) :
    (finiteTimeNext t j).val = 0 ∨ finiteSiteHalfPeriod t < (finiteTimeNext t j).val := by
  rw [finiteTimeNext_val_cases]
  split_ifs <;> omega

/-- Both spatial endpoints of a mixed temporal plaquette belong to its
temporal start half or the fixed spatial boundary. -/
theorem finiteSiteSpatialEndpoint_side (k : Fin 3 → Nat) (t : Nat)
    (x : FiniteOrigin k t) (i : Fin 3) (v : Unit) :
    (finiteSiteLinkSide k t (x,.inl i) = finiteSiteLinkSide k t (x,.inr v) ∨
       finiteSiteLinkSide k t (x,.inl i) = .fixed) ∧
    (finiteSiteLinkSide k t (finiteNext k t x (.inr v),.inl i) =
      finiteSiteLinkSide k t (x,.inr v) ∨
       finiteSiteLinkSide k t (finiteNext k t x (.inr v),.inl i) = .fixed) := by
  rcases x with ⟨j,z⟩
  by_cases hp : j.val < finiteSiteHalfPeriod t
  · have hn := finiteTimeNext_site_pos_upper t j hp
    constructor
    · by_cases hf : j.val = 0 ∨ j.val = finiteSiteHalfPeriod t
      · exact Or.inr (by simp [finiteSiteLinkSide, hf])
      · exact Or.inl (by simp [finiteSiteLinkSide, hf, hp])
    · by_cases hf : (finiteTimeNext t j).val = 0 ∨ (finiteTimeNext t j).val = finiteSiteHalfPeriod t
      · exact Or.inr (by simp [finiteSiteLinkSide, finiteNext, hf])
      · have hnlt : (finiteTimeNext t j).val < finiteSiteHalfPeriod t :=
          Nat.lt_of_le_of_ne hn (fun he => hf (Or.inr he))
        exact Or.inl (by simp [finiteSiteLinkSide, finiteNext, hf, hp, hnlt])
  · have hn := finiteTimeNext_site_neg_endpoint t j (Nat.le_of_not_gt hp)
    constructor
    · by_cases hf : j.val = 0 ∨ j.val = finiteSiteHalfPeriod t
      · exact Or.inr (by simp [finiteSiteLinkSide, hf])
      · exact Or.inl (by simp [finiteSiteLinkSide, hf, hp])
    · by_cases hf : (finiteTimeNext t j).val = 0 ∨ (finiteTimeNext t j).val = finiteSiteHalfPeriod t
      · exact Or.inr (by simp [finiteSiteLinkSide, finiteNext, hf])
      · have hnlt : ¬ (finiteTimeNext t j).val < finiteSiteHalfPeriod t := by
          rcases hn with hz | hn
          · exact False.elim (hf (Or.inl hz))
          · exact Nat.not_lt_of_ge (Nat.le_of_lt hn)
        exact Or.inl (by simp [finiteSiteLinkSide, finiteNext, hf, hp, hnlt])
#print axioms finiteSitePlaquetteAnchor_reflectSide
#print axioms finiteTimeNext_site_pos_upper
#print axioms finiteTimeNext_site_neg_endpoint
#print axioms finiteSiteSpatialEndpoint_side
end MassGapArchive.ConstructedDomain
namespace MassGapArchive.ConstructedDomain
theorem finiteSiteRawLink_fixed_of_side (k : Fin 3 → Nat) (t : Nat)
    (l : FiniteRawLink k t) (h : finiteSiteLinkSide k t l = .fixed) :
    finiteReflectRawLink k t (finiteTimeReflectSite t) l = l := by
  obtain ⟨⟨i, hi⟩, ht⟩ := (finiteSiteLinkSide_fixed_iff k t l).mp h
  rcases l with ⟨⟨j,z⟩,d⟩
  dsimp at hi ht
  subst d
  have hN := finiteTimePeriod_eq_two_half t
  have hj : finiteTimeReflectSite t j = j := by
    apply Fin.ext
    rw [finiteTimeReflectSite_val]
    split_ifs <;> omega
  simp [finiteReflectRawLink, finiteReflectOrigin, hj]
/-- For each canonical increasing-direction plaquette, every signed raw edge
belongs to its assigned side or to the shared fixed boundary. -/
theorem finiteSitePlaquette_supported (k : Fin 3 → Nat) (t : Nat)
    (x : FiniteOrigin k t) (d e : FiniteDirection)
    (h : finiteDirectionRank d < finiteDirectionRank e)
    (l : FiniteSignedLink k t)
    (hl : l ∈ finitePlaquette k t x d e (fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he))) :
    finiteSiteLinkSide k t l.1 = finiteSitePlaquetteSide k t x e ∨
      finiteSiteLinkSide k t l.1 = .fixed := by
  cases d with
  | inl i =>
    cases e with
    | inl j =>
      rcases x with ⟨time,space⟩
      simp [finitePlaquette] at hl
      rcases hl with h1|h2|h3|h4 <;> subst l <;> exact Or.inl rfl
    | inr v =>
      have hs := finiteSiteSpatialEndpoint_side k t x i v
      rcases x with ⟨time,space⟩
      simp [finitePlaquette] at hl
      rcases hl with h1|h2|h3|h4 <;> subst l
      · exact hs.1
      · exact Or.inl rfl
      · exact hs.2
      · exact Or.inl rfl
  | inr v =>
    cases e with
    | inl j =>
      have hj := j.isLt
      simp only [finiteDirectionRank] at h
      omega
    | inr w =>
      simp only [finiteDirectionRank] at h
      omega
#print axioms finiteSiteRawLink_fixed_of_side
#print axioms finiteSitePlaquette_supported
end MassGapArchive.ConstructedDomain

/-! FIN-C03.RP03.site.action: exact finite Wilson action split
by actual raw plaquette side. -/
namespace MassGapArchive.ConstructedDomain
theorem finiteSitePlaquetteAnchor_involutive (k : Fin 3 → Nat) (t : Nat)
    (e : FiniteDirection) : Function.Involutive (fun x => finiteSitePlaquetteAnchor k t x e) := by
  cases e with
  | inl i => exact finiteReflectOrigin_involutive k t _ (finiteTimeReflectSite_involutive t)
  | inr v =>
      exact finiteReflectMixedAnchor_involutive k t _ (finiteTimeReflectSite_involutive t) (finiteTimeReflectSite_reverse_next t) v
theorem finitePlaquetteDefect_site_reanchor (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (h : finiteDirectionRank d < finiteDirectionRank e) :
    finitePlaquetteDefect k t (finiteReflectConfiguration k t (finiteTimeReflectSite t) u) x d e
      (fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he)) =
    finitePlaquetteDefect k t u (finiteSitePlaquetteAnchor k t x e) d e
      (fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he)) := by
  cases d with
  | inl i =>
    cases e with
    | inl j => exact finitePlaquetteDefect_reflect_spatial k t _ u x i j _
    | inr v => exact finitePlaquetteDefect_reflect_mixed k t _ (finiteTimeReflectSite_reverse_next t) u x i v _
  | inr v =>
    cases e with
    | inl j =>
      have hj := j.isLt
      simp only [finiteDirectionRank] at h
      omega
    | inr w =>
      simp only [finiteDirectionRank] at h
      omega
noncomputable def finiteSiteActionPart (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) (s : FiniteSiteLinkSide) : ℝ :=
  ∑ x : FiniteOrigin k t, ∑ d : FiniteDirection, ∑ e : FiniteDirection,
    if h : finiteDirectionRank d < finiteDirectionRank e then
      if finiteSitePlaquetteSide k t x e = s then
        finitePlaquetteDefect k t u x d e
          (fun he => (Nat.ne_of_lt h) (congrArg finiteDirectionRank he))
      else 0
    else 0

theorem finiteWilsonAction_site_three_parts (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) :
    finiteWilsonAction k t u =
      finiteSiteActionPart k t u .fixed + finiteSiteActionPart k t u .positive +
        finiteSiteActionPart k t u .negative := by
  unfold finiteWilsonAction finiteSiteActionPart
  simp only [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun x _ => Finset.sum_congr rfl (fun d _ =>
      Finset.sum_congr rfl (fun e _ => ?_)))
  by_cases h : finiteDirectionRank d < finiteDirectionRank e
  · simp only [dite_eq_left h]
    cases hs : finiteSitePlaquetteSide k t x e <;> simp
  · simp only [dite_eq_right h, add_zero]

theorem finiteSiteActionPart_reflect (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) (s : FiniteSiteLinkSide) :
    finiteSiteActionPart k t (finiteReflectConfiguration k t (finiteTimeReflectSite t) u) s =
      finiteSiteActionPart k t u s.mirror := by
  unfold finiteSiteActionPart
  rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
  symm
  rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
  symm
  apply Finset.sum_congr rfl
  intro d _
  rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
  symm
  rw [Finset.sum_comm (s := Finset.univ) (t := Finset.univ)]
  symm
  apply Finset.sum_congr rfl
  intro e _
  apply Fintype.sum_bijective _ (finiteSitePlaquetteAnchor_involutive k t e).bijective
  intro x
  by_cases h : finiteDirectionRank d < finiteDirectionRank e
  · simp only [dite_eq_left h, finitePlaquetteDefect_site_reanchor k t u x d e h,
      finiteSitePlaquetteAnchor_reflectSide]
    cases s <;> cases hs : finiteSitePlaquetteSide k t x e <;> simp [FiniteSiteLinkSide.mirror]
  · simp only [dite_eq_right h]

theorem finiteWilsonAction_site_split (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → FiniteGaugeGroup) :
    finiteWilsonAction k t u =
      finiteSiteActionPart k t u .fixed + finiteSiteActionPart k t u .positive +
        finiteSiteActionPart k t (finiteReflectConfiguration k t (finiteTimeReflectSite t) u) .positive := by
  rw [finiteSiteActionPart_reflect]
  exact finiteWilsonAction_site_three_parts k t u
#print axioms finiteSitePlaquetteAnchor_involutive
#print axioms finitePlaquetteDefect_site_reanchor
#print axioms finiteWilsonAction_site_three_parts
#print axioms finiteSiteActionPart_reflect
#print axioms finiteWilsonAction_site_split
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain
/-- A finite plaquette defect depends only on its four actual raw links. -/
theorem finitePlaquetteDefect_congr_raw (k : Fin 3 → Nat) (t : Nat)
    (u v : FiniteRawLink k t → FiniteGaugeGroup) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (h : d ≠ e)
    (huv : ∀ l : FiniteSignedLink k t, l ∈ finitePlaquette k t x d e h → u l.1 = v l.1) :
    finitePlaquetteDefect k t u x d e h = finitePlaquetteDefect k t v x d e h := by
  have h1 : u (x,d) = v (x,d) :=
    huv ((x,d),true) (by simp [finitePlaquette])
  have h2 : u (finiteNext k t x d,e) = v (finiteNext k t x d,e) :=
    huv ((finiteNext k t x d,e),true) (by simp [finitePlaquette])
  have h3 : u (finiteNext k t x e,d) = v (finiteNext k t x e,d) :=
    huv ((finiteNext k t x e,d),false) (by simp [finitePlaquette])
  have h4 : u (x,e) = v (x,e) :=
    huv ((x,e),false) (by simp [finitePlaquette])
  simp [finitePlaquetteDefect, finitePlaquetteHolonomy, finitePlaquette, h1, h2, h3, h4]

/-- Holding the fixed coordinates and the named interior half constant makes
its exact action component independent of every other raw link. -/
theorem finiteSiteActionPart_supported (k : Fin 3 → Nat) (t : Nat)
    (u v : FiniteRawLink k t → FiniteGaugeGroup) (s : FiniteSiteLinkSide)
    (huv : ∀ l, finiteSiteLinkSide k t l = s ∨ finiteSiteLinkSide k t l = .fixed → u l = v l) :
    finiteSiteActionPart k t u s = finiteSiteActionPart k t v s := by
  unfold finiteSiteActionPart
  refine Finset.sum_congr rfl (fun x _ => Finset.sum_congr rfl (fun d _ =>
      Finset.sum_congr rfl (fun e _ => ?_)))
  by_cases h : finiteDirectionRank d < finiteDirectionRank e
  · simp only [dite_eq_left h]
    by_cases hs : finiteSitePlaquetteSide k t x e = s
    · simp only [ite_eq_left hs]
      apply finitePlaquetteDefect_congr_raw
      intro l hl
      apply huv
      rw [← hs]
      exact finiteSitePlaquette_supported k t x d e h l hl
    · simp only [ite_eq_right hs]
  · simp only [dite_eq_right h]
#print axioms finitePlaquetteDefect_congr_raw
#print axioms finiteSiteActionPart_supported
end MassGapArchive.ConstructedDomain

/-! FIN-C03.RP02d.2 exact raw Haar reflection and weighted Wilson law. -/
namespace AxiomWilsonStationaryCandidate
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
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
local instance : IsProbabilityMeasure su2NormalizedHaar := ⟨su2NormalizedHaar_univ⟩

/-- The actual finite raw link permutation preserves the product of Haar factors. -/
theorem finiteSiteRawPermutation_haar_preserving (k : Fin 3 → Nat) (t : Nat) :
    MeasurePreserving
      (fun u : FiniteRawLink k t → SU2 => fun l => u (finiteReflectRawLink k t (finiteTimeReflectSite t) l))
      (finiteProductHaar k t) (finiteProductHaar k t) := by
  let e : FiniteRawLink k t ≃ FiniteRawLink k t :=
    Function.Involutive.toPerm (finiteReflectRawLink k t (finiteTimeReflectSite t)) (finiteSiteRawReflection_involutive k t)
  have hp := measurePreserving_piCongrLeft
    (α := fun _ : FiniteRawLink k t => SU2) (fun _ => su2NormalizedHaar) e
  have hps := MeasurePreserving.symm (MeasurableEquiv.piCongrLeft (fun _ => SU2) e) hp
  exact hps

/-- Inverting only temporal coordinates preserves independent normalized Haar factors. -/
theorem finiteTemporalInversion_haar_preserving (k : Fin 3 → Nat) (t : Nat) :
    MeasurePreserving (fun u : FiniteRawLink k t → SU2 => fun l =>
      match l.2 with
      | .inl _ => u l
      | .inr _ => (u l)⁻¹) (finiteProductHaar k t) (finiteProductHaar k t) := by
  let f : (i : FiniteRawLink k t) → SU2 → SU2 := fun l u =>
    match l.2 with
    | .inl _ => u
    | .inr _ => u⁻¹
  have hf : ∀ l, MeasurePreserving (f l) su2NormalizedHaar su2NormalizedHaar := by
    intro l
    rcases l with ⟨x,d⟩
    cases d with
    | inl i => exact MeasurePreserving.id su2NormalizedHaar
    | inr v => exact su2NormalizedHaar_inv_preserving
  exact measurePreserving_pi (fun _ => su2NormalizedHaar) (fun _ => su2NormalizedHaar) hf

theorem finiteSiteReflection_haar_preserving (k : Fin 3 → Nat) (t : Nat) :
    MeasurePreserving (finiteReflectConfiguration k t (finiteTimeReflectSite t))
      (finiteProductHaar k t) (finiteProductHaar k t) :=
  (finiteTemporalInversion_haar_preserving k t).comp (finiteSiteRawPermutation_haar_preserving k t)

theorem finiteSiteWilsonMeasure_reflection_preserving (k : Fin 3 → Nat) (t : Nat) (β : ℝ) :
    MeasurePreserving (finiteReflectConfiguration k t (finiteTimeReflectSite t))
      (finiteWilsonMeasure k t β) (finiteWilsonMeasure k t β) := by
  have hp := finiteSiteReflection_haar_preserving k t
  refine ⟨hp.measurable, ?_⟩
  ext s hs
  rw [Measure.map_apply hp.measurable hs]
  simp only [finiteWilsonMeasure, smul_apply, withDensity_apply _ (hp.measurable hs),
    withDensity_apply _ hs]
  congr 1
  simpa only [finiteSiteWilsonWeight_reflect] using
    hp.setLIntegral_comp_preimage hs (finiteWilsonWeight_measurable k t β)
#print axioms finiteSiteRawPermutation_haar_preserving
#print axioms finiteTemporalInversion_haar_preserving
#print axioms finiteSiteReflection_haar_preserving
#print axioms finiteSiteWilsonMeasure_reflection_preserving
end
end AxiomWilsonStationaryCandidate

/-! Site raw coordinates split into fixed spatial boundary and disjoint
positive/negative interiors, with the actual normalized Haar reference. -/
namespace AxiomWilsonStationaryCandidate
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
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
local instance : IsProbabilityMeasure su2NormalizedHaar := ⟨su2NormalizedHaar_univ⟩
abbrev FiniteSiteFixedIndex (k : Fin 3 → Nat) (t : Nat) :=
  {l : FiniteRawLink k t // finiteSiteLinkSide k t l = .fixed}
abbrev FiniteSiteInteriorIndex (k : Fin 3 → Nat) (t : Nat) :=
  {l : FiniteRawLink k t // finiteSiteLinkSide k t l ≠ .fixed}
abbrev FiniteSitePositiveIndex (k : Fin 3 → Nat) (t : Nat) :=
  {l : FiniteSiteInteriorIndex k t // finiteSiteLinkSide k t l.1 = .positive}
abbrev FiniteSiteNegativeIndex (k : Fin 3 → Nat) (t : Nat) :=
  {l : FiniteSiteInteriorIndex k t // finiteSiteLinkSide k t l.1 ≠ .positive}
theorem finiteSiteNegativeIndex_side (k : Fin 3 → Nat) (t : Nat) (l : FiniteSiteNegativeIndex k t) :
    finiteSiteLinkSide k t l.1.1 = .negative := by
  have hn := l.2
  have hf := l.1.2
  cases h : finiteSiteLinkSide k t l.1.1 <;> simp_all

/-- Two actual dependent pi-subtype equivalences, no probabilistic assumption. -/
def finiteSiteCoordinates (k : Fin 3 → Nat) (t : Nat) :
    (FiniteRawLink k t → SU2) ≃ᵐ
      ((FiniteSiteFixedIndex k t → SU2) ×
        ((FiniteSitePositiveIndex k t → SU2) × (FiniteSiteNegativeIndex k t → SU2))) :=
  (MeasurableEquiv.piEquivPiSubtypeProd (fun _ : FiniteRawLink k t => SU2)
    (fun l => finiteSiteLinkSide k t l = .fixed)).trans
      ((MeasurableEquiv.refl _).prodCongr
        (MeasurableEquiv.piEquivPiSubtypeProd (fun _ : FiniteSiteInteriorIndex k t => SU2)
          (fun l => finiteSiteLinkSide k t l.1 = .positive)))

theorem finiteSiteCoordinates_fixed_apply (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → SU2) (l : FiniteSiteFixedIndex k t) :
    (finiteSiteCoordinates k t u).1 l = u l.1 := rfl
theorem finiteSiteCoordinates_positive_apply (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → SU2) (l : FiniteSitePositiveIndex k t) :
    (finiteSiteCoordinates k t u).2.1 l = u l.1.1 := rfl
theorem finiteSiteCoordinates_negative_apply (k : Fin 3 → Nat) (t : Nat)
    (u : FiniteRawLink k t → SU2) (l : FiniteSiteNegativeIndex k t) :
    (finiteSiteCoordinates k t u).2.2 l = u l.1.1 := rfl

/-- Exact actual product Haar in fixed × (positive × negative) coordinates. -/
theorem finiteSiteCoordinates_haar_preserving (k : Fin 3 → Nat) (t : Nat) :
    MeasurePreserving (finiteSiteCoordinates k t) (finiteProductHaar k t)
      ((Measure.pi (fun _ : FiniteSiteFixedIndex k t => su2NormalizedHaar)).prod
        ((Measure.pi (fun _ : FiniteSitePositiveIndex k t => su2NormalizedHaar)).prod
          (Measure.pi (fun _ : FiniteSiteNegativeIndex k t => su2NormalizedHaar)))) := by
  have h1 := measurePreserving_piEquivPiSubtypeProd (α := fun _ : FiniteRawLink k t => SU2)
    (fun _ => su2NormalizedHaar) (fun l => finiteSiteLinkSide k t l = .fixed)
  have h2 := measurePreserving_piEquivPiSubtypeProd (α := fun _ : FiniteSiteInteriorIndex k t => SU2)
    (fun _ => su2NormalizedHaar) (fun l => finiteSiteLinkSide k t l.1 = .positive)
  exact ((MeasurePreserving.id (Measure.pi (fun _ : FiniteSiteFixedIndex k t => su2NormalizedHaar))).prod h2).comp h1
#print axioms finiteSiteNegativeIndex_side
#print axioms finiteSiteCoordinates_fixed_apply
#print axioms finiteSiteCoordinates_positive_apply
#print axioms finiteSiteCoordinates_negative_apply
#print axioms finiteSiteCoordinates_haar_preserving
end
end AxiomWilsonStationaryCandidate


namespace AxiomWilsonStationaryCandidate
open MassGapArchive.ConstructedDomain
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem finiteSitePositiveIndex_side (k : Fin 3 → Nat) (t : Nat) (l : FiniteSitePositiveIndex k t) : finiteSiteLinkSide k t l.1.1 = .positive := by
  grind
#print axioms finiteSitePositiveIndex_side
end AxiomWilsonStationaryCandidate

namespace AxiomWilsonStationaryCandidate
open MassGapArchive.ConstructedDomain
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem finiteSiteMirror_of_positive (k : Fin 3 → Nat) (t : Nat) (l : FiniteRawLink k t) (h : finiteSiteLinkSide k t l = .positive) : finiteSiteLinkSide k t (finiteReflectRawLink k t (finiteTimeReflectSite t) l) = .negative := by
  grind [finiteSiteLinkSide_reflect, FiniteSiteLinkSide.mirror]
#print axioms finiteSiteMirror_of_positive
end AxiomWilsonStationaryCandidate

namespace AxiomWilsonStationaryCandidate
open MassGapArchive.ConstructedDomain
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem finiteSiteMirror_of_negative (k : Fin 3 → Nat) (t : Nat) (l : FiniteRawLink k t) (h : finiteSiteLinkSide k t l = .negative) : finiteSiteLinkSide k t (finiteReflectRawLink k t (finiteTimeReflectSite t) l) = .positive := by
  grind [finiteSiteLinkSide_reflect, FiniteSiteLinkSide.mirror]
#print axioms finiteSiteMirror_of_negative
end AxiomWilsonStationaryCandidate

namespace AxiomWilsonStationaryCandidate
open MassGapArchive.ConstructedDomain
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem finiteSiteMirrorPositive_side (k : Fin 3 → Nat) (t : Nat) (l : FiniteSitePositiveIndex k t) : finiteSiteLinkSide k t (finiteReflectRawLink k t (finiteTimeReflectSite t) l.1.1) = .negative := by
  grind [finiteSitePositiveIndex_side, finiteSiteMirror_of_positive]
#print axioms finiteSiteMirrorPositive_side
end AxiomWilsonStationaryCandidate

namespace AxiomWilsonStationaryCandidate
open MassGapArchive.ConstructedDomain
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem finiteSiteMirrorNegative_side (k : Fin 3 → Nat) (t : Nat) (l : FiniteSiteNegativeIndex k t) : finiteSiteLinkSide k t (finiteReflectRawLink k t (finiteTimeReflectSite t) l.1.1) = .positive := by
  grind [finiteSiteNegativeIndex_side, finiteSiteMirror_of_negative]
#print axioms finiteSiteMirrorNegative_side
end AxiomWilsonStationaryCandidate

namespace AxiomWilsonStationaryCandidate
open MassGapArchive.ConstructedDomain
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem finiteSiteMirrorMaps_inverse (k : Fin 3 → Nat) (t : Nat) (f : FiniteSitePositiveIndex k t → FiniteSiteNegativeIndex k t) (g : FiniteSiteNegativeIndex k t → FiniteSitePositiveIndex k t) (hf : ∀ l, (f l).1.1 = finiteReflectRawLink k t (finiteTimeReflectSite t) l.1.1) (hg : ∀ l, (g l).1.1 = finiteReflectRawLink k t (finiteTimeReflectSite t) l.1.1) : Function.LeftInverse g f ∧ Function.RightInverse g f := by
  grind +verbose [finiteSiteRawReflection_involutive]
#print axioms finiteSiteMirrorMaps_inverse
end AxiomWilsonStationaryCandidate
