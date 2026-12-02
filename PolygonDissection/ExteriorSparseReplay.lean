import PolygonDissection.ExteriorKernelFamily

namespace PolygonDissection.ExteriorPortWords.Search

/-- Group the two disk masks by the exact signed charge before forming
products. This changes the cost of evaluating a closed term in the kernel. -/
def groupedCatalog (m : Model) : List Block :=
  let left := partials m (indices m false)
  let right := partials m (indices m true)
  (left.map Part.charge).dedup.flatMap fun c =>
    let sameCharge := right.filter (fun q => q.charge == -c)
    (left.filter (fun p => p.charge == c)).flatMap fun a => sameCharge.filterMap (blockOf m a)

theorem grouped_cover {m : Model} {bits : Nat} {b : Block} (h : blockAt m bits = some b) :
    b ∈ groupedCatalog m := by
  let a := partOf m bits (indices m false)
  let d := partOf m bits (indices m true)
  have ha : a ∈ partials m (indices m false) := partials_cover .. 
  have hd : d ∈ partials m (indices m true) := partials_cover ..
  change blockOf m a d = some b at h
  have hz : d.charge = -a.charge := by
    by_contra ne
    have bad : a.charge+d.charge != 0 := by simpa using (show a.charge+d.charge≠0 by omega)
    simp [blockOf,bad,Id.run] at h
  apply List.mem_flatMap.mpr
  refine ⟨a.charge,List.mem_dedup.mpr (List.mem_map.mpr ⟨a,ha,rfl⟩),List.mem_flatMap.mpr ?_⟩
  exact ⟨a,List.mem_filter.mpr ⟨ha,by simp⟩,List.mem_filterMap.mpr
    ⟨d,List.mem_filter.mpr ⟨hd,beq_iff_eq.mpr hz⟩,h⟩⟩

/-- Within the remaining set, a selectable class contains its low bit,
and contains no lower bit. Only classes with that very low bit can occur. -/
def lowMask (x : Nat) := x &&& (x ^^^ (x-1))

/-- A checked index may be supplied by the certificate producer, but the
catalog here is compiled from the model itself. -/
def sparseCheck (m : Model) (ys : List Weight) :=
  coverCheck m.leaves.length (groupedCatalog m) (fun bs => (bansFor m).all fun rule =>
    pairCheck m bs rule (terminal m ys bs) m.leaves.length (List.range m.leaves.length) [])
    m.vertices.size (fullMask m.vertices.size) []

private theorem cover_sound {m k rem bs out} (reject : List Block → Bool)
    (h : Cover m k rem bs out)
    (ok : coverCheck m.leaves.length (groupedCatalog m) reject k rem bs=true) : reject out=true := by
  induction h with
  | @done k bs hn => cases k <;> simpa [coverCheck,hn] using ok
  | @step k rem bs out b hn ha hb _ ih =>
    rw [coverCheck,if_neg hn] at ok
    apply ih
    simpa [hb] using List.all_eq_true.mp ok b (grouped_cover ha)

def sparseRecord (f : Nat) (r : Record) :=
  decide (lookup f r.profile r.layout = some r.model) && sparseCheck r.model r.weights

theorem sparse_sound {f r m} (h : sparseRecord f r=true)
    (hm : lookup f r.profile r.layout=some m) {b} (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain ⟨eq,checked⟩ := Bool.and_eq_true_iff.mp h
  obtain rfl := Option.some.inj (hm.symm.trans (of_decide_eq_true eq))
  rintro ⟨bs,ps,co,pa,metric,cap⟩
  have hh := cover_sound _ co checked
  exact terminal_false (pairCheck_sound _ pa (List.all_eq_true.mp hh b hb)) metric cap

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.sparse_sound
