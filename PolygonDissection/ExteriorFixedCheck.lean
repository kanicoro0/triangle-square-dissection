import PolygonDissection.ExteriorFixedTransport

namespace PolygonDissection.ExteriorPortWords.Search.SiteFixed

structure Tables where
  forward : Array Nat
  backward : Array Nat
  reverse : Array Bool

def Tables.data (t : Tables) : MapData where
  leaf i := t.forward[i]?.getD 0
  flip i := t.reverse[i]?.getD false
  back q :=
    let i := t.backward[q.first]?.getD 0
    let j := t.backward[q.second]?.getD 0
    (Pick.mk i j (q.reverse ^^ t.reverse[i]?.getD false ^^ t.reverse[j]?.getD false)).normal

private def weightField (e : Leaf) := (e.row,e.negative)
private theorem weight_eq (y : Weight) {a b : Leaf} (h : weightField a=weightField b) :
    value y a=value y b := by
  obtain ⟨row,sign⟩ := Prod.mk.inj h
  simp only [value,row,sign]

def localTest (m n : Model) (d : MapData) (p : Pick) : Bool :=
  let q := d.move p
  decide (d.back q.normal=p) &&
  decide (weightField n.leaves[q.first]! = (weightField m.leaves[p.first]!)) &&
  decide (weightField n.leaves[q.second]! = (weightField m.leaves[p.second]!)) &&
  [q,q.swap].all fun u =>
    decide ((links m p).Perm (links n u)) &&
    (bansFor m).all fun b => !orderOK m [] b p || orderOK n [] b u

def test (m n : Model) (t : Tables) :=
  let d := t.data
  decide (m.vertices.size=n.vertices.size) && decide (m.groups=n.groups) &&
    decide (((List.range m.leaves.length).map d.leaf).Perm (List.range n.leaves.length)) &&
    decide ((ends m).Perm (ends n)) &&
    (List.range m.leaves.length).all fun j => (List.range j).all fun i =>
      [false,true].all fun z => localTest m n d ⟨i,j,z⟩

private theorem extract {m n t} (ok : test m n t=true) (p : Pick) (hp : bounded m p) :
    localTest m n t.data p=true := by
  obtain ⟨i,j,z⟩ := p
  have js := (Bool.and_eq_true_iff.mp ok).2
  have is := List.all_eq_true.mp js j (List.mem_range.mpr hp.2)
  exact List.all_eq_true.mp (List.all_eq_true.mp is i (List.mem_range.mpr hp.1)) z (by cases z <;> simp)

theorem checked_transport {m n t} (blocks : blocksOK m n=true) (ok : test m n t=true)
    {b} (hb : b∈bansFor m) (exc : ∀ ban∈bansFor n, ¬Candidate n ban) : ¬Candidate m b := by
  intro c
  have h := ok
  simp only [test,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨size,groups⟩,positions⟩,endpoints⟩,_⟩ := h
  apply exc b (by simpa only [bansFor,← groups] using hb)
  apply transport (d:=t.data) _ c
  refine ⟨size,blocks,positions,endpoints,?_,?_⟩
  · intro p hp
    have l := extract ok p hp
    simp only [localTest,Bool.and_eq_true,decide_eq_true_eq] at l
    exact l.1.1.1
  · intro p hp q eq
    have l := extract ok p hp
    simp only [localTest,Bool.and_eq_true,decide_eq_true_eq] at l
    obtain ⟨⟨⟨_,a⟩,b'⟩,checks⟩ := l
    have qu : q ∈ [t.data.move p,(t.data.move p).swap] := by simpa using eq
    obtain ⟨links',bans⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp checks q qu)
    refine ⟨of_decide_eq_true links',fun accepted => ?_,fun y => ?_⟩
    · simpa only [accepted,Bool.not_true,Bool.false_or] using List.all_eq_true.mp bans b hb
    · have one := weight_eq y a
      have two := weight_eq y b'
      rcases eq with rfl|rfl
      · exact congrArg₂ (·+·) one two
      · exact (congrArg₂ (·+·) two one).trans (Int.add_comm ..)

end PolygonDissection.ExteriorPortWords.Search.SiteFixed
#print axioms PolygonDissection.ExteriorPortWords.Search.SiteFixed.checked_transport
