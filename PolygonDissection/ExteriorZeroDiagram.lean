import PolygonDissection.ExteriorBoundaryDiagram
import PolygonDissection.ExteriorBaseWeights
import PolygonDissection.ExteriorZeroProfile
import PolygonDissection.ExteriorNamedZeroEdges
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

private theorem outside_diagram (m : Model) (wt ws : Word) (off : Nat)
    (literal : m.leaves=diskLeaves false wt 0 ++ diskLeaves true ws off)
    (e : Fin m.vertices.size ↪ V) (fallback : V)
    (nt : Fin (letters wt).length ≃ {k // FreeEdge t k})
    (ns : Fin (letters ws).length ≃ {k // FreeEdge s k})
    (tpt : Fin (letters wt).length → Plane) (spt : Fin (letters ws).length → Plane)
    (locT : ∀ k, ∃ p, p.val=k.val ∧ (e p).val=(false,tpt k))
    (locS : ∀ k, ∃ p, p.val=off+k.val ∧ (e p).val=(true,spt k))
    (endT : ∀ k, (T).p (nt k).val=tpt k ∧ (T).q (nt k).val=tpt (cyclicNext k))
    (endS : ∀ k, (S).p (ns k).val=spt k ∧ (S).q (ns k).val=spt (cyclicNext k)) :
    ∃ D : EndpointDiagram f t s m, ∀ i : Fin m.vertices.size, D.point i=e i := by
  let pt (k : Nat) : V := if h : k < m.vertices.size then e ⟨k,h⟩ else fallback
  have read (k : Fin m.vertices.size) : pt k=e k := dif_pos k.isLt
  have tb (k : Fin (letters wt).length) : 0+k.val < m.vertices.size := by
    obtain ⟨p,idx,_⟩ := locT k
    rw [Nat.zero_add,← idx]; exact p.isLt
  have sb (k : Fin (letters ws).length) : off+k.val < m.vertices.size := by
    obtain ⟨p,idx,_⟩ := locS k
    rw [← idx]; exact p.isLt
  have tr (k : Fin (letters wt).length) : (pt (0+k.val)).val=(false,tpt k) := by
    obtain ⟨p,idx,h⟩ := locT k
    rw [Nat.zero_add,← idx,read,h]
  have sr (k : Fin (letters ws).length) : (pt (off+k.val)).val=(true,spt k) := by
    obtain ⟨p,idx,h⟩ := locS k
    change p.val=off+k.val at idx
    rw [← idx,read,h]
  let trows := LeafList.outside f t s (real:=leftLeaf f t s) pt m.vertices.size false _ 0 nt tb (by
    intro k hand; apply Subtype.ext
    cases hand with
    | false => exact (tr k).trans (congrArg (fun x : Plane => (false,x)) (endT k).1.symm)
    | true => exact (tr _).trans (congrArg (fun x : Plane => (false,x)) (endT k).2.symm))
  let srows := LeafList.outside f t s (real:=rightLeaf f t s) pt m.vertices.size true _ off ns sb (by
    intro k hand; apply Subtype.ext
    cases hand with
    | false => exact (sr k).trans (congrArg (fun x : Plane => (true,x)) (endS k).1.symm)
    | true => exact (sr _).trans (congrArg (fun x : Plane => (true,x)) (endS k).2.symm))
  have tab := LeafList.concatenate f t s trows srows
  let all : LeafList f t s pt m.vertices.size m.leaves _ _ := literal.symm ▸ tab
  let D := LeafList.diagram f t s (m:=m) (pt:=pt) (fun i j eq => e.injective ((read i).symm.trans (eq.trans (read j))))
    all (actualLeafUnion f t s).bijective
  exact ⟨D,read⟩

/-- No-pass endpoint diagram on the literal table selected by these two
placements. The two vertex charges and both ends of every directed leaf
use the same site names. -/
theorem zero_diagram_colored
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (zt : Nat.card (Pass t triangleCorners)=0) (zs : Nat.card (Pass s squareCorners)=0) :
    ∃ profile m, lookup 0 profile 0=some m ∧
      (recorded 0)[profile]?.any (fun p => colorable false squareWords[p.2.1]!)=true ∧ ∃ D : EndpointDiagram f t s m,
      WeightedVertexNames.Covers (fun i : Fin m.vertices.size => D.point i)
      (fun i => m.vertices[i.val]!.weight)
      (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) ∧
      TableRows m (fun k => (D.point k).val) := by
  obtain ⟨at',hat'⟩ := triangle_keep_hits t none
  obtain ⟨as',has'⟩ := square_keep_hits s none
  let a : Retained t.data (keep t.data triangleCorners) := ⟨⟨none,at'⟩,hat'⟩
  let b : Retained s.data (keep s.data squareCorners) := ⟨⟨none,as'⟩,has'⟩
  obtain ⟨i,j,rotT,rotS,mem⟩ := actual_zero_profile f t s hp ct cs dt ds zt zs a rfl b rfl
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) :=
    ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero
      (fun x y => by simpa using (f i).preserves x y) (hp i)
  obtain ⟨et,lt,stepT⟩ := boundary_names t triangleCorners (triangle_keep_hits t) a rfl _ rotT
  obtain ⟨nt,endT⟩ := zero_names_at t triangleCorners (triangle_keep_hits t) et stepT
    (fun d h => (triangle_stop_iff t d h).mp) zt (TargetSimpleTriangle.simple_triangle _ unit_side_pos)
    hp ct dt (fun d ho hk => LeafBoundaryRawReadout.keep_of_augmented_exterior t.data triangleCorners 4 (by decide)
      t.vertices t.size t.distinct t.boundary t.intersections t.exactParams t.vertex_mem d ho
      (triangle_budget t hp ct dt _ (t.start_mem_vertices d)) hk)
  obtain ⟨es,ls,stepS⟩ := boundary_names s squareCorners (square_keep_hits s) b rfl _ rotS
  obtain ⟨ns,endS⟩ := zero_names_at s squareCorners (square_keep_hits s) es stepS
    (fun d h => (square_stop_iff s d h).mp) zs TargetSimpleSquare.simple_unit_square
    hq cs ds (fun d ho hk => LeafBoundaryRawReadout.keep_of_augmented_exterior s.data squareCorners 3 (by decide)
      s.vertices s.size s.distinct s.boundary s.intersections s.exactParams s.vertex_mem d ho
      (square_budget s hq cs ds _ (s.start_mem_vertices d)) hk)
  obtain ⟨e,hw,_,locT,locS,_⟩ := actual_base_weights f t s hp ct cs dt ds a rfl b rfl i j rotT rotS et es lt ls
  let ft := Nat.card (Pass t triangleCorners)
  let fs := Nat.card (Pass s squareCorners)
  let m := (base (i.val,j.val,ft,fs)).1
  let off := (diskVertices false triangleWords[i] ft).length
  have literal : m.leaves=diskLeaves false triangleWords[i] 0 ++ diskLeaves true squareWords[j] off := by
    simpa only [getElem!_pos triangleWords i.val i.isLt,getElem!_pos squareWords j.val j.isLt]
      using base_leaves i.val j.val ft fs
  let k := et.symm ⟨a,(mem_faceSet ..).mpr rfl⟩
  obtain ⟨D,read⟩ := outside_diagram f t s m _ _ off literal e
    (vertex T S ((leftLeaf f t s (nt k)).val,false)) nt ns
    (fun z => t.data.start (et z).val.val) (fun z => s.data.start (es z).val.val) locT locS endT endS
  obtain ⟨profile,readProfile⟩ := List.getElem?_of_mem mem
  have lookup := zero_base_lookup_at readProfile
  have color := actual_square_colorable f s hp ct cs b rfl j rotS
  refine ⟨profile,m,by simpa only [m,ft,fs,zt,zs] using lookup,?_,D,?_,?_⟩
  · simpa only [readProfile,Option.any_some,getElem!_pos squareWords j.val j.isLt] using color
  · rw [show (fun i : Fin m.vertices.size => D.point i)=e from funext read]
    exact hw
  · let loc (k : Nat) := (D.point k).val
    apply base_rows literal rfl
    · apply literal_outside (triangle_outside_rows t _ (triangle_row_syntax i) (triangle_linear_tips i) et lt stepT)
      intro k
      obtain ⟨p,idx,h⟩ := locT k
      rw [Nat.zero_add,← idx,read,h]
    · apply literal_outside (square_outside_rows s _ (square_row_syntax j) es ls stepS)
      intro k
      obtain ⟨p,idx,h⟩ := locS k
      change p.val=off+k.val at idx
      rw [← idx,read,h]

theorem zero_diagram_rows
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (zt : Nat.card (Pass t triangleCorners)=0) (zs : Nat.card (Pass s squareCorners)=0) :
    ∃ profile m, lookup 0 profile 0=some m ∧ ∃ D : EndpointDiagram f t s m,
      WeightedVertexNames.Covers (fun i : Fin m.vertices.size => D.point i)
      (fun i => m.vertices[i.val]!.weight)
      (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) ∧
      TableRows m (fun k => (D.point k).val) := by
  obtain ⟨i,m,idx,_,D,w,row⟩ := zero_diagram_colored f t s hp ct cs dt ds zt zs
  exact ⟨i,m,idx,D,w,row⟩

/-- No-pass endpoint diagram on the literal table selected by these two
placements. The two vertex charges and both ends of every directed leaf
use the same site names. -/
theorem zero_diagram
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (zt : Nat.card (Pass t triangleCorners)=0) (zs : Nat.card (Pass s squareCorners)=0) :
    ∃ profile m, lookup 0 profile 0=some m ∧ ∃ D : EndpointDiagram f t s m,
      WeightedVertexNames.Covers (fun i : Fin m.vertices.size => D.point i)
      (fun i => m.vertices[i.val]!.weight)
      (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) := by
  obtain ⟨k,m,idx,D,h,_⟩ := zero_diagram_rows f t s hp ct cs dt ds zt zs
  exact ⟨k,m,idx,D,h⟩

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.zero_diagram

#print axioms PolygonDissection.ExteriorPortWords.Search.zero_diagram_rows
