import PolygonDissection.LeafRawPlacement
import PolygonDissection.LeafActualRibbon

/-! Intrinsic coordinates for actual endpoint slots.  An endpoint is
a matched angle, a placement bit, and one of the two arms at the
triangle occurrence of that angle. Congruence changes only the
placement bit, also for reflected owners. -/
namespace PolygonDissection.LeafRibbonCoordinates
open Set ProblemStatement LeafRawPlacement LeafRealPieces LeafActualCongruence
open LeafActualVD LeafTrueRuns LeafTruePermutation LeafRawBridge
open LeafVDCornerCoverage LeafVDAngleBalance LeafGeometricPairing
noncomputable section

variable {A : Type*} [Fintype A] {QT QS : Option A → Set Plane}
variable (t : Raw QT) (s : Raw QS) (f : A → RigidMotion)
variable (hf : ∀ i, (f i).toEquiv '' QT (some i) = QS (some i))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "X" => RealEdges t.edges Option.some
local notation "Y" => RealEdges s.edges Option.some
local notation "E" => Edge T S f
local notation "C" => Cs T S f hf

def nextPiece (x : X) : X :=
  ⟨nextTrue t.data x.val,by
    obtain ⟨i,hi⟩ := x.property
    exact ⟨i,(nextTrue_owner t.data x.val).trans hi⟩⟩

theorem nextPiece_bijective : Function.Bijective (nextPiece t) := by
  have inj : Function.Injective (nextPiece t) := fun _ _ h =>
    Subtype.ext (nextTrue_injective t.data (congrArg Subtype.val h))
  exact ⟨inj,Finite.surjective_of_injective inj⟩

def atSource (k : Bool) (x : X) : E := edge T S f (.inl x,k)

private theorem nextOwner (x : X) : (piecesOnly t.edges).owner (nextPiece t x) = (piecesOnly t.edges).owner x := by
  apply Option.some.inj
  exact ((realOwner_spec t.edges Option.some (nextPiece t x)).symm.trans
    (nextTrue_owner t.data x.val)).trans (realOwner_spec t.edges Option.some x)

include hf in
theorem source_bijective (k : Bool) : Function.Bijective (atSource t s f k) := by
  have bij : Function.Bijective (atSource t s f false) := by
    constructor
    · intro x y eq
      have h := congrArg Subtype.val eq
      have ho : (piecesOnly t.edges).owner x = (piecesOnly t.edges).owner y := congrArg Prod.fst h
      have hp : t.data.start x.val.val = t.data.start y.val.val := congrArg Prod.snd h
      have hs := ((realOwner_spec t.edges Option.some x).trans (congrArg Option.some ho)).trans
        (realOwner_spec t.edges Option.some y).symm
      exact Subtype.ext (Subtype.ext (raw_owner_start_injective t.data _ _ hs hp))
    · intro e
      obtain ⟨x,ho,hp⟩ := t.piece_start _ _ (edgeCorner T S f hf e).property
      exact ⟨x,Subtype.ext (Prod.ext ho hp)⟩
  cases k with
  | false => exact bij
  | true =>
    have eq : atSource t s f true = (atSource t s f false) ∘ nextPiece t := by
      funext x
      exact Subtype.ext (Prod.ext (nextOwner t x).symm rfl)
    rw [eq]
    exact bij.comp (nextPiece_bijective t)

def arm (d : Slot X Y) := if placement d.1 then (C d).2 else d.2
def coord (d : Slot X Y) : RibbonThreeOwners.Flag E :=
  ((edge T S f d,placement d.1),arm t s f hf d)

theorem coord_congr (d : Slot X Y) : coord t s f hf (C d) =
    (((coord t s f hf d).1.1,!(coord t s f hf d).1.2),(coord t s f hf d).2) := by
  have he : edge T S f (C d) = edge T S f d := Subtype.ext (Cs_label T S f hf d)
  unfold coord arm
  rw [he,Cs_placement,Cs_involutive T S f hf d]
  cases placement d.1 <;> rfl

theorem coord_source (x : X) (k : Bool) :
    coord t s f hf (.inl x,k) = ((atSource t s f k x,false),k) := rfl

def sourceSlot (e : E) (k : Bool) : Slot X Y :=
  (.inl ((Equiv.ofBijective (atSource t s f k) (source_bijective t s f hf k)).symm e),k)

def slots (u : RibbonThreeOwners.Flag E) : Slot X Y :=
  if u.1.2 then C (sourceSlot t s f hf u.1.1 u.2) else sourceSlot t s f hf u.1.1 u.2

theorem read_source (e : E) (k : Bool) :
    coord t s f hf (sourceSlot t s f hf e k) = ((e,false),k) := by
  let equiv := Equiv.ofBijective _ (source_bijective t s f hf k)
  exact congrArg (fun z : E => ((z,false),k)) (equiv.apply_symm_apply e)

theorem read_slots (u : RibbonThreeOwners.Flag E) : coord t s f hf (slots t s f hf u) = u := by
  rcases u with ⟨⟨e,k⟩,j⟩
  cases k
  · exact read_source t s f hf e j
  · change coord t s f hf (C (sourceSlot t s f hf e j)) = _
    rw [coord_congr,read_source]
    rfl

private theorem write_source (x : X) (k : Bool) :
    slots t s f hf (coord t s f hf (.inl x,k)) = (.inl x,k) := by
  change (Sum.inl ((Equiv.ofBijective _ (source_bijective t s f hf k)).symm
    (atSource t s f k x)),k) = _
  exact congrArg (fun z : X => ((Sum.inl z : X ⊕ Y),k))
    ((Equiv.ofBijective _ (source_bijective t s f hf k)).symm_apply_apply x)

theorem write_slots (d : Slot X Y) : slots t s f hf (coord t s f hf d) = d := by
  have switch (d : Slot X Y) : slots t s f hf (coord t s f hf (C d)) =
      C (slots t s f hf (coord t s f hf d)) := by
    rw [coord_congr]
    unfold slots
    cases (coord t s f hf d).1.2 <;> simp [Cs_involutive T S f hf _]
  rcases d with ⟨x,k⟩
  cases x with
  | inl x => exact write_source t s f hf x k
  | inr y =>
    let d : Slot X Y := (.inr y,k)
    have hd : ∃ x j, C d = (.inl x,j) := by
      have h := Cs_placement T S f hf d
      rcases h' : C d with ⟨x,j⟩
      cases x with
      | inl x => exact ⟨x,j,rfl⟩
      | inr v => rw [h'] at h; contradiction
    obtain ⟨x,j,eq⟩ := hd
    change slots t s f hf (coord t s f hf d) = d
    calc
      _ = slots t s f hf (coord t s f hf (C (C d))) := by rw [Cs_involutive T S f hf d]
      _ = C (slots t s f hf (coord t s f hf (C d))) := switch _
      _ = C (C d) := by rw [eq,write_source]
      _ = d := Cs_involutive T S f hf d

def flagEquiv : Slot X Y ≃ RibbonThreeOwners.Flag E :=
  ⟨coord t s f hf,slots t s f hf,write_slots t s f hf,read_slots t s f hf⟩

end
end PolygonDissection.LeafRibbonCoordinates
#print axioms PolygonDissection.LeafRibbonCoordinates.flagEquiv
#print axioms PolygonDissection.LeafRibbonCoordinates.coord_congr
