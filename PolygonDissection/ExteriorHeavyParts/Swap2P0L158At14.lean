import PolygonDissection.ExteriorHeavyParts.S2P0L158Data
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorIndexedArrow
import PolygonDissection.ExteriorChargeExchange
import PolygonDissection.ExteriorLeafTransportCheck
import PolygonDissection.ExteriorBanSignatures
namespace PolygonDissection.ExteriorPortWords.Search.Swap2P0L158At14
set_option maxHeartbeats 0
open Renamed SiteFixed
private abbrev m := HeavyS2P0L158.record.model
private abbrev n := HeavyA.record.model
private def vs : Array Site := #[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨true,3,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨false,2,-6⟩,⟨true,2,0⟩,⟨true,2,0⟩,⟨false,2,0⟩,⟨false,2,0⟩]
private def exchange : ChargeExchange m vs 6 14 where
  sites := #[0,1,2,3,4,5,14,7,8,9,10,11,12,13,6,15,16,17,18]
  size := by decide +kernel
  perm := by decide +kernel
  rows := by decide +kernel
private def chart : Renamed.Data := ⟨#[0,1,2,3,4,5,14,7,8,9,10,11,12,13,6,17,18,15,16],⟨#[0,1,2,3,4,5,6,7,8,9,10,11,15,16,17,12,13,14],#[0,1,2,3,4,5,6,7,8,9,10,11,15,16,17,12,13,14],#[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]⟩,#[(0,false),(1,false),(2,false),(3,false),(4,false),(5,false),(6,false),(8,false),(7,false),(9,false),(10,false)],#[.half,.anchor,(.cut 1),(.cut 3),(.cut 9),(.cut 11),(.cut 5),(.cut 7),(.cut 13)]⟩
private def inv : Sites := #[0,1,2,3,4,5,14,7,8,9,10,11,12,13,6,17,18,15,16]
theorem reject (target : IndexedExclusion 2 (1,168)) {bs ps rule}
    (co : Cover m m.vertices.size (fullMask m.vertices.size) [] bs)
    (sat : ∀ b∈bs, b.bits.testBit 6=b.bits.testBit 14)
    (hb : rule∈bansFor m)
    (pa : Pairing m bs rule m.leaves.length (List.range m.leaves.length) [] ps)
    (metric : Metric m ps) (law : SiteLaw m bs ps) : False :=
  checked_graph (m:=reframe m vs) (n:=n) (d:=chart) (w:=inv)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (localGeometry_of_leaves (by decide +kernel)) (banRows_of_signatures (by decide +kernel))
    hb (target n HeavyA.model_eq) (exchange.move co sat pa metric law)
end PolygonDissection.ExteriorPortWords.Search.Swap2P0L158At14
#print axioms PolygonDissection.ExteriorPortWords.Search.Swap2P0L158At14.reject
