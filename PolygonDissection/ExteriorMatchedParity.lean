import PolygonDissection.ExteriorMatchingOrder
import PolygonDissection.ExteriorSparseReplay
import Mathlib.Data.List.Enum

namespace PolygonDissection.ExteriorPortWords.Search
namespace MatchedParity

def crossing (mask : Nat) (e : Leaf) := mask.testBit e.start != mask.testBit e.finish
def inside (mask : Nat) (e : Leaf) := mask.testBit e.start && mask.testBit e.finish

private theorem fold_bit (mask j : Nat) (xs : List (Leaf × Nat)) (acc : Nat) :
    (xs.foldl (fun c (e,i) => if crossing mask e then c ||| 2^i else c) acc).testBit j =
      (acc.testBit j || xs.any fun (e,i) => i==j && crossing mask e) := by
  induction xs generalizing acc with
  | nil => simp
  | cons head tail ih =>
    rcases head with ⟨e,i⟩
    simp only [List.foldl_cons,List.any_cons]
    rw [ih]
    by_cases h : crossing mask e <;> simp [h,Nat.testBit_or,Nat.testBit_two_pow,Bool.or_assoc]
    by_cases ij : i=j
    · simp [ij]
    · simp [ij,show (i==j)=false from beq_eq_false_iff_ne.mpr ij]

theorem cut_bit (m : Model) (b : Nat) (i : Nat) (hi : i<m.leaves.length) :
    (edgeCut m b).testBit i=crossing b m.leaves[i]! := by
  refine (fold_bit b i m.leaves.zipIdx 0).trans ?_
  simp only [Nat.zero_testBit,Bool.false_or,getElem!_pos m.leaves i hi]
  apply Bool.eq_iff_iff.mpr
  rw [List.any_eq_true,List.exists_mem_zipIdx']
  simp only [Bool.and_eq_true,beq_iff_eq,exists_prop]
  constructor
  · rintro ⟨j,h,rfl,good⟩; exact good
  · exact fun ok => ⟨i,hi,rfl,ok⟩

/-- A complete matching contributes each invariant predicate twice. It
need not have been ordered in the final Cover yet. -/
theorem even_occurrences {ps : List Pick} {n : Nat}
    (full : (ps.flatMap Pick.ends).Perm (List.range n)) (mark : Nat → Bool)
    (same : ∀ p∈ps, mark p.first=mark p.second) :
    ((List.range n).countP mark)%2=0 := by
  rw [← full.countP_eq mark]
  clear full
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have eq := same p (by simp)
    have rest := ih (fun q h => same q (by simp [h]))
    simp only [List.flatMap_cons,List.countP_append,Pick.ends,List.countP_cons,List.countP_nil]
    cases h : mark p.second <;> simp [eq,h,rest,Nat.add_mod]

def aligned (mask : Nat) (e d : Leaf) :=
  (mask.testBit e.start=mask.testBit d.start ∧ mask.testBit e.finish=mask.testBit d.finish) ∨
  (mask.testBit e.start=mask.testBit d.finish ∧ mask.testBit e.finish=mask.testBit d.start)

private theorem signs {mask : Nat} {a b : Leaf} (eq : aligned mask a b) :
    inside mask a=inside mask b ∧ crossing mask a=crossing mask b := by
  rcases eq with h|h <;> simp [inside,crossing,h.1,h.2,Bool.and_comm,bne_comm]

theorem internal {m : Model} {ps : List Pick}
    (full : (ps.flatMap Pick.ends).Perm (List.range m.leaves.length)) (mask : Nat)
    (matchEnds : ∀ p∈ps, aligned mask m.leaves[p.first]! m.leaves[p.second]!) :
    internalEven m mask=true := by
  have tab : (List.range m.leaves.length).map (fun i => m.leaves[i]!)=m.leaves := by
    apply List.ext_getElem
    · simp
    · intro i h1 h2; simp [h2,getElem!_pos]
  have eq := even_occurrences full (fun i => inside mask m.leaves[i]!)
    (fun p hp => (signs (matchEnds p hp)).1)
  unfold internalEven
  apply beq_iff_eq.mpr
  change m.leaves.countP (inside mask)%2=0
  conv_lhs => rw [← tab]
  simpa only [List.countP_map,Function.comp_def] using eq

theorem cut_pair {m : Model} {ps : List Pick}
    (full : (ps.flatMap Pick.ends).Perm (List.range m.leaves.length)) (s t : Nat)
    (a : ∀ p∈ps, aligned s m.leaves[p.first]! m.leaves[p.second]!)
    (b : ∀ p∈ps, aligned t m.leaves[p.first]! m.leaves[p.second]!) :
    evenBits m.leaves.length (edgeCut m s &&& edgeCut m t)=true := by
  unfold evenBits
  apply beq_iff_eq.mpr
  apply even_occurrences full
  intro p hp
  have mem (j) (hj : j∈p.ends) : j<m.leaves.length :=
    List.mem_range.mp (full.mem_iff.mp (List.mem_flatMap.mpr ⟨p,hp,hj⟩))
  simp only [Nat.testBit_and,cut_bit _ _ _ (mem p.first (by simp [Pick.ends])),
    cut_bit _ _ _ (mem p.second (by simp [Pick.ends])),(signs (a p hp)).2,(signs (b p hp)).2]

end MatchedParity
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.MatchedParity.internal
#print axioms PolygonDissection.ExteriorPortWords.Search.MatchedParity.cut_pair
