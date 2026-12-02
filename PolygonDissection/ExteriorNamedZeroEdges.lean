import PolygonDissection.ExteriorWordNaming
import Batteries.Tactic.OpenPrivate
namespace PolygonDissection.ExteriorPortWords
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellOwnerWitness CellKernelIntervals CellKernelOrders CellKernelMarking CellKernelWord CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafRealPieces ExteriorZeroLeaves
open private nextEquiv nextEquiv_apply from PolygonDissection.ExteriorWordNaming
noncomputable section
variable {A : Type*} [Fintype A] {X : Set Plane} {P : A → Set Plane}
variable (w : Raw (withExterior X P)) (C : Finset Plane)
variable (hits : ∀ i, ∃ d : CellFaceOrder.FaceCell (w.s i), (keep w.data C) (w.data.start ⟨i,d⟩))
theorem zero_names_at {n : Nat} (site : Fin n ≃ OuterDart w.data C)
    (step : ∀ j, CellKernelFaces.next w.data (keep w.data C) hits (site (cyclicNext j)).val=(site j).val)
    (ext : Covers w C) (zero : Nat.card (Pass w C)=0)
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X)
    (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (old : ∀ d : Occurrence w.n w.s, d.1=none → augmented w.data C (w.data.start d) →
      keep w.data C (w.data.start d)) :
    ∃ name : Fin n ≃ {e // FreeEdge w e}, ∀ j,
      (piecesOnly w.edges).p (name j).val=w.data.start (site j).val.val ∧
      (piecesOnly w.edges).q (name j).val=w.data.start (site (cyclicNext j)).val.val := by
  let e := outerEquiv w C ext zero hX hp cover dis old
  let name := ((nextEquiv _).trans site).trans e.symm
  refine ⟨name,?_⟩
  intro j
  have ej : e (name j)=site (cyclicNext j) := by simp [name,nextEquiv_apply]
  have real := outerEquiv_ends w C ext zero hX hp cover dis old hits (name j)
  change w.data.start (e (name j)).val.val=_ ∧
    w.data.finish (intervalLast w.data (keep w.data C) hits (e (name j)).val.val)=_ at real
  rw [ej] at real
  refine ⟨real.2.symm.trans ?_,real.1.symm⟩
  have start := congrArg (fun d : Retained w.data (keep w.data C) => w.data.start d.val) (step j)
  change w.data.start (kernelRho w.data _ (kernelTwin w.data _ hits (site (cyclicNext j)).val)).val=_ at start
  rwa [kernel_successor,w.data.phi_endpoint] at start

end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.zero_names_at
