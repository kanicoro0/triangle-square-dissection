import PolygonDissection.ExteriorRunAssembly

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafLengthAdditivity
open LeafActualVD LeafRealPieces LeafRawDemand LeafActualPairing LeafGeometricPairing LeafPairTransport
open ExteriorChordWinding
open scoped Classical
noncomputable section
set_option maxHeartbeats 1100000

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "L" => LeafPairTransport.Leaf (I T S)
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)
private theorem degree_eq {U W : Type*} (a b : Fintype U) (src dst : U → W) {x y : W} (eq : x=y) :
    @LeafTreeSupport.degree W U a src dst x=@LeafTreeSupport.degree W U b src dst y := by
  cases Subsingleton.elim a b
  cases eq
  rfl

private theorem Assembly.diagram {m X real} (A : Assembly f t s m X real)
    (onto : Function.Bijective real) (fallback : V) :
    ∃ D : EndpointDiagram f t s m, (fun i : Fin m.vertices.size => D.point i)=A.placed.name ∧
      TableRows m (fun k => (D.point k).val) := by
  let pt (k : Nat) : V := if h : k < m.vertices.size then A.placed.name ⟨k,h⟩ else fallback
  have read (i : Fin m.vertices.size) : pt i=A.placed.name i := dif_pos i.isLt
  obtain ⟨tab⟩ := A.inventory pt read
  let D := LeafList.diagram f t s (m:=m) (pt:=pt)
    (fun i j eq => A.placed.name.injective ((read i).symm.trans (eq.trans (read j)))) tab onto
  exact ⟨D,funext read,A.rows pt read⟩

private theorem Assembly.weights {m X real} (A : Assembly f t s m X real) :
    WeightedVertexNames.Covers A.placed.name (fun i : Fin m.vertices.size => m.vertices[i.val]!.weight)
      (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) :=
  PlacedSites.weighted A.placed

theorem Assembly.finish {m X real} (A : Assembly f t s m X real) (onto : Function.Bijective real)
    (fallback : V) (inv : Function.Involutive (LeafActualVD.Is T S)) :
    ∃ D : EndpointDiagram f t s m,
      WeightedVertexNames.Covers (fun i : Fin m.vertices.size => D.point i)
        (fun i => m.vertices[i.val]!.weight) (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) ∧
      TableRows m (fun k => (D.point k).val) ∧ capacity m=true := by
  obtain ⟨D,names,rows⟩ := A.diagram f t s onto fallback
  refine ⟨D,?_,rows,D.capacity f t s inv ?_⟩
  · rw [names]
    exact A.weights f t s
  · intro i
    have named := congrFun names i
    have first := congrArg Site.degree (A.placed.read i)
    refine first.trans ?_
    exact degree_eq _ _ u v named.symm

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.Assembly.finish
