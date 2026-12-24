import Mathlib.MeasureTheory.Measure.Real
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Analysis.SpecialFunctions.Pow.Real
/-!
Author: Uncle Ted.
Exact *statement interface* for the all-cut conductance bottleneck in the
Wilson transfer route, based on Shabir–Gunara–Faizal, arXiv:2612.30552,
equation (15) and Hypothesis J.18. The actual tuned Wilson law must be
constructed and supplied; this file asserts no open proposition is proved.
-/
noncomputable section
open MeasureTheory Set
namespace YangMillsPhysicalConductanceTarget

variable {I : Type*} {X Cell : I → Type*} [∀ i, MeasurableSpace (X i)]

structure SliceFamily where
  vacuumLaw : ∀ i, Measure (X i)
  edgeLaw : ∀ i, Measure (X i × X i)
  label : ∀ i, X i → Cell i

def cutMass (F : SliceFamily (X := X) (Cell := Cell)) (i : I)
    (A : Set (Cell i)) : ℝ :=
  (F.vacuumLaw i).real (F.label i ⁻¹' A)

def cutFlow (F : SliceFamily (X := X) (Cell := Cell)) (i : I)
    (A : Set (Cell i)) : ℝ :=
  (F.edgeLaw i).real ((F.label i ⁻¹' A) ×ˢ (F.label i ⁻¹' A)ᶜ)

/-- The same positive rate for every admissible cutoff/volume index and every
    nonzero cut of mass at most one half. This is an unproved research target
    until instantiated with the genuine physical Wilson family. -/
def UniformCutEscape (F : SliceFamily (X := X) (Cell := Cell)) : Prop :=
  ∃ φ : ℝ, 0 < φ ∧ ∀ i A, 0 < cutMass F i A → cutMass F i A ≤ 1/2 →
    φ * cutMass F i A ≤ cutFlow F i A

/-- A stronger, alternative sufficient condition on actual crossing flows.
    It is not assumed true of Wilson theory. -/
def UniformCrossMinorization (F : SliceFamily (X := X) (Cell := Cell)) : Prop :=
  ∃ e : ℝ, 0 < e ∧ ∀ i A, 0 < cutMass F i A → cutMass F i A ≤ 1/2 →
    e * cutMass F i A * (1-cutMass F i A) ≤ cutFlow F i A

#check UniformCutEscape
#check UniformCrossMinorization
end YangMillsPhysicalConductanceTarget
