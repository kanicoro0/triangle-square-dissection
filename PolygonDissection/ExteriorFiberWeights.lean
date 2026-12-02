import PolygonDissection.ExteriorCoverExpansion

namespace PolygonDissection.ExteriorPortWords.Search
open Renamed SiteFixed
open private maskedSum from PolygonDissection.ExteriorComponentBlock
open private bit select_bits from PolygonDissection.ExteriorPartitionPullback

private theorem weighted_sum {w z : Nat → Int} {old new : Nat} {bits : Nat} {expanded : Nat}
    {fibers : Nat → List Nat}
    (whole : ((List.range old).flatMap fibers).Perm (List.range new))
    (constant : ∀ i<old, ∀ j∈fibers i, expanded.testBit j=bits.testBit i)
    (total : ∀ i<old, ((fibers i).map z).sum=w i) :
    maskedSum z expanded (List.range new)=maskedSum w bits (List.range old) := by
  unfold maskedSum
  rw [←(whole.map (fun i => if expanded.testBit i then z i else 0)).sum_eq]
  suffices h : ∀ xs : List Nat, (∀ i∈xs, i<old) →
      ((xs.flatMap fibers).map (fun i => if expanded.testBit i then z i else 0)).sum =
      (xs.map (fun i => if bits.testBit i then w i else 0)).sum by
    exact h _ (fun _ => List.mem_range.mp)
  intro xs
  induction xs with
  | nil => simp
  | cons i xs ih =>
    intro sub
    have hi := sub i (by simp)
    have eq := List.map_congr_left (l:=fibers i) (f:=fun j => if expanded.testBit j then z j else 0)
      (g:=fun j => if bits.testBit i then z j else 0) (fun j hj => by simp only [constant i hi j hj])
    simp only [List.flatMap_cons,List.map_append,List.sum_append,List.map_cons,List.sum_cons]
    rw [eq,ih (fun j hj => sub j (List.mem_cons_of_mem _ hj))]
    cases e : bits.testBit i <;> simp [e,total i hi]

private def marks (bits : Nat) (leaves : List Leaf) := leaves.map fun e => (bits.testBit e.start,bits.testBit e.finish)
private def crossingBits (pairs : List (Bool × Bool)) :=
  pairs.zipIdx.foldl (fun c (p,i) => if p.1 != p.2 then c ||| 2^i else c) 0

private theorem marks_cut (m : Model) (bits : Nat) : crossingBits (marks bits m.leaves)=edgeCut m bits := by
  simp [crossingBits,marks,edgeCut,List.zipIdx_map,List.foldl_map,Function.comp_def]

/-- Check only the fibers, their charges and degree excesses, and the ordered
leaf endpoints. These checks have no factor for the number of component blocks. -/
structure FiberWeights (m n : Model) (owner : Sites) where
  fibers : Array (List Nat)
  size : owner.size=n.vertices.size
  whole : ((List.range m.vertices.size).flatMap (fun i => fibers[i]!)).Perm (List.range n.vertices.size)
  members : ∀ i<m.vertices.size, ∀ j∈fibers[i]!, j<owner.size ∧ site owner j=i
  charges : ∀ i<m.vertices.size, ((fibers[i]!).map fun j => n.vertices[j]!.charge).sum=m.vertices[i]!.charge
  excess : ∀ i<m.vertices.size, ((fibers[i]!).map fun j => (n.vertices[j]!.degree:Int)-2).sum=(m.vertices[i]!.degree:Int)-2
  bounds : n.leaves.all (fun e => decide (e.start<owner.size ∧ e.finish<owner.size))=true
  edges : n.leaves.map (fun e => (site owner e.start,site owner e.finish))=m.leaves.map (fun e => (e.start,e.finish))

theorem FiberWeights.admitted {m n v} (d : FiberWeights m n v)
    (active : ∀ i<m.vertices.size, ∃ j<v.size, site v j=i)
    {b : Block} (adm : blockAt m b.bits=some b) :
    blockAt n (PartitionPull.block n v b).bits=some (PartitionPull.block n v b) ∧
      (PartitionPull.block n v b).cut=b.cut := by
  let c := PartitionPull.block n v b
  obtain ⟨nz,bound,balanced,⟨r,lim,euler⟩,inside,cut⟩ := read_block adm
  have yes (i) (hi : i<m.vertices.size) (j) (hj : j∈d.fibers[i]!) : c.bits.testBit j=b.bits.testBit i := by
    obtain ⟨hj,eq⟩ := d.members i hi j hj
    exact (bit (m:=n) (c:=b) hj).trans (congrArg b.bits.testBit eq)
  have same : marks c.bits n.leaves=marks b.bits m.leaves := by
    have eq := congrArg (List.map (fun p : Nat × Nat => (b.bits.testBit p.1,b.bits.testBit p.2))) d.edges
    simp only [List.map_map,Function.comp_def] at eq
    apply Eq.trans _ eq
    apply List.map_congr_left
    intro e he
    obtain ⟨left,right⟩ := of_decide_eq_true (List.all_eq_true.mp d.bounds e he)
    exact Prod.ext (bit left) (bit right)
  have crossing : edgeCut n c.bits=edgeCut m b.bits :=
    (marks_cut ..).symm.trans ((congrArg crossingBits same).trans (marks_cut ..))
  have ints := congrArg (List.countP (fun p : Bool × Bool => p.1 && p.2)) same
  simp only [marks,List.countP_map,Function.comp_def] at ints
  have target := blockAt_of_component n c.bits r (by
    obtain ⟨i,h⟩ := (show ∃ i, b.bits.testBit i=true by
      by_contra! none
      exact nz (Nat.eq_of_testBit_eq (fun i => by simp [none])))
    obtain ⟨j,hj,eq⟩ := active i (bound _ h)
    have v : c.bits.testBit j=true := (bit (m:=n) (c:=b) hj).trans (eq.symm ▸ h)
    intro no; simp [no] at v)
    (by intro i hi; exact d.size ▸ (show i<v.size by
          exact List.mem_range.mp ((select_bits ..).mp hi).1))
    ((weighted_sum d.whole yes d.charges).trans balanced)
    ((weighted_sum d.whole yes d.excess).trans euler)
    (by simpa only [internalEven,ints] using inside)
  change blockAt n c.bits=some c ∧ edgeCut n c.bits=b.cut
  exact ⟨by simpa only [←lim] using target,crossing.trans cut.symm⟩

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.FiberWeights.admitted
