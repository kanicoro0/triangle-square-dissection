import PolygonDissection.ExteriorReplayRegistry
namespace PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At64
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def keys : List (Nat × Nat) := [(7,11),(7,12),(8,0),(8,1),(8,2),(8,3),(8,4),(8,5),(8,6),(8,7),(8,8),(8,9),(8,10),(8,11),(8,12),(9,0),(9,1),(9,3),(9,4),(9,6),(9,7),(10,0),(10,1),(10,3),(10,4),(10,6),(11,0),(11,1),(11,2),(11,3),(11,4),(11,5)]
theorem included : keys ⊆ keysOf (Registry.checked 1) := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At64
#print axioms PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At64.included
