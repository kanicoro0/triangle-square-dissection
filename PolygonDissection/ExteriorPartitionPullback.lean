import PolygonDissection.ExteriorCoverRoutes
import Mathlib.Data.List.Sort

namespace PolygonDissection.ExteriorPortWords.Search
open Renamed SiteFixed

/-- Only maps of leaf endpoints are required to preserve multiplicities.
A site outside the leaves can be absorbed by a touched site. -/
structure PartitionPull (m n : Model) extends FixedMap m n where
  bounds : (ends m).all (fun i => decide (i<data.sites.size))=true
  usedBounds : used.all (fun i => decide (i<data.sites.size))=true
  endpoints : ((ends m).map (site data.sites)).Perm (ends n)

namespace PartitionPull

private def selectBits (test : Nat → Bool) (xs : List Nat) :=
  xs.foldr (fun i tail => if test i then 2^i ||| tail else tail) 0

private theorem select_bits (test : Nat → Bool) (xs : List Nat) (j : Nat) :
    (selectBits test xs).testBit j=true ↔ j∈xs ∧ test j=true := by
  induction xs with
  | nil => simp [selectBits]
  | cons i xs ih =>
    change (if test i then 2^i ||| selectBits test xs else selectBits test xs).testBit j=true ↔ _
    cases h : test i <;> simp [h,ih,Nat.testBit_or,Nat.testBit_two_pow] <;> aesop

def block (m : Model) (v : Sites) (c : Block) : Block :=
  let bits := selectBits (fun i => c.bits.testBit (site v i)) (List.range v.size)
  ⟨bits,c.limit,edgeCut m bits⟩

private theorem bit {m v c i} (hi : i<v.size) :
    (block m v c).bits.testBit i=c.bits.testBit (site v i) := by
  apply Bool.eq_iff_iff.mpr
  simpa only [block,select_bits,List.mem_range,hi,true_and]

theorem rows {m n} (d : PartitionPull m n) {cs bs : List Block}
    (perm : (cs.map (block m d.data.sites)).Perm bs) : fixedRows m n d.data.sites d.used bs cs=true := by
  refine Bool.and_eq_true_iff.mpr ⟨d.bounds,List.all_eq_true.mpr ?_⟩
  intro c hc
  refine List.any_eq_true.mpr ⟨_,perm.mem_iff.mp (List.mem_map_of_mem hc),?_⟩
  simp only [Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨⟨Nat.le_refl _,?_⟩,List.all_eq_true.mpr ?_⟩
  · have h := d.endpoints.filter (c.bits.testBit ·)
    rw [List.filter_map] at h
    have heq : (ends m).filter (c.bits.testBit ∘ site d.data.sites) =
        (ends m).filter (block m d.data.sites c).bits.testBit := by
      apply List.filter_congr; intro i hi
      exact (bit (of_decide_eq_true (List.all_eq_true.mp d.bounds i hi))).symm
    rwa [heq] at h
  · intro i hi
    exact beq_iff_eq.mpr (bit (of_decide_eq_true (List.all_eq_true.mp d.usedBounds i hi)))

/-- Pull back a rejected partition, with its capacity, through a possibly
noninjective site map. Sorting only changes the presentation. -/
def pull {m n} (d : PartitionPull m n) (t : RejectedPartition n) : RejectedPartition m :=
  let bs := t.blocks.map (block m d.data.sites)
  let cmp := fun a b : Block => lowMask b.bits≤lowMask a.bits
  ⟨bs.insertionSort cmp, fixed_all d.geom d.rules
    (fixedTest_of_rows d.geom d.endsOK (rows d (List.perm_insertionSort ..).symm)) t.rejects⟩

end PartitionPull
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.PartitionPull.pull
