import PolygonDissection.ExteriorSquareTable
import PolygonDissection.ExteriorSquareRead
import PolygonDissection.TargetDiagonalClosure

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelMarking CellKernelIntervals CellKernelWord CellKernelCount ArcPalette
open scoped Classical
noncomputable section
set_option maxRecDepth 12000
set_option maxHeartbeats 800000

private theorem rotated_diagonals (U : Set Plane) (r : Fin 4)
    (a : ¬((0,0)∈U ∧ (1,1)∈U)) (b : ¬((0,1)∈U ∧ (1,0)∈U)) :
    let inc (k : Fin 4) := TargetSimpleSquare.corners (r+k)∈U
    ¬(inc 0 ∧ inc 2) ∧ ¬(inc 1 ∧ inc 3) := by
  dsimp only
  fin_cases r <;> norm_num [TargetSimpleSquare.corners,Fin.reduceAdd] at * <;> tauto

/-- The owner-color test follows on the very same square placement for
any pass count. In particular it can restrict a zero-pass real readout
without changing the indexed finite models. -/
theorem actual_square_colorable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (a : Retained s.data (keep s.data squareCorners)) (ha : a.val.1=none)
    (i : Fin squareWords.size) (wt : List.IsRotated (word s.data squareCorners s.vertices (square_keep_hits s)
      a ha s.start_mem_vertices) (letters squareWords[i])) :
    colorable false squareWords[i]=true := by
  let w := squareWords[i]
  have mem : w∈squareWords.toList := Array.mem_toList_iff.mpr (Array.getElem_mem ..)
  have checks := List.all_eq_true.mp square_side_table w mem
  have data := Bool.and_eq_true_iff.mp checks
  have rows := Bool.and_eq_true_iff.mp data.1
  have attr := Bool.and_eq_true_iff.mp rows.1
  have pos : 0<(letters w).length := of_decide_eq_true attr.1
  have size : (letters w).length=(sites w).length := beq_iff_eq.mp attr.2
  let U (c : Fin 3) := (f c).toEquiv '' P c
  have hu (c : Fin 3) : SimplePolygon (U c) := by
    apply ProblemNormalization.simplePolygon_image (f c).toEquiv 1 one_ne_zero _ (hp c)
    intro x y; rw [one_mul]; exact (f c).preserves x y
  obtain ⟨site,own,row,read⟩ := square_side_read s hu cs a ha w wt
  let pt (j) := s.data.start (site j).val.val
  have label (j : Fin (letters w).length) : (decide (pt j∈squareCorners),ports s.data (pt j))=(letters w)[j.val]! := by
    rw [getElem!_pos (letters w) j.val j.isLt]; exact (read j).1
  have succ (j : Fin (letters w).length) : (cyclicNext j).val=hop w j.val := by simp [cyclicNext,hop,size]
  let ref (j : Fin (letters w).length) := sideRow w j.val
  obtain ⟨shift,align⟩ := rows_align pos row ref (fun j => stepRow w j.val) (by
    intro j
    have corner := congrArg Prod.fst (label (cyclicNext j))
    simp only [succ] at corner
    have step := (read j).2.2.2.2.2.2.2
    change row (cyclicNext j)=(if pt (cyclicNext j)∈squareCorners then row j+1 else row j) at step
    by_cases hc : pt (cyclicNext j)∈squareCorners
    · simp only [decide_eq_true hc] at corner
      simpa only [stepRow,← corner,if_true,if_pos hc] using step
    · simp only [decide_eq_false hc] at corner
      simpa only [stepRow,← corner,Bool.false_eq_true,if_false,add_zero,if_neg hc] using step) (by
    intro j
    change sideRow w (cyclicNext j).val=_
    rw [succ]
    exact beq_iff_eq.mp (Bool.and_eq_true_iff.mp (List.all_eq_true.mp rows.2 j.val (List.mem_range.mpr j.isLt))).2)
  let inc (k : Nat) (c : Fin 3) := TargetSimpleSquare.corners (shift+(k : Fin 4))∈U c
  apply colorable_of_arcs w (List.all_eq_true.mp square_arcs w mem) (totalOwner pos own)
    (total_switch checks own (fun j => ((read j).2.2.2.1).trans (by rw [← label]))) inc
  · intro t p k hk
    obtain ⟨⟨bound,atK⟩,side⟩ := (Bool.and_eq_true_iff.mp (List.all_eq_true.mp data.2 _ hk)).imp_left Bool.and_eq_true_iff.mp
    let j : Fin (letters w).length := ⟨k,of_decide_eq_true bound⟩
    have L := (label j).trans (beq_iff_eq.mp atK)
    obtain ⟨corner,portEq⟩ := Prod.mk.inj L
    have loc : pt j=TargetSimpleSquare.corners (shift+(t : Fin 4)) :=
      ((read j).2.2.2.2.2.2.1 (of_decide_eq_true corner)).trans (by
        rw [align]
        exact congrArg (fun g : Fin 4 => TargetSimpleSquare.corners (shift+g)) (beq_iff_eq.mp side))
    have first : totalOwner pos own k=own j := dif_pos j.isLt
    have bound' : hop w k<(letters w).length := by rw [← succ j]; exact (cyclicNext j).isLt
    have nxt : totalOwner pos own (hop w k)=own (cyclicNext j) := by
      simp only [totalOwner,dif_pos bound']; congr 1; exact Fin.ext (succ j).symm
    unfold inc
    rw [← loc,first,nxt]
    exact ⟨(read j).2.1,(read j).2.2.1,fun h => (read j).2.2.2.2.1 (portEq.trans h)⟩
  · intro c
    have diag := TargetDiagonalClosure.common_pieces_no_diagonal (by decide) P f (fun k => (hp k).1.isClosed) ct cs c
    exact rotated_diagonals (U c) shift diag.1 diag.2

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.actual_square_colorable
