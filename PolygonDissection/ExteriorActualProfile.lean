import PolygonDissection.ExteriorActualBranch
import PolygonDissection.ExteriorSquareColors

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelMarking CellKernelIntervals CellKernelWord LeafSingleFlatLine
noncomputable section
set_option maxRecDepth 12000

/-- All profile filters, including owner colors at zero passes, follow from
one normalized dissection and its fixed two subdivisions. The two supplied
boundary origins are retained in the rotations. This does not choose or
bound any internal mismatch chain. -/
theorem actual_profile {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (a : Retained t.data (keep t.data triangleCorners)) (ha : a.val.1=none)
    (b : Retained s.data (keep s.data squareCorners)) (hb : b.val.1=none) :
    let ft := Nat.card (Pass t triangleCorners)
    let fs := Nat.card (Pass s squareCorners)
    ∃ (i : Fin triangleWords.size) (j : Fin squareWords.size),
      List.IsRotated (word t.data triangleCorners t.vertices (triangle_keep_hits t) a ha t.start_mem_vertices)
        (letters triangleWords[i]) ∧
      List.IsRotated (word s.data squareCorners s.vertices (square_keep_hits s) b hb s.start_mem_vertices)
        (letters squareWords[j]) ∧
      colorable false squareWords[j]=true ∧ 0<branchCount triangleWords[i] squareWords[j] ft fs ∧
      (i.val,j.val,ft,fs)∈recorded (ft+fs) := by
  obtain ⟨i,k,_,wt⟩ := actual_triangle_word t f hp ct cs dt a ha
  obtain ⟨j,ws⟩ := actual_square_word s hp ct cs ds b hb
  have rot : List.IsRotated _ _ := ⟨k,wt⟩
  have color := actual_square_colorable f s hp ct cs b hb j ws
  have branch := actual_branch_count f t s hp ct cs dt ds a ha b hb _ _ rot ws
  exact ⟨i,j,rot,ws,color,branch,profile_of_colors_branch f t s hp ct cs dt ds a ha b hb i j rot ws
    (fun _ => color) (fun _ => branch)⟩
end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.actual_profile
