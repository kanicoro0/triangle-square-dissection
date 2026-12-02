import PolygonDissection.LeafActualPassCount

/-! Every separating field for the matrices singles out exactly two
real passes. Orbit parity is on actual affine lines with their tags. -/
namespace PolygonDissection.LeafTwoExceptionalLines
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafSingleFlatLine LeafFieldLine
open LeafAffineLineParity LeafProjectedArea LeafRawTargetProfile
open scoped BigOperators Classical
noncomputable section

variable {A : Type*} [Fintype A] {Q U : Option A → Set Plane}
abbrev All (t : Raw Q) (s : Raw U) (T S : Finset Plane) := Pass t T ⊕ Pass s S
def site (t : Raw Q) (s : Raw U) (T S : Finset Plane) : All t s T S → Bool × Set Plane :=
  Sum.elim (fun a => (false,support t a.val.val)) (fun a => (true,support s a.val.val))

private theorem indicator_card {X : Type*} [Fintype X] (P : X → Prop) :
    (Nat.card {x // P x} : ZMod 2) = ∑ x, if P x then 1 else 0 := by
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype,Finset.card_filter]
  push_cast
  simp

theorem even_orbit (t : Raw Q) (s : Raw U) (T S : Finset Plane)
    (ct : Covers t T) (cs : Covers s S) (f : A → RigidMotion)
    (hf : ∀ i, (f i).toEquiv '' Q (some i)=U (some i))
    (P : Bool × Set Plane → Prop)
    (transport : ∀ i L, P (true,(f i).toEquiv '' L) ↔ P (false,L))
    (ot : ∀ a : Ends t T, a.val.1=none → ¬ P (false,support t a.val))
    (os : ∀ a : Ends s S, a.val.1=none → ¬ P (true,support s a.val)) :
    2 ∣ Nat.card {x // P (site t s T S x)} := by
  classical
  let m (b : Bool) (L : Set Plane) : ZMod 2 := if P (b,L) then 1 else 0
  have h := total_congr t s f hf (m false) (m true) (fun i L => by simp only [m,transport i L])
  have th := (count_boundary t T ct (m false)).trans (zero_exterior t T (m false) (fun a e => if_neg (ot a e)))
  have sh := (count_boundary s S cs (m true)).trans (zero_exterior s S (m true) (fun a e => if_neg (os a e)))
  have eq := th.symm.trans (h.trans sh)
  apply (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).mp
  rw [indicator_card,Fintype.sum_sum_type]
  change (∑ a, passValue t T (m false) a)+(∑ a, passValue s S (m true) a)=0
  rw [eq,← two_mul,show (2 : ZMod 2)=0 by decide,zero_mul]

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
variable (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i, P i)=triangle unitAreaSide)
variable (cs : (⋃ i, (f i).toEquiv '' P i)=square 1)
variable (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
variable (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
variable (K : Subfield ℝ) (hk : Real.sqrt 3 ∈ K) (hm : ∀ i, MatrixOver K (f i)) (miss : unitAreaSide ∉ K)
local notation "pos" => site t s triangleCorners squareCorners
abbrev Exceptional := {x // ¬ Defined K (pos x).2}

include hp ct cs dt ds hk hm miss in
theorem exactly_two : Nat.card (Exceptional f t s K) = 2 := by
  classical
  have tcp : Covers t triangleCorners := fun d e h => (triangle_stop_iff t d e).mp h
  have scp : Covers s squareCorners := fun d e h => (square_stop_iff s d e).mp h
  have e := even_orbit t s triangleCorners squareCorners tcp scp f (fun _ => rfl)
    (fun z => ¬ Defined K z.2) (fun i L => not_congr (defined_image K (f i) (hm i) L))
    (fun a he no => no ((dart K t _).mpr (exterior_triangle_direction K t ⟨_,hk⟩ rfl _ he)))
    (fun a he no => no ((dart K s _).mpr (exterior_square_direction K s _ he)))
  change 2 ∣ Nat.card (Exceptional f t s K) at e
  have le : Nat.card (Exceptional f t s K) ≤ 3 := by
    apply le_trans _ (LeafActualPassCount.at_most_three f t s hp ct cs dt ds)
    exact Nat.card_le_card_of_injective Subtype.val Subtype.val_injective
  have nz : Nonempty (Exceptional f t s K) := by
    by_contra hn
    have all (x) : Defined K (pos x).2 := by by_contra h; exact hn ⟨⟨x,h⟩⟩
    exact miss (side_mem_of_flat_control f t s hp ct cs dt ds K hk hm
      (LeafSingleFlatScale.incoming t triangleCorners tcp K (fun a => all (.inl a)))
      (LeafSingleFlatScale.incoming s squareCorners scp K (fun a => all (.inr a))))
  have positive := Nat.card_pos_iff.mpr ⟨nz,inferInstance⟩
  omega

theorem field_invariant {K : Subfield ℝ} {x y : Bool × Set Plane}
    {f : A → RigidMotion} (hm : ∀ i, MatrixOver K (f i)) (e : Reaches f x y) :
    Defined K x.2 ↔ Defined K y.2 := by
  induction e with
  | rel x y h =>
    obtain ⟨i,_,_,eq⟩ := h
    rw [eq,defined_image K (f i) (hm i)]
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ left right => exact left.trans right

include hp ct cs dt ds hk hm miss in
theorem same_orbit (x y : Exceptional f t s K) : Reaches f (pos x.val) (pos y.val) := by
  classical
  by_contra no
  have ne : y≠x := fun eq => no (eq ▸ Relation.EqvGen.refl _)
  have n := exactly_two f t s hp ct cs dt ds K hk hm miss
  obtain ⟨u,_,only⟩ := (Nat.card_eq_two_iff' x).mp n
  let test (z) := Reaches f (pos x.val) z
  have missOrbit (z) (hz : test z) : ¬ Defined K z.2 :=
    fun h => x.property ((field_invariant hm hz).mpr h)
  have even := even_orbit t s triangleCorners squareCorners
    (fun d e h => (triangle_stop_iff t d e).mp h) (fun d e h => (square_stop_iff s d e).mp h)
    f (fun _ => rfl) test (fun i L => by
      have step : Reaches f (false,L) (true,(f i).toEquiv '' L) := .rel _ _ ⟨i,rfl,rfl,rfl⟩
      exact ⟨fun h => .trans _ _ _ h (.symm _ _ step),fun h => .trans _ _ _ h step⟩)
    (fun a he hz => missOrbit _ hz ((dart K t _).mpr (exterior_triangle_direction K t ⟨_,hk⟩ rfl _ he)))
    (fun a he hz => missOrbit _ hz ((dart K s _).mpr (exterior_square_direction K s _ he)))
  have onlyX (z) (hz : test (pos z)) : z=x.val := by
    let e : Exceptional f t s K := ⟨z,missOrbit _ hz⟩
    by_cases eq : e=x
    · exact congrArg Subtype.val eq
    have same : e=y := (only e eq).trans (only y ne).symm
    exact (no (show test (pos y.val) from (congrArg Subtype.val same) ▸ hz)).elim
  let X := {z // test (pos z)}
  letI : Unique X := ⟨⟨⟨x.val,.refl _⟩⟩,fun z => Subtype.ext (onlyX z.val z.property)⟩
  change 2 ∣ Nat.card X at even
  rw [Nat.card_unique] at even
  omega

end
end PolygonDissection.LeafTwoExceptionalLines
#print axioms PolygonDissection.LeafTwoExceptionalLines.exactly_two

#print axioms PolygonDissection.LeafTwoExceptionalLines.same_orbit
