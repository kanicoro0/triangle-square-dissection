import PolygonDissection.ExteriorSparseReplay

namespace PolygonDissection.ExteriorPortWords.Search.SiteFixed

def block (n : Model) (b : Block) : Block := ⟨b.bits,b.limit,edgeCut n b.bits⟩

/-- Check only the admitted finite source catalog and its pairwise cuts.
The site masks and least-site pivot remain literally the same. -/
def blocksOK (m n : Model) : Bool :=
  let cat := groupedCatalog m
  cat.all fun b => blockAt n b.bits==some (block n b) &&
    cat.all fun c => !evenBits m.leaves.length (b.cut &&& c.cut) ||
      evenBits n.leaves.length ((block n b).cut &&& (block n c).cut)

private theorem admit {m n : Model} (ok : blocksOK m n=true) {b}
    (hb : blockAt m b.bits=some b) : blockAt n (block n b).bits=some (block n b) := by
  exact beq_iff_eq.mp (Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok b (grouped_cover hb))).1

private theorem cuts {m n : Model} (ok : blocksOK m n=true) {b c}
    (hb : blockAt m b.bits=some b) (hc : blockAt m c.bits=some c)
    (even : evenBits m.leaves.length (b.cut &&& c.cut)=true) :
    evenBits n.leaves.length ((block n b).cut &&& (block n c).cut)=true := by
  have checked := (Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok b (grouped_cover hb))).2
  simpa [even] using List.all_eq_true.mp checked c (grouped_cover hc)

theorem cover {m n : Model} (ok : blocksOK m n=true) {k rem bs out}
    (h : Cover m k rem bs out) (past : ∀ b∈bs, blockAt m b.bits=some b) :
    Cover n k rem (bs.map (block n)) (out.map (block n)) := by
  induction h with
  | @done k bs rank =>
    exact .done (by simpa [List.any_map,block,Function.comp_def] using rank)
  | @step k rem bs out b nonzero allowed possibleH rest ih =>
    have p := possibleH
    simp only [possible,Bool.and_eq_true,List.all_eq_true] at p
    apply Cover.step nonzero (admit ok allowed)
    · simp only [possible,Bool.and_eq_true,List.all_eq_true,List.mem_map]
      refine ⟨p.1,?_⟩
      rintro _ ⟨c,hc,rfl⟩
      exact cuts ok allowed (past c hc) (p.2 c hc)
    · apply ih
      intro c hc
      rcases List.mem_cons.mp hc with rfl|old
      · exact allowed
      · exact past c old

end PolygonDissection.ExteriorPortWords.Search.SiteFixed
#print axioms PolygonDissection.ExteriorPortWords.Search.SiteFixed.cover
