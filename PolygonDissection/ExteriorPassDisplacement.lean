import PolygonDissection.ExteriorShortFinish
import PolygonDissection.LeafLengthAdditivity

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafSynchronizedStops
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces
open LeafTrueEdgeCoverage LeafStraightRuns LeafTrueRunSegments
noncomputable section
open scoped Classical
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "H" => Ends w C
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
private def startAt (d : Ends w C) := w.data.start d.val
local notation "pt" => startAt w C

/-- Strict directed displacement across an actual Pass, including all
ordinary raw bends omitted inside either of its two retained atoms. -/
theorem pass_forward (f : Pass w C) :
    let a := pt ((N).symm f.val)
    let b := pt f.val
    let c := pt (N f.val)
    ∃ k : ℝ, 0<k ∧ c.1-b.1=k*(b.1-a.1) ∧ c.2-b.2=k*(b.2-a.2) := by
  let a := (N).symm f.val
  let l := intervalLast D K hit a.val
  have na : N a=f.val := (N).apply_symm_apply _
  have h := f.property
  simp only [stop,decide_eq_false_iff_not,not_or] at h
  have own : f.val.val.1=a.val.1 := (congrArg (fun t : H => t.val.1) na).symm.trans (next_owner D K hit a)
  have pre := first_run D K hit (augmented_true D C) a (own ▸ h.1)
  have post := first_run D K hit (augmented_true D C) f.val h.1
  have step : w.data.phi l=f.val.val := (next_raw D K hit a).symm.trans (congrArg Subtype.val na)
  have mid : pt f.val=w.data.finish l := (congrArg (pt) na).symm.trans (next_point D K hit a)
  have endpt : pt (N f.val)=w.data.finish (intervalLast D K hit f.val.val) := next_point D K hit f.val
  have owner : l.1=f.val.val.1 := congrArg (fun d => d.1) step
  have flat : ¬trueCorner (withExterior X P l.1) (w.data.finish l) := by rw [owner,←mid]; exact h.2
  obtain ⟨p,hp,px,py⟩ := run_last_ratio D w.vertices w.size w.distinct w.boundary w.intersections w.exactParams w.vertex_mem _ pre rfl
  obtain ⟨q,hq,qx,qy,_,_⟩ := trueRun_chord D w.vertices w.size w.distinct w.boundary w.intersections w.exactParams w.vertex_mem _ post rfl
  obtain ⟨r,hr,rx,ry⟩ := raw_flat_forward D w.vertices w.size w.distinct w.boundary w.intersections w.exactParams w.vertex_mem l flat
  rw [step,←mid] at rx ry
  change (w.data.finish l).1-(pt a).1=p*((w.data.finish l).1-(w.data.start l).1) at px
  change (w.data.finish l).2-(pt a).2=p*((w.data.finish l).2-(w.data.start l).2) at py
  rw [←mid] at px py
  change (w.data.finish (intervalLast D K hit f.val.val)).1-(pt f.val).1=
    q*((w.data.finish f.val.val).1-(pt f.val).1) at qx
  change (w.data.finish (intervalLast D K hit f.val.val)).2-(pt f.val).2=
    q*((w.data.finish f.val.val).2-(pt f.val).2) at qy
  refine ⟨q*r/p,div_pos (mul_pos hq hr) hp,?_,?_⟩
  · change (pt (N f.val)).1-(pt f.val).1= _*((pt f.val).1-(pt a).1)
    rw [endpt,qx,rx,px]; field_simp [ne_of_gt hp] <;> ring
  · change (pt (N f.val)).2-(pt f.val).2= _*((pt f.val).2-(pt a).2)
    rw [endpt,qy,ry,py]; field_simp [ne_of_gt hp] <;> ring

theorem pass_length (f : Pass w C) :
    let a := pt ((N).symm f.val)
    let b := pt f.val
    let c := pt (N f.val)
    LeafLengthAdditivity.length a c=LeafLengthAdditivity.length a b+LeafLengthAdditivity.length b c := by
  obtain ⟨k,hk,hx,hy⟩ := pass_forward w C ext f
  exact LeafLengthAdditivity.length_add _ _ _ k hk hx hy

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.pass_forward
#print axioms PolygonDissection.ExteriorZeroLeaves.pass_length
