import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS2P1L2Action1
import PolygonDissection.ExteriorHeavyParts.GS2P1L2Action2
import PolygonDissection.ExteriorHeavyParts.S2P1L2Charge8
import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN163G1d6cc54c3a62Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN185Ge78ddda23658Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN217G32ae391e188fCut
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN241Gcef7a9020a77Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN260G6259a9c00fa6
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior284 : List Block := [⟨24597,1,196671⟩,⟨35138,2,218819⟩]
private def next284 : List Block := [⟨648,1,22988⟩,⟨1160,1,23372⟩,⟨4616,1,23948⟩,⟨5128,1,24332⟩]
theorem p284 : CoverBook.AtBlocks record.model prior284 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next284) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨648,1,22988⟩::prior284) (dest:=prior172) (by decide +kernel) p172),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨1160,1,23372⟩::prior284) (dest:=prior189) (by decide +kernel) p189),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P1L2Action1.act GS2P1L2Action2.act) (prior:=⟨4616,1,23948⟩::prior284) (dest:=prior189) (by decide +kernel) p189),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨5128,1,24332⟩::prior284) (dest:=prior223) (by decide +kernel) p223),(by simp)⟩)⟩)⟩)⟩)
def prior287 : List Block := [⟨16661,1,98559⟩]
theorem p287 : CoverBook.AtBlocks record.model prior287 :=
  FamilyAction.pull (FamilyAction.id record.model) prior287 (S2P1L2Charge8.closed (by decide +kernel))
def prior288 : List Block := [⟨18453,1,1599⟩]
private def next288 : List Block := [⟨258,2,110787⟩,⟨264,2,118988⟩,⟨288,2,98544⟩,⟨320,2,123072⟩,⟨8194,2,208899⟩,⟨8200,2,217100⟩,⟨8224,2,196656⟩,⟨8256,2,221184⟩,⟨8458,2,188623⟩,⟨8514,2,184515⟩,⟨8520,2,176332⟩,⟨32768,2,163840⟩,⟨41226,2,24783⟩,⟨41282,2,20675⟩,⟨41288,2,12492⟩]
theorem p288 : CoverBook.AtBlocks record.model prior288 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next288) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,110787⟩::prior288) (dest:=prior256) (by decide +kernel) p256),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨264,2,118988⟩::prior288) (dest:=prior256) (by decide +kernel) p256),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨288,2,98544⟩::prior288) (dest:=prior259) (by decide +kernel) p259),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨320,2,123072⟩::prior288) (dest:=prior260) (by decide +kernel) p260),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior288) (dest:=prior268) (by decide +kernel) p268),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨8200,2,217100⟩::prior288) (dest:=prior268) (by decide +kernel) p268),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior288) (dest:=prior271) (by decide +kernel) p271),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior288) (dest:=prior272) (by decide +kernel) p272),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8458,2,188623⟩::prior288) (dest:=prior274) (by decide +kernel) p274),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8514,2,184515⟩::prior288) (dest:=prior276) (by decide +kernel) p276),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨8520,2,176332⟩::prior288) (dest:=prior276) (by decide +kernel) p276),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,163840⟩::prior288) (dest:=prior280) (by decide +kernel) p280),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41226,2,24783⟩::prior288) (dest:=prior281) (by decide +kernel) p281),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41282,2,20675⟩::prior288) (dest:=prior282) (by decide +kernel) p282),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨41288,2,12492⟩::prior288) (dest:=prior282) (by decide +kernel) p282),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior289 : List Block := [⟨18711,1,112380⟩]
theorem p289 : CoverBook.AtBlocks record.model prior289 :=
  FamilyAction.pull (FamilyAction.id record.model) prior289 (S2P1L2Charge8.closed (by decide +kernel))
def prior290 : List Block := [⟨18741,1,100047⟩]
theorem p290 : CoverBook.AtBlocks record.model prior290 :=
  FamilyAction.pull (FamilyAction.id record.model) prior290 (S2P1L2Charge8.closed (by decide +kernel))
def prior291 : List Block := [⟨18773,1,124671⟩]
theorem p291 : CoverBook.AtBlocks record.model prior291 :=
  FamilyAction.pull (FamilyAction.id record.model) prior291 (S2P1L2Charge8.closed (by decide +kernel))
def prior292 : List Block := [⟨24597,1,196671⟩]
private def next292 : List Block := [⟨2050,2,13827⟩,⟨2056,2,22028⟩,⟨2080,2,1584⟩,⟨2112,2,26112⟩,⟨35082,2,222927⟩,⟨35138,2,218819⟩,⟨35144,2,210636⟩]
theorem p292 : CoverBook.AtBlocks record.model prior292 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next292) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2050,2,13827⟩::prior292) (dest:=prior263) (by decide +kernel) p263),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨2056,2,22028⟩::prior292) (dest:=prior263) (by decide +kernel) p263),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2080,2,1584⟩::prior292) (dest:=prior265) (by decide +kernel) p265),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2112,2,26112⟩::prior292) (dest:=prior267) (by decide +kernel) p267),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨35082,2,222927⟩::prior292) (dest:=prior283) (by decide +kernel) p283),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨35138,2,218819⟩::prior292) (dest:=prior284) (by decide +kernel) p284),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨35144,2,210636⟩::prior292) (dest:=prior284) (by decide +kernel) p284),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior293 : List Block := [⟨26647,1,210492⟩]
private def next293 : List Block := [⟨264,2,118988⟩,⟨320,2,123072⟩]
theorem p293 : CoverBook.AtBlocks record.model prior293 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next293) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨264,2,118988⟩::prior293) (dest:=prior257) (by decide +kernel) p257),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨320,2,123072⟩::prior293) (dest:=prior261) (by decide +kernel) p261),(by simp)⟩)⟩)
def prior294 : List Block := [⟨26677,1,198159⟩]
private def next294 : List Block := []
theorem p294 : CoverBook.AtBlocks record.model prior294 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next294) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next294] at h)
def prior295 : List Block := [⟨26709,1,222783⟩]
private def next295 : List Block := [⟨258,2,110787⟩,⟨264,2,118988⟩]
theorem p295 : CoverBook.AtBlocks record.model prior295 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next295) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,110787⟩::prior295) (dest:=prior258) (by decide +kernel) p258),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨264,2,118988⟩::prior295) (dest:=prior258) (by decide +kernel) p258),(by simp)⟩)⟩)
def prior296 : List Block := [⟨26911,1,190192⟩]
theorem p296 : CoverBook.AtBlocks record.model prior296 :=
  FamilyAction.pull (FamilyAction.id record.model) prior296 (S2P1L2Charge8.closed (by decide +kernel))
def prior297 : List Block := [⟨26967,1,186108⟩]
theorem p297 : CoverBook.AtBlocks record.model prior297 :=
  FamilyAction.pull (FamilyAction.id record.model) prior297 (S2P1L2Charge8.closed (by decide +kernel))
def prior298 : List Block := [⟨51221,1,165439⟩]
private def next298 : List Block := [⟨8458,2,188623⟩,⟨8514,2,184515⟩,⟨8520,2,176332⟩]
theorem p298 : CoverBook.AtBlocks record.model prior298 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next298) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8458,2,188623⟩::prior298) (dest:=prior275) (by decide +kernel) p275),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8514,2,184515⟩::prior298) (dest:=prior277) (by decide +kernel) p277),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨8520,2,176332⟩::prior298) (dest:=prior277) (by decide +kernel) p277),(by simp)⟩)⟩)⟩)
def prior299 : List Block := [⟨59679,1,26352⟩]
theorem p299 : CoverBook.AtBlocks record.model prior299 :=
  FamilyAction.pull (FamilyAction.id record.model) prior299 (S2P1L2Charge8.closed (by decide +kernel))
def prior300 : List Block := [⟨59735,1,22268⟩]
theorem p300 : CoverBook.AtBlocks record.model prior300 :=
  FamilyAction.pull (FamilyAction.id record.model) prior300 (S2P1L2Charge8.closed (by decide +kernel))
def prior301 : List Block := []
private def next301 : List Block := [⟨16661,1,98559⟩,⟨18453,1,1599⟩,⟨18711,1,112380⟩,⟨18717,1,120563⟩,⟨18741,1,100047⟩,⟨18773,1,124671⟩,⟨24597,1,196671⟩,⟨26647,1,210492⟩,⟨26653,1,218675⟩,⟨26677,1,198159⟩,⟨26709,1,222783⟩,⟨26911,1,190192⟩,⟨26967,1,186108⟩,⟨26973,1,177907⟩,⟨51221,1,165439⟩,⟨59679,1,26352⟩,⟨59735,1,22268⟩,⟨59741,1,14067⟩]
theorem p301 : CoverBook.AtBlocks record.model prior301 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next301) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16661,1,98559⟩::prior301) (dest:=prior287) (by decide +kernel) p287),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18453,1,1599⟩::prior301) (dest:=prior288) (by decide +kernel) p288),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18711,1,112380⟩::prior301) (dest:=prior289) (by decide +kernel) p289),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨18717,1,120563⟩::prior301) (dest:=prior289) (by decide +kernel) p289),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18741,1,100047⟩::prior301) (dest:=prior290) (by decide +kernel) p290),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18773,1,124671⟩::prior301) (dest:=prior291) (by decide +kernel) p291),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24597,1,196671⟩::prior301) (dest:=prior292) (by decide +kernel) p292),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26647,1,210492⟩::prior301) (dest:=prior293) (by decide +kernel) p293),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨26653,1,218675⟩::prior301) (dest:=prior293) (by decide +kernel) p293),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26677,1,198159⟩::prior301) (dest:=prior294) (by decide +kernel) p294),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26709,1,222783⟩::prior301) (dest:=prior295) (by decide +kernel) p295),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26911,1,190192⟩::prior301) (dest:=prior296) (by decide +kernel) p296),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26967,1,186108⟩::prior301) (dest:=prior297) (by decide +kernel) p297),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨26973,1,177907⟩::prior301) (dest:=prior297) (by decide +kernel) p297),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨51221,1,165439⟩::prior301) (dest:=prior298) (by decide +kernel) p298),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨59679,1,26352⟩::prior301) (dest:=prior299) (by decide +kernel) p299),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨59735,1,22268⟩::prior301) (dest:=prior300) (by decide +kernel) p300),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨59741,1,14067⟩::prior301) (dest:=prior300) (by decide +kernel) p300),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots.p301
