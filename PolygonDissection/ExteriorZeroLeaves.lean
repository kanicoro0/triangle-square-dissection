import PolygonDissection.LeafSynchronizedStops
import PolygonDissection.ExteriorWordParity
import PolygonDissection.LeafActualPairing
import PolygonDissection.LeafBoundaryRawReadout

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelOrders CellBoundaryTrueReadout
open CellOwnerWitness CellKernelWord CellAngularFiber LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafTrueRunSegments
open LeafSynchronizedStops LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces
open LeafActualPairing LeafTrueEdges
noncomputable section
open scoped Classical

variable {A : Type*} [Fintype A] {X : Set Plane} {P : A → Set Plane}
variable (w : Raw (withExterior X P)) (C : Finset Plane)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "real" => (fun i : Option A => i≠none)
local notation "E" => piecesOnly w.edges
local notation "Edges" => RealEdges w.edges (Option.some : A → Option A)

private theorem agrees (zero : Nat.card (Pass w C)=0)
    (d : Occurrence w.n w.s) (hr : real d.1) :
    K (w.data.start d) ↔ trueCorner (withExterior X P d.1) (w.data.start d) := by
  classical
  refine ⟨fun hk => ?_,augmented_true D C d hr⟩
  by_contra no
  let a : Ends w C := ⟨d,hk⟩
  letI : Nonempty (Pass w C) := ⟨a,by simp [stop,a,hr,no]⟩
  exact (Nat.card_pos (α:=Pass w C)).ne' zero

variable (ext : Covers w C) (zero : Nat.card (Pass w C)=0)
local notation "hit" => augmentedHits w C ext
local notation "rev" => oppositeRetained D real K (agrees w C zero) hit
local notation "cornerOf" => realTrueEquiv D w.edges (fun _ => rfl)

def FreeEdge (e : Edges) := ¬ ∃ d : Edges, (E).p d=(E).q e ∧ (E).q d=(E).p e

/-- A retained interval has a straight chord on the boundary of its
owner, also when that owner is the exterior of the target. -/
theorem retained_frontier (a : Ends w C) :
    segment ℝ (w.data.start a.val) (w.data.finish (intervalLast D K hit a.val)) ⊆
      frontier (withExterior X P a.val.1) := by
  have run := retained_true_run D K hit a (fun d _ ht => by
    by_cases h : d.1=none
    · exact Or.inl (Or.inl (ext d h ht))
    · exact augmented_true D C d h ht)
  obtain ⟨_,_,_,_,sub,_⟩ := trueRun_chord D w.vertices w.size w.distinct w.boundary
    w.intersections w.exactParams w.vertex_mem _ run rfl
  rwa [SimplePolygonLocal.edgeSet_eq_segment] at sub

/-- Any true edge on the actual exterior is unmatched, for every pass
count. A hypothetical reverse would give three owners off the vertices. -/
theorem exterior_free (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X)
    (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (e : Edges) (onSide : segment ℝ ((E).p e) ((E).q e) ⊆ frontier (withExterior X P none)) :
    FreeEdge w e := by
  classical
  rintro ⟨other,hp',hq'⟩
  have ne : (E).owner e≠(E).owner other := opposite_other_owner E ⟨hq'.symm,hp'.symm⟩
  let V := Finset.univ.biUnion (fun i => Finset.univ.image (w.v i))
  obtain ⟨z,hz,hv⟩ := LeafOverlapGeometry.segment_avoids_finite V _ _ ((E).edge e).1
  have cl := (withExterior_data X P hX hp cover dis).1
  have owner₁ := (hp ((E).owner e)).1.isClosed.frontier_subset (((E).edge e).2.2.2.1 hz)
  have owner₂ := (hp ((E).owner other)).1.isClosed.frontier_subset
    (((E).edge other).2.2.2.1 (by rw [hp',hq',segment_symm]; exact hz))
  have out := (cl none).frontier_subset (onSide hz)
  have two := CellIncidence.original_at_most_two X P hX hp cover dis w.n w.v w.size
    w.distinct w.boundary w.intersections z hv (some ((E).owner e)) (some ((E).owner other))
    none (fun h => ne (Option.some.inj h)) owner₁ owner₂ out
  simp at two

theorem free_iff_exterior (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X)
    (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (e : Edges) : FreeEdge w e ↔ (rev (cornerOf e)).val.1=none := by
  classical
  let c := cornerOf e
  let a := (toRetained D real K (agrees w C zero) c).val
  let d := kernelTwin D K hit a
  change FreeEdge w e ↔ d.val.1=none
  constructor
  · intro hf
    by_contra hn
    obtain ⟨b,st,fn⟩ := opposite_real_ends D real K (agrees w C zero) hit
      (augmented_degree_two D C) c hn
    exact hf ⟨(cornerOf).symm b,fn.symm,st.symm⟩
  · intro he
    have ef := retained_frontier w C ext d
    have ends := reverse_endpoints D K hit (augmented_degree_two D C) a
    have qeq : w.data.finish (intervalLast D K hit a.val)=(E).q e := by
      change w.data.finish (intervalLast D K hit c.val.val) = w.data.start (nextTrue D c.val).val
      rw [nextTrue_point,trueLast_eq_intervalLast D real K (agrees w C zero) hit c]
    change segment ℝ (w.data.start (kernelTwin D K hit a).val) _ ⊆ _ at ef
    rw [ends.1,ends.2,qeq,segment_symm] at ef
    apply exterior_free w hX hp cover dis
    exact he ▸ ef

/-- Exterior endpoints index *individual* free edges. The same raw dart
defines both directions of this bijection. -/
def outerEquiv (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X)
    (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (old : ∀ d : Occurrence w.n w.s, d.1=none → K (w.data.start d) →
      keep D C (w.data.start d)) :
    {e : Edges // FreeEdge w e} ≃ OuterDart D C := by
  classical
  let e₁ : {e : Edges // FreeEdge w e} ≃ OutReal D real K (agrees w C zero) hit := {
    toFun := fun e => ⟨cornerOf e.val,by
      have he := (free_iff_exterior w C ext zero hX hp cover dis e.val).mp e.property
      exact fun hn => hn he⟩
    invFun := fun a => ⟨(cornerOf).symm a.val,
      (free_iff_exterior w C ext zero hX hp cover dis _).mpr (Classical.not_not.mp a.property)⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }
  let e₂ := exteriorEquiv D real K (agrees w C zero) hit (augmented_degree_two D C)
  let e₃ : OutOther D real K hit ≃ OuterDart D C := {
    toFun := fun d => by
      have he := Classical.not_not.mp d.property.1
      exact ⟨⟨d.val.val,old _ he d.val.property⟩,(mem_faceSet ..).mpr he⟩
    invFun := fun a => by
      let d : Ends w C := ⟨a.val.val,Or.inl a.val.property⟩
      have he : d.val.1=none := (mem_faceSet D (keep D C) none a.val).mp a.property
      exact ⟨d,fun hn => hn he,by rw [← he]; exact kernelTwin_other D K hit d⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }
  exact (e₁.trans e₂).trans e₃

theorem outerEquiv_ends (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X)
    (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (old : ∀ d : Occurrence w.n w.s, d.1=none → K (w.data.start d) → keep D C (w.data.start d))
    (hitR : ∀ i, ∃ d : CellFaceOrder.FaceCell (w.s i), keep D C (w.data.start ⟨i,d⟩))
    (e : {e : Edges // FreeEdge w e}) :
    let d := (outerEquiv w C ext zero hX hp cover dis old e).val.val
    w.data.start d=(E).q e.val ∧ w.data.finish (intervalLast D (keep D C) hitR d)=(E).p e.val := by
  let c := cornerOf e.val
  let a := (toRetained D real K (agrees w C zero) c).val
  let d := kernelTwin D K hit a
  change w.data.start d.val=_ ∧ w.data.finish (intervalLast D (keep D C) hitR d.val)=_
  have ends := reverse_endpoints D K hit (augmented_degree_two D C) a
  have he := (free_iff_exterior w C ext zero hX hp cover dis e.val).mp e.property
  have keepOld := exterior_intervalLast_eq D K hit (keep D C) hitR (fun _ => Or.inl) old d he
  refine ⟨ends.1.trans ?_,keepOld ▸ ends.2⟩
  change w.data.finish (intervalLast D K hit c.val.val)=w.data.start (nextTrue D c.val).val
  rw [nextTrue_point,trueLast_eq_intervalLast D real K (agrees w C zero) hit c]

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.free_iff_exterior

#print axioms PolygonDissection.ExteriorZeroLeaves.outerEquiv

#print axioms PolygonDissection.ExteriorZeroLeaves.outerEquiv_ends
