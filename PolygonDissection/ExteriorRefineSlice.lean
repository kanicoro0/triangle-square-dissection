import PolygonDissection.ExteriorSlicedReplay

namespace PolygonDissection.ExteriorPortWords.Search

private theorem residue_halves (a n : Nat) (hn : 0 < n) :
    a%(n+n)=a%n ∨ a%(n+n)=a%n+n := by
  let u := a%(n+n)
  have hu : u<n+n := Nat.mod_lt _ (by omega)
  have e : u%n=a%n := Nat.mod_mod_of_dvd a ⟨2,by omega⟩
  by_cases h : u<n
  · left; exact (Nat.mod_eq_of_lt h).symm.trans e
  · right
    rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)] at e
    omega

/-- Refine only the residue that exceeded memory. All sibling proofs remain
valid, including a checked ancestor from a different depth on the same ban. -/
theorem slice_of_halves {m ys ban n r} (hn : 0 < n)
    (lo : sliceCheck m ys ban (n+n) r=true)
    (hi : sliceCheck m ys ban (n+n) (r+n)=true) : sliceCheck m ys ban n r=true := by
  unfold sliceCheck at *
  dsimp only at *
  cases h : m.vertices.size with
  | zero => simp
  | succ k =>
    rw [h] at lo hi
    apply List.all_eq_true.mpr
    intro b hb
    by_cases he : (b.bits/2)%n=r
    · obtain l|l := residue_halves (b.bits/2) n hn
      · simpa [l,he] using List.all_eq_true.mp lo b hb
      · simpa [l,he] using List.all_eq_true.mp hi b hb
    · simp [he]

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.slice_of_halves
