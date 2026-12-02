import PolygonDissection.ReducedIncidence
import Mathlib.Algebra.Field.ZMod

/-! A connected ribbon multigraph with twisted or untwisted bands.
A band is an edge e. Its two ends are (e,false),(e,true); its two
long sides have labels side e false,true.  The local choice first d
orders these two sides at each end independently.  Colors may merge
boundary circles. No orientability or surface classification is used. -/
namespace PolygonDissection.RibbonBoundary
open ReducedIncidence
open scoped BigOperators
noncomputable section

variable {E V B : Type*} [Fintype E] [Fintype V] [Fintype B]
  [DecidableEq E] [DecidableEq V] [DecidableEq B]

structure Rotation (E V : Type*) where
  vertex : E × Bool → V
  turn : Equiv.Perm (E × Bool)
  vertex_turn (d) : vertex (turn d) = vertex d
  covers : Function.Surjective vertex
  around {c d} : vertex c = vertex d →
    Relation.ReflTransGen (fun i j => turn i = j) c d

structure Sides (R : Rotation E V) (B : Type*) where
  color : E → Bool → B
  first : E × Bool → Bool
  stitch (d) : color d.1 (!(first d)) = color (R.turn d).1 (first (R.turn d))
  used : Function.Surjective (fun d : E × Bool => color d.1 d.2)

variable (R : Rotation E V) (L : Sides R B)

abbrev Rotation.start (e : E) := R.vertex (e,false)
abbrev Rotation.finish (e : E) := R.vertex (e,true)

omit [Fintype B] in
private theorem local_parity (r : V) (b : B) (x) :
    boundary (K := ZMod 2) r R.start R.finish
      (potential b (fun e => L.color e false) (fun e => L.color e true) x) = 0 := by
  classical
  funext a
  rw [boundary_apply]
  let h := extendZero b x
  let w (e : E) : ZMod 2 := h (L.color e true) - h (L.color e false)
  let f (d : E × Bool) : ZMod 2 :=
    if R.vertex d = a.val then h (L.color d.1 (L.first d)) else 0
  have step (d : E × Bool) :
      (if R.vertex d = a.val then w d.1 else 0) = f (R.turn d) - f d := by
    dsimp only [f]
    rw [R.vertex_turn, ← L.stitch]
    by_cases hd : R.vertex d = a.val
    · simp only [hd,if_true,w]
      cases L.first d <;> simp [sub_eq_add_neg,ZMod.neg_eq_self_mod_two,add_comm]
    · simp [hd]
  have zero : (∑ d : E × Bool, if R.vertex d = a.val then w d.1 else 0) = 0 := by
    simp_rw [step]
    rw [Finset.sum_sub_distrib,Equiv.sum_comp R.turn f,sub_self]
  rw [Fintype.sum_prod_type] at zero
  calc
    _ = ∑ e : E, ∑ j : Bool, if R.vertex (e,j) = a.val then w e else 0 := by
      apply Finset.sum_congr rfl
      intro e _
      change w e * _ = _
      rw [Fintype.sum_bool]
      dsimp only [Rotation.start,Rotation.finish]
      split_ifs <;> simp [sub_eq_add_neg,ZMod.neg_eq_self_mod_two]
      all_goals ring_nf
      all_goals simp [show (2 : ZMod 2) = 0 by decide]
    _ = 0 := zero

omit [Fintype E] [Fintype V] [Fintype B] [DecidableEq E] [DecidableEq V] [DecidableEq B] in
/-- Evaluate a color that is constant across every band. The cyclic turn
at a vertex propagates this value between all its incident ends. -/
private theorem colors_constant (r : V)
    (hc : ∀ a, Relation.ReflTransGen (Adj R.start R.finish) r a)
    (h : B → ZMod 2) (he : ∀ e, h (L.color e false) = h (L.color e true)) :
    ∀ a b : B, h a = h b := by
  classical
  let value (d : E × Bool) := h (L.color d.1 false)
  have val (d : E × Bool) (k : Bool) : h (L.color d.1 k) = value d := by
    cases k with
    | false => rfl
    | true => exact (he _).symm
  have same {d g : E × Bool} (hg : R.vertex d = R.vertex g) : value d = value g := by
    have walk := R.around hg
    clear hg
    induction walk with
    | refl => rfl
    | @tail u v _ huv ih =>
      change R.turn u = v at huv
      subst v
      exact ih.trans (((val u _).symm.trans (congrArg h (L.stitch u))).trans (val _ _))
  let sectionAt (a : V) := (R.covers a).choose
  have spec (a : V) : R.vertex (sectionAt a) = a := (R.covers a).choose_spec
  let label (a : V) := value (sectionAt a)
  have atEnd (d : E × Bool) : label (R.vertex d) = value d := same (spec _)
  have edge (e : E) : label (R.start e) = label (R.finish e) :=
    (atEnd (e,false)).trans (atEnd (e,true)).symm
  have root (a : V) : label r = label a := by
    induction hc a with
    | refl => rfl
    | tail _ hab ih =>
      obtain ⟨e,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩ := hab
      · exact ih.trans (edge e)
      · exact ih.trans (edge e).symm
  have actual (b : B) : h b = label r := by
    obtain ⟨d, rfl⟩ := L.used b
    exact ((val d _).trans (atEnd d).symm).trans (root _).symm
  exact fun a b => (actual a).trans (actual b).symm

include L in
theorem count (r : V) (b : B)
    (hc : ∀ a, Relation.ReflTransGen (Adj R.start R.finish) r a) :
    Fintype.card B + Fintype.card V ≤ Fintype.card E + 2 := by
  apply boundary_count_bound r R.start R.finish b hc
    (potential (K := ZMod 2) b (fun e => L.color e false) (fun e => L.color e true))
    (potential_injective_of_constant _ _ _ (fun h he a => colors_constant R L r hc h he a b))
  rintro _ ⟨x,rfl⟩
  exact LinearMap.mem_ker.mpr (local_parity R L r b x)

end
end PolygonDissection.RibbonBoundary
#print axioms PolygonDissection.RibbonBoundary.count
