import PolygonDissection.ExteriorSquareRead
import PolygonDissection.TargetExteriorAngles
import PolygonDissection.ExteriorGroupCharts

namespace PolygonDissection.ExteriorPortWords.TriangleSide
open CommonEdgeOwners CellOwnerWitness Set ProblemStatement TargetTriangleSides TargetCornerOwnership LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellKernelMarking CellKernelFaces CellKernelWord CellKernelOrders
noncomputable section
open scoped Classical

/-- The values increase in the direction used by the finite word (the
reverse of the exterior face). Each has units of true Euclidean length. -/
def coord (a : ℝ) (i : Fin 3) (p : Plane) : ℝ :=
  ![p.1,2*(a-p.1),a-2*p.1] i

def line (a : ℝ) (i : Fin 3) (p : Plane) : ℝ :=
  ![p.2,rightSlack a p,leftSlack p] i

def runs (a : ℝ) (i : Fin 3) (p q : Plane) :=
  line a i p=0 ∧ line a i q=0 ∧ coord a i p<coord a i q

theorem runs_iff (a : ℝ) (p q : Plane) : (∃ i, runs a i p q) ↔ CWStep a q p := by
  constructor
  · rintro ⟨i,hi⟩
    fin_cases i <;> simp [runs,line,coord] at hi
    · exact Or.inl ⟨hi.2.1,hi.1,hi.2.2⟩
    · exact Or.inr (Or.inr ⟨hi.2.1,hi.1,by linarith [hi.2.2]⟩)
    · exact Or.inr (Or.inl ⟨hi.2.1,hi.1,by linarith [hi.2.2]⟩)
  · rintro (h|h|h)
    · exact ⟨0,h.2.1,h.1,h.2.2⟩
    · refine ⟨2,h.2.1,h.1,?_⟩
      change a-2*p.1<a-2*q.1; linarith [h.2.2]
    · refine ⟨1,h.2.1,h.1,?_⟩
      change 2*(a-p.1)<2*(a-q.1); linarith [h.2.2]

theorem meet {p : Plane} {i j : Fin 3} (ne : i≠j)
    (hi : line unitAreaSide i p=0) (hj : line unitAreaSide j p=0) : p∈triangleCorners := by
  apply (mem_triangleCorners _).mpr
  have nz : Real.sqrt 3≠0 := by positivity
  have xzero (a : p.2=0) (b : leftSlack p=0) : p=corner unitAreaSide 0 := by
    apply Prod.ext
    · change p.1=0
      apply mul_left_cancel₀ nz
      unfold leftSlack at b
      linarith
    · exact a
  have xone (a : p.2=0) (b : rightSlack unitAreaSide p=0) : p=corner unitAreaSide 1 := by
    apply Prod.ext
    · change p.1=unitAreaSide
      apply mul_left_cancel₀ nz
      unfold rightSlack at b; linarith
    · exact a
  have xtop (a : rightSlack unitAreaSide p=0) (b : leftSlack p=0) : p=corner unitAreaSide 2 := by
    have x : p.1=unitAreaSide/2 := by
      apply mul_left_cancel₀ nz
      unfold rightSlack at a; unfold leftSlack at b; linarith
    apply Prod.ext x
    change p.2=Real.sqrt 3*unitAreaSide/2
    unfold leftSlack at b; rw [x] at b; linarith
  fin_cases i <;> fin_cases j <;> first
    | exact (ne rfl).elim
    | exact ⟨0,xzero hi hj⟩
    | exact ⟨0,xzero hj hi⟩
    | exact ⟨1,xone hi hj⟩
    | exact ⟨1,xone hj hi⟩
    | exact ⟨2,xtop hi hj⟩
    | exact ⟨2,xtop hj hi⟩

theorem adjacent {p q r : Plane} {i j : Fin 3} (h : runs unitAreaSide i p q)
    (k : runs unitAreaSide j q r) (interior : q∉triangleCorners) : i=j :=
  Classical.byContradiction fun ne => interior (meet ne h.2.1 k.1)

variable {P : Fin 3 → Set Plane} (t : Raw (withExterior (triangle unitAreaSide) P))
theorem retained_clockwise {u w : CellOwnerWitness.Occurrence t.n t.s} {k : Nat}
    (h : Run t.data (keep t.data triangleCorners) u w k) (hu : u.1=none) :
    CWStep unitAreaSide (t.data.start u) (t.data.finish w) := by
  let hX := TargetSimpleTriangle.simple_triangle _ unit_side_pos
  have ext := exterior_data _ hX.1.isClosed (SimplePolygonLocal.simple_polygon_regular_closed _ hX)
  have dis : Disjoint (triangle unitAreaSide) (interior (withExterior (triangle unitAreaSide) P none)) := by
    change Disjoint (triangle unitAreaSide) (interior ((interior (triangle unitAreaSide))ᶜ))
    rw [ext.1]; exact disjoint_compl_right
  have raw := raw_triangle_clockwise t.data t.vertices _ unit_side_pos t.boundary t.exactParams ext.2.2 dis
  induction h with
  | single u => exact raw u hu
  | @step u w k mid rest ih =>
    have last := ih (show (t.data.phi u).1=none from hu)
    rw [t.data.phi_endpoint] at last
    obtain ⟨i,hi⟩ := (runs_iff ..).mpr last
    obtain ⟨j,hj⟩ := (runs_iff ..).mpr (raw u hu)
    obtain rfl := adjacent hi hj (fun hc => mid (Or.inl hc))
    exact (runs_iff ..).mp ⟨i,hi.1,hj.2.1,hi.2.2.trans hj.2.2⟩

theorem named_steps {n : Nat} (e : Fin n ≃ OuterDart t.data triangleCorners)
    (step : ∀ i, next t.data (keep t.data triangleCorners) (triangle_keep_hits t)
      (e (cyclicNext i)).val=(e i).val) (i : Fin n) :
    ∃ j, runs unitAreaSide j (t.data.start (e i).val.val) (t.data.start (e (cyclicNext i)).val.val) := by
  apply (runs_iff ..).mpr
  let d := (e (cyclicNext i)).val
  have ext := (mem_faceSet ..).mp (e (cyclicNext i)).property
  have dir := retained_clockwise t (interval_spec t.data _ (triangle_keep_hits t) d.val).1 ext
  have ends := congrArg (fun z : Retained t.data (keep t.data triangleCorners) => t.data.start z.val) (step i)
  change t.data.start (kernelRho t.data _ (kernelTwin t.data _ (triangle_keep_hits t) d)).val=_ at ends
  rw [kernel_successor,t.data.phi_endpoint] at ends
  change t.data.finish (intervalLast t.data _ (triangle_keep_hits t) d.val)=t.data.start (e i).val.val at ends
  rw [← ends]; exact dir
end
end PolygonDissection.ExteriorPortWords.TriangleSide
#print axioms PolygonDissection.ExteriorPortWords.TriangleSide.named_steps
