import PolygonDissection.ExteriorChargeContraction
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorBanSignatures
import PolygonDissection.ExteriorHeavyParts.S2P1L156Data
import PolygonDissection.ExteriorHeavyParts.S2P2L84Data
import PolygonDissection.ExteriorReplays.Run2P2L84
namespace PolygonDissection.ExteriorPortWords.Search.S2P1L156Charge11
open Renamed SiteFixed
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private abbrev m := HeavyS2P1L156.record.model
private abbrev n := HeavyS2P2L84.record.model
private def contracted : Model := (  ⟨2,84,⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,2,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,3,12⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,0⟩,⟨false,2,0⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,4,false⟩,⟨10,11,1,5,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩,⟨14,15,2,7,false⟩,⟨6,14,2,7,true⟩,⟨15,6,2,7,true⟩,⟨8,11,3,8,false⟩,⟨13,8,3,8,true⟩,⟨11,13,3,8,true⟩],4⟩,
   []⟩ : Record).model
private def data : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,11,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def owner : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,16]
private def fibers : Array (List Nat) := #[[0],[1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[11,14],[12],[13],[15],[16]]
private def pull : PartitionPull m contracted where
  data := data
  used := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,16]
  geom := localGeometry_of_leaves (by decide +kernel)
  rules := banRows_of_signatures (by decide +kernel)
  endsOK := by decide +kernel
  bounds := by decide +kernel
  usedBounds := by decide +kernel
  endpoints := by decide +kernel
private def weights : FiberWeights contracted m data.sites :=
  fiberWeightsOfTest (fibers:=fibers) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
private def chart : Renamed.Data := ⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17],#[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(7,false),(8,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 5),(.cut 7),(.cut 9),(.cut 11),(.cut 13)]⟩
private def inverse : Sites := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]

theorem transfer (target : IndexedExclusion 2 (2,84)) {prior : List Block}
    (found : prior.any (fun c => c.bits.testBit 14 && c.bits.testBit 11)=true) :
    CoverBook.AtBlocks m prior := by
  apply pull.closed_of_contraction owner weights (by decide) (by decide) (by decide +kernel)
    (by decide +kernel) _ found
  intro b hb
  exact checked_graph (m:=contracted) (n:=n) (d:=chart) (w:=inverse)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (localGeometry_of_leaves (by decide +kernel)) (banRows_of_signatures (by decide +kernel))
    hb (target n HeavyS2P2L84.model_eq)

theorem closed {prior : List Block}
    (found : prior.any (fun c => c.bits.testBit 14 && c.bits.testBit 11)=true) :
    CoverBook.AtBlocks m prior :=
  transfer (fun _ idx _ hb => Run2P2L84.excluded (r:=Run2P2L84.record) (by simp [Run2P2L84.records]) idx hb) found

end PolygonDissection.ExteriorPortWords.Search.S2P1L156Charge11
#print axioms PolygonDissection.ExteriorPortWords.Search.S2P1L156Charge11.transfer
#print axioms PolygonDissection.ExteriorPortWords.Search.S2P1L156Charge11.closed
