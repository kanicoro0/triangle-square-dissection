import PolygonDissection.LeafRawKernelProfile
import PolygonDissection.LeafRawStopsProfile

/-! Flat stops on the augmented graph are controlled by the unique
old interior point, with no bound on the number of ordinary bends. -/
namespace PolygonDissection.LeafRawPlacement.Raw

open Set ProblemStatement CellOwnerWitness CellFaceOrder LeafRigidCorners
open CellKernelCount CellKernelMarking CellKernelIntervals CellAngularFiber
open LeafAngleDemand CellAngleAccounting CellBoundaryChain CellBoundaryTrueReadout
open scoped BigOperators
noncomputable section

variable {Q : Option (Fin 3) → Set Plane} (w : Raw Q)
variable (C : Finset Plane) (c : ℤ) (hc : 0 < c)
variable (hclosed : ∀ i, IsClosed (Q i))
variable (hreg : ∀ i, closure (interior (Q i)) = Q i)
variable (hdis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
variable [∀ p : Plane, Fintype (Fiber w.data p)]
variable (hbudget : ∀ p ∈ w.vertices,
      (∑ d ∈ trueSectors w.data p, shifted (sectorAngle w.data p d)) =
        (w.budget C c p : ℝ))
variable (hext : ∀ p (e : Fiber w.data p), e.val.1 = none →
      Real.pi ≤ sectorAngle w.data p e ∧
        (p ∈ C → Real.pi < sectorAngle w.data p e))
variable (hC : ∀ p ∈ C, onExterior w.data p)
local notation "K" => Retained w.data (augmented w.data C)

include hc hclosed hreg hdis hbudget hext hC in
theorem nonstop_in_inner (a : K)
    (ha : stop w.data (augmented w.data C) a = false) :
    (⟨w.data.start a.val,w.start_mem_vertices a.val⟩ : ↥w.vertices) ∈ w.interiorBranches := by
  obtain ⟨ho,hi⟩ := w.augmented_nonstop_is_interior C c hc hclosed hreg hdis hbudget hext a ha
  have hl := ho.resolve_left (fun hm => hi (hC _ hm))
  have hh := degree_interior_le w.data (w.data.start a.val) hi
  have hf : Fintype.card (Fin 3) = 3 := Fintype.card_fin _
  rw [hf] at hh
  exact (w.mem_interiorBranches _).mpr ⟨hi,by
    change degree w.data (w.data.start a.val) = 3
    omega⟩

theorem nonstop_angle (a : K)
    (ha : stop w.data (augmented w.data C) a = false) :
    sectorAngle w.data (w.data.start a.val) ⟨a.val,rfl⟩ = Real.pi := by
  have hn : ¬ trueCorner (Q a.val.1) (w.data.start a.val) := by
    intro ht
    simp [stop,ht] at ha
  exact (LeafAngleSupply.flat_iff w.data w.vertices w.size w.distinct w.boundary
    w.intersections w.exactParams w.vertex_mem a.val).mp hn

include hc hclosed hreg hdis hbudget hext hC in
theorem unique_nonstop (hq : qCount w.data w.vertices = 1)
    (a b : K) (ha : stop w.data (augmented w.data C) a = false)
    (hb : stop w.data (augmented w.data C) b = false) : a = b := by
  classical
  have ham := w.nonstop_in_inner C c hc hclosed hreg hdis hbudget hext hC a ha
  have hbm := w.nonstop_in_inner C c hc hclosed hreg hdis hbudget hext hC b hb
  have hcard : w.interiorBranches.card = 1 := w.interiorBranches_card.trans hq
  obtain ⟨p,he⟩ := Finset.card_eq_one.mp hcard
  rw [he] at ham hbm
  have eq := (Finset.mem_singleton.mp hbm).trans (Finset.mem_singleton.mp ham).symm
  let r := w.data.start a.val
  have hba : w.data.start b.val = r := congrArg Subtype.val eq
  let da : Fiber w.data r := ⟨a.val,rfl⟩
  let db : Fiber w.data r := ⟨b.val,hba⟩
  have hangle : sectorAngle w.data r db = Real.pi := by
    rw [← angle_on_fiber]
    exact w.nonstop_angle C b hb
  have hdeg := ((w.mem_interiorBranches _).mp (he.symm ▸ ham)).2
  have h := flat_sector_unique w.data r hdeg (w.sector_positive hclosed hreg hdis r)
    (w.sector_sum hclosed hreg hdis r (w.start_mem_vertices a.val))
    da db (w.nonstop_angle C a ha) hangle
  exact Subtype.ext (congrArg Subtype.val h).symm

end
end PolygonDissection.LeafRawPlacement.Raw

#print axioms PolygonDissection.LeafRawPlacement.Raw.unique_nonstop
