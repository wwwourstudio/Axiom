import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# MassGapFull — honest conditional proof-interface master (Axiom)

Status: research only. This file is NOT a proof of existence of four-dimensional
quantum Yang–Mills or of its mass gap. It consolidates an exact published
finite-spectral curriculum and checked conditional algebra, and exposes the
unproved source/cutoff/continuum interfaces as explicit assumptions.

Source snapshot: Axiom 3b6ee8f586024f6ece6c2e8a104f3e18df091f02.
Actual teacher choice: frozen v61 FORCE-AT, course 17, native conditional
absorption. Existing spectral source: NeoYMSpectralCurriculum.lean,
Git blob 697238d218ba528acd3011e40d94f4bc9e767aa1 (attribution retained).
Other accepted source modules (separate imports not silently reconstructed):
mixed-cuts, Wilson coupling, Doob escape, reflected restriction, measured
bridge, YMTransfer overlap and two-hop comparison. Their exact source
references and status are in the accompanying dependency manifest.

The actual structural shell facts are accepted analytical ledger prerequisites,
not formalized Wilson measure declarations in this file. In particular no
actual continuum model, tuneable trajectory, physical relative source bound,
uniform strictly positive spectral margin, hidden-sector recovery, or
physical-time bounded/local intertwiner is produced here. Numerical variables
are NOT a substitute for the actual law. A record of propositions below
names obligations; it does not assert their truth. It is not enough to choose
arbitrary propositions or an artificial model satisfying scalar inequalities.

Stable IDs:
G01–G17 shared ledger prerequisites; C01–C10 scalar controls
(in this file named ctl_* to avoid collision with continuum IDs);
H00 missing actual interpretation of generic absorption variables;
S01–S07 source comparison; M01–M03 actual uniform/variable margin;
T01–T07 cutoff transfer; Z01–Z03 full-field/continuum endpoint.
The 48-node graph initially had seven explicit open/unregistered leaves
H00,S01,S02,S03,M01,T01,T04 and fourteen dependent blocked applications.
The separate continuum ledger has 52 listed gates; 33 have an open component.
These lists overlap and are not a count of all unknown mathematical steps.
-/

/-! Author: Uncle Ted.
Spectral/correlation curriculum: exact nonnegative finite spectral mixtures.
These lemmas are not the Wilson correlation estimate or a Yang–Mills gap.
Only autocovariance/positive spectral weights are used; cancellation in
signed cross-correlations cannot justify a spectral lower edge. -/
open Filter Topology
open scoped BigOperators
namespace NeoYMSpectralCurriculum

/-- A positive spectral coefficient cannot hide a slower geometric rate
behind an arbitrary finite prefactor, provided the bound holds for all n. -/
theorem one_mode_rate {w eig r C : ℝ} (hw : 0 < w) (hr : 0 ≤ r)
    (h : ∀ n : ℕ, w * eig^n ≤ C * r^n) : eig ≤ r := by
  by_contra! hlt
  have heig : 0 < eig := hr.trans_lt hlt
  have hratio : r / eig < 1 := (div_lt_one heig).mpr hlt
  have hlim := tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg hr heig.le) hratio
  have hlimC : Tendsto (fun n : ℕ => C * (r / eig)^n) atTop (𝓝 0) := by
    simpa using tendsto_const_nhds.mul hlim
  have hlo (n : ℕ) : w ≤ C * (r / eig)^n := by
    rw [div_pow, ← mul_div_assoc]
    exact (le_div_iff₀ (pow_pos heig n)).mpr (h n)
  exact hw.not_ge (le_of_tendsto_of_tendsto tendsto_const_nhds hlimC (Eventually.of_forall hlo))

theorem one_mode_eventual_rate {w eig r C : ℝ} (hw : 0 < w) (hr : 0 ≤ r)
    (h : ∀ᶠ n : ℕ in atTop, w * eig^n ≤ C * r^n) : eig ≤ r := by
  by_contra! hlt
  have heig : 0 < eig := hr.trans_lt hlt
  have hratio : r / eig < 1 := (div_lt_one heig).mpr hlt
  have hlim := tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg hr heig.le) hratio
  have hlimC : Tendsto (fun n : ℕ => C * (r / eig)^n) atTop (𝓝 0) := by
    simpa using tendsto_const_nhds.mul hlim
  have hlo : ∀ᶠ n : ℕ in atTop, w ≤ C * (r / eig)^n := by
    filter_upwards [h] with n hn
    rw [div_pow, ← mul_div_assoc]
    exact (le_div_iff₀ (pow_pos heig n)).mpr hn
  exact hw.not_ge (le_of_tendsto_of_tendsto tendsto_const_nhds hlimC hlo)

/-- Every positive-weight eigencomponent inherits a common covariance
decay envelope; no assumption that every eigencomponent has positive weight. -/
theorem finite_power_mixture_rate {I : Type*} [Fintype I]
    (w eig : I → ℝ) (r C : ℝ) (hw : ∀ i, 0 ≤ w i)
    (heig : ∀ i, 0 ≤ eig i) (hr : 0 ≤ r)
    (h : ∀ n : ℕ, (∑ i, w i * (eig i)^n) ≤ C * r^n) :
    ∀ i, 0 < w i → eig i ≤ r := by
  classical
  intro i hi
  apply one_mode_rate hi hr
  intro n
  exact (Finset.single_le_sum (f := fun j => w j * (eig j)^n)
    (fun j _ => mul_nonneg (hw j) (pow_nonneg (heig j) _))
    (Finset.mem_univ i)).trans (h n)

/-- Converse: total spectral weight is a valid prefactor. -/
theorem finite_power_mixture_envelope {I : Type*} [Fintype I]
    (w eig : I → ℝ) (r : ℝ) (hw : ∀ i, 0 ≤ w i)
    (heig : ∀ i, 0 ≤ eig i) (_hr : 0 ≤ r)
    (h : ∀ i, 0 < w i → eig i ≤ r) (n : ℕ) :
    (∑ i, w i * (eig i)^n) ≤ (∑ i, w i) * r^n := by
  classical
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _
  by_cases hz : w i = 0
  · simp [hz]
  · exact mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (heig i) (h i (lt_of_le_of_ne (hw i) (Ne.symm hz))) n) (hw i)

/-- Equivalent finite transfer spectral criterion, exact all-time decay. -/
theorem finite_power_mixture_iff {I : Type*} [Fintype I]
    (w eig : I → ℝ) (r : ℝ) (hw : ∀ i, 0 ≤ w i)
    (heig : ∀ i, 0 ≤ eig i) (hr : 0 ≤ r) :
    (∃ C : ℝ, ∀ n : ℕ, (∑ i, w i * (eig i)^n) ≤ C * r^n) ↔
    (∀ i, 0 < w i → eig i ≤ r) := by
  constructor
  · rintro ⟨C, h⟩
    exact finite_power_mixture_rate w eig r C hw heig hr h
  · intro h
    exact ⟨∑ i, w i, finite_power_mixture_envelope w eig r hw heig hr h⟩

/-- Euclidean physical-time 2na autocovariances and nonnegative spectral
weights: a common exponential mass rate excludes all visible lower energies. -/
theorem finite_energy_covariance_iff {I : Type*} [Fintype I]
    (w E : I → ℝ) (a m : ℝ) (ha : 0 < a) (hw : ∀ i, 0 ≤ w i) :
    (∃ C : ℝ, ∀ n : ℕ,
      (∑ i, w i * Real.exp ((n:ℝ) * (-(2*a*E i)))) ≤
        C * Real.exp ((n:ℝ) * (-(2*a*m)))) ↔
    (∀ i, 0 < w i → m ≤ E i) := by
  simp only [Real.exp_natCast_mul]
  rw [finite_power_mixture_iff w (fun i => Real.exp (-(2*a*E i)))
    (Real.exp (-(2*a*m))) hw (fun _ => (Real.exp_pos _).le) (Real.exp_pos _).le]
  constructor
  · intro h i hi
    have he := Real.exp_le_exp.mp (h i hi)
    by_contra! hn
    have hh := mul_pos (show 0 < 2*a by positivity) (sub_pos.mpr hn)
    nlinarith
  · intro h i hi
    apply Real.exp_le_exp.mpr
    have hh := mul_nonneg (show 0 ≤ 2*a by positivity) (sub_nonneg.mpr (h i hi))
    nlinarith

#print axioms one_mode_eventual_rate
#print axioms one_mode_rate
#print axioms finite_power_mixture_rate
#print axioms finite_power_mixture_envelope
#print axioms finite_power_mixture_iff
#print axioms finite_energy_covariance_iff
end NeoYMSpectralCurriculum


namespace MassGapFull

/- Exact actual Neo-selected conditional absorption (native worker receipt
   from course 17; independent Lean check, standard axioms only).
   This is an implication. In physical theory hV, hQ, hd, hmargin, h1 and h2
   must be supplied by actual definitions/proofs, not by this theorem.
   Author explicitly references the supplied margin (unused in the original
   weak inequality) for a warning-free proof; the statement is unchanged. -/
theorem ctl_C02_neo17 (V W Q b d R A E : ℝ)
    (hV : V = W + Q) (hQ : 0 ≤ Q) (hd : 0 ≤ d)
    (hmargin : d < b)
    (h1 : b*V + (6601719 / 66017200000 : ℝ) ≤
      R+d*W + (6601719 / 66017200000 : ℝ))
    (h2 : R ≤ A*E) : (b-d)*V ≤ A*E := by
  have hm : 0 < b-d := sub_pos.mpr hmargin
  have hp := mul_nonneg hd hQ
  nlinarith [hm]

/-- Actual Neo worker C01 picked this finite-sum proof. Padded coordinates
are only a conditional summation control, not the actual source lower. -/
theorem ctl_C01_class_sum (x y : Fin 684 → ℝ)
    (h : ∀ i, x i ≤ y i) : (∑ i, x i) ≤ ∑ i, y i := by
  exact Finset.sum_le_sum fun i _ => h i

/-- C03: model top action failed; exhaustive existing action library found
action 3 (linarith) native accepted. The premises remain explicit. -/
theorem ctl_C03_intermediate (D d0 eta J : ℝ)
    (h1 : eta*J ≤ d0) (h2 : d0 ≤ D) : eta*J ≤ D := by
  linarith

/- C04–C10 are author-formalized algebraic bridges for the user's scaffold,
not learned Neo successes. Their actual source premises remain missing. -/
theorem ctl_C04_resolvent_scalar (lam t : ℝ)
    (hl : 0 ≤ lam) (ht : 0 < t) (h : lam ≤ t) :
    1 ≤ 2*t/(lam+t) := by
  exact (le_div_iff₀ (by linarith : 0 < lam+t)).2 (by linarith)

theorem ctl_C05_mass_subtraction (D L rho eta J : ℝ)
    (hD : rho*J ≤ D) (hL : L ≤ (rho-eta)*J) :
    eta*J ≤ D-L := by
  nlinarith

theorem ctl_C06_band_energy (t M E eta J : ℝ)
    (ht : 0 ≤ t) (hM : eta*J ≤ M) (hE : t*M ≤ E) :
    t*(eta*J) ≤ E := by
  exact (mul_le_mul_of_nonneg_left hM ht).trans hE

theorem ctl_C07_paid_decrement (D d0 eps E t eta J : ℝ)
    (hd0 : 0 ≤ d0) (heps : 0 ≤ eps)
    (hD : d0+eps*E ≤ D) (hE : t*(eta*J) ≤ E) :
    eps*(t*(eta*J)) ≤ D := by
  have h := mul_le_mul_of_nonneg_left hE heps
  linarith

theorem ctl_C08_one_step (Jold Jnew D delta : ℝ)
    (hD : D=Jold-Jnew) (h : delta*Jnew ≤ D) :
    (1+delta)*Jnew ≤ Jold := by
  nlinarith

theorem ctl_C09_two_step (J0 J1 J2 d0 d1 : ℝ)
    (hd : 0 ≤ d0) (h0 : (1+d0)*J1 ≤ J0)
    (h1 : (1+d1)*J2 ≤ J1) :
    ((1+d0)*(1+d1))*J2 ≤ J0 := by
  calc
    ((1+d0)*(1+d1))*J2 = (1+d0)*((1+d1)*J2) := by ring
    _ ≤ (1+d0)*J1 := mul_le_mul_of_nonneg_left h1 (by linarith)
    _ ≤ J0 := h0

theorem ctl_C10_outgoing_transfer (Jout Jgraph B : ℝ)
    (h1 : Jout ≤ Jgraph) (h2 : Jgraph ≤ B) : Jout ≤ B :=
  h1.trans h2

/-- Actual physical interpretation is EXTERNAL to this numerical interface.
J = surviving exterior squared norm; d0 = intermediate exact zero-atom
decrement; dStar = remaining residual norm squared. T/K is actual compressed
spectral first moment only after model identification. -/
structure ShellQuantities where
  oldJ : ℝ
  J : ℝ
  midJ : ℝ
  D : ℝ
  d0 : ℝ
  dStar : ℝ
  epsilon : ℝ
  K : ℕ
  T : ℝ
  spectralEnergy : ℝ

/-- G07,G13,G14: exact analytical ledger identities as explicit proof
inputs. Proofs of them for arbitrary numbers are not asserted. -/
structure ShellExactInputs (x : ShellQuantities) : Prop where
  survival_nonneg : 0 ≤ x.J
  zero_atom_nonneg : 0 ≤ x.d0
  residual_nonneg : 0 ≤ x.dStar
  epsilon_nonneg : 0 ≤ x.epsilon
  nonempty_classes : 0 < x.K
  class_coverage_cap : x.K ≤ 684
  decrement : x.D = x.oldJ-x.J
  intermediate : x.d0 = x.midJ-x.J
  orthogonal_split : x.D = x.d0+x.dStar
  normalized_energy : x.T/(x.K:ℝ) = x.spectralEnergy
  paid_decrement : x.d0+x.epsilon*x.spectralEnergy ≤ x.D

/-- S01 direct branch: actual positive intermediate fraction is OPEN. -/
theorem intermediate_source_branch (x : ShellQuantities)
    (h : ShellExactInputs x) (eta : ℝ)
    (actual_fraction : eta*x.J ≤ x.d0) : eta*x.J ≤ x.D := by
  exact actual_fraction.trans (by linarith [h.orthogonal_split, h.residual_nonneg])

structure BandQuantities where
  threshold : ℝ
  rho : ℝ
  eta : ℝ
  lowMass : ℝ
  positiveMass : ℝ
  regularizedLowLoss : ℝ

/-- Missing physical premises S02/S03/M01/M02 are explicitly named. S04/S06
are positive spectral integration bridges requiring the actual spectral measure.
No positive-band lower is inferred merely from removal of an exact zero atom. -/
structure PositiveBandInputs (x : ShellQuantities) (a : BandQuantities) : Prop where
  threshold_pos : 0 < a.threshold
  fraction_pos : 0 < a.eta
  epsilon_pos : 0 < x.epsilon
  actual_source_mass_lower : a.rho*x.J ≤ x.dStar
  actual_low_loss_upper : 2*a.regularizedLowLoss ≤ (a.rho-a.eta)*x.J
  integrated_pointwise_kernel_bound : a.lowMass ≤ 2*a.regularizedLowLoss
  positive_mass_split : x.dStar = a.lowMass+a.positiveMass
  spectral_band_energy : a.threshold*a.positiveMass ≤ x.spectralEnergy

theorem conditional_positive_band_mass (x : ShellQuantities) (a : BandQuantities)
    (h : PositiveBandInputs x a) : a.eta*x.J ≤ a.positiveMass := by
  have hlo := h.integrated_pointwise_kernel_bound.trans h.actual_low_loss_upper
  have hm := ctl_C05_mass_subtraction x.dStar a.lowMass a.rho a.eta x.J
    h.actual_source_mass_lower hlo
  linarith [h.positive_mass_split]

theorem conditional_positive_band_energy (x : ShellQuantities) (a : BandQuantities)
    (h : PositiveBandInputs x a) :
    a.threshold*(a.eta*x.J) ≤ x.spectralEnergy :=
  ctl_C06_band_energy a.threshold a.positiveMass x.spectralEnergy a.eta x.J
    (le_of_lt h.threshold_pos) (conditional_positive_band_mass x a h) h.spectral_band_energy

def relativeMargin (x : ShellQuantities) (a : BandQuantities) : ℝ :=
  x.epsilon*(a.threshold*a.eta)

/-- Conditional source-relative shell margin. The actual inequalities in
PositiveBandInputs are not established by this implication. -/
theorem conditional_shell_margin (x : ShellQuantities) (a : BandQuantities)
    (h : ShellExactInputs x) (hb : PositiveBandInputs x a) :
    0 < relativeMargin x a ∧ relativeMargin x a*x.J ≤ x.D := by
  constructor
  · exact mul_pos hb.epsilon_pos (mul_pos hb.threshold_pos hb.fraction_pos)
  · have hc := ctl_C07_paid_decrement x.D x.d0 x.epsilon x.spectralEnergy
      a.threshold a.eta x.J h.zero_atom_nonneg h.epsilon_nonneg
      h.paid_decrement (conditional_positive_band_energy x a hb)
    simpa only [relativeMargin, mul_assoc] using hc

/-- T02 algebra: if the source-relative bound has truly been supplied,
one obtains the step recurrence. Cutoff compatibility is not proved. -/
theorem conditional_shell_recurrence (x : ShellQuantities) (delta : ℝ)
    (h : ShellExactInputs x) (hsource : delta*x.J ≤ x.D) :
    (1+delta)*x.J ≤ x.oldJ :=
  ctl_C08_one_step x.oldJ x.J x.D delta h.decrement hsource

/-- T03 finite conditional iteration. No bound on the physical product is
obtained without the actual rate schedule. -/
theorem conditional_product_profile (J delta : ℕ → ℝ)
    (hd : ∀ n, 0 ≤ delta n)
    (hstep : ∀ n, (1+delta n)*J (n+1) ≤ J n) :
    ∀ n, (∏ i ∈ Finset.range n, (1+delta i))*J n ≤ J 0 := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
      have hp : 0 ≤ (∏ i ∈ Finset.range n, (1+delta i)) :=
        Finset.prod_nonneg fun i _ => by linarith [hd i]
      rw [Finset.prod_range_succ]
      calc
        ((∏ i ∈ Finset.range n, (1+delta i))*(1+delta n))*J (n+1) =
          (∏ i ∈ Finset.range n, (1+delta i))*((1+delta n)*J (n+1)) := by ring
        _ ≤ (∏ i ∈ Finset.range n, (1+delta i))*J n :=
          mul_le_mul_of_nonneg_left (hstep n) hp
        _ ≤ J 0 := ih

/- These are uninstantiated statements to be formalized with actual canonical
Wilson probability, operators and physical geometry. Providing arbitrary True
propositions would NOT identify the required theory. The record is an interface
for explicit future definitions and proofs, not a completed construction. -/
structure PhysicalOpenStatements where
  h00_actualAbsorptionBinding : Prop
  g14_actualPaidDecrementIdentification : Prop
  s01_intermediateRelativeSource : Prop
  s02_residualRelativeSource : Prop
  s03_canonicalLowLossBound : Prop
  m01_admissibleMarginSchedule : Prop
  t01_cutoffTrajectoryNormalization : Prop
  t04_physicalShellCoverage : Prop
  t05_summedPhysicalDecay : Prop
  z01_fullFieldHiddenRecovery : Prop
  z02_continuumTheoryIdentification : Prop

structure PhysicalOpenProofs (p : PhysicalOpenStatements) : Prop where
  source_route_identification :
    p.h00_actualAbsorptionBinding ∨ p.g14_actualPaidDecrementIdentification
  actual_source_margin_branch :
    p.s01_intermediateRelativeSource ∨
      (p.s02_residualRelativeSource ∧ p.s03_canonicalLowLossBound)
  m01 : p.m01_admissibleMarginSchedule
  t01 : p.t01_cutoffTrajectoryNormalization
  t04 : p.t04_physicalShellCoverage
  t05 : p.t05_summedPhysicalDecay
  z01 : p.z01_fullFieldHiddenRecovery
  z02 : p.z02_continuumTheoryIdentification

def sourceGraphOpenIDs : List String :=
  ["H00","S01","S02","S03","M01","T01","T04"]

def sourceGraphBlockedApplicationIDs : List String :=
  ["S04","S05","S06","S07","M02","M03","T02","T03","T05","T06","T07","Z01","Z02","Z03"]

/-- Core recovery/limit inequality (continuum ledger C48), mathematically
conditional on BOTH actual cutoff bound and matching energy and
vacuum-relative norm convergence. No reflection positivity or reconstruction
is derived from these scalar sequences. -/
theorem form_lower_bound_limit {energy normSq : ℕ → ℝ} {e n m : ℝ}
    (he : Tendsto energy atTop (𝓝 e))
    (hn : Tendsto normSq atTop (𝓝 n))
    (hcut : ∀ k, m*normSq k ≤ energy k) : m*n ≤ e := by
  have hh : Tendsto (fun k => m*normSq k) atTop (𝓝 (m*n)) :=
    tendsto_const_nhds.mul hn
  exact le_of_tendsto_of_tendsto hh he (Eventually.of_forall hcut)

/-- Comparison data only: actual continuum Hilbert space, physical Hamiltonian,
form domain and vacuum must separately be constructed and identified. -/
structure FormComparison (State : Type*) where
  cutoffEnergy : ℕ → State → ℝ
  cutoffVacuumRelativeNormSq : ℕ → State → ℝ
  limitEnergy : State → ℝ
  limitVacuumRelativeNormSq : State → ℝ
  mass : ℝ

structure FormComparisonInputs {State : Type*} (x : FormComparison State) : Prop where
  mass_pos : 0 < x.mass
  uniform_cutoff_form_bound : ∀ k v, x.mass*x.cutoffVacuumRelativeNormSq k v ≤ x.cutoffEnergy k v
  actual_energy_recovery : ∀ v, Tendsto (fun k => x.cutoffEnergy k v) atTop (𝓝 (x.limitEnergy v))
  actual_vacuum_relative_norm_recovery : ∀ v,
    Tendsto (fun k => x.cutoffVacuumRelativeNormSq k v) atTop (𝓝 (x.limitVacuumRelativeNormSq v))

/-- Conditional numerical continuum form bound, NOT a construction or
proof of the Clay statement. The full physical model and all comparison
hypotheses remain to be supplied. -/
theorem conditional_limit_form_gap {State : Type*} (x : FormComparison State)
    (h : FormComparisonInputs x) :
    0 < x.mass ∧ ∀ v, x.mass*x.limitVacuumRelativeNormSq v ≤ x.limitEnergy v := by
  refine ⟨h.mass_pos, ?_⟩
  intro v
  exact form_lower_bound_limit (h.actual_energy_recovery v)
    (h.actual_vacuum_relative_norm_recovery v) (fun k => h.uniform_cutoff_form_bound k v)

/- Continuum acceptance map, 52 stable IDs (Axiom evidence/ym-continuum-atomic-map/README.md).
I = inherited mathematical method at stated assumptions; C = conditional join;
O = actual model input open in the ledger. These Prop fields name all the
requested interfaces, not definitions of actual Wilson measures or fields.
They are not silently assumed; each proof field below must be supplied. -/
structure ContinuumStatements where
  /-- C01 [I]. Dependencies: compact G, continuous finite action. Finite compact-link Wilson partition function Z is finite and positive; normalized measure exists relative to product Haar. -/
  c01_finiteWilsonNormalization : Prop
  /-- C02 [I]. Dependencies: C01. Exact lattice gauge transformation on links preserves Haar and all plaquette trace factors, hence the law. -/
  c02_latticeGaugeInvariance : Prop
  /-- C03 [I at stated discretization]. Dependencies: Wilson reflection-positive discretization; actual boundary/reflection compatibility. Appropriate time-link and time-site reflection quadratic forms are nonnegative on physical positive-time cylinders. -/
  c03_latticeReflectionPositivity : Prop
  /-- C04 [I, fixed cutoff]. Dependencies: C01–03, strict kernel positivity and spectral construction. Normalized symmetric positive transfer on the physical fixed-volume space has the specified stationary top singlet state; its time step is a. -/
  c04_fixedCutoffTransferVacuum : Prop
  /-- C05 [I]. Dependencies: C01, compactness/projection consistency. At fixed cutoff, a consistent subsequence of increasing boxes has a local weak limit on the countably indexed product of compact link spaces. -/
  c05_fixedCutoffSpatialSubsequence : Prop
  /-- C06 [C]. Dependencies: C02–03,C05; continuous local tests. Local weak limit preserves cylinder reflection positivity, gauge symmetry and supported inherited translations. -/
  c06_inheritedCylinderPositivity : Prop
  /-- C07 [O; subsequential compactness does not prove uniqueness]. Dependencies: C04–06. Select a cutoff stationary state family whose spatial limit is translation invariant and boundary independent on all declared observables. -/
  c07_cutoffStationaryFamilyUniqueness : Prop
  /-- C08 [I/C for exact pushforward; O for physical matching identifications]. Dependencies: C02–04; actual block maps. Exact blocking pushforward, source measures, gauge equivariance and retained/complement spaces are identified at every scale. -/
  c08_exactBlockingAndModelMatching : Prop
  /-- C09 [O]. Dependencies: C08; H.13/H.19. Derive uniform one-step relevant/marginal/stable coordinate estimates from actual pushed-forward Wilson interactions; sum all multiscale exceptional histories with uniform constants. -/
  c09_uniformRGMultiscaleEstimates : Prop
  /-- C10 [O]. Dependencies: C09; H.23. Prove chosen gauge-invariant relevant/marginal coordinates exhaustive and remaining interactions contract. -/
  c10_completeRelevantMarginalCoordinates : Prop
  /-- C11 [O]. Dependencies: C09–10; I.33, J.33, K.43. Tune and match an RG family with a single physical calibration, universal asymptotically free coefficients and controlled remainders across horizons. -/
  c11_tunedPhysicalCalibration : Prop
  /-- C12 [O; local raw-loop result does not fill this]. Dependencies: C11; H.33–35; J.33 plus either J.10/J.18 or J.23/J.27. Prove terminal physical form gap, discarded-sector coercivity and reverse-transfer losses leaving a common strictly positive margin. -/
  c12_terminalPhysicalGapAndComplement : Prop
  /-- C13 [(I−P_a,V)u]. Dependencies: . On every sufficiently fine selected cutoff and all volumes, H_a,V form dominates m_* -/
  c13_uniformCutoffEnergyFormBound : Prop
  /-- C14 [O]. Dependencies: C07,C11; K.8. Every fixed positive-resolution observable is a specified gauge-invariant smeared/regularized coordinate with cutoff-independent target topology; local unflowed fields are a separate family. -/
  c14_specifiedRegularizedObservables : Prop
  /-- C15 [O]. Dependencies: C14; K.8. For every ε>0 choose a compact subset in the joint regularized state space with probability ≥1−ε uniformly over selected cutoff states. -/
  c15_uniformTightness : Prop
  /-- C16 [C]. Dependencies: C15 and topology hypotheses. Prokhorov/subsequence gives joint Radon law on that space with weak convergence for bounded continuous tests. -/
  c16_jointRadonLimit : Prop
  /-- C17 [O]. Dependencies: C14; K.12. For every regularized label tuple and Schwartz test, obtain seminorm-based uniform moment bounds of order high enough for uniform integrability. -/
  c17_uniformMomentBounds : Prop
  /-- C18 [C]. Dependencies: C16–17; uniform integrability and continuity. Regularized polynomial moments converge on common tests, define tempered distribution tensors and inherit permutation symmetry. -/
  c18_regularizedSchwingerTensors : Prop
  /-- C19 [O]. Dependencies: C18; K.19–20. Lattice approximations to arbitrary physical translations converge consistently, and rotations in compact subsets of O(4) have vanishing anisotropy error. -/
  c19_physicalTranslationRotationMatching : Prop
  /-- C20 [C]. Dependencies: C18–19. Full Euclidean covariance of regularized Schwinger tensors follows by density and convergence. -/
  c20_regularizedEuclideanCovariance : Prop
  /-- C21 [O]. Dependencies: C03,C18; K.23 premises. Reflection action on regularized insertions respects time-support/reflection-compatible approximants; reflected polynomial evaluations converge. -/
  c21_reflectionCompatibleApproximants : Prop
  /-- C22 [C]. Dependencies: C21. Regularized continuum reflection positivity follows by limit on finite positive-time polynomial tests. -/
  c22_regularizedReflectionPositivity : Prop
  /-- C23 [O]. Dependencies: C17–18; K.29/K.35. Supply uniform factorial/order-controlled bound across n using a fixed continuous Hilbertian Schwartz seminorm; regularized positive OS norm and higher connected witness survive. -/
  c23_regularizedGrowthAndWitness : Prop
  /-- C24 [O]. Dependencies: C11; K.42/K.43. Construct actual renormalized unflowed O_P,a for generating gauge-invariant local differential curvature-polynomial labels P with fixed tensor conjugations and mixing prescriptions. -/
  c24_renormalizedLocalComposites : Prop
  /-- C25 [O]. Dependencies: C24, selected state family C07. For each local field tuple, renormalized joint distributions converge on Schwartz tests flat to all orders on every coincidence diagonal. -/
  c25_separatedLocalDistributionLimit : Prop
  /-- C26 [O]. Dependencies: C25; independent K.43 data. Construct a specified full-Schwartz extension and prove convergence to it, with consistent contact counterterms. -/
  c26_coincidenceContactExtension : Prop
  /-- C27 [O]. Dependencies: C26; distribution seminorm estimates. Full local distributions are tempered and normalized at degree 0; form a continuous functional on the finite-word Borchers-Uhlmann test algebra. -/
  c27_temperedFullLocalDistributions : Prop
  /-- C28 [O]. Dependencies: C26–27. Tensor permutation symmetry, conjugation and Euclidean covariance hold on full local tests including contacts, not only separated tests. -/
  c28_fullLocalCovarianceConjugation : Prop
  /-- C29 [O for local family]. Dependencies: C26–28; actual reflection-compatible contact extension. For every finite collection of positive-time test words F_i and complex c_i, sum conj(c_i)c_j S(Θ F_i F_j)≥0. -/
  c29_localReflectionPositivity : Prop
  /-- C30 [O]. Dependencies: C27; M.6/B.11. The local corrected OS growth criterion holds, e.g. source's sufficient factorial bound with uniform order controls. -/
  c30_localOSGrowth : Prop
  /-- C31 [O]. Dependencies: C26–30; actual uniform clustering or independent proof. For each local finite test word pair F,G with separated translated supports, S(F τ_xG)→S(F)S(G) along the required Euclidean directions. -/
  c31_localClustering : Prop
  /-- C32 [O]. Dependencies: C24–28; K.43. Gauge Ward rows, curvature/Bianchi and differential descendants pass on all Schwartz tests with predetermined contact terms; no disappearing identities at diagonals. -/
  c32_gaugeWardAndBianchi : Prop
  /-- C33 [O]. Dependencies: C24–28,C32. Fix operator mixing by nondegenerate renormalization conditions and match curvature-square/action coefficient, short-distance/OPE/asymptotic freedom predictions to C11. -/
  c33_operatorMixingAndActionMatching : Prop
  /-- C34 [O]. Dependencies: C24–26,C33. For every auxiliary regulator or relevant/marginal deformation, prove vanishing FULL local Schwinger differences by insertion estimates; small bare coefficients alone insufficient. -/
  c34_regulatorIndependence : Prop
  /-- C35 [O]. Dependencies: C32–34,C39 below. Construct conserved normalized local stress tensor with Ward/contact relations, and reconstruct its charges as the translation generators on their stated domain. -/
  c35_stressTensorTranslationCharges : Prop
  /-- C36 [O]. Dependencies: C26,C29; witnesses independent of C23. A centered positive-time local test word has strictly positive local OS norm; at least one separated-support higher connected local correlator is nonzero. -/
  c36_nonzeroLocalWitness : Prop
  /-- C37 [O]. Dependencies: C24,C32–36. Local field family generates intended physical cyclic sector and separates local states; specify all additional field labels if needed. -/
  c37_localFieldCompleteness : Prop
  /-- C38 [C]. Dependencies: C29; C30; positivity Cauchy–Schwarz. Positive reflected sesquilinear form yields null-space quotient and completed physical Hilbert space; unit gives norm-one vacuum. -/
  c38_physicalHilbertQuotient : Prop
  /-- C39 [I/C]. Dependencies: C27–31,C38; established reconstruction theorem. Corrected OS reconstruction gives strongly continuous Poincaré action, positive energy, common invariant dense field domain, local commuting fields on that domain, cyclic invariant vacuum and nonnegative self-adjoint H_loc. -/
  c39_correctedOSReconstruction : Prop
  /-- C40 [O; optional stronger net, not automatic]. Dependencies: C39; B.13 explicitly extra. If required, promote weak domain locality to local bounded operator algebras via essential self-adjointness and strong commutation of spacelike separated closures, plus covariance and cyclicity. -/
  c40_strongLocalNetIfRequired : Prop
  /-- C41 [O]. Dependencies: C07,C11,C37; L.37. A common bounded gauge-invariant positive-time algebra C has quotient images dense in every cutoff physical Hilbert space and its continuum bounded space. -/
  c41_commonDenseCutoffContinuumCore : Prop
  /-- C42 [O]. Dependencies: C41; L.37. Reflection norm pairings converge for every F,G in C, including common unit vector normalized in all spaces. -/
  c42_convergenceOfReflectionPairings : Prop
  /-- C43 [O]. Dependencies: C41–42; L.37. For every fixed physical t≥0 and F,G∈C, ⟨[F]_a,S_a(t)[G]_a⟩→⟨[F],S_b(t)[G]⟩. S_b is strongly continuous symmetric contraction semigroup with invariant unit; cutoff/continuum use same physical time. -/
  c43_physicalTimeSemigroupPairings : Prop
  /-- C44 [C]. Dependencies: C41–43, self-adjoint semigroups. From convergence of core pairings and semigroup composition, weak plus norm convergence yields intrinsic strong semigroup convergence; extend to all convergent vectors by contractivity. -/
  c44_strongSemigroupConvergence : Prop
  /-- C45 [I/C]. Dependencies: C44; L.35–36, L.39. Generalized Mosco recovery for closed nonnegative physical energy forms follows from that strong semigroup convergence; the common normalized unit gives strongly convergent vacuum projections. -/
  c45_energyFormRecoveryAndVacuum : Prop
  /-- C46 [O; equivalent to gap once spectral theorem applied]. Dependencies: C12, or independent genuine physical estimate. Alternative common-rate route: cutoff dense centered vectors satisfy ⟨v,S_a(t)v⟩≤C_a,v exp(−m_*t) for all t≥0, one volume/cutoff-independent m_*>0. -/
  c46_commonCutoffAutocovarianceRate : Prop
  /-- C47 [C]. Dependencies: C46; spectral theorem. For each spectral interval (0,r] with r<m_*, positivity of spectral measure and C46 force spectral weight zero on dense centered core, hence everywhere. -/
  c47_denseSpectralExclusion : Prop
  /-- C48 [(I−P)u]. Dependencies: . Cutoff form lower bound passes through recovery: E_a(u_a)→E(u), u_a→u and P_a u_a→Pu imply E(u)≥m_* -/
  c48_continuumEnergyLowerBound : Prop
  /-- C49 [O (central independent interface)]. Dependencies: C37,C39,C41–43; M.29/K.43. Construct onto vacuum-preserving unitary W from full bounded comparison Hilbert space onto the cyclic local reconstruction, intertwining semigroups for every physical t≥0. -/
  c49_ontoBoundedLocalIntertwiner : Prop
  /-- C50 [C]. Dependencies: C49,C48. Equality of generators and domains under W follows from semigroup uniqueness, so C48 transfers to actual local H_loc. -/
  c50_localGeneratorTransfer : Prop
  /-- C51 [C]. Dependencies: C36,C50; spectral theorem. The reconstructed physical kernel consists only of the vacuum via C50 and invariant unit; positive local witness ensures nonzero complement, hence finite positive bottom of positive spectrum ≥m_*. -/
  c51_uniqueVacuumNonzeroComplement : Prop
  /-- C52 [O, final target]. Dependencies: C01–51; Clay §4. All above statements hold for each compact simple G with same theory identification, physical units, unbounded spatial exhaustion and required axiomatic endpoint. -/
  c52_allCompactSimpleGroupsEndpoint : Prop

structure ContinuumAcceptance (p : ContinuumStatements) : Prop where
  c01 : p.c01_finiteWilsonNormalization
  c02 : p.c02_latticeGaugeInvariance
  c03 : p.c03_latticeReflectionPositivity
  c04 : p.c04_fixedCutoffTransferVacuum
  c05 : p.c05_fixedCutoffSpatialSubsequence
  c06 : p.c06_inheritedCylinderPositivity
  c07 : p.c07_cutoffStationaryFamilyUniqueness
  c08 : p.c08_exactBlockingAndModelMatching
  c09 : p.c09_uniformRGMultiscaleEstimates
  c10 : p.c10_completeRelevantMarginalCoordinates
  c11 : p.c11_tunedPhysicalCalibration
  c12 : p.c12_terminalPhysicalGapAndComplement
  c13 : p.c13_uniformCutoffEnergyFormBound
  c14 : p.c14_specifiedRegularizedObservables
  c15 : p.c15_uniformTightness
  c16 : p.c16_jointRadonLimit
  c17 : p.c17_uniformMomentBounds
  c18 : p.c18_regularizedSchwingerTensors
  c19 : p.c19_physicalTranslationRotationMatching
  c20 : p.c20_regularizedEuclideanCovariance
  c21 : p.c21_reflectionCompatibleApproximants
  c22 : p.c22_regularizedReflectionPositivity
  c23 : p.c23_regularizedGrowthAndWitness
  c24 : p.c24_renormalizedLocalComposites
  c25 : p.c25_separatedLocalDistributionLimit
  c26 : p.c26_coincidenceContactExtension
  c27 : p.c27_temperedFullLocalDistributions
  c28 : p.c28_fullLocalCovarianceConjugation
  c29 : p.c29_localReflectionPositivity
  c30 : p.c30_localOSGrowth
  c31 : p.c31_localClustering
  c32 : p.c32_gaugeWardAndBianchi
  c33 : p.c33_operatorMixingAndActionMatching
  c34 : p.c34_regulatorIndependence
  c35 : p.c35_stressTensorTranslationCharges
  c36 : p.c36_nonzeroLocalWitness
  c37 : p.c37_localFieldCompleteness
  c38 : p.c38_physicalHilbertQuotient
  c39 : p.c39_correctedOSReconstruction
  c40 : p.c40_strongLocalNetIfRequired
  c41 : p.c41_commonDenseCutoffContinuumCore
  c42 : p.c42_convergenceOfReflectionPairings
  c43 : p.c43_physicalTimeSemigroupPairings
  c44 : p.c44_strongSemigroupConvergence
  c45 : p.c45_energyFormRecoveryAndVacuum
  c46 : p.c46_commonCutoffAutocovarianceRate
  c47 : p.c47_denseSpectralExclusion
  c48 : p.c48_continuumEnergyLowerBound
  c49 : p.c49_ontoBoundedLocalIntertwiner
  c50 : p.c50_localGeneratorTransfer
  c51 : p.c51_uniqueVacuumNonzeroComplement
  c52 : p.c52_allCompactSimpleGroupsEndpoint

def continuumLedgerOpenIDs : List String :=
  ["C07", "C08", "C09", "C10", "C11", "C12", "C14", "C15", "C17", "C19", "C21", "C23", "C24", "C25", "C26", "C27", "C28", "C29", "C30", "C31", "C32", "C33", "C34", "C35", "C36", "C37", "C40", "C41", "C42", "C43", "C46", "C49", "C52"]

/-- Machine-checkable dependency counts; counts are labels, not a proof-completion metric. -/
theorem continuum_open_labels_count : continuumLedgerOpenIDs.length = 33 := by decide
theorem source_open_labels_count : sourceGraphOpenIDs.length = 7 := by decide
theorem source_blocked_labels_count : sourceGraphBlockedApplicationIDs.length = 14 := by decide

#print axioms ctl_C01_class_sum
#print axioms ctl_C02_neo17
#print axioms ctl_C03_intermediate
#print axioms ctl_C04_resolvent_scalar
#print axioms ctl_C05_mass_subtraction
#print axioms ctl_C06_band_energy
#print axioms ctl_C07_paid_decrement
#print axioms ctl_C08_one_step
#print axioms ctl_C09_two_step
#print axioms ctl_C10_outgoing_transfer
#print axioms intermediate_source_branch
#print axioms conditional_positive_band_mass
#print axioms conditional_positive_band_energy
#print axioms conditional_shell_margin
#print axioms conditional_shell_recurrence
#print axioms conditional_product_profile
#print axioms form_lower_bound_limit
#print axioms conditional_limit_form_gap
#print axioms continuum_open_labels_count
#print axioms source_open_labels_count
#print axioms source_blocked_labels_count

end MassGapFull
