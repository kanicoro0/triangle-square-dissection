import PolygonDissection.LeafRawKernelProfile
import PolygonDissection.LeafRawVDProfile

/-! Name exactly the actual old positions by three disjoint classes.
All data use the same subdivision witness. -/
namespace PolygonDissection.LeafRawVDProfile

open ProblemStatement LeafRawPlacement CellKernelCount CellKernelMarking
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane}
variable (w : Raw Q) (C : Finset Plane)
variable (hc : ∀ p ∈ C, p ∈ w.vertices ∧ onExterior w.data p ∧ degree w.data p = 2)

abbrev Classes := ↥C ⊕ ↥w.exteriorBranches ⊕ ↥w.interiorBranches

def ofClass : Classes w C → Old w C
  | .inl p => ⟨⟨p.val,(hc _ p.property).1⟩,Or.inl p.property⟩
  | .inr (.inl p) => ⟨p.val,Or.inr (by
      obtain ⟨⟨d,hd,ho⟩,hp⟩ := (w.mem_exteriorBranches _).mp p.property
      have h := exterior_ports w.data _ d hd ho
      omega)⟩
  | .inr (.inr p) => ⟨p.val,Or.inr (by
      have he := ((w.mem_interiorBranches _).mp p.property).2
      rw [he])⟩

theorem ofClass_injective : Function.Injective (ofClass w C hc) := by
  have hx (p : ↥w.exteriorBranches) : p.val.val ∉ C := by
    intro hm
    obtain ⟨⟨d,hd,ho⟩,hb⟩ := (w.mem_exteriorBranches _).mp p.property
    have he := exterior_ports w.data _ d hd ho
    have hh := (hc _ hm).2.2
    omega
  have hi (p : ↥w.interiorBranches) : ¬ onExterior w.data p.val.val :=
    ((w.mem_interiorBranches _).mp p.property).1
  intro p q he
  have h := congrArg (fun x : Old w C => x.val.val) he
  rcases p with p | p <;> rcases q with q | q
  · exact congrArg Sum.inl (Subtype.ext h)
  · rcases q with q | q <;> dsimp only [ofClass] at h
    · exact (hx q (h ▸ p.property)).elim
    · exact (hi q (h ▸ (hc _ p.property).2.1)).elim
  · rcases p with p | p <;> dsimp only [ofClass] at h
    · exact (hx p (h.symm ▸ q.property)).elim
    · exact (hi p (h.symm ▸ (hc _ q.property).2.1)).elim
  · rcases p with p | p <;> rcases q with q | q <;> dsimp only [ofClass] at h
    · exact congrArg (fun r => Sum.inr (Sum.inl r)) (Subtype.ext (Subtype.ext h))
    · exact (hi q (h ▸ ((w.mem_exteriorBranches _).mp p.property).1)).elim
    · exact (hi p (h.symm ▸ ((w.mem_exteriorBranches _).mp q.property).1)).elim
    · exact congrArg (fun r => Sum.inr (Sum.inr r)) (Subtype.ext (Subtype.ext h))

def classEquiv (hthree : Fintype.card A = 3) : Classes w C ≃ Old w C :=
  Equiv.ofBijective (ofClass w C hc) ⟨ofClass_injective w C hc, by
    intro p
    rcases (w.old_iff_classes C hthree (fun p hp => (hc p hp).2) p.val).mp p.property with hm | he | hi
    · exact ⟨.inl ⟨p.val.val,hm⟩,Subtype.ext (Subtype.ext rfl)⟩
    · exact ⟨.inr (.inl ⟨p.val,he⟩),Subtype.ext rfl⟩
    · exact ⟨.inr (.inr ⟨p.val,hi⟩),Subtype.ext rfl⟩⟩

end
end PolygonDissection.LeafRawVDProfile

#print axioms PolygonDissection.LeafRawVDProfile.classEquiv
