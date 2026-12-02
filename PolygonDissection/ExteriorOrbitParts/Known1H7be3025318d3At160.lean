import PolygonDissection.ExteriorReplayRegistry
namespace PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At160
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def keys : List (Nat × Nat) := [(18,10),(18,11),(18,12),(20,2),(20,5),(20,8),(20,9),(20,10),(20,11),(20,12),(21,0),(21,1),(21,2),(21,3),(21,4),(21,5),(21,6),(21,7),(21,8),(21,9),(21,10),(21,11),(21,12),(22,0),(22,1),(23,0),(23,1),(23,2),(23,3),(23,5),(23,6),(23,8)]
theorem included : keys ⊆ keysOf (Registry.checked 1) := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At160
#print axioms PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At160.included
