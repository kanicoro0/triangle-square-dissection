import PolygonDissection.ExteriorProfileData

namespace PolygonDissection.ExteriorPortWords

abbrev Letter := Bool × Nat

def letters (w : Word) : List Letter :=
  w.flatMap fun s => (true,s.corner)::s.interior.map (false,·)

private def tips (l : List Letter) := (l.map fun x => if x.1 then 1 else 0).sum
private def ports (l : List Letter) := (l.map Prod.snd).sum

def separated (l : List Letter) := l.zipIdx.all fun (x,j) =>
  !x.1 || !(l[(j+1)%l.length]!).1

private def alphabet : List Letter := [(true,0),(false,1),(false,2)]

private def candidates : Nat → Nat → Nat → List (List Letter)
  | 0,_,_ => [[]]
  | n+1,c,b => [] :: (alphabet.flatMap fun x =>
      let d := if x.1 then 1 else 0
      if d≤c ∧ x.2≤b then (candidates n (c-d) (b-x.2)).map (x::·) else [])

private theorem admit {l : List Letter} (allowed : ∀ x∈l, x ∈ alphabet)
    (c b : Nat) (ct : tips l ≤ c) (bp : ports l ≤ b) (n : Nat) (size : l.length ≤ n) :
    l ∈ candidates n c b := by
  induction n generalizing l c b with
  | zero =>
    obtain rfl : l=[] := List.length_eq_zero_iff.mp (by omega)
    simp [candidates]
  | succ n ih =>
    cases l with
    | nil => simp [candidates]
    | cons x xs =>
      simp only [tips,List.map_cons,List.sum_cons] at ct
      simp only [ports,List.map_cons,List.sum_cons] at bp
      simp only [List.length_cons] at size
      apply List.mem_cons_of_mem
      apply List.mem_flatMap.mpr
      refine ⟨x,allowed _ List.mem_cons_self,?_⟩
      dsimp only
      rw [if_pos (show (if x.1 then 1 else 0) ≤ c ∧ x.2≤b by omega)]
      exact List.mem_map.mpr ⟨xs,ih (fun j hj => allowed j (List.mem_cons_of_mem _ hj))
        _ _ (by unfold tips; omega) (by unfold ports; omega) (by omega),rfl⟩

private theorem weight_size {l : List Letter} (allowed : ∀ x∈l, x ∈ alphabet) :
    l.length ≤ tips l + ports l := by
  induction l with
  | nil => simp [tips,ports]
  | cons x xs ih =>
    have a := allowed x List.mem_cons_self
    have tail := ih (fun j hj => allowed j (List.mem_cons_of_mem _ hj))
    simp only [alphabet,List.mem_cons,List.mem_singleton,List.not_mem_nil,or_false] at a
    unfold tips ports at *
    rcases a with rfl|rfl|rfl <;> simp_all <;> omega

def triangleReads (l : List Letter) :=
  (List.range triangleWords.size).any fun i =>
    (List.range l.length).any fun k => l.rotate k == letters triangleWords[i]!

private theorem check : (candidates 7 3 4).all
    (fun l => !(tips l == 3 && separated l) || triangleReads l) = true := by decide +kernel

/-- Identifies the full cyclic sequence of corner/port pairs, including
its rotation. The counts alone would not identify the endpoint labels. -/
theorem triangle_letter_cover {l : List Letter}
    (allowed : ∀ x∈l, x ∈ ([(true,0),(false,1),(false,2)] : List Letter))
    (ct : (l.map fun x => if x.1 then 1 else 0).sum = 3)
    (budget : (l.map Prod.snd).sum ≤ 4) (sep : separated l=true) :
    ∃ (i : Fin triangleWords.size) (k : Nat), k < l.length ∧
      l.rotate k = letters triangleWords[i] := by
  have ht : tips l=3 := ct
  have hp : ports l≤4 := budget
  have sz := weight_size allowed
  have result := List.all_eq_true.mp check l (admit allowed 3 4 ht.le hp 7 (by omega))
  simp only [ht,beq_self_eq_true,sep,Bool.and_self,Bool.not_true,Bool.false_or] at result
  obtain ⟨i,hi,kok⟩ := List.any_eq_true.mp result
  obtain ⟨k,hk,eq⟩ := List.any_eq_true.mp kok
  exact ⟨⟨i,List.mem_range.mp hi⟩,k,List.mem_range.mp hk,by simpa [getElem!_pos triangleWords i (List.mem_range.mp hi)] using eq⟩

end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.triangle_letter_cover
