import PolygonDissection.ExteriorMaskWalk
import Batteries.Tactic.OpenPrivate

namespace PolygonDissection.ExteriorPortWords.Search.WeightMasks
open private filtered_sound from PolygonDissection.ExteriorFilteredCover

/-- The proposed list is allowed to over-cover. Its inclusion of every real
Cover is checked once, independently of all bans, weights and matchings. -/
def coversCheck (m : Model) (cert : List (List Block)) :=
  filteredCover m.leaves.length (fun bs => cert.contains bs) m.vertices.size
    (fullMask m.vertices.size) [] (groupedCatalog m)

theorem listed {m cert bs} (ok : coversCheck m cert=true)
    (h : Cover m m.vertices.size (fullMask m.vertices.size) [] bs) : bs∈cert := by
  exact List.contains_iff_mem.mp (filtered_sound _ h _ (fun _ ha _ _ => grouped_cover ha) ok)

def batch (m : Model) (ys : List Weight) (table : Array (Array (Nat × Nat))) (rows : List (List Block)) :=
  rows.all fun bs => (bansFor m).all (matchCheck m ys table bs)

theorem batch_append (m ys table) (a b : List (List Block)) :
    batch m ys table (a++b)=(batch m ys table a && batch m ys table b) := List.all_append

/-- Candidate refutation using a checked cover census, a shared checked
signed-weight matrix, and individually resumable cover/ban decisions. -/
theorem certificate_refute {m : Model} {ys : List Weight} {table : Array (Array (Nat × Nat))} {cert : List (List Block)}
    (covered : coversCheck m cert=true)
    (weights : ∀ i<m.leaves.length, ∀ j<m.leaves.length, (table[i]!)[j]! =signs m ys i j)
    (each : ∀ bs∈cert, ∀ b∈bansFor m, matchCheck m ys table bs b=true)
    {ban} (hb : ban∈bansFor m) : ¬Candidate m ban := by
  rintro ⟨bs,ps,co,pa,metric,sites⟩
  exact match_false weights pa (each _ (listed covered co) _ hb) metric sites

end PolygonDissection.ExteriorPortWords.Search.WeightMasks
#print axioms PolygonDissection.ExteriorPortWords.Search.WeightMasks.certificate_refute
