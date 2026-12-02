import PolygonDissection.ExteriorTraceRead
import PolygonDissection.ExteriorWeightedCover
import PolygonDissection.LeafActualVisibleNonforest
import PolygonDissection.ExteriorGeometricPair

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafActualVD LeafActualComponent LeafGeometricPairing LeafActualPairing LeafSlotPairing LeafPairTransport
open LeafRealPieces LeafCompactMatching LeafVDComponent LeafRawDemand
open scoped Classical
noncomputable section
set_option maxHeartbeats 650000

def endpointIndex (m : Model) (i : Nat) (b : Bool) :=
  if b then m.leaves[i]!.finish else m.leaves[i]!.start

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "L" => LeafPairTransport.Leaf (I T S)
local notation "LS" => LeafPairTransport.Leaf (Is T S)
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)
local notation "key" => LeafCompactMatching.key T S f (fun _ => rfl)
local notation "Cₛ" => Cs T S f (fun _ => rfl)
local notation "Iₛ" => Is T S

/-- One ordered endpoint diagram for component sums, site return, positive
rank and terminal trace classes. Coordinates must agree on the tagged VD. -/
structure EndpointDiagram (m : Model) where
  point : Nat → V
  injective : Function.Injective (fun i : Fin m.vertices.size => point i)
  leaf : Fin m.leaves.length ≃ L
  bound : ∀ i : Fin m.leaves.length, ∀ b, endpointIndex m i b < m.vertices.size
  reads : ∀ i : Fin m.leaves.length, ∀ b, point (endpointIndex m i b)=vertex T S ((leaf i).val,b)

namespace EndpointDiagram
variable {m : Model} (D : EndpointDiagram f t s m)
include D

def slotEdge (a : LS) : L := ⟨a.val.1,(exactLift_fixed _ _).mp a.property⟩
def site (a : LS) := endpointIndex m (D.leaf.symm (slotEdge f t s a)).val a.val.2

theorem site_read (a : LS) : D.point (D.site f t s a)=vertex T S a.val := by
  unfold site
  rw [D.reads,Equiv.apply_symm_apply]
  rfl

theorem same_site (a b : LS) (h : vertex T S a.val=vertex T S b.val) :
    D.site f t s a=D.site f t s b := by
  let i : Fin m.vertices.size := ⟨D.site f t s a,D.bound _ _⟩
  let j : Fin m.vertices.size := ⟨D.site f t s b,D.bound _ _⟩
  change i.val=j.val
  refine congrArg Fin.val (show i=j from ?_)
  apply D.injective
  exact (D.site_read f t s a).trans (h.trans (D.site_read f t s b).symm)

theorem visible_name (h : LeafActualVisibleNonforest.Visible f t s) :
    ∃ i < m.vertices.size, 0<(key (D.point i)).2 := by
  obtain ⟨d,hd,pos⟩ := h
  let a : LS := ⟨d,hd⟩
  refine ⟨D.site f t s a,D.bound _ _,?_⟩
  change 0<rankAt T S f (fun _ => rfl) _
  rw [D.site_read f t s a]; exact pos

theorem endpoint_keys (inv : Function.Involutive Iₛ)
    {i j : Fin m.leaves.length} (ne : i≠j) {b c : Bool}
    (reach : Reach Cₛ Iₛ ((D.leaf i).val,b) ((D.leaf j).val,c)) :
    key (D.point (endpointIndex m i b))=key (D.point (endpointIndex m j c)) ∧
    (endpointIndex m i b=endpointIndex m j c → 0<(key (D.point (endpointIndex m i b))).2) := by
  constructor
  · rw [D.reads,D.reads]
    exact slot_reach_key T S f (fun _ => rfl) reach
  · intro equal
    have same := congrArg D.point equal
    rw [D.reads,D.reads] at same
    let a : LS := ⟨((D.leaf i).val,b),(exactLift_fixed _ _).mpr (D.leaf i).property⟩
    let e : LS := ⟨((D.leaf j).val,c),(exactLift_fixed _ _).mpr (D.leaf j).property⟩
    rw [D.reads]
    apply rank_pos_of_return T S f (fun _ => rfl) inv a e reach _ same
    exact fun eq => ne (D.leaf.injective (Subtype.ext (congrArg (fun z : LS => z.val.1) eq)))

end EndpointDiagram
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.EndpointDiagram.endpoint_keys
#print axioms PolygonDissection.ExteriorPortWords.Search.EndpointDiagram.visible_name
