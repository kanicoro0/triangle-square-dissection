import PolygonDissection.ExteriorReplayRegistry
namespace PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At96
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def keys : List (Nat × Nat) := [(11,6),(11,7),(11,8),(11,9),(11,10),(11,11),(11,12),(12,0),(12,1),(12,2),(12,3),(12,4),(12,5),(12,6),(12,7),(12,8),(12,9),(12,10),(12,11),(12,12),(13,0),(13,1),(13,2),(13,3),(13,4),(13,5),(13,6),(13,7),(13,8),(13,9),(13,10),(13,11)]
theorem included : keys ⊆ keysOf (Registry.checked 1) := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At96
#print axioms PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At96.included
