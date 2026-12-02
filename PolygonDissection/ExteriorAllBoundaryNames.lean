import PolygonDissection.ExteriorExactStarts
import PolygonDissection.ExteriorWordNaming

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafSynchronizedStops CellKernelOrders
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces CellKernelCount CellKernelMarking
open CellKernelWord CellOwnerWitness ExteriorPortWords
noncomputable section
open scoped Classical
set_option maxHeartbeats 700000

variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "Edges" => RealEdges w.edges (Option.some : Fin 3 → Option (Fin 3))
local notation "H" => Ends w C
local notation "E" => piecesOnly w.edges
local notation "hit" => augmentedHits w C ext
local notation "N" => CellBoundaryTrueReadout.facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit

abbrev Outside := {e : Edges // FreeEdge w e ∧ (T (firstAtom w C e)).val.1=none}

theorem all_boundary_names
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (w.data.start a.val.val)=3)
    (inside : ∀ a : Pass w C, ¬onExterior D (w.data.start a.val.val))
    (old : ∀ d : Occurrence w.n w.s, d.1=none → K (w.data.start d) → keep D C (w.data.start d))
    (hits : ∀ i, ∃ d : CellFaceOrder.FaceCell (w.s i), keep D C (w.data.start ⟨i,d⟩))
    {n : Nat} (site : Fin n ≃ OuterDart D C)
    (step : ∀ j, next D (keep D C) hits (site (cyclicNext j)).val=(site j).val) :
    ∃ name : Fin n ≃ Outside w C ext, ∀ j,
      (E).p (name j).val=w.data.start (site j).val.val ∧
      (E).q (name j).val=w.data.start (site (cyclicNext j)).val.val := by
  let twin := kernelTwin_involutive D K hit (augmented_degree_two D C)
  let raw (d : OuterDart D C) : H := ⟨d.val.val,Or.inl d.val.property⟩
  have out (d : OuterDart D C) : (raw d).val.1=none := (mem_faceSet D (keep D C) none d.val).mp d.property
  have near (d : H) (border : onExterior D (w.data.start d.val)) : stop D K d=true := by
    cases h : stop D K d
    · exact (inside ⟨d,h⟩ border).elim
    · rfl
  have st (d : H) : w.data.start (N d).val=w.data.finish (intervalLast D K hit d.val) := next_point D K hit d
  have ends (d : OuterDart D C) := reverse_endpoints D K hit (augmented_degree_two D C) (raw d)
  have outside (d : OuterDart D C) :
      onExterior D (w.data.start (T (raw d)).val) ∧ onExterior D (w.data.start (N (T (raw d))).val) := by
    refine ⟨⟨(N (raw d)).val,(st _).trans (ends d).1.symm,(next_owner D K hit _).trans (out d)⟩,
      ⟨(raw d).val,((st _).trans (ends d).2).symm,out d⟩⟩
  let edge (d : OuterDart D C) : Edges := (firstStops w C).symm ⟨T (raw d),
    fun h => kernelTwin_other D K hit (raw d) (h.trans (out d).symm),near _ (outside d).1⟩
  have atom (d : OuterDart D C) : firstAtom w C (edge d)=T (raw d) := rfl
  have border (d : OuterDart D C) : (T (firstAtom w C (edge d))).val.1=none := by rw [atom,twin,out]
  let map (d : OuterDart D C) : Outside w C ext :=
    ⟨edge d,(free_iff_local w C ext hX hp cover dis triple _).mpr (Or.inl (border d)),border d⟩
  have inject : Function.Injective map := by
    intro d e h
    have id := congrArg (fun v : Outside w C ext => T (firstAtom w C v.val)) h
    change T (T (raw d))=T (T (raw e)) at id
    rw [twin,twin] at id
    exact Subtype.ext (Subtype.ext (congrArg (fun a : H => a.val) id))
  have onto : Function.Surjective map := by
    intro y
    let d := T (firstAtom w C y.val)
    let z : OuterDart D C := ⟨⟨d.val,old _ y.property.2 d.property⟩,(mem_faceSet ..).mpr y.property.2⟩
    exact ⟨z,Subtype.ext (firstAtom_injective w C (twin _))⟩
  let adj : Equiv.Perm (Fin n) := match n with
    | 0 => Equiv.refl _
    | k+1 => Equiv.addRight (1 : Fin (k+1))
  have nextIndex (k : Fin n) : adj k=cyclicNext k := by
    cases n with
    | zero => exact Fin.elim0 k
    | succ n =>
      apply Fin.ext
      change (k.val+1%(n+1))%(n+1)=_
      rw [Nat.add_mod_mod]; rfl
  refine ⟨(adj.trans site).trans (Equiv.ofBijective map ⟨inject,onto⟩),fun j => ?_⟩
  change (E).p (edge (site (adj j)))=_ ∧ (E).q (edge (site (adj j)))=_
  rw [nextIndex]
  let d := site (cyclicNext j)
  have same := exterior_intervalLast_eq D K hit (keep D C) hits (fun _ => Or.inl) old (raw d) (out d)
  have loc := congrArg (fun q : Retained D (keep D C) => w.data.start q.val) (step j)
  change w.data.start (next D (keep D C) hits d.val).val=w.data.start (site j).val.val at loc
  rw [next_point] at loc
  have last := atom_finish w C ext (edge d) (near _ (outside d).2)
  exact ⟨(ends d).1.trans ((congrArg w.data.finish same).trans loc),last.trans (ends d).2⟩

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.all_boundary_names
