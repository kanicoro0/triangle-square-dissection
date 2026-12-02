import PolygonDissection.ExteriorConvexInventory
import PolygonDissection.ExteriorZeroProfile

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelOrders CellKernelWord
open CellOwnerWitness LeafSharedRawSurplus SharedFrameLayout LeafSingleFlatLine
open Role
open scoped Classical BigOperators
set_option maxRecDepth 12000
noncomputable section

private theorem letter_ports (w : Word) : ((letters w).map Prod.snd).sum=(w.map Side.cost).sum := by
  induction w with
  | nil => rfl
  | cons s t ih => simp [letters,Side.cost,Function.comp_def] at ih ⊢; omega

private def outerCount : Role → ℤ
  | sole | split | triple | port | doublePort => 1
  | _ => 0

private theorem outer_count {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane)
    (p : ↥w.vertices) :
    outerCount (role w C p) = if onExterior w.data p.val ∧ keep w.data C p.val then 1 else 0 := by
  by_cases e : onExterior w.data p.val
  · obtain ⟨d,loc,own⟩ := e
    have portEq := exterior_ports w.data p.val d loc own
    have ex : onExterior w.data p.val := ⟨d,loc,own⟩
    simp only [role,if_pos ex,ex,true_and,keep]
    by_cases atC : p.val∈C
    · rcases h : ports w.data p.val with _|_|k <;> simp [atC,outerRole,outerCount,h]
    · by_cases hi : 3≤degree w.data p.val
      · have pos : 0<ports w.data p.val := by omega
        rcases h : ports w.data p.val with _|_|k <;> simp [atC,outerRole,outerCount,h,hi] <;> omega
      · have z : ports w.data p.val=0 := by omega
        simp [atC,outerRole,outerCount,hi,z]
  · simp only [role,if_neg e,e,false_and,if_false]
    split
    · unfold innerType; split <;> first | rfl | (split <;> rfl)
    · rfl

variable {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane)
variable (hits : ∀ i, ∃ d : CellFaceOrder.FaceCell (w.s i), keep w.data C (w.data.start ⟨i,d⟩))
variable (a : Retained w.data (keep w.data C)) (ha : a.val.1=none)

private theorem outer_total :
    (∑ p : ↥w.vertices, outerCount (role w C p)) =
      ((word w.data C w.vertices hits a ha w.start_mem_vertices).length:ℤ) := by
  simp_rw [outer_count]
  rw [word_length]
  have h := Fintype.card_congr (wordOrder w.data C w.vertices hits a ha w.start_mem_vertices)
  rw [Fintype.card_fin] at h
  rw [h,Fintype.card_subtype]
  rw [Finset.card_filter,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro p _; split <;> simp_all only [if_true,if_false,Nat.cast_one,Nat.cast_zero]

/-- Read the interior branch count, attainable reflex count and signed
convexity inventory directly from the rotated target word. -/
theorem charge_of_word (l : Word)
    (rot : List.IsRotated (word w.data C w.vertices hits a ha w.start_mem_vertices) (letters l))
    (corners : ∀ p∈C,p∈w.vertices ∧ onExterior w.data p)
    (ft : Nat) (passEq : ft=count (role w C) flat) :
    qCount l = CellKernelCount.qCount w.data w.vertices ∧ ft≤qCount l ∧
      count (role w C) reflex≤qCount l-ft ∧
      chargeValue l ft (count (role w C) reflex) + 4 = ∑ p, convexity (role w C p) := by
  obtain ⟨ports,inner,_,_⟩ := counts w C corners
  have exterior := outer_total w C hits a ha
  have sum := rot.perm.map Prod.snd |>.sum_eq
  rw [word_branches,letter_ports] at sum
  have len := rot.perm.length_eq
  have letterLen : (letters l).length=cornerCount l := by
    unfold letters cornerCount sites
    simp only [List.length_flatMap,List.map_map,Function.comp_def,List.length_cons,List.length_map]
    simpa only [List.map_map,Function.comp_def] using congrArg
      (fun xs : List Side => (xs.map (fun a => a.interior.length+1)).sum) (List.zipIdx_map_fst 0 l).symm
  rw [len,letterLen,weighted] at exterior
  have kernel := w.kernel_count (by simp)
  have cnt : qCount l=CellKernelCount.qCount w.data w.vertices := by unfold qCount; omega
  refine ⟨cnt,by omega,by omega,?_⟩
  rw [weighted]
  simp only [outerCount,Int.mul_one,Int.mul_zero,Int.zero_add,Int.add_zero] at exterior
  simp [chargeValue,convexity,cnt]
  omega

private theorem triangle_colors : triangleWords.toList.all (colorable true)=true := by decide +kernel

/-- After reading the two cyclic words, the actual pass and reflex
counts discharge the entire count, parity and charge part of the
indexed profile test. Only the square owner and two-pass branch
filters are requested here. -/
theorem profile_of_colors_branch {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (a : Retained t.data (keep t.data triangleCorners)) (ha : a.val.1=none)
    (b : Retained s.data (keep s.data squareCorners)) (hb : b.val.1=none)
    (i : Fin triangleWords.size) (j : Fin squareWords.size)
    (wt : List.IsRotated (word t.data triangleCorners t.vertices (triangle_keep_hits t) a ha t.start_mem_vertices)
      (letters triangleWords[i]))
    (ws : List.IsRotated (word s.data squareCorners s.vertices (square_keep_hits s) b hb s.start_mem_vertices)
      (letters squareWords[j])) :
    let ft := Nat.card (Pass t triangleCorners)
    let fs := Nat.card (Pass s squareCorners)
    (0<ft+fs → colorable false squareWords[j]=true) →
    (ft+fs=2 → 0<branchCount triangleWords[i] squareWords[j] ft fs) →
      (i.val,j.val,ft,fs)∈recorded (ft+fs) := by
  dsimp only
  intro colors branch
  obtain ⟨tf,sf⟩ := LeafActualPassCount.actual_counts f t s hp ct cs dt ds
  obtain ⟨_,tcap,tr,tc⟩ := charge_of_word t triangleCorners (triangle_keep_hits t) a ha _ wt (triangle_corner_raw t) _ tf
  obtain ⟨_,scap,sr,sc⟩ := charge_of_word s squareCorners (square_keep_hits s) b hb _ ws (square_corner_raw s) _ sf
  have eq := actual_convex_inventory f t s hp ct cs dt ds
  have equal := charge_test _ _ tr sr (add_right_cancel (tc.trans (eq.trans sc.symm)))
  have limit := LeafTwoPassBound.actual_bound f t s hp ct cs dt ds
  rw [Nat.card_sum] at limit
  apply recorded_cover i j _ _ limit
  have parity := actual_word_parity f t s hp ct cs dt ds
  have length {z : Word} : (letters z).length=cornerCount z := by
    unfold letters cornerCount sites
    simp only [List.length_flatMap,List.map_map,Function.comp_def,List.length_cons,List.length_map]
    simpa only [List.map_map,Function.comp_def] using congrArg
      (fun xs : List Side => (xs.map (fun a => a.interior.length+1)).sum) (List.zipIdx_map_fst 0 z).symm
  have tl := wt.perm.length_eq
  have sl := ws.perm.length_eq
  rw [word_length,length] at tl sl
  rw [tl,sl] at parity
  have tcolor := List.all_eq_true.mp triangle_colors triangleWords[i] (Array.mem_toList_iff.mpr (Array.getElem_mem ..))
  unfold compatible
  simp only [Bool.and_eq_true,decide_eq_true_eq,Bool.or_eq_true,bne_iff_ne]
  refine ⟨⟨⟨tcap,scap⟩,?_⟩,?_⟩
  · split_ifs with zero
    · apply beq_iff_eq.mpr; omega
    · exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨tcolor,colors (by omega)⟩,equal⟩
  · by_cases two : Nat.card (Pass t triangleCorners)+Nat.card (Pass s squareCorners)=2
    · exact Or.inr (branch two)
    · exact Or.inl two

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.charge_of_word

#print axioms PolygonDissection.ExteriorPortWords.profile_of_colors_branch
