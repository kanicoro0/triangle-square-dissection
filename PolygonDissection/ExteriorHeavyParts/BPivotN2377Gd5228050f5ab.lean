import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN1286Gce90766a47f6
import PolygonDissection.ExteriorHeavyParts.BPivotN1315Gb20170071d68Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1608G35b62f0de28eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1661G3da5daaceb3eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1686Ge9d416c03005
import PolygonDissection.ExteriorHeavyParts.BPivotN621G8f7193aedc4fCut
import PolygonDissection.ExteriorHeavyParts.BPivotN941G40f7fa927845Cut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2377 : List Block := [⟨8256,2,221184⟩,⟨84247,1,112380⟩,⟨168968,1,188172⟩]
private def next2377 : List Block := [⟨672,1,2544⟩]
theorem p2377 : CoverBook.AtBlocks record.model prior2377 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2377) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2377) (dest:=prior1007) (by decide +kernel) p1007),(by simp)⟩)
def prior2378 : List Block := [⟨8458,2,196815⟩,⟨18453,1,13887⟩,⟨99488,1,121712⟩]
private def next2378 : List Block := [⟨135744,1,191872⟩]
theorem p2378 : CoverBook.AtBlocks record.model prior2378 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2378) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (prior:=⟨135744,1,191872⟩::prior2378) (dest:=prior1696) (by decide +kernel) p1696),(by simp)⟩)
def prior2379 : List Block := [⟨8514,2,221379⟩,⟨17544,1,15180⟩,⟨100373,1,120383⟩]
private def next2379 : List Block := [⟨135712,1,167344⟩]
theorem p2379 : CoverBook.AtBlocks record.model prior2379 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2379) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135712,1,167344⟩::prior2379) (dest:=prior1697) (by decide +kernel) p1697),(by simp)⟩)
def prior2380 : List Block := [⟨8514,2,221379⟩,⟨66696,1,101196⟩,⟨149525,1,177727⟩]
private def next2380 : List Block := [⟨37408,1,23984⟩]
theorem p2380 : CoverBook.AtBlocks record.model prior2380 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2380) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction8.act) GBAction16.act) (prior:=⟨37408,1,23984⟩::prior2380) (dest:=prior1697) (by decide +kernel) p1697),(by simp)⟩)
def prior2381 : List Block := [⟨8514,2,221379⟩,⟨82568,1,113100⟩,⟨165909,1,185919⟩]
private def next2381 : List Block := [⟨5152,1,3888⟩]
theorem p2381 : CoverBook.AtBlocks record.model prior2381 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2381) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2381) (dest:=prior1628) (by decide +kernel) p1628),(by simp)⟩)
def prior2382 : List Block := [⟨8514,2,221379⟩,⟨83989,1,112191⟩,⟨168968,1,188172⟩]
private def next2382 : List Block := [⟨672,1,2544⟩]
theorem p2382 : CoverBook.AtBlocks record.model prior2382 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2382) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2382) (dest:=prior1010) (by decide +kernel) p1010),(by simp)⟩)
def prior2384 : List Block := [⟨8842,1,199119⟩,⟨18453,1,13887⟩,⟨229696,2,209088⟩]
private def next2384 : List Block := [⟨5152,1,3888⟩]
theorem p2384 : CoverBook.AtBlocks record.model prior2384 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2384) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2384) (dest:=prior1630) (by decide +kernel) p1630),(by simp)⟩)
def prior2385 : List Block := [⟨8898,1,223683⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
private def next2385 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2385 : CoverBook.AtBlocks record.model prior2385 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2385) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2385) (dest:=prior630) (by decide +kernel) p630),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2385) (dest:=prior1631) (by decide +kernel) p1631),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2385) (dest:=prior1682) (by decide +kernel) p1682),(by simp)⟩)⟩)⟩)
def prior2386 : List Block := [⟨8898,1,223683⟩,⟨81920,2,110592⟩,⟨166173,1,186099⟩]
private def next2386 : List Block := [⟨5152,1,3888⟩]
theorem p2386 : CoverBook.AtBlocks record.model prior2386 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2386) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2386) (dest:=prior1632) (by decide +kernel) p1632),(by simp)⟩)
def prior2387 : List Block := [⟨8898,1,223683⟩,⟨82184,2,110796⟩,⟨165909,1,185919⟩]
private def next2387 : List Block := [⟨5152,1,3888⟩]
theorem p2387 : CoverBook.AtBlocks record.model prior2387 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2387) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2387) (dest:=prior1633) (by decide +kernel) p1633),(by simp)⟩)
def prior2388 : List Block := [⟨9162,1,223503⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
private def next2388 : List Block := [⟨5152,1,3888⟩]
theorem p2388 : CoverBook.AtBlocks record.model prior2388 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2388) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2388) (dest:=prior1634) (by decide +kernel) p1634),(by simp)⟩)
def prior2389 : List Block := [⟨9354,1,199503⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩]
private def next2389 : List Block := [⟨168800,1,179568⟩]
theorem p2389 : CoverBook.AtBlocks record.model prior2389 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2389) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168800,1,179568⟩::prior2389) (dest:=prior1698) (by decide +kernel) p1698),(by simp)⟩)
def prior2391 : List Block := [⟨9354,1,199503⟩,⟨65856,2,123072⟩,⟨149525,1,177727⟩]
private def next2391 : List Block := [⟨37408,1,23984⟩]
theorem p2391 : CoverBook.AtBlocks record.model prior2391 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2391) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37408,1,23984⟩::prior2391) (dest:=prior1699) (by decide +kernel) p1699),(by simp)⟩)
def prior2392 : List Block := [⟨9354,1,199503⟩,⟨82208,2,110832⟩,⟨165909,1,185919⟩]
private def next2392 : List Block := [⟨4672,1,28032⟩]
theorem p2392 : CoverBook.AtBlocks record.model prior2392 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2392) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨4672,1,28032⟩::prior2392) (dest:=prior1322) (by decide +kernel) p1322),(by simp)⟩)
def prior2393 : List Block := [⟨9410,1,224067⟩,⟨16648,2,12492⟩,⟨67605,1,99903⟩]
private def next2393 : List Block := [⟨168480,1,187824⟩]
theorem p2393 : CoverBook.AtBlocks record.model prior2393 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2393) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior2393) (dest:=prior1700) (by decide +kernel) p1700),(by simp)⟩)
def prior2394 : List Block := [⟨9410,1,224067⟩,⟨18453,1,13887⟩,⟨65800,2,98508⟩]
private def next2394 : List Block := [⟨168480,1,187824⟩]
theorem p2394 : CoverBook.AtBlocks record.model prior2394 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2394) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior2394) (dest:=prior1701) (by decide +kernel) p1701),(by simp)⟩)
def prior2395 : List Block := [⟨9410,1,224067⟩,⟨81920,2,110592⟩,⟨166173,1,186099⟩]
private def next2395 : List Block := [⟨4640,1,3504⟩]
theorem p2395 : CoverBook.AtBlocks record.model prior2395 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2395) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2395) (dest:=prior1303) (by decide +kernel) p1303),(by simp)⟩)
def prior2396 : List Block := [⟨10026,1,197247⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩]
private def next2396 : List Block := [⟨168128,1,177216⟩]
theorem p2396 : CoverBook.AtBlocks record.model prior2396 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2396) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168128,1,177216⟩::prior2396) (dest:=prior1702) (by decide +kernel) p1702),(by simp)⟩)
def prior2397 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨66696,1,101196⟩]
private def next2397 : List Block := [⟨168800,1,179568⟩]
theorem p2397 : CoverBook.AtBlocks record.model prior2397 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2397) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168800,1,179568⟩::prior2397) (dest:=prior1703) (by decide +kernel) p1703),(by simp)⟩)
def prior2398 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨67368,1,98940⟩]
private def next2398 : List Block := [⟨168128,1,177216⟩]
theorem p2398 : CoverBook.AtBlocks record.model prior2398 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2398) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168128,1,177216⟩::prior2398) (dest:=prior1704) (by decide +kernel) p1704),(by simp)⟩)
def prior2399 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨99784,1,113548⟩]
private def next2399 : List Block := [⟨135712,1,167344⟩]
theorem p2399 : CoverBook.AtBlocks record.model prior2399 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2399) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction4.act) GBAction8.act) GBAction16.act) (prior:=⟨135712,1,167344⟩::prior2399) (dest:=prior1703) (by decide +kernel) p1703),(by simp)⟩)
def prior2400 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨99904,1,111232⟩]
private def next2400 : List Block := [⟨135592,1,165052⟩]
theorem p2400 : CoverBook.AtBlocks record.model prior2400 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2400) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (prior:=⟨135592,1,165052⟩::prior2400) (dest:=prior1704) (by decide +kernel) p1704),(by simp)⟩)
def prior2401 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next2401 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2401 : CoverBook.AtBlocks record.model prior2401 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2401) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2401) (dest:=prior632) (by decide +kernel) p632),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2401) (dest:=prior1635) (by decide +kernel) p1635),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2401) (dest:=prior1683) (by decide +kernel) p1683),(by simp)⟩)⟩)⟩)
def prior2402 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨230344,1,211212⟩]
private def next2402 : List Block := [⟨5152,1,3888⟩]
theorem p2402 : CoverBook.AtBlocks record.model prior2402 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2402) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2402) (dest:=prior1636) (by decide +kernel) p1636),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2402
