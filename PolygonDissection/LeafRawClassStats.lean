import PolygonDissection.LeafRawOldNames
import PolygonDissection.LeafRawFlatProfile

/-! Actual angle statistics on the three geometric classes. -/
namespace PolygonDissection.LeafRawVDProfile

open Set ProblemStatement LeafRawPlacement CellKernelCount CellKernelMarking CellOwnerWitness
open CellAngularFiber LeafAngleDemand
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane}
variable (w : Raw Q) (C : Finset Plane) (c : ℤ)
variable (hc : ∀ p ∈ C, p ∈ w.vertices ∧ onExterior w.data p ∧ degree w.data p = 2)
variable (hclosed : ∀ i, IsClosed (Q i))
variable (hreg : ∀ i, closure (interior (Q i)) = Q i)
variable (hdis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
variable [∀ p : Plane, Fintype (Fiber w.data p)]
variable (hext : ∀ p (e : Fiber w.data p), e.val.1 = none →
      Real.pi ≤ sectorAngle w.data p e ∧
        (p ∈ C → Real.pi < sectorAngle w.data p e))

include hclosed hreg hdis hext in
theorem exterior_sectors
    (p : ↥w.vertices) (hret : keep w.data C p.val) (hout : onExterior w.data p.val) :
    (trueSectors w.data p.val).card = degree w.data p.val - 1 := by
  obtain ⟨d,hd,ho⟩ := hout
  let e : Fiber w.data p.val := ⟨d,hd⟩
  have he := hext _ e ho
  exact retained_exterior_degree w.data w.vertices w.size w.distinct w.boundary
    w.intersections w.exactParams w.vertex_mem _ e ho
    (w.sector_positive hclosed hreg hdis _) (w.sector_sum hclosed hreg hdis _ p.property)
    he.1 (hret.imp he.2 id)

include hclosed hreg hdis hext in
theorem class_stats
    (hone : ∀ p ∈ w.exteriorBranches, ports w.data p.val = 1)
    (flat : Bool) (hflat : ∀ p ∈ w.interiorBranches,
      flat = true ↔ ∃ d : Fiber w.data p.val, sectorAngle w.data p.val d = Real.pi)
    (x : Classes w C) :
    let p := (ofClass w C hc x).val.val
    (w.budget C c p, (trueSectors w.data p).card) =
      match x with
      | .inl _ => (-c, 1)
      | .inr (.inl _) => (-6, 2)
      | .inr (.inr _) => (-6, if flat then 2 else 3) := by
  classical
  rcases x with p|p
  · obtain ⟨hv,ho,hd⟩ := hc p.val p.property
    have he := exterior_sectors w C hclosed hreg hdis hext ⟨p.val,hv⟩ (Or.inl p.property) ho
    change (w.budget C c p.val, (trueSectors w.data p.val).card) = (-c, 1)
    have he' : (trueSectors w.data p.val).card = 1 := by simpa [hd] using he
    simp [Raw.budget,hd,he',p.property]
  · rcases p with p|p
    · have h := (w.mem_exteriorBranches _).mp p.property
      obtain ⟨d,hd,ho⟩ := h.1
      have hport := exterior_ports w.data _ d hd ho
      have h1 := hone _ p.property
      have hdegree : degree w.data p.val.val = 3 := by omega
      have hn : p.val.val ∉ C := by
        intro hm
        have he := (hc _ hm).2.2
        omega
      have he := exterior_sectors w C hclosed hreg hdis hext p.val (Or.inr hdegree.ge) h.1
      change (w.budget C c p.val.val, (trueSectors w.data p.val.val).card) = (-6, 2)
      have he' : (trueSectors w.data p.val.val).card = 2 := by simpa [hdegree] using he
      norm_num [Raw.budget,hn,hdegree,he']
    · obtain ⟨ho,hd⟩ := (w.mem_interiorBranches _).mp p.property
      have hm : p.val.val ∉ C := fun h => ho (hc _ h).2.1
      have ht := interior_triple_degree w.data w.vertices w.size w.distinct w.boundary
        w.intersections w.exactParams w.vertex_mem p.val.val
        (fun d hh => ho ⟨d.val,d.property,hh⟩) hd
        (w.sector_positive hclosed hreg hdis _) (w.sector_sum hclosed hreg hdis _ p.val.property)
        flat (hflat _ p.property)
      change (w.budget C c p.val.val, (trueSectors w.data p.val.val).card) =
        (-6, if flat then 2 else 3)
      norm_num [Raw.budget,hm,hd,ht]

end
end PolygonDissection.LeafRawVDProfile

#print axioms PolygonDissection.LeafRawVDProfile.class_stats
