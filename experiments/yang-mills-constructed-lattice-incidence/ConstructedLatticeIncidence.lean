

/-!
## Constructed source-compatible original-time lattice geometry

This independent model uses dyadic spatial periods 2^(k_i+2), finite spatial
coordinates, three positive spatial directions and unbounded integer time.
It follows the positive-link/outgoing-origin convention in v59 and v60:
https://github.com/wwwourstudio/Axiom/blob/adea2d11ef20ab160061bda13f621225435e75de/evidence/ym-j18-transfer-comparison/TEACHER-MATCHED-PHYSICAL-SHELL-ALL-INCIDENCE-COVERAGE.md#L9-L13
https://github.com/wwwourstudio/Axiom/blob/829351b27b10492e34ee80297e0af8aa2fd132d7/evidence/ym-j18-transfer-comparison/TEACHER-SUMMED-MATCHED-CLASS-LOCAL-CONDITIONAL-EXTERIOR-LOSS.md#L17-L20
The signed plaquette ordering follows the finite analogue in PublicWilson.lean
https://github.com/yang-mills-group/YM/blob/319ecd5274241200b27bb5b143a59133fd670ea6/submissions/openai-20261028/submission/PublicWilson.lean#L20-L23
but temporal edges here increment Int rather than a periodic finite time coordinate.

This is a constructed candidate regulator, not identification with the actual
physical regulator, Haar measure, original stationary Wilson law, or canonical
source. No full lattice spectral gap or continuum statement is asserted.
-/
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

/-!
Constructed distinct-link incidence extension: independently native-verified
source CertifiedDistinctIncidence.lean (SHA-256
c9562b0a3131530765e2962797bd0d07d2dba75948dc8cf08467e5e178af7087).
The four positive links are distinct; canonical shared plaquette uniqueness
is proved for two distinct-direction links. Opposite-parallel incidence and
identification with the actual v59 physical geometry remain open.
-/

namespace MassGapArchive.ConstructedDomain
theorem outgoing_direction_distinct (k : Fin 3 → Nat) (x : Origin k)
    (d e : Direction) (h : d ≠ e) :
    ((x, d) : RawLink k) ≠ (x, e) := by
  intro hh
  exact h (congrArg Prod.snd hh)

def containsRaw (k : Fin 3 → Nat) (x : Origin k) (d e : Direction)
    (h : d ≠ e) (l : RawLink k) : Prop :=
  l ∈ (plaquette k x d e h).map Prod.fst

theorem contains_first_iff (k : Fin 3 → Nat) (x a : Origin k)
    (d e : Direction) (h : d ≠ e) :
    containsRaw k x d e h (a,d) ↔ a = x ∨ a = next k x e := by
  simp [containsRaw, plaquette, h]

theorem contains_second_iff (k : Fin 3 → Nat) (x b : Origin k)
    (d e : Direction) (h : d ≠ e) :
    containsRaw k x d e h (b,e) ↔ b = x ∨ b = next k x d := by
  simp [containsRaw, plaquette, Ne.symm h, or_comm]

theorem next_spatial_other_coordinate (k : Fin 3 → Nat) (x : Origin k)
    (d : Direction) (i : Fin 3) (h : d ≠ .spatial i) :
    (next k x d).2 i = x.2 i := by
  cases d with
  | temporal => rfl
  | spatial j =>
    have hij : i ≠ j := by
      intro hh
      apply h
      rw [hh]
    simp [next, spatialNext, hij]

theorem next_non_temporal_time (k : Fin 3 → Nat) (x : Origin k)
    (d : Direction) (h : d ≠ .temporal) :
    (next k x d).1 = x.1 := by
  cases d with
  | temporal => exact False.elim (h rfl)
  | spatial i => rfl
#print axioms outgoing_direction_distinct
#print axioms contains_first_iff
#print axioms contains_second_iff
#print axioms next_spatial_other_coordinate
#print axioms next_non_temporal_time
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain
theorem raw_four_distinct_given_steps (k : Fin 3 → Nat) (x : Origin k)
    (d e : Direction) (h : d ≠ e)
    (hd : next k x d ≠ x) (he : next k x e ≠ x) :
    ((plaquette k x d e h).map Prod.fst).Nodup := by
  simp [plaquette, h, Ne.symm h, hd, he, Ne.symm hd, Ne.symm he]

theorem contains_direction (k : Fin 3 → Nat) (x a : Origin k)
    (d e u : Direction) (h : d ≠ e)
    (ha : containsRaw k x d e h (a,u)) : u = d ∨ u = e := by
  simp [containsRaw, plaquette] at ha
  rcases ha with h1 | h2 | h3 | h4
  · exact Or.inl h1.2
  · exact Or.inr h2.2
  · exact Or.inl h3.2
  · exact Or.inr h4.2

theorem moved_same_time (k : Fin 3 → Nat) (x a : Origin k) (d : Direction)
    (ha : a = x ∨ a = next k x d) (ht : d ≠ .temporal) :
    a.1 = x.1 := by
  rcases ha with ha | ha
  · rw [ha]
  · rw [ha, next_non_temporal_time k x d ht]

theorem moved_same_coordinate (k : Fin 3 → Nat) (x a : Origin k) (d : Direction)
    (i : Fin 3) (ha : a = x ∨ a = next k x d) (ht : d ≠ .spatial i) :
    a.2 i = x.2 i := by
  rcases ha with ha | ha
  · rw [ha]
  · rw [ha, next_spatial_other_coordinate k x d i ht]

theorem anchor_unique_distinct_direction (k : Fin 3 → Nat)
    (x y a b : Origin k) (d e : Direction) (h : d ≠ e)
    (ax : containsRaw k x d e h (a,d)) (bx : containsRaw k x d e h (b,e))
    (ay : containsRaw k y d e h (a,d)) (byy : containsRaw k y d e h (b,e)) :
    x = y := by
  have sax := (contains_first_iff k x a d e h).mp ax
  have say := (contains_first_iff k y a d e h).mp ay
  have sbx := (contains_second_iff k x b d e h).mp bx
  have sby := (contains_second_iff k y b d e h).mp byy
  apply Prod.ext
  · by_cases ht : e = .temporal
    · have hd : d ≠ .temporal := by simpa [ht] using h
      exact (moved_same_time k x b d sbx hd).symm.trans (moved_same_time k y b d sby hd)
    · exact (moved_same_time k x a e sax ht).symm.trans (moved_same_time k y a e say ht)
  · funext i
    by_cases hi : e = .spatial i
    · have hd : d ≠ .spatial i := by simpa [hi] using h
      exact (moved_same_coordinate k x b d i sbx hd).symm.trans (moved_same_coordinate k y b d i sby hd)
    · exact (moved_same_coordinate k x a e i sax hi).symm.trans (moved_same_coordinate k y a e i say hi)

#print axioms raw_four_distinct_given_steps
#print axioms contains_direction
#print axioms moved_same_time
#print axioms moved_same_coordinate
#print axioms anchor_unique_distinct_direction
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain
def directionRank : Direction → Nat
  | .spatial i => i.val
  | .temporal => 3

theorem directionRank_injective (d e : Direction)
    (h : directionRank d = directionRank e) : d = e := by
  cases d with
  | temporal =>
    cases e with
    | temporal => rfl
    | spatial i =>
      have hi := i.isLt
      simp [directionRank] at h
      omega
  | spatial i =>
    cases e with
    | temporal =>
      have hi := i.isLt
      simp [directionRank] at h
      omega
    | spatial j =>
      have hij : i = j := Fin.ext h
      rw [hij]

theorem pair_match (k : Fin 3 → Nat) (x a b : Origin k)
    (d e u v : Direction) (h : d ≠ e) (huv : u ≠ v)
    (ha : containsRaw k x d e h (a,u))
    (hb : containsRaw k x d e h (b,v)) :
    (u = d ∧ v = e) ∨ (u = e ∧ v = d) := by
  rcases (contains_direction k x a d e u h ha) with hu | hu
  · rcases (contains_direction k x b d e v h hb) with hv | hv
    · exact False.elim (huv (hu.trans hv.symm))
    · exact Or.inl ⟨hu,hv⟩
  · rcases (contains_direction k x b d e v h hb) with hv | hv
    · exact Or.inr ⟨hu,hv⟩
    · exact False.elim (huv (hu.trans hv.symm))

theorem canonical_shared_distinct_direction_unique (k : Fin 3 → Nat)
    (x y a b : Origin k) (d e f g u v : Direction)
    (hde : d ≠ e) (hfg : f ≠ g) (huv : u ≠ v)
    (ord1 : directionRank d < directionRank e)
    (ord2 : directionRank f < directionRank g)
    (ax : containsRaw k x d e hde (a,u))
    (bx : containsRaw k x d e hde (b,v))
    (ay : containsRaw k y f g hfg (a,u))
    (byy : containsRaw k y f g hfg (b,v)) :
    x = y ∧ d = f ∧ e = g := by
  rcases pair_match k x a b d e u v hde huv ax bx with ⟨hu,hv⟩ | ⟨hu,hv⟩
  · rcases pair_match k y a b f g u v hfg huv ay byy with ⟨hu2,hv2⟩ | ⟨hu2,hv2⟩
    · have hdf : d = f := hu.symm.trans hu2
      have heg : e = g := hv.symm.trans hv2
      subst f
      subst g
      subst u
      subst v
      exact ⟨anchor_unique_distinct_direction k x y a b d e hde ax bx ay byy,rfl,rfl⟩
    · have hdg : d = g := hu.symm.trans hu2
      have hef : e = f := hv.symm.trans hv2
      rw [← hef, ← hdg] at ord2
      omega
  · rcases pair_match k y a b f g u v hfg huv ay byy with ⟨hu2,hv2⟩ | ⟨hu2,hv2⟩
    · have hef : e = f := hu.symm.trans hu2
      have hdg : d = g := hv.symm.trans hv2
      rw [← hef, ← hdg] at ord2
      omega
    · have heg : e = g := hu.symm.trans hu2
      have hdf : d = f := hv.symm.trans hv2
      subst f
      subst g
      subst u
      subst v
      exact ⟨anchor_unique_distinct_direction k x y b a d e hde bx ax byy ay,rfl,rfl⟩

theorem contains_swap_iff (k : Fin 3 → Nat) (x a : Origin k)
    (d e u : Direction) (h : d ≠ e) :
    containsRaw k x d e h (a,u) ↔ containsRaw k x e d (Ne.symm h) (a,u) := by
  simp [containsRaw, plaquette, or_left_comm, or_comm]

#print axioms directionRank_injective
#print axioms pair_match
#print axioms canonical_shared_distinct_direction_unique
#print axioms contains_swap_iff
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain
theorem spatial_next_no_fixed (k : Fin 3 → Nat)
    (x : SpatialSite k) (i : Fin 3) : spatialNext k x i ≠ x := by
  intro heq
  have hv := congrArg (fun z : SpatialSite k => (z i).val) heq
  have hm : ((x i).val + 1) % period k i = (x i).val := by
    simpa [spatialNext, Nat.succ_eq_add_one] using hv
  have hx := (x i).isLt
  have hn := period_ge_four k i
  by_cases ht : (x i).val + 1 < period k i
  · rw [Nat.mod_eq_of_lt ht] at hm
    omega
  · have hh : (x i).val + 1 = period k i := by omega
    rw [hh, Nat.mod_self] at hm
    omega

theorem next_no_fixed (k : Fin 3 → Nat) (x : Origin k)
    (d : Direction) : next k x d ≠ x := by
  cases d with
  | spatial i =>
    intro hh
    exact spatial_next_no_fixed k x.2 i (congrArg Prod.snd hh)
  | temporal =>
    intro hh
    have ht := congrArg Prod.fst hh
    change x.1 + 1 = x.1 at ht
    omega

theorem raw_four_distinct (k : Fin 3 → Nat) (x : Origin k)
    (d e : Direction) (h : d ≠ e) :
    ((plaquette k x d e h).map Prod.fst).Nodup :=
  raw_four_distinct_given_steps k x d e h (next_no_fixed k x d) (next_no_fixed k x e)

theorem canonical_order_either (d e : Direction) (h : d ≠ e) :
    directionRank d < directionRank e ∨ directionRank e < directionRank d := by
  have hn : directionRank d ≠ directionRank e := fun he => h (directionRank_injective d e he)
  omega
#print axioms spatial_next_no_fixed
#print axioms next_no_fixed
#print axioms raw_four_distinct
#print axioms canonical_order_either
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain
theorem spatial_two_step_no_fixed (k : Fin 3 → Nat)
    (x : SpatialSite k) (i : Fin 3) :
    spatialNext k (spatialNext k x i) i ≠ x := by
  intro heq
  have hv := congrArg (fun z : SpatialSite k => (z i).val) heq
  have hm : (((x i).val + 1) % period k i + 1) % period k i = (x i).val := by
    simpa [spatialNext, Nat.succ_eq_add_one] using hv
  have hx := (x i).isLt
  have hn := period_ge_four k i
  by_cases h1 : (x i).val + 1 < period k i
  · rw [Nat.mod_eq_of_lt h1] at hm
    by_cases h2 : (x i).val + 1 + 1 < period k i
    · rw [Nat.mod_eq_of_lt h2] at hm
      omega
    · have hh : (x i).val + 1 + 1 = period k i := by omega
      rw [hh, Nat.mod_self] at hm
      omega
  · have hh : (x i).val + 1 = period k i := by omega
    rw [hh, Nat.mod_self, Nat.zero_add, Nat.mod_eq_of_lt (show 1 < period k i by omega)] at hm
    omega
#print axioms spatial_two_step_no_fixed
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain
theorem next_distinct_no_two_return (k : Fin 3 → Nat) (x : Origin k)
    (d e : Direction) (h : d ≠ e) : next k (next k x d) e ≠ x := by
  intro hret
  cases d with
  | temporal =>
    have he : e ≠ .temporal := fun he => h he.symm
    have ht := next_non_temporal_time k (next k x .temporal) e he
    have htime := congrArg Prod.fst hret
    change (next k (next k x .temporal) e).1 = x.1 at htime
    rw [ht] at htime
    change x.1 + 1 = x.1 at htime
    omega
  | spatial i =>
    have he : e ≠ .spatial i := fun he => h he.symm
    have hc := next_spatial_other_coordinate k (next k x (.spatial i)) e i he
    have hfin := congrArg (fun z : Origin k => z.2 i) hret
    change (next k (next k x (.spatial i)) e).2 i = x.2 i at hfin
    rw [hc] at hfin
    change spatialNext k x.2 i i = x.2 i at hfin
    apply spatial_next_no_fixed k x.2 i
    funext j
    by_cases hj : j = i
    · subst j
      exact hfin
    · exact spatialNext_other k x.2 i j hj
#print axioms next_distinct_no_two_return
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain
theorem next_temporal_twice_nonfixed (k : Fin 3 → Nat) (x : Origin k) : next k (next k x .temporal) .temporal ≠ x := by
  intro h
  have ht : x.1 + 1 + 1 = x.1 := congrArg Prod.fst h
  have hc : x.1 + ((1 : Int) + 1) = x.1 + 0 :=
    (Int.add_assoc x.1 1 1).symm.trans (ht.trans (Int.add_zero x.1).symm)
  exact (by decide : (1 : Int) + 1 ≠ 0) (Int.add_left_cancel hc)
#print axioms next_temporal_twice_nonfixed
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain
theorem next_two_step_no_return (k : Fin 3 → Nat) (x : Origin k) (d e : Direction) :
    next k (next k x d) e ≠ x := by
  by_cases h : d = e
  · subst e
    cases d with
    | temporal => exact next_temporal_twice_nonfixed k x
    | spatial i =>
      intro heq
      exact spatial_two_step_no_fixed k x.2 i (congrArg Prod.snd heq)
  · exact next_distinct_no_two_return k x d e h
#print axioms next_two_step_no_return
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain

theorem same_direction_distinct_anchor {α β : Type} (a b : α) (u : β)
    (h : (a,u) ≠ (b,u)) : a ≠ b := by
  intro hab
  exact h (congrArg (fun z => (z,u)) hab)

theorem two_choice_distinct_pair {α : Type} (x y a b : α)
    (ha : a = x ∨ a = y) (hb : b = x ∨ b = y) (h : a ≠ b) :
    (a = x ∧ b = y) ∨ (a = y ∧ b = x) := by
  rcases ha with ha | ha
  · rcases hb with hb | hb
    · exact False.elim (h (ha.trans hb.symm))
    · exact Or.inl ⟨ha,hb⟩
  · rcases hb with hb | hb
    · exact Or.inr ⟨ha,hb⟩
    · exact False.elim (h (ha.trans hb.symm))

#print axioms same_direction_distinct_anchor
#print axioms two_choice_distinct_pair
end MassGapArchive.ConstructedDomain

namespace MassGapArchive.ConstructedDomain

theorem first_axis_opposite_anchors (k : Fin 3 → Nat) (x a b : Origin k)
    (d e : Direction) (h : d ≠ e)
    (hab : ((a,d) : RawLink k) ≠ (b,d))
    (ha : containsRaw k x d e h (a,d))
    (hb : containsRaw k x d e h (b,d)) :
    (a = x ∧ b = next k x e) ∨ (a = next k x e ∧ b = x) :=
  two_choice_distinct_pair x (next k x e) a b
    ((contains_first_iff k x a d e h).mp ha)
    ((contains_first_iff k x b d e h).mp hb)
    (same_direction_distinct_anchor a b d hab)

theorem second_axis_opposite_anchors (k : Fin 3 → Nat) (x a b : Origin k)
    (d e : Direction) (h : d ≠ e)
    (hab : ((a,e) : RawLink k) ≠ (b,e))
    (ha : containsRaw k x d e h (a,e))
    (hb : containsRaw k x d e h (b,e)) :
    (a = x ∧ b = next k x d) ∨ (a = next k x d ∧ b = x) :=
  two_choice_distinct_pair x (next k x d) a b
    ((contains_second_iff k x a d e h).mp ha)
    ((contains_second_iff k x b d e h).mp hb)
    (same_direction_distinct_anchor a b e hab)

theorem canonical_opposite_anchor_extraction (k : Fin 3 → Nat)
    (x a b : Origin k) (d e u : Direction) (h : d ≠ e)
    (hab : ((a,u) : RawLink k) ≠ (b,u))
    (ha : containsRaw k x d e h (a,u))
    (hb : containsRaw k x d e h (b,u)) :
    ∃ t : Direction, ((u = d ∧ t = e) ∨ (u = e ∧ t = d)) ∧ u ≠ t ∧
      ((a = x ∧ b = next k x t) ∨ (a = next k x t ∧ b = x)) := by
  rcases contains_direction k x a d e u h ha with hu | hu
  · subst u
    exact ⟨e, Or.inl ⟨rfl,rfl⟩, h, first_axis_opposite_anchors k x a b d e h hab ha hb⟩
  · subst u
    exact ⟨d, Or.inr ⟨rfl,rfl⟩, Ne.symm h, second_axis_opposite_anchors k x a b d e h hab ha hb⟩

#print axioms first_axis_opposite_anchors
#print axioms second_axis_opposite_anchors
#print axioms canonical_opposite_anchor_extraction
end MassGapArchive.ConstructedDomain
namespace MassGapArchive.ConstructedDomain
/- P13b.02/L1: changed coordinate, using only the verified nonfixed and unchanged-other lemmas. -/
theorem spatial_next_own_coordinate_nonfixed (k : Fin 3 → Nat) (x : SpatialSite k) (i : Fin 3) :
    spatialNext k x i i ≠ x i := by
  intro h
  apply spatial_next_no_fixed k x i
  funext j
  by_cases hj : j = i
  · subst j
    exact h
  · exact spatialNext_other k x i j hj
#print axioms spatial_next_own_coordinate_nonfixed
end MassGapArchive.ConstructedDomain
namespace MassGapArchive.ConstructedDomain
/- L2: mixed directions have unequal first components. -/
theorem next_temporal_ne_spatial (k : Fin 3 → Nat) (x : Origin k) (i : Fin 3) :
    next k x .temporal ≠ next k x (.spatial i) := by
  intro h
  have ht := congrArg Prod.fst h
  change x.1 + 1 = x.1 at ht
  omega
#print axioms next_temporal_ne_spatial
/- L3: distinct spatial directions differ at the first changed coordinate. -/
theorem next_spatial_ne_of_ne (k : Fin 3 → Nat) (x : Origin k) (i j : Fin 3) (hij : i ≠ j) :
    next k x (.spatial i) ≠ next k x (.spatial j) := by
  intro h
  have hc := congrArg (fun z : Origin k => z.2 i) h
  change spatialNext k x.2 i i = spatialNext k x.2 j i at hc
  rw [spatialNext_other k x.2 j i hij] at hc
  exact spatial_next_own_coordinate_nonfixed k x.2 i hc
#print axioms next_spatial_ne_of_ne
/- Join: fixed-origin positive-step targets determine the direction. -/
theorem next_direction_injective (k : Fin 3 → Nat) (x : Origin k) (d e : Direction)
    (h : next k x d = next k x e) : d = e := by
  cases d with
  | temporal =>
    cases e with
    | temporal => rfl
    | spatial i => exact False.elim (next_temporal_ne_spatial k x i h)
  | spatial i =>
    cases e with
    | temporal => exact False.elim (next_temporal_ne_spatial k x i h.symm)
    | spatial j =>
      by_cases hij : i = j
      · exact congrArg Direction.spatial hij
      · exact False.elim (next_spatial_ne_of_ne k x i j hij h)
#print axioms next_direction_injective
end MassGapArchive.ConstructedDomain
namespace MassGapArchive.ConstructedDomain
/- P13b.04/O1: two extracted anchor pairs with the same orientation. -/
theorem opposite_same_orientation_unique (k : Fin 3 → Nat)
    (x y a b : Origin k) (t s : Direction)
    (hx : a = x ∧ b = next k x t)
    (hy : a = y ∧ b = next k y s) :
    x = y ∧ t = s := by
  have hxy : x = y := hx.1.symm.trans hy.1
  subst y
  exact ⟨rfl, next_direction_injective k x t s (hx.2.symm.trans hy.2)⟩

/- P13b.04/O2: reversed extracted orientation forces a forbidden two-step return. -/
theorem opposite_reversed_orientation_impossible (k : Fin 3 → Nat)
    (x y a b : Origin k) (t s : Direction)
    (hx : a = x ∧ b = next k x t)
    (hy : a = next k y s ∧ b = y) : False := by
  have hyx : y = next k x t := hy.2.symm.trans hx.2
  have hxy : x = next k y s := hx.1.symm.trans hy.1
  apply next_two_step_no_return k x t s
  rw [← hyx]
  exact hxy.symm

#print axioms opposite_same_orientation_unique
#print axioms opposite_reversed_orientation_impossible
end MassGapArchive.ConstructedDomain
namespace MassGapArchive.ConstructedDomain
/- P13b.04 join: four possible extracted orientations. -/
theorem opposite_anchor_pair_unique (k : Fin 3 → Nat)
    (x y a b : Origin k) (t s : Direction)
    (hx : (a = x ∧ b = next k x t) ∨ (a = next k x t ∧ b = x))
    (hy : (a = y ∧ b = next k y s) ∨ (a = next k y s ∧ b = y)) :
    x = y ∧ t = s := by
  rcases hx with hx | hx
  · rcases hy with hy | hy
    · exact opposite_same_orientation_unique k x y a b t s hx hy
    · exact False.elim (opposite_reversed_orientation_impossible k x y a b t s hx hy)
  · rcases hy with hy | hy
    · exact False.elim (opposite_reversed_orientation_impossible k y x a b s t hy hx)
    · exact opposite_same_orientation_unique k x y b a t s ⟨hx.2,hx.1⟩ ⟨hy.2,hy.1⟩
#print axioms opposite_anchor_pair_unique
end MassGapArchive.ConstructedDomain
namespace MassGapArchive.ConstructedDomain
/- P13b.05: complementary direction and anchor are unique; canonical rank fixes orientation. -/
theorem canonical_shared_same_direction_unique (k : Fin 3 → Nat)
    (x y a b : Origin k) (d e f g u : Direction)
    (hde : d ≠ e) (hfg : f ≠ g)
    (ord1 : directionRank d < directionRank e)
    (ord2 : directionRank f < directionRank g)
    (hab : ((a,u) : RawLink k) ≠ (b,u))
    (ax : containsRaw k x d e hde (a,u))
    (bx : containsRaw k x d e hde (b,u))
    (ay : containsRaw k y f g hfg (a,u))
    (byy : containsRaw k y f g hfg (b,u)) :
    x = y ∧ d = f ∧ e = g := by
  rcases canonical_opposite_anchor_extraction k x a b d e u hde hab ax bx with ⟨t, tx, _, hx⟩
  rcases canonical_opposite_anchor_extraction k y a b f g u hfg hab ay byy with ⟨s, sy, _, hy⟩
  obtain ⟨hxy, hts⟩ := opposite_anchor_pair_unique k x y a b t s hx hy
  subst s
  rcases tx with ⟨hud, hte⟩ | ⟨hue, htd⟩
  · rcases sy with ⟨huf, htg⟩ | ⟨hug, htf⟩
    · exact ⟨hxy, hud.symm.trans huf, hte.symm.trans htg⟩
    · have hdg : d = g := hud.symm.trans hug
      have hef : e = f := hte.symm.trans htf
      rw [← hef, ← hdg] at ord2
      omega
  · rcases sy with ⟨huf, htg⟩ | ⟨hug, htf⟩
    · have hef : e = f := hue.symm.trans huf
      have hdg : d = g := htd.symm.trans htg
      rw [← hef, ← hdg] at ord2
      omega
    · exact ⟨hxy, htd.symm.trans htf, hue.symm.trans hug⟩
#print axioms canonical_shared_same_direction_unique
end MassGapArchive.ConstructedDomain
namespace MassGapArchive.ConstructedDomain
/- P13b.06: every two distinct raw positive links determine at most one canonical square. -/
theorem canonical_shared_raw_link_unique (k : Fin 3 → Nat)
    (x y a b : Origin k) (d e f g u v : Direction)
    (hde : d ≠ e) (hfg : f ≠ g)
    (ord1 : directionRank d < directionRank e)
    (ord2 : directionRank f < directionRank g)
    (hab : ((a,u) : RawLink k) ≠ (b,v))
    (ax : containsRaw k x d e hde (a,u))
    (bx : containsRaw k x d e hde (b,v))
    (ay : containsRaw k y f g hfg (a,u))
    (byy : containsRaw k y f g hfg (b,v)) :
    x = y ∧ d = f ∧ e = g := by
  by_cases huv : u = v
  · subst v
    exact canonical_shared_same_direction_unique k x y a b d e f g u
      hde hfg ord1 ord2 hab ax bx ay byy
  · exact canonical_shared_distinct_direction_unique k x y a b d e f g u v
      hde hfg huv ord1 ord2 ax bx ay byy
#print axioms canonical_shared_raw_link_unique
end MassGapArchive.ConstructedDomain
