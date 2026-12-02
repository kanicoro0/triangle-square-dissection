import PolygonDissection.ExteriorReplayRegistry
namespace PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At192
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def keys : List (Nat × Nat) := [(23,9),(23,10),(23,11),(23,12),(24,0),(24,2),(25,0),(25,1),(25,2),(25,3),(25,5),(25,6),(25,8),(25,9),(25,10),(25,11),(25,12)]
theorem included : keys ⊆ keysOf (Registry.checked 1) := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At192
#print axioms PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At192.included
