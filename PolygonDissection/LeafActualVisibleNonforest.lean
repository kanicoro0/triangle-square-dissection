import PolygonDissection.LeafActualNonforest
import PolygonDissection.LeafActualOwnerSeeds
import PolygonDissection.LeafCompactForest

/-! Visibility of positive cycle rank on an endpoint left fixed by the
actual exact-overlap involution. The finite names may be chosen afterwards. -/
namespace PolygonDissection.LeafActualVisibleNonforest
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRealPieces
open LeafActualVD LeafActualComponent
noncomputable section

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))

def Visible : Prop :=
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  ∃ d, Is et es d = d ∧ 0 < rankAt et es f (fun _ => rfl) (vertex et es d)

theorem of_witness (hp : ∀ i, SimplePolygon (P i))
    (ct : (⋃ i, P i) = triangle unitAreaSide)
    (cs : (⋃ i, (f i).toEquiv '' P i) = square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (hn : LeafActualNonforest.Witness f t s) : Visible f t s := by
  classical
  let et := piecesOnly t.edges
  let es := piecesOnly s.edges
  by_contra no
  have hw (d) (hd : Is et es d = d) : LeafCompactForest.wood et es f (fun _ => rfl) d :=
    Nat.eq_zero_of_not_pos (fun pos => no ⟨d,hd,pos⟩)
  have hall := LeafCompactForest.all_wood_of_fixed et es f (fun _ => rfl) hw
    (LeafActualOwnerSeeds.owner_cycle t) (LeafActualOwnerSeeds.triangle_seed f t s hp ct cs dt)
  obtain ⟨e,_,pos⟩ := hn
  exact (Nat.ne_of_gt pos) (hall (src et es f (fun _ => rfl) e))

theorem normalized_obstructions (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      LeafActualNonforest.Witness f t s ∧ Visible f t s ∧ LeafActualNonforest.ExceptionalCircuit f t s ∧ LeafActualNonforest.ColoredKernel f t s := by
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,hang⟩ := LeafRawPair.exists_of_normalized h
  obtain ⟨hn,hcirc,hkernel⟩ := LeafActualNonforest.actual_obstructions f t s hp ct cs dt ds hang
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,hn,of_witness f t s hp ct cs dt hn,hcirc,hkernel⟩

theorem normalized_circuit (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      LeafActualNonforest.Witness f t s ∧ Visible f t s ∧ LeafActualNonforest.ExceptionalCircuit f t s := by
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,hn,hv,hcirc,_⟩ := normalized_obstructions h
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,hn,hv,hcirc⟩

theorem of_normalized (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion),
      ∃ t : Raw (withExterior (triangle unitAreaSide) P),
      ∃ s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i, P i) = triangle unitAreaSide ∧
      (⋃ i, (f i).toEquiv '' P i) = square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      LeafActualNonforest.Witness f t s ∧ Visible f t s := by
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,hn,hv,_⟩ := normalized_circuit h
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,hn,hv⟩

/-- Only fixed-endpoint rank coverage is needed by positive-rank consumers.
The names need neither be injective nor enumerate every actual vertex. -/
theorem named_positive {N : Type*} (r : N → ℕ)
    (cover : ∀ d, Is (piecesOnly t.edges) (piecesOnly s.edges) d = d →
      ∃ i, r i = rankAt (piecesOnly t.edges) (piecesOnly s.edges) f (fun _ => rfl)
        (vertex (piecesOnly t.edges) (piecesOnly s.edges) d))
    (h : Visible f t s) : ∃ i, 0 < r i := by
  obtain ⟨d,hd,pos⟩ := h
  obtain ⟨i,hi⟩ := cover d hd
  exact ⟨i,hi ▸ pos⟩

end
end PolygonDissection.LeafActualVisibleNonforest

#print axioms PolygonDissection.LeafActualVisibleNonforest.of_normalized
#print axioms PolygonDissection.LeafActualVisibleNonforest.named_positive

#print axioms PolygonDissection.LeafActualVisibleNonforest.normalized_circuit

#print axioms PolygonDissection.LeafActualVisibleNonforest.normalized_obstructions
