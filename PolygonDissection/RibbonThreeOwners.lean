import PolygonDissection.RibbonBoundary

/-! The actual VD has at most three angle individuals at each placement
vertex. At this degree, each local two-regular graph with no self-link
at a nonsingleton site is connected. No angular sorting or choice of
orientations for individual vertex circles is needed. -/
namespace PolygonDissection.RibbonThreeOwners
open ReducedIncidence
open scoped BigOperators
noncomputable section

abbrev End (E : Type*) := E × Bool
abbrev Flag (E : Type*) := End E × Bool

structure Links (E V : Type*) where
  site : End E → V
  present : Function.Surjective site
  join : Flag E → Flag E
  invol : Function.Involutive join
  free (x) : join x ≠ x
  site_join (x) : site (join x).1 = site x.1
  sole (x) : (join x).1 = x.1 → ∀ d, site d = site x.1 → d = x.1

variable {E V B : Type*} [Fintype E] [Fintype V] [Fintype B]
  [DecidableEq E] [DecidableEq V] [DecidableEq B]
variable (J : Links E V) (color : E → Bool → B)
variable (link : ∀ x : Flag E, color (J.join x).1.1 (J.join x).2 = color x.1.1 x.2)

abbrev Links.start (e : E) := J.site (e,false)
abbrev Links.finish (e : E) := J.site (e,true)

omit [Fintype V] [Fintype B] [DecidableEq B] in
private theorem local_constant
    (deg : ∀ v, (Finset.univ.filter (fun d : End E => J.site d = v)).card ≤ 3)
    (value : End E → ZMod 2)
    (along : ∀ x : Flag E, value (J.join x).1 = value x.1)
    {u v : End E} (eqSite : J.site u = J.site v) : value u = value v := by
  classical
  by_contra different
  let a := (J.join (u,false)).1
  let b := (J.join (v,false)).1
  have au : value a = value u := along _
  have bv : value b = value v := along _
  have uv : u ≠ v := fun he => different (congrArg value he)
  have an : a ≠ u := fun he => uv (J.sole (u,false) he v eqSite.symm).symm
  have bn : b ≠ v := fun he => uv (J.sole (v,false) he u eqSite)
  have av : a ≠ v := fun he => different (au.symm.trans (congrArg value he))
  have ub : u ≠ b := fun he => different ((congrArg value he).trans bv)
  have ab : a ≠ b := fun he => different (au.symm.trans ((congrArg value he).trans bv))
  let four : Finset (End E) := {a,u,b,v}
  have four_card : four.card = 4 := by simp [four,an,ab,av,ub,uv,bn]
  have ha : J.site a = J.site u := J.site_join _
  have hb : J.site b = J.site u := (J.site_join _).trans eqSite.symm
  have inside : four ⊆ Finset.univ.filter (fun d : End E => J.site d = J.site u) := by
    intro d hd
    simp only [four,Finset.mem_insert,Finset.mem_singleton] at hd
    rcases hd with rfl|rfl|rfl|rfl <;> simp_all
  have := Finset.card_le_card inside
  have := deg (J.site u)
  omega

include link in
omit [Fintype B] in
private theorem parity (r : V) (b : B) (x) :
    boundary (K := ZMod 2) r J.start J.finish
      (potential b (fun e => color e false) (fun e => color e true) x) = 0 := by
  classical
  funext a
  rw [boundary_apply]
  let h := extendZero b x
  let w (e : E) : ZMod 2 := h (color e true) - h (color e false)
  let wt (d : Flag E) : ZMod 2 := if J.site d.1 = a.val then h (color d.1.1 d.2) else 0
  have zero : (∑ d : Flag E, wt d) = 0 := by
    apply Finset.sum_involution (fun x _ => J.join x)
    · intro d _
      have same : wt (J.join d) = wt d := by simp only [wt,J.site_join,link]
      rw [same,← two_mul,show (2 : ZMod 2) = 0 by decide,zero_mul]
    · intro d _ _; exact J.free d
    · intros; exact Finset.mem_univ _
    · intro d _; exact J.invol d
  calc
    _ = ∑ e : E, ∑ k : Bool, ∑ j : Bool, wt ((e,k),j) := by
      apply Finset.sum_congr rfl
      intro e _
      change w e * _ = _
      simp only [Fintype.sum_bool,wt,w,Links.start,Links.finish]
      split_ifs <;> simp [sub_eq_add_neg,ZMod.neg_eq_self_mod_two] <;> ring_nf
      all_goals simp [show (2 : ZMod 2) = 0 by decide]
    _ = 0 := by simpa only [Flag,End,Fintype.sum_prod_type] using zero

include link in
theorem count (r : V) (b : B)
    (hc : ∀ a, Relation.ReflTransGen (Adj J.start J.finish) r a)
    (used : Function.Surjective (fun d : E × Bool => color d.1 d.2))
    (deg : ∀ v, (Finset.univ.filter (fun d : End E => J.site d = v)).card ≤ 3) :
    Fintype.card B + Fintype.card V ≤ Fintype.card E + 2 := by
  apply boundary_count_bound r J.start J.finish b hc
    (potential (K := ZMod 2) b (fun e => color e false) (fun e => color e true))
  · apply potential_injective_of_constant
    intro h he c
    let value (d : End E) := h (color d.1 false)
    have sides (d : End E) (k : Bool) : h (color d.1 k) = value d := by
      cases k with
      | false => rfl
      | true => exact (he _).symm
    have along (x : Flag E) : value (J.join x).1 = value x.1 :=
      ((sides _ _).symm.trans (congrArg h (link x))).trans (sides _ _)
    let lab (v : V) := value (J.present v).choose
    have read (d : End E) : lab (J.site d) = value d :=
      local_constant J deg value along (J.present _).choose_spec
    have edge (e : E) : lab (J.start e) = lab (J.finish e) :=
      (read (e,false)).trans (read (e,true)).symm
    have root (v : V) : lab r = lab v := by
      induction hc v with
      | refl => rfl
      | tail _ hab ih =>
        obtain ⟨e,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩ := hab
        · exact ih.trans (edge e)
        · exact ih.trans (edge e).symm
    have anyColor (c : B) : h c = lab r := by
      obtain ⟨d,rfl⟩ := used c
      exact ((sides (d.1,false) _).trans (read _).symm).trans (root _).symm
    exact (anyColor c).trans (anyColor b).symm
  · rintro _ ⟨x,rfl⟩
    exact LinearMap.mem_ker.mpr (parity J color link r b x)

end
end PolygonDissection.RibbonThreeOwners
#print axioms PolygonDissection.RibbonThreeOwners.count
