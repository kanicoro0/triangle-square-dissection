import PolygonDissection.RibbonThreeOwners

/-! Count components after identifying all unmatched endpoints at the
same geometric site.  The exact-overlap involution may have fixed
points.  No completion of that involution and no virtual turns are
chosen. -/
namespace PolygonDissection.RibbonSiteCount
open ReducedIncidence RibbonThreeOwners
open scoped BigOperators
noncomputable section

variable {E V B : Type*} [Fintype E] [Fintype V] [Fintype B]
  [DecidableEq E] [DecidableEq V] [DecidableEq B]
local notation "F" => RibbonThreeOwners.Flag E
variable (site : End E → V) (I : RibbonThreeOwners.Flag E → RibbonThreeOwners.Flag E)
variable (place : ∀ x, site (I x).1 = site x.1)
variable (other : ∀ x, I x ≠ x → (I x).1 ≠ x.1)
variable (double : ∀ d g : End E, d ≠ g → (∀ k, (I (d,k)).1 = g) →
    ∀ z, site z = site d → z = d ∨ z = g)
variable (deg : ∀ p, (Finset.univ.filter (fun d : End E => site d = p)).card ≤ 3)

include place other double deg in
omit [Fintype V] in
private theorem dry_end (value : End E → ZMod 2)
    (along : ∀ x : F, value (I x).1 = value x.1)
    (d e : End E) (atSite : site e = site d)
    (different : value e ≠ value d) (dry : ∀ k : Bool, I (d,k) ≠ (d,k)) : False := by
  classical
  let a := (I (d,false)).1
  let b := (I (d,true)).1
  have ad : a ≠ d := other _ (dry false)
  have bd : b ≠ d := other _ (dry true)
  have ea : e ≠ a := fun eq => different ((congrArg value eq).trans (along (d,false)))
  have eb : e ≠ b := fun eq => different ((congrArg value eq).trans (along (d,true)))
  have ed : e ≠ d := fun eq => different (congrArg value eq)
  by_cases eq : a = b
  · exact (double d a ad.symm (fun k => by cases k with | false => rfl | true => exact eq.symm)
      e atSite).elim ed ea
  · let four : Finset (End E) := {e,a,b,d}
    have count : four.card = 4 := by simp [four,ea,eb,ed,eq,ad,bd]
    have aa : site a = site d := place _
    have bb : site b = site d := place _
    have inside : four ⊆ Finset.univ.filter (fun x : End E => site x = site d) := by
      intro z hz
      simp only [four,Finset.mem_insert,Finset.mem_singleton] at hz
      apply Finset.mem_filter.mpr
      refine ⟨Finset.mem_univ _,?_⟩
      rcases hz with rfl|rfl|rfl|rfl
      · exact atSite
      · exact aa
      · exact bb
      · rfl
    have := Finset.card_le_card inside
    have := deg (site d)
    omega

variable (col : E → Bool → B)
variable (along : ∀ x : RibbonThreeOwners.Flag E, col (I x).1.1 (I x).2 = col x.1.1 x.2)
variable (fixed : ∀ x y : RibbonThreeOwners.Flag E, I x = x → I y = y → site x.1 = site y.1 →
    col x.1.1 x.2 = col y.1.1 y.2)
local notation "u" => fun e : E => site (e,false)
local notation "v" => fun e : E => site (e,true)

include along fixed place in
omit [Fintype B] in
private theorem parity (inv : Function.Involutive I) (r : V) (b : B) (x) :
    boundary (K := ZMod 2) r u v
      (potential b (fun e => col e false) (fun e => col e true) x) = 0 := by
  classical
  funext a
  rw [boundary_apply]
  let h := extendZero b x
  let w (e : E) : ZMod 2 := h (col e true) - h (col e false)
  let has : Prop := ∃ d : F, I d = d ∧ site d.1 = a.val
  let pivot : ZMod 2 := if p : has then h (col p.choose.1.1 p.choose.2) else 0
  let wt (d : F) : ZMod 2 := if site d.1 = a.val then h (col d.1.1 d.2) - pivot else 0
  have zero : (∑ d : F, wt d) = 0 := by
    apply Finset.sum_involution (fun d _ => I d)
    · intro d _
      have same : wt (I d) = wt d := by simp only [wt,place,along]
      rw [same,← two_mul,show (2 : ZMod 2) = 0 by decide,zero_mul]
    · intro d _ ne eq
      apply ne
      by_cases hd : site d.1 = a.val
      · have p : has := ⟨d,eq,hd⟩
        have hloc := fixed d p.choose eq p.choose_spec.1 (hd.trans p.choose_spec.2.symm)
        simp only [wt,hd,if_true,pivot,dif_pos p,hloc,sub_self]
      · simp [wt,hd]
    · intros; exact Finset.mem_univ _
    · intro d _; exact inv d
  calc
    _ = ∑ e : E, ∑ k : Bool, ∑ j : Bool, wt ((e,k),j) := by
      apply Finset.sum_congr rfl
      intro e _
      change w e * _ = _
      simp only [Fintype.sum_bool,wt,w]
      split_ifs <;> simp [sub_eq_add_neg,ZMod.neg_eq_self_mod_two] <;> ring_nf
      all_goals simp [show (2 : ZMod 2) = 0 by decide,show (4 : ZMod 2) = 0 by decide]
    _ = 0 := by simpa only [RibbonThreeOwners.Flag,End,Fintype.sum_prod_type] using zero

include place other double deg along fixed in
theorem count (inv : Function.Involutive I) (present : Function.Surjective site)
    (r : V) (b : B) (hc : ∀ a, Relation.ReflTransGen (Adj u v) r a)
    (used : Function.Surjective (fun d : E × Bool => col d.1 d.2)) :
    Fintype.card B + Fintype.card V ≤ Fintype.card E + 2 := by
  apply boundary_count_bound r u v b hc
    (potential (K := ZMod 2) b (fun e => col e false) (fun e => col e true))
  · apply potential_injective_of_constant
    intro h he c
    let value (d : End E) := h (col d.1 false)
    have side (d : End E) (k : Bool) : h (col d.1 k) = value d := by
      cases k with
      | false => rfl
      | true => exact (he _).symm
    have same (x : F) : value (I x).1 = value x.1 :=
      ((side _ _).symm.trans (congrArg h (along x))).trans (side _ _)
    have localEq {d e : End E} (hp : site d = site e) : value d = value e := by
      by_contra hn
      by_cases a : ∃ k, I (d,k) = (d,k)
      · obtain ⟨j,hj⟩ := a
        by_cases g : ∃ k, I (e,k) = (e,k)
        · obtain ⟨k,hk⟩ := g
          exact hn (((side d j).symm.trans (congrArg h (fixed (d,j) (e,k) hj hk hp))).trans (side e k))
        · exact dry_end site I place other double deg value same e d hp hn (fun k hh => g ⟨k,hh⟩)
      · exact dry_end site I place other double deg value same d e hp.symm (Ne.symm hn) (fun k hh => a ⟨k,hh⟩)
    let label (a : V) := value (present a).choose
    have read (d : End E) : label (site d) = value d := localEq (present _).choose_spec
    have edge (e : E) : label (site (e,false)) = label (site (e,true)) :=
      (read (e,false)).trans (read (e,true)).symm
    have root (a : V) : label r = label a := by
      induction hc a with
      | refl => rfl
      | tail _ hab ih =>
        obtain ⟨e,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩ := hab
        · exact ih.trans (edge e)
        · exact ih.trans (edge e).symm
    have anyColor (a : B) : h a = label r := by
      obtain ⟨d,rfl⟩ := used a
      exact ((side (d.1,false) _).trans (read _).symm).trans (root _).symm
    exact (anyColor c).trans (anyColor b).symm
  · rintro _ ⟨x,rfl⟩
    exact LinearMap.mem_ker.mpr (parity site I place col along fixed inv r b x)

end
end PolygonDissection.RibbonSiteCount
#print axioms PolygonDissection.RibbonSiteCount.count
