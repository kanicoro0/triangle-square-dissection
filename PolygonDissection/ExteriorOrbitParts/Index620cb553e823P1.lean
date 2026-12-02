import PolygonDissection.ExteriorOrbitParts.Expand1P22L8ToP22L12
import PolygonDissection.ExteriorOrbitParts.GroupArrows08d279fabadbd6a4
import PolygonDissection.ExteriorOrbitParts.GroupArrows320cc94415b0d565
import PolygonDissection.ExteriorOrbitParts.GroupArrows3c93571e918f400b
import PolygonDissection.ExteriorOrbitParts.GroupArrows41e097b2fcfb1077
import PolygonDissection.ExteriorOrbitParts.GroupArrows578ed197c36139ef
import PolygonDissection.ExteriorOrbitParts.GroupArrows5d520e3d25a99106
import PolygonDissection.ExteriorOrbitParts.GroupArrows62b12519e60c971c
import PolygonDissection.ExteriorOrbitParts.GroupArrows643ddd2bbb6114db
import PolygonDissection.ExteriorOrbitParts.GroupArrows6a473b9fda7552a0
import PolygonDissection.ExteriorOrbitParts.GroupArrows7eb8ff02f7172a94
import PolygonDissection.ExteriorOrbitParts.GroupArrows817c0cefe1d55764
import PolygonDissection.ExteriorOrbitParts.GroupArrows858b35df1a53a8bd
import PolygonDissection.ExteriorOrbitParts.GroupArrows85dfd67714f71ea2
import PolygonDissection.ExteriorOrbitParts.GroupArrows869c906f6dd73d59
import PolygonDissection.ExteriorOrbitParts.GroupArrows8c024db6daf24ea2
import PolygonDissection.ExteriorOrbitParts.GroupArrows96fcdcbfda5a5173
import PolygonDissection.ExteriorOrbitParts.GroupArrowsac3148970f19a484
import PolygonDissection.ExteriorOrbitParts.GroupArrowsbd76979eb9551382
import PolygonDissection.ExteriorOrbitParts.GroupArrowsbe7cffbaa3f70032
import PolygonDissection.ExteriorOrbitParts.GroupArrowscfe8c54456faa019
import PolygonDissection.ExteriorOrbitParts.GroupArrowsd0de9229c1c5ad35
import PolygonDissection.ExteriorOrbitParts.GroupArrowsdbad240012b072f0
import PolygonDissection.ExteriorOrbitParts.GroupArrowsdeeeec4e92959c05
import PolygonDissection.ExteriorOrbitParts.GroupArrowseb42e7f737ff0068
import PolygonDissection.ExteriorOrbitParts.GroupArrowsf4db4c7afff1c8af
import PolygonDissection.ExteriorOrbitSlices
namespace PolygonDissection.ExteriorPortWords.Search.Index620cb553e823P1
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def seeds : List (Nat × Nat) := [(0,5),(1,2),(1,12),(3,2),(4,0),(4,2),(4,12),(6,0),(6,2),(6,12),(9,0),(9,2),(9,12),(14,0),(14,2),(14,12),(15,0),(15,2),(15,12),(17,2),(17,12),(22,0),(22,1),(22,2),(22,8),(22,12),(24,1),(24,3),(24,6)]
def arrows : List (ExclusionArrow 1) := [GroupArrowseb42e7f737ff0068.From1P9L5ToP9L2.arrow,GroupArrowseb42e7f737ff0068.From1P9L8ToP9L2.arrow,GroupArrowseb42e7f737ff0068.From1P9L9ToP9L2.arrow,GroupArrowseb42e7f737ff0068.From1P9L10ToP9L2.arrow,GroupArrowseb42e7f737ff0068.From1P9L11ToP9L2.arrow,GroupArrowseb42e7f737ff0068.From1P10L2ToP9L2.arrow,GroupArrows85dfd67714f71ea2.From1P10L5ToP9L2.arrow,GroupArrows85dfd67714f71ea2.From1P10L8ToP9L2.arrow,GroupArrows85dfd67714f71ea2.From1P10L9ToP9L2.arrow,GroupArrows85dfd67714f71ea2.From1P10L10ToP9L2.arrow,GroupArrows85dfd67714f71ea2.From1P10L11ToP9L2.arrow,GroupArrows41e097b2fcfb1077.From1P15L5ToP15L2.arrow,GroupArrows41e097b2fcfb1077.From1P15L8ToP15L2.arrow,GroupArrows41e097b2fcfb1077.From1P15L9ToP15L2.arrow,GroupArrows41e097b2fcfb1077.From1P15L10ToP15L2.arrow,GroupArrows41e097b2fcfb1077.From1P15L11ToP15L2.arrow,GroupArrows41e097b2fcfb1077.From1P19L2ToP15L2.arrow,GroupArrows41e097b2fcfb1077.From1P19L5ToP15L2.arrow,GroupArrows41e097b2fcfb1077.From1P19L8ToP15L2.arrow,GroupArrows817c0cefe1d55764.From1P19L9ToP15L2.arrow,GroupArrows817c0cefe1d55764.From1P19L10ToP15L2.arrow,GroupArrows817c0cefe1d55764.From1P19L11ToP15L2.arrow,GroupArrows3c93571e918f400b.From1P15L1ToP15L0.arrow,GroupArrows3c93571e918f400b.From1P15L4ToP15L0.arrow,GroupArrows3c93571e918f400b.From1P15L6ToP15L0.arrow,GroupArrows3c93571e918f400b.From1P15L7ToP15L0.arrow,GroupArrows3c93571e918f400b.From1P19L0ToP15L0.arrow,GroupArrows3c93571e918f400b.From1P19L1ToP15L0.arrow,GroupArrows3c93571e918f400b.From1P19L3ToP15L0.arrow,GroupArrows3c93571e918f400b.From1P19L4ToP15L0.arrow,GroupArrows96fcdcbfda5a5173.From1P19L6ToP15L0.arrow,GroupArrows96fcdcbfda5a5173.From1P19L7ToP15L0.arrow,GroupArrowsf4db4c7afff1c8af.From1P4L1ToP4L0.arrow,GroupArrowsf4db4c7afff1c8af.From1P4L3ToP4L0.arrow,GroupArrowsf4db4c7afff1c8af.From1P4L4ToP4L0.arrow,GroupArrowsf4db4c7afff1c8af.From1P4L6ToP4L0.arrow,GroupArrowsf4db4c7afff1c8af.From1P4L7ToP4L0.arrow,GroupArrowsdbad240012b072f0.From1P4L5ToP4L2.arrow,GroupArrowsdbad240012b072f0.From1P4L8ToP4L2.arrow,GroupArrowsdbad240012b072f0.From1P4L9ToP4L2.arrow,GroupArrowsdbad240012b072f0.From1P4L10ToP4L2.arrow,GroupArrowsdbad240012b072f0.From1P4L11ToP4L2.arrow,GroupArrows869c906f6dd73d59.From1P6L5ToP6L2.arrow,GroupArrows869c906f6dd73d59.From1P6L8ToP6L2.arrow,GroupArrows869c906f6dd73d59.From1P6L9ToP6L2.arrow,GroupArrows869c906f6dd73d59.From1P6L10ToP6L2.arrow,GroupArrows869c906f6dd73d59.From1P6L11ToP6L2.arrow,GroupArrowsbe7cffbaa3f70032.From1P14L1ToP14L0.arrow,GroupArrowsbe7cffbaa3f70032.From1P14L3ToP14L0.arrow,GroupArrowsbe7cffbaa3f70032.From1P14L4ToP14L0.arrow,GroupArrowsbe7cffbaa3f70032.From1P14L6ToP14L0.arrow,GroupArrowsbe7cffbaa3f70032.From1P14L7ToP14L0.arrow,GroupArrows5d520e3d25a99106.From1P14L5ToP14L2.arrow,GroupArrows5d520e3d25a99106.From1P14L8ToP14L2.arrow,GroupArrows5d520e3d25a99106.From1P14L9ToP14L2.arrow,GroupArrows5d520e3d25a99106.From1P14L10ToP14L2.arrow,GroupArrows5d520e3d25a99106.From1P14L11ToP14L2.arrow,GroupArrowsdeeeec4e92959c05.From1P17L5ToP17L2.arrow,GroupArrowsdeeeec4e92959c05.From1P17L8ToP17L2.arrow,GroupArrowsdeeeec4e92959c05.From1P17L9ToP17L2.arrow,GroupArrowsdeeeec4e92959c05.From1P17L10ToP17L2.arrow,GroupArrowsdeeeec4e92959c05.From1P17L11ToP17L2.arrow,GroupArrows320cc94415b0d565.From1P1L5ToP1L2.arrow,GroupArrows320cc94415b0d565.From1P1L8ToP1L2.arrow,GroupArrows320cc94415b0d565.From1P1L10ToP1L2.arrow,GroupArrows320cc94415b0d565.From1P1L11ToP1L2.arrow,GroupArrows643ddd2bbb6114db.From1P6L1ToP6L0.arrow,GroupArrows643ddd2bbb6114db.From1P6L4ToP6L0.arrow,GroupArrows643ddd2bbb6114db.From1P6L6ToP6L0.arrow,GroupArrows643ddd2bbb6114db.From1P6L7ToP6L0.arrow,GroupArrows08d279fabadbd6a4.From1P22L5ToP22L2.arrow,GroupArrows08d279fabadbd6a4.From1P22L9ToP22L2.arrow,GroupArrows08d279fabadbd6a4.From1P22L10ToP22L2.arrow,GroupArrowsbd76979eb9551382.From1P3L5ToP3L2.arrow,GroupArrowsbd76979eb9551382.From1P3L9ToP3L2.arrow,GroupArrowsbd76979eb9551382.From1P3L10ToP3L2.arrow,GroupArrowscfe8c54456faa019.From1P22L4ToP22L1.arrow,GroupArrowscfe8c54456faa019.From1P22L6ToP22L1.arrow,GroupArrowscfe8c54456faa019.From1P22L7ToP22L1.arrow,GroupArrowsac3148970f19a484.From1P0L8ToP0L5.arrow,GroupArrowsac3148970f19a484.From1P0L11ToP0L5.arrow,GroupArrows578ed197c36139ef.From1P10L12ToP9L12.arrow,GroupArrows858b35df1a53a8bd.From1P19L12ToP15L12.arrow,GroupArrows6a473b9fda7552a0.From1P22L11ToP22L8.arrow,GroupArrows7eb8ff02f7172a94.From1P24L4ToP24L1.arrow,GroupArrows8c024db6daf24ea2.From1P24L5ToP24L3.arrow,GroupArrowsd0de9229c1c5ad35.From1P10L7ToP9L0.arrow,GroupArrows62b12519e60c971c.From1P22L3ToP22L0.arrow]
def terminals : List (Nat × Nat) := [(0,5),(1,2),(1,12),(3,2),(4,0),(4,2),(4,12),(6,0),(6,2),(6,12),(9,0),(9,2),(9,12),(14,0),(14,2),(14,12),(15,0),(15,2),(15,12),(17,2),(17,12),(22,0),(22,1),(22,2),(22,12),(24,1),(24,3),(24,6)]
def pending : List (Nat × Nat) := [(1,12),(4,0),(4,2),(4,12),(6,2),(6,12),(9,2),(9,12),(14,0),(14,2),(14,12),(15,2),(15,12),(17,2),(17,12),(22,2),(22,12),(24,1),(24,3),(24,6)]
def proved : List (Nat × Nat) := [(0,5),(1,2),(3,2),(6,0),(9,0),(15,0),(22,0),(22,1)]
def substitutions : List (ExclusionArrow 1) := [Expand1P22L8ToP22L12.arrow]
theorem roots (supplied : ∀ k∈pending, IndexedExclusion 1 k) : ∀ k∈seeds, IndexedExclusion 1 k := by
  apply orbit_exclusions (seeds:=terminals) (arrows:=substitutions) (by decide +kernel)
  have ready : ∀ k∈proved, IndexedExclusion 1 k := seed_exclusions_of_registry (by decide +kernel)
  have complete : terminals ⊆ proved ++ pending := by decide +kernel
  intro k hk
  rcases List.mem_append.mp (complete hk) with old|remaining
  · exact ready k old
  · exact supplied k remaining
end PolygonDissection.ExteriorPortWords.Search.Index620cb553e823P1
#print axioms PolygonDissection.ExteriorPortWords.Search.Index620cb553e823P1.roots
