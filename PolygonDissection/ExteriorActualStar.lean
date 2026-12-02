import PolygonDissection.ExteriorInventoryUnion
import PolygonDissection.ExteriorBaseAssembly
import PolygonDissection.ExteriorStarSlots
import PolygonDissection.ExteriorBaseWeights
import PolygonDissection.ExteriorZeroProfile
import PolygonDissection.ExteriorRunAssembly
import PolygonDissection.ExteriorTableReadout

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellKernelCount CellKernelMarking CellKernelOrders CellKernelWord CellBoundaryChain
open LeafProjectedArea LeafSingleFlatLine LeafRealPieces LeafActualVD LeafRawDemand LeafActualPairing
open LeafGeometricPairing LeafPairTransport ExteriorChordWinding ExteriorZeroLeaves
open scoped Classical
noncomputable section
set_option maxHeartbeats 950000
set_option maxRecDepth 12000

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S



local notation "L" => LeafPairTransport.Leaf (I T S)
abbrev triCover : Covers t triangleCorners := fun d h => (triangle_stop_iff t d h).mp
abbrev sqCover : Covers s squareCorners := fun d h => (square_stop_iff s d h).mp

structure ActualStar (center : Bool × Plane) where
  x : V
  y : V
  z : V
  mid : y.val=center
  dx : x.val.1=y.val.1
  dz : z.val.1=y.val.1
  distinct : x.val.2≠y.val.2
  forward : Forward x.val.2 y.val.2 z.val.2
  arms : Fin 3 → L
  ends : ∀ j, (vertex T S ((arms j).val,false),vertex T S ((arms j).val,true))= ![(x,z),(y,x),(z,y)] j

theorem ActualStar.degrees {center} (a : ActualStar f t s center) :
    2 ≤ (realSite f t s a.x).degree ∧ 2 ≤ (realSite f t s a.z).degree := by
  apply star_degrees T S f (fun _ => rfl) (a.arms 0).val (a.arms 1).val (a.arms 2).val a.x a.y a.z
  · exact congrArg Prod.fst (a.ends 0)
  · exact congrArg Prod.snd (a.ends 0)
  · exact congrArg Prod.fst (a.ends 1)
  · exact congrArg Prod.snd (a.ends 1)
  · exact congrArg Prod.fst (a.ends 2)
  · exact congrArg Prod.snd (a.ends 2)
  · exact a.forward

/-- The single mismatch star on the triangle with its exact occurrences. -/
theorem triangle_star
    (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=triangle unitAreaSide)
    (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (pass : Pass t triangleCorners) (only : ∀ g : Pass t triangleCorners, g=pass) :
    ∃ a : ActualStar f t s (false,t.data.start pass.val.val),
      ∃ eqv : Fin 3 ≃ Internal t triangleCorners (triCover t), ∀ j,
        a.arms j=leftLeaf f t s ⟨(eqv j).val,(eqv j).property.1⟩ := by
  letI (p : Plane) : Fintype (CellAngularFiber.Fiber t.data p) := Fintype.ofFinite _
  obtain ⟨cl,rg,_,dj⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp cover dis
  have attr (x : Pass t triangleCorners) := (t.mem_interiorBranches _).mp
    (t.nonstop_in_inner _ 4 (by decide) cl rg dj (fun p h => triangle_budget t hp cover dis p h)
      (triangle_exterior_sector t) (fun p h => (triangle_corner_raw t p h).2) x.val x.property)
  obtain ⟨eqv,edge⟩ := one_run t triangleCorners (triCover t) (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp cover dis (fun a => (attr a).2) pass only (attr pass).1
  let arm (j : Fin 3) := leftLeaf f t s ⟨(eqv j).val,(eqv j).property.1⟩
  let x := vertex T S ((arm 0).val,false)
  let y := vertex T S ((arm 1).val,false)
  let z := vertex T S ((arm 0).val,true)
  let D := t.data
  let K := augmented D triangleCorners
  let N := CellBoundaryTrueReadout.facePerm D K (augmentedHits t triangleCorners (triCover t)) (augmented_degree_two D triangleCorners)
  let u := passPoint t triangleCorners (N.symm pass.val)
  let v := passPoint t triangleCorners pass.val
  let w' := passPoint t triangleCorners (N pass.val)
  have e0 : ((T).p (eqv 0).val,(T).q (eqv 0).val)=(u,w') := edge 0
  have e1 : ((T).p (eqv 1).val,(T).q (eqv 1).val)=(v,u) := edge 1
  have e2 : ((T).p (eqv 2).val,(T).q (eqv 2).val)=(w',v) := edge 2
  have px : x.val.2=u := congrArg Prod.fst e0
  have py : y.val.2=v := congrArg Prod.fst e1
  have pz : z.val.2=w' := congrArg Prod.snd e0
  have diff : u≠v := by
    intro eq
    exact ((T).edge (eqv 1).val).1 ((congrArg Prod.fst e1).trans (eq.symm.trans (congrArg Prod.snd e1).symm))
  refine ⟨⟨x,y,z,Prod.ext rfl py,rfl,rfl,by rwa [px,py],?_,arm,?_⟩,eqv,fun _ => rfl⟩
  · rw [px,py,pz]; exact pass_forward t triangleCorners (triCover t) pass
  · intro j; fin_cases j
    · rfl
    · apply Prod.ext
      · rfl
      · exact Subtype.ext (Prod.ext rfl ((congrArg Prod.snd e1).trans px.symm))
    · apply Prod.ext
      · exact Subtype.ext (Prod.ext rfl ((congrArg Prod.fst e2).trans pz.symm))
      · exact Subtype.ext (Prod.ext rfl ((congrArg Prod.snd e2).trans py.symm))

/-- The single mismatch star on the square with its exact occurrences. -/
theorem square_star
    (hp : ∀ i, SimplePolygon ((f i).toEquiv '' P i))
    (cover : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dis : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (pass : Pass s squareCorners) (only : ∀ g : Pass s squareCorners, g=pass) :
    ∃ a : ActualStar f t s (true,s.data.start pass.val.val),
      ∃ eqv : Fin 3 ≃ Internal s squareCorners (sqCover f s), ∀ j,
        a.arms j=rightLeaf f t s ⟨(eqv j).val,(eqv j).property.1⟩ := by
  letI (p : Plane) : Fintype (CellAngularFiber.Fiber s.data p) := Fintype.ofFinite _
  obtain ⟨cl,rg,_,dj⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hp cover dis
  have attr (x : Pass s squareCorners) := (s.mem_interiorBranches _).mp
    (s.nonstop_in_inner _ 3 (by decide) cl rg dj (fun p h => square_budget s hp cover dis p h)
      (square_exterior_sector s) (fun p h => (square_corner_raw s p h).2) x.val x.property)
  obtain ⟨eqv,edge⟩ := one_run s squareCorners (sqCover f s) TargetSimpleSquare.simple_unit_square hp cover dis (fun a => (attr a).2) pass only (attr pass).1
  let arm (j : Fin 3) := rightLeaf f t s ⟨(eqv j).val,(eqv j).property.1⟩
  let x := vertex T S ((arm 0).val,false)
  let y := vertex T S ((arm 1).val,false)
  let z := vertex T S ((arm 0).val,true)
  let D := s.data
  let K := augmented D squareCorners
  let N := CellBoundaryTrueReadout.facePerm D K (augmentedHits s squareCorners (sqCover f s)) (augmented_degree_two D squareCorners)
  let u := passPoint s squareCorners (N.symm pass.val)
  let v := passPoint s squareCorners pass.val
  let w' := passPoint s squareCorners (N pass.val)
  have e0 : ((S).p (eqv 0).val,(S).q (eqv 0).val)=(u,w') := edge 0
  have e1 : ((S).p (eqv 1).val,(S).q (eqv 1).val)=(v,u) := edge 1
  have e2 : ((S).p (eqv 2).val,(S).q (eqv 2).val)=(w',v) := edge 2
  have px : x.val.2=u := congrArg Prod.fst e0
  have py : y.val.2=v := congrArg Prod.fst e1
  have pz : z.val.2=w' := congrArg Prod.snd e0
  have diff : u≠v := by
    intro eq
    exact ((S).edge (eqv 1).val).1 ((congrArg Prod.fst e1).trans (eq.symm.trans (congrArg Prod.snd e1).symm))
  refine ⟨⟨x,y,z,Prod.ext rfl py,rfl,rfl,by rwa [px,py],?_,arm,?_⟩,eqv,fun _ => rfl⟩
  · rw [px,py,pz]; exact pass_forward s squareCorners (sqCover f s) pass
  · intro j; fin_cases j
    · rfl
    · apply Prod.ext
      · rfl
      · exact Subtype.ext (Prod.ext rfl ((congrArg Prod.snd e1).trans px.symm))
    · apply Prod.ext
      · exact Subtype.ext (Prod.ext rfl ((congrArg Prod.fst e2).trans pz.symm))
      · exact Subtype.ext (Prod.ext rfl ((congrArg Prod.snd e2).trans py.symm))

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.triangle_star
#print axioms PolygonDissection.ExteriorPortWords.Search.square_star
