import PolygonDissection.ExteriorJoinedStars
import PolygonDissection.ExteriorShortFinish

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafSynchronizedStops
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces CellKernelCount
noncomputable section
open scoped Classical
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "H" => Ends w C
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit
local notation "E" => piecesOnly w.edges

/-- Convert a covering list of actual marked first atoms to a directed
edge enumeration, preserving both their physical ends. -/
theorem read_starts {n : Nat} (start : Fin n → H) (inj : Function.Injective start)
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (w.data.start a.val.val)=3)
    (bound : Nat.card (Pass w C) ≤ 2)
    (valid : ∀ i, let d := start i
      d.val.1≠none ∧ (T d).val.1≠none ∧ stop D K d=true ∧
      (stop D K (N d)=false ∨ stop D K (T d)=false ∨ stop D K (N (T d))=false))
    (onto : ∀ e : Internal w C ext, firstAtom w C e.val ∈ Set.range start) :
    ∃ name : Fin n ≃ Internal w C ext, ∀ i, firstAtom w C (name i).val=start i ∧
      (E).p (name i).val=w.data.start (start i).val ∧
      (E).q (name i).val=shortFinish N (fun d : H => w.data.start d.val) (stop D K) (start i) := by
  let edge (i : Fin n) := (firstStops w C).symm ⟨start i,(valid i).1,(valid i).2.2.1⟩
  have atStart (i : Fin n) : firstAtom w C (edge i)=start i := rfl
  let read (i : Fin n) : Internal w C ext := ⟨edge i,
    (free_iff_local w C ext hX hp cover dis triple _).mpr (Or.inr (by rw [atStart]; exact (valid i).2.2.2)),
    (by rw [atStart]; exact (valid i).2.1)⟩
  refine ⟨Equiv.ofBijective read ⟨fun _ _ h => inj (congrArg (fun e : Internal w C ext => firstAtom w C e.val) h),?_⟩,
    fun i => ⟨rfl,rfl,true_finish w C ext bound (edge i)⟩⟩
  intro e
  obtain ⟨i,h⟩ := onto e
  exact ⟨i,Subtype.ext (firstAtom_injective w C h)⟩

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.read_starts
