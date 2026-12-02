import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN1023Ga3a9d83e74baCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1286Gce90766a47f6
import PolygonDissection.ExteriorHeavyParts.BPivotN1637G5c2d91d0b904Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1686Ge9d416c03005
import PolygonDissection.ExteriorHeavyParts.BPivotN1711G601edcb7004bCut
import PolygonDissection.ExteriorHeavyParts.BPivotN621G8f7193aedc4fCut
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2427 : List Block := [⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨165440,1,176768⟩]
private def next2427 : List Block := [⟨12714,1,197823⟩]
theorem p2427 : CoverBook.AtBlocks record.model prior2427 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2427) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨12714,1,197823⟩::prior2427) (dest:=prior1702) (by decide +kernel) p1702),(by simp)⟩)
def prior2428 : List Block := [⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨172738,1,113091⟩]
private def next2428 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2428 : CoverBook.AtBlocks record.model prior2428 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2428) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2428) (dest:=prior640) (by decide +kernel) p640),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2428) (dest:=prior1647) (by decide +kernel) p1647),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2428) (dest:=prior1686) (by decide +kernel) p1686),(by simp)⟩)⟩)⟩)
def prior2429 : List Block := [⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨173002,1,112911⟩]
private def next2429 : List Block := [⟨5152,1,3888⟩]
theorem p2429 : CoverBook.AtBlocks record.model prior2429 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2429) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2429) (dest:=prior1648) (by decide +kernel) p1648),(by simp)⟩)
def prior2430 : List Block := [⟨16384,2,12288⟩,⟨67863,1,100092⟩,⟨140840,1,99004⟩]
private def next2430 : List Block := [⟨37056,1,13376⟩]
theorem p2430 : CoverBook.AtBlocks record.model prior2430 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2430) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨37056,1,13376⟩::prior2430) (dest:=prior1708) (by decide +kernel) p1708),(by simp)⟩)
def prior2431 : List Block := [⟨16384,2,12288⟩,⟨67863,1,100092⟩,⟨172744,1,113100⟩]
private def next2431 : List Block := [⟨5152,1,3888⟩]
theorem p2431 : CoverBook.AtBlocks record.model prior2431 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2431) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2431) (dest:=prior1649) (by decide +kernel) p1649),(by simp)⟩)
def prior2432 : List Block := [⟨16384,2,12288⟩,⟨67863,1,100092⟩,⟨173256,1,113484⟩]
private def next2432 : List Block := [⟨4640,1,3504⟩]
theorem p2432 : CoverBook.AtBlocks record.model prior2432 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2432) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2432) (dest:=prior1304) (by decide +kernel) p1304),(by simp)⟩)
def prior2433 : List Block := [⟨16384,2,12288⟩,⟨67863,1,100092⟩,⟨177224,1,114444⟩]
private def next2433 : List Block := [⟨672,1,2544⟩]
theorem p2433 : CoverBook.AtBlocks record.model prior2433 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2433) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2433) (dest:=prior1030) (by decide +kernel) p1030),(by simp)⟩)
def prior2434 : List Block := [⟨16384,2,12288⟩,⟨70658,1,102147⟩,⟨174429,1,112371⟩]
private def next2434 : List Block := [⟨672,1,2544⟩]
theorem p2434 : CoverBook.AtBlocks record.model prior2434 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2434) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2434) (dest:=prior1032) (by decide +kernel) p1032),(by simp)⟩)
def prior2435 : List Block := [⟨16642,2,12483⟩,⟨42152,1,220028⟩,⟨67605,1,99903⟩]
private def next2435 : List Block := [⟨135744,1,191872⟩]
theorem p2435 : CoverBook.AtBlocks record.model prior2435 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2435) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨135744,1,191872⟩::prior2435) (dest:=prior1711) (by decide +kernel) p1711),(by simp)⟩)
def prior2436 : List Block := [⟨16642,2,12483⟩,⟨66184,1,100812⟩,⟨174165,1,112191⟩]
private def next2436 : List Block := [⟨5152,1,3888⟩]
theorem p2436 : CoverBook.AtBlocks record.model prior2436 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2436) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2436) (dest:=prior1650) (by decide +kernel) p1650),(by simp)⟩)
def prior2437 : List Block := [⟨16642,2,12483⟩,⟨67605,1,99903⟩,⟨165000,1,187212⟩]
private def next2437 : List Block := [⟨12896,1,224688⟩]
theorem p2437 : CoverBook.AtBlocks record.model prior2437 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2437) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨12896,1,224688⟩::prior2437) (dest:=prior1700) (by decide +kernel) p1700),(by simp)⟩)
def prior2438 : List Block := [⟨16642,2,12483⟩,⟨67605,1,99903⟩,⟨172744,1,113100⟩]
private def next2438 : List Block := [⟨5152,1,3888⟩]
theorem p2438 : CoverBook.AtBlocks record.model prior2438 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2438) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2438) (dest:=prior1651) (by decide +kernel) p1651),(by simp)⟩)
def prior2439 : List Block := [⟨16642,2,12483⟩,⟨67605,1,99903⟩,⟨177224,1,114444⟩]
private def next2439 : List Block := [⟨672,1,2544⟩]
theorem p2439 : CoverBook.AtBlocks record.model prior2439 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2439) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2439) (dest:=prior1036) (by decide +kernel) p1036),(by simp)⟩)
def prior2440 : List Block := [⟨16642,2,12483⟩,⟨70664,1,102156⟩,⟨174165,1,112191⟩]
private def next2440 : List Block := [⟨672,1,2544⟩]
theorem p2440 : CoverBook.AtBlocks record.model prior2440 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2440) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2440) (dest:=prior1037) (by decide +kernel) p1037),(by simp)⟩)
def prior2441 : List Block := [⟨17026,1,14787⟩,⟨65536,2,98304⟩,⟨174165,1,112191⟩]
private def next2441 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2441 : CoverBook.AtBlocks record.model prior2441 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2441) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2441) (dest:=prior641) (by decide +kernel) p641),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2441) (dest:=prior1652) (by decide +kernel) p1652),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2441) (dest:=prior1687) (by decide +kernel) p1687),(by simp)⟩)⟩)⟩)
def prior2442 : List Block := [⟨17026,1,14787⟩,⟨65536,2,98304⟩,⟨174429,1,112371⟩]
private def next2442 : List Block := [⟨5152,1,3888⟩]
theorem p2442 : CoverBook.AtBlocks record.model prior2442 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2442) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2442) (dest:=prior1653) (by decide +kernel) p1653),(by simp)⟩)
def prior2443 : List Block := [⟨17026,1,14787⟩,⟨65800,2,98508⟩,⟨174165,1,112191⟩]
private def next2443 : List Block := [⟨5152,1,3888⟩]
theorem p2443 : CoverBook.AtBlocks record.model prior2443 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2443) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2443) (dest:=prior1654) (by decide +kernel) p1654),(by simp)⟩)
def prior2444 : List Block := [⟨17026,1,14787⟩,⟨67605,1,99903⟩,⟨172096,2,110592⟩]
private def next2444 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2444 : CoverBook.AtBlocks record.model prior2444 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2444) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2444) (dest:=prior642) (by decide +kernel) p642),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2444) (dest:=prior1655) (by decide +kernel) p1655),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2444) (dest:=prior1688) (by decide +kernel) p1688),(by simp)⟩)⟩)⟩)
def prior2445 : List Block := [⟨17026,1,14787⟩,⟨67605,1,99903⟩,⟨172360,2,110796⟩]
private def next2445 : List Block := [⟨5152,1,3888⟩]
theorem p2445 : CoverBook.AtBlocks record.model prior2445 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2445) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2445) (dest:=prior1656) (by decide +kernel) p1656),(by simp)⟩)
def prior2446 : List Block := [⟨17026,1,14787⟩,⟨67869,1,100083⟩,⟨172096,2,110592⟩]
private def next2446 : List Block := [⟨5152,1,3888⟩]
theorem p2446 : CoverBook.AtBlocks record.model prior2446 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2446) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2446) (dest:=prior1657) (by decide +kernel) p1657),(by simp)⟩)
def prior2447 : List Block := [⟨17290,1,14607⟩,⟨65536,2,98304⟩,⟨174165,1,112191⟩]
private def next2447 : List Block := [⟨5152,1,3888⟩]
theorem p2447 : CoverBook.AtBlocks record.model prior2447 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2447) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2447) (dest:=prior1658) (by decide +kernel) p1658),(by simp)⟩)
def prior2448 : List Block := [⟨17290,1,14607⟩,⟨67605,1,99903⟩,⟨172096,2,110592⟩]
private def next2448 : List Block := [⟨5152,1,3888⟩]
theorem p2448 : CoverBook.AtBlocks record.model prior2448 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2448) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2448) (dest:=prior1659) (by decide +kernel) p1659),(by simp)⟩)
def prior2449 : List Block := [⟨17538,1,15171⟩,⟨34837,1,22079⟩,⟨65536,2,98304⟩]
private def next2449 : List Block := [⟨144232,1,126332⟩]
theorem p2449 : CoverBook.AtBlocks record.model prior2449 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2449) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨144232,1,126332⟩::prior2449) (dest:=prior1712) (by decide +kernel) p1712),(by simp)⟩)
def prior2450 : List Block := [⟨17538,1,15171⟩,⟨43037,1,218675⟩,⟨65856,2,123072⟩]
private def next2450 : List Block := [⟨135712,1,167344⟩]
theorem p2450 : CoverBook.AtBlocks record.model prior2450 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2450) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨135712,1,167344⟩::prior2450) (dest:=prior1713) (by decide +kernel) p1713),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2450
