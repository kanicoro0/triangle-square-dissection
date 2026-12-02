import PolygonDissection.ExteriorPassLeaf
import PolygonDissection.ExteriorPassChord

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRealPieces LeafRawTargetProfile
open LeafActualCongruence LeafActualPairing LeafGeometricPairing LeafPairTransport LeafTrueEdges
open LeafSingleFlatLine ExteriorContainingEdge ExteriorZeroLeaves ExteriorBlockPhase ExteriorPortWords
noncomputable section
open scoped Classical

private theorem fixed_of_no_reverse {A : Type*} {p q : A → Plane} {d : A → Bool} {a : A}
    (h : ¬ ∃ b, opposite p q d a b) : overlap p q d a=a := by simp [overlap,h]

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "L" => Leaf (I T S)

def leftLeaf (e : {e // FreeEdge t e}) : L := by
  refine ⟨Sum.inl e.val, fixed_of_no_reverse ?_⟩
  rintro ⟨b,h⟩
  cases b with
  | inl y => exact e.property ⟨y,h.2.2.symm,h.2.1.symm⟩
  | inr y => exact Bool.noConfusion h.1

def rightLeaf (e : {e // FreeEdge s e}) : L := by
  refine ⟨Sum.inr e.val, fixed_of_no_reverse ?_⟩
  rintro ⟨b,h⟩
  cases b with
  | inl y => exact Bool.noConfusion h.1
  | inr y => exact e.property ⟨y,h.2.2.symm,h.2.1.symm⟩

/-- Every pass on either actual placement is read from its very own
unmatched true edge, once all actual leaves have been named. -/
theorem actual_pass_read (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (m : Model) (name : Nat → L) (onto : ∀ a, ∃ j : Nat, j < m.leaves.length ∧ name j=a)
    (bound : ∀ j : Nat, j < m.leaves.length → m.leaves[j]!.group < m.groups)
    (c : Charts) (x : Nat → ℝ) (offset : Nat → ℚ)
    (read : ∀ j : Nat, j < m.leaves.length → placed T S c ((name j).val,false)=
      phase (x m.leaves[j]!.group+offset j)) :
    passRead t triangleCorners false c (fun i : Fin m.groups => x i.val) ∧
    passRead s squareCorners true c (fun i : Fin m.groups => x i.val) := by
  obtain ⟨ht,hs⟩ := actual_pass_leaves f t s hp ct cs dt ds
  constructor
  · apply passRead_of_parallel T S c m name x offset read
    intro a
    obtain ⟨e,l,_,eq₁,eq₂⟩ := ht a
    obtain ⟨j,hj,he⟩ := onto (leftLeaf f t s e)
    refine ⟨j,hj,bound j hj,?_,l,?_,?_⟩ <;> rw [he]
    · rfl
    · exact eq₁
    · exact eq₂
  · apply passRead_of_parallel T S c m name x offset read
    intro a
    obtain ⟨e,l,_,eq₁,eq₂⟩ := hs a
    obtain ⟨j,hj,he⟩ := onto (rightLeaf f t s e)
    refine ⟨j,hj,bound j hj,?_,l,?_,?_⟩ <;> rw [he]
    · rfl
    · exact eq₁
    · exact eq₂

end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.actual_pass_read
