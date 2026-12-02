import PolygonDissection.LeafRawStopsProfile

/-! Vertex-by-vertex inventory of actual true corners, including
multiplicities. All fibers come from the same placed polygons. -/
namespace PolygonDissection.LeafActualAngleInventory
open Set ProblemStatement LeafRawPlacement CellAngularFiber LeafRealAngleFiber
open LeafAngleDemand LeafAngleSupply LeafVDAngleBalance LeafCornerOccurrences
open scoped BigOperators
noncomputable section

variable {A : Type*} [Fintype A] {Q U : Option A → Set Plane}

def site (w : Raw Q) (p : Plane) [Fintype (Fiber w.data p)] : Multiset ℝ :=
  ∑ d ∈ trueSectors w.data p, {sectorAngle w.data p d / (Real.pi/6)}

theorem sum_raw (w : Raw Q) [∀ p : Plane, Fintype (Fiber w.data p)]
    [Fintype (RealCorner (Q := Q))] {M : Type*} [AddCommMonoid M]
    (v : CellOwnerWitness.Occurrence w.n w.s → M) :
    ∑ p ∈ w.vertices, ∑ d ∈ trueSectors w.data p, v d.val =
    ∑ c : RealCorner (Q := Q), v (raw w.data w.cornerEquivalence c).val := by
  classical
  have localSum (p : Plane) := (sum_at_point w.data w.cornerEquivalence w.corner_coordinates p v).symm
  simp_rw [localSum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro c _
  have hp := w.start_mem_vertices (raw w.data w.cornerEquivalence c).val
  rw [(raw_coordinates w.data w.cornerEquivalence w.corner_coordinates c).2] at hp
  simp [hp]

private theorem expand (w : Raw Q) [∀ p : Plane, Fintype (Fiber w.data p)]
    [Fintype (RealCorner (Q := Q))] :
    ∑ p ∈ w.vertices, site w p = ∑ c : RealCorner (Q := Q), {realAngle w.data w.cornerEquivalence c} := by
  unfold realAngle
  rw [← sum_raw w (fun d => ({rawAngle w.data d / (Real.pi/6)} : Multiset ℝ))]
  apply Finset.sum_congr rfl
  intro p _
  unfold site
  apply Finset.sum_congr rfl
  intro d _
  rw [angle_on_fiber]

theorem match_sites (t : Raw Q) (s : Raw U)
    [∀ p : Plane, Fintype (Fiber t.data p)] [∀ p : Plane, Fintype (Fiber s.data p)]
    (f : A → RigidMotion) (hf : ∀ i, (f i).toEquiv '' Q (some i) = U (some i))
    (hcT : ∀ i, IsClosed (Q i)) (hrT : ∀ i, closure (interior (Q i)) = Q i)
    (hcS : ∀ i, IsClosed (U i)) (hrS : ∀ i, closure (interior (U i)) = U i) :
    ∑ p ∈ t.vertices, site t p = ∑ p ∈ s.vertices, site s p := by
  classical
  letI : Fintype (RealCorner (Q := Q)) := Fintype.ofInjective (raw t.data t.cornerEquivalence)
    (raw_injective t.data t.cornerEquivalence)
  letI : Fintype (RealCorner (Q := U)) := Fintype.ofInjective (raw s.data s.cornerEquivalence)
    (raw_injective s.data s.cornerEquivalence)
  rw [expand,expand,← (intrinsicCongr f hf).sum_comp (fun c => ({realAngle s.data s.cornerEquivalence c} : Multiset ℝ))]
  apply Finset.sum_congr rfl
  intro c _
  rw [Raw.angles_congruent t s hcT hrT hcS hrS f hf c]

end
end PolygonDissection.LeafActualAngleInventory
#print axioms PolygonDissection.LeafActualAngleInventory.match_sites
