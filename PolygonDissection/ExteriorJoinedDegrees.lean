import PolygonDissection.ExteriorFourInventory
import PolygonDissection.ExteriorStarSlots
import Batteries.Tactic.OpenPrivate

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement LeafTrueEdges LeafActualCongruence LeafActualVD
open LeafGeometricPairing LeafActualPairing LeafVertexProjection ExteriorZeroLeaves
open private chord_owners from PolygonDissection.ExteriorStarSlots
noncomputable section
variable {A X Y : Type*} [Finite X] [Finite Y] {P Q : A → Set Plane}
variable (E : EdgeSystem P X) (G : EdgeSystem Q Y) (f : A → RigidMotion)
variable (hf : ∀ i, (f i).toEquiv '' P i=Q i)
local notation "V" => LeafActualVD.V E G
local notation "U" => X ⊕ Y

private def tip (pair : Fin 4 × Fin 4) (b : Bool) := if b then pair.2 else pair.1

private theorem outer_degree [Fintype (Edge E G f)] {kind : JoinCut} {z : Fin 4 → V} {arms : Fin 4 → U}
    (reads : ∀ j, (vertex E G (arms j,false),vertex E G (arms j,true))=(z (kind.ends j).1,z (kind.ends j).2))
    (i j k : Fin 4) (fw : Forward (z i).val.2 (z j).val.2 (z k).val.2)
    (long short : Fin 4) (l r : Bool)
    (ls : tip (kind.ends long) l=i) (le : tip (kind.ends long) (!l)=k)
    (rs : tip (kind.ends short) r=i) (re : tip (kind.ends short) (!r)=j) :
    2 ≤ LeafTreeSupport.degree (src E G f hf) (dst E G f hf) (z i) := by
  have read (a) (b : Bool) : vertex E G (arms a,b)=z (tip (kind.ends a) b) := by
    cases b
    · exact congrArg Prod.fst (reads a)
    · exact congrArg Prod.snd (reads a)
  have longAt := (read long l).trans (congrArg z ls)
  have shortAt := (read short r).trans (congrArg z rs)
  have point (a : Fin 4) (b : Bool) (n : Fin 4) (h : tip (kind.ends a) b=n) :
      (if b then q E G (arms a) else p E G (arms a))=(z n).val.2 := by
    cases b <;> exact congrArg (fun w : ↥V => w.val.2) ((read a _).trans (congrArg z h))
  have pair (a : Fin 4) (b : Bool) (x y : Fin 4) (h : tip (kind.ends a) b=x) (h' : tip (kind.ends a) (!b)=y) :
      sameEnds (p E G (arms a)) (q E G (arms a)) (z x).val.2 (z y).val.2 := by
    cases b
    · exact Or.inl ⟨point a false x h,point a true y h'⟩
    · exact Or.inr ⟨point a false y h',point a true x h⟩
  have same := longAt.trans shortAt.symm
  have disk : placement (arms long)=placement (arms short) := congrArg (fun v : ↥V => v.val.1) same
  rw [←longAt]
  exact slot_degree E G f hf _ _ same (chord_owners E G f _ _ disk l r (pair long l i k ls le) (pair short r i j rs re) fw)

theorem joined_degrees [Fintype (Edge E G f)] (kind : JoinCut) (z : Fin 4 → V) (arms : Fin 4 → U)
    (reads : ∀ j, (vertex E G (arms j,false),vertex E G (arms j,true))=(z (kind.ends j).1,z (kind.ends j).2))
    (one : Forward (z 0).val.2 (z 1).val.2 (z 2).val.2)
    (two : Forward (z 1).val.2 (z 2).val.2 (z 3).val.2) :
    2 ≤ LeafTreeSupport.degree (src E G f hf) (dst E G f hf) (z 0) ∧
    2 ≤ LeafTreeSupport.degree (src E G f hf) (dst E G f hf) (z 3) := by
  cases kind
  · exact ⟨outer_degree E G f hf reads 0 1 3 (two.reverse.join one.reverse).reverse 0 1 false true
      (by decide) (by decide) (by decide) (by decide),
      outer_degree E G f hf reads 3 2 0 (one.join two).reverse 0 3 true false (by decide) (by decide) (by decide) (by decide)⟩
  · exact ⟨outer_degree E G f hf reads 0 1 2 one 0 2 false true (by decide) (by decide) (by decide) (by decide),
      outer_degree E G f hf reads 3 2 1 two.reverse 3 1 false true (by decide) (by decide) (by decide) (by decide)⟩
  · exact ⟨outer_degree E G f hf reads 0 1 2 one 2 0 true false (by decide) (by decide) (by decide) (by decide),
      outer_degree E G f hf reads 3 2 1 two.reverse 1 3 true false (by decide) (by decide) (by decide) (by decide)⟩
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.joined_degrees
