import PolygonDissection.ExteriorFiberCertificate
namespace PolygonDissection.ExteriorPortWords.Search
open Renamed SiteFixed
open private bit select_bits from PolygonDissection.ExteriorPartitionPullback
open private weighted_sum marks crossingBits marks_cut from PolygonDissection.ExteriorFiberWeights
open private maskedSum from PolygonDissection.ExteriorComponentBlock
open private nonzero_hit from PolygonDissection.ExteriorWitnessOrder

/-- Read the weights in the opposite direction on a saturated partition.
The cut, charge and degree identities use the original ordered leaves. -/
theorem FiberWeights.descend {m n sigma} (w : FiberWeights n m sigma)
    {b : Block} (adm : blockAt m b.bits=some b) {owner : Sites} (size : owner.size=n.vertices.size)
    (back : PartitionPull.block m sigma (PartitionPull.block n owner b)=b) :
    blockAt n (PartitionPull.block n owner b).bits=some (PartitionPull.block n owner b) ∧
      (PartitionPull.block n owner b).cut=b.cut := by
  let c := PartitionPull.block n owner b
  obtain ⟨nz,_,balance,⟨r,lim,euler⟩,inside,cut⟩ := read_block adm
  have atSite (j) (hj : j<sigma.size) : b.bits.testBit j=c.bits.testBit (site sigma j) := by
    exact (congrArg (fun z : Block => z.bits.testBit j) back).symm.trans (bit hj)
  have yes (i) (hi : i<n.vertices.size) (j) (hj : j∈w.fibers[i]!) : b.bits.testBit j=c.bits.testBit i := by
    obtain ⟨bound,eq⟩ := w.members i hi j hj
    exact (atSite j bound).trans (congrArg c.bits.testBit eq)
  have same : marks b.bits m.leaves=marks c.bits n.leaves := by
    have eq := congrArg (List.map (fun p : Nat × Nat => (c.bits.testBit p.1,c.bits.testBit p.2))) w.edges
    simp only [List.map_map,Function.comp_def] at eq
    apply Eq.trans _ eq
    apply List.map_congr_left
    intro e he
    obtain ⟨left,right⟩ := of_decide_eq_true (List.all_eq_true.mp w.bounds e he)
    exact Prod.ext (atSite _ left) (atSite _ right)
  have crossing : edgeCut m b.bits=edgeCut n c.bits :=
    (marks_cut ..).symm.trans ((congrArg crossingBits same).trans (marks_cut ..))
  have ints := congrArg (List.countP (fun p : Bool × Bool => p.1 && p.2)) same
  simp only [marks,List.countP_map,Function.comp_def] at ints
  have out := blockAt_of_component n c.bits r (by
    obtain ⟨i,hi⟩ := nonzero_hit nz
    have yes := atSite i (w.size.symm ▸ (read_block adm).2.1 i hi)
    intro zero
    simp [hi,zero] at yes)
    (by intro i hi; exact size ▸ (List.mem_range.mp ((select_bits ..).mp hi).1))
    ((weighted_sum w.whole yes w.charges).symm.trans balance)
    ((weighted_sum w.whole yes w.excess).symm.trans euler)
    (by simpa only [internalEven,←ints] using inside)
  change blockAt n c.bits=some c ∧ edgeCut n c.bits=b.cut
  exact ⟨by simpa only [←lim] using out,crossing.symm.trans cut.symm⟩

/-- Away from the single identification the chosen representative is the
site itself. Constancy at the identified pair suffices for a round trip. -/
theorem pull_back_one_pair {m n : Model} {s v : Sites} {u t : Nat}
    (size : s.size=m.vertices.size)
    (sectionTest : (List.range s.size).all (fun i => decide
      (site s i<v.size ∧ (site v (site s i)=i ∨ (i=u ∧ site v (site s i)=t))))=true)
    {b : Block} (adm : blockAt m b.bits=some b) (same : b.bits.testBit u=b.bits.testBit t) :
    PartitionPull.block m s (PartitionPull.block n v b)=b := by
  have eq : (PartitionPull.block m s (PartitionPull.block n v b)).bits=b.bits := by
    apply Nat.eq_of_testBit_eq; intro i
    by_cases hi : i<s.size
    · obtain ⟨hj,which⟩ := of_decide_eq_true (List.all_eq_true.mp sectionTest i (List.mem_range.mpr hi))
      rw [bit hi,bit hj]
      rcases which with e|⟨rfl,e⟩
      · rw [e]
      · rw [e,same]
    · apply Bool.eq_iff_iff.mpr
      constructor
      · intro h; exact (hi (List.mem_range.mp ((select_bits ..).mp h).1)).elim
      · intro h; exact (hi (size.symm ▸ (read_block adm).2.1 _ h)).elim
  have cut := (read_block adm).2.2.2.2.2
  cases b with
  | mk bits limit mask =>
    change _=bits at eq
    exact congrArg₂ (fun x z => Block.mk x limit z) eq ((congrArg (edgeCut m) eq).trans cut.symm)

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.FiberWeights.descend
#print axioms PolygonDissection.ExteriorPortWords.Search.pull_back_one_pair
