import PolygonDissection.ExteriorFixedCoverTransport

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open SiteFixed
open private consistent aligned aligned_unordered order_character from PolygonDissection.ExteriorFixedLinks
open private at_pick from PolygonDissection.ExteriorRenamedCheck

/-- Check once per map which sites can be queried together. Untouched
sites may coincide under the map, even with an actual endpoint. -/
def endpointTest (m : Model) (v : Sites) (used : List Nat) :=
  boundedTest m fun p => (sitePairs m p).all fun (i,j) =>
    decide (i∈used ∧ j∈used ∧ (site v i=site v j ↔ i=j))

/-- Only block membership at touched sites and their color capacity enter
a fixed-cover transport. This condition has no factor for leaf pairs. -/
def fixedRows (m n : Model) (v : Sites) (used : List Nat) (bs cs : List Block) :=
  (ends m).all (fun i => decide (i<v.size)) &&
    cs.all fun c => bs.any fun b =>
      decide (b.limit≤c.limit) &&
      decide (((touched m b).map (site v)).Perm (touched n c)) &&
      used.all (fun i => b.bits.testBit i == c.bits.testBit (site v i))

theorem fixedTest_of_rows {m n d used bs cs}
    (geom : localGeometry m n d=true) (ep : endpointTest m d.sites used=true)
    (rows : fixedRows m n d.sites used bs cs=true) : fixedTest m n d bs cs=true := by
  obtain ⟨bounds,rest⟩ := Bool.and_eq_true_iff.mp rows
  have source (c) (hc : c∈cs) := List.any_eq_true.mp (List.all_eq_true.mp rest c hc)
  apply Bool.and_eq_true_iff.mpr
  refine ⟨Bool.and_eq_true_iff.mpr ⟨bounds,List.all_eq_true.mpr ?_⟩,?_⟩
  · intro c hc
    obtain ⟨b,hb,h⟩ := source c hc
    exact List.any_eq_true.mpr ⟨b,hb,(Bool.and_eq_true_iff.mp h).1⟩
  · apply List.all_eq_true.mpr; intro j hj
    apply List.all_eq_true.mpr; intro i hi
    apply List.all_eq_true.mpr; intro z _
    let p : Pick := ⟨i,j,z⟩
    have hp : bounded m p := ⟨List.mem_range.mp hi,List.mem_range.mp hj⟩
    change (!orderOK m bs (.cut 0) p || _) = true
    cases legal : orderOK m bs (.cut 0) p with
    | false => rfl
    | true =>
      simp only [Bool.not_true,Bool.false_or,Bool.and_eq_true]
      have facts := at_pick (Bool.and_eq_true_iff.mp geom).2 p hp
      have links := (Bool.and_eq_true_iff.mp facts).2
      have go (q) (hq : q∈[d.leaves.data.move p,(d.leaves.data.move p).swap]) :
          orderOK n cs (.cut 0) q=true := by
        apply (order_character ..).mpr
        refine ⟨by simp [orderOK,Id.run],?_⟩
        intro e he
        have perm := of_decide_eq_true (Bool.and_eq_true_iff.mp (List.all_eq_true.mp links q hq)).2
        obtain ⟨⟨a,b⟩,hab,rfl⟩ := List.mem_map.mp (perm.mem_iff.mpr he)
        rw [aligned_unordered]
        have old := ((order_character ..).mp legal).2 (unordered (a,b)) (List.mem_map_of_mem hab)
        rw [aligned_unordered] at old
        obtain ⟨ha,hb,eq⟩ := of_decide_eq_true (List.all_eq_true.mp (at_pick ep p hp) _ hab)
        apply List.all_eq_true.mpr; intro c hc
        obtain ⟨s,hs,h⟩ := source c hc
        obtain ⟨lim,_,bits⟩ : s.limit≤c.limit ∧ _ ∧ _ := by
          simpa only [Bool.and_eq_true,decide_eq_true_eq,and_assoc] using h
        have va := beq_iff_eq.mp (List.all_eq_true.mp bits a ha)
        have vb := beq_iff_eq.mp (List.all_eq_true.mp bits b hb)
        have f := List.all_eq_true.mp old s hs
        change consistent s a b=true at f
        change consistent c (site d.sites a) (site d.sites b)=true
        simp only [consistent,←va,←vb,Bool.and_eq_true,Bool.or_eq_true,bne_iff_ne,
          ne_eq,eq,decide_eq_true_eq] at f ⊢
        exact ⟨f.1,f.2.imp_right (fun l => lt_of_lt_of_le l lim)⟩
      exact ⟨go _ (by simp [p]),go _ (by simp [p])⟩

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.fixedTest_of_rows
