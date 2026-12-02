import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN1023Ga3a9d83e74baCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1286Gce90766a47f6
import PolygonDissection.ExteriorHeavyParts.BPivotN1315Gb20170071d68Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1637G5c2d91d0b904Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1661G3da5daaceb3eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1686Ge9d416c03005
import PolygonDissection.ExteriorHeavyParts.BPivotN1711G601edcb7004bCut
import PolygonDissection.ExteriorHeavyParts.BPivotN621G8f7193aedc4fCut
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2451 : List Block := [⟨17538,1,15171⟩,⟨65536,2,98304⟩,⟨174429,1,112371⟩]
private def next2451 : List Block := [⟨4640,1,3504⟩]
theorem p2451 : CoverBook.AtBlocks record.model prior2451 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2451) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2451) (dest:=prior1308) (by decide +kernel) p1308),(by simp)⟩)
def prior2452 : List Block := [⟨17538,1,15171⟩,⟨65856,2,123072⟩,⟨165909,1,185919⟩]
private def next2452 : List Block := [⟨12840,1,200124⟩]
theorem p2452 : CoverBook.AtBlocks record.model prior2452 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2452) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (prior:=⟨12840,1,200124⟩::prior2452) (dest:=prior1699) (by decide +kernel) p1699),(by simp)⟩)
def prior2453 : List Block := [⟨17538,1,15171⟩,⟨67869,1,100083⟩,⟨172096,2,110592⟩]
private def next2453 : List Block := [⟨4640,1,3504⟩]
theorem p2453 : CoverBook.AtBlocks record.model prior2453 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2453) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2453) (dest:=prior1309) (by decide +kernel) p1309),(by simp)⟩)
def prior2454 : List Block := [⟨18186,1,12879⟩,⟨34837,1,22079⟩,⟨65536,2,98304⟩]
private def next2454 : List Block := [⟨143584,1,124016⟩]
theorem p2454 : CoverBook.AtBlocks record.model prior2454 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2454) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨143584,1,124016⟩::prior2454) (dest:=prior1715) (by decide +kernel) p1715),(by simp)⟩)
def prior2455 : List Block := [⟨18453,1,13887⟩,⟨42122,1,219983⟩,⟨65824,2,98544⟩]
private def next2455 : List Block := [⟨135744,1,191872⟩]
theorem p2455 : CoverBook.AtBlocks record.model prior2455 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2455) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨135744,1,191872⟩::prior2455) (dest:=prior1716) (by decide +kernel) p1716),(by simp)⟩)
def prior2456 : List Block := [⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨140746,1,125839⟩]
private def next2456 : List Block := [⟨37408,1,23984⟩]
theorem p2456 : CoverBook.AtBlocks record.model prior2456 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2456) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction8.act) (prior:=⟨37408,1,23984⟩::prior2456) (dest:=prior1712) (by decide +kernel) p1712),(by simp)⟩)
def prior2457 : List Block := [⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨140866,1,123523⟩]
private def next2457 : List Block := [⟨37288,1,21692⟩]
theorem p2457 : CoverBook.AtBlocks record.model prior2457 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2457) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction8.act) (prior:=⟨37288,1,21692⟩::prior2457) (dest:=prior1715) (by decide +kernel) p1715),(by simp)⟩)
def prior2458 : List Block := [⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨172738,1,113091⟩]
private def next2458 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2458 : CoverBook.AtBlocks record.model prior2458 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2458) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2458) (dest:=prior645) (by decide +kernel) p645),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2458) (dest:=prior1660) (by decide +kernel) p1660),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2458) (dest:=prior1689) (by decide +kernel) p1689),(by simp)⟩)⟩)⟩)
def prior2459 : List Block := [⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨173002,1,112911⟩]
private def next2459 : List Block := [⟨5152,1,3888⟩]
theorem p2459 : CoverBook.AtBlocks record.model prior2459 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2459) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2459) (dest:=prior1661) (by decide +kernel) p1661),(by simp)⟩)
def prior2460 : List Block := [⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨173482,1,121791⟩]
private def next2460 : List Block := [⟨4672,1,28032⟩]
theorem p2460 : CoverBook.AtBlocks record.model prior2460 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2460) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨4672,1,28032⟩::prior2460) (dest:=prior1323) (by decide +kernel) p1323),(by simp)⟩)
def prior2461 : List Block := [⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨173578,1,119439⟩]
private def next2461 : List Block := [⟨4576,1,25776⟩]
theorem p2461 : CoverBook.AtBlocks record.model prior2461 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2461) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (prior:=⟨4576,1,25776⟩::prior2461) (dest:=prior1327) (by decide +kernel) p1327),(by simp)⟩)
def prior2462 : List Block := [⟨18453,1,13887⟩,⟨65794,2,98499⟩,⟨165000,1,187212⟩]
private def next2462 : List Block := [⟨12896,1,224688⟩]
theorem p2462 : CoverBook.AtBlocks record.model prior2462 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2462) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨12896,1,224688⟩::prior2462) (dest:=prior1701) (by decide +kernel) p1701),(by simp)⟩)
def prior2463 : List Block := [⟨18453,1,13887⟩,⟨65794,2,98499⟩,⟨172744,1,113100⟩]
private def next2463 : List Block := [⟨5152,1,3888⟩]
theorem p2463 : CoverBook.AtBlocks record.model prior2463 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2463) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2463) (dest:=prior1662) (by decide +kernel) p1662),(by simp)⟩)
def prior2464 : List Block := [⟨18453,1,13887⟩,⟨65794,2,98499⟩,⟨177224,1,114444⟩]
private def next2464 : List Block := [⟨672,1,2544⟩]
theorem p2464 : CoverBook.AtBlocks record.model prior2464 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2464) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2464) (dest:=prior1042) (by decide +kernel) p1042),(by simp)⟩)
def prior2465 : List Block := [⟨18453,1,13887⟩,⟨66178,1,100803⟩,⟨172096,2,110592⟩]
private def next2465 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2465 : CoverBook.AtBlocks record.model prior2465 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2465) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2465) (dest:=prior646) (by decide +kernel) p646),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2465) (dest:=prior1663) (by decide +kernel) p1663),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2465) (dest:=prior1690) (by decide +kernel) p1690),(by simp)⟩)⟩)⟩)
def prior2466 : List Block := [⟨18453,1,13887⟩,⟨66178,1,100803⟩,⟨172360,2,110796⟩]
private def next2466 : List Block := [⟨5152,1,3888⟩]
theorem p2466 : CoverBook.AtBlocks record.model prior2466 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2466) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2466) (dest:=prior1664) (by decide +kernel) p1664),(by simp)⟩)
def prior2467 : List Block := [⟨18453,1,13887⟩,⟨66442,1,100623⟩,⟨172096,2,110592⟩]
private def next2467 : List Block := [⟨5152,1,3888⟩]
theorem p2467 : CoverBook.AtBlocks record.model prior2467 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2467) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2467) (dest:=prior1665) (by decide +kernel) p1665),(by simp)⟩)
def prior2468 : List Block := [⟨18453,1,13887⟩,⟨70658,1,102147⟩,⟨172360,2,110796⟩]
private def next2468 : List Block := [⟨672,1,2544⟩]
theorem p2468 : CoverBook.AtBlocks record.model prior2468 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2468) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2468) (dest:=prior1044) (by decide +kernel) p1044),(by simp)⟩)
def prior2469 : List Block := [⟨18711,1,14076⟩,⟨65536,2,98304⟩,⟨140840,1,99004⟩]
private def next2469 : List Block := [⟨37056,1,13376⟩]
theorem p2469 : CoverBook.AtBlocks record.model prior2469 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2469) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (prior:=⟨37056,1,13376⟩::prior2469) (dest:=prior1714) (by decide +kernel) p1714),(by simp)⟩)
def prior2470 : List Block := [⟨18711,1,14076⟩,⟨65536,2,98304⟩,⟨172744,1,113100⟩]
private def next2470 : List Block := [⟨5152,1,3888⟩]
theorem p2470 : CoverBook.AtBlocks record.model prior2470 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2470) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2470) (dest:=prior1666) (by decide +kernel) p1666),(by simp)⟩)
def prior2471 : List Block := [⟨18711,1,14076⟩,⟨65536,2,98304⟩,⟨173256,1,113484⟩]
private def next2471 : List Block := [⟨4640,1,3504⟩]
theorem p2471 : CoverBook.AtBlocks record.model prior2471 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2471) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2471) (dest:=prior1306) (by decide +kernel) p1306),(by simp)⟩)
def prior2472 : List Block := [⟨18711,1,14076⟩,⟨65536,2,98304⟩,⟨177224,1,114444⟩]
private def next2472 : List Block := [⟨672,1,2544⟩]
theorem p2472 : CoverBook.AtBlocks record.model prior2472 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2472) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2472) (dest:=prior1046) (by decide +kernel) p1046),(by simp)⟩)
def prior2473 : List Block := [⟨18711,1,14076⟩,⟨66184,1,100812⟩,⟨172096,2,110592⟩]
private def next2473 : List Block := [⟨5152,1,3888⟩]
theorem p2473 : CoverBook.AtBlocks record.model prior2473 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2473) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2473) (dest:=prior1667) (by decide +kernel) p1667),(by simp)⟩)
def prior2474 : List Block := [⟨18711,1,14076⟩,⟨66696,1,101196⟩,⟨172096,2,110592⟩]
private def next2474 : List Block := [⟨4640,1,3504⟩]
theorem p2474 : CoverBook.AtBlocks record.model prior2474 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2474) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2474) (dest:=prior1307) (by decide +kernel) p1307),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2474
