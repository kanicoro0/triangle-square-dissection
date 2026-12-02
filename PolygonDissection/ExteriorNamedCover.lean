import PolygonDissection.ExteriorComponentBlock
import PolygonDissection.ExteriorMatchedParity
import Mathlib.Data.List.Dedup

namespace PolygonDissection.ExteriorPortWords.Search
open MatchedParity
noncomputable section
open scoped Classical

private def bitsOn (xs : List Nat) := xs.foldr (fun i a => 2^i ||| a) 0

private theorem bitsOn_spec (xs : List Nat) (i : Nat) : (bitsOn xs).testBit i=true ↔ i∈xs := by
  induction xs with
  | nil => simp [bitsOn]
  | cons j xs ih =>
    change (2^j ||| bitsOn xs).testBit i=true ↔ _
    rw [Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,ih]
    simp [eq_comm]

def classBits {K : Type*} [DecidableEq K] (n : Nat) (name : Nat → K) (c : K) :=
  bitsOn ((List.range n).filter (fun i => decide (name i=c)))

theorem classBits_spec {K : Type*} [DecidableEq K] (n : Nat) (name : Nat → K) (c : K) (i : Nat) :
    (classBits n name c).testBit i=true ↔ i<n ∧ name i=c := by
  simp [classBits,bitsOn_spec]

/-- Component labels may have arbitrary codomain, including components
without names. Only labels that actually occur contribute a block. The
same matching proves every parity clause in the original Cover. -/
theorem named_cover {K : Type*} [DecidableEq K] (m : Model) (name : Nat → K) (rank : K → Nat)
    (ps : List Pick) (full : (ps.flatMap Pick.ends).Perm (List.range m.leaves.length))
    (ends : ∀ c, ∀ p∈ps, aligned (classBits m.vertices.size name c) m.leaves[p.first]! m.leaves[p.second]!)
    (balance : ∀ c, ((List.range m.vertices.size).map (fun i => if name i=c then m.vertices[i]!.charge else 0)).sum=0)
    (euler : ∀ j<m.vertices.size, ((List.range m.vertices.size).map (fun i => if name i=name j then (m.vertices[i]!.degree:Int)-2 else 0)).sum=2*(rank (name j):Int)-2)
    (positive : ∃ j<m.vertices.size, 0<rank (name j)) :
    ∃ bs, Cover m m.vertices.size (fullMask m.vertices.size) [] bs ∧ ∀ b, b∈bs ↔
      ∃ j<m.vertices.size, b=⟨classBits m.vertices.size name (name j),rank (name j)+1,
        edgeCut m (classBits m.vertices.size name (name j))⟩ := by
  let n := m.vertices.size
  let bits := classBits n name
  let mk (c : K) : Block := ⟨bits c,rank c+1,edgeCut m (bits c)⟩
  let blocks := ((List.range n).map (fun i => mk (name i))).dedup
  have mem (b : Block) : b∈blocks ↔ ∃ j<n, b=mk (name j) := by
    simp [blocks,eq_comm]
  have nz (i : Nat) (h : i<n) : bits (name i)≠0 := by
    have hi := (classBits_spec n name (name i) i).mpr ⟨h,rfl⟩
    intro hz
    change (bits (name i)).testBit i=true at hi
    simp [hz] at hi
  have allowed (b) (hb : b∈blocks) : blockAt m b.bits=some b := by
    obtain ⟨j,hj,rfl⟩ := (mem b).mp hb
    apply blockAt_of_component m (bits (name j)) (rank (name j)) (nz j hj)
      (fun _ hi => ((classBits_spec ..).mp hi).1)
    · convert balance (name j) using 2
      apply List.map_congr_left
      intro i hi
      simp [bits,classBits_spec,List.mem_range.mp hi,n]
    · convert euler j hj using 2
      apply List.map_congr_left
      intro i hi
      simp [bits,classBits_spec,List.mem_range.mp hi,n]
    · exact internal full _ (ends _)
  have un : unionMask blocks=fullMask n := by
    apply Nat.eq_of_testBit_eq
    intro i
    apply Bool.eq_iff_iff.mpr
    rw [union_hit,fullMask,Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
    constructor
    · rintro ⟨b,hb,hm⟩
      obtain ⟨j,_,rfl⟩ := (mem b).mp hb
      exact ((classBits_spec ..).mp hm).1
    · intro hi
      exact ⟨mk (name i),(mem _).mpr ⟨i,hi,rfl⟩,(classBits_spec ..).mpr ⟨hi,rfl⟩⟩
  obtain ⟨out,perm,co⟩ := cover_of_disjoint m blocks n (by
    simpa [blocks] using (List.dedup_sublist ((List.range n).map (fun i => mk (name i)))).length_le)
    (List.nodup_dedup _) (by
      intro b hb; obtain ⟨j,h,rfl⟩ := (mem b).mp hb; exact nz j h) allowed (by
      intro b hb c hc ne i bi ci
      obtain ⟨j,_,rfl⟩ := (mem b).mp hb
      obtain ⟨k,_,rfl⟩ := (mem c).mp hc
      exact ne (congrArg mk (((classBits_spec ..).mp bi).2.symm.trans ((classBits_spec ..).mp ci).2))) (by
      intro b hb c hc _
      obtain ⟨j,_,rfl⟩ := (mem b).mp hb
      obtain ⟨k,_,rfl⟩ := (mem c).mp hc
      exact cut_pair full _ _ (ends _) (ends _)) (by
      obtain ⟨i,hi,hr⟩ := positive
      exact ⟨mk (name i),(mem _).mpr ⟨i,hi,rfl⟩,Nat.succ_lt_succ hr⟩)
  exact ⟨out,un ▸ co,fun b => perm.mem_iff.trans (mem b)⟩

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.named_cover
