import PolygonDissection.ExteriorMatchingExits
import Mathlib.Data.List.GetD

namespace PolygonDissection.ExteriorPortWords.Search

/-- The tested odd proper masks suffice for connectivity on the very same
edge relation. The mask of the component of group zero witnesses any failure. -/
theorem connected_of_odd_cuts {g : Nat} (hg : 0<g) (E : Fin g → Fin g → Prop)
    (cross : ∀ k < fullMask g, k%2=1 →
      ∃ u v, E u v ∧ k.testBit u.val ≠ k.testBit v.val) :
    ∀ u v, Relation.EqvGen E u v := by
  classical
  let root : Fin g := ⟨0,hg⟩
  let reach (v : Fin g) := Relation.EqvGen E root v
  let bits := List.ofFn fun i : Fin g => decide (reach i)
  let mask := (BitVec.ofBoolListLE bits).toNat
  have read (i : Fin g) : mask.testBit i.val = decide (reach i) := by
    change (BitVec.ofBoolListLE bits).toNat.testBit i.val = _
    rw [BitVec.testBit_toNat,BitVec.getLsb_ofBoolListLE,List.getD_eq_getElem _ _ (by simpa [bits] using i.isLt)]
    simp [bits,List.getElem_ofFn]
  have atRoot : reach root := .refl _
  have odd : mask%2=1 := Nat.mod_two_eq_one_iff_testBit_zero.mpr (by simpa [root,atRoot] using read root)
  have every (v : Fin g) : reach v := by
    apply Classical.byContradiction
    intro hv
    have hm : mask < 2^g := by simpa [mask,bits] using (BitVec.ofBoolListLE bits).isLt
    have ne : mask ≠ fullMask g := by
      intro he
      have rv := read v
      rw [he,fullMask,Nat.testBit_two_pow_sub_one] at rv
      simp [v.isLt,hv] at rv
    have lt : mask < fullMask g := by unfold fullMask at *; omega
    obtain ⟨i,j,edge,apart⟩ := cross mask lt odd
    have eq : reach i ↔ reach j :=
      ⟨fun h => .trans _ _ _ h (.rel _ _ edge),
       fun h => .trans _ _ _ h (.symm _ _ (.rel _ _ edge))⟩
    exact apart (by simp only [read,eq])
  intro u v
  exact .trans _ _ _ (.symm _ _ (every u)) (every v)

def blockEdge (m : Model) (ps : List Pick) (u v : Fin m.groups) : Prop :=
  ∃ p ∈ ps, m.leaves[p.first]!.group = u.val ∧ m.leaves[p.second]!.group = v.val

theorem matching_connected {m : Model} {ps : List Pick} (hg : 0<m.groups)
    (bounds : ∀ p ∈ ps, m.leaves[p.first]!.group<m.groups ∧ m.leaves[p.second]!.group<m.groups)
    (events : ∀ b ∈ bansFor m, ∃ p ∈ ps, event m b p=true) :
    ∀ u v, Relation.EqvGen (blockEdge m ps) u v := by
  apply connected_of_odd_cuts hg
  intro k small odd
  obtain ⟨p,hp,cross⟩ := events (.cut k) (bans_cut m small odd)
  obtain ⟨a,b⟩ := bounds p hp
  exact ⟨⟨_,a⟩,⟨_,b⟩,⟨p,hp,rfl,rfl⟩,by simpa [event] using cross⟩

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.connected_of_odd_cuts
