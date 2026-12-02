import PolygonDissection.ExteriorBranchProfile
import PolygonDissection.ExteriorComponentCorners

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelMarking CellKernelIntervals CellKernelWord LeafActualVD LeafRealPieces
open CellAngularFiber LeafAngleDemand LeafRealAngleFiber LeafRawVDProfile LeafSingleFlatLine
open scoped Classical
noncomputable section
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
variable (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
variable (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
variable (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
variable (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))

set_option maxHeartbeats 1200000
set_option linter.constructorNameAsVariable false
include hp ct cs dt ds

/-- An actual dissection supplies the branching condition in its recorded
profile. The branching component is selected on the actual placements. -/
theorem actual_branch_count (a : Retained t.data (keep t.data triangleCorners)) (ha : a.val.1=none)
    (b : Retained s.data (keep s.data squareCorners)) (hb : b.val.1=none)
    (l n : Word)
    (wt : List.IsRotated (word t.data triangleCorners t.vertices (triangle_keep_hits t) a ha t.start_mem_vertices) (letters l))
    (ws : List.IsRotated (word s.data squareCorners s.vertices (square_keep_hits s) b hb s.start_mem_vertices) (letters n)) :
    0<branchCount l n (Nat.card (Pass t triangleCorners)) (Nat.card (Pass s squareCorners)) := by
  classical
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (Fiber s.data p) := Fintype.ofFinite _
  letI : Fintype (RealCorner (Q:=withExterior (triangle unitAreaSide) P)) :=
    Fintype.ofInjective (raw t.data t.cornerEquivalence) (raw_injective t.data t.cornerEquivalence)
  letI : Fintype (RealCorner (Q:=withExterior (square 1) (fun i => (f i).toEquiv '' P i))) :=
    Fintype.ofInjective (raw s.data s.cornerEquivalence) (raw_injective s.data s.cornerEquivalence)
  letI : Fintype (Edge T S f) := Fintype.ofFinite _
  letI : Fintype (V T S) := Fintype.ofFinite _
  obtain ⟨tip,atCorner⟩ := Finset.card_pos.mp (show 0<triangleCorners.card by rw [triangleCorners_card]; decide)
  have one := (triangle_corner_profile t hp ct dt f cs tip atCorner).2
  have mem := (tagged_iff t s false tip).mpr ((t.sector_present tip).mp (Finset.card_pos.mp (by omega)))
  obtain ⟨z,three⟩ := branch_at_tip f t s hp ct cs dt ds ⟨(false,tip),mem⟩ rfl atCorner
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro x y; rw [one_mul]; exact (f i).preserves x y
  obtain ⟨tc,tr,_,td⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,sd⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  obtain ⟨ft,fs⟩ := LeafActualPassCount.actual_counts f t s hp ct cs dt ds
  unfold branchCount
  cases side : z.val.val.1
  · have d := LeafActualAngleBridge.degree_T (R:=withExterior (square 1) (fun i => (f i).toEquiv '' P i)) t.data t.cornerEquivalence t.corner_coordinates
      f (fun _ => rfl) T S t.piece_start z.val side
    have actual : 3≤(trueSectors t.data z.val.val.2).card :=
      three.trans (le_of_eq (by convert d using 2))
    have hm := z.val.property
    change (z.val.val.1,z.val.val.2) ∈ V T S at hm
    rw [side] at hm
    have hv := point_mem_of_true t _ ((tagged_iff t s false _).mp hm)
    obtain more|⟨v,hv,ev⟩ := branch_filter_of_point t triangleCorners (triangle_keep_hits t) a ha l wt
      (triangle_corner_raw t) _ ft tc tr td ⟨z.val.val.2,hv⟩ actual
    · omega
    · have : 0<(sites l++sites n).countP (fun x => x.2==2) := List.countP_pos_iff.mpr
        ⟨v,List.mem_append_left (sites n) hv,beq_iff_eq.mpr ev⟩
      omega
  · have d := LeafActualAngleBridge.degree_S (Q:=withExterior (triangle unitAreaSide) P) s.data s.cornerEquivalence s.corner_coordinates
      f (fun _ => rfl) T S t.piece_start z.val side
    have actual : 3≤(trueSectors s.data z.val.val.2).card :=
      three.trans (le_of_eq (by convert d using 2))
    have hm := z.val.property
    change (z.val.val.1,z.val.val.2) ∈ V T S at hm
    rw [side] at hm
    have hv := point_mem_of_true s _ ((tagged_iff t s true _).mp hm)
    obtain more|⟨v,hv,ev⟩ := branch_filter_of_point s squareCorners (square_keep_hits s) b hb n ws
      (square_corner_raw s) _ fs sc sr sd ⟨z.val.val.2,hv⟩ actual
    · omega
    · have : 0<(sites l++sites n).countP (fun x => x.2==2) := List.countP_pos_iff.mpr
        ⟨v,List.mem_append_right (sites l) hv,beq_iff_eq.mpr ev⟩
      omega
end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.actual_branch_count
