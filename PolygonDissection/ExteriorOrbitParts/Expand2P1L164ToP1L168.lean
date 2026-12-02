import PolygonDissection.ExteriorFiberCertificate
namespace PolygonDissection.ExteriorPortWords.Search.Expand2P1L164ToP1L168
open Renamed
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def sourceRecord : Record :=
  ⟨1,164,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨false,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨6,15,2,7,true⟩,⟨16,6,2,7,true⟩,⟨14,17,3,8,false⟩,⟨13,14,3,8,true⟩,⟨17,13,3,8,true⟩],4⟩,
   []⟩
private def destRecord : Record :=
  ⟨1,168,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,3,6⟩,⟨false,2,0⟩,⟨false,2,0⟩,⟨true,2,0⟩,⟨true,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨15,16,2,7,false⟩,⟨6,15,2,7,true⟩,⟨16,6,2,7,true⟩,⟨17,18,3,8,false⟩,⟨13,17,3,8,true⟩,⟨18,13,3,8,true⟩],4⟩,
   []⟩
private abbrev m := sourceRecord.model
private abbrev n := destRecord.model
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,17,15,16,18],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def owner : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,14,17]
private def fibers : Array (List Nat) := #[[0],[1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12],[13],[14,17],[15],[16],[18]]
private def pull : PartitionPull m n where
  data := data
  used := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]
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
def arrow : ExclusionArrow 2 :=
  expansion.arrow (src:=(1,164)) (dst:=(1,168)) (by decide +kernel) (by decide +kernel)
theorem transfer : IndexedExclusion 2 (1,168) → IndexedExclusion 2 (1,164) := arrow.pull
end PolygonDissection.ExteriorPortWords.Search.Expand2P1L164ToP1L168
#print axioms PolygonDissection.ExteriorPortWords.Search.Expand2P1L164ToP1L168.transfer
