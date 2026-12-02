import PolygonDissection.ExteriorRenamedCheck

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open SiteFixed
open private at_pick order_split from PolygonDissection.ExteriorRenamedCheck

private theorem fixed_transport {m n : Model} {rule target : Ban} {bs cs : List Block} {ps : List Pick} (d : MapData) (v : Sites) (r : Rows)
    (positions : ((List.range m.leaves.length).map d.leaf).Perm (List.range n.leaves.length))
    (back : ∀ p, bounded m p → d.back (d.move p).normal=p)
    (tri : span r [0,1,2]=true) (sq : span r [3,4,5,6]=true)
    (pairs : ∀ p, bounded m p → ∀ q, q=d.move p ∨ q=(d.move p).swap →
      linkTest v m n p q=true ∧ ∀ y, coeff n y q=coeff m (pull r y) p)
    (colors : coverColors v m n bs cs=true)
    (legal : ∀ p, bounded m p → orderOK m bs rule p=true → ∀ q,
      q=d.move p ∨ q=(d.move p).swap → orderOK n cs target q=true)
    (pa : Pairing m bs rule m.leaves.length (List.range m.leaves.length) [] ps)
    (metric : Metric m ps) (law : SiteLaw m bs ps) :
    ∃ qs, Pairing n cs target n.leaves.length (List.range n.leaves.length) [] qs ∧
      Metric n qs ∧ SiteLaw n cs qs := by
  obtain ⟨qs,pa',perm,pair⟩ := reindex d pa positions back legal
  let old (q : Pick) := d.back q.normal
  have mem {q} (hq : q∈qs) : old q∈ps := perm.mem_iff.mp (List.mem_map_of_mem hq)
  refine ⟨qs,pa',?_,?_⟩
  · obtain ⟨a,L,lo,hi,pos,rows⟩ := metric
    refine ⟨a,L ∘ old,lo,hi,fun q hq => pos _ (mem hq),?_⟩
    intro y
    have demand := demand_pull tri sq y
    rw [←demand.1,←demand.2,←rows (pull r y)]
    have same := perm.map (fun p => (coeff m (pull r y) p:ℝ)*L p)
    rw [← same.sum_eq,List.map_map]
    apply congrArg List.sum
    apply List.map_congr_left
    intro q hq
    rw [(pairs _ (pair q hq).1 q (pair q hq).2).2 y]; rfl
  · intro lab inv
    apply fits_of_colors colors (law (labAt v lab) ?_)
    apply List.all_eq_true.mpr
    intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp (perm.mem_iff.mpr hp)
    exact colors_of_pick (pairs _ (pair q hq).1 q (pair q hq).2).1 inv hq


def fixedTest (m n : Model) (d : Data) (bs cs : List Block) :=
  coverColors d.sites m n bs cs &&
    boundedTest m (fun p => let q := d.leaves.data.move p
      !orderOK m bs (.cut 0) p || (orderOK n cs (.cut 0) q && orderOK n cs (.cut 0) q.swap))

/-- Contravariant transport at one specific component partition. The site
map can identify vertices. All constraints refer to the given two lists. -/
theorem fixed_refuted {m n : Model} {d : Data} {bs cs : List Block} {b : Ban} {i : Nat}
    (geomOK : localGeometry m n d=true) (rules : banRows m n d=true)
    (atI : (bansFor m)[i]?=some b) (test : fixedTest m n d bs cs=true)
    (reject : OddDual.Job.Refuted n (cs,d.bans[i]!)) : OddDual.Job.Refuted m (bs,b) := by
  intro ps pa len law
  obtain ⟨colors,comp⟩ := Bool.and_eq_true_iff.mp test
  have ban := Bool.and_eq_true_iff.mp (List.all_eq_true.mp rules _ (List.mk_mem_zipIdx_iff_getElem?.mpr atI))
  suffices h : ∃ qs, Pairing n cs d.bans[i]! n.leaves.length (List.range n.leaves.length) [] qs ∧ Metric n qs ∧ SiteLaw n cs qs by
    obtain ⟨qs,p,l,s⟩ := h
    exact reject qs p l s
  simp only [localGeometry,Bool.and_eq_true,decide_eq_true_eq] at geomOK
  obtain ⟨⟨⟨perm,tr⟩,sq⟩,geom⟩ := geomOK
  have facts (p) (h : bounded m p) := at_pick geom p h
  apply fixed_transport d.leaves.data d.sites d.rows perm _ tr sq _ colors _ pa len law
  · intro p hp
    have h := facts p hp
    simp only [Bool.and_eq_true,decide_eq_true_eq] at h
    exact h.1.1.1
  · intro p hp q order
    have h := facts p hp
    simp only [Bool.and_eq_true,decide_eq_true_eq] at h
    obtain ⟨⟨⟨_,ra⟩,rb⟩,links⟩ := h
    have hit : q ∈ [d.leaves.data.move p,(d.leaves.data.move p).swap] := by simpa using order
    refine ⟨List.all_eq_true.mp links q hit,fun y => ?_⟩
    rcases order with rfl|rfl
    · exact congrArg₂ (·+·) (value_pull ra y) (value_pull rb y)
    · exact (congrArg₂ (·+·) (value_pull rb y) (value_pull ra y)).trans (Int.add_comm ..)
  · intro p hp legal q order
    obtain ⟨base,palette⟩ := (order_split m _ _ p).mp legal
    have rb := at_pick ban.2 p hp
    have rc := at_pick comp p hp
    simp only [base,palette,Bool.not_true,Bool.false_or,Bool.and_eq_true] at rb rc
    apply (order_split n cs _ q).mpr
    rcases order with rfl|rfl
    · exact ⟨rb.1,rc.1⟩
    · exact ⟨rb.2,rc.2⟩

theorem fixed_all {m n : Model} {d : Data} {bs cs : List Block}
    (geom : localGeometry m n d=true) (rules : banRows m n d=true)
    (test : fixedTest m n d bs cs=true)
    (reject : ∀ b ∈ bansFor n, OddDual.Job.Refuted n (cs,b)) :
    ∀ b ∈ bansFor m, OddDual.Job.Refuted m (bs,b) := by
  intro b hb
  obtain ⟨i,atI⟩ := List.getElem?_of_mem hb
  have h := List.all_eq_true.mp rules _ (List.mk_mem_zipIdx_iff_getElem?.mpr atI)
  apply fixed_refuted geom rules atI test
  exact reject _ (List.contains_iff_mem.mp (Bool.and_eq_true_iff.mp h).1)

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.fixed_refuted
