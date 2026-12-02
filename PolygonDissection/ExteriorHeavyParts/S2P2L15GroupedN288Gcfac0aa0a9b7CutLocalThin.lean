import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN128G80ca0aac5d9bCutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN192Gc86862422163CutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN224G902b517c5e7eCutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN64G7f618829351dCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN96G69b435085b58CutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L15ZEGT227To318
import PolygonDissection.ExteriorHeavyParts.S2P2L15ZEGT319To321
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L15G1x2
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior288 : List Block := [⟨5128,1,3852⟩,⟨49410,2,221379⟩]
private def next288 : List Block := [⟨2069,1,1599⟩,⟨10293,1,198159⟩,⟨10325,1,222783⟩]
theorem p288 : CoverBook.AtBlocks record.model prior288 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next288) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior288) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨10293,1,198159⟩::prior288) (dest:=prior221) (by decide +kernel) p221),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨10325,1,222783⟩::prior288) (dest:=prior223) (by decide +kernel) p223),(by simp)⟩)⟩)⟩)
def prior289 : List Block := [⟨5184,1,28416⟩,⟨49410,2,221379⟩]
theorem p289 : CoverBook.AtBlocks record.model prior289 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t289 (fun _ h => h)
def prior290 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩]
private def next290 : List Block := [⟨33472,1,190912⟩,⟨33984,1,191296⟩,⟨37440,1,191872⟩,⟨37952,1,192256⟩]
theorem p290 : CoverBook.AtBlocks record.model prior290 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next290) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33472,1,190912⟩::prior290) (dest:=prior226) (by decide +kernel) p226),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33984,1,191296⟩::prior290) (dest:=prior227) (by decide +kernel) p227),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨37440,1,191872⟩::prior290) (dest:=prior227) (by decide +kernel) p227),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨37952,1,192256⟩::prior290) (dest:=prior228) (by decide +kernel) p228),(by simp)⟩)⟩)⟩)⟩)
def prior291 : List Block := [⟨8194,2,208899⟩,⟨51221,1,185919⟩]
private def next291 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨968,1,125196⟩,⟨992,1,125232⟩]
theorem p291 : CoverBook.AtBlocks record.model prior291 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next291) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior291) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior291) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨968,1,125196⟩::prior291) (dest:=prior132) (by decide +kernel) p132),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨992,1,125232⟩::prior291) (dest:=prior132) (by decide +kernel) p132),(by simp)⟩)⟩)⟩)⟩)
def prior292 : List Block := [⟨8194,2,208899⟩,⟨51541,1,210687⟩]
private def next292 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p292 : CoverBook.AtBlocks record.model prior292 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next292) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior292) (dest:=prior104) (by decide +kernel) p104),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior292) (dest:=prior104) (by decide +kernel) p104),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1160,1,2892⟩::prior292) (dest:=prior142) (by decide +kernel) p142),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨1184,1,2928⟩::prior292) (dest:=prior142) (by decide +kernel) p142),(by simp)⟩)⟩)⟩)⟩)
def prior293 : List Block := [⟨8200,2,196620⟩,⟨18453,1,22079⟩]
private def next293 : List Block := [⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨33730,1,219395⟩,⟨34210,1,211891⟩,⟨37666,1,212339⟩,⟨38210,1,221123⟩]
theorem p293 : CoverBook.AtBlocks record.model prior293 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next293) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1154,1,15171⟩::prior293) (dest:=prior133) (by decide +kernel) p133),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨4610,1,15747⟩::prior293) (dest:=prior133) (by decide +kernel) p133),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33730,1,219395⟩::prior293) (dest:=prior229) (by decide +kernel) p229),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨34210,1,211891⟩::prior293) (dest:=prior230) (by decide +kernel) p230),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨37666,1,212339⟩::prior293) (dest:=prior230) (by decide +kernel) p230),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨38210,1,221123⟩::prior293) (dest:=prior231) (by decide +kernel) p231),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior294 : List Block := [⟨8200,2,196620⟩,⟨51479,1,222972⟩]
private def next294 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p294 : CoverBook.AtBlocks record.model prior294 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next294) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior294) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨1184,1,2928⟩::prior294) (dest:=prior143) (by decide +kernel) p143),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L15G1x2.act1 SelfS2P2L15G1x2.act2) (prior:=⟨4640,1,3504⟩::prior294) (dest:=prior143) (by decide +kernel) p143),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨5152,1,3888⟩::prior294) (dest:=prior215) (by decide +kernel) p215),(by simp)⟩)⟩)⟩)⟩)
def prior295 : List Block := [⟨8200,2,196620⟩,⟨51541,1,210687⟩]
private def next295 : List Block := [⟨642,1,14787⟩,⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨5122,1,16131⟩]
theorem p295 : CoverBook.AtBlocks record.model prior295 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next295) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,14787⟩::prior295) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1154,1,15171⟩::prior295) (dest:=prior134) (by decide +kernel) p134),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨4610,1,15747⟩::prior295) (dest:=prior134) (by decide +kernel) p134),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5122,1,16131⟩::prior295) (dest:=prior212) (by decide +kernel) p212),(by simp)⟩)⟩)⟩)⟩)
def prior296 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩]
private def next296 : List Block := [⟨33410,1,178627⟩,⟨33922,1,179011⟩,⟨37378,1,179587⟩,⟨37890,1,179971⟩]
theorem p296 : CoverBook.AtBlocks record.model prior296 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next296) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33410,1,178627⟩::prior296) (dest:=prior232) (by decide +kernel) p232),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33922,1,179011⟩::prior296) (dest:=prior233) (by decide +kernel) p233),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨37378,1,179587⟩::prior296) (dest:=prior233) (by decide +kernel) p233),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨37890,1,179971⟩::prior296) (dest:=prior234) (by decide +kernel) p234),(by simp)⟩)⟩)⟩)⟩)
def prior297 : List Block := [⟨8256,2,221184⟩,⟨51221,1,185919⟩]
private def next297 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨906,1,112911⟩,⟨930,1,112947⟩]
theorem p297 : CoverBook.AtBlocks record.model prior297 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next297) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior297) (dest:=prior106) (by decide +kernel) p106),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior297) (dest:=prior106) (by decide +kernel) p106),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨906,1,112911⟩::prior297) (dest:=prior123) (by decide +kernel) p123),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨930,1,112947⟩::prior297) (dest:=prior123) (by decide +kernel) p123),(by simp)⟩)⟩)⟩)⟩)
def prior298 : List Block := [⟨8256,2,221184⟩,⟨51479,1,222972⟩]
private def next298 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p298 : CoverBook.AtBlocks record.model prior298 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next298) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior298) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior298) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1160,1,2892⟩::prior298) (dest:=prior144) (by decide +kernel) p144),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨1184,1,2928⟩::prior298) (dest:=prior144) (by decide +kernel) p144),(by simp)⟩)⟩)⟩)⟩)
def prior299 : List Block := [⟨8514,2,184515⟩,⟨21512,1,24332⟩]
theorem p299 : CoverBook.AtBlocks record.model prior299 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t299 (fun _ h => h)
def prior300 : List Block := [⟨8514,2,184515⟩,⟨37896,1,167692⟩]
theorem p300 : CoverBook.AtBlocks record.model prior300 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t300 (fun _ h => h)
def prior301 : List Block := [⟨8514,2,184515⟩,⟨54280,1,188172⟩]
theorem p301 : CoverBook.AtBlocks record.model prior301 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t301 (fun _ h => h)
def prior302 : List Block := [⟨10263,1,210492⟩,⟨16648,2,118988⟩]
private def next302 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨33952,1,166768⟩,⟨37408,1,167344⟩]
theorem p302 : CoverBook.AtBlocks record.model prior302 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next302) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior302) (dest:=prior108) (by decide +kernel) p108),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨5152,1,3888⟩::prior302) (dest:=prior219) (by decide +kernel) p219),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33952,1,166768⟩::prior302) (dest:=prior240) (by decide +kernel) p240),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨37408,1,167344⟩::prior302) (dest:=prior240) (by decide +kernel) p240),(by simp)⟩)⟩)⟩)⟩)
def prior303 : List Block := [⟨10263,1,210492⟩,⟨49152,2,184320⟩]
theorem p303 : CoverBook.AtBlocks record.model prior303 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t303 (fun _ h => h)
def prior304 : List Block := [⟨10263,1,210492⟩,⟨49472,2,209088⟩]
theorem p304 : CoverBook.AtBlocks record.model prior304 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t304 (fun _ h => h)
def prior305 : List Block := [⟨10269,1,198195⟩,⟨16384,2,20480⟩]
private def next305 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨33952,1,166768⟩,⟨37408,1,167344⟩]
theorem p305 : CoverBook.AtBlocks record.model prior305 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next305) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior305) (dest:=prior109) (by decide +kernel) p109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨5152,1,3888⟩::prior305) (dest:=prior220) (by decide +kernel) p220),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33952,1,166768⟩::prior305) (dest:=prior241) (by decide +kernel) p241),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨37408,1,167344⟩::prior305) (dest:=prior241) (by decide +kernel) p241),(by simp)⟩)⟩)⟩)⟩)
def prior306 : List Block := [⟨10269,1,198195⟩,⟨49472,2,209088⟩]
theorem p306 : CoverBook.AtBlocks record.model prior306 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t306 (fun _ h => h)
def prior307 : List Block := [⟨10325,1,222783⟩,⟨16648,2,118988⟩]
private def next307 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨33952,1,166768⟩,⟨37408,1,167344⟩]
theorem p307 : CoverBook.AtBlocks record.model prior307 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next307) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior307) (dest:=prior110) (by decide +kernel) p110),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨5152,1,3888⟩::prior307) (dest:=prior222) (by decide +kernel) p222),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33952,1,166768⟩::prior307) (dest:=prior242) (by decide +kernel) p242),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨37408,1,167344⟩::prior307) (dest:=prior242) (by decide +kernel) p242),(by simp)⟩)⟩)⟩)⟩)
def prior308 : List Block := [⟨10325,1,222783⟩,⟨49152,2,184320⟩]
private def next308 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨906,1,112911⟩,⟨930,1,112947⟩]
theorem p308 : CoverBook.AtBlocks record.model prior308 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next308) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior308) (dest:=prior111) (by decide +kernel) p111),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior308) (dest:=prior111) (by decide +kernel) p111),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨906,1,112911⟩::prior308) (dest:=prior124) (by decide +kernel) p124),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨930,1,112947⟩::prior308) (dest:=prior124) (by decide +kernel) p124),(by simp)⟩)⟩)⟩)⟩)
def prior309 : List Block := [⟨10583,1,186108⟩,⟨16384,2,20480⟩]
theorem p309 : CoverBook.AtBlocks record.model prior309 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t309 (fun _ h => h)
def prior310 : List Block := [⟨10583,1,186108⟩,⟨32768,2,163840⟩]
theorem p310 : CoverBook.AtBlocks record.model prior310 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t310 (fun _ h => h)
def prior311 : List Block := [⟨10583,1,186108⟩,⟨49152,2,184320⟩]
private def next311 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p311 : CoverBook.AtBlocks record.model prior311 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next311) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior311) (dest:=prior112) (by decide +kernel) p112),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior311) (dest:=prior112) (by decide +kernel) p112),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1160,1,2892⟩::prior311) (dest:=prior145) (by decide +kernel) p145),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨1184,1,2928⟩::prior311) (dest:=prior145) (by decide +kernel) p145),(by simp)⟩)⟩)⟩)⟩)
def prior312 : List Block := [⟨13352,1,200508⟩,⟨49410,2,221379⟩]
theorem p312 : CoverBook.AtBlocks record.model prior312 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t312 (fun _ h => h)
def prior313 : List Block := [⟨13384,1,225036⟩,⟨49410,2,221379⟩]
theorem p313 : CoverBook.AtBlocks record.model prior313 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t313 (fun _ h => h)
def prior314 : List Block := [⟨16384,2,20480⟩,⟨34837,1,165439⟩]
private def next314 : List Block := [⟨1474,1,121731⟩,⟨1832,1,98940⟩,⟨4520,1,99516⟩,⟨4930,1,122179⟩,⟨8514,2,184515⟩,⟨9162,1,186639⟩,⟨9186,1,186675⟩,⟨13642,1,188367⟩,⟨13666,1,188403⟩]
theorem p314 : CoverBook.AtBlocks record.model prior314 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 8)) (next:=next314) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1474,1,121731⟩::prior314) (dest:=prior149) (by decide +kernel) p149),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1832,1,98940⟩::prior314) (dest:=prior150) (by decide +kernel) p150),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨4520,1,99516⟩::prior314) (dest:=prior150) (by decide +kernel) p150),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨4930,1,122179⟩::prior314) (dest:=prior149) (by decide +kernel) p149),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8514,2,184515⟩::prior314) (dest:=prior235) (by decide +kernel) p235),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨9162,1,186639⟩::prior314) (dest:=prior236) (by decide +kernel) p236),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨9186,1,186675⟩::prior314) (dest:=prior236) (by decide +kernel) p236),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨13642,1,188367⟩::prior314) (dest:=prior243) (by decide +kernel) p243),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨13666,1,188403⟩::prior314) (dest:=prior243) (by decide +kernel) p243),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior315 : List Block := [⟨16384,2,20480⟩,⟨43351,1,22268⟩]
theorem p315 : CoverBook.AtBlocks record.model prior315 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t315 (fun _ h => h)
def prior316 : List Block := [⟨18453,1,22079⟩,⟨32768,2,163840⟩]
private def next316 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1154,1,15171⟩,⟨1216,1,27456⟩,⟨9162,1,186639⟩,⟨9186,1,186675⟩,⟨9642,1,179135⟩,⟨9704,1,191420⟩]
theorem p316 : CoverBook.AtBlocks record.model prior316 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next316) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior316) (dest:=prior113) (by decide +kernel) p113),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior316) (dest:=prior113) (by decide +kernel) p113),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1154,1,15171⟩::prior316) (dest:=prior135) (by decide +kernel) p135),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1216,1,27456⟩::prior316) (dest:=prior148) (by decide +kernel) p148),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨9162,1,186639⟩::prior316) (dest:=prior237) (by decide +kernel) p237),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨9186,1,186675⟩::prior316) (dest:=prior237) (by decide +kernel) p237),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨9642,1,179135⟩::prior316) (dest:=prior238) (by decide +kernel) p238),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨9704,1,191420⟩::prior316) (dest:=prior239) (by decide +kernel) p239),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior317 : List Block := [⟨21512,1,24332⟩,⟨41282,2,20675⟩]
theorem p317 : CoverBook.AtBlocks record.model prior317 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t317 (fun _ h => h)
def prior318 : List Block := [⟨24842,2,188623⟩,⟨34837,1,165439⟩]
theorem p318 : CoverBook.AtBlocks record.model prior318 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t318 (fun _ h => h)
def prior319 : List Block := [⟨24898,2,164035⟩,⟨37896,1,167692⟩]
theorem p319 : CoverBook.AtBlocks record.model prior319 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT319To321.t319 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped.p319
