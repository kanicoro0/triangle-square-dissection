import PolygonDissection.ExteriorFirstTransport

namespace PolygonDissection.ExteriorPortWords.Search.CoverBook
open Renamed

inductive Pivot where
  | site (i : Nat)
  | positive

def Pivot.valid (m : Model) : Pivot → Prop
  | .site i => i<m.vertices.size
  | .positive => True

def Pivot.hits : Pivot → Block → Bool
  | .site i,c => c.bits.testBit i
  | .positive,c => decide (1<c.limit)

/-- Pairwise restrictions on a new component of the same actual partition. -/
def joins (m : Model) (prior : List Block) (c : Block) :=
  prior.all fun d => c==d || (c.bits &&& d.bits)==0 && evenBits m.leaves.length (c.cut &&& d.cut)

/-- The pivot can vary at every node. The original partition supplies a
component at any site and a component of positive rank. -/
theorem atBlocks_of_choices {m : Model} {p : Pivot} {prior next : List Block} (valid : Pivot.valid m p)
    (listed : ∀ c, blockAt m c.bits=some c → p.hits c=true → joins m prior c=true → c∈next)
    (children : ∀ c∈next, AtBlocks m (c::prior)) : AtBlocks m prior := by
  intro bs co sub
  obtain ⟨xs,perm,F,rank⟩ := actual_partition co
  have pick : ∃ c∈xs, p.hits c=true := by
    cases p with
    | positive => simpa [Pivot.hits] using rank
    | site i =>
      have h : (unionMask xs).testBit i=true := by
        simpa only [F.union_eq,fullMask,Nat.testBit_two_pow_sub_one,decide_eq_true_eq] using valid
      exact (union_hit xs i).mp h
  obtain ⟨c,hc,hit⟩ := pick
  have compatible : joins m prior c=true := by
    apply List.all_eq_true.mpr; intro d h
    have hd := perm.mem_iff.mp (sub h)
    by_cases eq : c=d
    · simp [eq]
    · have dis : Symmetric (fun a d : Block => a.bits &&& d.bits=0) :=
        fun {x y} h => by change y.bits &&& x.bits=0; rwa [Nat.and_comm]
      have even : Symmetric (fun a d : Block => evenBits m.leaves.length (a.cut &&& d.cut)=true) :=
        fun {x y} h => by change evenBits m.leaves.length (y.cut &&& x.cut)=true; rwa [Nat.and_comm]
      simp [eq,List.Pairwise.forall dis F.disjoint hc hd eq,List.Pairwise.forall even F.even hc hd eq]
  exact children c (listed c (F.admitted c hc) hit compatible) bs co
    (List.cons_subset.mpr ⟨perm.mem_iff.mpr hc,sub⟩)

/-- A terminal with an already refuted subfamily handles all remaining sites. -/
theorem atBlocks_of_partition (t : RejectedPartition m) {prior}
    (sub : t.blocks ⊆ prior) : AtBlocks m prior := by
  intro _ _ h b hb
  exact (t.rejects b hb).of_subset (fun {_} h' => h (sub h'))

end PolygonDissection.ExteriorPortWords.Search.CoverBook
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.atBlocks_of_choices
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.atBlocks_of_partition
