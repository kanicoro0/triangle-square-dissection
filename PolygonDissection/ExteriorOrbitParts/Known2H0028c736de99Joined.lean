import PolygonDissection.ExteriorOrbitParts.Known2H0028c736de99At0
import PolygonDissection.ExteriorOrbitParts.Known2H0028c736de99At32
namespace PolygonDissection.ExteriorPortWords.Search.Known2H0028c736de99Joined
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def keys := (Known2H0028c736de99At0.keys ++ (Known2H0028c736de99At32.keys ++ []))
theorem included : keys ⊆ keysOf (Registry.checked 2) := (List.append_subset.mpr ⟨Known2H0028c736de99At0.included,(List.append_subset.mpr ⟨Known2H0028c736de99At32.included,(List.nil_subset _)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.Known2H0028c736de99Joined
#print axioms PolygonDissection.ExteriorPortWords.Search.Known2H0028c736de99Joined.included
