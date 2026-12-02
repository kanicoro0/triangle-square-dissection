import PolygonDissection.LeafSharedRawSurplus
import PolygonDissection.LeafSingleFlatScale
import PolygonDissection.LeafRawFlatProfile
import PolygonDissection.LeafRawTargetAngles

/-! Count real flat passes themselves; no choice of a port, chart or
finite source is needed to supply the one-flat field theorem. -/
namespace PolygonDissection.LeafActualPassCount
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafSingleFlatLine LeafSharedRawSurplus
open SharedFrameLayout LeafRawTargetProfile LeafProjectedArea LeafRigidCorners LeafAngleDemand
open CellOwnerWitness CellAngularFiber CellKernelCount CellKernelMarking CellBoundaryTrueReadout
open CellAngleAccounting CellBoundaryChain
open scoped BigOperators Classical
noncomputable section
variable {Q : Option (Fin 3) → Set Plane} (w : Raw Q) (C : Finset Plane)
variable [∀ p : Plane, Fintype (Fiber w.data p)]
variable (c : ℤ) (hc : 0<c)
variable (closed : ∀ i, IsClosed (Q i)) (reg : ∀ i, closure (interior (Q i))=Q i)
variable (dis : Pairwise (fun i j => Disjoint (interior (Q i)) (interior (Q j))))
variable (budget : ∀ p ∈ w.vertices, (∑ d ∈ trueSectors w.data p, shifted (sectorAngle w.data p d)) =
    (w.budget C c p : ℝ))
variable (ext : ∀ p (e : Fiber w.data p), e.val.1=none →
    Real.pi ≤ sectorAngle w.data p e ∧ (p∈C → Real.pi < sectorAngle w.data p e))
variable (outer : ∀ p ∈ C, onExterior w.data p)

def vertex (a : Pass w C) : ↥w.vertices :=
  ⟨w.data.start a.val.val,w.start_mem_vertices _⟩
include hc closed reg dis budget ext outer in
theorem role_iff (p : ↥w.vertices) : role w C p = .flat ↔ ∃ a : Pass w C, vertex w C a = p := by
  constructor
  · intro h
    by_cases ho : onExterior w.data p.val
    · simp only [role,ho,if_true] at h
      have neq (b : Bool) (n : ℕ) : outerRole b n ≠ .flat := by
        cases b <;> cases n with
        | zero => decide
        | succ n => cases n <;> simp [outerRole]
      exact (neq _ _ h).elim
    by_cases hd : degree w.data p.val=3
    · simp only [role,ho,hd,if_false,if_true,innerType] at h
      split_ifs at h with hf hr
      · obtain ⟨d,hf⟩ := hf
        have ret : augmented w.data C (w.data.start d.val) := Or.inl (Or.inr (by rw [d.property]; exact hd.ge))
        have real : d.val.1≠none := fun he => ho ⟨d.val,d.property,he⟩
        have hraw : LeafAngleSupply.rawAngle w.data d.val = Real.pi :=
          (angle_on_fiber w.data p.val d).trans hf
        have nt := (LeafAngleSupply.flat_iff w.data w.vertices w.size w.distinct w.boundary
          w.intersections w.exactParams w.vertex_mem d.val).mpr hraw
        exact ⟨⟨⟨d.val,ret⟩,by simp [stop,real,nt]⟩,Subtype.ext d.property⟩
    · simp [role,ho,hd] at h
  · rintro ⟨a,rfl⟩
    have hr := w.nonstop_in_inner C c hc closed reg dis budget ext outer a.val a.property
    obtain ⟨ho,hd⟩ := (w.mem_interiorBranches _).mp hr
    have hf : ∃ d : Fiber w.data (vertex w C a).val, sectorAngle w.data _ d=Real.pi :=
      ⟨⟨a.val.val,rfl⟩,w.nonstop_angle C a.val a.property⟩
    change ¬ onExterior w.data (vertex w C a).val at ho
    change degree w.data (vertex w C a).val=3 at hd
    simp [role,ho,hd,innerType,hf]

include hc closed reg dis budget ext outer in
theorem card : Nat.card (Pass w C) = count (role w C) .flat := by
  let which := role_iff w C c hc closed reg dis budget ext outer
  let v (a : Pass w C) : {p // role w C p = .flat} := ⟨vertex w C a,(which _).mpr ⟨a,rfl⟩⟩
  apply Nat.card_congr (Equiv.ofBijective v ⟨?_,?_⟩)
  · intro a b e
    have eq : w.data.start b.val.val = w.data.start a.val.val :=
      congrArg (fun z => z.val.val) e.symm
    let r := w.data.start a.val.val
    let da : Fiber w.data r := ⟨a.val.val,rfl⟩
    let db : Fiber w.data r := ⟨b.val.val,eq⟩
    have hflat : sectorAngle w.data r db = Real.pi := by
      rw [← angle_on_fiber]
      exact w.nonstop_angle C b.val b.property
    have hr := w.nonstop_in_inner C c hc closed reg dis budget ext outer a.val a.property
    have uniq := flat_sector_unique w.data r ((w.mem_interiorBranches _).mp hr).2
      (w.sector_positive closed reg dis r) (w.sector_sum closed reg dis r (w.start_mem_vertices _))
      da db (w.nonstop_angle C a.val a.property) hflat
    exact Subtype.ext (Subtype.ext ((congrArg Subtype.val uniq).symm))
  · intro p
    obtain ⟨a,h⟩ := (which p.val).mp p.property
    exact ⟨a,Subtype.ext h⟩

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
variable (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i) = triangle unitAreaSide)
variable (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
variable (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
variable (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))

include hp ct cs dt ds in
theorem actual_counts :
    Nat.card (Pass t triangleCorners) = count (role t triangleCorners) .flat ∧
    Nat.card (Pass s squareCorners) = count (role s squareCorners) .flat := by
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (Fiber s.data p) := Fintype.ofFinite _
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨a,b,_,d⟩ := withExterior_data _ P (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨j,k,_,l⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  exact ⟨card t _ 4 (by decide) a b d (fun p h => triangle_budget t hp ct dt p h) (triangle_exterior_sector t)
    (fun p h => (triangle_corner_raw t p h).2),
    card s _ 3 (by decide) j k l (fun p h => square_budget s hq cs ds p h) (square_exterior_sector s)
    (fun p h => (square_corner_raw s p h).2)⟩

include hp ct cs dt ds in
theorem at_most_three : Nat.card (Pass t triangleCorners ⊕ Pass s squareCorners) ≤ 3 := by
  obtain ⟨tEq,sEq⟩ := actual_counts f t s hp ct cs dt ds
  obtain ⟨_,_,_,sides,ts,_,_,si⟩ := LeafSharedRawSurplus.actual f t s hp ct cs dt
  rw [Nat.card_sum,tEq,sEq]
  omega

end
end PolygonDissection.LeafActualPassCount
#print axioms PolygonDissection.LeafActualPassCount.at_most_three
