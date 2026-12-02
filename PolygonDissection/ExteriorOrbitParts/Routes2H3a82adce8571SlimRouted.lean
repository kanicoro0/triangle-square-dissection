import PolygonDissection.ExteriorLayoutRoutes
import PolygonDissection.ExteriorOrbitParts.Gate2
import PolygonDissection.ExteriorOrbitParts.Known2H0028c736de99Joined
import PolygonDissection.ExteriorOrbitParts.Routes2H3a82adce8571Slim
namespace PolygonDissection.ExteriorPortWords.Search.Routes2H3a82adce8571SlimRouted
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem covered (arrows : List (ExclusionArrow 2))
    (same : arrows.map (fun a => (a.src,a.dst))=Routes2H3a82adce8571SlimData.edges) :
    orbitCover (residualKeys 2) Routes2H3a82adce8571SlimData.seeds arrows=true := by
  apply orbitCover_of_inventory Gate2.inventory (known:=Routes2H3a82adce8571SlimData.known) Known2H0028c736de99Joined.included
  exact routed_of_index_rows same Routes2H3a82adce8571Slim.checks
end PolygonDissection.ExteriorPortWords.Search.Routes2H3a82adce8571SlimRouted
#print axioms PolygonDissection.ExteriorPortWords.Search.Routes2H3a82adce8571SlimRouted.covered
