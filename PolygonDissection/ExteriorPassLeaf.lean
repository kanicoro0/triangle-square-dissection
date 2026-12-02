import PolygonDissection.ExteriorContainingEdge
import PolygonDissection.ExteriorZeroLeaves

namespace PolygonDissection.ExteriorContainingEdge
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellAngularFiber CellBoundaryTrueReadout
open CellOwnerWitness LeafSingleFlatLine LeafRigidCorners LeafRealPieces LeafTrueRuns
open LeafActualPairing LeafAngleDemand ExteriorZeroLeaves

noncomputable section
open scoped Classical
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
local notation "E" => piecesOnly w.edges
local notation "Edges" => RealEdges w.edges (Option.some : Fin 3 → Option (Fin 3))

private theorem interior_of_offsets {a b p d : Plane} {t u : ℝ} (ht : 0<t) (hu : 0<u)
    (x : p.1-a.1=t*d.1) (y : p.2-a.2=t*d.2)
    (x' : b.1-p.1=u*d.1) (y' : b.2-p.2=u*d.2) :
    p ∈ segment ℝ a b := by
  rw [← SimplePolygonLocal.edgeSet_eq_segment]
  have pos : 0<t+u := by positivity
  refine ⟨t/(t+u),⟨by positivity,(div_le_one pos).mpr (by linarith)⟩,?_⟩
  apply Prod.ext
  · change a.1+t/(t+u)*(b.1-a.1)=p.1
    have both : b.1-a.1=(t+u)*d.1 := by linarith [add_mul t u d.1]
    rw [both]; field_simp; nlinarith [congrArg (·*(t+u)) x]
  · change a.2+t/(t+u)*(b.2-a.2)=p.2
    have both : b.2-a.2=(t+u)*d.2 := by linarith [add_mul t u d.2]
    rw [both]; field_simp; nlinarith [congrArg (·*(t+u)) y]

def PassLeaves := ∀ a : Pass w C, ∃ e : {e : Edges // FreeEdge w e}, ∃ l : ℝ, 0<l ∧
    (w.data.finish a.val.val).1-(w.data.start a.val.val).1=l*(((E).q e.val).1-((E).p e.val).1) ∧
    (w.data.finish a.val.val).2-(w.data.start a.val.val).2=l*(((E).q e.val).2-((E).p e.val).2)

/-- A flat owner at a genuine triple cannot have a complete reverse
along a true chord containing that pass. Both endpoints of a proposed
reverse would be true, so its sector at the pass would be a second flat. -/
theorem pass_on_edge_free
    (closed : ∀ i, IsClosed (withExterior X P i))
    (reg : ∀ i, closure (interior (withExterior X P i))=withExterior X P i)
    (dis : Pairwise (fun i j => Disjoint (interior (withExterior X P i)) (interior (withExterior X P j))))
    (a : Pass w C) (triple : degree w.data (w.data.start a.val.val)=3) (e : Edges)
    (ownerEq : some ((E).owner e)=a.val.val.1)
    (onChord : w.data.start a.val.val ∈ segment ℝ ((E).p e) ((E).q e)) : FreeEdge w e := by
  classical
  let d := a.val.val
  let p := w.data.start d
  letI : Fintype (Fiber w.data p) := Fintype.ofFinite _
  have flat : ¬ trueCorner (withExterior X P d.1) p := by
    have st := a.property
    simp only [stop,decide_eq_false_iff_not,not_or] at st
    exact st.2
  change some ((E).owner e)=d.1 at ownerEq
  change p∈segment ℝ ((E).p e) ((E).q e) at onChord
  rintro ⟨o,start,finish⟩
  have owners := opposite_other_owner E (x:=e) (y:=o) ⟨finish.symm,start.symm⟩
  have onOther : p ∈ segment ℝ ((E).p o) ((E).q o) := by rw [start,finish,segment_symm]; exact onChord
  have onP := ((E).edge o).2.2.2.1 onOther
  have noend : p≠(E).p e ∧ p≠(E).q e := by
    rw [← ownerEq] at flat
    exact ⟨fun h => flat (h ▸ ((E).edge e).2.1),fun h => flat (h ▸ ((E).edge e).2.2.1)⟩
  have otherFlat : ¬ trueCorner (P ((E).owner o)) p := by
    intro corner
    exact (((E).edge o).2.2.2.2 p onOther corner).elim
      (fun h => noend.2 (h.trans start)) (fun h => noend.1 (h.trans finish))
  obtain ⟨d',owner,loc⟩ := CellIncidence.incident_owner w.data w.vertices w.boundary w.exactParams
    w.vertex_mem (some ((E).owner o)) p (w.start_mem_vertices d) onP
  let z : Fiber w.data p := ⟨d',loc⟩
  have angle : sectorAngle w.data p z=Real.pi := by
    rw [← angle_on_fiber]
    apply (LeafAngleSupply.flat_iff w.data w.vertices w.size w.distinct w.boundary
      w.intersections w.exactParams w.vertex_mem d').mp
    rw [loc,owner]; exact otherFlat
  have eq := flat_sector_unique w.data p triple (w.sector_positive closed reg dis p)
    (w.sector_sum closed reg dis p (w.start_mem_vertices d))
    ⟨d,rfl⟩ z (w.nonstop_angle C a.val a.property) angle
  have labels := congrArg (fun b : Fiber w.data p => b.val.1) eq
  exact owners (Option.some.inj ((ownerEq.trans labels.symm).trans owner))

theorem pass_leaves
    (closed : ∀ i, IsClosed (withExterior X P i))
    (reg : ∀ i, closure (interior (withExterior X P i))=withExterior X P i)
    (dis : Pairwise (fun i j => Disjoint (interior (withExterior X P i)) (interior (withExterior X P j))))
    (triple : ∀ a : Pass w C, degree w.data (w.data.start a.val.val)=3) : PassLeaves w C := by
  classical
  intro a
  let d := a.val.val
  let p := w.data.start d
  let v := w.data.finish d-p
  letI : Fintype (Fiber w.data p) := Fintype.ofFinite _
  have real : d.1≠none := by
    intro h; have stopEq := a.property; simp [stop,show a.val.val.1=none from h] at stopEq
  have flat : ¬trueCorner (withExterior X P d.1) p := by
    intro h; have stopEq := a.property
    simp only [stop, decide_eq_false_iff_not, not_or] at stopEq
    exact stopEq.2 h
  obtain ⟨c,own,t,u,_,hu,hpos,tx,ty,ux,uy⟩ := containing w d
  have ht := hpos flat
  let e : Edges := (LeafBoundaryRawReadout.realTrueEquiv w.data w.edges (fun _ => rfl)).symm
    ⟨c,fun h => real (own.symm.trans h)⟩
  change p.1-((E).p e).1=t*v.1 at tx
  change p.2-((E).p e).2=t*v.2 at ty
  change ((E).q e).1-p.1=u*v.1 at ux
  change ((E).q e).2-p.2=u*v.2 at uy
  have onChord := interior_of_offsets ht hu tx ty ux uy
  have cannot := pass_on_edge_free w C closed reg dis a (triple a) e
    ((realOwner_spec w.edges Option.some e).symm.trans own) onChord
  have hpos' : 0<t+u := by positivity
  refine ⟨⟨e,cannot⟩,1/(t+u),by positivity,?_,?_⟩
  · change v.1=_; field_simp; nlinarith [tx,ux,add_mul t u v.1]
  · change v.2=_; field_simp; nlinarith [ty,uy,add_mul t u v.2]

open LeafSharedRawSurplus LeafProjectedArea CellBoundaryChain CellAngleAccounting

theorem actual_pass_leaves {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    PassLeaves t triangleCorners ∧ PassLeaves s squareCorners := by
  letI (p : Plane) : Fintype (Fiber t.data p) := Fintype.ofFinite _
  letI (p : Plane) : Fintype (Fiber s.data p) := Fintype.ofFinite _
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨a,b,_,d⟩ := withExterior_data _ P (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨j,k,_,l⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  refine ⟨pass_leaves t _ a b d (fun x => ?_),pass_leaves s _ j k l (fun x => ?_)⟩
  · exact ((t.mem_interiorBranches _).mp (t.nonstop_in_inner _ 4 (by decide) a b d
      (fun p h => triangle_budget t hp ct dt p h) (triangle_exterior_sector t)
      (fun p h => (triangle_corner_raw t p h).2) x.val x.property)).2
  · exact ((s.mem_interiorBranches _).mp (s.nonstop_in_inner _ 3 (by decide) j k l
      (fun p h => square_budget s hq cs ds p h) (square_exterior_sector s)
      (fun p h => (square_corner_raw s p h).2) x.val x.property)).2

end
end PolygonDissection.ExteriorContainingEdge
#print axioms PolygonDissection.ExteriorContainingEdge.pass_leaves

#print axioms PolygonDissection.ExteriorContainingEdge.actual_pass_leaves

#print axioms PolygonDissection.ExteriorContainingEdge.pass_on_edge_free
