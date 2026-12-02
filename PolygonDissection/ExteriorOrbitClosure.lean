import PolygonDissection.ExteriorResidualIndex
import PolygonDissection.ExteriorIndexedArrow

namespace PolygonDissection.ExteriorPortWords.Search
open ProblemStatement

/-- One step to an independently specified seed; cyclic arrows cannot
discharge a seed obligation. Repeated keys need no special handling. -/
def orbitCover (keys seeds : List (Nat × Nat)) (arrows : List (ExclusionArrow n)) :=
  keys.all fun k => seeds.contains k || arrows.any fun a => a.src==k && seeds.contains a.dst

theorem orbit_exclusions {n} {keys seeds} {arrows : List (ExclusionArrow n)}
    (all : orbitCover keys seeds arrows=true) (roots : ∀ k∈seeds, IndexedExclusion n k) :
    ∀ k∈keys, IndexedExclusion n k := by
  intro k hk
  rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp all k hk) with seed|via
  · exact roots k (List.contains_iff_mem.mp seed)
  · obtain ⟨a,_,ha⟩ := List.any_eq_true.mp via
    obtain ⟨eq,mem⟩ := Bool.and_eq_true_iff.mp ha
    simpa only [beq_iff_eq.mp eq] using a.pull (roots a.dst (List.contains_iff_mem.mp mem))

theorem original_of_orbit_seeds {s t : List (Nat × Nat)} {a : List (ExclusionArrow 1)} {b : List (ExclusionArrow 2)}
    (one : orbitCover (residualKeys 1) s a=true) (two : orbitCover (residualKeys 2) t b=true)
    (roots1 : ∀ k∈s, IndexedExclusion 1 k) (roots2 : ∀ k∈t, IndexedExclusion 2 k) :
    simpleGoal ∧ generalSimpleGoal ∧ ProblemArea.measureGeneralGoal SimplePolygon :=
  original_of_residual_keys (orbit_exclusions one roots1) (orbit_exclusions two roots2)

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.original_of_orbit_seeds
