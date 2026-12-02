import PolygonDissection.ExteriorJoinedSplice
import PolygonDissection.ExteriorActualStar

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafSingleFlatLine
open LeafActualVD LeafRealPieces LeafActualPairing LeafGeometricPairing LeafPairTransport ExteriorZeroLeaves ExteriorChordWinding
noncomputable section
open scoped Classical

private theorem all_four_sites : ∀ (k : JoinCut) (i : Fin 4), ∃ j : Fin 4,
    (k.ends j).1=i ∨ (k.ends j).2=i := by
  intro k; cases k <;> decide

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S

/-- Realize all four positions of a joined square carrier as actual VD
sites. Any incident end may supply its vertex since both the disk and
the point are read exactly. -/
theorem place_square_four (kind : JoinCut) (pos : Fin 4 → Plane)
    (name : Fin 4 ≃ Internal s squareCorners (sqCover f s))
    (ends : ∀ j, ((S).p (name j).val,(S).q (name j).val)=(pos (kind.ends j).1,pos (kind.ends j).2))
    (ne : pos 0≠pos 1) (one : Forward (pos 0) (pos 1) (pos 2)) (two : Forward (pos 1) (pos 2) (pos 3)) :
    ∃ a : ActualFour f t s kind, (∀ i, (a.z i).val=(true,pos i)) ∧
      ∀ j, a.arms j=rightLeaf f t s ⟨(name j).val,(name j).property.1⟩ := by
  let arm (j : Fin 4) := rightLeaf f t s ⟨(name j).val,(name j).property.1⟩
  let left (j : Fin 4) := vertex T S ((arm j).val,false)
  let right (j : Fin 4) := vertex T S ((arm j).val,true)
  have lp (j) : (left j).val=(true,pos (kind.ends j).1) := Prod.ext rfl (congrArg Prod.fst (ends j))
  have rp (j) : (right j).val=(true,pos (kind.ends j).2) := by
    have eq : (S).q (name j).val=pos (kind.ends j).2 := congrArg Prod.snd (ends j)
    exact Prod.ext rfl eq
  have sites (i : Fin 4) : ∃ y : ↥V, y.val=(true,pos i) := by
    obtain ⟨j,h|h⟩ := all_four_sites kind i
    · exact ⟨left j,h ▸ lp j⟩
    · exact ⟨right j,h ▸ rp j⟩
  choose z atZ using sites
  refine ⟨⟨z,fun i => (congrArg Prod.fst (atZ i)).trans (congrArg Prod.fst (atZ 1)).symm,
    ?_,?_,?_,arm,?_⟩,atZ,fun _ => rfl⟩
  · simpa only [atZ] using ne
  · simpa only [atZ] using one
  · simpa only [atZ] using two
  · intro j
    exact Prod.ext (Subtype.ext ((lp j).trans (atZ _).symm)) (Subtype.ext ((rp j).trans (atZ _).symm))

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.place_square_four
