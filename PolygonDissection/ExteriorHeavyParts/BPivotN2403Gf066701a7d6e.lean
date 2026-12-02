import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN1023Ga3a9d83e74baCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1286Gce90766a47f6
import PolygonDissection.ExteriorHeavyParts.BPivotN1637G5c2d91d0b904Cut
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
def prior2403 : List Block := [⟨10263,1,198204⟩,⟨16648,2,12492⟩,⟨99488,1,121712⟩]
private def next2403 : List Block := [⟨135744,1,191872⟩]
theorem p2403 : CoverBook.AtBlocks record.model prior2403 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2403) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (prior:=⟨135744,1,191872⟩::prior2403) (dest:=prior1705) (by decide +kernel) p1705),(by simp)⟩)
def prior2404 : List Block := [⟨10263,1,198204⟩,⟨17032,1,14796⟩,⟨229696,2,209088⟩]
private def next2404 : List Block := [⟨5152,1,3888⟩]
theorem p2404 : CoverBook.AtBlocks record.model prior2404 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2404) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2404) (dest:=prior1638) (by decide +kernel) p1638),(by simp)⟩)
def prior2405 : List Block := [⟨10263,1,198204⟩,⟨21512,1,16140⟩,⟨229696,2,209088⟩]
private def next2405 : List Block := [⟨672,1,2544⟩]
theorem p2405 : CoverBook.AtBlocks record.model prior2405 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2405) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2405) (dest:=prior1013) (by decide +kernel) p1013),(by simp)⟩)
def prior2406 : List Block := [⟨10325,1,222783⟩,⟨17538,1,15171⟩,⟨98568,2,118988⟩]
private def next2406 : List Block := [⟨135712,1,167344⟩]
theorem p2406 : CoverBook.AtBlocks record.model prior2406 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2406) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction8.act) GBAction16.act) (prior:=⟨135712,1,167344⟩::prior2406) (dest:=prior1706) (by decide +kernel) p1706),(by simp)⟩)
def prior2407 : List Block := [⟨10325,1,222783⟩,⟨66690,1,101187⟩,⟨147720,2,176332⟩]
private def next2407 : List Block := [⟨37408,1,23984⟩]
theorem p2407 : CoverBook.AtBlocks record.model prior2407 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2407) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction16.act) (prior:=⟨37408,1,23984⟩::prior2407) (dest:=prior1706) (by decide +kernel) p1706),(by simp)⟩)
def prior2408 : List Block := [⟨10325,1,222783⟩,⟨81920,2,110592⟩,⟨164482,1,186819⟩]
private def next2408 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2408 : CoverBook.AtBlocks record.model prior2408 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2408) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2408) (dest:=prior635) (by decide +kernel) p635),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2408) (dest:=prior1639) (by decide +kernel) p1639),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2408) (dest:=prior1684) (by decide +kernel) p1684),(by simp)⟩)⟩)⟩)
def prior2409 : List Block := [⟨10325,1,222783⟩,⟨81920,2,110592⟩,⟨164746,1,186639⟩]
private def next2409 : List Block := [⟨5152,1,3888⟩]
theorem p2409 : CoverBook.AtBlocks record.model prior2409 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2409) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2409) (dest:=prior1640) (by decide +kernel) p1640),(by simp)⟩)
def prior2410 : List Block := [⟨10325,1,222783⟩,⟨82178,2,110787⟩,⟨164488,1,186828⟩]
private def next2410 : List Block := [⟨5152,1,3888⟩]
theorem p2410 : CoverBook.AtBlocks record.model prior2410 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2410) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2410) (dest:=prior1641) (by decide +kernel) p1641),(by simp)⟩)
def prior2411 : List Block := [⟨10325,1,222783⟩,⟨82178,2,110787⟩,⟨168968,1,188172⟩]
private def next2411 : List Block := [⟨672,1,2544⟩]
theorem p2411 : CoverBook.AtBlocks record.model prior2411 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2411) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2411) (dest:=prior1017) (by decide +kernel) p1017),(by simp)⟩)
def prior2412 : List Block := [⟨10527,1,198384⟩,⟨16384,2,12288⟩,⟨198176,1,197296⟩]
private def next2412 : List Block := [⟨37056,1,13376⟩]
theorem p2412 : CoverBook.AtBlocks record.model prior2412 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2412) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨37056,1,13376⟩::prior2412) (dest:=prior1707) (by decide +kernel) p1707),(by simp)⟩)
def prior2413 : List Block := [⟨10583,1,222972⟩,⟨81920,2,110592⟩,⟨164488,1,186828⟩]
private def next2413 : List Block := [⟨5152,1,3888⟩]
theorem p2413 : CoverBook.AtBlocks record.model prior2413 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2413) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2413) (dest:=prior1643) (by decide +kernel) p1643),(by simp)⟩)
def prior2414 : List Block := [⟨10583,1,222972⟩,⟨81920,2,110592⟩,⟨165000,1,187212⟩]
private def next2414 : List Block := [⟨4640,1,3504⟩]
theorem p2414 : CoverBook.AtBlocks record.model prior2414 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2414) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2414) (dest:=prior1301) (by decide +kernel) p1301),(by simp)⟩)
def prior2415 : List Block := [⟨10583,1,222972⟩,⟨81920,2,110592⟩,⟨168968,1,188172⟩]
private def next2415 : List Block := [⟨672,1,2544⟩]
theorem p2415 : CoverBook.AtBlocks record.model prior2415 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2415) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2415) (dest:=prior1019) (by decide +kernel) p1019),(by simp)⟩)
def prior2416 : List Block := [⟨13378,1,225027⟩,⟨81920,2,110592⟩,⟨166173,1,186099⟩]
private def next2416 : List Block := [⟨672,1,2544⟩]
theorem p2416 : CoverBook.AtBlocks record.model prior2416 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2416) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2416) (dest:=prior1023) (by decide +kernel) p1023),(by simp)⟩)
def prior2417 : List Block := [⟨13378,1,225027⟩,⟨82184,2,110796⟩,⟨165909,1,185919⟩]
private def next2417 : List Block := [⟨672,1,2544⟩]
theorem p2417 : CoverBook.AtBlocks record.model prior2417 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2417) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2417) (dest:=prior1024) (by decide +kernel) p1024),(by simp)⟩)
def prior2418 : List Block := [⟨16384,2,12288⟩,⟨42442,1,211855⟩,⟨67605,1,99903⟩]
private def next2418 : List Block := [⟨135712,1,167344⟩]
theorem p2418 : CoverBook.AtBlocks record.model prior2418 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2418) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨135712,1,167344⟩::prior2418) (dest:=prior1709) (by decide +kernel) p1709),(by simp)⟩)
def prior2419 : List Block := [⟨16384,2,12288⟩,⟨42562,1,209539⟩,⟨67605,1,99903⟩]
private def next2419 : List Block := [⟨135592,1,165052⟩]
theorem p2419 : CoverBook.AtBlocks record.model prior2419 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2419) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨135592,1,165052⟩::prior2419) (dest:=prior1710) (by decide +kernel) p1710),(by simp)⟩)
def prior2420 : List Block := [⟨16384,2,12288⟩,⟨66178,1,100803⟩,⟨174165,1,112191⟩]
private def next2420 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2420 : CoverBook.AtBlocks record.model prior2420 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2420) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2420) (dest:=prior639) (by decide +kernel) p639),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2420) (dest:=prior1644) (by decide +kernel) p1644),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2420) (dest:=prior1685) (by decide +kernel) p1685),(by simp)⟩)⟩)⟩)
def prior2421 : List Block := [⟨16384,2,12288⟩,⟨66178,1,100803⟩,⟨174429,1,112371⟩]
private def next2421 : List Block := [⟨5152,1,3888⟩]
theorem p2421 : CoverBook.AtBlocks record.model prior2421 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2421) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2421) (dest:=prior1645) (by decide +kernel) p1645),(by simp)⟩)
def prior2422 : List Block := [⟨16384,2,12288⟩,⟨66442,1,100623⟩,⟨174165,1,112191⟩]
private def next2422 : List Block := [⟨5152,1,3888⟩]
theorem p2422 : CoverBook.AtBlocks record.model prior2422 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2422) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2422) (dest:=prior1646) (by decide +kernel) p1646),(by simp)⟩)
def prior2423 : List Block := [⟨16384,2,12288⟩,⟨66690,1,101187⟩,⟨133141,1,165439⟩]
private def next2423 : List Block := [⟨45928,1,212348⟩]
theorem p2423 : CoverBook.AtBlocks record.model prior2423 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2423) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction4.act) GBAction8.act) (prior:=⟨45928,1,212348⟩::prior2423) (dest:=prior1709) (by decide +kernel) p1709),(by simp)⟩)
def prior2424 : List Block := [⟨16384,2,12288⟩,⟨66690,1,101187⟩,⟨174429,1,112371⟩]
private def next2424 : List Block := [⟨4640,1,3504⟩]
theorem p2424 : CoverBook.AtBlocks record.model prior2424 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2424) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2424) (dest:=prior1305) (by decide +kernel) p1305),(by simp)⟩)
def prior2425 : List Block := [⟨16384,2,12288⟩,⟨67338,1,98895⟩,⟨133141,1,165439⟩]
private def next2425 : List Block := [⟨45280,1,210032⟩]
theorem p2425 : CoverBook.AtBlocks record.model prior2425 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2425) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction4.act) GBAction8.act) (prior:=⟨45280,1,210032⟩::prior2425) (dest:=prior1710) (by decide +kernel) p1710),(by simp)⟩)
def prior2426 : List Block := [⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨165314,1,179075⟩]
private def next2426 : List Block := [⟨12840,1,200124⟩]
theorem p2426 : CoverBook.AtBlocks record.model prior2426 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2426) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (prior:=⟨12840,1,200124⟩::prior2426) (dest:=prior1698) (by decide +kernel) p1698),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2426
