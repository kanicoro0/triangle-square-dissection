import PolygonDissection.ExteriorOrbitParts.Known1H7be3025318d3At0
import PolygonDissection.ExteriorOrbitParts.Known1H7be3025318d3At128
import PolygonDissection.ExteriorOrbitParts.Known1H7be3025318d3At160
import PolygonDissection.ExteriorOrbitParts.Known1H7be3025318d3At192
import PolygonDissection.ExteriorOrbitParts.Known1H7be3025318d3At32
import PolygonDissection.ExteriorOrbitParts.Known1H7be3025318d3At64
import PolygonDissection.ExteriorOrbitParts.Known1H7be3025318d3At96
namespace PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3Joined
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def keys := (Known1H7be3025318d3At0.keys ++ (Known1H7be3025318d3At32.keys ++ (Known1H7be3025318d3At64.keys ++ (Known1H7be3025318d3At96.keys ++ (Known1H7be3025318d3At128.keys ++ (Known1H7be3025318d3At160.keys ++ (Known1H7be3025318d3At192.keys ++ [])))))))
theorem included : keys ⊆ keysOf (Registry.checked 1) := (List.append_subset.mpr ⟨Known1H7be3025318d3At0.included,(List.append_subset.mpr ⟨Known1H7be3025318d3At32.included,(List.append_subset.mpr ⟨Known1H7be3025318d3At64.included,(List.append_subset.mpr ⟨Known1H7be3025318d3At96.included,(List.append_subset.mpr ⟨Known1H7be3025318d3At128.included,(List.append_subset.mpr ⟨Known1H7be3025318d3At160.included,(List.append_subset.mpr ⟨Known1H7be3025318d3At192.included,(List.nil_subset _)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3Joined
#print axioms PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3Joined.included
