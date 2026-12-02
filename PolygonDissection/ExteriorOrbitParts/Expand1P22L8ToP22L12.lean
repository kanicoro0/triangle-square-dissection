import PolygonDissection.ExteriorFiberCertificate
namespace PolygonDissection.ExteriorPortWords.Search.Expand1P22L8ToP22L12
open Renamed
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def sourceRecord : Record :=
  ⟨22,8,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,0,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,1,false⟩,⟨5,6,0,2,false⟩,⟨6,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨13,14,2,7,true⟩,⟨15,13,2,7,true⟩],3⟩,
   []⟩
private def destRecord : Record :=
  ⟨22,12,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,0,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,1,false⟩,⟨5,6,0,2,false⟩,⟨6,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨13,15,2,7,true⟩,⟨16,13,2,7,true⟩],3⟩,
   []⟩
private abbrev m := sourceRecord.model
private abbrev n := destRecord.model
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,16],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5)]⟩
private def owner : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,14,15]
private def fibers : Array (List Nat) := #[[0],[1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12],[13],[14,15],[16]]
private def pull : PartitionPull m n where
  data := data
  used := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]
  geom := by decide +kernel
  rules := by decide +kernel
  endsOK := by decide +kernel
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
private def weights : FiberWeights m n owner :=
  fiberWeightsOfTest (fibers:=fibers) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)
private def expansion := expansionOfWeights pull weights (by decide) (by decide) (by decide)
  (by decide +kernel) (by decide +kernel)
def arrow : ExclusionArrow 1 :=
  expansion.arrow (src:=(22,8)) (dst:=(22,12)) (by decide +kernel) (by decide +kernel)
theorem transfer : IndexedExclusion 1 (22,12) → IndexedExclusion 1 (22,8) := arrow.pull
end PolygonDissection.ExteriorPortWords.Search.Expand1P22L8ToP22L12
#print axioms PolygonDissection.ExteriorPortWords.Search.Expand1P22L8ToP22L12.transfer
