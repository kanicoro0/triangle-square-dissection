import PolygonDissection.ExteriorChargeContraction

namespace PolygonDissection.ExteriorPortWords.Search
open Renamed SiteFixed
open private maskedSum from PolygonDissection.ExteriorComponentBlock

/-- Change the site data while retaining the original ordered, signed leaves. -/
def reframe (m : Model) (vs : Array Site) : Model := {m with vertices := vs}

structure ChargeExchange (m : Model) (vs : Array Site) (u t : Nat) where
  sites : Sites
  size : vs.size=m.vertices.size
  perm : ((List.range m.vertices.size).map (site sites)).Perm (List.range m.vertices.size)
  rows : ∀ i∈List.range m.vertices.size,
    vs[i]!.degree=m.vertices[i]!.degree ∧ vs[i]!.charge=m.vertices[site sites i]!.charge ∧
    (site sites i=i ∨ (i=u ∧ site sites i=t) ∨ (i=t ∧ site sites i=u))

namespace ChargeExchange

theorem admitted (ex : ChargeExchange m vs u t) {b : Block} (h : blockAt m b.bits=some b)
    (sat : b.bits.testBit u=b.bits.testBit t) : blockAt (reframe m vs) b.bits=some b := by
  obtain ⟨nz,bound,bal,⟨r,lim,euler⟩,even,cut⟩ := read_block h
  let f (i : Nat) := if b.bits.testBit i then m.vertices[i]!.charge else 0
  have q : ((List.range vs.size).map (fun i => if b.bits.testBit i then vs[i]!.charge else 0)).sum=0 := by
    rw [ex.size]
    have agree : (List.range m.vertices.size).map (fun i => if b.bits.testBit i then vs[i]!.charge else 0) =
        ((List.range m.vertices.size).map (site ex.sites)).map f := by
      rw [List.map_map]
      apply List.map_congr_left
      intro i hi
      obtain ⟨_,charge,which⟩ := ex.rows i hi
      have bit : b.bits.testBit i=b.bits.testBit (site ex.sites i) := by
        rcases which with eq|⟨rfl,eq⟩|⟨rfl,eq⟩
        · rw [eq]
        · simpa [eq] using sat
        · simpa [eq] using sat.symm
      simp only [Function.comp_apply,f,charge,bit]
    rw [agree,(ex.perm.map f).sum_eq]
    exact bal
  have deg : ((List.range vs.size).map (fun i => if b.bits.testBit i then (vs[i]!.degree:Int)-2 else 0)).sum=2*(r:Int)-2 := by
    rw [ex.size]
    convert euler using 1
    change List.sum _ = List.sum _
    congr 1
    apply List.map_congr_left
    intro i hi
    rw [(ex.rows i hi).1]
  have ok := blockAt_of_component (reframe m vs) b.bits r nz
    (fun i hi => ex.size ▸ bound i hi) q deg even
  simpa only [←lim,show edgeCut (reframe m vs) b.bits = edgeCut m b.bits from rfl,←cut] using ok

private theorem cover {m k rem prior bs} (co : Cover m k rem prior bs)
    (carry : ∀ b∈bs, blockAt m b.bits=some b → blockAt (reframe m vs) b.bits=some b) :
    Cover (reframe m vs) k rem prior bs := by
  induction co with
  | done nonforest => exact .done nonforest
  | step ne admit choice rest ih =>
    exact .step ne (carry _ (rest.prior_subset List.mem_cons_self) admit) choice (ih carry)

private theorem pairs {m bs rule k todo acc ps} (h : Pairing m bs rule k todo acc ps) :
    Pairing (reframe m vs) bs rule k todo acc ps := by
  induction h with
  | done => exact .done
  | step mem ok _ ih => exact .step mem ok ih

theorem move (ex : ChargeExchange m vs u t) {bs ps rule}
    (co : Cover m m.vertices.size (fullMask m.vertices.size) [] bs)
    (sat : ∀ b∈bs, b.bits.testBit u=b.bits.testBit t)
    (pa : Pairing m bs rule m.leaves.length (List.range m.leaves.length) [] ps)
    (metric : Metric m ps) (law : SiteLaw m bs ps) : Candidate (reframe m vs) rule := by
  refine ⟨bs,ps,?_,pairs pa,metric,law⟩
  change Cover (reframe m vs) vs.size (fullMask vs.size) [] bs
  rw [ex.size]
  exact cover co fun b hb adm => ex.admitted adm (sat b hb)

end ChargeExchange
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.ChargeExchange.move
