import PolygonDissection.ExteriorInteriorNames
import PolygonDissection.LeafRawClassStats

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawVDProfile LeafSharedRawSurplus
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelWord CellAngularFiber LeafAngleDemand
open scoped Classical
noncomputable section
set_option maxHeartbeats 600000

def outerSite (disk : Bool) (x : Letter) : Site :=
  let d := x.2+1
  ⟨disk,d,(if disk then -1 else 1)*((if x.1 then (if disk then 3 else 2) else 6)-6*(d:Int))⟩
def innerSite (disk flat : Bool) : Site := ⟨disk,if flat then 2 else 3,-6*(if disk then -1 else 1)⟩

variable {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane)
variable (closed : ∀ i, IsClosed (Q i)) (regular : ∀ i, closure (interior (Q i))=Q i)
variable (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
variable [∀ p : Plane, Fintype (Fiber w.data p)]

def physicalSite (disk : Bool) (p : Old w C) : Site :=
  ⟨disk,(trueSectors w.data p.val.val).card,
    (if disk then -1 else 1)*w.budget C (if disk then 3 else 4) p.val.val⟩

include closed regular dis
private theorem outer_stats (disk : Bool) (p : OuterPoint w.data C w.vertices)
    (angle : ∀ q (e : Fiber w.data q), e.val.1=none →
      Real.pi≤sectorAngle w.data q e ∧ (q∈C → Real.pi<sectorAngle w.data q e)) :
    physicalSite w C disk ⟨p.val,p.property.2⟩=outerSite disk (decide (p.val.val∈C),ports w.data p.val.val) := by
  have sec := exterior_sectors w C closed regular dis angle p.val p.property.2 p.property.1
  obtain ⟨d,loc,ho⟩ := p.property.1
  have hi := degree_ge_two w.data _ d loc
  have po := exterior_ports w.data _ d loc ho
  have de : degree w.data p.val.val=ports w.data p.val.val+2 := by omega
  have number : (trueSectors w.data p.val.val).card=ports w.data p.val.val+1 := by omega
  cases disk <;> by_cases hc : p.val.val∈C <;>
    simp [physicalSite,outerSite,number,Raw.budget,hc,de] <;> ring

private theorem inner_stats (disk : Bool) (p : ↥w.interiorBranches)
    (corners : ∀ q∈C,onExterior w.data q) :
    physicalSite w C disk ⟨p.val,Or.inr (by rw [((w.mem_interiorBranches _).mp p.property).2])⟩ =
      innerSite disk (decide (role w C p.val=.flat)) := by
  obtain ⟨inside,deg⟩ := (w.mem_interiorBranches _).mp p.property
  have noCorner : p.val.val∉C := fun h => inside (corners _ h)
  let flat := decide (∃ d : Fiber w.data p.val.val, sectorAngle w.data p.val.val d=Real.pi)
  have number := interior_triple_degree w.data w.vertices w.size w.distinct w.boundary w.intersections
    w.exactParams w.vertex_mem p.val.val (fun d he => inside ⟨d.val,d.property,he⟩) deg
    (w.sector_positive closed regular dis _) (w.sector_sum closed regular dis _ p.val.property)
    flat ⟨of_decide_eq_true,decide_eq_true⟩
  have roleEq : decide (role w C p.val=.flat)=flat := by
    simp only [role,if_neg inside,deg,if_true,innerType,flat]
    split_ifs <;> simp_all only [decide_true,decide_false,reduceCtorEq]
  cases disk <;> simp [physicalSite,innerSite,number,roleEq,Raw.budget,deg,noCorner]

/-- The supplied exterior numbering and the flat-first interior numbering
give one equivalence, with the exact signed charges and degrees at all sites.
No other point, including any ordinary degree-two bend, is given an old name. -/
theorem named_disk_sites (disk : Bool) (l : Word) (f : Nat)
    (corners : ∀ q∈C,onExterior w.data q)
    (angle : ∀ q (e : Fiber w.data q), e.val.1=none →
      Real.pi≤sectorAngle w.data q e ∧ (q∈C → Real.pi<sectorAngle w.data q e))
    (outer : Fin (letters l).length ≃ OuterDart w.data C)
    (labels : ∀ j, (decide (w.data.start (outer j).val.val∈C),ports w.data (w.data.start (outer j).val.val))=
      (letters l).get j)
    (flats : f=SharedFrameLayout.count (role w C) .flat)
    (total : qCount l=CellKernelCount.qCount w.data w.vertices) :
    ∃ names : Fin (letters l).length ⊕ (Fin f ⊕ Fin (qCount l-f)) ≃ Old w C,
      (∀ j, (names (.inl j)).val.val=w.data.start (outer j).val.val ∧
        physicalSite w C disk (names (.inl j))=outerSite disk ((letters l).get j)) ∧
      (∀ j, physicalSite w C disk (names (.inr (.inl j)))=innerSite disk true ∧
        role w C (names (.inr (.inl j))).val=.flat) ∧
      (∀ j, physicalSite w C disk (names (.inr (.inr j)))=innerSite disk false) := by
  obtain ⟨inner,first,last⟩ := interior_names w C flats total
  let points := outer.trans (pointEquiv w.data C w.vertices w.start_mem_vertices)
  let e := (Equiv.sumCongr points inner).trans (oldSites w C corners)
  refine ⟨e,fun j => ⟨rfl,?_⟩,fun j => ?_,fun j => ?_⟩
  · exact (outer_stats w C closed regular dis disk (points j) angle).trans (congrArg (outerSite disk) (labels j))
  · exact ⟨(inner_stats w C closed regular dis disk (inner (.inl j)) corners).trans
      (by rw [decide_eq_true (first j)]),first j⟩
  · exact (inner_stats w C closed regular dis disk (inner (.inr j)) corners).trans (by rw [decide_eq_false (last j)])

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.named_disk_sites
