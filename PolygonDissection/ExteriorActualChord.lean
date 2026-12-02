import PolygonDissection.ExteriorRigidChord
import PolygonDissection.LeafTrueEdgeSide
import PolygonDissection.LeafActualVD

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement LeafRawPlacement LeafRigidOrientation LeafActualCongruence
open LeafRealPieces LeafActualPairing LeafActualVD LeafVertexProjection LeafGeometricPairing
open LeafSlotPairing ExteriorBlockPhase

noncomputable section
open scoped Classical
variable {A X Y : Type*} {Q U : A → Set Plane}
variable (E : EdgeSystem Q X) (F : EdgeSystem U Y)

def slotPoint (d : Slot X Y) := (slotVertex E F d).2

def slotArg (d : Slot X Y) := chordArg (slotPoint E F d) (slotPoint E F (flip d))

def slotKey (mirror : Bool) (d : Slot X Y) :=
  d.2 ^^ (placement d.1 && !mirror)

private theorem moved_bit {Z : Type*} {g : Z → Z} {a : Z} (h : g a ≠ a) :
    exactReverse g a = true := by
  classical
  simp [exactReverse,h]

theorem overlap_read (mirror : Bool) (d : Slot X Y) (hn : Is E F d≠d) :
    slotArg E F (Is E F d)=slotArg E F d ∧
    slotKey mirror (Is E F d)= !slotKey mirror d := by
  have other := congrArg Prod.snd (overlap_slot_vertex E F (flip d))
  have same := overlap_slot_vertex E F d
  have disk := congrArg Prod.fst same
  change placement (Is E F d).1=placement d.1 at disk
  rw [← lift_flip] at other
  refine ⟨congrArg₂ chordArg (congrArg Prod.snd same) other,?_⟩
  have ne : I E F d.1 ≠ d.1 := fun h => hn ((exactLift_fixed _ d).mpr h)
  unfold slotKey
  rw [disk]
  change ((d.2 ^^ exactReverse (I E F) d.1) ^^ (placement d.1 && !mirror)) = _
  have rev : exactReverse (I E F) d.1 = true := moved_bit ne
  rw [rev]
  cases d.2 <;> cases placement d.1 <;> cases mirror <;> rfl

variable {P R : Option A → Set Plane} [Fintype A]
variable (t : Raw P) (s : Raw R)
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
variable (f : A → RigidMotion) (hf : ∀ i, (f i).toEquiv '' P (some i)=R (some i))

theorem actual_reverse (ct : ∀ i, IsClosed (P i)) (rt : ∀ i, closure (interior (P i))=P i)
    (cs : ∀ i, IsClosed (R i)) (rs : ∀ i, closure (interior (R i))=R i)
    (x : RealEdges t.edges Option.some) :
    congrReverse T S f hf x = decide (orientation (f ((T).owner x)) ≠ 1) := by
  let y := congrEquiv T S f hf x
  have own := (matchFun_spec T S f hf x).1
  change (S).owner y = (T).owner x at own
  have map : (f ((T).owner x)).toEquiv '' P x.val.val.1 = R y.val.val.1 := by
    have tx := realOwner_spec t.edges Option.some x
    have sy := realOwner_spec s.edges Option.some y
    change x.val.val.1 = some ((T).owner x) at tx
    change y.val.val.1 = some ((S).owner y) at sy
    rw [tx,sy,own,hf]
  have ends := LeafTrueEdgeSide.oriented_ends t ct rt s x.val y.val (f ((T).owner x)) cs rs map
    (matchFun_spec T S f hf x).2
  change ((S).p y,(S).q y) = if orientation (f ((T).owner x)) = 1 then
    ((f ((T).owner x)).toEquiv ((T).p x),(f ((T).owner x)).toEquiv ((T).q x)) else
    ((f ((T).owner x)).toEquiv ((T).q x),(f ((T).owner x)).toEquiv ((T).p x)) at ends
  change decide ((f ((T).owner x)).toEquiv ((T).p x)=(S).q y) = _
  by_cases h : orientation (f ((T).owner x))=1
  · rw [if_pos h] at ends
    have eq : (S).p y = (f ((T).owner x)).toEquiv ((T).p x) := congrArg Prod.fst ends
    rw [← eq]
    simp [((S).edge y).1,h]
  · rw [if_neg h] at ends
    have eq : (S).q y = (f ((T).owner x)).toEquiv ((T).p x) := congrArg Prod.snd ends
    rw [eq]
    simp [h]

end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.actual_reverse
