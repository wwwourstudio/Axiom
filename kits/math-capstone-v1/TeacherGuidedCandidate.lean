import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Comp

namespace NeoCapstone

def curve (a b c d : ℝ → ℝ) (t : ℝ) : ℝ := Matrix.det !![a t,b t;c t,d t]
def scalarDet (a b c d : ℝ → ℝ) (t : ℝ) : ℝ := a t*d t-b t*c t
def slope (a b c d : ℝ → ℝ) (a' b' c' d' t : ℝ) : ℝ := a'*d t+a t*d'-(b'*c t+b t*c')
def detProd (a b c d e f g h : ℝ → ℝ) (t : ℝ) : ℝ := Matrix.det (!![a t,b t;c t,d t] * !![e t,f t;g t,h t])
def totalSlope (a b c d e f g h : ℝ → ℝ) (a' b' c' d' e' f' g' h' t : ℝ) : ℝ :=
  slope a b c d a' b' c' d' t * curve e f g h t + curve a b c d t * slope e f g h e' f' g' h' t

theorem L01_mul {f g : ℝ → ℝ} {u v t : ℝ} (hf : HasDerivAt f u t) (hg : HasDerivAt g v t) : HasDerivAt (fun x => f x*g x) (u*g t+f t*v) t := by
  apply HasDerivAt.mul <;> assumption
#print axioms L01_mul

theorem L02_sub {f g : ℝ → ℝ} {u v t : ℝ} (hf : HasDerivAt f u t) (hg : HasDerivAt g v t) : HasDerivAt (fun x => f x-g x) (u-v) t := by
  apply HasDerivAt.sub <;> assumption
#print axioms L02_sub

theorem L03_chain {f g : ℝ → ℝ} {u v x : ℝ} (hf : HasDerivAt f u (g x)) (hg : HasDerivAt g v x) : HasDerivAt (fun t => f (g t)) (u*v) x := by
  exact hf.comp x hg
#print axioms L03_chain

theorem L04_det2 (a b c d : ℝ) : Matrix.det !![a,b;c,d] = a*d-b*c := by
  apply Matrix.det_fin_two_of
#print axioms L04_det2

theorem L05_curve_eq (a b c d : ℝ → ℝ) : curve a b c d = scalarDet a b c d := by
  funext t; apply L04_det2
#print axioms L05_curve_eq

theorem L06_diagonal {a d : ℝ → ℝ} {a' d' t : ℝ} (ha : HasDerivAt a a' t) (hd : HasDerivAt d d' t) : HasDerivAt (fun x => a x*d x) (a'*d t+a t*d') t := by
  apply L01_mul <;> assumption
#print axioms L06_diagonal

theorem L07_offdiagonal {b c : ℝ → ℝ} {b' c' t : ℝ} (hb : HasDerivAt b b' t) (hc : HasDerivAt c c' t) : HasDerivAt (fun x => b x*c x) (b'*c t+b t*c') t := by
  apply L01_mul <;> assumption
#print axioms L07_offdiagonal

theorem L08_scalar_deriv {a b c d : ℝ → ℝ} {a' b' c' d' t : ℝ} (ha : HasDerivAt a a' t) (hb : HasDerivAt b b' t) (hc : HasDerivAt c c' t) (hd : HasDerivAt d d' t) : HasDerivAt (scalarDet a b c d) (slope a b c d a' b' c' d' t) t := by
  unfold scalarDet slope; apply L02_sub
  · apply L06_diagonal <;> assumption
  · apply L07_offdiagonal <;> assumption
#print axioms L08_scalar_deriv

theorem L09_curve_deriv {a b c d : ℝ → ℝ} {a' b' c' d' t : ℝ} (ha : HasDerivAt a a' t) (hb : HasDerivAt b b' t) (hc : HasDerivAt c c' t) (hd : HasDerivAt d d' t) : HasDerivAt (curve a b c d) (slope a b c d a' b' c' d' t) t := by
  rw [L05_curve_eq]; apply L08_scalar_deriv <;> assumption
#print axioms L09_curve_deriv

theorem L10_product_eq (a b c d e f g h : ℝ → ℝ) : detProd a b c d e f g h = (fun t => curve a b c d t*curve e f g h t) := by
  funext t; apply Matrix.det_mul
#print axioms L10_product_eq

theorem L11_scalar_product {a b c d e f g h : ℝ → ℝ} {a' b' c' d' e' f' g' h' t : ℝ} (ha : HasDerivAt a a' t) (hb : HasDerivAt b b' t) (hc : HasDerivAt c c' t) (hd : HasDerivAt d d' t) (he : HasDerivAt e e' t) (hf : HasDerivAt f f' t) (hg : HasDerivAt g g' t) (hh : HasDerivAt h h' t) : HasDerivAt (fun t => curve a b c d t*curve e f g h t) (totalSlope a b c d e f g h a' b' c' d' e' f' g' h' t) t := by
  unfold totalSlope; apply L01_mul <;> apply L09_curve_deriv <;> assumption
#print axioms L11_scalar_product

theorem L12_product_deriv {a b c d e f g h : ℝ → ℝ} {a' b' c' d' e' f' g' h' t : ℝ} (ha : HasDerivAt a a' t) (hb : HasDerivAt b b' t) (hc : HasDerivAt c c' t) (hd : HasDerivAt d d' t) (he : HasDerivAt e e' t) (hf : HasDerivAt f f' t) (hg : HasDerivAt g g' t) (hh : HasDerivAt h h' t) : HasDerivAt (detProd a b c d e f g h) (totalSlope a b c d e f g h a' b' c' d' e' f' g' h' t) t := by
  rw [L10_product_eq]; apply L11_scalar_product <;> assumption
#print axioms L12_product_deriv

theorem L13_reparam_eq (a b c d e f g h s : ℝ → ℝ) : (detProd a b c d e f g h ∘ s) = (fun t => detProd a b c d e f g h (s t)) := by
  rfl
#print axioms L13_reparam_eq

theorem L14_reparam_deriv {a b c d e f g h s : ℝ → ℝ} {a' b' c' d' e' f' g' h' s' x : ℝ} (ha : HasDerivAt a a' (s x)) (hb : HasDerivAt b b' (s x)) (hc : HasDerivAt c c' (s x)) (hd : HasDerivAt d d' (s x)) (he : HasDerivAt e e' (s x)) (hf : HasDerivAt f f' (s x)) (hg : HasDerivAt g g' (s x)) (hh : HasDerivAt h h' (s x)) (hs : HasDerivAt s s' x) : HasDerivAt (fun t => detProd a b c d e f g h (s t)) (totalSlope a b c d e f g h a' b' c' d' e' f' g' h' (s x)*s') x := by
  rw [← L13_reparam_eq]; refine L03_chain (f := detProd a b c d e f g h) (g := s) (u := totalSlope a b c d e f g h a' b' c' d' e' f' g' h' (s x)) (v := s') (x := x) ?_ ?_
  · apply L12_product_deriv <;> assumption
  · assumption
#print axioms L14_reparam_deriv

theorem L15_unique {f : ℝ → ℝ} {u v x : ℝ} (hu : HasDerivAt f u x) (hv : HasDerivAt f v x) : u=v := by
  calc
    u = deriv f x := hu.deriv.symm
    _ = v := hv.deriv
#print axioms L15_unique

theorem L16_deriv_value {f : ℝ → ℝ} {u x : ℝ} (hf : HasDerivAt f u x) : deriv f x=u := by
  apply HasDerivAt.deriv; assumption
#print axioms L16_deriv_value

theorem L17_continuity {f : ℝ → ℝ} {u x : ℝ} (hf : HasDerivAt f u x) : ContinuousAt f x := by
  apply HasDerivAt.continuousAt; assumption
#print axioms L17_continuity

theorem L18_differentiable {f : ℝ → ℝ} {u x : ℝ} (hf : HasDerivAt f u x) : DifferentiableAt ℝ f x := by
  apply HasDerivAt.differentiableAt; assumption
#print axioms L18_differentiable

theorem L19_reparam_continuity {a b c d e f g h s : ℝ → ℝ} {a' b' c' d' e' f' g' h' s' x : ℝ} (ha : HasDerivAt a a' (s x)) (hb : HasDerivAt b b' (s x)) (hc : HasDerivAt c c' (s x)) (hd : HasDerivAt d d' (s x)) (he : HasDerivAt e e' (s x)) (hf : HasDerivAt f f' (s x)) (hg : HasDerivAt g g' (s x)) (hh : HasDerivAt h h' (s x)) (hs : HasDerivAt s s' x) : ContinuousAt (fun t => detProd a b c d e f g h (s t)) x := by
  apply L17_continuity; apply L14_reparam_deriv <;> assumption
#print axioms L19_reparam_continuity

theorem L20_reparam_diff {a b c d e f g h s : ℝ → ℝ} {a' b' c' d' e' f' g' h' s' x : ℝ} (ha : HasDerivAt a a' (s x)) (hb : HasDerivAt b b' (s x)) (hc : HasDerivAt c c' (s x)) (hd : HasDerivAt d d' (s x)) (he : HasDerivAt e e' (s x)) (hf : HasDerivAt f f' (s x)) (hg : HasDerivAt g g' (s x)) (hh : HasDerivAt h h' (s x)) (hs : HasDerivAt s s' x) : DifferentiableAt ℝ (fun t => detProd a b c d e f g h (s t)) x := by
  apply L18_differentiable; apply L14_reparam_deriv <;> assumption
#print axioms L20_reparam_diff

theorem L21_reparam_value {a b c d e f g h s : ℝ → ℝ} {a' b' c' d' e' f' g' h' s' x : ℝ} (ha : HasDerivAt a a' (s x)) (hb : HasDerivAt b b' (s x)) (hc : HasDerivAt c c' (s x)) (hd : HasDerivAt d d' (s x)) (he : HasDerivAt e e' (s x)) (hf : HasDerivAt f f' (s x)) (hg : HasDerivAt g g' (s x)) (hh : HasDerivAt h h' (s x)) (hs : HasDerivAt s s' x) : deriv (fun t => detProd a b c d e f g h (s t)) x = (totalSlope a b c d e f g h a' b' c' d' e' f' g' h' (s x)*s') := by
  apply L16_deriv_value; apply L14_reparam_deriv <;> assumption
#print axioms L21_reparam_value

theorem L22_reparam_unique {a b c d e f g h s : ℝ → ℝ} {a' b' c' d' e' f' g' h' s' x : ℝ} (ha : HasDerivAt a a' (s x)) (hb : HasDerivAt b b' (s x)) (hc : HasDerivAt c c' (s x)) (hd : HasDerivAt d d' (s x)) (he : HasDerivAt e e' (s x)) (hf : HasDerivAt f f' (s x)) (hg : HasDerivAt g g' (s x)) (hh : HasDerivAt h h' (s x)) (hs : HasDerivAt s s' x) {q : ℝ} (hq : HasDerivAt (fun t => detProd a b c d e f g h (s t)) q x) : q = (totalSlope a b c d e f g h a' b' c' d' e' f' g' h' (s x)*s') := by
  apply L15_unique hq; apply L14_reparam_deriv <;> assumption
#print axioms L22_reparam_unique

theorem L23_bundle {a b c d e f g h s : ℝ → ℝ} {a' b' c' d' e' f' g' h' s' x : ℝ} (ha : HasDerivAt a a' (s x)) (hb : HasDerivAt b b' (s x)) (hc : HasDerivAt c c' (s x)) (hd : HasDerivAt d d' (s x)) (he : HasDerivAt e e' (s x)) (hf : HasDerivAt f f' (s x)) (hg : HasDerivAt g g' (s x)) (hh : HasDerivAt h h' (s x)) (hs : HasDerivAt s s' x) : HasDerivAt (fun t => detProd a b c d e f g h (s t)) (totalSlope a b c d e f g h a' b' c' d' e' f' g' h' (s x)*s') x ∧ deriv (fun t => detProd a b c d e f g h (s t)) x = (totalSlope a b c d e f g h a' b' c' d' e' f' g' h' (s x)*s') ∧ ContinuousAt (fun t => detProd a b c d e f g h (s t)) x ∧ DifferentiableAt ℝ (fun t => detProd a b c d e f g h (s t)) x := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · apply L14_reparam_deriv <;> assumption
  · apply L21_reparam_value <;> assumption
  · apply L19_reparam_continuity <;> assumption
  · apply L20_reparam_diff <;> assumption
#print axioms L23_bundle

theorem L24_capstone {a b c d e f g h s : ℝ → ℝ} {a' b' c' d' e' f' g' h' s' x : ℝ} (ha : HasDerivAt a a' (s x)) (hb : HasDerivAt b b' (s x)) (hc : HasDerivAt c c' (s x)) (hd : HasDerivAt d d' (s x)) (he : HasDerivAt e e' (s x)) (hf : HasDerivAt f f' (s x)) (hg : HasDerivAt g g' (s x)) (hh : HasDerivAt h h' (s x)) (hs : HasDerivAt s s' x) : (HasDerivAt (fun t => detProd a b c d e f g h (s t)) (totalSlope a b c d e f g h a' b' c' d' e' f' g' h' (s x)*s') x ∧ deriv (fun t => detProd a b c d e f g h (s t)) x = (totalSlope a b c d e f g h a' b' c' d' e' f' g' h' (s x)*s') ∧ ContinuousAt (fun t => detProd a b c d e f g h (s t)) x ∧ DifferentiableAt ℝ (fun t => detProd a b c d e f g h (s t)) x) ∧ (∀ q, HasDerivAt (fun t => detProd a b c d e f g h (s t)) q x → q = (totalSlope a b c d e f g h a' b' c' d' e' f' g' h' (s x)*s')) := by
  constructor
  · apply L23_bundle <;> assumption
  · intro q hq; apply L22_reparam_unique <;> assumption
#print axioms L24_capstone

end NeoCapstone
