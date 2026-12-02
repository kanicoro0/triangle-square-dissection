import PolygonDissection.ExteriorWitnessOrder

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
set_option maxHeartbeats 500000

structure PartitionFacts (m : Model) (fuel mask : Nat) (bs : List Block) : Prop where
  bound : bs.length≤fuel
  admitted : ∀ b∈bs, blockAt m b.bits=some b
  nonzero : ∀ b∈bs, b.bits≠0
  union_eq : unionMask bs=mask
  disjoint : bs.Pairwise (fun b c => b.bits &&& c.bits=0)
  even : bs.Pairwise (fun b c => evenBits m.leaves.length (b.cut &&& c.cut)=true)

private theorem decompose {m k rem bs out} (h : Cover m k rem bs out) :
    ∃ added, out=added.reverse++bs ∧ PartitionFacts m k rem added ∧
      (∀ b∈added, ∀ c∈bs, evenBits m.leaves.length (b.cut &&& c.cut)=true) ∧
      ∃ b∈out, 1<b.limit := by
  induction h with
  | done rank =>
    refine ⟨[],rfl,⟨by simp,by simp,by simp,rfl,.nil,.nil⟩,by simp,?_⟩
    simpa using List.any_eq_true.mp rank
  | @step k rem prior out b nz admit test rest ih =>
    obtain ⟨tail,ordered,F,past,rank⟩ := ih
    simp only [possible,Bool.and_eq_true,bne_iff_ne,beq_iff_eq,List.all_eq_true] at test
    obtain ⟨⟨pivot,sub⟩,even⟩ := test
    have bne : b.bits≠0 := by intro eq; simp [eq] at pivot
    have un : b.bits ||| (rem ^^^ b.bits)=rem := by
      apply Nat.eq_of_testBit_eq; intro i
      have h := congrArg (fun v : Nat => v.testBit i) sub
      simp only [Nat.testBit_and,Nat.testBit_or,Nat.testBit_xor] at h ⊢
      cases hr : rem.testBit i <;> cases hb : b.bits.testBit i <;> simp_all [hr,hb]
    have dis (c) (hc : c∈tail) : b.bits &&& c.bits=0 := by
      apply Nat.eq_of_testBit_eq; intro i
      simp only [Nat.testBit_and,Nat.zero_testBit]
      cases h : c.bits.testBit i with
      | false => simp
      | true =>
        have all := (union_hit tail i).mpr ⟨c,hc,h⟩
        rw [F.union_eq,Nat.testBit_xor] at all
        have rel := congrArg (fun v : Nat => v.testBit i) sub
        simp only [Nat.testBit_and] at rel
        cases hr : rem.testBit i <;> cases hb : b.bits.testBit i <;> simp_all [hr,hb]
    refine ⟨b::tail,by simpa [List.reverse_cons,List.append_assoc] using ordered,
      ⟨by simpa using Nat.succ_le_succ F.bound,?_,?_,?_,List.pairwise_cons.mpr ⟨dis,F.disjoint⟩,?_⟩,?_,rank⟩
    · intro c hc; exact (List.mem_cons.mp hc).elim (fun e => e ▸ admit) (F.admitted c)
    · intro c hc; exact (List.mem_cons.mp hc).elim (fun e => e ▸ bne) (F.nonzero c)
    · change b.bits ||| unionMask tail=rem; rw [F.union_eq,un]
    · apply List.pairwise_cons.mpr
      exact ⟨fun c hc => by rw [Nat.and_comm]; exact past c hc b (by simp),F.even⟩
    · intro c hc d hd
      rcases List.mem_cons.mp hc with rfl|ht
      · exact even d hd
      · exact past c ht d (List.mem_cons_of_mem _ hd)

theorem actual_partition {m : Model} {bs} (cover : Cover m m.vertices.size (fullMask m.vertices.size) [] bs) :
    ∃ base, bs.Perm base ∧ PartitionFacts m m.vertices.size (fullMask m.vertices.size) base ∧ ∃ b∈base, 1<b.limit := by
  obtain ⟨base,eq,F,_,b,hb,pos⟩ := decompose cover
  have perm : bs.Perm base := by simpa only [eq,List.append_nil] using base.reverse_perm
  exact ⟨base,perm,F,b,perm.mem_iff.mp hb,pos⟩

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.actual_partition
