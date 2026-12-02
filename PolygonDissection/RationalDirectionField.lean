import PolygonDissection.RationalAngleScales

/-! One field for every rational multiple of π at once. Each member
already lies in a finitely generated stage, so the fourth-power obstruction
survives passage to the union. -/
namespace PolygonDissection.RationalDirectionField
noncomputable section

private def generators (s : Finset ℚ) : Set ℝ := {x | x = Real.sqrt 3 ∨
  ∃ q ∈ s, x = Real.cos ((q:ℝ)*Real.pi) ∨ x = Real.sin ((q:ℝ)*Real.pi)}

private def stage (s : Finset ℚ) := Subfield.closure (generators s)

private theorem mono : Monotone stage := by
  intro s t h
  apply Subfield.closure_mono
  rintro x (hx|⟨q,hq,hx⟩)
  · exact Or.inl hx
  · exact Or.inr ⟨q,h hq,hx⟩

def field : Subfield ℝ := ⨆ s, stage s

theorem sqrt_three : Real.sqrt 3 ∈ field :=
  le_iSup stage (∅ : Finset ℚ) (Subfield.subset_closure (Or.inl rfl : Real.sqrt 3 ∈ generators ∅))

theorem trig (q : ℚ) : Real.cos ((q:ℝ)*Real.pi) ∈ field ∧ Real.sin ((q:ℝ)*Real.pi) ∈ field := by
  have h (x : ℝ) (hx : x ∈ generators {q}) : x ∈ field :=
    le_iSup stage {q} (Subfield.subset_closure hx)
  exact ⟨h _ (Or.inr ⟨q,by simp,Or.inl rfl⟩),h _ (Or.inr ⟨q,by simp,Or.inr rfl⟩)⟩

theorem side_not_mem (a : ℝ) (ha : 0 < a) (h4 : 3*a^4 = 16) : a ∉ field := by
  intro h
  have dir : Directed (· ≤ ·) stage := fun s t =>
    ⟨s ∪ t,mono Finset.subset_union_left,mono Finset.subset_union_right⟩
  obtain ⟨s,hs⟩ := (Subfield.mem_iSup_of_directed dir).mp h
  obtain ⟨K,hr,ht,hn,_⟩ := RationalAngleScales.exists_angle_field s.toList a ha h4
  apply hn
  have sub : stage s ≤ K := by
    apply Subfield.closure_le.mpr
    rintro x (rfl|⟨q,hq,hx|hx⟩)
    · exact hr
    · exact hx ▸ (ht q (Finset.mem_toList.mpr hq)).1
    · exact hx ▸ (ht q (Finset.mem_toList.mpr hq)).2
  exact sub hs

end
end PolygonDissection.RationalDirectionField

#print axioms PolygonDissection.RationalDirectionField.side_not_mem
