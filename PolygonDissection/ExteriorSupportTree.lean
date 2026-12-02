import PolygonDissection.ExteriorConditionalSupport

namespace PolygonDissection.ExteriorPortWords.Search.OddDual

inductive Node where
  | dual (w : Witness)
  | palette (lab : Array Nat)
  | pivot (i : Nat) (branches : List (Pick × Nat))
  deriving Inhabited

/-- Child indices can be shared; fuel bounds all recursion independently
of the supplied graph. Every permitted orientation at a pivot is tested. -/
def tree (m : Model) (bs : List Block) (nodes : Array Node) : Nat → Nat → List Pick → Bool
  | 0,_,_ => false
  | d+1,k,S => match nodes[k]! with
    | .dual w => head m w && S.all (fun p => good m w p.first p.second)
    | .palette lab => invariant m S lab && !siteFits m bs lab
    | .pivot i branches => decide (i<m.leaves.length) &&
      S.all (fun p => !p.ends.contains i || branches.any (fun (q,u) =>
        decide (q=p) && tree m bs nodes d u (afterPick S p)))

private theorem tree_sound {m : Model} {bs : List Block} {ps : List Pick}
    (full : (ps.flatMap Pick.ends).Perm (List.range m.leaves.length))
    (len : Metric m ps) (site : SiteLaw m bs ps) (nodes : Array Node) (d k : Nat) (S : List Pick)
    (hs : SupportedBy ps S) (ok : tree m bs nodes d k S=true) : False := by
  induction d generalizing k S with
  | zero => contradiction
  | succ d ih =>
    rw [tree] at ok
    cases node : nodes[k]! with
    | dual w =>
      rw [node] at ok
      obtain ⟨h,a⟩ := Bool.and_eq_true_iff.mp ok
      exact dual_support full hs h a len
    | palette lab =>
      rw [node] at ok
      obtain ⟨h,a⟩ := Bool.and_eq_true_iff.mp ok
      exact palette_support hs h ((Bool.not_eq_true' _).mp a) site
    | pivot i branches =>
      rw [node] at ok
      obtain ⟨bound,all⟩ := Bool.and_eq_true_iff.mp ok
      apply at_pivot full hs i (of_decide_eq_true bound)
      intro p hp hi restricted
      have branch := List.all_eq_true.mp all p hp
      have hit : p.ends.contains i=true := List.contains_iff_mem.mpr hi
      simp only [hit,Bool.not_true,Bool.false_or,List.any_eq_true] at branch
      obtain ⟨⟨q,u⟩,_,proof⟩ := branch
      exact ih u _ restricted (Bool.and_eq_true_iff.mp proof).2

def treeCheck (m : Model) (bs : List Block) (b : Ban) (nodes : Array Node) (d k : Nat) :=
  tree m bs nodes d k (support m bs b)

theorem tree_refutes {m bs b nodes d k} (ok : treeCheck m bs b nodes d k=true) :
    Job.Refuted m (bs,b) := by
  apply job_of_support
  intro ps full hs len site
  exact tree_sound full len site nodes d k _ hs ok

/-- A checked subset of the cover/ban jobs may be used by any complete
census containing the same complete blocks, including the cut bits. -/
def jobsCheck (m : Model) (nodes : Array Node) (d : Nat) (rows : List (Job × Nat)) :=
  rows.all fun (j,k) => treeCheck m j.1 j.2 nodes d k

theorem certified_job {m nodes d rows j} (all : jobsCheck m nodes d rows=true)
    (hit : rows.any (fun x => decide (x.1=j))=true) : Job.Refuted m j := by
  obtain ⟨⟨q,k⟩,mem,eq⟩ := List.any_eq_true.mp hit
  obtain rfl : q=j := of_decide_eq_true eq
  exact tree_refutes (List.all_eq_true.mp all _ mem)

end PolygonDissection.ExteriorPortWords.Search.OddDual
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.tree_refutes
