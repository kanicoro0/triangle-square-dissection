import PolygonDissection.ExteriorSquareLetters
import PolygonDissection.SquareSideTransition
import PolygonDissection.LeafBoundaryBranchCount
import PolygonDissection.CellKernelWord

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelWord CellKernelOrders
open CellOwnerWitness CellKernelFaces CellAngularFiber LeafSharedRawSurplus SharedFrameLayout
noncomputable section
open scoped Classical
set_option maxRecDepth 12000

variable {P : Fin 3 → Set Plane} {f : Fin 3 → RigidMotion}
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "D" => s.data
local notation "R" => keep D squareCorners

private theorem port_spec (p : ↥s.vertices)
    (h : role s squareCorners p=.port ∨ role s squareCorners p=.doublePort) :
    onExterior D p.val ∧ p.val∉squareCorners ∧ 0<ports D p.val := by
  classical
  by_cases he : onExterior D p.val
  · by_cases hc : p.val∈squareCorners
    · rcases hp : ports D p.val with _|_|k <;> simp [role,he,hc,hp,outerRole] at h
    · refine ⟨he,hc,?_⟩
      by_contra! z
      simp [role,he,hc,Nat.eq_zero_of_le_zero z,outerRole] at h
  · simp only [role,if_neg he,innerType] at h
    split_ifs at h <;> cases h with
    | inl h => cases h
    | inr h => cases h

private theorem positive_count (w : List Letter) :
    w.countP (fun x => 0<x.2)=(w.map fun x => if 0<x.2 then 1 else 0).sum := by
  induction w with
  | nil => rfl
  | cons x w ih => simp [List.countP_cons,ih]; split_ifs <;> omega

theorem actual_square_word
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i))
      (interior ((f j).toEquiv '' P j))))
    (a : Retained D R) (ha : a.val.1=none) :
    let w := word D squareCorners s.vertices (square_keep_hits s) a ha s.start_mem_vertices
    ∃ i : Fin squareWords.size, List.IsRotated w (letters squareWords[i]) := by
  classical
  let w := word D squareCorners s.vertices (square_keep_hits s) a ha s.start_mem_vertices
  let e := wordOrder D squareCorners s.vertices (square_keep_hits s) a ha s.start_mem_vertices
  have transition := SquareSixtyBudget.square_transition_of_placements (s:=s) hp ct cs ds
  have existsPort : ∃ p, role s squareCorners p=.port ∨ role s squareCorners p=.doublePort := by
    apply Classical.byContradiction
    intro no
    have zero (j : Role) (hj : j=.port ∨ j=.doublePort) : count (role s squareCorners) j=0 := by
      letI : IsEmpty {p // role s squareCorners p=j} := ⟨fun p => no ⟨p.val,hj.imp (p.property.trans ·) (p.property.trans ·)⟩⟩
      exact Nat.card_of_isEmpty
    have := zero _ (Or.inl rfl)
    have := zero _ (Or.inr rfl)
    omega
  obtain ⟨p,hp'⟩ := existsPort
  obtain ⟨ex,hc,positive⟩ := port_spec s p hp'
  have pm := (s.mem_exteriorBranches p).mpr ⟨ex,positive⟩
  let place (v : ↥s.vertices) (hv : v∈s.exteriorBranches) : OuterPoint D squareCorners s.vertices := by
    refine ⟨v,((s.mem_exteriorBranches v).mp hv).1,Or.inr ?_⟩
    obtain ⟨⟨d,loc,owner⟩,pos⟩ := (s.mem_exteriorBranches v).mp hv
    have deg := exterior_ports D v.val d loc owner
    omega
  have place_val (v) (hv) : (place v hv).val=v := rfl
  have two := LeafBoundaryBranchCount.two s (by
    rw [← s.sum_exteriorBranches]
    exact lt_of_lt_of_le positive (Finset.single_le_sum (f:=fun v : ↥s.vertices => ports D v.val) (fun _ _ => Nat.zero_le _) pm))
  apply square_letter_cover
  · exact word_alphabet _ _ _ _ _ _ _ (by simp)
  · exact (word_corners _ _ _ _ _ _ _ (square_corner_raw s)).trans squareCorners_card
  · rw [word_branches]
    have := s.kernel_count (by simp)
    omega
  · rw [positive_count,word,List.map_ofFn,List.sum_ofFn]
    change 2 ≤ ∑ j, if 0<ports D (e j).val.val then 1 else 0
    rw [← Finset.card_filter]
    obtain ⟨u,hu,v,hv,ne⟩ := Finset.one_lt_card.mp two
    apply Finset.one_lt_card.mpr
    refine ⟨e.symm (place u hu),?_,e.symm (place v hv),?_,?_⟩
    · simpa [place_val] using ((s.mem_exteriorBranches u).mp hu).2
    · simpa [place_val] using ((s.mem_exteriorBranches v).mp hv).2
    · exact fun eq => ne (congrArg Subtype.val (e.symm.injective eq))
  · refine ⟨ports D p.val,List.mem_ofFn.mpr ⟨e.symm (place p pm),?_⟩⟩
    change (decide ((e _).val.val∈squareCorners),ports D (e _).val.val)=_
    simp [place_val,hc]

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.actual_square_word
