import PolygonDissection.ExteriorComponentBlock
import Batteries.Tactic.OpenPrivate

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open private maskedSum part_sums part_bits sum_disks from PolygonDissection.ExteriorComponentBlock

/-- Intrinsic characterization in the needed direction. The charge and
degree sums do not depend on the ordering of either disk's vertices. -/
theorem read_block {m : Model} {b : Block} (ok : blockAt m b.bits=some b) :
    b.bits≠0 ∧ (∀ j, b.bits.testBit j=true → j < m.vertices.size) ∧
    maskedSum (fun i => m.vertices[i]!.charge) b.bits (List.range m.vertices.size)=0 ∧
    (∃ r, b.limit=r+1 ∧ maskedSum (fun i => (m.vertices[i]!.degree:Int)-2) b.bits
      (List.range m.vertices.size)=2*(r:Int)-2) ∧
    internalEven m b.bits=true ∧ b.cut=edgeCut m b.bits := by
  let a := partOf m b.bits (indices m false)
  let c := partOf m b.bits (indices m true)
  let delta := a.excess+c.excess
  change blockOf m a c=some b at ok
  unfold blockOf at ok
  dsimp only [Id.run] at ok
  split_ifs at ok with bad odd <;> try contradiction
  have eq := Option.some.inj ok
  have bits : a.bits ||| c.bits=b.bits := congrArg Block.bits eq
  have limit : (2+delta/2).toNat=b.limit := congrArg Block.limit eq
  have cut : edgeCut m (a.bits ||| c.bits)=b.cut := congrArg Block.cut eq
  simp only [Bool.or_eq_true,bne_iff_ne,decide_eq_true_eq,not_or,not_not] at bad
  have even : internalEven m (a.bits ||| c.bits)=true := by simpa using odd
  refine ⟨bits ▸ bad.1.1.1,?_,?_,?_,bits ▸ even,by rw [bits] at cut; exact cut.symm⟩
  · intro j hj
    rw [←bits,Nat.testBit_or,Bool.or_eq_true] at hj
    rcases hj with h|h
    · exact List.mem_range.mp (List.mem_filter.mp ((part_bits ..).mp h).2).1
    · exact List.mem_range.mp (List.mem_filter.mp ((part_bits ..).mp h).2).1
  · rw [←sum_disks,←(part_sums ..).1,←(part_sums ..).1]
    exact bad.1.1.2
  · have low : ¬delta < -2 := bad.1.2
    have parity : delta % 2=0 := bad.2
    refine ⟨(1+delta/2).toNat,by omega,?_⟩
    rw [←sum_disks,←(part_sums ..).2,←(part_sums ..).2]
    change delta=_
    omega

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.read_block
