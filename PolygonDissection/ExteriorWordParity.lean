import PolygonDissection.ExteriorRealSquare
import PolygonDissection.ExteriorRealTriangle
import PolygonDissection.LeafBoundaryRawReadout
import PolygonDissection.LeafSingleFlatLine
import PolygonDissection.LeafProjectedTargetStops

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelOrders CellBoundaryTrueReadout
open CellOwnerWitness CellKernelWord CellAngularFiber LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafAffineLineParity LeafProjectedArea
noncomputable section
open scoped Classical

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane}
private theorem constant_boundary (w : Raw Q) (C : Finset Plane)
    (outside : ∀ d : Occurrence w.n w.s, d.1=none →
      augmented w.data C (w.data.start d) → keep w.data C (w.data.start d)) :
    boundary w C (fun _ => 1) =
      ((faceSet w.data (keep w.data C) none).card : ZMod 2) + (Nat.card (Pass w C) : ZMod 2) := by
  classical
  let H := Ends w C
  let O := {d : H // d.val.1=none}
  let e : O ≃ ↥(faceSet w.data (keep w.data C) none) := {
    toFun := fun d =>
      ⟨⟨d.val.val,outside _ d.property d.val.property⟩,(mem_faceSet ..).mpr d.property⟩
    invFun := fun d => ⟨⟨d.val.val,Or.inl d.val.property⟩,(mem_faceSet w.data (keep w.data C) none d.val).mp d.property⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }
  have masks (p : H → Prop) [DecidablePred p] :
      (∑ d : H, if p d then (1:ZMod 2) else 0) = (Nat.card {d // p d} : ZMod 2) := by
    rw [← Finset.sum_filter]
    simp [Nat.card_eq_fintype_card,Fintype.card_subtype]
  have eq := Nat.card_congr e
  simp only [Nat.card_eq_fintype_card,Fintype.card_coe] at eq
  unfold boundary
  calc
    _ = ∑ a : H, ((if a.val.1=none then (1 : ZMod 2) else 0) +
        (if stop w.data (augmented w.data C) a=false then 1 else 0)) := by
      apply Finset.sum_congr rfl
      intro a _
      by_cases ho : a.val.1=none <;> by_cases ht : trueCorner (Q a.val.1) (w.data.start a.val) <;>
        simp [ho,ht,stop]
    _ = _ := by
      rw [Finset.sum_add_distrib,masks,masks]
      change (Nat.card O : ZMod 2) + _ = _
      rw [Nat.card_congr e,Nat.card_eq_fintype_card,Fintype.card_coe]

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

/-- Pass-corrected exterior parity follows from the original piece
isometries. No leaf names, pairing enumeration or run bounds enter. -/
theorem actual_word_parity
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i))
      (interior ((f j).toEquiv '' P j)))) :
    ((faceSet t.data (keep t.data triangleCorners) none).card + Nat.card (Pass t triangleCorners))%2 =
    ((faceSet s.data (keep s.data squareCorners) none).card + Nat.card (Pass s squareCorners))%2 := by
  classical
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (Fiber s.data p) := Fintype.ofFinite _
  have placed (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) :=
    ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero
      (fun x y => by simpa using (f i).preserves x y) (hp i)
  have ht := constant_boundary t triangleCorners fun d ho hk =>
    LeafBoundaryRawReadout.keep_of_augmented_exterior t.data triangleCorners 4 (by decide)
      t.vertices t.size t.distinct t.boundary t.intersections t.exactParams t.vertex_mem
      d ho (triangle_budget t hp ct dt _ (t.start_mem_vertices d)) hk
  have hs := constant_boundary s squareCorners fun d ho hk =>
    LeafBoundaryRawReadout.keep_of_augmented_exterior s.data squareCorners 3 (by decide)
      s.vertices s.size s.distinct s.boundary s.intersections s.exactParams s.vertex_mem
      d ho (square_budget s placed cs ds _ (s.start_mem_vertices d)) hk
  have sides := total_congr t s f (fun _ => rfl) (fun _ => 1) (fun _ => 1) (fun _ _ => rfl)
  rw [count_boundary t triangleCorners (fun d h => (triangle_stop_iff t d h).mp),
      count_boundary s squareCorners (fun d h => (square_stop_iff s d h).mp),ht,hs] at sides
  apply (ZMod.natCast_eq_natCast_iff' ..).mp
  simpa only [Nat.cast_add] using sides

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.actual_word_parity
