import PolygonDissection.ExteriorWordNaming
import PolygonDissection.CellKernelDirectProfile

namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement CellKernelCount CellOwnerWitness
open CellKernelMarking CellKernelIntervals CellKernelOrders CellKernelWord CellKernelFaces
open CellKernelDirectProfile
open scoped Classical
noncomputable section
variable {X : Set Plane} {P : Fin 3 → Set Plane}
variable (w : Raw (withExterior X P)) (C : Finset Plane)
variable (hits : ∀ i, ∃ d : CellFaceOrder.FaceCell (w.s i), keep w.data C (w.data.start ⟨i,d⟩))
variable (a : Retained w.data (keep w.data C)) (ha : a.val.1=none)

/-- A cyclic table index reads its incoming owner from the real interval.
The switch, both endpoints, and all three owners at a double port refer
to the same named points, including the last-to-first transition. -/
theorem owner_palette (layout : Word)
    (rot : List.IsRotated (word w.data C w.vertices hits a ha w.start_mem_vertices) (letters layout))
    (closed : ∀ i, IsClosed (P i)) :
    ∃ (site : Fin (letters layout).length ≃ OuterDart w.data C)
      (owner : Fin (letters layout).length → Fin 3),
    ∀ j : Fin (letters layout).length,
      let p := w.data.start (site j).val.val
      let k := cyclicNext j
      (decide (p∈C),ports w.data p)=(letters layout).get j ∧
      p∈P (owner j) ∧ p∈P (owner k) ∧
      (owner j=owner k ↔ ports w.data p=0) ∧ (ports w.data p=2 → ∀ i,p∈P i) ∧
      CellKernelFaces.next w.data (keep w.data C) hits (site k).val=(site j).val := by
  obtain ⟨e,letter,step⟩ := boundary_names w C hits a ha layout rot
  have ext (j) := (mem_faceSet w.data (keep w.data C) none (e j).val).mp (e j).property
  have cl (i : Option (Fin 3)) (hi : i≠none) : IsClosed ((withExterior X P) i) := by
    cases i with
    | none => exact (hi rfl).elim
    | some i => exact closed i
  have ends (j) := outer_interval_endpoints w.data C w.vertices hits w.boundary w.exactParams cl (e j).val (ext j)
  have real (j) : ∃ i, (w.data.twin (e j).val.val).1=some i := Option.ne_none_iff_exists'.mp (ends j).1
  choose own read using real
  refine ⟨e,own,fun j => ?_⟩
  dsimp only
  have incoming := (ends j).2.1
  have outgoing := (ends (cyclicNext j)).2.2
  rw [read] at incoming
  rw [step,read] at outgoing
  refine ⟨letter j,incoming,outgoing,?_,?_,step j⟩
  · have h := outer_interval_owner_eq_iff w.data C hits w.rotation (e (cyclicNext j)).val (ext _)
    dsimp only at h
    rw [step,read,read,Option.some.injEq] at h
    exact (eq_comm (a:=own j) (b:=own (cyclicNext j))).trans h
  · intro two i
    obtain ⟨d,loc,id⟩ := double_port_all_owners w.data (by simp) (e j).val.val (ext j) two i
    have atStart := w.start_frontier d
    rw [loc,id] at atStart
    exact (closed i).closure_eq ▸ frontier_subset_closure atStart

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.owner_palette
