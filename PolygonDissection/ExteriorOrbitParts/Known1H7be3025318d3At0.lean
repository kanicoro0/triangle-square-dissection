import PolygonDissection.ExteriorReplayRegistry
namespace PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At0
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def keys : List (Nat × Nat) := [(0,0),(0,1),(0,2),(0,3),(0,5),(0,6),(0,9),(0,10),(0,12),(1,0),(1,1),(1,2),(1,3),(1,4),(1,6),(1,7),(1,9),(2,0),(2,1),(2,2),(2,3),(2,4),(2,5),(2,6),(2,7),(2,8),(2,9),(2,10),(2,11),(2,12),(3,1),(3,2)]
theorem included : keys ⊆ keysOf (Registry.checked 1) := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At0
#print axioms PolygonDissection.ExteriorPortWords.Search.Known1H7be3025318d3At0.included
