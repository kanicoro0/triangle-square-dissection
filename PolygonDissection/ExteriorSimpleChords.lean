import PolygonDissection.ExteriorZeroLeaves
import PolygonDissection.LeafTrueEdgeSide

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRealPieces LeafActualCongruence
open CellOrientation GeometricSubdivision LeafTrueEdgeSide ExteriorZeroLeaves
noncomputable section

private theorem same_germ_meets {P U : Set Plane} {a b : Plane} (ne : a≠b)
    (left : Germ P a b true) (right : Germ U a b true) :
    ¬Disjoint (interior P) (interior U) := by
  obtain ⟨e,he,h⟩ := left
  obtain ⟨r,hr,k⟩ := right
  let t := min e r/2
  have ht : 0<t := half_pos (lt_min he hr)
  obtain ⟨A,oa,pA,inside⟩ := h t ht ((half_lt_self (lt_min he hr)).trans_le (min_le_left ..))
  obtain ⟨B,ob,pB,other⟩ := k t ht ((half_lt_self (lt_min he hr)).trans_le (min_le_right ..))
  obtain ⟨z,hz,pos⟩ := positive_sample a b t ne (A∩B) (oa.inter ob) ⟨pA,pB⟩
  exact fun dis => Set.disjoint_left.mp dis ((inside z hz.1).mpr pos) ((other z hz.2).mpr pos)

/-- Unmatched actual chords are uniquely identified by their two unordered
endpoints. The comparison of two directed edges uses the interior-left
germs on a common near-start parameter of the very same raw disk. -/
theorem free_chord_unique {A : Type*} [Fintype A] {X : Set Plane} {P : A → Set Plane}
    (w : Raw (withExterior X P)) (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (x y : {e // FreeEdge w e})
    (ends : sameEnds ((piecesOnly w.edges).p x.val) ((piecesOnly w.edges).q x.val)
      ((piecesOnly w.edges).p y.val) ((piecesOnly w.edges).q y.val)) : x=y := by
  obtain ⟨cl,reg,_,apart⟩ := withExterior_data _ _ hX hp cover dis
  rcases ends with ord|rev
  · apply Subtype.ext
    apply Subtype.ext
    apply w.edges.unique _ _ _ (Or.inl ord)
    change x.val.val.val.1=y.val.val.val.1
    by_contra neq
    have gx := (endpoint_germs w cl reg x.val.val).1
    have gy := (endpoint_germs w cl reg y.val.val).1
    change w.edges.p x.val.val=w.edges.p y.val.val ∧ w.edges.q x.val.val=w.edges.q y.val.val at ord
    rw [← ord.1,← ord.2] at gy
    exact same_germ_meets (w.edges.edge x.val.val).1 gx gy (apart neq)
  · exact (x.property ⟨y.val,rev.2.symm,rev.1.symm⟩).elim

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.free_chord_unique
