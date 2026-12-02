import PolygonDissection.ExteriorRenamedTransport
import PolygonDissection.ExteriorConditionalSupport

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open SiteFixed
set_option maxHeartbeats 550000

def boundedTest (m : Model) (ok : Pick → Bool) :=
  (List.range m.leaves.length).all fun j => (List.range j).all fun i =>
    [false,true].all fun z => ok ⟨i,j,z⟩

private theorem at_pick {m ok} (test : boundedTest m ok=true) (p : Pick) (h : bounded m p) : ok p=true := by
  cases p with
  | mk i j z => exact List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp test j
      (List.mem_range.mpr h.2)) i (List.mem_range.mpr h.1)) z (by cases z <;> simp)

structure Data where
  sites : Sites
  leaves : Tables
  rows : Rows
  bans : Array Ban

def localGeometry (m n : Model) (d : Data) :=
  let a := d.leaves.data
  decide (((List.range m.leaves.length).map a.leaf).Perm (List.range n.leaves.length)) &&
    span d.rows [0,1,2] && span d.rows [3,4,5,6] && boundedTest m (fun p =>
      let q := a.move p
      decide (a.back q.normal=p) &&
        rowTest d.rows m.leaves[p.first]! n.leaves[q.first]! &&
        rowTest d.rows m.leaves[p.second]! n.leaves[q.second]! &&
        [q,q.swap].all (linkTest d.sites m n p))

def banRows (m n : Model) (d : Data) :=
  (bansFor m).zipIdx.all fun (b,i) =>
    let c := d.bans[i]!
    (bansFor n).contains c && boundedTest m (fun p =>
      let q := d.leaves.data.move p
      !orderOK m [] b p || (orderOK n [] c q && orderOK n [] c q.swap))

open private order_character aligned aligned_unordered from PolygonDissection.ExteriorFixedLinks in
private theorem order_split (m : Model) (bs : List Block) (b : Ban) (p : Pick) :
    orderOK m bs b p=true ↔ orderOK m [] b p=true ∧ orderOK m bs (.cut 0) p=true := by
  have triv : orderOK m [] (.cut 0) p=true := by simp [orderOK,Id.run]
  rw [order_character m bs b p,order_character m bs (.cut 0) p]
  simp [triv]

/-- The model-only part treats every complementary ban and both orders.
The cover-local part is independent of the ban. -/
def coverTest (m n : Model) (d : Data) (bc : List Block × List Block) :=
  let (bs,cs) := bc
  coverReplay n n.vertices.size (fullMask n.vertices.size) [] cs.reverse &&
    coverColors d.sites m n bs cs &&
    boundedTest m (fun p => let q := d.leaves.data.move p
      !orderOK m bs (.cut 0) p || (orderOK n cs (.cut 0) q && orderOK n cs (.cut 0) q.swap))

theorem checked_of_covers {m n : Model} {d : Data}
    (localOK : localGeometry m n d=true) (bans : banRows m n d=true)
    (covers : ∀ bs, Cover m m.vertices.size (fullMask m.vertices.size) [] bs →
      ∃ cs, Cover n n.vertices.size (fullMask n.vertices.size) [] cs ∧
        coverColors d.sites m n bs cs=true ∧ ∀ p, bounded m p →
        orderOK m bs (.cut 0) p=true → ∀ q,
          q=d.leaves.data.move p ∨ q=(d.leaves.data.move p).swap → orderOK n cs (.cut 0) q=true)
    {b} (hb : b∈bansFor m) (reject : ∀ c∈bansFor n, ¬Candidate n c) : ¬Candidate m b := by
  intro candidate
  obtain ⟨i,atI⟩ := List.getElem?_of_mem hb
  have ban := Bool.and_eq_true_iff.mp (List.all_eq_true.mp bans _ (List.mk_mem_zipIdx_iff_getElem?.mpr atI))
  apply reject d.bans[i]! (List.contains_iff_mem.mp ban.1)
  simp only [localGeometry,Bool.and_eq_true,decide_eq_true_eq] at localOK
  obtain ⟨⟨⟨perm,tr⟩,sq⟩,geom⟩ := localOK
  have facts (p) (h : bounded m p) := at_pick geom p h
  apply transport d.leaves.data d.sites d.rows perm _ tr sq _ _ candidate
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
  · intro bs co
    obtain ⟨target,co',colors,compat⟩ := covers bs co
    refine ⟨target,co',colors,?_⟩
    intro p hp legal q order
    obtain ⟨base,palette⟩ := (order_split m _ _ p).mp legal
    have rb := at_pick ban.2 p hp
    simp only [base,Bool.not_true,Bool.false_or,Bool.and_eq_true] at rb
    apply (order_split n target _ q).mpr
    refine ⟨?_,compat p hp palette q order⟩
    rcases order with rfl|rfl
    · exact rb.1
    · exact rb.2

theorem checked {m n : Model} {d : Data} {cs : List (List Block × List Block)}
    (localOK : localGeometry m n d=true) (bans : banRows m n d=true)
    (census : ∀ bs, Cover m m.vertices.size (fullMask m.vertices.size) [] bs → bs∈cs.map Prod.fst)
    (tested : cs.all (coverTest m n d)=true)
    {b} (hb : b∈bansFor m) (reject : ∀ c∈bansFor n, ¬Candidate n c) : ¬Candidate m b := by
  apply checked_of_covers localOK bans _ hb reject
  intro bs co
  obtain ⟨⟨_,target⟩,mem,rfl⟩ := List.mem_map.mp (census _ co)
  have h := List.all_eq_true.mp tested _ mem
  simp only [coverTest,Bool.and_eq_true] at h
  obtain ⟨⟨rc,colors⟩,compat⟩ := h
  refine ⟨target,read_cover rc,colors,?_⟩
  intro p hp legal q order
  have rp := at_pick compat p hp
  simp only [legal,Bool.not_true,Bool.false_or,Bool.and_eq_true] at rp
  rcases order with rfl|rfl
  · exact rp.1
  · exact rp.2

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.checked
