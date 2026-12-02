import PolygonDissection.ExteriorReplayRegistry
namespace PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At128
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def keys : List (Nat × Nat) := [(13,12),(15,0),(15,3),(16,0),(16,1),(16,2),(16,3),(16,4),(16,5),(16,6),(16,7),(16,8),(16,9),(16,10),(16,11),(16,12),(17,0),(17,1),(17,3),(17,4),(17,6),(17,7),(18,0),(18,1),(18,2),(18,3),(18,4),(18,5),(18,6),(18,7),(18,8),(18,9)]
theorem included : keys ⊆ keysOf (Registry.checked 1) := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At128
#print axioms PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At128.included
