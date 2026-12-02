import PolygonDissection.ExteriorFiniteCheck

namespace PolygonDissection.ExteriorPortWords.Search

def bansFor (m : Model) : List Ban :=
  [.half,.anchor] ++ ((List.range (fullMask m.groups)).filter fun k => k%2==1).map Ban.cut

theorem bans_cut (m : Model) {k : Nat} (hk : k<fullMask m.groups) (odd : k%2=1) :
    Ban.cut k ∈ bansFor m := by simp [bansFor,hk,odd]

def verifyModel (m : Model) (ys : List Weight) : Bool :=
  coverCheck m.leaves.length (catalog m) (fun bs => (bansFor m).all fun rule =>
    pairCheck m bs rule (terminal m ys bs) m.leaves.length (List.range m.leaves.length) [])
    m.vertices.size (fullMask m.vertices.size) []

theorem verifyModel_sound {m ys} (checked : verifyModel m ys=true) (b : Ban) (hb : b∈bansFor m) :
    ¬Candidate m b := by
  rintro ⟨bs,ps,co,pa,metric,cap⟩
  have hh := coverCheck_sound _ co checked
  exact terminal_false (pairCheck_sound _ pa (List.all_eq_true.mp hh b hb)) metric cap

/-- Cache an indexed concrete model by definitional computation, then keep
the common verifier independent of the size of the entire model list. -/
structure Record where
  profile : Nat
  layout : Nat
  model : Model
  weights : List Weight

def lookup (f i k : Nat) := (recorded f)[i]?.bind fun p => (modelList p)[k]?

def validRecord (f : Nat) (r : Record) :=
  decide (lookup f r.profile r.layout = some r.model) && verifyModel r.model r.weights

theorem record_sound {f r m} (h : validRecord f r=true)
    (hm : lookup f r.profile r.layout=some m) {b} (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain ⟨eq,checked⟩ := Bool.and_eq_true_iff.mp h
  have same := Option.some.inj (hm.symm.trans (of_decide_eq_true eq))
  subst m
  exact verifyModel_sound checked b hb

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.record_sound
