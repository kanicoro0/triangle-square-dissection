import PolygonDissection.LeafProjectedArea
import PolygonDissection.LeafTrueRunSegments

namespace PolygonDissection.ExteriorContainingEdge
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement CellOwnerWitness CellFaceOrder
open LeafTrueRuns LeafRigidCorners LeafCornerOccurrences CellKernelIntervals LeafStraightRuns
open LeafProjectedArea LeafTrueRunSegments
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)
local notation "D" => w.data
local notation "O" => Occurrence w.n w.s

private def Prefix (d : O) := ∃ a : Corner D, a.val.1=d.1 ∧ ∃ k,
    Run D (trueCorner (Q d.1)) a.val d k ∧ ∃ t : ℝ, 0≤t ∧
    (w.data.start d).1-(w.data.start a.val).1=t*((w.data.finish d).1-(w.data.start d).1) ∧
    (w.data.start d).2-(w.data.start a.val).2=t*((w.data.finish d).2-(w.data.start d).2)

private theorem scalar_step {a p q b t r : ℝ} (hr : 0<r) (old : p-a=t*(q-p))
    (advance : b-q=r*(q-p)) : q-a=((t+1)/r)*(b-q) := by
  calc
    _ = (t+1)*(q-p) := by linarith
    _ = _ := by rw [advance]; field_simp; ring

private theorem preceding (d : O) : Prefix w d := by
  classical
  have start (e : O) (he : trueCorner (Q e.1) (w.data.start e)) : Prefix w e :=
    ⟨⟨e,he⟩,rfl,0,.single _,0,le_rfl,by ring,by ring⟩
  have step (e : O) (pre : Prefix w e) : Prefix w (w.data.phi e) := by
    by_cases ht : trueCorner (Q e.1) (w.data.finish e)
    · apply start
      rwa [w.data.phi_endpoint]
    obtain ⟨a,owner,k,path,t,ht',tx,ty⟩ := pre
    obtain ⟨r,hr,rx,ry⟩ := raw_flat_forward D w.vertices w.size w.distinct w.boundary
      w.intersections w.exactParams w.vertex_mem e ht
    refine ⟨a,owner,k+1,run_snoc D _ path ht,(t+1)/r,by positivity,?_,?_⟩
    · rw [w.data.phi_endpoint]; exact scalar_step hr tx rx
    · rw [w.data.phi_endpoint]; exact scalar_step hr ty ry
  obtain ⟨i,u⟩ := d
  obtain ⟨b,base⟩ := true_owner_hits w i
  obtain ⟨n,h⟩ := w.data.reaches i b u
  have induct (k : ℕ) : Prefix w (((w.data.phi : O → O)^[k]) ⟨i,b⟩) := by
    induction k with
    | zero => exact start _ base
    | succ k ih => rw [Function.iterate_succ_apply']; exact step _ ih
  simpa only [phi_iterate,h] using induct n

private theorem splice (R : Plane → Prop) {a d l k j}
    (h : Run D R a d k) (tail : Run D R d l j) : Run D R a l (k+j) := by
  induction h with
  | single => simpa using tail
  | step mid _ ih => simpa [Nat.succ_add] using Run.step mid (ih tail)

/-- The raw cell and its containing oriented true edge have the same
direction. A flat start has strictly positive distance from both ends
in units of the nonzero raw displacement. -/
theorem containing (d : O) :
    ∃ a : Corner D, a.val.1=d.1 ∧ ∃ t u : ℝ, 0≤t ∧ 0<u ∧
      (¬trueCorner (Q d.1) (w.data.start d) → 0<t) ∧
      (w.data.start d).1-(w.data.start a.val).1=t*((w.data.finish d).1-(w.data.start d).1) ∧
      (w.data.start d).2-(w.data.start a.val).2=t*((w.data.finish d).2-(w.data.start d).2) ∧
      (w.data.start (nextTrue D a).val).1-(w.data.start d).1=u*((w.data.finish d).1-(w.data.start d).1) ∧
      (w.data.start (nextTrue D a).val).2-(w.data.start d).2=u*((w.data.finish d).2-(w.data.start d).2) := by
  obtain ⟨a,owner,k,pre,t,ht,tx,ty⟩ := preceding w d
  obtain ⟨i,d⟩ := d
  obtain ⟨z,hz⟩ := true_owner_hits w i
  obtain ⟨n,hn⟩ := w.data.reaches i d ((w.data.face i).symm z)
  obtain ⟨l,j,post,hend⟩ := exists_interval_of_iterate D (trueCorner (Q i)) ⟨i,d⟩ n (by
    rw [phi_iterate,hn,← w.data.phi_endpoint ⟨i,(w.data.face i).symm z⟩]
    change trueCorner (Q i) (w.data.start ⟨i,w.data.face i ((w.data.face i).symm z)⟩)
    simpa using hz)
  change a.val.1=i at owner
  have whole := splice w (trueCorner (Q i)) pre post
  have last := (trueRun_unique D a l _ (owner.symm ▸ whole) (owner.symm ▸ hend)).1
  obtain ⟨u,hu,ux,uy,_,_⟩ := trueRun_chord D w.vertices w.size w.distinct w.boundary
    w.intersections w.exactParams w.vertex_mem i post rfl
  rw [last,← nextTrue_point] at ux uy
  refine ⟨a,owner,t,u,ht,hu,?_,tx,ty,ux,uy⟩
  intro no
  by_contra! small
  have eq : t=0 := le_antisymm small ht
  simp only [eq,zero_mul,sub_eq_zero] at tx ty
  exact no ((Prod.ext tx ty).symm ▸ (owner ▸ a.property))

end
end PolygonDissection.ExteriorContainingEdge
#print axioms PolygonDissection.ExteriorContainingEdge.containing
