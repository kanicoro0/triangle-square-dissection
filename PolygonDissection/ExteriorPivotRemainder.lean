import PolygonDissection.ExteriorFamilyPivot
import PolygonDissection.ExteriorAdmittedBlock

namespace PolygonDissection.ExteriorPortWords.Search.CoverBook
open Renamed
open private pool_contains from PolygonDissection.ExteriorCoverFibers

def remainder (m : Model) (prior : List Block) := fullMask m.vertices.size ^^^ unionMask prior

/-- Test only submasks of the sites not yet assigned by the unordered prefix. -/
def pivotCheck (m : Model) (p : Pivot) (prior next : List Block) :=
  prior.all (fun b => !p.hits b) &&
    (remainingPool m (remainder m prior)).all (fun c =>
      !(p.hits c && joins m prior c) || next.contains c)

theorem atBlocks_of_remainder {m p prior next} (valid : Pivot.valid m p)
    (test : pivotCheck m p prior next=true) (children : ∀ c∈next, AtBlocks m (c::prior)) :
    AtBlocks m prior := by
  obtain ⟨unused,test⟩ := Bool.and_eq_true_iff.mp test
  apply atBlocks_of_choices valid _ children
  intro c adm hit joins'
  have sub : remainder m prior &&& c.bits=c.bits := by
    apply Nat.eq_of_testBit_eq; intro i
    rw [Nat.testBit_and]
    cases h : c.bits.testBit i with
    | false => simp
    | true =>
      have bound := (read_block adm).2.1 i h
      have free : (unionMask prior).testBit i=false := by
        apply Bool.eq_false_iff.mpr
        intro used
        obtain ⟨d,hd,bit⟩ := (union_hit prior i).mp used
        have ne : c≠d := by
          rintro rfl
          simpa [hit] using List.all_eq_true.mp unused c hd
        have ds := List.all_eq_true.mp joins' d hd
        simp only [beq_eq_false_iff_ne.mpr ne,Bool.false_or,Bool.and_eq_true,beq_iff_eq] at ds
        change d.bits.testBit i=true at bit
        have atI := congrArg (fun bits : Nat => bits.testBit i) ds.1
        simp [Nat.testBit_and,h,bit,hit] at atI
      simp [remainder,Nat.testBit_xor,free,fullMask,Nat.testBit_two_pow_sub_one,bound]
  have yes := List.all_eq_true.mp test c (pool_contains adm sub)
  simpa [hit,joins',List.contains_iff_mem] using yes

end PolygonDissection.ExteriorPortWords.Search.CoverBook
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.atBlocks_of_remainder
