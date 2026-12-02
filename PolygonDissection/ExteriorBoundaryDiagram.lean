import PolygonDissection.ExteriorDiskLeaves
import PolygonDissection.ExteriorEndpointDiagram
import PolygonDissection.ExteriorLeafUnion

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafActualVD LeafGeometricPairing LeafActualPairing LeafSlotPairing LeafPairTransport
open LeafRealPieces LeafRawDemand ExteriorZeroLeaves ExteriorChordWinding
open scoped Classical
noncomputable section
set_option maxHeartbeats 700000
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "L" => LeafPairTransport.Leaf (I T S)

/-- Read an entire typed leaf list by its numeric positions. This interface
also composes the separate actual exterior cycles with appended run lists. -/
structure LeafList (point : Nat → V) (sites : Nat) (es : List ExteriorPortWords.Leaf) (X : Type*)
    (real : X → L) where
  names : Fin es.length ≃ X
  bound : ∀ i : Fin es.length, ∀ b : Bool, (if b then (es.get i).finish else (es.get i).start) < sites
  read : ∀ i : Fin es.length, ∀ b : Bool, point (if b then (es.get i).finish else (es.get i).start)=
    vertex T S ((real (names i)).val,b)

namespace LeafList
def concatenate {pt : Nat → V} {n : Nat} {as bs : List ExteriorPortWords.Leaf}
    {X Y : Type} {rx : X → L} {ry : Y → L} (left : LeafList f t s pt n as X rx) (right : LeafList f t s pt n bs Y ry) :
    LeafList f t s pt n (as++bs) (Sum X Y) (Sum.elim rx ry) := by
  refine ⟨joinIndices as bs left.names right.names,?_,?_⟩
  ·
    intro j b
    let split := ((finCongr (List.length_append (as:=as) (bs:=bs))).trans finSumFinEquiv.symm)
    obtain ⟨i,rfl⟩ := split.symm.surjective j
    cases i with
    | inl i =>
      change (if b then ((as++bs)[i.val]'_).finish else ((as++bs)[i.val]'_).start) < n
      rw [List.getElem_append_left i.isLt]; exact left.bound i b
    | inr i =>
      change (if b then ((as++bs)[as.length+i.val]'_).finish else ((as++bs)[as.length+i.val]'_).start) < n
      rw [List.getElem_append_right (by omega)]
      simpa using right.bound i b
  ·
    intro j b
    let split := ((finCongr (List.length_append (as:=as) (bs:=bs))).trans finSumFinEquiv.symm)
    obtain ⟨i,rfl⟩ := split.symm.surjective j
    change _=vertex T S ((Sum.elim rx ry ((Equiv.sumCongr left.names right.names) (split (split.symm i)))).val,b)
    rw [Equiv.apply_symm_apply]
    cases i with
    | inl i =>
      change pt (if b then ((as++bs)[i.val]'_).finish else ((as++bs)[i.val]'_).start)=_
      rw [List.getElem_append_left i.isLt]; exact left.read i b
    | inr i =>
      change pt (if b then ((as++bs)[as.length+i.val]'_).finish else ((as++bs)[as.length+i.val]'_).start)=_
      rw [List.getElem_append_right (by omega)]
      simpa using right.read i b

def diagram {m : Model} {pt : Nat → V} (inj : Function.Injective (fun i : Fin m.vertices.size => pt i))
    {X : Type*} {real : X → L} (rows : LeafList f t s pt m.vertices.size m.leaves X real)
    (bij : Function.Bijective real) : EndpointDiagram f t s m where
  point := pt
  injective := inj
  leaf := rows.names.trans (Equiv.ofBijective real bij)
  bound := fun i b => by simpa [endpointIndex,getElem!_pos m.leaves i.val i.isLt] using rows.bound i b
  reads := fun i b => by simpa [endpointIndex,getElem!_pos m.leaves i.val i.isLt] using rows.read i b

/-- The two equalities fix the physical ends of each exterior interval,
including the last interval of each disk. The selected side numbers and
disk tags remain the ones from diskData. -/
def outside {X : Type*} {real : X → L} (pt : Nat → V) (n : Nat)
    (d : Bool) (w : Word) (offset : Nat) (e : Fin (letters w).length ≃ X)
    (bound : ∀ i : Fin (letters w).length, offset+i.val<n)
    (read : ∀ i : Fin (letters w).length, ∀ b : Bool,
      pt (offset+(if b then cyclicNext i else i).val)=vertex T S ((real (e i)).val,b)) :
    LeafList f t s pt n (diskLeaves d w offset) X real where
  names := (finCongr (diskLeaves_length d w offset)).trans e
  bound := by
    intro i b
    let j := finCongr (diskLeaves_length d w offset) i
    have h := diskLeaves_read d w offset j
    rw [getElem!_pos (diskLeaves d w offset) j.val i.isLt] at h
    change (if b then ((diskLeaves d w offset)[j.val]'_).finish else ((diskLeaves d w offset)[j.val]'_).start) < n
    rw [h]; cases b
    · exact bound j
    · exact bound (cyclicNext j)
  read := by
    intro i b
    let j := finCongr (diskLeaves_length d w offset) i
    have h := diskLeaves_read d w offset j
    rw [getElem!_pos (diskLeaves d w offset) j.val i.isLt] at h
    change pt (if b then ((diskLeaves d w offset)[j.val]'_).finish else ((diskLeaves d w offset)[j.val]'_).start)=_
    rw [h]; cases b
    · exact read j false
    · exact read j true
end LeafList
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.LeafList.diagram

#print axioms PolygonDissection.ExteriorPortWords.Search.LeafList.concatenate
