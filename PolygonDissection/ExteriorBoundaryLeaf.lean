import PolygonDissection.ExteriorZeroLeaves

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelCount CellKernelMarking CellKernelIntervals CellKernelOrders CellBoundaryTrueReadout
open CellOwnerWitness CellKernelWord CellAngularFiber LeafRigidCorners CellBoundaryChain CellKernelFaces
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafTrueRunSegments
open LeafSynchronizedStops LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces
open LeafAngleDemand CellAngleAccounting

noncomputable section
open scoped Classical BigOperators
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "E" => piecesOnly w.edges
local notation "Edges" => RealEdges w.edges (Option.some : Fin 3 → Option (Fin 3))

/-- No bound on interior passes is needed to identify the actual free true
edge opposite an exterior interval, with the two directed ends reversed. -/
theorem exterior_interval_leaf (ext : Covers w C)
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X)
    (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (inside : ∀ a : Pass w C, ¬ onExterior D (w.data.start a.val.val))
    (a : Ends w C) (outside : a.val.1=none) :
    ∃ e : {e : Edges // FreeEdge w e},
      (E).p e.val=w.data.finish (intervalLast D K (augmentedHits w C ext) a.val) ∧ (E).q e.val=w.data.start a.val := by
  let h := augmentedHits w C ext
  let b := kernelTwin D K h a
  let nxt := CellKernelFaces.next D K h
  have startNext (u : Ends w C) : w.data.start (nxt u).val=w.data.finish (intervalLast D K h u.val) := by
    change w.data.start (kernelRho D K (kernelTwin D K h u)).val=_
    rw [kernel_successor,w.data.phi_endpoint]
  have nextOwner (u : Ends w C) : (nxt u).val.1=u.val.1 := next_owner D K h u
  have owner : b.val.1≠none := outside ▸ kernelTwin_other D K h a
  have ends := reverse_endpoints D K h (augmented_degree_two D C) a
  have corner (u : Ends w C) (real : u.val.1≠none) (border : onExterior D (w.data.start u.val)) :
      trueCorner (withExterior X P u.val.1) (w.data.start u.val) := by
    apply Classical.byContradiction
    intro no
    exact inside ⟨u,by simp [stop,real,no]⟩ border
  have left := corner b owner ⟨(nxt a).val,(startNext a).trans ends.1.symm,(nextOwner a).trans outside⟩
  have right := corner (nxt b) (fun he => owner ((nextOwner b).symm.trans he))
    ⟨a.val,(ends.2.symm.trans (startNext b).symm),outside⟩
  rw [nextOwner,startNext] at right
  have last := retained_is_true D K h b (fun d hd ht => augmented_true D C d (hd ▸ owner) ht) left right
  let e : Edges := (realTrueEquiv D w.edges (fun _ => rfl)).symm ⟨⟨b.val,left⟩,owner⟩
  have finish : (E).q e=w.data.start a.val := by
    change w.data.start (nextTrue D ⟨b.val,left⟩).val=_
    rw [nextTrue_point,last]; exact ends.2
  have start : (E).p e=w.data.finish (intervalLast D K h a.val) := ends.1
  refine ⟨⟨e,exterior_free w hX hp cover dis e ?_⟩,start,finish⟩
  rw [start,finish,segment_symm]
  simpa only [outside] using retained_frontier w C ext a

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.exterior_interval_leaf
