import PolygonDissection.ExteriorActualChord
import PolygonDissection.ExteriorAlternatingPath

namespace PolygonDissection.ExteriorChordWinding
open ProblemStatement LeafActualCongruence LeafActualPairing LeafActualVD LeafVertexProjection
open LeafGeometricPairing LeafSlotPairing LeafPairTransport ExteriorAlternatingPath
variable {X Y : Type*} {P U : Fin 3 → Set Plane}
variable (E : EdgeSystem P X) (F : EdgeSystem U Y) (f : Fin 3 → RigidMotion)
variable (hf : ∀ i, (f i).toEquiv '' P i = U i)

private theorem odd_toggle {Z : Type*} {C I : Z → Z} (bit : Z → Bool)
    (c : ∀ v, bit (C v)= !bit v) (i : ∀ v, I v≠v → bit (I v)= !bit v)
    {a b} (path : Odd C I a b) : bit b= !bit a := by
  induction path with
  | first => exact c _
  | extend _ ne ih => rw [c,i _ ne,Bool.not_not,ih]

/-- A common determinant makes every same-placement genuine leaf pair
swap its endpoint bit. Therefore an actual exterior anchor excludes all
common signs before one chooses the mixed charts. -/
theorem common_reverses (mirror : Bool) (orient : ∀ x, congrReverse E F f hf x=mirror)
    (inv : Function.Involutive (Is E F)) {a b : Leaf (I E F)} (rev : Bool)
    (ne : b.val≠a.val) (disk : placement a.val=placement b.val)
    (path : Reach (Cs E F f hf) (Is E F) (a.val,false) (b.val,rev)) : rev=true := by
  have step (d : Slot X Y) : slotKey mirror (Cs E F f hf d) = !slotKey mirror d := by
    rcases d with ⟨u|v,bit⟩ <;> cases bit <;>
      simp [slotKey,Cs,lift,C,revC,across,acrossReverse,placement,orient] <;>
      cases mirror <;> rfl
  have alt := odd_of_leaf_reach (Cs_involutive E F f hf) inv
    ((exactLift_fixed _ _).mpr a.property) ((exactLift_fixed _ _).mpr b.property)
    (fun h => ne (congrArg Prod.fst h)) path
  have key := odd_toggle (slotKey mirror) step (fun d hn => (overlap_read E F mirror d hn).2) alt
  simp only [slotKey,disk] at key
  cases rev <;> cases placement b.val <;> cases mirror <;> simp_all

end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.common_reverses
