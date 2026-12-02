import PolygonDissection.ExteriorSparseReplay

namespace PolygonDissection.ExteriorPortWords.Search

private theorem catalog_sound {m k rem bs out} {cat : List Block}
    (enumerated : ∀ b, blockAt m b.bits=some b → b∈cat) (reject : List Block → Bool)
    (h : Cover m k rem bs out)
    (ok : coverCheck m.leaves.length cat reject k rem bs=true) : reject out=true := by
  induction h with
  | @done k bs hn => cases k <;> simpa [coverCheck,hn] using ok
  | @step k rem bs out b hn ha hb _ ih =>
    rw [coverCheck,if_neg hn] at ok
    apply ih
    simpa [hb] using List.all_eq_true.mp ok b (enumerated b ha)

/-- Verify one complementary ban and one residue of the first class.
Each checked slice can be imported without re-evaluating any other slice. -/
def sliceCheck (m : Model) (ys : List Weight) (ban : Ban) (n residue : Nat) :=
  let all := groupedCatalog m
  let rem := fullMask m.vertices.size
  let bad := fun bs => pairCheck m bs ban (terminal m ys bs) m.leaves.length
    (List.range m.leaves.length) []
  match m.vertices.size with
  | 0 => true
  | k+1 => all.all fun b =>
    (b.bits/2)%n != residue || !(possible m.leaves.length rem [] b) ||
      coverCheck m.leaves.length all bad k (rem ^^^ b.bits) [b]

theorem slices_sound {m ys ban n} (hn : 0<n)
    (all : ∀ i : Fin n, sliceCheck m ys ban n i=true) : ¬Candidate m ban := by
  rintro ⟨bs,ps,cover,pairs,metric,sites⟩
  generalize hr : fullMask m.vertices.size=rem at cover
  generalize hv : m.vertices.size=k at cover
  cases cover with
  | done nonforest => contradiction
  | @step k rem prior out b nonempty admit next rest =>
    have checked := all ⟨(b.bits/2)%n,Nat.mod_lt _ hn⟩
    unfold sliceCheck at checked
    dsimp only at checked
    rw [hr,hv] at checked
    have atBlock := List.all_eq_true.mp checked b (grouped_cover admit)
    simp only [bne_self_eq_false,Bool.false_or,next,Bool.not_true] at atBlock
    apply terminal_false (pairCheck_sound _ pairs (catalog_sound (fun _ => grouped_cover) _ rest atBlock)) metric sites

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.slices_sound
