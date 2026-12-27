import C12NeoActualSourceL2StandaloneRoundtrip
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

/- Exact Lp representative equality, finite Wilson β ≥ 0 only. No relative estimate. -/

theorem newSource_ae_eq_toLp (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : newSource k t β h x d e hde m =ᵐ[mu k t β] (((newSource_memLp_two k t β h hβ x d e hde m).toLp (newSource k t β h x d e hde m)) : Config k t → ℝ) := by
  grind [Filter.EventuallyEq.symm, MeasureTheory.MemLp.coeFn_toLp, newSource_memLp_two]
#print axioms newSource_ae_eq_toLp

theorem oldSource_B_condExpL2_ae_eq_toLp (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] (((newSource_memLp_two k t β h hβ x d e hde m).toLp (newSource k t β h x d e hde m)) : Config k t → ℝ) := by
  grind [Filter.EventuallyEq.trans, oldSource_B_condExpL2_ae_eq_new, newSource_ae_eq_toLp]
#print axioms oldSource_B_condExpL2_ae_eq_toLp

theorem oldSource_B_condExpL2_eq_toLp (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : (MeasureTheory.condExpL2 ℝ ℝ (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) = ((newSource_memLp_two k t β h hβ x d e hde m).toLp (newSource k t β h x d e hde m)) := by
  grind [MeasureTheory.Lp.ext, oldSource_B_condExpL2_ae_eq_toLp]
#print axioms oldSource_B_condExpL2_eq_toLp

theorem energyFiberProjection_ae_eq_toLp (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : energyFiberProjection k t β h x d e hde m =ᵐ[mu k t β] (((energyFiberProjection_memLp_two k t β h hβ x d e hde m).toLp (energyFiberProjection k t β h x d e hde m)) : Config k t → ℝ) := by
  grind [Filter.EventuallyEq.symm, MeasureTheory.MemLp.coeFn_toLp, energyFiberProjection_memLp_two]
#print axioms energyFiberProjection_ae_eq_toLp

theorem oldSource_fiber_condExpL2_ae_eq_toLp (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ((MeasureTheory.condExpL2 ℝ ℝ (energyFiberSigma_le k t m) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) : Config k t → ℝ) =ᵐ[mu k t β] (((energyFiberProjection_memLp_two k t β h hβ x d e hde m).toLp (energyFiberProjection k t β h x d e hde m)) : Config k t → ℝ) := by
  grind [Filter.EventuallyEq.trans, oldSource_fiber_condExpL2_ae_eq_projection, energyFiberProjection_ae_eq_toLp]
#print axioms oldSource_fiber_condExpL2_ae_eq_toLp

theorem oldSource_fiber_condExpL2_eq_toLp (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : (MeasureTheory.condExpL2 ℝ ℝ (energyFiberSigma_le k t m) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) : MeasureTheory.Lp ℝ 2 (mu k t β)) = ((energyFiberProjection_memLp_two k t β h hβ x d e hde m).toLp (energyFiberProjection k t β h x d e hde m)) := by
  grind [MeasureTheory.Lp.ext, oldSource_fiber_condExpL2_ae_eq_toLp]
#print axioms oldSource_fiber_condExpL2_eq_toLp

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

/- Actual finite Wilson L² orthogonal-projection Pythagorean identities.
   The ambient measurable space is explicitly the product space. Both
   actual old-source projections are represented by their own L² terms;
   no B ≤ fiber or relative physical estimate. -/

theorem finiteWilson_condExpL2_pythagorean (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (s : MeasurableSpace (Config k t)) (hs : s ≤ (MeasurableSpace.pi : MeasurableSpace (Config k t))) (f : MeasureTheory.Lp ℝ (m := MeasurableSpace.pi) 2 (mu k t β)) : ‖f‖ ^ 2 = ‖((MeasureTheory.condExpL2 (m := s) (m0 := MeasurableSpace.pi) (μ := mu k t β) ℝ ℝ hs f).1 : MeasureTheory.Lp ℝ (m := MeasurableSpace.pi) 2 (mu k t β))‖ ^ 2 + ‖f - ((MeasureTheory.condExpL2 (m := s) (m0 := MeasurableSpace.pi) (μ := mu k t β) ℝ ℝ hs f).1 : MeasureTheory.Lp ℝ (m := MeasurableSpace.pi) 2 (mu k t β))‖ ^ 2 := by
  let : MeasurableSpace (Config k t) := MeasurableSpace.pi
  let : Fact (s ≤ (MeasurableSpace.pi : MeasurableSpace (Config k t))) := ⟨hs⟩
  have retained := Submodule.norm_sq_eq_add_norm_sq_starProjection f (MeasureTheory.lpMeas ℝ ℝ s 2 (mu k t β))
  simp only [Submodule.starProjection_orthogonal_val] at retained
  simpa only [Submodule.starProjection_apply, MeasureTheory.condExpL2] using retained
#print axioms finiteWilson_condExpL2_pythagorean

theorem oldSource_B_l2_pythagorean (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ‖((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m))‖ ^ 2 = ‖((newSource_memLp_two k t β h hβ x d e hde m).toLp (newSource k t β h x d e hde m))‖ ^ 2 + ‖((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) - ((newSource_memLp_two k t β h hβ x d e hde m).toLp (newSource k t β h x d e hde m))‖ ^ 2 := by
  simpa only [oldSource_B_condExpL2_eq_toLp k t β h hβ x d e hde m] using (finiteWilson_condExpL2_pythagorean k t β (rawSigma k t m.B) (rawSigma_le k t m.B) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)))
#print axioms oldSource_B_l2_pythagorean

theorem oldSource_fiber_l2_pythagorean (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : ‖((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m))‖ ^ 2 = ‖((energyFiberProjection_memLp_two k t β h hβ x d e hde m).toLp (energyFiberProjection k t β h x d e hde m))‖ ^ 2 + ‖((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)) - ((energyFiberProjection_memLp_two k t β h hβ x d e hde m).toLp (energyFiberProjection k t β h x d e hde m))‖ ^ 2 := by
  simpa only [oldSource_fiber_condExpL2_eq_toLp k t β h hβ x d e hde m] using (finiteWilson_condExpL2_pythagorean k t β (energyFiberSigma k t m) (energyFiberSigma_le k t m) ((oldSource_memLp_two k t β h hβ x d e hde m).toLp (oldSource k t β h x d e hde m)))
#print axioms oldSource_fiber_l2_pythagorean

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

/- Real L² norm and actual Wilson squared integral agree. Both exact
   finite source Pythagorean identities hold separately for B and the energy
   fiber under β ≥ 0. This is not a relative η J estimate; no B ≤ fiber,
   all-time stationary law, physical geometry or cutoff uniformity. -/

theorem finiteWilson_l2_norm_sq_integral (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (f : MeasureTheory.Lp ℝ 2 (mu k t β)) : ‖f‖ ^ 2 = ∫ u : Config k t, (f u)^2 ∂mu k t β := by
  simpa only [MeasureTheory.L2.inner_def, Real.inner_apply, pow_two] using (real_inner_self_eq_norm_sq f).symm
#print axioms finiteWilson_l2_norm_sq_integral

theorem finiteWilson_toLp_square_ae (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (f : Config k t → ℝ) (hf : MemLp f 2 (mu k t β)) : (fun u : Config k t => ((hf.toLp f : Config k t → ℝ) u)^2) =ᵐ[mu k t β] (fun u => (f u)^2) := by
  exact Filter.EventuallyEq.pow_const (MeasureTheory.MemLp.coeFn_toLp hf) (2 : Nat)
#print axioms finiteWilson_toLp_square_ae

theorem finiteWilson_toLp_norm_sq_integral (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (f : Config k t → ℝ) (hf : MemLp f 2 (mu k t β)) : ‖hf.toLp f‖ ^ 2 = ∫ u : Config k t, (f u)^2 ∂mu k t β := by
  exact Eq.trans (finiteWilson_l2_norm_sq_integral k t β (hf.toLp f)) (MeasureTheory.integral_congr_ae (finiteWilson_toLp_square_ae k t β f hf))
#print axioms finiteWilson_toLp_norm_sq_integral

theorem oldSource_B_raw_pythagorean (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : (∫ u : Config k t, (oldSource k t β h x d e hde m u)^2 ∂mu k t β) = survivingJ k t β h x d e hde m + shellDifference k t β h x d e hde m := by
  have retained := oldSource_B_l2_pythagorean k t β h hβ x d e hde m
  simp only [← MeasureTheory.MemLp.toLp_sub (oldSource_memLp_two k t β h hβ x d e hde m) (newSource_memLp_two k t β h hβ x d e hde m)] at retained
  simpa only [finiteWilson_toLp_norm_sq_integral, survivingJ, shellDifference, Pi.sub_apply] using retained
#print axioms oldSource_B_raw_pythagorean

theorem oldSource_fiber_raw_pythagorean (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : (∫ u : Config k t, (oldSource k t β h x d e hde m u)^2 ∂mu k t β) = (∫ u : Config k t, (energyFiberProjection k t β h x d e hde m u)^2 ∂mu k t β) + energyFiberResidual k t β h x d e hde m := by
  have retained := oldSource_fiber_l2_pythagorean k t β h hβ x d e hde m
  simp only [← MeasureTheory.MemLp.toLp_sub (oldSource_memLp_two k t β h hβ x d e hde m) (energyFiberProjection_memLp_two k t β h hβ x d e hde m)] at retained
  simpa only [finiteWilson_toLp_norm_sq_integral, energyFiberResidual, Pi.sub_apply] using retained
#print axioms oldSource_fiber_raw_pythagorean

end
end AxiomFiniteNeutralSourceTyping
