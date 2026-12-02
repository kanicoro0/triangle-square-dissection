import PolygonDissection.ExteriorMaskCertificate

namespace PolygonDissection.ExteriorPortWords.Search.Renamed

/-- Check a proposed target cover in its own least-site order, including
every admissibility, parity, nonzero-pivot, and positive-rank test. -/
def coverReplay (m : Model) : Nat → Nat → List Block → List Block → Bool
  | _,rem,bs,[] => decide (rem=0) && bs.any (fun b => b.limit>1)
  | 0,_,_,_::_ => false
  | k+1,rem,bs,b::rest => decide (rem≠0) && (blockAt m b.bits == some b) &&
    possible m.leaves.length rem bs b &&
    coverReplay m k (rem ^^^ b.bits) (b::bs) rest

private theorem replay_cover {m k rem bs pending} (ok : coverReplay m k rem bs pending=true) :
    Cover m k rem bs (pending.reverse++bs) := by
  induction pending generalizing k rem bs with
  | nil =>
    have last : (decide (rem=0) && bs.any (fun b : Block => b.limit>1))=true := by cases k <;> exact ok
    obtain ⟨z,rank⟩ := Bool.and_eq_true_iff.mp last
    obtain rfl := of_decide_eq_true z
    exact .done rank
  | cons b tail ih =>
    cases k with
    | zero => contradiction
    | succ k =>
      change (_ && _ && _ && coverReplay m k _ _ tail)=true at ok
      simp only [Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at ok
      obtain ⟨⟨⟨nz,admit⟩,hit⟩,rest⟩ := ok
      simpa [List.reverse_cons,List.append_assoc] using Cover.step nz admit hit (ih rest)

theorem read_cover {m : Model} {bs} (ok : coverReplay m m.vertices.size (fullMask m.vertices.size) [] bs.reverse=true) :
    Cover m m.vertices.size (fullMask m.vertices.size) [] bs := by
  simpa using replay_cover ok

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.read_cover
