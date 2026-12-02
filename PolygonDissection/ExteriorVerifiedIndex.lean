import PolygonDissection.ExteriorKernelFamily

namespace PolygonDissection.ExteriorPortWords.Search

/-- Each key carries the exclusion of the model at that lookup (including
all proper odd cuts), independent of its producer or evaluation strategy. -/
structure CheckedKey (f : Nat) where
  profile : Nat
  layout : Nat
  excludes : ∀ {m b}, lookup f profile layout=some m → b ∈ bansFor m → ¬Candidate m b

def checkedBatch {f : Nat} (rs : List Record)
    (h : ∀ r ∈ rs, ∀ {m b}, lookup f r.profile r.layout=some m → b∈bansFor m → ¬Candidate m b) :
    List (CheckedKey f) :=
  rs.attach.map fun (r : {r // r ∈ rs}) => ⟨r.val.profile,r.val.layout,fun hm hb => h r.val r.property hm hb⟩

def keysOf {f} (ks : List (CheckedKey f)) := ks.map fun r => (r.profile,r.layout)

theorem lookup_excluded {f i k m b} {ks : List (CheckedKey f)} (mem : (i,k) ∈ keysOf ks)
    (hm : lookup f i k=some m) (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain ⟨r,_,eq⟩ := List.mem_map.mp mem
  obtain ⟨rfl,rfl⟩ := Prod.mk.inj eq
  exact r.excludes hm hb

end PolygonDissection.ExteriorPortWords.Search
