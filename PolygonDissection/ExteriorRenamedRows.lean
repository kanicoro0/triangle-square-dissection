import PolygonDissection.ExteriorFixedCheck

namespace PolygonDissection.ExteriorPortWords.Search.Renamed

/-- Source row -> destination row and an optional sign reversal.
Weights are pulled back, so the same positive real lengths are used. -/
abbrev Rows := Array (Nat × Bool)
def signed (z : Bool) (x : ℤ) := if z then -x else x
def pull (r : Rows) (y : Weight) : Weight := r.map fun (i,z) => signed z (entry y i)
def row (r : Rows) (i : Nat) := r[i]?.getD (0,false)

private theorem entry_pull {r : Rows} (y : Weight) {i : Nat} (hi : i<r.size) :
    entry (pull r y) i = signed (row r i).2 (entry y (row r i).1) := by
  simp [entry,pull,row,hi,Array.getElem?_eq_getElem]

def span (r : Rows) (is : List Nat) :=
  is.all (fun j => decide (j<r.size) && !(row r j).2) &&
    decide ((is.map fun i => (row r i).1).Perm is)

private theorem sum_pull {r : Rows} (y : Weight) {is : List Nat} (ok : span r is=true) :
    (is.map (entry (pull r y))).sum=(is.map (entry y)).sum := by
  obtain ⟨bounds,perm⟩ := Bool.and_eq_true_iff.mp ok
  have pr := (of_decide_eq_true perm).map (entry y)
  rw [←pr.sum_eq,List.map_map]
  apply congrArg List.sum
  apply List.map_congr_left
  intro i hi
  obtain ⟨lt,bit⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp bounds i hi)
  rw [entry_pull y (of_decide_eq_true lt)]
  simp only [signed,(Bool.not_eq_true' _).mp bit,Bool.false_eq_true,if_false,Function.comp_apply]

theorem demand_pull {r : Rows} (tr : span r [0,1,2]=true) (sq : span r [3,4,5,6]=true) (y : Weight) :
    triSum (pull r y)=triSum y ∧ sqSum (pull r y)=sqSum y := by
  constructor
  · simpa [triSum,add_assoc] using sum_pull y tr
  · simpa [sqSum,add_assoc] using sum_pull y sq

def rowTest (r : Rows) (a b : Leaf) := decide (a.row<r.size) &&
  decide ((row r a.row).1=b.row) && decide ((a.negative ^^ (row r a.row).2)=b.negative)

theorem value_pull {r : Rows} {a b : Leaf} (ok : rowTest r a b=true) (y : Weight) :
    value y b=value (pull r y) a := by
  simp only [rowTest,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨hi,rw'⟩,sg⟩ := ok
  unfold value
  rw [entry_pull y hi,rw',←sg]
  cases a.negative <;> cases (row r a.row).2 <;> simp [signed]

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.demand_pull
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.value_pull
