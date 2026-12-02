import PolygonDissection.ExteriorActualStar
import PolygonDissection.ExteriorSingleAssembly

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellKernelCount CellKernelMarking CellKernelOrders CellKernelWord
open LeafProjectedArea LeafSingleFlatLine LeafRealPieces LeafActualVD LeafRawDemand LeafActualPairing
open LeafGeometricPairing LeafPairTransport ExteriorChordWinding ExteriorZeroLeaves
open scoped Classical
noncomputable section
set_option maxHeartbeats 950000
set_option maxRecDepth 12000

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)



local notation "L" => LeafPairTransport.Leaf (I T S)

/-- Insert a named star on either disk. The signature retains the
old array names for use by the next stop and both outer endpoints. -/
theorem Assembly.splice_star {m X real center} (A : Assembly f t s m X real)
    (lo : 2 ≤ m.groups) (stop : Fin m.vertices.size) (point : (A.placed.name stop).val=center)
    (a : ActualStar f t s center) :
    ∃ (l r : Option Nat) (n : Model), (∀ i, l=some i → endpoint m [stop.val] i=true) ∧
      (∀ i, r=some i → endpoint m [stop.val] i=true) ∧ addRun m [stop.val] l r 0=some n ∧ n.groups=m.groups+1 ∧
      ∃ B : Assembly f t s n _ (Sum.elim real a.arms), ∀ i : Fin m.vertices.size, ∃ j, j.val=i.val ∧ B.placed.name j=A.placed.name i := by
  have mid : a.y=A.placed.name stop := Subtype.ext (a.mid.trans point.symm)
  obtain ⟨dx,dz⟩ := a.degrees f t s
  exact A.single f t s lo stop a.x a.z a.arms (fun j => mid ▸ a.ends j)
    (mid ▸ a.dx) (mid ▸ a.dz) dx dz (mid ▸ a.distinct) (mid ▸ a.forward)

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.Assembly.splice_star
