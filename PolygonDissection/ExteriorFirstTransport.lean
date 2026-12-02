import PolygonDissection.ExteriorGraphTransport
import PolygonDissection.ExteriorPartialClosure
import PolygonDissection.ExteriorPartitionPullback

namespace PolygonDissection.ExteriorPortWords.Search
open Renamed
open private first_step from PolygonDissection.ExteriorCoverFibers
open private decompose from PolygonDissection.ExteriorPartitionFacts

/-- Excludes actual full covers containing a specified block, in any order. -/
def CoverBook.AtBlock (m : Model) (c : Block) : Prop :=
  ∀ out, Cover m m.vertices.size (fullMask m.vertices.size) [] out → c∈out →
    ∀ b∈bansFor m, OddDual.Job.Refuted m (out,b)

theorem CoverBook.atBlock_of_first {m c k}
    (size : m.vertices.size=k+1) (pivot : lowMask (fullMask m.vertices.size)=1)
    (at0 : c.bits.testBit 0=true)
    (closed : Closed m k (fullMask m.vertices.size ^^^ c.bits) [c]) : AtBlock m c := by
  intro out co mem
  obtain ⟨j,d,fuel,_,choice,rest⟩ := first_step co
  obtain rfl : j=k := Nat.succ.inj (fuel.symm.trans size)
  obtain ⟨tail,order,F,_,_⟩ := decompose rest
  have bit : d.bits.testBit 0=true := by
    have h := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp choice).1).1
    change (d.bits &&& lowMask (fullMask m.vertices.size) != 0)=true at h
    rw [pivot,Nat.and_one_is_mod] at h
    rw [Nat.testBit_zero,decide_eq_true_eq]
    have ne := bne_iff_ne.mp h
    omega
  suffices eq : c=d by subst d; exact closed out rest
  rw [order,List.mem_append,List.mem_reverse,List.mem_singleton] at mem
  rcases mem with hd|hd
  · have yes := (union_hit tail 0).mpr ⟨c,hd,at0⟩
    rw [F.union_eq] at yes
    simp [hit,Nat.testBit_xor,fullMask,size,Nat.testBit_two_pow_sub_one,bit] at yes
    simp [Nat.testBit_zero,yes] at bit
  · exact hd

theorem CoverBook.exclude_atBlocks {m} {pool : List Block}
    (catalog : ∀ c, blockAt m c.bits=some c →
      possible m.leaves.length (fullMask m.vertices.size) [] c=true → c∈pool)
    (each : ∀ c∈pool, AtBlock m c) {b} (hb : b∈bansFor m) : ¬Candidate m b := by
  rintro ⟨out,ps,co,pa,len,sites⟩
  obtain ⟨_,c,_,ad,choice,rest⟩ := first_step co
  exact each c (catalog c ad choice) out co (rest.prior_subset (by simp)) b hb ps pa len sites

/-- Refute any actual full partition containing every specified block. -/
def CoverBook.AtBlocks (m : Model) (prior : List Block) : Prop :=
  ∀ bs, Cover m m.vertices.size (fullMask m.vertices.size) [] bs → prior ⊆ bs →
    ∀ b∈bansFor m, OddDual.Job.Refuted m (bs,b)

/-- Site images may reorder the entire partition as well as the prior blocks. -/
theorem PartitionPull.atBlocks {m n} (d : PartitionPull m n) {w prior}
    (size : d.data.sites.size=m.vertices.size)
    (inv : inverseTest m.vertices.size n.vertices.size d.data.sites w=true)
    (graph : graphTest m n d.data=true)
    (target : CoverBook.AtBlocks n (prior.map (imageBlock n d.data.sites))) :
    CoverBook.AtBlocks m prior := by
  intro bs co hc
  have geom := d.geom
  simp only [localGeometry,Bool.and_eq_true,decide_eq_true_eq] at geom
  have row := fun b (ad : blockAt m b.bits=some b) => row_of_graph size d.bounds inv graph geom.1.1.1 ad
  let A := blockMapOfRows inv geom.1.1.1 row
  obtain ⟨cs,perm,cover⟩ := A.cover co
  obtain ⟨xs,base,F,_⟩ := actual_partition co
  have sub : prior.map (imageBlock n d.data.sites) ⊆ cs := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    exact perm.mem_iff.mpr (List.mem_map_of_mem (f:=A.send) (hc ha))
  apply fixed_all d.geom d.rules _ (target cs cover sub)
  apply fixedTest_of_rows d.geom d.endsOK
  refine Bool.and_eq_true_iff.mpr ⟨d.bounds,List.all_eq_true.mpr ?_⟩
  intro b hb
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp (perm.mem_iff.mp hb)
  have h := row a (F.admitted a (base.mem_iff.mp ha))
  simp only [blockRow,Bool.and_eq_true] at h
  refine List.any_eq_true.mpr ⟨a,ha,Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨by simp [A,blockMapOfRows,imageBlock],h.2⟩,?_⟩⟩
  exact List.all_eq_true.mpr fun i hi => List.all_eq_true.mp h.1.1.2 i
    (List.mem_range.mpr (size ▸ of_decide_eq_true (List.all_eq_true.mp d.usedBounds i hi)))

theorem PartitionPull.atBlock {m n} (d : PartitionPull m n) {w c}
    (size : d.data.sites.size=m.vertices.size)
    (inv : inverseTest m.vertices.size n.vertices.size d.data.sites w=true)
    (graph : graphTest m n d.data=true)
    (target : CoverBook.AtBlock n (imageBlock n d.data.sites c)) : CoverBook.AtBlock m c := by
  intro bs co hc
  apply d.atBlocks (prior:=[c]) size inv graph _ bs co (by simpa using hc)
  intro cs co' sub
  exact target cs co' (sub (by simp))

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.PartitionPull.atBlock
#print axioms PolygonDissection.ExteriorPortWords.Search.PartitionPull.atBlocks
