import PolygonDissection.ExteriorKernelFamily

namespace PolygonDissection.ExteriorPortWords.Search

/-- The local event whose absence is tested by the corresponding ban.
A cut uses the same oriented matching as the half-turn and anchor tests. -/
def event (m : Model) (b : Ban) (p : Pick) : Bool :=
  let e := m.leaves[p.first]!
  let d := m.leaves[p.second]!
  match b with
  | .half => e.group=0 && d.group=0 && e.row=d.row && p.reverse
  | .anchor => e.group<2 && e.group=d.group && !p.reverse
  | .cut mask => mask.testBit e.group != mask.testBit d.group

private theorem order_of_absent {m bs b p} (ok : orderOK m bs (.cut 0) p = true)
    (miss : event m b p = false) : orderOK m bs b p = true := by
  let e := m.leaves[p.first]!
  let d := m.leaves[p.second]!
  let align (i j : Nat) := bs.all fun c =>
    c.bits.testBit i == c.bits.testBit j && (!(c.bits.testBit i) || i != j || c.limit>1)
  let ends := align e.start (if p.reverse then d.finish else d.start) &&
    align e.finish (if p.reverse then d.start else d.finish)
  have ho : ends = true := by simpa [orderOK,ends,align,e,d,Id.run] using ok
  cases b with
  | half =>
    change (if event m .half p = true then false else ends) = true
    simp [miss,ho]
  | anchor =>
    change (if event m .anchor p = true then false else ends) = true
    simp [miss,ho]
  | cut mask =>
    change (if event m (.cut mask) p = true then false else ends) = true
    simp [miss,ho]

private theorem reban {m bs b k todo acc out}
    (pa : Pairing m bs (.cut 0) k todo acc out)
    (absent : ∀ p ∈ out, event m b p = false) : Pairing m bs b k todo acc out ∧
      ∀ p ∈ acc, p ∈ out := by
  induction pa with
  | done => exact ⟨.done,fun _ h => h⟩
  | step hj ok _ ih =>
    obtain ⟨tail,inc⟩ := ih absent
    exact ⟨.step hj (order_of_absent ok (absent _ (inc _ List.mem_cons_self))) tail,
      fun p hp => inc p (List.mem_cons_of_mem _ hp)⟩

theorem pairing_of_absent {m bs b k todo acc out}
    (h : Pairing m bs (.cut 0) k todo acc out)
    (absent : ∀ p ∈ out, event m b p = false) : Pairing m bs b k todo acc out :=
  (reban h absent).1

/-- All verified complementary bans yield actual events on one supplied
matching; none of the witnesses is replaced by a new feasible matching. -/
theorem matching_exits {m bs ps}
    (reject : ∀ b ∈ bansFor m, ¬ Candidate m b)
    (co : Cover m m.vertices.size (fullMask m.vertices.size) [] bs)
    (pa : Pairing m bs (.cut 0) m.leaves.length (List.range m.leaves.length) [] ps)
    (ht : Metric m ps) (sites : SiteLaw m bs ps) :
    ∀ b ∈ bansFor m, ∃ p ∈ ps, event m b p = true := by
  intro b hb
  by_contra! h
  apply reject b hb
  exact ⟨bs,ps,co,(reban pa (by simpa using h)).1,ht,sites⟩

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.matching_exits
