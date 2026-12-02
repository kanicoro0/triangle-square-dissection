import PolygonDissection.ExteriorFixedCheck

namespace PolygonDissection.ExteriorPortWords.Search.SiteFixed

/-- Certify each admitted cut once along the occurrence permutation; all
pairwise parity tests then follow from permutation invariance of counting. -/
def cutTest (m n : Model) (leaf : Nat → Nat) :=
  (groupedCatalog m).all fun b =>
    blockAt n b.bits==some (block n b) &&
    (List.range m.leaves.length).all fun i =>
      b.cut.testBit i == (block n b).cut.testBit (leaf i)

theorem blocks_of_cuts {m n : Model} {leaf}
    (perm : ((List.range m.leaves.length).map leaf).Perm (List.range n.leaves.length))
    (checked : cutTest m n leaf=true) : blocksOK m n=true := by
  have row (b) (hb : b∈groupedCatalog m) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp checked b hb)
  apply List.all_eq_true.mpr
  intro b hb
  apply Bool.and_eq_true_iff.mpr
  refine ⟨(row b hb).1,List.all_eq_true.mpr ?_⟩
  intro c hc
  have parity : evenBits n.leaves.length ((block n b).cut &&& (block n c).cut)=
      evenBits m.leaves.length (b.cut &&& c.cut) := by
    unfold evenBits
    have eq := perm.countP_eq (fun i => ((block n b).cut &&& (block n c).cut).testBit i)
    rw [←eq,List.countP_map]
    congr 2
    apply List.Perm.countP_congr (List.Perm.refl _)
    intro i hi
    have bbit := beq_iff_eq.mp (List.all_eq_true.mp (row b hb).2 i hi)
    have cbit := beq_iff_eq.mp (List.all_eq_true.mp (row c hc).2 i hi)
    simp only [Function.comp_apply,Nat.testBit_and,bbit,cbit]
  rw [parity]; simp

theorem transport_checked_cuts {m n t} (cuts : cutTest m n t.data.leaf=true) (ok : test m n t=true)
    {b} (hb : b∈bansFor m) (exc : ∀ ban∈bansFor n, ¬Candidate n ban) : ¬Candidate m b :=
  checked_transport (blocks_of_cuts (of_decide_eq_true (Bool.and_eq_true_iff.mp
    (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).1).1).2) cuts) ok hb exc

end PolygonDissection.ExteriorPortWords.Search.SiteFixed
#print axioms PolygonDissection.ExteriorPortWords.Search.SiteFixed.transport_checked_cuts
