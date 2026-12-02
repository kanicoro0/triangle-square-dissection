import PolygonDissection.ExteriorCoverBook

namespace PolygonDissection.ExteriorPortWords.Search
namespace CoverBook

open private filtered_sound masks from PolygonDissection.ExteriorFilteredCover

private theorem partial_inside (m : Model) {bits rem : Nat} (small : rem &&& bits=bits)
    (idx : List Nat) : partOf m bits idx∈partials m (idx.filter rem.testBit) := by
  induction idx with
  | nil => simp [partOf,partials]
  | cons i is ih =>
    have sub := congrArg (fun x : Nat => x.testBit i) small
    change (rem &&& bits).testBit i=bits.testBit i at sub
    rw [Nat.testBit_and] at sub
    cases u : rem.testBit i <;> cases v : bits.testBit i <;>
      simp_all [partOf,partials,List.mem_append]
    exact Or.inr ⟨_,ih,rfl⟩

/-- Only subsets of remaining sites are needed after the first block.
Charge grouping can therefore be done on the two smaller disks. -/
def remainingPool (m : Model) (rem : Nat) :=
  let left := partials m ((indices m false).filter rem.testBit)
  let right := partials m ((indices m true).filter rem.testBit)
  (left.map Part.charge).dedup.flatMap fun charge =>
    let matching := right.filter (fun q => q.charge == -charge)
    (left.filter (fun p => p.charge == charge)).flatMap fun p => matching.filterMap (blockOf m p)

private theorem pool_contains {m rem b} (ad : blockAt m b.bits=some b)
    (sub : rem &&& b.bits=b.bits) : b∈remainingPool m rem := by
  let a := partOf m b.bits (indices m false)
  let d := partOf m b.bits (indices m true)
  have ha := partial_inside m sub (indices m false)
  have hd := partial_inside m sub (indices m true)
  change blockOf m a d=some b at ad
  have charge : d.charge = -a.charge := by
    by_contra ne
    have bad : a.charge+d.charge != 0 := by simpa using (show a.charge+d.charge≠0 by omega)
    simp [blockOf,bad,Id.run] at ad
  refine List.mem_flatMap.mpr ⟨a.charge,List.mem_dedup.mpr (List.mem_map.mpr ⟨a,ha,rfl⟩),?_⟩
  exact List.mem_flatMap.mpr ⟨a,List.mem_filter.mpr ⟨ha,by simp⟩,
    List.mem_filterMap.mpr ⟨d,List.mem_filter.mpr ⟨hd,beq_iff_eq.mpr charge⟩,ad⟩⟩

def fiber (m : Model) (book : CoverBook) (radix k rem : Nat) (c : Block) :=
  let rest := rem ^^^ c.bits
  filteredCover m.leaves.length (fun bs => accepts (key radix bs) bs book)
    k rest [c] (nextPool m.leaves.length (remainingPool m rest) c)

theorem hit_of_fiber {m book radix k rem c out} (sub : rem &&& c.bits=c.bits)
    (co : Cover m k (rem ^^^ c.bits) [c] out) (test : fiber m book radix k rem c=true) :
    accepts (key radix out) out book=true := by
  refine filtered_sound _ co _ ?_ test
  intro b hb small even
  exact List.mem_filter.mpr ⟨pool_contains hb small,Bool.and_eq_true_iff.mpr
    ⟨beq_iff_eq.mpr (masks sub small).2,even c (by simp)⟩⟩

private theorem first_step {m fuel rem bs} (co : Cover m fuel rem [] bs) :
    ∃ k c, fuel=k+1 ∧ blockAt m c.bits=some c ∧ possible m.leaves.length rem [] c=true ∧
      Cover m k (rem ^^^ c.bits) [c] bs := by
  cases co with
  | done h => simp at h
  | step _ ad choice rest => exact ⟨_,_,rfl,ad,choice,rest⟩

/-- A separate small book may be used at each first block. All original
alternatives, including those with an empty fiber, must be accounted for. -/
theorem exclude_fibers {m} {radix : Nat}
    (each : ∀ k c, m.vertices.size=k+1 → blockAt m c.bits=some c →
      possible m.leaves.length (fullMask m.vertices.size) [] c=true →
      ∃ book, Sound m book ∧ fiber m book radix k (fullMask m.vertices.size) c=true)
    {b} (hb : b∈bansFor m) : ¬Candidate m b := by
  rintro ⟨bs,ps,co,pa,metric,sites⟩
  obtain ⟨k,c,hk,adm,choice,rest⟩ := first_step co
  obtain ⟨book,sound,hit⟩ := each k c hk adm choice
  simp only [possible,Bool.and_eq_true,beq_iff_eq] at choice
  exact refutes sound (hit_of_fiber choice.1.2 rest hit) b hb ps pa metric sites

end CoverBook
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.exclude_fibers
