import PolygonDissection.ExteriorOddBan

namespace PolygonDissection.ExteriorPortWords.Search.OddDual

open private order_split from PolygonDissection.ExteriorRenamedCheck

/-- Ban filtering can be postponed until after testing the component partition. -/
private theorem filter_rule (m : Model) (cs : List Block) (b : Ban) :
    (support m cs (.cut 0)).filter (orderOK m [] b) = support m cs b := by
  have eq : (fun p => orderOK m [] b p && orderOK m cs (.cut 0) p) = orderOK m cs b := by
    funext p
    apply Bool.eq_iff_iff.mpr
    rw [Bool.and_eq_true, order_split m cs b p]
  simp only [support, List.filter_flatMap, List.filter_filter]
  simp only [eq]

abbrev RuleRows := List (Ban × Nat)
abbrev PartitionJobs := List Block × RuleRows

def partitionTest (m : Model) (nodes : Array Node) (fuel : Nat) (g : PartitionJobs) : Bool :=
  let S := support m g.1 (.cut 0)
  let has := fun (b : Ban) => g.2.any fun r => decide (r.1=b)
  (has (.cut 0) || (bansFor m).all (fun b => oddBan m b || has b)) &&
    g.2.all fun (b,k) => tree m g.1 nodes fuel k
      (if b = .cut 0 then S else S.filter (orderOK m [] b))

theorem rejects_partitionTests {m nodes fuel} {gs : List PartitionJobs}
    (checked : gs.all (partitionTest m nodes fuel)=true) :
    Rejects m (gs.map Prod.fst) := by
  intro cs hc b hb
  obtain ⟨⟨cs',rs⟩,mem,rfl⟩ := List.mem_map.mp hc
  have h := Bool.and_eq_true_iff.mp (List.all_eq_true.mp checked _ mem)
  have localRule (t : Ban) (ht : rs.any (fun r => decide (r.1=t))=true) :
      Job.Refuted m (cs',t) := by
    obtain ⟨⟨u,k⟩,hk,eq⟩ := List.any_eq_true.mp ht
    have same : u=t := of_decide_eq_true eq
    subst u
    have ok := List.all_eq_true.mp h.2 (t,k) hk
    apply tree_refutes (nodes:=nodes) (d:=fuel) (k:=k)
    by_cases ht : t=.cut 0
    · subst t; exact ok
    · simpa only [if_neg ht, filter_rule, treeCheck] using ok
  rcases Bool.or_eq_true_iff.mp h.1 with all | specific
  · exact all_of_unrestricted (localRule _ all) b
  · rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp specific b hb) with odd | row
    · exact oddBan_refutes odd
    · exact localRule _ row

end PolygonDissection.ExteriorPortWords.Search.OddDual
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.rejects_partitionTests
