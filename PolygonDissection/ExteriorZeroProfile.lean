import PolygonDissection.ExteriorWordParity
import PolygonDissection.ExteriorKernelFamily

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelOrders CellKernelWord
open LeafSingleFlatLine
noncomputable section
set_option maxRecDepth 12000

private theorem letter_count (w : Word) : (letters w).length=cornerCount w := by
  unfold letters cornerCount sites
  simp only [List.length_flatMap,List.map_map,Function.comp_def,List.length_cons,List.length_map]
  simpa only [List.map_map,Function.comp_def] using congrArg
    (fun xs : List Side => (xs.map (fun a => a.interior.length+1)).sum) (List.zipIdx_map_fst 0 w).symm

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

/-- With no passes the ordered real profile is in the actual selected
table, without assuming a VD partition, angle colors, or any leaf names. -/
theorem actual_zero_profile
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i))
      (interior ((f j).toEquiv '' P j))))
    (zt : Nat.card (Pass t triangleCorners)=0) (zs : Nat.card (Pass s squareCorners)=0)
    (a : Retained t.data (keep t.data triangleCorners)) (ha : a.val.1=none)
    (b : Retained s.data (keep s.data squareCorners)) (hb : b.val.1=none) :
    let wt := word t.data triangleCorners t.vertices (triangle_keep_hits t) a ha t.start_mem_vertices
    let ws := word s.data squareCorners s.vertices (square_keep_hits s) b hb s.start_mem_vertices
    ∃ (i : Fin triangleWords.size) (j : Fin squareWords.size),
      List.IsRotated wt (letters triangleWords[i]) ∧ List.IsRotated ws (letters squareWords[j]) ∧
        (i.val,j.val,0,0) ∈ recorded 0 := by
  classical
  obtain ⟨i,k,_,ht⟩ := actual_triangle_word t f hp ct cs dt a ha
  obtain ⟨j,hs⟩ := actual_square_word s hp ct cs ds b hb
  have tr : List.IsRotated _ _ := ⟨k,ht⟩
  have lt := tr.perm.length_eq
  have ls := hs.perm.length_eq
  rw [word_length,letter_count] at lt ls
  have parity := actual_word_parity f t s hp ct cs dt ds
  rw [zt,zs,Nat.add_zero,Nat.add_zero,lt,ls] at parity
  refine ⟨i,j,tr,hs,recorded_cover i j 0 0 (by decide) ?_⟩
  have even : (cornerCount triangleWords[i]+cornerCount squareWords[j])%2=0 := by omega
  simp [compatible]
  exact even

/-- Each admitted zero-pass profile contributes its unsplit base layout. -/
private theorem zero_bases :
    (recorded 0).all (fun p => decide (modelList p=[(base p).1]))=true := by decide +kernel

theorem zero_base_lookup_at {p : ProfileIndex} {i : Nat} (read : (recorded 0)[i]?=some p) :
    Search.lookup 0 i 0=some (base p).1 := by
  have mem := List.mem_of_getElem? read
  have eq := of_decide_eq_true (List.all_eq_true.mp zero_bases p mem)
  simp [Search.lookup,read,eq]

theorem zero_base_lookup {p : ProfileIndex} (mem : p∈recorded 0) :
    ∃ i, Search.lookup 0 i 0=some (base p).1 := by
  obtain ⟨i,atIndex⟩ := List.getElem?_of_mem mem
  have eq := of_decide_eq_true (List.all_eq_true.mp zero_bases p mem)
  refine ⟨i,?_⟩
  simp [Search.lookup,atIndex,eq]

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.actual_zero_profile
