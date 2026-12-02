import PolygonDissection.LeafTrueCycle
import PolygonDissection.LeafRawVDProfile
import PolygonDissection.LeafRawTargetProfile

/-! Each real triangle piece has an unmatched true edge at its exclusive
target corner. The owner-cycle argument needs no numbering of compact leaves. -/
namespace PolygonDissection.LeafActualOwnerSeeds

open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafRigidCorners
open LeafRealPieces LeafCornerOccurrences LeafTrueRuns LeafActualPairing TargetCornerOwnership
open CellAngularFiber
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)
local notation "E" => piecesOnly w.edges

theorem owner_cycle (P : RealEdges w.edges Option.some → Prop)
    (step : ∀ x y, (E).owner x = (E).owner y → (E).q x = (E).p y → P x → P y)
    (a b : RealEdges w.edges Option.some) (ho : (E).owner a = (E).owner b) (ha : P a) : P b := by
  let good (x : Corner w.data) := ∀ h : ∃ i : A, w.edges.owner x = some i, P ⟨x,h⟩
  have own (x : RealEdges w.edges Option.some) : x.val.val.1 = some ((E).owner x) :=
    realOwner_spec w.edges Option.some x
  have next (x : Corner w.data) (hx : good x) : good (nextTrue w.data x) := by
    intro hn
    have h : ∃ i : A, w.edges.owner x = some i := by
      obtain ⟨i,hi⟩ := hn
      exact ⟨i,(nextTrue_owner w.data x).symm.trans hi⟩
    let a' : RealEdges w.edges Option.some := ⟨x,h⟩
    let b' : RealEdges w.edges Option.some := ⟨nextTrue w.data x,hn⟩
    apply step a' b' _ rfl (hx h)
    exact Option.some.inj ((own a').symm.trans ((nextTrue_owner w.data x).symm.trans (own b')))
  have hab := (own a).trans ((congrArg some ho).trans (own b).symm)
  exact LeafTrueCycle.owner_propagate w.data good next a.val b.val hab (fun _ => ha) b.property

variable {P : Fin 3 → Set Plane} {U : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P)) (s : Raw (withExterior (square 1) U))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges

theorem triangle_seed (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (x : RealEdges t.edges Option.some) :
    ∃ a, (T).owner a = (T).owner x ∧ I T S (.inl a) = .inl a := by
  classical
  obtain ⟨_,e,he⟩ := corner_owners (by decide) P f ct cs
  let n := e.symm ((T).owner x)
  let p := corner unitAreaSide n
  have hcorner : p ∈ triangleCorners := (mem_triangleCorners p).mpr ⟨n,rfl⟩
  have hn := (triangle_corner_profile t hp ct dt f cs p hcorner).2
  obtain ⟨j,hj⟩ := (t.sector_present p).mp (Finset.card_pos.mp (by omega))
  have onlyOwner (i : Fin 3) (hi : p ∈ P i) : (T).owner x = i :=
    (e.apply_symm_apply ((T).owner x)).symm.trans ((he n i).mp hi)
  have hjmem : p ∈ P j := by
    have hh : p ∈ frontier (P j) := hj.1
    rw [(hp j).1.isClosed.frontier_eq] at hh; exact hh.1
  obtain ⟨a,ha,hp0⟩ := t.piece_start j p hj
  have own : (T).owner a = (T).owner x := ha.trans (onlyOwner j hjmem).symm
  refine ⟨a,own,?_⟩
  unfold I LeafTrueEdges.overlap
  apply dif_neg
  rintro ⟨b,hb⟩
  cases b with
  | inr b => exact Bool.noConfusion hb.1
  | inl b =>
    have opp : (T).p a = (T).q b ∧ (T).q a = (T).p b := hb.2
    have hm : p ∈ frontier (P ((T).owner b)) := by
      rw [← hp0,opp.1]; exact ((T).edge b).2.2.1.1
    rw [(hp _).1.isClosed.frontier_eq] at hm
    exact opposite_other_owner T opp (own.trans (onlyOwner _ hm.1))

end
end PolygonDissection.LeafActualOwnerSeeds

#print axioms PolygonDissection.LeafActualOwnerSeeds.triangle_seed
