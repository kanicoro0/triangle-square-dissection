import PolygonDissection.LeafPairTransport

/-! A leaf-to-leaf path has a presentation C,I,C,...,I,C on the
original slots. Complete-overlap steps at fixed leaves can be deleted.
This gives the one-step parity difference without an upper bound on length. -/
namespace PolygonDissection.ExteriorAlternatingPath
open LeafPairTransport

inductive Odd {X : Type*} (C I : X → X) (a : X) : X → Prop where
  | first : Odd C I a (C a)
  | extend {b} : Odd C I a b → I b ≠ b → Odd C I a (C (I b))

private def Seen {X : Type*} (C I : X → X) (a b : X) :=
  b=a ∨ Odd C I a b ∨ ∃ v, Odd C I a v ∧ I v ≠ v ∧ I v=b

theorem odd_of_leaf_reach {X : Type*} {C I : X → X}
    (c : Function.Involutive C) (i : Function.Involutive I)
    {a b : X} (ha : I a=a) (hb : I b=b) (ne : b≠a) (path : Reach C I a b) :
    Odd C I a b := by
  have seen : Seen C I a b := by
    clear hb ne
    induction path with
    | refl => exact Or.inl rfl
    | @tail u v _ step ih =>
      rcases step with rfl|rfl
      · rcases ih with rfl|hp|⟨v,hv,hn,rfl⟩
        · exact Or.inr (Or.inl .first)
        · cases hp with
          | first => exact Or.inl (c _)
          | extend h hn =>
            exact Or.inr (Or.inr ⟨_,h,hn,(c _).symm⟩)
        · exact Or.inr (Or.inl (.extend hv hn))
      · rcases ih with rfl|hp|⟨v,hv,hn,rfl⟩
        · exact Or.inl ha
        · by_cases he : I u = u
          · exact Or.inr (Or.inl (he.symm ▸ hp))
          · exact Or.inr (Or.inr ⟨_,hp,he,rfl⟩)
        · rw [i v]; exact Or.inr (Or.inl hv)
  rcases seen with eq|h|⟨v,hv,_,eq⟩
  · exact (ne eq).elim
  · exact h
  · have same := (i v).symm.trans ((congrArg I eq).trans hb)
    exact same ▸ hv

end PolygonDissection.ExteriorAlternatingPath
#print axioms PolygonDissection.ExteriorAlternatingPath.odd_of_leaf_reach
