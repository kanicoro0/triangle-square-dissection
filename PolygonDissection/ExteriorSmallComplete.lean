import PolygonDissection.ExteriorSize
import PolygonDissection.ExteriorProfile173
import PolygonDissection.ExteriorReplays.Zero12x00
import PolygonDissection.ExteriorReplays.Zero12x01
import PolygonDissection.ExteriorReplays.Zero12x02
import PolygonDissection.ExteriorReplays.Zero12x03
import PolygonDissection.ExteriorReplays.Zero12x04
import PolygonDissection.ExteriorReplays.Zero12x05
import PolygonDissection.ExteriorReplays.Zero12x06
import PolygonDissection.ExteriorReplays.Zero12x07
import PolygonDissection.ExteriorReplays.Zero12x08
import PolygonDissection.ExteriorReplays.Zero12x09
import PolygonDissection.ExteriorReplays.Zero12x10
import PolygonDissection.ExteriorReplays.Zero12x11
import PolygonDissection.ExteriorReplays.Zero12x12
import PolygonDissection.ExteriorReplays.Zero12x13
import PolygonDissection.ExteriorReplays.Zero12x14
import PolygonDissection.ExteriorReplays.One20
import PolygonDissection.ExteriorReplays.One12Rest

namespace PolygonDissection.ExteriorPortWords.Search.Small

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Key := Nat × Nat

def keys (rs : List Record) : List Key := rs.map fun r => (r.profile,r.layout)

def Sound (f : Nat) (ks : List Key) : Prop :=
  ∀ x ∈ ks, ∀ {m b}, lookup f x.1 x.2 = some m → b ∈ bansFor m → ¬ Candidate m b

private theorem batch {f rs} (h : ∀ r ∈ rs, ∀ {m b}, lookup f r.profile r.layout = some m →
    b ∈ bansFor m → ¬ Candidate m b) : Sound f (keys rs) := by
  intro x hx m b hm hb
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hx
  exact h r hr hm hb

private theorem combine {f a b} (ha : Sound f a) (hb : Sound f b) : Sound f (a++b) := by
  intro x hx m rule hm hr
  exact (List.mem_append.mp hx).elim (fun h => ha x h hm hr) (fun h => hb x h hm hr)

private theorem special : Sound 0 [(173,0)] := by
  intro x hx m b hm hb
  obtain rfl := List.mem_singleton.mp hx
  have he : lookup 0 173 0 = some Example173.shape := by decide
  have eq := Option.some.inj (he.symm.trans hm)
  subst m
  apply Example173.excluded (m:=Example173.shape)
  · rw [Example173.input_eq]; exact List.mem_singleton_self _
  · exact hb

def verified0 : List Key := keys Zero12x00.records ++ (keys Zero12x01.records ++ (keys Zero12x02.records ++ (keys Zero12x03.records ++ (keys Zero12x04.records ++ (keys Zero12x05.records ++ (keys Zero12x06.records ++ (keys Zero12x07.records ++ (keys Zero12x08.records ++ (keys Zero12x09.records ++ (keys Zero12x10.records ++ (keys Zero12x11.records ++ (keys Zero12x12.records ++ (keys Zero12x13.records ++ (keys Zero12x14.records ++ ([(173,0)])))))))))))))))
private theorem verified0_sound : Sound 0 verified0 := by
  unfold verified0
  apply combine (batch (fun _ => Zero12x00.excluded))
  apply combine (batch (fun _ => Zero12x01.excluded))
  apply combine (batch (fun _ => Zero12x02.excluded))
  apply combine (batch (fun _ => Zero12x03.excluded))
  apply combine (batch (fun _ => Zero12x04.excluded))
  apply combine (batch (fun _ => Zero12x05.excluded))
  apply combine (batch (fun _ => Zero12x06.excluded))
  apply combine (batch (fun _ => Zero12x07.excluded))
  apply combine (batch (fun _ => Zero12x08.excluded))
  apply combine (batch (fun _ => Zero12x09.excluded))
  apply combine (batch (fun _ => Zero12x10.excluded))
  apply combine (batch (fun _ => Zero12x11.excluded))
  apply combine (batch (fun _ => Zero12x12.excluded))
  apply combine (batch (fun _ => Zero12x13.excluded))
  apply combine (batch (fun _ => Zero12x14.excluded))
  exact special
def verified1 : List Key := keys One20.records ++ (keys One12Rest.records ++ ([]))
private theorem verified1_sound : Sound 1 verified1 := by
  unfold verified1
  apply combine (batch (fun _ => One20.excluded))
  apply combine (batch (fun _ => One12Rest.excluded))
  simp [Sound]

/-- Project the indices at the point of enumeration, retaining genuine repeated layouts. -/
def atMostTwelve (f : Nat) : List Key :=
  (recorded f).zipIdx.flatMap fun (p,i) =>
    if (base p).1.vertices.size ≤ 12 then
      (modelList p).zipIdx.filterMap fun (m,k) =>
        if m.vertices.size ≤ 12 then some (i,k) else none
    else []

private theorem present {f i k m} (hm : lookup f i k = some m) (small : m.vertices.size ≤ 12) :
    (i,k) ∈ atMostTwelve f := by
  unfold lookup at hm
  cases hp : (recorded f)[i]? with
  | none => simp [hp] at hm
  | some p =>
    simp [hp] at hm
    apply List.mem_flatMap.mpr
    refine ⟨(p,i), List.mk_mem_zipIdx_iff_getElem?.mpr hp, ?_⟩
    have hl := (base_size_le (List.mem_of_getElem? hm)).trans small
    simp only [if_pos hl]
    apply List.mem_filterMap.mpr
    exact ⟨(m,k),List.mk_mem_zipIdx_iff_getElem?.mpr hm,by simp [small]⟩

theorem coverage0 : (atMostTwelve 0).all (verified0.contains ·) = true := by decide +kernel
theorem coverage1 : (atMostTwelve 1).all (verified1.contains ·) = true := by decide +kernel
theorem coverage2 : atMostTwelve 2 = [] := by decide +kernel

/-- Every layout at every allowed flat count with at most twelve named sites
excludes each of the three complementary directional failure types. -/
theorem excluded {f i k m b} (flats : f ≤ 2) (hm : lookup f i k = some m)
    (small : m.vertices.size ≤ 12) (hb : b ∈ bansFor m) : ¬ Candidate m b := by
  have mem := present hm small
  interval_cases f
  · exact verified0_sound _ (by simpa using List.all_eq_true.mp coverage0 _ mem) hm hb
  · exact verified1_sound _ (by simpa using List.all_eq_true.mp coverage1 _ mem) hm hb
  · simp [coverage2] at mem

end PolygonDissection.ExteriorPortWords.Search.Small
#print axioms PolygonDissection.ExteriorPortWords.Search.Small.excluded
