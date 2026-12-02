import PolygonDissection.ExteriorReplayRegistry
namespace PolygonDissection.ExteriorPortWords.Search.Known2H0028c736de99At0
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def keys : List (Nat × Nat) := [(0,0),(0,1),(0,2),(0,11),(0,23),(0,25),(0,111),(0,128),(0,133),(0,159),(0,160),(0,164),(0,184),(1,0),(1,1),(1,3),(1,4),(1,6),(1,7),(1,13),(1,14),(1,16),(1,17),(1,19),(1,20),(1,39),(1,40),(1,42),(1,43),(1,45),(1,46),(1,52)]
theorem included : keys ⊆ keysOf (Registry.checked 2) := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Known2H0028c736de99At0
#print axioms PolygonDissection.ExteriorPortWords.Search.Known2H0028c736de99At0.included
