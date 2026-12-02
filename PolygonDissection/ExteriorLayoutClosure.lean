import PolygonDissection.ExteriorAssemblyFinish
import PolygonDissection.ExteriorZeroClosure

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafSingleFlatLine
open LeafActualVD LeafRealPieces LeafRawDemand LeafActualPairing LeafGeometricPairing LeafPairTransport
open LeafRigidOrientation ExteriorBlockPhase ExteriorChordWinding
open scoped Classical
noncomputable section

/-- Membership is proved using the literal chosen ordered profile and the
same layout derivation; repeated profiles do not require a uniqueness claim. -/
theorem index_of_layout {f : Nat} {profile : ProfileIndex} {ss : List (List Nat)} {m : Model}
    (mem : profile∈recorded f) (choice : ss∈runs (base profile).1 (base profile).2)
    (layout : Layout (base profile).1 ss m) : ∃ i k, lookup f i k=some m := by
  obtain ⟨i,hi⟩ := List.getElem?_of_mem mem
  have selected : m∈modelList profile := List.mem_flatMap.mpr ⟨ss,choice,layout_cover layout⟩
  obtain ⟨k,hk⟩ := List.getElem?_of_mem selected
  exact ⟨i,k,by simp [lookup,hi,hk]⟩

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)

/-- All downstream facts about the chosen model, including capacity and
the endpoint pairing, follow from the finished physical assembly. -/
theorem Assembly.selected {m X real} (A : Assembly f t s m X real)
    (onto : Function.Bijective real)
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    {n : Nat} {profile : ProfileIndex} {ss : List (List Nat)} (mem : profile∈recorded n)
    (choice : ss∈runs (base profile).1 (base profile).2)
    (steps : capacity m=true → Layout (base profile).1 ss m) :
    ∃ i k, lookup n i k=some m ∧ ∃ D : EndpointDiagram f t s m,
      WeightedVertexNames.Covers (fun i : Fin m.vertices.size => D.point i) (fun i => m.vertices[i.val]!.weight)
        (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z:ℤ)-2)) ∧ TableRows m (fun k => (D.point k).val) := by
  obtain ⟨e,_⟩ := triangle_anchor t hp ct dt
  obtain ⟨D,weights,rows,cap⟩ := A.finish f t s onto (vertex T S ((leftLeaf f t s e).val,false))
    (ActualTraceBound.actual_slot_involutive f t s hp ct cs dt ds)
  obtain ⟨i,k,h⟩ := index_of_layout mem choice (steps cap)
  exact ⟨i,k,h,D,weights,rows⟩
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.Assembly.selected
