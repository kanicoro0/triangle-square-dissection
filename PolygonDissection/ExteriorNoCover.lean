import PolygonDissection.ExteriorSparseReplay

namespace PolygonDissection.ExteriorPortWords.Search
namespace NoCover

/-- A square partial cannot rescue any triangle partial containing the
first pivot if it has nonpositive excess and charge divisible by three.
Only vertex data occur in this test. -/
def test (m : Model) :=
  let pivot := lowMask (fullMask m.vertices.size)
  pivot != 0 &&
    (partials m (indices m true)).all (fun q =>
      q.bits &&& pivot == 0 && q.charge%3 == 0 && q.excess≤0) &&
    (partials m (indices m false)).all (fun a =>
      a.bits &&& pivot == 0 || a.charge%3 != 0 || a.excess < -2)

theorem first_impossible {m : Model} (h : test m=true) {b}
    (admit : blockAt m b.bits=some b) (next : possible m.leaves.length (fullMask m.vertices.size) [] b=true) : False := by
  let a := partOf m b.bits (indices m false)
  let q := partOf m b.bits (indices m true)
  let pivot := lowMask (fullMask m.vertices.size)
  obtain ⟨⟨nz,squares⟩,tris⟩ := (Bool.and_eq_true_iff.mp h).imp_left Bool.and_eq_true_iff.mp
  have l := List.all_eq_true.mp tris a (partials_cover ..)
  have r := List.all_eq_true.mp squares q (partials_cover ..)
  simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at r
  simp only [Bool.or_eq_true,beq_iff_eq,bne_iff_ne,decide_eq_true_eq] at l
  have pivoted : b.bits &&& pivot ≠ 0 :=
    bne_iff_ne.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp next).1).1
  change blockOf m a q=some b at admit
  unfold blockOf at admit
  dsimp only [Id.run] at admit
  split_ifs at admit with bad even <;> try contradiction
  have eq := Option.some.inj admit
  rw [← eq] at pivoted
  simp only [Bool.or_eq_true,beq_iff_eq,bne_iff_ne,decide_eq_true_eq,not_or,not_not] at bad
  change (a.bits ||| q.bits) &&& pivot ≠ 0 at pivoted
  rw [Nat.and_distrib_right,r.1.1,Nat.or_zero] at pivoted
  rcases l with (empty|charge)|low
  · exact pivoted empty
  · exact charge (by have := r.1.2; have := bad.1.1.2; omega)
  · exact bad.1.2 (by have := r.2; omega)

theorem excluded {m : Model} (h : test m=true) (b : Ban) : ¬Candidate m b := by
  rintro ⟨bs,ps,co,_,_,_⟩
  have nz := bne_iff_ne.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp h).1).1
  have nonempty : fullMask m.vertices.size≠0 := fun e => nz (by rw [e]; rfl)
  generalize remEq : fullMask m.vertices.size=rem at co
  generalize kEq : m.vertices.size=k at co
  cases co with
  | done => contradiction
  | step _ admit next _ => exact first_impossible h admit (remEq ▸ next)

/-- Index a batch by the original lookup. A miss makes the Boolean false.
Only the profile/layout projections are used by checkedBatch. -/
def recordsAt (f i : Nat) (ks : List Nat) : List Record :=
  ks.map fun k => ⟨i,k,(lookup f i k).getD default,[]⟩

def batch (f i : Nat) (ks : List Nat) :=
  ks.all fun k => (lookup f i k).any test

theorem batch_excluded {f i ks} (checked : batch f i ks=true) {r} (hr : r∈recordsAt f i ks)
    {m b} (hm : lookup f r.profile r.layout=some m) : ¬Candidate m b := by
  obtain ⟨k,mem,rfl⟩ := List.mem_map.mp hr
  change lookup f i k=some m at hm
  have h := List.all_eq_true.mp checked k mem
  exact excluded (by simpa only [hm,Option.any_some] using h) b

end NoCover
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.NoCover.excluded
