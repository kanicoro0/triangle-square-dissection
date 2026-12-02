import PolygonDissection.ExteriorLayoutRoutes
import PolygonDissection.ExteriorOrbitParts.Gate1
import PolygonDissection.ExteriorOrbitParts.Known1H7be3025318d3Joined
import PolygonDissection.ExteriorOrbitParts.Routes1H2cc8b3e83469
namespace PolygonDissection.ExteriorPortWords.Search.Routes1H2cc8b3e83469Routed
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem covered (arrows : List (ExclusionArrow 1))
    (same : arrows.map (fun a => (a.src,a.dst))=Routes1H2cc8b3e83469Data.edges) :
    orbitCover (residualKeys 1) Routes1H2cc8b3e83469Data.seeds arrows=true := by
  apply orbitCover_of_inventory Gate1.inventory (known:=Routes1H2cc8b3e83469Data.known) Known1H7be3025318d3Joined.included
  exact routed_of_index_rows same Routes1H2cc8b3e83469.checks
end PolygonDissection.ExteriorPortWords.Search.Routes1H2cc8b3e83469Routed
#print axioms PolygonDissection.ExteriorPortWords.Search.Routes1H2cc8b3e83469Routed.covered
