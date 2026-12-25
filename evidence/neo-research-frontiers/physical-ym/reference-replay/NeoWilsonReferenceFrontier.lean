import CoarseProjection
import DoobKernel

/-!
Author: Uncle Ted.
Statement interface, using actual reconstructed source definitions from the
Shabir–Gunara–Faizal conditional archive v1.0.0 (arXiv:2612.30552).
The tuned physical Wilson inputs and uniform estimate are NOT asserted here.
-/
open MeasureTheory ProbabilityTheory
namespace NeoWilsonReferenceFrontier

variable {A : Type*} {X Cell : A → Type*} [∀ a, MeasurableSpace (X a)]

/-- Uniform crossing bound on the genuine source predicate, across all
admissible volume/cutoff indices. The real Wilson measures and kernels
must be supplied by the physical construction. This is an open obligation. -/
def UniformWilsonProjectedConductance
    (μ : ∀ a, Measure (X a))
    (C : ∀ a, YM.Variance.Cells (μ a) (Cell a))
    (K : ∀ a, Kernel (X a) (X a)) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ a, (C a).ProjectedConductance (K a) c

#check UniformWilsonProjectedConductance
#check YM.Variance.Cells.projectedConductance_iff
#check YM.Doob.transition_edge
#print axioms YM.Variance.Cells.projectedConductance_iff
#print axioms YM.Doob.transition_edge

end NeoWilsonReferenceFrontier
