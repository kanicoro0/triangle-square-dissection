import PolygonDissection.ExteriorSupportColumns
import PolygonDissection.ExteriorOddBan

namespace PolygonDissection.ExteriorPortWords.Search.OddDual.Columns
open Marked

private theorem encode_map (xs : List α) (f : α → β) (g : β → Bool) :
    Packed.encode g (xs.map f)=Packed.encode (fun x => g (f x)) xs := by
  induction xs <;> simp [Packed.encode, *]

private theorem good_eq (m : Model) (b : Block) (p : Pick) :
    good b (row m p)=orderOK m [b] (.cut 0) p := by
  simp [good,row,orderOK,Id.run,Bool.and_assoc]

structure Table (m : Model) where
  cols : List (Nat × Five)
  full : Nat
  columns : cols=(index (rows m)).map (fun i => (i,incidence i (rows m)))
  allPicks : full=Packed.encode (fun _ => true) (rows m)

theorem block_eq {m} (t : Table m) (b : Block) :
    Packed.encode (orderOK m [b] (.cut 0)) (Packed.allPicks m)=keep t.cols t.full b := by
  rw [t.columns,t.allPicks,keep_eq,rows,encode_map]
  simp only [good_eq]

private theorem read_all (xs : List α) (bits : Nat) (f : α → Bool)
    (ok : bits &&& Packed.encode (fun x => !f x) xs=0) : (Packed.read xs bits).all f=true := by
  induction xs generalizing bits with
  | nil => rfl
  | cons x xs ih =>
    have h := congrArg (fun z : Nat => z.testBit 0) ok
    have t := congrArg (fun z : Nat => z >>> 1) ok
    simp only [Packed.encode,Nat.testBit_and,Nat.testBit_bit_zero,Nat.zero_testBit] at h
    simp only [Packed.encode,Nat.shiftRight_and_distrib,Nat.bit_shiftRight_one,Nat.zero_shiftRight] at t
    have tail := ih (bits >>> 1) t
    cases k : bits.testBit 0 <;> cases f x <;> simp_all [Packed.read]

/-- Kernel-certified dual masks may replace repeated metric arithmetic
only at the top of a fuel-four job. Other nodes keep the original tree. -/
structure DualBits (m : Model) where
  witness : Witness
  bad : Nat
  headOK : head m witness=true
  correct : bad=Packed.encode (fun p : Pick => !OddDual.good m witness p.first p.second) (Packed.allPicks m)

inductive Test (m : Model) where
  | dual (d : DualBits m)
  | tree (k : Nat)

structure Group (m : Model) where
  cs : List (Packed.BlockMask m)
  rs : List (Packed.BanMask m × Test m)

def groupTest (m : Model) (nodes : Array Node) (fuel : Nat) (g : Group m) :=
  let has := fun b => g.rs.any fun r => decide (r.1.ban=b)
  (has (.cut 0) || (bansFor m).all (fun b => oddBan m b || has b)) &&
    g.rs.all fun (rule,op) =>
      let bits := Packed.intersection g.cs rule
      match op with
      | .dual d => bits &&& d.bad == 0
      | .tree k => tree m (g.cs.map Packed.BlockMask.block) nodes fuel k (Packed.read (Packed.allPicks m) bits)

theorem rejects {m nodes fuel} {gs : List (Group m)}
    (checked : gs.all (groupTest m nodes fuel)=true) :
    Rejects m (gs.map fun g => g.cs.map Packed.BlockMask.block) := by
  intro cs hc b hb
  obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hc
  obtain ⟨policy,localOk⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp checked g hg)
  have ref (t : Ban) (ht : g.rs.any (fun r => decide (r.1.ban=t))=true) :
      Job.Refuted m (g.cs.map Packed.BlockMask.block,t) := by
    obtain ⟨⟨r,op⟩,mem,eq⟩ := List.any_eq_true.mp ht
    obtain rfl := of_decide_eq_true eq
    have h := List.all_eq_true.mp localOk (r,op) mem
    cases op with
    | tree k =>
      apply tree_refutes (nodes:=nodes) (d:=fuel) (k:=k)
      simpa only [treeCheck,Packed.support_eq] using h
    | dual d =>
      apply job_of_support
      intro ps full sub met _
      apply dual_support (S:=support m (g.cs.map Packed.BlockMask.block) r.ban) full sub d.headOK _ met
      rw [←Packed.support_eq]
      apply read_all
      rw [←d.correct]
      exact beq_iff_eq.mp h
  rcases Bool.or_eq_true_iff.mp policy with any|all
  · exact all_of_unrestricted (ref _ any) b
  · rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp all b hb) with odd|local'
    · exact oddBan_refutes odd
    · exact ref _ local'

end PolygonDissection.ExteriorPortWords.Search.OddDual.Columns
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.Columns.rejects
