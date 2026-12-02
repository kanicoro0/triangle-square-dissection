import PolygonDissection.ExteriorReplayRegistry
namespace PolygonDissection.ExteriorPortWords.Search.Known2H0028c736de99At32
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def keys : List (Nat × Nat) := [(1,53),(1,55),(1,56),(1,58),(1,59),(1,78),(1,79),(1,81),(1,82),(1,84),(1,85),(1,91),(1,92),(1,94),(1,95),(1,97),(1,98),(2,0),(2,2),(2,3),(2,7),(2,9),(2,21),(2,23),(2,28),(2,30),(2,42),(2,44),(2,49),(2,51),(2,84)]
theorem included : keys ⊆ keysOf (Registry.checked 2) := by decide +kernel
end PolygonDissection.ExteriorPortWords.Search.Known2H0028c736de99At32
#print axioms PolygonDissection.ExteriorPortWords.Search.Known2H0028c736de99At32.included
