import PolygonDissection.ExteriorBoundaryDiagram
import PolygonDissection.ExteriorBaseWeights
import PolygonDissection.ExteriorZeroProfile
import PolygonDissection.ExteriorRunAssembly
import PolygonDissection.ExteriorTableReadout

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellKernelCount CellKernelMarking CellKernelOrders CellKernelWord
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
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)


abbrev TOutside := Outside t triangleCorners (fun d h => (triangle_stop_iff t d h).mp)
abbrev SOutside := Outside s squareCorners (fun d h => (square_stop_iff s d h).mp)

def outsideLeaf : TOutside t ⊕ SOutside f s → LeafPairTransport.Leaf (I T S) :=
  Sum.elim (fun e => leftLeaf f t s ⟨e.val,e.property.1⟩)
    (fun e => rightLeaf f t s ⟨e.val,e.property.1⟩)

/-- A single actual vertex embedding and boundary leaf inventory, before
inserting the internal runs. Both literal lists of stop names label
precisely the actual passes, for this same assembly. -/
theorem actual_base_assembly
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    :
    let ft := Nat.card (Pass t triangleCorners)
    let fs := Nat.card (Pass s squareCorners)
    ∃ (i : Fin triangleWords.size) (j : Fin squareWords.size),
      (i.val,j.val,ft,fs)∈recorded (ft+fs) ∧
      ∃ A : Assembly f t s (base (i.val,j.val,ft,fs)).1 _ (outsideLeaf f t s),
        (∃ ord : Fin ft ≃ Pass t triangleCorners, ∀ k, ∃ n,
          n.val=(letters triangleWords[i]).length+k.val ∧ (A.placed.name n).val=(false,t.data.start (ord k).val.val)) ∧
        (∃ ord : Fin fs ≃ Pass s squareCorners, ∀ k, ∃ n,
          n.val=(diskVertices false triangleWords[i] ft).length+((letters squareWords[j]).length+k.val) ∧
          (A.placed.name n).val=(true,s.data.start (ord k).val.val)) := by
  letI (p : Plane) : Fintype (CellAngularFiber.Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (CellAngularFiber.Fiber s.data p) := Fintype.ofFinite _
  obtain ⟨at',hat'⟩ := triangle_keep_hits t none
  obtain ⟨as',has'⟩ := square_keep_hits s none
  let a : Retained t.data (keep t.data triangleCorners) := ⟨⟨none,at'⟩,hat'⟩
  let b : Retained s.data (keep s.data squareCorners) := ⟨⟨none,as'⟩,has'⟩
  obtain ⟨i,j,rotT,rotS,_,_,mem⟩ := actual_profile f t s hp ct cs dt ds a rfl b rfl
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) :=
    ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero
      (fun x y => by simpa using (f i).preserves x y) (hp i)
  obtain ⟨et,lt,stepT⟩ := boundary_names t triangleCorners (triangle_keep_hits t) a rfl _ rotT
  obtain ⟨clT,rgT,_,djT⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  have attrT (x : Pass t triangleCorners) := (t.mem_interiorBranches _).mp
    (t.nonstop_in_inner _ 4 (by decide) clT rgT djT
      (fun p h => triangle_budget t hp ct dt p h) (triangle_exterior_sector t)
      (fun p h => (triangle_corner_raw t p h).2) x.val x.property)
  obtain ⟨nt,endT⟩ := all_boundary_names t triangleCorners (fun d h => (triangle_stop_iff t d h).mp)
    (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt (fun x => (attrT x).2) (fun x => (attrT x).1)
    (fun d ho hk => LeafBoundaryRawReadout.keep_of_augmented_exterior t.data triangleCorners 4 (by decide)
      t.vertices t.size t.distinct t.boundary t.intersections t.exactParams t.vertex_mem d ho
      (triangle_budget t hp ct dt _ (t.start_mem_vertices d)) hk) (triangle_keep_hits t) et stepT
  obtain ⟨es,ls,stepS⟩ := boundary_names s squareCorners (square_keep_hits s) b rfl _ rotS
  obtain ⟨clS,rgS,_,djS⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  have attrS (x : Pass s squareCorners) := (s.mem_interiorBranches _).mp
    (s.nonstop_in_inner _ 3 (by decide) clS rgS djS
      (fun p h => square_budget s hq cs ds p h) (square_exterior_sector s)
      (fun p h => (square_corner_raw s p h).2) x.val x.property)
  obtain ⟨ns,endS⟩ := all_boundary_names s squareCorners (fun d h => (square_stop_iff s d h).mp)
    TargetSimpleSquare.simple_unit_square hq cs ds (fun x => (attrS x).2) (fun x => (attrS x).1)
    (fun d ho hk => LeafBoundaryRawReadout.keep_of_augmented_exterior s.data squareCorners 3 (by decide)
      s.vertices s.size s.distinct s.boundary s.intersections s.exactParams s.vertex_mem d ho
      (square_budget s hq cs ds _ (s.start_mem_vertices d)) hk) (square_keep_hits s) es stepS
  obtain ⟨e,hw,disk,locT,locS,flatT,flatS⟩ := actual_base_weights f t s hp ct cs dt ds a rfl b rfl i j rotT rotS et es lt ls
  let ft := Nat.card (Pass t triangleCorners)
  let fs := Nat.card (Pass s squareCorners)
  let m := (base (i.val,j.val,ft,fs)).1
  let off := (diskVertices false triangleWords[i] ft).length
  have literal : m.leaves=diskLeaves false triangleWords[i] 0 ++ diskLeaves true squareWords[j] off := by
    simpa only [getElem!_pos triangleWords i.val i.isLt,getElem!_pos squareWords j.val j.isLt]
      using base_leaves i.val j.val ft fs
  let placed : PlacedSites (realSite f t s) m.vertices := PlacedSites.ofWeights e hw disk
  refine ⟨i,j,mem,⟨placed,?_,?_⟩,flatT,flatS⟩
  · intro pt read
    have tb (k : Fin (letters triangleWords[i]).length) : 0+k.val < m.vertices.size := by
      obtain ⟨p,idx,_⟩ := locT k
      rw [Nat.zero_add,← idx]; exact p.isLt
    have sb (k : Fin (letters squareWords[j]).length) : off+k.val < m.vertices.size := by
      obtain ⟨p,idx,_⟩ := locS k
      rw [← idx]; exact p.isLt
    have tr (k : Fin (letters triangleWords[i]).length) : (pt (0+k.val)).val=(false,t.data.start (et k).val.val) := by
      obtain ⟨p,idx,h⟩ := locT k
      rw [Nat.zero_add,← idx,read]; exact h
    have sr (k : Fin (letters squareWords[j]).length) : (pt (off+k.val)).val=(true,s.data.start (es k).val.val) := by
      obtain ⟨p,idx,h⟩ := locS k
      change p.val=off+k.val at idx
      rw [← idx,read]; exact h
    let trows := LeafList.outside f t s (real:=fun e : TOutside t => leftLeaf f t s ⟨e.val,e.property.1⟩) pt m.vertices.size false _ 0 nt tb (by
      intro k hand; apply Subtype.ext
      cases hand with
      | false => exact (tr k).trans (congrArg (fun x : Plane => (false,x)) (endT k).1.symm)
      | true => exact (tr _).trans (congrArg (fun x : Plane => (false,x)) (endT k).2.symm))
    let srows := LeafList.outside f t s (real:=fun e : SOutside f s => rightLeaf f t s ⟨e.val,e.property.1⟩) pt m.vertices.size true _ off ns sb (by
      intro k hand; apply Subtype.ext
      cases hand with
      | false => exact (sr k).trans (congrArg (fun x : Plane => (true,x)) (endS k).1.symm)
      | true => exact (sr _).trans (congrArg (fun x : Plane => (true,x)) (endS k).2.symm))
    have tab := LeafList.concatenate f t s trows srows
    exact ⟨literal.symm ▸ tab⟩
  · intro pt read
    apply base_rows literal rfl
    · apply literal_outside (triangle_outside_rows t _ (triangle_row_syntax i) (triangle_linear_tips i) et lt stepT)
      intro k
      obtain ⟨p,idx,h⟩ := locT k
      rw [Nat.zero_add,←idx,read]; exact h
    · apply literal_outside (square_outside_rows s _ (square_row_syntax j) es ls stepS)
      intro k
      obtain ⟨p,idx,h⟩ := locS k
      change p.val=off+k.val at idx
      rw [←idx,read]; exact h
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.actual_base_assembly
